#!/bin/bash

module purge

module load compiler/gcc/11
module load openmpi/4.1
module load binutils/2.30
module load flex/2.6
module load git

cd /util/opt/openfoam/14/gcc/11/openmpi/4.1.5
# use the Git repo, the tarballs have missing headers
git clone https://github.com/OpenFOAM/ThirdParty-14.git
git clone https://github.com/OpenFOAM/OpenFOAM-14.git

source /util/opt/openfoam/14/gcc/11/openmpi/4.1.5/OpenFOAM-14/etc/bashrc

cd ThirdParty-14/
./Allclean
./Allwmake -j 8
cd ..

cd OpenFOAM-14/
./Allwmake -j 8

ln -s /util/opt/openfoam/14/gcc/11/openmpi/4.1.5 /util/opt/openfoam/14/gcc/11/openmpi/4.1
