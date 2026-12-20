Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804187;
	b=F51twNKcTQo6UM5czmrWtYOo6dvL5ptXiUuHfx5PNkcXIDXru3+hD0QIUTSM2PnYtdWy
	 2J5WWqPH31vw/LtA4/KH+PSkiQZiSDRwSdgxxEbzFx7qt61F8MgnmdnvfA+gkfJiXyy0d
	 +gGUvWpM+odw7q2tT5niL8Li/IozJPJAPzWgqdkWBlADTZv/d/7j0q3l1qcb7DE34gdKt
	 IBbJwUqyaxxGP3xUwKPWOzgDkdsSIhhbq9iGQ1OhAnk8py666Qu88pL06HpD9Rin3gXDr
	 gavca7+K403d50bWrf7nRViyjkp9fakYqwbYSO2kTnmcK0KZPIwW1Xi0gdc2mvC+A5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804187;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:X-Mailer:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WuDoMBXD60wdskzEScfiJw6NM7surS8piXaYcUe1zyQ=;
	b=Bx+8acKE/5cCnAaeHJ88KFn1tFkW8sPH4C/YX+QTQrtc/uTYD3zJ8i4QigkJbTNPB5xV
	 MbOsBu5RlfT18sIIPrbaBDCKcNlgSFa/L5PEzb6Kwb8I8sNaVo5Vvk8WB9hZbhKFqL1xi
	 cdC3cv973h4XeDLMRzquN/jKiIMFzg4HeusZ7QjInygv1odtAAYVCrXlFYQ41uxs9t5zX
	 zovap0/JYPdYqQjhYrtuT1meKcW7/bwR6wXRBonCW7GxpZov2SdTrFeP48wyJkf20yWc+
	 AIWL8gML/OMgzw+V94oCSxJWb8ab6/xGd4Nl8Xzz5xa2ESddXQ+poBA7wh599vrPciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BO4aBkyC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D04606A31A
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 22:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BO4aBkyC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDF971F000D9;
	Sun, 20 Dec 2026 22:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797804187;
	bh=WuDoMBXD60wdskzEScfiJw6NM7surS8piXaYcUe1zyQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BO4aBkyCDtYOXuJj+0a781aBx362HrAkw3RGjZZ6nbuxeEajHQ1nSE2emae+KC6+D
	 EQz+H/M54IfYBdW2GXNcx6+exMARE+nK8b+RuE2lw6z9y9RWQ2e1TzsePGropq4Wps
	 Vli9xFjWlPxp+2wkLMbUsIYj0fdkkcq5PBvE8aXohe608xzG9lQBVpkxpktWRzGQ/V
	 YcZSS89gl6GQ/3p4TsBrHpGLyyoZTcuj/8BBgLhdkByxFQ+A2wd103xhOiGb7IVaiA
	 SpV95OYK5/RupxQHN0IEcVM7hvoYCYkdaK8auImoWD1L0JL/GI+PN/KPjVq/8TAV2H
	 3iktwnYay/vaA==
Date: Sun, 20 Dec 2026 23:03:05 +0100
From: Alejandro Colomar <alx@kernel.org>
To: linux-hardening@vger.kernel.org
Cc: Andy Shevchenko <andy@kernel.org>, Alejandro Colomar <alx@kernel.org>
Subject: [PATCH v2 2/2] string: Simplify strscpy[_pad]()
Message-ID: <2e46dec95bee33c27d025bbaba2ad693b7723c65.1797803692.git.alx@kernel.org>
X-Mailer: git-send-email 2.55.0
References: <cover.1797803692.git.alx@kernel.org>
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
	protocol="application/pgp-signature"; boundary="lxqp3bzfnuqc6rge"
Content-Disposition: inline
In-Reply-To: <cover.1797803692.git.alx@kernel.org>


--lxqp3bzfnuqc6rge
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx@kernel.org>
To: linux-hardening@vger.kernel.org
Cc: Andy Shevchenko <andy@kernel.org>, Alejandro Colomar <alx@kernel.org>
Subject: [PATCH v2 2/2] string: Simplify strscpy[_pad]()
Message-ID: <2e46dec95bee33c27d025bbaba2ad693b7723c65.1797803692.git.alx@kernel.org>
References: <cover.1797803692.git.alx@kernel.org>
MIME-Version: 1.0
In-Reply-To: <cover.1797803692.git.alx@kernel.org>

Remove the need for intermediate macros, implementing with DEFARG().

Signed-off-by: Alejandro Colomar <alx@kernel.org>
---
 include/linux/string.h | 22 ++++------------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/include/linux/string.h b/include/linux/string.h
index 6cb5cdd01158..b17c7b9d8bc9 100644
--- a/include/linux/string.h
+++ b/include/linux/string.h
@@ -69,22 +69,6 @@ extern char * strcpy(char *,const char *);
 #endif
 ssize_t sized_strscpy(char *, const char *, size_t);
=20
-/*
- * The 2 argument style can only be used when dst is an array with a
- * known size.
- */
-#define __strscpy0(dst, src, ...)	\
-	sized_strscpy(dst, src, sizeof(dst) + __must_be_array(dst) +	\
-				__must_be_cstr(dst) + __must_be_cstr(src))
-#define __strscpy1(dst, src, size)	\
-	sized_strscpy(dst, src, size + __must_be_cstr(dst) + __must_be_cstr(src))
-
-#define __strscpy_pad0(dst, src, ...)	\
-	sized_strscpy_pad(dst, src, sizeof(dst) + __must_be_array(dst) +	\
-				    __must_be_cstr(dst) + __must_be_cstr(src))
-#define __strscpy_pad1(dst, src, size)	\
-	sized_strscpy_pad(dst, src, size + __must_be_cstr(dst) + __must_be_cstr(s=
rc))
-
 /**
  * strscpy - Copy a C-string into a sized buffer
  * @dst: Where to copy the string to
@@ -108,7 +92,8 @@ ssize_t sized_strscpy(char *, const char *, size_t);
  * truncated.
  */
 #define strscpy(dst, src, ...)	\
-	CONCATENATE(__strscpy, COUNT_ARGS(__VA_ARGS__))(dst, src, __VA_ARGS__)
+	sized_strscpy(dst, src, DEFARG(sizeof(dst) + __must_be_array(dst), __VA_A=
RGS__) + \
+				__must_be_cstr(dst) + __must_be_cstr(src))
=20
 #define sized_strscpy_pad(dest, src, count)	({			\
 	char *__dst =3D (dest);						\
@@ -143,7 +128,8 @@ ssize_t sized_strscpy(char *, const char *, size_t);
  * * -E2BIG if count is 0 or @src was truncated.
  */
 #define strscpy_pad(dst, src, ...)	\
-	CONCATENATE(__strscpy_pad, COUNT_ARGS(__VA_ARGS__))(dst, src, __VA_ARGS__)
+	sized_strscpy_pad(dst, src, DEFARG(sizeof(dst) + __must_be_array(dst), __=
VA_ARGS__) + \
+				__must_be_cstr(dst) + __must_be_cstr(src))
=20
 #ifndef __HAVE_ARCH_STRCAT
 extern char * strcat(char *, const char *);
--=20
2.55.0


--lxqp3bzfnuqc6rge
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsoUJgACgkQ64mZXMKQ
wqmuWQ//U9cpDWg7oL36ObKKw0c9oAFcu01nqLdEBDW9VyXvrN4E0qzYPHWCbGcf
PnE7UKkR4zWwMlqZWDANh4/4x2E1n5n9yb9PVAM77w24Hqhqnjqm/dotuoJVsbn4
oQFw031A1y3PGCdNrI2B1YlE3UpDLE35+/nGiGKk6RWNgSz5dtw0zKgfDKNSFA5C
G3q71IF37XJ8JzPS2t0X6vd5SGsBbj+S3g71ViG2ay3vY6y8D7kKTKB6pVX2GRzQ
193utjUfZtygLl/sc5XXxxlCYjQYMEhho2UEYQcRbadF3+jDDfz0EcqdQq4NBhtZ
SxdZVDlJOe0CFvnBA8HwFziJNOJEBwag5e7VI9y3dx/5TFOVD9Vr2AfzSM5+NVen
Bjw8y1lf0WbqxB0CzhTYDQbNmxq4rfIUgLFVzekW9LpHJaVnvWeSadSe9Ghh1fSL
lBC5H7uJX//egDrdquneFa0gjitl9+7PCs/reJkuIKl7nWYTKzuHLy54PDEv0BBt
+lxDbYz2jv8c34sQJpshPdVt5LWEOgwtLzfUNDKyjzSMhbu5Ot3AGM+BXco1vO6A
GOdfVW/VXpil4MuOrompjHjmc546DJ2W0nqEOGYAFRgXps9LCy8Jy1WKoaaDBcHZ
ZuhoRTWH58ps3i2Kg3DCPuaTpvYNwaeIZGjxB7Pyz6yENDkpwfA=
=/HLk
-----END PGP SIGNATURE-----

--lxqp3bzfnuqc6rge--
