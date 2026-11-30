# the name of the target operating system
set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR i386)

# which compilers to use for C and C++ (gcc 11 as the SDK was made with;
# the system's own when it is not installed)
find_program(HLU_GCC11 gcc-11)
if(HLU_GCC11)
	set(CMAKE_C_COMPILER gcc-11)
	set(CMAKE_CXX_COMPILER g++-11)
else()
	set(CMAKE_C_COMPILER gcc)
	set(CMAKE_CXX_COMPILER g++)
endif()
set(CMAKE_C_FLAGS -m32)
# (-include cstdint: newer GCCs no longer bring it in by themselves, which
# the older dependencies -- openal-soft -- rely on.)
set(CMAKE_CXX_FLAGS "-m32 -static-libgcc -static-libstdc++ -D_GLIBCXX_USE_CXX11_ABI=0 -include cstdint")
