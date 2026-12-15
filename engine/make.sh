#!/bin/env bash


# system enviroment
#install_source=$(dirname "$PWD")
#targets_source="sources/airootfs"
install_source="$(realpath -m "../source/latest")"
targets_source="$install_source/airootfs"

echo $install_source
echo $targets_source


function packers_make_build() {

    git -C "$install_source/installer" pull && 

    cp -fr "$install_source/installer/prep" "$targets_source/"

    if [[ -f "$targets_source/install.sh" ]];then
        rm -fr "$targets_source/install.sh"
    fi

    cp -f "$install_source/installer/install.sh" "$targets_source/usr/local/bin/radova-install"
}


function packers_isos_build() {

    git pull && mkdir -p worker &&

    if [[ $HOSTNAME == "backlink" ]];then
        mkdir -p /srv/http/repo/testing &&
        rm -fr /srv/http/repo/testing/cabina-* && 
        sudo mkarchiso -v -w worker -o /srv/http/repo/testing/ sources
    else
        mkdir -p output &&
        sudo mkarchiso -v -w worker -o output sources
    fi

    if [[ -d "worker" ]];then
        sudo rm -fr worker
    fi
}


function packers_make() {
    packers_make_build
    packers_isos_build
}



#packers_make
