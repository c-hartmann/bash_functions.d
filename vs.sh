# vim: filetype=sh
# https://kate-editor.org/2006/02/09/kate-modelines/
# kate: syntax Bash;

# edit source files with unknown locations
function vs()
{
	vi $(type -p "$1")
}
