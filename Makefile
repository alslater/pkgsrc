# $NetBSD: Makefile,v 1.86 2014/06/02 10:24:05 wiz Exp $
#
# This is the top-level Makefile of pkgsrc. It contains a list of the
# categories of packages, as well as some targets that operate on the
# whole pkgsrc system.
#
# User-settable variables:
#
# SPECIFIC_PKGS
#	(See mk/defaults/mk.conf)
#
# SITE_SPECIFIC_PKGS
# HOST_SPECIFIC_PKGS
# GROUP_SPECIFIC_PKGS
# USER_SPECIFIC_PKGS
#	The specific packages that are to be built.
#
#	XXX: Why are there four distinct variables? The same could be
#	achieved using just SPECIFIC_PKGS as the list of packages and
#	leaving the remaining details to the user.
#
# See also:
#	mk/misc/toplevel.mk
#

# Note: The tools definitions must come before bsd.prefs.mk is included.

# tools used by this Makefile
USE_TOOLS+=	[ awk cat cmp echo env expr false fgrep grep mv	rm sed	\
		sort wc

# additional tools used by bsd.pkg.subdir.mk
USE_TOOLS+=	basename touch

PKGSRCTOP=	yes

.include "mk/bsd.prefs.mk"

.if defined(SPECIFIC_PKGS)
SUBDIR+=	${SITE_SPECIFIC_PKGS}
SUBDIR+=	${HOST_SPECIFIC_PKGS}
SUBDIR+=	${GROUP_SPECIFIC_PKGS}
SUBDIR+=	${USER_SPECIFIC_PKGS}
.else
# Packages in the x11 category tend to require a lot more parse time
# than the rest of the packages. Reorder it to the beginning to avoid
# stalling parallel scans near the end of a run.
SUBDIR+=	x11
SUBDIR+=	archivers
SUBDIR+=	comms
SUBDIR+=	converters
SUBDIR+=	databases
SUBDIR+=	devel
SUBDIR+=	fonts
SUBDIR+=	graphics
SUBDIR+=	lang
SUBDIR+=	mail
SUBDIR+=	math
SUBDIR+=	meta-pkgs
SUBDIR+=	misc
SUBDIR+=	net
SUBDIR+=	pkgtools
#SUBDIR+=	regress		# regression tests must be started manually
SUBDIR+=	security
SUBDIR+=	shells
SUBDIR+=	sysutils
SUBDIR+=	textproc
SUBDIR+=	time
SUBDIR+=	www
.endif

SUBDIR+=	${USER_ADDITIONAL_PKGS}

.include "mk/misc/toplevel.mk"
