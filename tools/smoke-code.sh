#!/usr/bin/env bash
# Kiểm nhanh ví dụ Tập 1 Chương 3 và quy tắc Task ở Chương 33; không ghi bin/obj vào code mẫu xuất bản.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
dotnet_bin="${DOTNET:-dotnet}"
export DOTNET_CLI_TELEMETRY_OPTOUT=1 DOTNET_NOLOGO=1
"$dotnet_bin" --version
mkdir -p "$tmp/code"
cp -R "$root/code/ch03-hello-world" "$tmp/code/"
cd "$tmp"
check() {
  local relative="$1" expected="$2" result
  shift 2
  result="$("$dotnet_bin" run --project "code/ch03-hello-world/$relative/$relative.csproj" -- "$@")"
  if ! grep -Fq -- "$expected" <<<"$result"; then
    printf 'FAIL %s: cần thấy %s\n%s\n' "$relative" "$expected" "$result" >&2
    return 1
  fi
  printf 'PASS %s (%s)\n' "$relative" "$expected"
}
check HelloWorld 'Xin chao, C#!'
check Greeter 'Xin chao, Tuan!' Tuan
check Greeter 'Xin chao, hoc vien!'

# Đối chiếu chính các mã compiler diagnostic được hướng dẫn trong Chương 3.
"$dotnet_bin" new console --framework net10.0 --output "$tmp/entry" >/dev/null
cat >"$tmp/entry/Explicit.cs" <<'C_SHARP'
static class ExplicitPoint { static void Main() {} }
C_SHARP
result="$("$dotnet_bin" build "$tmp/entry" -v quiet)"
grep -Fq 'CS7022' <<<"$result"
echo 'PASS CS7022 (top-level cùng Main)'
printf 'System.Console.WriteLine("second");\n' > "$tmp/entry/Explicit.cs"
if result="$("$dotnet_bin" build "$tmp/entry" -v quiet 2>&1)"; then
  echo 'FAIL: mong đợi CS8802' >&2
  exit 1
fi
grep -Fq 'CS8802' <<<"$result"
echo 'PASS CS8802 (hai file top-level)'
printf 'static class Program { static void Main() {} }\n' > "$tmp/entry/Program.cs"
printf 'static class ExplicitPoint { static void Main() {} }\n' > "$tmp/entry/Explicit.cs"
if result="$("$dotnet_bin" build "$tmp/entry" -v quiet 2>&1)"; then
  echo 'FAIL: mong đợi CS0017' >&2
  exit 1
fi
grep -Fq 'CS0017' <<<"$result"
echo 'PASS CS0017 (hai Main hợp lệ)'

"$dotnet_bin" new console --framework net10.0 --output "$tmp/async" >/dev/null
cat >"$tmp/async/Program.cs" <<'C_SHARP'
Task all = Task.WhenAll(
    Task.FromException(new InvalidOperationException("A")),
    Task.FromException(new ArgumentException("B")));
try
{
    await all;
    throw new Exception("Expected WhenAll to fault");
}
catch (Exception ex) when (ex is InvalidOperationException or ArgumentException)
{
    if (all.Exception?.InnerExceptions.Count != 2)
        throw new Exception("Expected both failures in all.Exception");
}
Task winner = await Task.WhenAny(Task.FromException(new InvalidOperationException("A")));
if (!winner.IsFaulted)
    throw new Exception("WhenAny must return the completed, faulted task");
Console.WriteLine("Both failure checks passed");
C_SHARP
result="$("$dotnet_bin" run --project "$tmp/async")"
grep -Fq 'Both failure checks passed' <<<"$result"
echo 'PASS WhenAll (hai lỗi được lưu) / WhenAny (không tự ném lỗi Task trả về)'
