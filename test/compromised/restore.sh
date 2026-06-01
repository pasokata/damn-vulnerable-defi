#! /bin/sh
set -eu

a=$(cat leak.txt)

while IFS= read -r line; do
  b=$(echo $line | sed 's/ //g')
  ascii=$(cast to-ascii $b)
  decoded=$(echo $ascii | base64 -d)
  pub=$(cast w a $decoded)
  cat << EOF
public key : $pub
private key: $decoded

EOF
done <<< $a
