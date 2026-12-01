# vim: filetype=sh
# https://kate-editor.org/2006/02/09/kate-modelines/
# kate: syntax Bash;

function pdfprops()
{
	pdftk "$1" dump_data | egrep 'InfoKey|InfoValue'
}
