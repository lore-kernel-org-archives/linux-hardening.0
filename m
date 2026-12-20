Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804182;
	b=08KvcoK2WMD0bzhoSe29W9tVZJDiPiykU9//vjsSaXten3ZCviW5YJU/qnFE3+YlLvas
	 NdWWbge10Xjderxn+uKH5zRMp+atrzqt/CkGhdZn3bZslYB/Q9YJPY6kQrh8yNJukfq1V
	 w2mchhnY6HbW+dOERbtO9SJX/+OIbKjT4fhKsfJUaHvUTbjATUhCctzhJcKrVa0h0lewO
	 UsR8uF5tHIkEe09tgpFQmRT74RU39BHh8hpvyu2g36SizOqNzMLZCGL5Ta+/k6rPlyPJN
	 rlS1uMJtpIewJ+Y+BwPj7uRuYH0XVer9ZsDxHejalRXlYZkI9WoFompd4UdYSs4Bf2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804182;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:X-Mailer:
	 Alx-In-Reply-To:MIME-Version:Content-Type:Content-Disposition;
	bh=OeXn7319S2xt+VlZfjsEaRPo8faXdQVLqnDJ5Sau7Pk=;
	b=FPAIUZSbVsS+06y/krqnCqIFo98/zYlfIiohn47qdl9/MpowYKijxDEwWd9IAQrQ0LC6
	 qdWj42QTbqtgE5zPV2UNi3ssSnSROhDsZ9GUgkNYXirvQvz60s7u/eKIFTZOcGHarZSDv
	 gulVb6aM55txJvc1694Aq3qpxS8Kd8u1PglFy9FFyYG3HNoVEs+MU+dx8uTj5QymWZJjq
	 sF9j4CAKTZOwLZD0ggfaWpkumbIlWW3KcWpP/GUz+pM7VHvJI6QZXyU4687XyTLpMxuIV
	 qYpzX+T7MGMYmqWctp63G2OxhPVwnTpm3LhRalZI49mRRAvkYggVpORnLlxdQnI2UTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0R18qZ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BD3606A31A
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 22:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0R18qZ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12891F000D9;
	Sun, 20 Dec 2026 22:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797804181;
	bh=OeXn7319S2xt+VlZfjsEaRPo8faXdQVLqnDJ5Sau7Pk=;
	h=Date:From:To:Cc:Subject;
	b=H0R18qZ07TlnGPW8twNyfkrCn0ZppsvENKf6q7nduloEBE6P+vJKMzldG6vpPya6V
	 PSflghDuHCfhxVBHXEm1QxoYZmaVITiSNTtaPe8wOKXH4usxb9J9wSLxwPy7SIJxQ8
	 yUCnSVvATwGcNE5E1HOP78Z0ITGfUSO+rVPMQc/0A1ITXDXkMjJqMLC9MEPqQSRigu
	 00ukXqYqX76uTgXdmFslWjg5ScgaILzlfnYctehj0g26hUPGx4OxXoF25LN9uDevsj
	 A/hIk4pihFlGgBBBkinrXsfpvVYepuXNRjv4Wir5b2r2wUDEpuoMG4Aw8FBe+3iD5N
	 T7MWhZQkubkTw==
Date: Sun, 20 Dec 2026 23:02:59 +0100
From: Alejandro Colomar <alx@kernel.org>
To: linux-hardening@vger.kernel.org
Cc: Andy Shevchenko <andy@kernel.org>, Alejandro Colomar <alx@kernel.org>
Subject: [PATCH v2 0/2] Simplify implementation of strscpy()
Message-ID: <cover.1797803692.git.alx@kernel.org>
X-Mailer: git-send-email 2.55.0
Alx-In-Reply-To: <cover.1793712214.git.alx@kernel.org>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="fwuytdvxs7smipab"
Content-Disposition: inline


--fwuytdvxs7smipab
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx@kernel.org>
To: linux-hardening@vger.kernel.org
Cc: Andy Shevchenko <andy@kernel.org>, Alejandro Colomar <alx@kernel.org>
Subject: [PATCH v2 0/2] Simplify implementation of strscpy()
Message-ID: <cover.1797803692.git.alx@kernel.org>
MIME-Version: 1.0

Hi!

Here's a simpler implementation of the default arguments in strscpy(9).
It avoids having to build concatenated names, the ignored '...' in
__strscpy0, counting arguments, etc.  It's replaced by a quite simple
macro that takes two arguments, and picks the last non-empty one.

The DEFARG() macro used for this is itself using concatenated names, but
the API is more obvious, and the implementation of strscpy() remains
more readable.  Also, if sparse(1) adds support for __VA_OPT__() in the
future, DEFARG() could be significantly simplified.


Have a lovely night!
Alex


Changes in v2
~~~~~~~~~~~~~

-  [1/2]
   -  Reimplement without __VA_OPT__().


See the range-diff below.

v1: <https://lore.kernel.org/linux-hardening/cover.1793712214.git.alx@kerne=
l.org/>


Testing
~~~~~~~

(I've indented the output, to better see the commands.)

$ git clean -dffx
$ git log --oneline --graph v7.4-rc1^..defarg2=20
	* 2e46dec95bee (HEAD -> defarg, tag: defarg2) string: Simplify strscpy[_pa=
d]()
	* 8fe8d29579d3 args: Add DEFARG() to implement macro default arguments
	* 6628e7d4c6b2 (tag: v7.4-rc1, master) Linux 7.4-rc1
$ cp ../kunitconfig .kunitconfig
$ cat .kunitconfig
	CONFIG_KUNIT=3Dy
	CONFIG_STRING_KUNIT_TEST=3Dy
$ mkdir -p ~/tmp/defarg2
$ export TMPDIR=3D$HOME/tmp/defarg2/
$ ./tools/testing/kunit/kunit.py run "string"
	[22:25:48] Configuring KUnit Kernel ...
	Generating .config ...
	Populating config with:
	$ make ARCH=3Dum O=3D.kunit olddefconfig
	[22:25:52] Building KUnit Kernel ...
	Populating config with:
	$ make ARCH=3Dum O=3D.kunit olddefconfig
	Building with:
	$ make all compile_commands.json scripts_gdb ARCH=3Dum O=3D.kunit --jobs=
=3D24
	[22:26:08] Starting KUnit Kernel (1/1)...
	[22:26:08] =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
	Running tests with:
	$ .kunit/linux kunit.filter_glob=3Dstring kunit.enable=3D1 mem=3D1G consol=
e=3Dtty kunit_shutdown=3Dhalt
	[22:26:08] =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D strin=
g (28 subtests) =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
	[22:26:08] [PASSED] string_test_memset16
	[22:26:08] [PASSED] string_test_memset32
	[22:26:08] [PASSED] string_test_memset64
	[22:26:08] [PASSED] string_test_strlen
	[22:26:08] [PASSED] string_test_strnlen
	[22:26:08] [PASSED] string_test_strchr
	[22:26:08] [PASSED] string_test_strnchr
	[22:26:08] [PASSED] string_test_strrchr
	[22:26:08] [PASSED] string_test_strspn
	[22:26:08] [PASSED] string_test_strcmp
	[22:26:08] [PASSED] string_test_strcmp_long_strings
	[22:26:08] [PASSED] string_test_strncmp
	[22:26:08] [PASSED] string_test_strncmp_long_strings
	[22:26:08] [PASSED] string_test_strcasecmp
	[22:26:08] [PASSED] string_test_strcasecmp_long_strings
	[22:26:08] [PASSED] string_test_strncasecmp
	[22:26:08] [PASSED] string_test_strncasecmp_long_strings
	[22:26:08] [PASSED] string_test_strscpy
	[22:26:08] [PASSED] string_test_strcat
	[22:26:08] [PASSED] string_test_strncat
	[22:26:08] [PASSED] string_test_strlcat
	[22:26:08] [PASSED] string_test_strtomem
	[22:26:08] [PASSED] string_test_memtostr
	[22:26:08] [PASSED] string_test_strends
	[22:26:08] [SKIPPED] string_bench_strlen (not enabled)
	[22:26:08] [SKIPPED] string_bench_strnlen (not enabled)
	[22:26:08] [SKIPPED] string_bench_strchr (not enabled)
	[22:26:08] [SKIPPED] string_bench_strrchr (not enabled)
	[22:26:08] =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
 [PASSED] string =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
	[22:26:08] =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
	[22:26:08] Testing complete. Ran 28 tests: passed: 24, skipped: 4
	[22:26:08] Elapsed time: 20.432s total, 3.856s configuring, 16.407s buildi=
ng, 0.123s running

$ make allmodconfig
	  HOSTCC  scripts/basic/fixdep
	  HOSTCC  scripts/kconfig/conf.o
	  HOSTCC  scripts/kconfig/confdata.o
	  HOSTCC  scripts/kconfig/expr.o
	  LEX     scripts/kconfig/lexer.lex.c
	  YACC    scripts/kconfig/parser.tab.[ch]
	  HOSTCC  scripts/kconfig/lexer.lex.o
	  HOSTCC  scripts/kconfig/menu.o
	  HOSTCC  scripts/kconfig/parser.tab.o
	  HOSTCC  scripts/kconfig/preprocess.o
	  HOSTCC  scripts/kconfig/symbol.o
	  HOSTCC  scripts/kconfig/util.o
	  HOSTLD  scripts/kconfig/conf
	#
	# configuration written to .config
	#
$ time make -j24 | ts -s
	00:00:00   GEN     arch/x86/include/generated/asm/orc_hash.h
	00:00:00   UPD     arch/x86/include/generated/uapi/asm/bpf_perf_event.h
	00:00:00   UPD     arch/x86/include/generated/uapi/asm/errno.h
=2E..
	00:20:49   LD [M]  net/qrtr/qrtr-tun.ko
	00:20:49   LD [M]  net/qrtr/qrtr-mhi.ko
	00:20:49   LD [M]  virt/lib/irqbypass.ko

	real	20m49.178s
	user	430m58.835s
	sys	23m51.339s


Alejandro Colomar (2):
  args: Add DEFARG() to implement macro default arguments
  string: Simplify strscpy[_pad]()

 include/linux/args.h   | 14 ++++++++++++++
 include/linux/string.h | 22 ++++------------------
 2 files changed, 18 insertions(+), 18 deletions(-)

Range-diff against v1:
1:  be1057524eb2 ! 1:  8fe8d29579d3 args: Add DEFARG() to implement macro d=
efault arguments
    @@ Metadata
      ## Commit message ##
         args: Add DEFARG() to implement macro default arguments
    =20
    -    It needs __VA_OPT__, which is a C23 feature, but it's provided by =
GCC
    -    and Clang in GNU-C mode as an extension even without C23.  __VA_OP=
T__
    -    was implemented in GCC 9 and Clang 6, I think, so it should be wid=
ely
    -    available.
    +    This could be implemented in a simpler way with __VA_OPT__() --it =
avoids
    +    COUNT_ARGS(), CONCATENATE(), and PP_ARG_2()--:
    =20
    -    Here's a small example program showing how this works:
    +            // DEFARG - default argument
    +            #define DEFARG(def, arg)    DEFARG_(def, arg)
    +            #define __DEFARG(def, ...)  ARG_1(__VA_ARGS__ __VA_OPT__(,=
) def)
    =20
    -            alx@devuan:~/tmp$ cat d.c
    -            #define D__(x, ...)  (x)
    -            #define D_(x, ...)   D__(__VA_ARGS__ __VA_OPT__(,) x)
    -            #define D(a, b)      D_(a, b)
    -            D(1, 2)
    -            D(1, )
    -            D(, 2)
    -            D(,)
    -            alx@devuan:~/tmp$ gcc -E -Wall -Wextra d.c | grep '^[^#]'
    -            (2)
    -            (1)
    -            (2)
    -            ()
    +            // PP_ARG_1 - first argument
    +            #define PP_ARG_1(...)       __PP_ARG_1(__VA_ARGS__)
    +            #define __PP_ARG_1(a, ...)  a
    +
    +    However, sparse(1) doesn't support __VA_OPT__() yet.
    =20
         Signed-off-by: Alejandro Colomar <alx@kernel.org>
    =20
      ## include/linux/args.h ##
     @@
    - #ifndef _LINUX_ARGS_H
    - #define _LINUX_ARGS_H
    + #define __CONCAT(a, b) a ## b
    + #define CONCATENATE(a, b) __CONCAT(a, b)
     =20
    -+/* Expand to 'arg' if non-empty, or to 'def' if 'arg' is empty.  */
    -+#define ___DEFARG(x, ...)   (x)
    -+#define __DEFARG(def, ...)  ___DEFARG(__VA_ARGS__ __VA_OPT__(,) def)
    -+#define DEFARG(def, arg)    __DEFARG(def, arg)
    ++/* PP_ARG_1 - first argument */
    ++#define PP_ARG_1(...)          __PP_ARG_1(__VA_ARGS__)
    ++#define __PP_ARG_1(a, ...)     a
     +
    - /*
    -  * How do these macros work?
    -  *
    ++/* PP_ARG_2 - second argument */
    ++#define PP_ARG_2(...)          __PP_ARG_2(__VA_ARGS__)
    ++#define __PP_ARG_2(a, b, ...)  b
    ++
    ++/* DEFARG - default argument */
    ++#define DEFARG(def, arg)    CONCATENATE(PP_ARG_, __DEFARG_SELECT(arg)=
)(def, arg)
    ++#define __DEFARG_SELECT(x)  CONCATENATE(__DEFARG_SELECT_, COUNT_ARGS(=
x))
    ++#define __DEFARG_SELECT_0   1
    ++#define __DEFARG_SELECT_1   2
    ++
    + #endif	/* _LINUX_ARGS_H */
2:  31096484d9be ! 2:  2e46dec95bee string: Simplify strscpy[_pad]()
    @@ Metadata
      ## Commit message ##
         string: Simplify strscpy[_pad]()
    =20
    -    Remove the need for intermediate macros and COUNT_ARGS().
    +    Remove the need for intermediate macros, implementing with DEFARG(=
).
    =20
         Signed-off-by: Alejandro Colomar <alx@kernel.org>
    =20
--=20
2.55.0


--fwuytdvxs7smipab
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsoUIwACgkQ64mZXMKQ
wqlwww//eO6Qru2Bdva041BiOG8/bx9AuZiXJgugYVbyd7v7M743IBJ1fjGjfbdS
i3dR2/8Ltu6zsWCq56gThN2z0eabXuD7PMJdCxYrH2O8pmZIpi3ntjJ9SJpza4n8
jcZxBKbS7z/g6BRqdGX7PzzeRjO77hAX9cMnGzw93VwGxpRvlpSqm0vZ1THzn+gq
LnxxmL1qojgUJHLPSnChsmRWz6vCuSRAfbSMeQBmJNGwjT/4aAzZaaDZcul+D5FH
xafxSZOektf6ssaOMqXjHij1MS0PPzidgSBPrpHPSqvAASCYKmoN6U0gRrEOXAGc
3YsJ7P22AISTZcxFtnNH0XgevprEJWgQO4wxE2qgzRtKsmJO1+JdFeNXeOfvItK8
wgfoam/3Oz0wBpzfPpWegV/0FcJD1vihX2+/oJCkTqrTz9D4op8efSOnE/Feenst
sVX023KzXWFTIYNBkbS/kV981LC3lIKL7CNxPn0F2ZhDbdcyeRfmF80VYTB29H2v
lK/SABev0gZeM/umIZ3jE/JKFkvrtpI61RWYxCT8yBpJUgOXxGNJ5DHfrrE9vKjK
FjhhUgPIdpksdt8i38IhKih219qVjBEifT0xQVuV/dnTmNxWzNodM6TV8GJtObF9
j+QrQsimwFghm7dCo6/rAN0QbwvYgNDGbuRo+xZEOjmq1KaV/zc=
=hFir
-----END PGP SIGNATURE-----

--fwuytdvxs7smipab--
