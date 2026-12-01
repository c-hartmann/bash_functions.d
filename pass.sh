# vim: filetype=sh
# https://kate-editor.org/2006/02/09/kate-modelines/
# kate: syntax Bash;

function pass() {
	#grep -i $1 ~/Accounts\ und\ Passwörter
	grep -i $1 ~/ACCOUNTS
}
