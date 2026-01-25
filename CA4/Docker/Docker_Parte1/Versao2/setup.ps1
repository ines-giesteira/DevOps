setup.ps1

cd diretorio gradle ca2 part1

./gradlew build

docker build -f Dockerfile_chatgradle

docker run -p 59001:59001 -t chatgradle:1.0