TEMPLATE = subdirs
SUBDIRS += kleiner-brauhelfer-core \
           qlitehtml \
           kleiner-brauhelfer
CONFIG += ordered

kleiner-brauhelfer-core.subdir = kleiner-brauhelfer-core
qlitehtml.subdir = qlitehtml
kleiner-brauhelfer.subdir = kleiner-brauhelfer
kleiner-brauhelfer.depends = kleiner-brauhelfer-core qlitehtml
