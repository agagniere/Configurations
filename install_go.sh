version=1.25.3
os=linux
arch=amd64

archive=go$version.$os-$arch.tar.gz
folder=~/Downloads
shellrc=~/.bashrc
gopath=$HOME/.local/go

if command -v go >/dev/null 2>/dev/null
then
	found_version=$(go version | cut -d' ' -f3)
	if test "go$version" = "$found_version"
	then
		echo Go version $version already installed
		exit 0
	else
		echo Existing go version found, will be removed
	fi
fi

test -f $folder/$archive || wget --quiet --show-progress --no-clobber --directory-prefix $folder https://go.dev/dl/$archive
sudo bash -c "rm -rf /usr/local/go && tar -C /usr/local -xzf $folder/$archive"

go env -w GOPATH=$gopath

exit 0

test -z "$GOPATH" && echo "export GOPATH=$gopath" >> $shellrc
test -z $(echo $PATH | grep '/usr/local/go/bin') && echo 'export PATH=$PATH:/usr/local/go/bin' >> $shellrc
test -z $(echo $PATH | grep '/.local/go/bin') && echo 'export PATH=$PATH:'$gopath/bin >> $shellrc
source $shellrc
