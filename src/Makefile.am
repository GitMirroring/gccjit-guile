# Copyright (C) 2019 Marc Nieper-Wißkirchen.

# This file is part of gccgit-Guile, Guile bindings for libgccjit.

# gccgit-Guile is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 3 of the License, or
# (at your option) any later version.

# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.

# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <http://www.gnu.org/licenses/>.

guile_snarf = guile-snarf

AM_CPPFLAGS = $(GUILE_CFLAGS) -I$(top_srcdir)/include -I$(top_builddir)/lib -I$(top_builddir)/src

snarfcppopts = $(DEFS) $(AM_CPPFLAGS) $(CPPFLAGS) $(CFLAGS) -I$(top_builddir)

BUILT_SOURCES = gccjit.x

lib_LTLIBRARIES = libguile-gccjit.la
libguile_gccjit_la_SOURCES = gccjit.c
nodist_libguile_gccjit_la_SOURCES = gccjit.x
libguile_gccjit_la_LDFLAGS = -module

modules = gccjit.scm
compiled_modules = gccjit.go

guile_site_execdir = $(pkglibdir)
nobase_guile_site_exec_DATA = $(compiled_modules)

.c.x:
	$(AM_V_GEN)$(guile_snarf) -o $@ $< $(snarfcppopts)

.scm.go:
	$(AM_V_GEN)$(GUILD) compile -o $@ $<

MOSTLYCLEANFILES = $(nobase_guile_site_exec_DATA)
CLEANFILES = gccjit.x
EXTRA_DIST = $(modules)
