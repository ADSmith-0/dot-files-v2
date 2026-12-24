#!/usr/bin/env bash

if [ "$1" == "" ]; then
	echo "Please provide file name" >&2
	exit 0
fi

echo "#!/usr/bin/env bash" > "$1.sh"
chmod +x "$1.sh"
