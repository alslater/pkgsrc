$NetBSD$

Use __builtin_nanf on Solaris/illumos with any GCC; __has_builtin only
exists from GCC 10, so older GCCs fell back to non-constant strtod().

--- Include/pymath.h.orig	2026-11-30 00:00:00.000000000 +0000
+++ Include/pymath.h
@@ -69,7 +69,7 @@
  */
 #if !defined(Py_NAN)
 #  if defined(__sun)
-#    if _Py__has_builtin(__builtin_nanf)
+#    if _Py__has_builtin(__builtin_nanf) || defined(__GNUC__)
 #       define Py_NAN   ((double)__builtin_nanf(""))
 #    else
 #       include <stdlib.h>
