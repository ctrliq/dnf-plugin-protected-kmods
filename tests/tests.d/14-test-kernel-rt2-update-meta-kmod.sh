#!/bin/bash

. ../test-common.sh

# Test that a config naming a meta kmod, with a variant that has no kernel, protects the
# kernel its installed subpackage requires, ignoring kernel-uname-r
copy_packages kernel-rt1 test14a
copy_packages kmod-test-meta1 test14a
mkrepo test14a
mkdnfconfig test14a
installpkg kernel-rt kmod-test-meta
copy_packages kernel-rt2 test14b
mkrepo test14b
mkdnfconfig test14b
testdnfcmd test14b "-y update" "INFO: kmod-test-meta-rt: filtering kernel-rt 6.0.0-2, no precompiled modules available" "Nothing to do"
cleanup
exitcode
