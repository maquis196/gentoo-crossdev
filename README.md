# gentoo-crossdev

# To build locally

docker pull gentoo/portage:latest 
docker pull gentoo/stage3:latest
docker build -t local/gentoo-crossdev-base:stable .
