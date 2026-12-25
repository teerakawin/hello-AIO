project('hello-AIO', 'cpp',
  version : '1.0.0',
  default_options : ['cpp_std=c++17', 'warning_level=3']
)

executable('hello', 'hello.cpp',
  install : true
)

incdir = get_option('includedir')
mandir = get_option('mandir')

cpp = meson.get_compiler('cpp')

headers = [
  'iostream',
  'string',
]

foreach header : headers
  if not cpp.has_header(header)
    error('Cant find: ' + header)
  endif
endforeach

message('Found all required C++ headers')

install_man('hello.1')
