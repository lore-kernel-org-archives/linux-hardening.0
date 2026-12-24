Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116469;
	b=o0dqqGoeVca6jrwIl5Q3hlIKozUOR0u4hTh0s1E6erSEUStulelTQ4RYxtYYZUNtoyVT
	 XuJiSYNknj6ghZY87XgsCb5qh89rlZVdnS7+aWXFErdjpPc1obOS9DArZJNRpsKPzsry5
	 jxi486Y2siFB7RHW48GwFBH0vu1AX44fyzVXhviHv2xOs9bNS4c1+V/ONu9n5rEUeCReQ
	 FVyL/SxBPuRNJwxUTwJxUF+a41EBPQHqOdS3qNnlMXWCuRuwpVEv+99CBg4U/SdwOn22V
	 74dweHdzH0mgQqC2s4ZF/9aUD1U2qL8ijbMRyZcP4XfP/Z211mZLyM+f6ygwZtyhLdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116469;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BRXmUBBMfAuEMywEBCrKNgB3A7CWk45mqnxpOw7S8zA=;
	b=LFAXQN73UuvQVgv9iDWN+7Y5OnTqgW1DRhiNBpIs+k/ST7FzDM0dzZBNrpauzkUVUcXj
	 R+EKqvWg8mnf0JvKpQEfFfnlr/xuvy6jL7yTIZlOCfBmoKNsqP3GRDZ/WjAKmKUR7bAan
	 MpgZG48zGJqFObZ2JFn/bgilJTqTn9uqsFYqDUWLOlA6QK74L1enhoRUytGjsA+5Hd9Yw
	 MkMMDQwCiSvL/+9r0PKYfmAYYWPDGs09TsZutZ08zmiZgsNB1UzBVf7Oodx169jXmzg8o
	 0Uw3gyGz6U/ieJDlCNSNKROc96MQLerAGplpP1farCM9w+41ZLJUO7UHl/+4bkd9tEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMh9qmqJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07560606A31A;
	Thu, 24 Dec 2026 12:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMh9qmqJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620861F000D9;
	Thu, 24 Dec 2026 12:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116468;
	bh=BRXmUBBMfAuEMywEBCrKNgB3A7CWk45mqnxpOw7S8zA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FMh9qmqJJooZqlcqzqsy0S/azvAQa+Bo3/5v1hoM9f+PSTJOEHg7cQEeXx9fr2RQa
	 8p9kwxqniEbeGZaK6JIo2i6pB8WFF0CQDnJYM9Io5jF7B2Z6+OezyUKiwm9xpkpXmK
	 OmpWnJYYaEwxlZxeBQc4l3l/7YQ/GutymOBi8TWhE5G0a/z4zfWmt4z81YfUUKuxTu
	 fgzBlUYJaXSGMDH49cvnKT+vYMsnr65PahOQxulZivIM0c13o/Ryu75eGW1BpTvSZE
	 r3d0vojUKU1wyYIxNwsRBgpyCXQr50N7hvfKNOcxstbYmtuhq7qFlttyV//3nyE4Ld
	 YV+sUIG7twAPA==
Date: Thu, 24 Dec 2026 13:47:43 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Cc: arend.vanspriel@broadcom.com, linux-wireless@vger.kernel.org, 
	brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, 
	linux-hardening@vger.kernel.org, morbo@google.com, kees@kernel.org, justinstitt@google.com, 
	pkshih@realtek.com, alx@kernel.org
Subject: Re: [PATCH v3] wifi: brcmfmac: Replace strlcat() with snprintf() in
 brcmf_fw_alloc_request()
Message-ID: <ay0T78UUXkb-ddjF@devuan>
References: <20261224080315.16715-1-nikitash.mariiaw@gmail.com>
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
	protocol="application/pgp-signature"; boundary="l6va62rwr6rdoeq3"
Content-Disposition: inline
In-Reply-To: <20261224080315.16715-1-nikitash.mariiaw@gmail.com>


--l6va62rwr6rdoeq3
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Cc: arend.vanspriel@broadcom.com, linux-wireless@vger.kernel.org, 
	brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, 
	linux-hardening@vger.kernel.org, morbo@google.com, kees@kernel.org, justinstitt@google.com, 
	pkshih@realtek.com, alx@kernel.org
Subject: Re: [PATCH v3] wifi: brcmfmac: Replace strlcat() with snprintf() in
 brcmf_fw_alloc_request()
Message-ID: <ay0T78UUXkb-ddjF@devuan>
References: <20261224080315.16715-1-nikitash.mariiaw@gmail.com>
MIME-Version: 1.0
In-Reply-To: <20261224080315.16715-1-nikitash.mariiaw@gmail.com>

Hi Mariia,

> Date: 2026-12-24 00:03:14-0800
> From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
>
> From: Bill Wendling <morbo@google.com>
>=20
[...]
> -			if (end !=3D '/') {
> -				strlcat(fwnames[j].path, "/",
> -					BRCMF_FW_NAME_LEN);
> -			}
> -		}
> -		strlcat(fwnames[j].path, mapping_table[i].fw_base,
> -			BRCMF_FW_NAME_LEN);
> -		strlcat(fwnames[j].path, fwnames[j].extension,
> -			BRCMF_FW_NAME_LEN);
> +		snprintf(fwnames[j].path, BRCMF_FW_NAME_LEN, "%s%s%s%s", mp_path,
> +			 (mp_path_len && end !=3D '/') ? "/" : "",

I find positive logic slightly easier to follow on average than negative,
and I think in this case it'd improve the code.  How about this?

			(mp_path_len && end =3D=3D '/') ? "" : "/",

Sorry for not having seen this in v2!


Have a lovely day!
Alex

> +			 mapping_table[i].fw_base, fwnames[j].extension);
>  		fwreq->items[j].path =3D fwnames[j].path;
>  	}
> =20
>=20
> base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
> --=20
> 2.43.0
>=20
>=20

--=20
<https://www.alejandro-colomar.es>

--l6va62rwr6rdoeq3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmstFG8ACgkQ64mZXMKQ
wqnOBQ/+M3+b/VadzhJMOegCVfsXnMmSawdsBv2jUwi72+TrCGKzsUKes65iOPOT
i9aQ2LGfwSssia0t+c3Rrh3y1WWLVRICIlN0AI3LdzNUbhPqZUwR+ACet+eJNN7B
ZXO20MJ+xCpyBcwT8SJ958/zlJIZyDbxFAJrXF9jpKfcgzT8ct6j68sQbkkZKSTS
khjjaWaTTW8hfoir7yuVl7xT9ULfodnCoQgbjk2XP95vni1vGz7hppMxxuNKuu5N
9lm3kTKwhCTfmo66qZjs0wBztBe3rBVL+n1lJ7peyiyYUI4p37waJPjEr7jgYI7u
RG5Dd9tDis7nArZTYi9KAOyiZJjPmmWhpN8XO/crz/Uz6yYQ0uqPnNzjh4XcV4ZN
FHwwszuX2GqKJWVCXyTVs5jrSYiE/HYJGlpcHYU7tT8rHE9sey8Nk7Tf99Q0qa4i
Fraid1dWEd3wQVapXuWLjG/9a67Ta7UID+L5gOWvR2BzBkFSHy0z/SmYRdU5GERS
Sd04Evwd2PjztIg9dTl9tHOwSveIDq/2R113pDUSgBwS53KtcV45qbRWilIFbcL9
k3QKxwErwkj8DnqvrShYrXGGzlnZTrPtwV02ry2Rkx8RSjrJ98DVcJv+hWpH+CuK
iDtsz/6Fd+8fnM6yniYiCVABtVGsvOt88dBx2eCJoE8k1I9Q198=
=HASG
-----END PGP SIGNATURE-----

--l6va62rwr6rdoeq3--
