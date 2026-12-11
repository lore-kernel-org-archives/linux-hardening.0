Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021692;
	b=q7L8xEuHn/1CX97LKcaCFMT7IYQPISA7k3OmgvKFqQ2vNwBnjPMEj1bJNEdejn+wOoQm
	 SR++OSbRE8v6kJVnyV6K9Dz3CeURIwqj+FSo86odoFnri3/K55hvJi8vtfLOU0gN3nMKg
	 EiwMAZ2ULf0tXl13jxsi4oEYR4MbCMlgQ3yj6Dl796Dk5zUJE6tjg8p0UNcxys8BshHHS
	 u+QrC7f0SNJeDXHtBWQgW6C3GU0uLdcNTJD9yd+nAtbDTePZmAj/r5UBRGru9uEuDGVIl
	 plxZcs+OkrTV/V5eoRoJXOEGAsg1/XYWMsHcjiR5NwNZgyvGnC6YI7hwALf8P9dlCmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021692;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XDKtUrJrbMTcRPx7rkeBGguwvOLX5Da5clm022ZMoqs=;
	b=WmSxMms2CiQAR7hIdeZp9UbMewQSei/FD84LWYF1cV0nApsjuGsAu+9xRpDT8ErruqT0
	 j66DMcwYEVEBOg3UdeHc1RrJeM1HLbJrkljTL8kFKHStDzBbUe1+5G6s4fPNKY0KJXewZ
	 X2qC39VMJMdocBvuwkYUtMro7LB3haFxj9s3jm+zmEl1vBJlDzVlOXkL7wwxgOX6LQyV4
	 9K87Mc4rKlvOXVdvXcCAal+x5e8sXHPo3a7OC+WgEdzmeNqx/QEqyetoSWxEsdHLUyx8E
	 oW8FEiTrNaS1L1o9vhLmHUrdH6b1SfnG5r0mHzxZubTqbLMs+VKBZyegoHDNuPcjPNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKa5Jh8S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A50606A31D
	for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 20:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKa5Jh8S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8BE1F01562;
	Fri, 11 Dec 2026 20:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021692;
	bh=XDKtUrJrbMTcRPx7rkeBGguwvOLX5Da5clm022ZMoqs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TKa5Jh8SXf51EKUOfzEo/8+Tri1WysspIi7b8bt6nEZzAuBIzfRzUvSvhkIVH/0du
	 TUmNK6Z+bnua5nIoR9nAH5HkqYMjChvtE3zT5ztk1+2VYb4nWYUiC/05WstXeyNVjG
	 lseyRmr3dfCJHjYWWt+Jxd3gDBDPk6KroOdwyGrOpqZpKaaKgO+OnSz3aCwjkUX0vu
	 hTqn1GDSb2szjB8JDoG6NXcJgULjjOIbco6gt4drHFQwNTggbpCwtokHiPYqlnk/ou
	 y/75PjpRKPpbM6Bwkwt8AuXJsObbeqsyglA/r0VSBrYPaZYES8JRJETTnk2f5nOQ6Q
	 zgI0pdOOZM2eA==
Date: Fri, 11 Dec 2026 21:41:29 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Preetam Sundar Das <daspreetam4@gmail.com>, kees@kernel.org, 
	andy@kernel.org, andriy.shevchenko@intel.com, linux-hardening@vger.kernel.org
Subject: Re: [PATCH v2] lib: add KUnit tests for parse_int_array()
Message-ID: <axxfK7IHwqdu3hCA@devuan>
References: <20261210183019.17580-1-daspreetam4@gmail.com>
 <CAHp75Veym6_e6eSzsrG0tdx+rEjwu7POvZfbu-=WR+Y_nmpvhQ@mail.gmail.com>
 <axwM57uscBuyKHts@devuan>
 <CAHp75VfZt_5Bk6iRjRok8BuJ5r=2X5hcMjgAF3Kxc6KQbNkAGA@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="d4vfapsmwh6kfq5k"
Content-Disposition: inline
In-Reply-To: <CAHp75VfZt_5Bk6iRjRok8BuJ5r=2X5hcMjgAF3Kxc6KQbNkAGA@mail.gmail.com>


--d4vfapsmwh6kfq5k
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Preetam Sundar Das <daspreetam4@gmail.com>, kees@kernel.org, 
	andy@kernel.org, andriy.shevchenko@intel.com, linux-hardening@vger.kernel.org
Subject: Re: [PATCH v2] lib: add KUnit tests for parse_int_array()
Message-ID: <axxfK7IHwqdu3hCA@devuan>
References: <20261210183019.17580-1-daspreetam4@gmail.com>
 <CAHp75Veym6_e6eSzsrG0tdx+rEjwu7POvZfbu-=WR+Y_nmpvhQ@mail.gmail.com>
 <axwM57uscBuyKHts@devuan>
 <CAHp75VfZt_5Bk6iRjRok8BuJ5r=2X5hcMjgAF3Kxc6KQbNkAGA@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAHp75VfZt_5Bk6iRjRok8BuJ5r=2X5hcMjgAF3Kxc6KQbNkAGA@mail.gmail.com>

Hi Andy,

> Date: 2026-12-11 19:08:39+0200
> From: Andy Shevchenko <andy.shevchenko@gmail.com>
>
> On Fri, Dec 11, 2026 at 4:55=E2=80=AFPM Alejandro Colomar
> <alx+linux-hardening@kernel.org> wrote:
> > > Date: 2026-12-11 16:26:15+0200
> > > From: Andy Shevchenko <andy.shevchenko@gmail.com>
>=20
> [...]
>=20
> > > > +       int i;
> > >
> > > Why signed?
> > >
> > > > +       for (i =3D 0; i < ARRAY_SIZE(test_cases); i++) {
> > >
> > > The 'i' is local to the loop
> > >
> > >   for (unsigned int i =3D 0; ...
> >
> > Conversely, why unsigned?  Unsigned integers are generally less safe, as
> > the sanitizers and static analyzers can't detect wraparound, so logic
> > bugs stay hidden.
>=20
> The above compares to the size_t value which can never be negative. So...
> Do you see a problem here or is it just a bikeshedding session?

Given ARRAY_SIZE() is a size_t, i should indeed be of the same
signedness, and preferably of the same exact type, size_t.  My bad
(I hadn't seen that).

>=20
> > I remember Kees has been working on improving this, but I don't know how
> > much that work has advanced.
>=20
> > BTW, instead of unsigned int, size_t would be more appropriate, as the
> > wraparound becomes less likely.  But int should be fine for a test, IMO.
>=20
> IMO (in this case) this discussion has 0 value.

I was worried about the comment questioning signed integers, which
seemed to me a general one.  Being just about using the same signedness
as the other side of the comparison in this specific case, I agree it
was appropriate, and I was wrong.


Have a lovely night!
Alex

>=20
> --=20
> With Best Regards,
> Andy Shevchenko
>=20

--=20
<https://www.alejandro-colomar.es>

--d4vfapsmwh6kfq5k
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmscX/gACgkQ64mZXMKQ
wqm0NBAApfPZB0aE7LEkJkAQZRHfarII4xKA6gO1VnInzKCoyPhZsmBCT6PCFDVz
/A9oRmFcoKKxUIfs1CE8ph9sdm//Fhtb3ory91gZZJc/YiptMCJXhfLx+sHCL+Ai
Mrt2umi/RJlAHmBvUKkxB9iSLZPSipmBP5t+LcIEtYB9sRbk1M/17pPm7/l7wjRa
fLB1KEDhMpQBn36P3LzgrPkzvsitMYDuCyYVhvecxIwI30k+oDNEsSRT7wdRStTR
8NoXgMBNOZZI7GXenlDmeW9spPzgGEMsdZLb5l8M1BDM3R21Mr842yulIDBwWj3e
XXhZyV8SSK4GPDUBFjns8qsymX144SLEoziDp9LNGIFsfi4mr5nnFe4ZK+LBdCwV
LReWhb4eWDJdKDIQag5VkLC1ZmI2zhQFi/PV9u+sw1jwnKGOWJmlC7K7Fvak6HlZ
U8b/j4oC3nlF4jgLc76DIpT+9hg0ITOmtl0fvL30QQLcL/n3FdO9af3Dph20C+kO
dzlomiV6JUQ6ATBJ6o6VFj/uQ9nxCjWu6EuJMliO1xP9CGyl7h3PQy7IkwWx3zDR
XGfVAd/SamNSvACi6pR1HkNFJeyznplC2XlBOMEriCQhOg8XuWdBdJifMlDIlU3p
UtwxF5q4DDRUkM6BoiQTWRAE7pmbKEytOEfiQV1iCebHOhYTSEc=
=dHUh
-----END PGP SIGNATURE-----

--d4vfapsmwh6kfq5k--
