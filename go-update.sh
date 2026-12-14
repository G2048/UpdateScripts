_CURRENT_VERSION=$(go version)
CURRENT_VERSION=$(go version | awk '{v=substr($3, 3); gsub(/\./, "",v); print v}')

echo "CURRENT_VERSION=$_CURRENT_VERSION"

URL_GO_VERSIONS="https://go.dev/dl/?mode=json" #&include=all"

# with go prefix: go1.23.4
_REMOTE_VERSION=$(curl -s $URL_GO_VERSIONS | jq -r '.[].version' | awk 'NR==1 {print $1}')
# without go prefix: 1234
REMOTE_VERSION=$(echo $_REMOTE_VERSION | awk '{v=substr($1, 3); gsub(/\./, "",v); print v}')
echo "REMOTE_VERSION=$_REMOTE_VERSION"

CURRENT_VERSION=$(go version | awk '{v=substr($3, 3); gsub(/\./, "",v); print v}')

function _update_go {
        go_version=$1
        package_name="${go_version}.linux-amd64.tar.gz"
        curl -L "https://go.dev/dl/${package_name}" -o $package_name

        sudo rm -rf /usr/local/go && sudo tar -C /usr/local -xzf $package_name

        rm $package_name

        echo
        go version
}

if [[ $REMOTE_VERSION -gt $CURRENT_VERSION ]]; then
        _update_go $_REMOTE_VERSION
else 
        echo Installed last version!
fi


