PROJECT_NAME=$1
mkdir $PROJECT_NAME
mkdir $PROJECT_NAME/src
mkdir $PROJECT_NAME/src/cmd
mkdir $PROJECT_NAME/src/internal
mkdir $PROJECT_NAME/src/pkg
mkdir $PROJECT_NAME/src/config
mkdir $PROJECT_NAME/src/version
mkdir $PROJECT_NAME/src/print
mkdir $PROJECT_NAME/build


echo "package main\n\nfunc main() {\n\n}" > $PROJECT_NAME/src/cmd/main.go
touch $PROJECT_NAME/Makefile
echo "build/*" > $PROJECT_NAME/.gitingnore

cd $PROJECT_NAME && go mod init "github.com/G2048/${PROJECT_NAME}"
cd -
