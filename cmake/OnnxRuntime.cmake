# Stage the 1.14.1 native SDK from Microsoft's NuGet package.
function(stage_onnxruntime rid output)
  set(version 1.14.1)
  set(base_url "https://api.nuget.org/v3-flatcontainer/microsoft.ml.onnxruntime")
  set(sha512 "99cb4bbe32306ce40ce07b8f53fc79a8cff6d4eff865a4ff1e2d45ec8df3a8c400da3a37a3329a070a8fc0c3dd5abd9627739daa888bdd1f118168dd83550672")
  set(sdk "${CMAKE_CURRENT_BINARY_DIR}/onnxruntime-${rid}-${version}")
  set(archive "${CMAKE_CURRENT_BINARY_DIR}/microsoft.ml.onnxruntime.${version}.nupkg")
  set(native "runtimes/${rid}/native/libonnxruntime.so")
  file(DOWNLOAD "${base_url}/${version}/microsoft.ml.onnxruntime.${version}.nupkg"
    "${archive}"
    EXPECTED_HASH SHA512=${sha512}
    TLS_VERIFY ON
    TIMEOUT 120
    INACTIVITY_TIMEOUT 30
    STATUS status)
  list(GET status 0 code)
  if(NOT code EQUAL 0)
    message(FATAL_ERROR "ONNX Runtime ${version} download failed: ${status}")
  endif()

  set(extracted "${sdk}/package")
  file(ARCHIVE_EXTRACT INPUT "${archive}" DESTINATION "${extracted}"
    PATTERNS "build/native/include/*" "${native}" "LICENSE.txt" "ThirdPartyNotices.txt")
  if(NOT EXISTS "${extracted}/build/native/include/onnxruntime_cxx_api.h" OR
     NOT EXISTS "${extracted}/${native}")
    message(FATAL_ERROR "ONNX Runtime ${version} package lacks the native SDK for ${rid}")
  endif()

  file(COPY "${extracted}/build/native/include/" DESTINATION "${sdk}/include")
  file(MAKE_DIRECTORY "${sdk}/lib")
  configure_file("${extracted}/${native}" "${sdk}/lib/libonnxruntime.so.${version}" COPYONLY)
  file(CREATE_LINK "libonnxruntime.so.${version}" "${sdk}/lib/libonnxruntime.so" SYMBOLIC)
  set(${output} "${sdk}" PARENT_SCOPE)
endfunction()
