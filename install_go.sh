go_version=1.27.5

# Where to store the archive
download_folder=~/Downloads
# Where to install go
toolchain_path=~/.local/bin
# Where go will install programs
gopath=$HOME/.local/go

os=$(uname -s | tr '[:upper:]' '[:lower:]')
case $(uname -m) in
	x86_64|amd64) arch=amd64 ;;
	aarch64|arm64) arch=arm64 ;;
	i[3-6]86) arch=386 ;;
	armv6l|armv7l) arch=armv6l ;;
	*)
		echo "Unsupported architecture: $(uname -m)" >&2
		exit 1
		;;
esac
archive=go$go_version.$os-$arch.tar.gz

if command -v go >/dev/null 2>/dev/null
then
	found_version=$(go version | cut -d' ' -f3)
	if test "go$go_version" = "$found_version"
	then
		echo Go version $go_version already installed
		exit 0
	else
		echo Existing go version found, will be removed
	fi
fi

test -f $download_folder/$archive || wget --quiet --show-progress --no-clobber --directory-prefix $download_folder https://go.dev/dl/$archive
mkdir -p ${toolchain_path%/*}
tar -C ${toolchain_path%/*} --strip-components=1 -xzf $download_folder/$archive

$toolchain_path/go env -w GOPATH=$gopath

exit 0

shellrc=~/.bashrc
test -z "$GOPATH" && echo "export GOPATH=$gopath" >> $shellrc
#test -z $(echo $PATH | grep "$toolchain_path") && echo 'export PATH=$PATH:'$toolchain_path >> $shellrc
test -z $(echo $PATH | grep '/.local/go/bin') && echo 'export PATH=$PATH:'$gopath/bin >> $shellrc
source $shellrc
