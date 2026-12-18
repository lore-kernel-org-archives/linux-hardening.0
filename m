Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625254;
	b=iPgIUYl9DNsed+ZDq8Tya4b1ljWs9JwYYC7WkKs+xRjEI8wBCHXxZmXPi1rewUUYm8yR
	 +xIVcE213bvUgozMuMoP8mEvSj1zH9N6pmtIZa6coihPhZsLaqgJKEuV5RVJV1yQSYcJq
	 X+oFt2sLtEYqGk9BJYweUiZZgFtQbqU24vsT2B+X54xbeya55T7j4R5fNRVPrGxJh3Snv
	 ZxFOmpxVDcqoXhtg0+T041ew6x2/i1XSQYhOsB6jkpp/hEszhe0fmTXPwYv5nCQh0vYEZ
	 hGMonGf38bckBPKuTCHRjah/TLMpsYe4DT4ZpLCCbqGkY6kWrLc/ZcdppCYPIGEFAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w6tk6RE4bIGE9XgeaOvBSrxaWjP8pVmePIAFncMMOK8=;
	b=yTojIK4jRlacC/2xvoYsRQKrbfcZ67NvKX36xd94ilpQb9FnEwiTtWtRS+xfqErWAfCG
	 pImNGnVilMl75WVGD15nh5MTebedVbA0hf11Eenl42e72LLSUlzUOqBkhD8e6F+Ihofd+
	 ScJsl/ecBcxYVfYGIUCNms8mYdJvNTaeBF3+P5T/i+L0HId+mU2r9XZlb5dCISQtKvT4f
	 QkCm5NMll942k3Dmi+zJ3vynH3OYDa1t4pdbJStLWvdbBkcCUkkZHI8bssHe7fjzWwAJM
	 b1ENM44iO56WWjgWYX0fg0g1O+0c67dxqVHUPoKX2/NP7bEBxgbQUpdKt9AlfvJwLGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gd7CzkD3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D48606A32D;
	Fri, 18 Dec 2026 20:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gd7CzkD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E69C41F000D9;
	Fri, 18 Dec 2026 20:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797625254;
	bh=w6tk6RE4bIGE9XgeaOvBSrxaWjP8pVmePIAFncMMOK8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gd7CzkD3a7W0+nhTHm3wPcz+vqYULq0frB/x/xEbVTZb7KzTb+CfirjVEzrSwgsDh
	 gRQ3AzEq8OE5VTzlXcNIMJFeGYPw9U1zum6xPP7FCf7eVcXbOUHjru0c09Fy+5ZGgQ
	 gYdTWlM1Am+DIcFCixWVE8rhxD5QuWsawKHIk+v3ZGcnbRMmZdolNZlQVkt3Yl8Vba
	 B7suAVVEemMYulT9opDcWfKy1rwrpukUO2S6GQ+mzd0pc7jnjAm8kDvVrDUl4HnHLd
	 Z3bvsksa2C2LzSMSFYR4KadpFULrZ9Z95N8pLerrEo5I0RAv2L7UpSAiskVUsuHbsR
	 3UGKr23P9wRww==
Date: Fri, 18 Dec 2026 21:20:50 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Kees Cook <kees@kernel.org>
Cc: Iurii Trukhin <yuri@trukhin.com>, Andy Whitcroft <apw@canonical.com>, 
	Joe Perches <joe@perches.com>, Andrew Morton <akpm@linux-foundation.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] checkpatch: add vmalloc() and vzalloc() to alloc with
 multiplies check
Message-ID: <ayWU1aq4Bd9K5I50@devuan>
References: <CAOx7e9K707oLMN94TC=FBBZYKnwACsN-8mDVjsL+N+BBCmWTOA@mail.gmail.com>
 <atXD1bP8NqDfnaoE@debian>
 <CAOx7e9J=HPvJem1fcD6coi=wQeBLUzsGiuAyLWToq0y3aqeh0w@mail.gmail.com>
 <1797502807.108f731726a44d81@kernel.org>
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
	protocol="application/pgp-signature"; boundary="yqd42vvw6femdotm"
Content-Disposition: inline
In-Reply-To: <1797502807.108f731726a44d81@kernel.org>


--yqd42vvw6femdotm
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Kees Cook <kees@kernel.org>
Cc: Iurii Trukhin <yuri@trukhin.com>, Andy Whitcroft <apw@canonical.com>, 
	Joe Perches <joe@perches.com>, Andrew Morton <akpm@linux-foundation.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] checkpatch: add vmalloc() and vzalloc() to alloc with
 multiplies check
Message-ID: <ayWU1aq4Bd9K5I50@devuan>
References: <CAOx7e9K707oLMN94TC=FBBZYKnwACsN-8mDVjsL+N+BBCmWTOA@mail.gmail.com>
 <atXD1bP8NqDfnaoE@debian>
 <CAOx7e9J=HPvJem1fcD6coi=wQeBLUzsGiuAyLWToq0y3aqeh0w@mail.gmail.com>
 <1797502807.108f731726a44d81@kernel.org>
MIME-Version: 1.0
In-Reply-To: <1797502807.108f731726a44d81@kernel.org>

Hi Kees,

> Date: 2026-12-18 10:35:43-0800
> From: Kees Cook <kees@kernel.org>
>
> On Mon, Oct 19, 2026 at 02:30:08AM -0700, Iurii Trukhin wrote:
> > Kees, would you prefer the typeof() change here or as a follow-up?
>=20
> Neither, I think: kmalloc_objs() and friends take a variable or a type,
> and use typeof() themselves. So "*p" and "typeof(*p)" are the same there,
> and your v2 doesn't need to wait for that.

Yes, the current kmalloc_objs() uses typeof() internally, but is that
something we really want?

=46rom what we talked some months ago, I think none of us would do it this
way if starting from scratch, and the reason it does typeof() internally
was just to minimize the churn and/or simplify the transition.

kmalloc_objs(*p, ...) feels weird as we're not passing the value '*p',
and could be dangerous in some cases.  If new code uses typeof()
explicitly, as in kmalloc_objs(typeof(*p), ...), it will be more
explicit and readable, and we could eventually remove the internal
typeof().

What do you think?


Have a lovely night!
Alex

>=20
> -Kees
>=20
> --=20
> Kees Cook

--=20
<https://www.alejandro-colomar.es>

--yqd42vvw6femdotm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsllZsACgkQ64mZXMKQ
wqlfZA/+IwWt3sNIPDNZMIIcO87EhMvJt6J8q7DM7e0/FWJ0sQdhE4CUTmNLnNKe
elI6K0XKPN42Uw4Bir6CRoRbsflBYDnXhP7io9S51SkOtyyUxLUEzldbanph833G
JvZOCunGsD+yUCy+NClsJwYM1Eq/WumXZLGUlzdyCruqI3FS0JMRMY/g/KwJoqLs
Aq8/C+m06a0sbS+be63FPiW3AgIIRFgnBh4k8MAYqA6P2cwl17Ot888VQYLdQgeo
JFaO//hBLm1/ymXhGHtKoc8xJxmCvvWK0EjWt49GA/vFT4K/3c++GdzmPrqhlC95
Hvfe0htRsANNi2aAyY3cJXVAGpGWFMa/YIRl/GH7VgnHU7P0/mxWD/jLLxpA1noU
rP+Q7nff9k7BkOIkHh3Bb3dL3ILH6xbjKTnhEol7hwUVzOxomNp1oEHH3BgwXzb9
4FRrCASjOMIn7nMsXxlN/WtOOsZLvBeFiYrtua5HxfjxJAIzGEDyy+Y6P5O3drGM
n+4A983O0Y+DFjooAgGjryfjAS+zk4sYLJ29O+ixZz2AI+BWlRlZf7N620TanpmK
/uJOTvat09G0lt7ZBBvltSh+y/JxENf/VWdRJdX7YZudMxjsHNr6RwiBKVfjcR4m
rwky8O7ocxZUZeJi2S4n7e082LpeHz6MeTNyvXwzybCO5i0d18w=
=D8gA
-----END PGP SIGNATURE-----

--yqd42vvw6femdotm--
