export ERROR=\033[31m[ERROR]
export SUCCESS=\033[32m[SUCCESS]
export WARN=\033[33m[WARN]
export INFO=\033[34m[INFO]
export NORMAL=\033[m

setup:
	./local-setting/shell/set-permission.sh
	./local-setting/shell/create-certificate.sh
