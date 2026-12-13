register_repository(
  NAME
    lshpack
  REPOSITORY
    litespeedtech/ls-hpack
  COMMIT
    e3d2b4e2cb2f3f99360f8e55260cf52e572b63fc
)

if(WIN32)
  set(LSHPACK_INCLUDES . compat/queue)
else()
  set(LSHPACK_INCLUDES .)
endif()

register_cmake_command(
  TARGET
    lshpack
  LIBRARIES
    ls-hpack
  ARGS
    -DSHARED=OFF
    -DLSHPACK_XXH=ON
    # There are linking errors when built with non-Release
    # Undefined symbols for architecture arm64:
    # "___asan_handle_no_return", referenced from:
    #     _lshpack_enc_get_static_nameval in libls-hpack.a(lshpack.c.o)
    #     _lshpack_enc_get_static_name in libls-hpack.a(lshpack.c.o)
    #     _update_hash in libls-hpack.a(lshpack.c.o)
    -DCMAKE_BUILD_TYPE=Release
  INCLUDES
    ${LSHPACK_INCLUDES}
)
