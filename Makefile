#!/usr/bin/env bash

# SPDX-License-Identifier: AGPL-3.0

#    -----------------------------------------------------
#    Copyright © 2024, 2025, 2026  Pellegrino Prevete
#
#    All rights reserved
#    -----------------------------------------------------
#
#    This program is free software: you can redistribute
#    it and/or modify it under the terms of the
#    GNU Affero General Public License as published by
#    the Free Software Foundation, either version 3 of
#    the License, or (at your option) any later version.
#
#    This program is distributed in the hope that it
#    will be useful, but WITHOUT ANY WARRANTY;
#    without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#    See the GNU Affero General Public License for
#    more details.
#
#    You should have received a copy of the
#    GNU Affero General Public License
#    along with this program.
#    If not, see <https://www.gnu.org/licenses/>.

SHELL ?= bash
_VERSION ?= 0.0.64
_PROJECT=libevm
_MAN_DOMAIN ?= $(_PROJECT).docs.humaninstrumentalityproject.org
_GITHUB_NS ?= themartiancompany
PREFIX ?= /usr/local
DOC_DIR=$(DESTDIR)$(PREFIX)/share/doc/$(_PROJECT)
DATA_DIR=$(DESTDIR)$(PREFIX)/share/$(_PROJECT)
MAN_DIR?=$(DESTDIR)$(PREFIX)/share/man

DOCS_MD_FILES=\
  $(wildcard \
      *.md)

DOCS_RST_FILES=\
  $(wildcard \
      *.rst)

_INSTALL_FILE=\
  install \
    -vDm644
_INSTALL_EXE=\
  install \
    -vDm755
_INSTALL_DIR=\
  install \
    -vdm755

all: build-doc

install: install-doc install-man

build-doc:

	mkdir \
	  -p \
	  "build"
	# sed \
	#   "s/insert.version.here/$(_VERSION)/g" \
	#   "variables.rst" > \
	#   "build/variables.rst"; \
        # _DOMAIN="$(_PROJECT).man.$(_MAN_DOMAIN)"; \
	# _GH_DOMAIN="https://$(_GITHUB_NS).github.io/$(_PROJECT)-man"; \
	# if [[ "$(_GITHUB_NS)" != ""  ]]; then \
	#   sed \
	#     "s|insert.domain.here|$${_GH_DOMAIN}|g" \
	#     -i \
	#     "build/index.variables.rst"; \
	# fi
	cp \
	  -r \
	  "media" \
	  $(DOCS_MD_FILES) \
	  $(DOCS_RST_FILES) \
	  *".html" \
	  *".tags" \
	  "build"; \
	cd \
	  build; \
	for _file in $(DOCS_MD_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  sed \
	    "s/.md)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  cat \
	    "$${PWD}/$${_file%.md}.tags" \
	    "$${PWD}/$${_file}" > \
	    "$${PWD}/$${_file%.md}.web.md"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file%.md}.web.md" \
	    -H \
	      "$${PWD}/$${_file%.md}.tags.html" \
	    -H \
	      "dark-mode.html" \
	    -V \
	      title:"" \
	    -o \
	      "$${PWD}/$${_file%.md}.html"; \
	done; \
	for _file in $(DOCS_RST_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  rst2html \
	    "$${PWD}/$${_file}" \
	    "$${PWD}/$${_file%.rst}.html"; \
	done

build-gh-pages:

	make \
	  build-doc
	ls \
	  -lsh
	git \
	  init \
	    "build" \
	    --initial-branch \
	      "gh-pages" || \
	git \
	  clone \
	    "https://github.com/$(_GITHUB_NS)/$(_PROJECT)-docs" \
	    --branch \
	      "gh-pages" \
	    "build" || \
	true; \
	git \
	  -C \
	    "build" \
	  remote \
	    add \
	      "origin" \
	      "github:$(_GITHUB_NS)/$(_PROJECT)-docs" || \
	true; \
	git \
	  -C \
	    "build" \
	  pull \
	    "origin" \
	      "gh-pages" || \
	true; \
	cd \
	  "build"; \
	cp \
	  "README.html" \
	  "index.html"; \
	rm \
	  "$${PWD}/"*.md; \
	git \
	  add \
	    *".html" \
	    "media"; \
	git \
 	  commit \
	    -a \
	    -S \
	    -m \
	    "Build HTML documentation." || \
	true
	# for _file in $(MAN_FILES); do \
	#   cat \
	#     "$${_file%.rst}" | \
	#     groff \
	#       -mandoc \
	#       -T \
	#         "html" > \
	#     "$${_file%.1.rst}.html"; \
	# done; \
	# rst2html \
	#   "$${PWD}/index.rst" \
	#   "$${PWD}/index.html"; \
	# rm \
	#   "$${PWD}/"*.1 \
	#   "$${PWD}/"*".1.rst" \
	#   "$${PWD}/"*".rst"; \
	# git \
	#   add \
	#     *".html"; \
	# git \
 	#   commit \
	#     -a \
	#     -S \
	#     -m \
	#     "Build manual pages."

install-doc:

	# $(INSTALL_FILE) \
	#   $(DOCS_MD_FILES) \
	#   -t \
	#   $(DOC_DIR)
	$(INSTALL_FILE) \
	  "README.md" \
	  -t \
	  $(DOC_DIR)/README.man.md

install-man:

	$(_INSTALL_DIR) \
	  "$(MAN_DIR)/man1"
	if [[ ! -e "build" ]]; then \
	  make \
	    build-man; \
	fi
	for _file in $(MAN_FILES); do \
          $(_INSTALL_FILE) \
	    "$${PWD}/build/$${_file%.rst}" \
	    "$(MAN_DIR)/man1/$${_file%.rst}"; \
	done

publish: publish-gh-pages

publish-gh-pages:

	make \
	  "build-gh-pages"; \
	cd \
	  "build"; \
	git \
	  push \
	    "origin" \
	    "gh-pages" \
	    --force || \
	true

uninstall: uninstall-man

uninstall-man:

	for _file in $(MAN_FILES); do \
	  rm \
	    -vrf \
	    "$(MAN_DIR)/man1/$${_file%.rst}"; \
	done

.PHONY: build-man build-gh-pages install install-doc install-man publish publish-gh-pages uninstall uninstall-man
