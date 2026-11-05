# AI-EmailToOrder: access token for the backend CLI / replay scripts
export CLI_ACCESS_TOKEN_FILE="/tmp/mytoken.txt"
[[ -f "$CLI_ACCESS_TOKEN_FILE" ]] && export CLI_ACCESS_TOKEN=$(tr -d '\n' < "$CLI_ACCESS_TOKEN_FILE")

setmytoken() {
  local token="${1#Bearer }"
  echo -n "$token" > "$CLI_ACCESS_TOKEN_FILE"
  export CLI_ACCESS_TOKEN="$token"
  echo "Token saved and exported (${#token} chars)"
}
