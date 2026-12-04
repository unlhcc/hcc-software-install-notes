#!/bin/bash

module purge 
module load compiler/gcc/11 cuda/12.8 intel-mkl/20 fftw3/3.3 cmake/3.20 autotools/1.0 python/3.9

rm -rf build_gpu && mkdir build_gpu && pushd build_gpu

export PREFIX=/util/opt/gromacs-gpu/2024.1/gcc/11

cmake -DGMX_GPU=CUDA \
  -DCMAKE_CUDA_ARCHITECTURES="60;61;70;75;80;86;89;90"
  -DCUDA_TOOLKIT_ROOT_DIR=${CUDA_HOME} \
  -DCMAKE_INSTALL_PREFIX=${PREFIX}  \
  -DFFTWF_INCLUDE_DIR=${FFTW3}/include \
  -DGMX_FFT_LIBRARY=fftw3 \
  -DCMAKE_C_COMPILER=gcc \
  -DCMAKE_CXX_COMPILER=g++ \
  -DGMX_BUILD_OWN_FFTW=OFF \
  -DGMX_DEFAULT_SUFFIX=OFF \
  -DGMX_BINARY_SUFFIX="" \
  -DGMX_LIBS_SUFFIX="" \
  -DGMX_SIMD=AVX2_256 \
  ..

make -j4
make install
