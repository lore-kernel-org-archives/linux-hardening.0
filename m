Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723637;
	b=NXCUT/aHqGx+bCuvHLaDEy26BSqSiEdT8WAdpB9ZRZ/jmfgHFUpFrDxzG81PyCvd3gAm
	 Ea8vxfDkohzIfADpeXvhhi8o542R1lG2MLjoCGs/v5iQZ5o4VmiPGkUK3Q3KOI5LndPjg
	 GdyLkRJ7IVtM5zOm9oppEM3ApzjpezU5R+YkBcaLauJZbMTy4c0P93ygM044vNoT5srcZ
	 rkUbinh9MgF4Mf4QkEM6HcWDcUCiRu1Fm1Is+Ptv8BoJ9o1UCZG1o5voRwqkDD+ka76dc
	 Ud5NobdQZYB17DUtRcXd7KN023FiEaF/qCyous96VsGVHKlSLfi9emKEA+XqXoDO8YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723637;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xEcerDR4iEcU7p6T9s7NQOiM9ZqW9/X7SeDeH/jgLvc=;
	b=P8ql14w2Sc5nalEzheTzADsUbW1uptVh22OY4BEX1U/pBI1AvPK4vcu7P4iH/ijb/Ntz
	 bcDsEYAHrskEwlfBemIn7RHRL60iIE1AnqClqxKvVHZK3qkbVEWFMjFLHu6OVCRptcLUd
	 bLTyT0MghGMVwvIUntp57encrB4EV1lmYdUFZUlf4ene5lpbnuMglb4oOnzgkAP9V14PZ
	 YuJGQ+zLXLv0QxHu5og50hTTXfiphvgwJ/+9Dl+9q/wv4qIiUASXtVP34/3MlRwfMqDYS
	 p00VNjPfislcXEQTym3l0oGEJv7vvybh4SLIY/0Tp03XBKAijwgr5/YFhLbPk5aLrVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFM04QzD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C41606A31F;
	Thu, 31 Dec 2026 13:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFM04QzD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 748F11F000DA;
	Thu, 31 Dec 2026 13:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798723637;
	bh=xEcerDR4iEcU7p6T9s7NQOiM9ZqW9/X7SeDeH/jgLvc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dFM04QzDOygsBYpehkBP7Iffk8NkA52jhkyFe+yQTwBmGx9A+EAixAK7Zcfo4MrsM
	 1PhKqigoteSq/yTpEMYyAmaq+8f9H0ywZFndXk8w5fIV4lFnKaMU+8XsH+YnZ1wvrA
	 YbN09RW415xLUpNFBAotsRZGVmSCtuWWRYorlra+CB3N/MRezs5rPx1940DAHt54kE
	 LgSuDweL8tgQWgvEhZgMhf0rSrEcfLr1X9RBKKHbKTbeQBFPghP4j4yRK0uNzccpwb
	 wBmR19VOpIf92dQnuarpDbhROr8cmIhXa2lumuel8jHJbQV59ljzvRNW+6RNYh4GCL
	 /FX3jRVNx4Ovw==
Date: Thu, 31 Dec 2026 14:27:13 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Magnus Lindholm <linmag7@gmail.com>
Cc: richard.henderson@linaro.org, mattst88@gmail.com, 
	linux-kernel@vger.kernel.org, linux-alpha@vger.kernel.org, linux-hardening@vger.kernel.org, 
	kees@kernel.org
Subject: Re: [PATCH 2/8] lib/string_kunit: check strncat() termination across
 word boundaries
Message-ID: <azZXVgQxXntNzMxv@devuan>
References: <20261231124614.1639465-1-linmag7@gmail.com>
 <20261231124614.1639465-3-linmag7@gmail.com>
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
	protocol="application/pgp-signature"; boundary="gun72uqatli64rgf"
Content-Disposition: inline
In-Reply-To: <20261231124614.1639465-3-linmag7@gmail.com>


--gun72uqatli64rgf
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Magnus Lindholm <linmag7@gmail.com>
Cc: richard.henderson@linaro.org, mattst88@gmail.com, 
	linux-kernel@vger.kernel.org, linux-alpha@vger.kernel.org, linux-hardening@vger.kernel.org, 
	kees@kernel.org
Subject: Re: [PATCH 2/8] lib/string_kunit: check strncat() termination across
 word boundaries
Message-ID: <azZXVgQxXntNzMxv@devuan>
References: <20261231124614.1639465-1-linmag7@gmail.com>
 <20261231124614.1639465-3-linmag7@gmail.com>
MIME-Version: 1.0
In-Reply-To: <20261231124614.1639465-3-linmag7@gmail.com>

Hi Magnus,

> Date: 2026-12-31 13:45:24+0100
> From: Magnus Lindholm <linmag7@gmail.com>
>
> A zero-filled destination can hide a missing NUL when strncat()
> appends exactly count bytes. Seed the next two bytes with nonzero
> values and check both the terminator and the following byte.
>=20
> Vary the starting offset so that the last character and the NUL
> land in different words in one iteration. On Alpha with
> CONFIG_ALPHA_EV67, offset four fails without the strncat() fix.
> The test also passes on UML, i386 and x86_64.
>=20
> OpenAI Codex helped develop the test and ran it on Alpha under QEMU.
>=20
> Signed-off-by: Magnus Lindholm <linmag7@gmail.com>

Reviewed-by: Alejandro Colomar <alx@kernel.org>


Have a lovely day!
Alex

> ---
>  lib/tests/string_kunit.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>=20
> diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
> index 0819ace5b027..9ecce617b843 100644
> --- a/lib/tests/string_kunit.c
> +++ b/lib/tests/string_kunit.c
> @@ -595,6 +595,23 @@ static void string_test_strncat(struct kunit *test)
>  	KUNIT_EXPECT_STREQ(test, dest, "fourAB");
>  }
> =20
> +static void string_test_strncat_alignment(struct kunit *test)
> +{
> +	const char src[] __aligned(8) =3D "d";
> +	char buf[16] __aligned(8);
> +	int i;
> +
> +	/* The appended byte and its terminator can span two words. */
> +	for (i =3D 0; i < 8; i++) {
> +		char *dest =3D buf + i;
> +
> +		memcpy(dest, "abc\0!!", 6);
> +		KUNIT_EXPECT_PTR_EQ(test, strncat(dest, src, 1 + unconst), dest);
> +		KUNIT_EXPECT_MEMEQ_MSG(test, dest, "abcd\0!", 6,
> +				       "destination offset %d", i);
> +	}
> +}
> +
>  static void string_test_strlcat(struct kunit *test)
>  {
>  	char dest[8] =3D "";
> @@ -902,6 +919,7 @@ static struct kunit_case string_test_cases[] =3D {
>  	KUNIT_CASE(string_test_strscpy),
>  	KUNIT_CASE(string_test_strcat),
>  	KUNIT_CASE(string_test_strncat),
> +	KUNIT_CASE(string_test_strncat_alignment),
>  	KUNIT_CASE(string_test_strlcat),
>  	KUNIT_CASE(string_test_strtomem),
>  	KUNIT_CASE(string_test_memtostr),
>=20

--=20
Alejandro Colomar
PGP fingerprint: A9348594CE31283A826FBDD8D57633D441E25BB5

--gun72uqatli64rgf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAms2WCUACgkQ64mZXMKQ
wqkxAhAAtz5/8BYgW5+uTWoGKDRB7mhwDWPAHt7q4j/tmBlEtbTbGPA6mS8GGYB5
uwfOxMOdHztPmKCzcNVlOduLrUgQdEbuwx4N3yLXmiPBlUP9OwpBNCV5r5N/uwPY
gAteAteodPCJddfqP5jzGIsNe3xvlnWUzptSRg87pwDzIjW+RqtL6Yh3Unk0cqJ9
RYDIqPgo5uPzKd20tC4NRZ5nI/VmIVznY83pMTXskk0Fp9yZ7Q68M55nr//GZ10p
EO0x49/SlreTdBS8nRAPjvA35+5PmL2uypV0uuAxJAKkH3l/oBIeDJMkmyo/pqNf
IECOtiG5nKt8uUNlWpC6pKxzeDTbG2LaoIOgAiPri14a1xopRw+xHuk+232wwf4W
rCuKs0utHlr9lRXCniIDE5We3AM8It5xpVz7+NPM+s8dsHuc/aywRD2HNf0oiI7q
8ipoo04Ju9Qt05Z0TZpNwC95xkomHPytYz7Al26ba2X6MQoxycY8XOb2nUa72kcm
9j+Nf+tUFvE91LreENCQBegsHUb4G4+2JEIg+MlUHwX9A44xRTKEdbjnuRge+KJZ
YgLOnScqwcndO3RSIhHmJLlLAuhaNvq90pykmnTCDJMH8HYU/QDiTcZvXUTXh/Bo
Hq1tk22LJ9vVJ0GhD7nULNmpmTIRF3QltHBCmXQKKz4zTUxdL7o=
=fozs
-----END PGP SIGNATURE-----

--gun72uqatli64rgf--
