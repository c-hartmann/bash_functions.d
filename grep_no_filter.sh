# vim: filetype=sh
# https://kate-editor.org/2006/02/09/kate-modelines/
# kate: syntax Bash;

function grep_no_filter() {
	local _given_pattern="$1"
	local _file_name="$2"
	grep --color -E '^|'"$_given_pattern" "$_file_name"
}
