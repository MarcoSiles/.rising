#!/bin/bash

FILE="/usr/local/bin/ani-cli"

if [ -f "$FILE" ]; then
  sudo rm "/usr/local/bin/ani-cli"
  echo "$FILE deleting the file."
fi

git clone "https://github.com/pystardust/ani-cli.git"
sudo cp ani-cli/ani-cli /usr/local/bin
rm -rf ani-cli
