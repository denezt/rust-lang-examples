#!/bin/bash

appname="numeric_ops"

cargo_file="Cargo.toml"

build(){
	if [ -d "${appname}" ];
	then
		rm -rfv "${appname}"
	fi
	cargo new "${appname}"
	pushd "${PWD}"
	cd "${appname}"
	if [ -f "${cargo_file}" ];
	then
		printf "Original $cargo_file file.\n"
		cat "$cargo_file"
	fi
	cp -r -v ../src .
	cargo run
	popd
}

cleanup(){
	if [ -d "${appname}" ];
	then
		rm -rfv "${appname}" && \
		printf "Cleanup is complete!\n"
	else
		printf "Nothing to Cleanup.\n"
	fi
}

help_menu(){
	printf "Build Rust App\n"
	printf "Build App\t[ -b, --build ]\n"
	printf "Cleanup\t[ -c, --clean, --cleanup ]\n"
	printf "Help Menu\t[ -h, -help, --help ]\n"
}

for argv in ${@};
do
	case $argv in
		-h|--help|-help) help_menu;;
		-b|--build) build;;
		-c|--clean|--cleanup) cleanup;;
	esac
done

