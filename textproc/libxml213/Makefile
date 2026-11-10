# $NetBSD$

DISTNAME=	libxml2-2.13.9
PKGNAME=	${DISTNAME:S/libxml2-/libxml213-/}
CATEGORIES=	textproc
MASTER_SITES=	https://download.gnome.org/sources/libxml2/2.13/
EXTRACT_SUFX=	.tar.xz

MAINTAINER=	pkgsrc-users@NetBSD.org
HOMEPAGE=	http://xmlsoft.org/
COMMENT=	XML parser library from the GNOME project (2.13.x runtime only)
LICENSE=	modified-bsd

USE_FEATURES=		glob
USE_LIBTOOL=		yes
USE_TOOLS+=		gmake
USE_LANGUAGES+=		c99
GNU_CONFIGURE=		yes
CONFIGURE_ARGS+=	--with-iconv=${BUILDLINK_PREFIX.iconv}
CONFIGURE_ARGS+=	--with-zlib=${BUILDLINK_PREFIX.zlib}
CONFIGURE_ARGS+=	--with-lzma=${BUILDLINK_PREFIX.xz}
CONFIGURE_ARGS+=	--without-python
CONFIGURE_ARGS+=	--enable-ipv6

# Only the shared library is wanted.
BUILD_TARGET=		libxml2.la

BUILDLINK_TRANSFORM.SunOS+=	rm:-Werror=format=2

# Ship only the runtime library (libxml2.so.2 -> libxml2.so.2.13.9) so this
# package can coexist with textproc/libxml2 (2.14+, soname libxml2.so.16),
# which owns lib/libxml2.so, the headers and the tools.
XML213_SOVER=		2.13.9
INSTALLATION_DIRS=	lib

do-install:
	${INSTALL_LIB} ${WRKSRC}/.libs/libxml2.so.${XML213_SOVER} \
		${DESTDIR}${PREFIX}/lib/libxml2.so.${XML213_SOVER}
	cd ${DESTDIR}${PREFIX}/lib && \
		${LN} -sf libxml2.so.${XML213_SOVER} libxml2.so.2

.include "../../archivers/xz/buildlink3.mk"
.include "../../converters/libiconv/buildlink3.mk"
.include "../../devel/zlib/buildlink3.mk"
.include "../../mk/dlopen.buildlink3.mk"
.include "../../mk/pthread.buildlink3.mk"
.include "../../mk/bsd.pkg.mk"
