project('hello-AIO', 'c',
  version : '1.0.0',
  default_options : ['c_std=c11', 'warning_level=3']
)

executable('hello', 'hello.c',
  install : true
)

incdir = get_option('includedir')
mandir = get_option('mandir')

cc = meson.get_compiler('c')

headers = [
  'stdio.h',
  'string.h',
]

foreach header : headers
  if not cc.has_header(header)
    error('Cant found: ' + header)
  endif
endforeach

message('found all C headers')

install_man('hello.1')
