Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804185;
	b=nyMvl8NeSrGjyWPzA5oFmadP5n5tsfgEayhZpqMni8eAY8VTAlHuHWKEEww5wLw3gLiS
	 bfVhtaQrfFM0KVaNNZVYTZcxAifAhXwz3+dxmquwUYBsOfMKGZVkLjGRzGFSStFTfDSBs
	 fL2ztAwypLBNEgGwJ1xas8g90aAR82oGqt2wMSWMB95eRiw8f7IsIchkSsE/7BAOV4MHa
	 q/GsTjIP537QlfJHSocEt8MkzUON8RyVCJy7dGS45f+upO/okKmQp9cRqRgvoGUnIv3pS
	 WiDD5TWVdv7ZV2SuuXOxNjM4hoe+aVgAaG8grTYin2CazZon1ltmZCRt1V1Dlo3YlKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804185;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:X-Mailer:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Xo3R6XA44MaWJAfFKHvhevEVCpw2hF9TvpWgxMZityw=;
	b=tPwb+qvC5C7gaxBILQuSTQTQDlRNbWN5EXYBv6NLN7yi4kmlfHlZtxXwju8ic1HVgxWi
	 SohwnPskgOOyilMrgY8lPJFk3oIdUOkX4xuo3968xqRL82VzT+L+8degClMEnNlZ+Qs27
	 mgMsvdAPSzv8y5ujkA7xJsCvkunoEM7cc6DzHQALKGaWmLm+Wg6XjGynpWB4pZEpYduDM
	 eRmRiyBpnyYKf4FkET4yD+lANyxlgv6QtkTFZc+ICCuadpXSQxKMBn8xwo1modFq5e/vm
	 VZb+0nVhPfkfRDk6NckjwOkEf8iydGmx96qN60fxMDb6pRHZo+R+iexFI6IgVGoyjDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kV9QXcWY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02807606A31A
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 22:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kV9QXcWY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2DC41F000D9;
	Sun, 20 Dec 2026 22:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797804184;
	bh=Xo3R6XA44MaWJAfFKHvhevEVCpw2hF9TvpWgxMZityw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kV9QXcWYy0FDCfE80c/RQzH1uUh0t2+C7qdH2XPZAi3V08unH/9wiRRCcZUnzcViL
	 heCPZjn4AZOAZ2QJ2Hy3K1bKpCmJQyn8dKqn6bDZbXP5VUeAyDK6eFta3yhGHO8Ccf
	 EAJPae55jMH67COLwunYdLVMxsXZRV3mgaZSp8wxvsMrr4BfgFLhXHlmnCcYqm8ko6
	 /ZqJrfl7Vwe/mKEqAxo4viGDBEWS57w8qmEXAs5+Wl01AEpRoKVTnwc0JezGbBt2TT
	 EvoY82OEr7h7G6J69KyF2ABcbIFBias7Q8uS8dmPiGXRMIT/VT6DolBUYdd6Rz4T2Q
	 omIua5RC1BehQ==
Date: Sun, 20 Dec 2026 23:03:02 +0100
From: Alejandro Colomar <alx@kernel.org>
To: linux-hardening@vger.kernel.org
Cc: Andy Shevchenko <andy@kernel.org>, Alejandro Colomar <alx@kernel.org>
Subject: [PATCH v2 1/2] args: Add DEFARG() to implement macro default
 arguments
Message-ID: <8fe8d29579d30ef8b89cf0be786d7f49caebd043.1797803692.git.alx@kernel.org>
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
	protocol="application/pgp-signature"; boundary="sjo77mwsoe3txno3"
Content-Disposition: inline
In-Reply-To: <cover.1797803692.git.alx@kernel.org>


--sjo77mwsoe3txno3
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx@kernel.org>
To: linux-hardening@vger.kernel.org
Cc: Andy Shevchenko <andy@kernel.org>, Alejandro Colomar <alx@kernel.org>
Subject: [PATCH v2 1/2] args: Add DEFARG() to implement macro default
 arguments
Message-ID: <8fe8d29579d30ef8b89cf0be786d7f49caebd043.1797803692.git.alx@kernel.org>
References: <cover.1797803692.git.alx@kernel.org>
MIME-Version: 1.0
In-Reply-To: <cover.1797803692.git.alx@kernel.org>

This could be implemented in a simpler way with __VA_OPT__() --it avoids
COUNT_ARGS(), CONCATENATE(), and PP_ARG_2()--:

	// DEFARG - default argument
	#define DEFARG(def, arg)    DEFARG_(def, arg)
	#define __DEFARG(def, ...)  ARG_1(__VA_ARGS__ __VA_OPT__(,) def)

	// PP_ARG_1 - first argument
	#define PP_ARG_1(...)       __PP_ARG_1(__VA_ARGS__)
	#define __PP_ARG_1(a, ...)  a

However, sparse(1) doesn't support __VA_OPT__() yet.

Signed-off-by: Alejandro Colomar <alx@kernel.org>
---
 include/linux/args.h | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/include/linux/args.h b/include/linux/args.h
index 0562dc51435e..5eb7fb9b563f 100644
--- a/include/linux/args.h
+++ b/include/linux/args.h
@@ -25,4 +25,18 @@
 #define __CONCAT(a, b) a ## b
 #define CONCATENATE(a, b) __CONCAT(a, b)
=20
+/* PP_ARG_1 - first argument */
+#define PP_ARG_1(...)          __PP_ARG_1(__VA_ARGS__)
+#define __PP_ARG_1(a, ...)     a
+
+/* PP_ARG_2 - second argument */
+#define PP_ARG_2(...)          __PP_ARG_2(__VA_ARGS__)
+#define __PP_ARG_2(a, b, ...)  b
+
+/* DEFARG - default argument */
+#define DEFARG(def, arg)    CONCATENATE(PP_ARG_, __DEFARG_SELECT(arg))(def=
, arg)
+#define __DEFARG_SELECT(x)  CONCATENATE(__DEFARG_SELECT_, COUNT_ARGS(x))
+#define __DEFARG_SELECT_0   1
+#define __DEFARG_SELECT_1   2
+
 #endif	/* _LINUX_ARGS_H */
--=20
2.55.0


--sjo77mwsoe3txno3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsoUJUACgkQ64mZXMKQ
wqn3HQ//czirfU4XeW9qqpZb8BCL+EdqjFN8CV/IkYdCaIbPsKckuOvHpr/eXXIj
djZ9H94+qXR8R7l0t79+Buyd1AGKjb1J44tYBR2VNKGA6KPDx/U41sVMRLXznvWP
JWsXOJRsgiRLj6+OLeoFSlaYSAY2i8MP2U3UYmCk7+jG0J8wI4m9Gwd2WvTZTVs5
9Z8f/BcgUaJy9eX6T5fKyPcnlF30JLRVEbzlRK/yQfQY8k0xbJOa2e5WcSPagKEY
slZsb/v+Cxj7G3EdKocukMexoXr5LBKDaq3gNL2mKMkJlcbvxfOFpdx2owJ49YDP
XUWjQlPwhFvD8XzrH44Zb0hecOoMXu2C5xe3VCLsAvDYKU5DMzBzhLHW4sGBIdd+
FLo2qu+AOjUezOY2OITGqpnk5AHm3h2iAlo8Bpp50ZaM7nnGiWRaGG8+UTvuwOp6
ORRuOIdrf5UQHzRrqbr6Xk5Ed9S2fK/FTdHx9pXayB/Bt2Kl++4YMBwGqIKVA82j
z0OH3DPj9RUchBAsq7JZaErZchS0/MW/FNdnl6JBHpIxHRcRNn4JqxD0YkyEsQD0
v77f1Sq8e/ib6aMkMmfEAM+rR1Ge9256jM9aq5OmvE8duAzHsR1Zj0BCtSwJPPDR
G08fef5PTS4Req9q4szgGHYMhVZgBn0XccC2bJMSosPkFt+TNOw=
=+hX3
-----END PGP SIGNATURE-----

--sjo77mwsoe3txno3--
