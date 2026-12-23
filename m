Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027474;
	b=BofZtJjMoeaKvHRBBEu9OV0YMw4CpiyxMByWWTyEjoTkASQDjiDYuy9yNAW4gYtAv3Eu
	 paNC1bbRn095XYQDH/KF6F7vB462r/MjfXaArE/aPnE0aoj1Y3GKGEEV/bnqLkLCbN+5w
	 ufzoxwiNGUtrm2RB2dPVJdYWW6HZZruCXUHRtQuIT0bdY+HiGTZzunVA4YH+itePIikLP
	 /LgPzU7qheePtRWUaaMZQ85HySRynKvCcTzhrJx2hJTdUP5VaFLBtgc3kFHVvC8UgaUQZ
	 2Llb5rzxZRNDjCsfla9hh7FTxewprejXS6CyaARYtgkdhDriNU8GxYj8ItBkN3QJdYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027474;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b0yM/jWujcmiYOpc165A5G7fkcbpXYpjq2wH6Ef9xho=;
	b=Qe0Zrd7oRL+aM5ei2vboP478iJWI9nHpD/h3lokOg9v3kfXImKvhE36Ukp5hANqnZkt6
	 T1okR7bGs1tIOqJ35D5khnCeM5swh7kXAzp/v80BrTusTA55f3K2Pi3r4N/vHxAwZ0f4o
	 VZG8BmdijbxIRqIO9Y2+ta0fzKCmy8bXA4BUMNO/k2k6e51fK+fZLW/+qHDumjxrNrpXr
	 7qdBMLwl4Jo2qef4PIp9aO5z22gdl2njHcFakeb7Cf+bT8Tw55UjE6Ui8fonpIyhHCKI8
	 OHVuiKYde3TBINID12JueNKLQxe4enIy/AXIuaFT8/kwpQ7h3DNp1pXuAtagmFJvHNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/C3ztNj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20980606A31A
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 12:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/C3ztNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09AE41F000D9;
	Wed, 23 Dec 2026 12:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027473;
	bh=b0yM/jWujcmiYOpc165A5G7fkcbpXYpjq2wH6Ef9xho=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l/C3ztNj0rEHqflE/B8RgPHz2lmnIi7xk5bVM0/tr1/zzjZk1jrAv/Eenr4TuiTt8
	 lCXnAu740PP6HnrsNSsj7pSLyjn3yG54BQf+qVBDGA/sh1le2VNlmGbJYBurTJsvmi
	 bJVLt9QYDxX5GAvta/juJPrTmAgCjez7gRga5Of2ro4vf9IyEkqBM8Bsh9EIvG5jKe
	 lhIAsoIF0CMS4m52J82WWDN2gyLOpY/gWhoP/mTncb8u+9b4/XXJzJ0e8U70+OdwKr
	 9LRQvm5nqAtBW9OTqsnF5/Y3l3iqhSZgsEtSJNypT3idtXWMptWxNqjqimIaU7jdQq
	 tXoegLrCVzz6w==
Date: Wed, 23 Dec 2026 13:04:29 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: ramsha <ramsha@medios.digiscrypt.com>
Cc: linux-hardening@vger.kernel.org
Subject: Re: [PATCH v2] wifi: mwifiex: debugfs: bound multicast list in info
 read
Message-ID: <ayu4okkaQzXhc8xF@devuan>
References: <4be76588cfa547849a6d38847b044108@medios.digiscrypt.com>
 <CAHUbcTMDGVr01n+Fakt6GV4S6T1Pa3ctASSCDEk_-6SuBNLcpw@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="ucuvkesy2vukkfx2"
Content-Disposition: inline
In-Reply-To: <CAHUbcTMDGVr01n+Fakt6GV4S6T1Pa3ctASSCDEk_-6SuBNLcpw@mail.gmail.com>


--ucuvkesy2vukkfx2
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: ramsha <ramsha@medios.digiscrypt.com>
Cc: linux-hardening@vger.kernel.org
Subject: Re: [PATCH v2] wifi: mwifiex: debugfs: bound multicast list in info
 read
Message-ID: <ayu4okkaQzXhc8xF@devuan>
References: <4be76588cfa547849a6d38847b044108@medios.digiscrypt.com>
 <CAHUbcTMDGVr01n+Fakt6GV4S6T1Pa3ctASSCDEk_-6SuBNLcpw@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAHUbcTMDGVr01n+Fakt6GV4S6T1Pa3ctASSCDEk_-6SuBNLcpw@mail.gmail.com>

> Date: 2026-12-23 04:29:40-0500
> From: ramsha <ramsha@medios.digiscrypt.com>
>
[...]
>=20
> Fixes: 5e6e3a92b9a4 ("wireless: mwifiex: initial commit for Marvell
> mwifiex driver")
> Signed-off-by: Ramsha <ramsha@medios.digiscrypt.com>

Reviewed-by: Alejandro Colomar <alx@kernel.org>

--=20
<https://www.alejandro-colomar.es>

--ucuvkesy2vukkfx2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsruM0ACgkQ64mZXMKQ
wql7yRAAtizbSoY1+Cu4C6AoCrNYOA1gKTI1OMaDPgP69DMKNFfgrAE00/Ol4bQg
naaTn+mX3wiAC5DfwUDd5Ce0hamkReAti9BbJcjl+YkynNZebNSOMscWioOhvWNf
VDiLjxBlOMdNNLA9rsjQTemO1K1eCpYwMaUavS4reoJrufczvmyELZQKzmXici1Z
bQwhI+WbftLZOf6hvObL00lcnIAl8anTZB57QITH6Lr9o74q5olAc245maoy5128
NPKUDNYNHo9oRi5VL9tH/Jz4ckpEJSd7gEXMvLDZc6uoUtgyeKXj1PApoSXLVQEi
S5ypyGtb+vMD2yWqQyZjgpNlh/VSR0WQimTLtZn+gRbfquNgfTIIKLDokTultD4J
kiDgmJc4NAiHTL5pPrTluUUk0OSR4CcNRn7j45aEvE5ZwPLH0NSF0oWWDp1jiNGw
qedxJBQJxiDrz/gmJ3aLha093HlXvgwxj5NnaUUv9B778SU4XV/dBVmn652vSVpY
CT2rjgWv8qRPy+AjUvcgaOBBXG6UjCCSb7IlhR4GeJw2cEjxhwXWtvHp07SRq33Q
nOFKP+G8OQqZfEwSOdqhgn0f7UJ9V9q2fQdxioGiF+Abh46dUNy2FVUOLWNK4BRa
qWC+8+O/aCdnpR+IafqLnIYtqjRRYP61fV6h7uRfMX7GmiUUMtc=
=S7kO
-----END PGP SIGNATURE-----

--ucuvkesy2vukkfx2--
