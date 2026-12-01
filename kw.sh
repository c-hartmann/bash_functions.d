# vim: filetype=sh
# https://kate-editor.org/2006/02/09/kate-modelines/
# kate: syntax Bash;

function kw ()
{
	args=("$@")
	for i in "${!args[@]}"
	do
		# if arg is not a file directly seen here,
		# try to find it as a command
		if [ ! -f "${args[$i]}" ]; then
			path="$(type -p "${args[$i]}")"
			test -f "${path}" && args[$i]="${path}"
		fi
	done
	kwrite "${args[@]}" 2>/dev/null &
}

