# vim: filetype=sh
# https://kate-editor.org/2006/02/09/kate-modelines/
# kate: syntax Bash;

function rd()
{
	if [[ $1 == '.' ]]; then
		dir="$(basename "$PWD")"
		cd ..
		echo "removing '$dir' ..."
		rmdir "$dir"
	else
		dir="$1"
		echo remove $dir ...
		rmdir "$dir"
	fi
}
