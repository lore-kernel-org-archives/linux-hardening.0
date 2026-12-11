Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000927;
	b=pAPb6MzmAl81x9OWUL/7ygNBaauG5RMLp45BhBRBfXA3AI2kLBq5hMiSifN84lA1Gj80
	 FGpNBdkuZAk18OIqwzu2q2tnoCQrqix5/HVpmKto2nH9+cfx2w7T42d4slfQiYXoj9SaV
	 U+gTuibwsKjqhVXqG8Csv6XZkp+Xptk2SoXT2060jyuuEHlPCti9psTJ7W8lxybqVpxwk
	 t9/PrbVcvUskW+dtbZ7a5dBxvN5Rxb9yBFyXJLULEf2eyOGJrB596qFfmVOGzYtzdQmnW
	 JbDU7iRBlWd0HAQAxBSAeE+lBKLELAD8N+dIBbMK3drXr85Aey1dOP8prdUcfdPNdEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000927;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EcdoCynXHsSkKg8vdON0K5lU2K3ymzxg828k/V7v/Y8=;
	b=juQ779hxJNV16II5BuSyE3/gI9aG96sLaCEoU/MQFW0s2fIkJdw+S5me4aA0BdwdFDTQ
	 s2Xb8bXxpo5PBtgmrN1i0GjZ7UMNRs8+UKRX/+08ZynHaqUe0MbicCtD2xY5DKthHrmvj
	 pvy8t1C/GS3j+9kazLs4t5BvnUyrb30ItP05p6OlVb2fIwEfOSBd0pYfj/0peqbYXCIBd
	 qMdnEZNWbWaXGZS4EycKfTer22iLrm4WLmlHzB0wKFnuVglY6Mpe1oVILUp3WAA7qFDR5
	 h3a3AUn73Q8r2425VFWoXHog3FYCY5DgthW40nDITLIQAl3dv9R4HHlg+NOnIS7WFTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQlfgng7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8544A606A31A
	for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 14:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQlfgng7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3B271F01562;
	Fri, 11 Dec 2026 14:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000927;
	bh=EcdoCynXHsSkKg8vdON0K5lU2K3ymzxg828k/V7v/Y8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VQlfgng7NTb+nx8R+NPA752RPqd0Q6Y7EuA0EdbdONrc6QjWurFlQlR7/AWKL0WV/
	 yHBafcPWR++t/yshQje37yDSjjALI9kWL12kwpHix4yKfxbN8CfchZ78wA6NoszAiQ
	 KruXDbhR63qJVJ560sK1Hz5nL9ZBg40E3h50gAsgoFhgpejvOSyQhvO4EaJNTVjBuI
	 kSWFVhOG8F6N5T2ZJgjDiufdyI/j/2qWBnTXw4oKWDQ5yd2So0u5X1k65eH2YNttaM
	 yNiBmRCQOCZ2FZJFSormobDT0NRPiimXQH7nVWpgeiOrcy35AYs0EC2ZUHFWZ9MTlK
	 iMcPUXtUeWinQ==
Date: Fri, 11 Dec 2026 15:55:23 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Preetam Sundar Das <daspreetam4@gmail.com>, kees@kernel.org, 
	andy@kernel.org, andriy.shevchenko@intel.com, linux-hardening@vger.kernel.org
Subject: Re: [PATCH v2] lib: add KUnit tests for parse_int_array()
Message-ID: <axwM57uscBuyKHts@devuan>
References: <20261210183019.17580-1-daspreetam4@gmail.com>
 <CAHp75Veym6_e6eSzsrG0tdx+rEjwu7POvZfbu-=WR+Y_nmpvhQ@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="jvzey2fe25oykwvs"
Content-Disposition: inline
In-Reply-To: <CAHp75Veym6_e6eSzsrG0tdx+rEjwu7POvZfbu-=WR+Y_nmpvhQ@mail.gmail.com>


--jvzey2fe25oykwvs
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Preetam Sundar Das <daspreetam4@gmail.com>, kees@kernel.org, 
	andy@kernel.org, andriy.shevchenko@intel.com, linux-hardening@vger.kernel.org
Subject: Re: [PATCH v2] lib: add KUnit tests for parse_int_array()
Message-ID: <axwM57uscBuyKHts@devuan>
References: <20261210183019.17580-1-daspreetam4@gmail.com>
 <CAHp75Veym6_e6eSzsrG0tdx+rEjwu7POvZfbu-=WR+Y_nmpvhQ@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAHp75Veym6_e6eSzsrG0tdx+rEjwu7POvZfbu-=WR+Y_nmpvhQ@mail.gmail.com>

Hi Andy,

> Date: 2026-12-11 16:26:15+0200
> From: Andy Shevchenko <andy.shevchenko@gmail.com>
>
[...]
> > +       int i;
>=20
> Why signed?
>=20
> > +       for (i =3D 0; i < ARRAY_SIZE(test_cases); i++) {
>=20
> The 'i' is local to the loop
>=20
>   for (unsigned int i =3D 0; ...

Conversely, why unsigned?  Unsigned integers are generally less safe, as
the sanitizers and static analyzers can't detect wraparound, so logic
bugs stay hidden.

I remember Kees has been working on improving this, but I don't know how
much that work has advanced.

Quoting the Google C++ style guide:

<https://google.github.io/styleguide/cppguide.html#integer-types>

	You should not use the unsigned integer types such as uint32_t,
	unless there is a valid reason such as representing a bit
	pattern rather than a number, or you need defined overflow
	modulo 2N.  In particular, do not use unsigned types to say a
	number will never be negative.  Instead, use assertions for
	this.

and

<https://google.github.io/styleguide/cppguide.html#on-unsigned-integers>

	Unsigned integers are good for representing bitfields and
	modular arithmetic.  Because of historical accident, the C++
	standard also uses unsigned integers to represent the size of
	containers - many members of the standards body believe this to
	be a mistake, but it is effectively impossible to fix at this
	point.  The fact that unsigned arithmetic doesn=E2=80=99t model the
	behavior of a simple integer, but is instead defined by the
	standard to model modular arithmetic (wrapping around on
	overflow/underflow), means that a significant class of bugs
	cannot be diagnosed by the compiler.  In other cases, the
	defined behavior impedes optimization.

	That said, mixing signedness of integer types is responsible for
	an equally large class of problems.  The best advice we can
	provide: try to use iterators and containers rather than
	pointers and sizes, try not to mix signedness, and try to avoid
	unsigned types (except for representing bitfields or modular
	arithmetic).  Do not use an unsigned type merely to assert that
	a variable is non-negative.

All of this applies to C too.

BTW, instead of unsigned int, size_t would be more appropriate, as the
wraparound becomes less likely.  But int should be fine for a test, IMO.


Have a lovely day!
Alex

>=20
> > +               int *array =3D NULL;
> > +               int ret;
> > +
> > +               ret =3D parse_int_array(test_cases[i].in,
> > +                                     test_cases[i].inlen, &array);
> > +               KUNIT_EXPECT_EQ(test, ret, test_cases[i].out_ret);
> > +
> > +               if (test_cases[i].out_ret) {
> > +                       KUNIT_EXPECT_PTR_EQ(test, array, NULL);
> > +                       continue;
> > +               }
> > +
> > +               KUNIT_ASSERT_EQ(test, ret, 0);
> > +               KUNIT_ASSERT_NOT_NULL(test, array);
> > +               KUNIT_EXPECT_MEMEQ(test, array, test_cases[i].out,
> > +                                  test_cases[i].out_count * sizeof(int=
));
> > +               kfree(array);
> > +       }
> > +}
>=20
> ...
>=20
> >  static struct kunit_case string_helpers_test_cases[] =3D {
> > +       KUNIT_CASE(test_parse_int_array),
>=20
> In the code (string_helpers.c) it goes after get_size, so I would
> expect to have some correlations here as well.
>=20
> >         KUNIT_CASE(test_get_size),
> >         KUNIT_CASE(test_upper_lower),
> >         KUNIT_CASE(test_unescape),
>=20
> --=20
> With Best Regards,
> Andy Shevchenko
>=20

--=20
<https://www.alejandro-colomar.es>

--jvzey2fe25oykwvs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmscDtUACgkQ64mZXMKQ
wqkTFw//eErnQmRRgoQNWkcL8+Zcyzyh1bD1RECJq5BbIIYnzI+v2DHA/1UCgs5l
m02nk+Mso11RC4PqMMB8uWqXkVLYX89ok0u2tuu0MxCucY0hj4/emrWEu2iGcdNz
IjAVuymE+1OV4Nnq1NgYhrJ+lGW1qWK7kgHq0Zz/t+D5Q1j4AEp79nDm5DeBgoA5
ylaXtScXhcbqcCJh4gkqwgTO0OYMemavz6CrmauL9lVtjaulr26pFjOLOx2TCkxl
SB+7Sbyo5Xhfz78m6Jj/+FlF2ICjIzhtJmqJuqldgMXpqMLZilhRj1oY9LX+K7/N
XLR/FGDZaIZGJCbc883HZLw9YpERn7tGf4cdtsK5c4xcCo3YE29nBiuH0J9hfiFI
qbYYpa50FdkGTbqv2j6vvGhPrZcmV2MX51CB5EnkVzpFnJMVS5MVqcJMU+Lk7FjI
InHLe+ujlYBkVa2td2wtT2MPPevZ27sgqEuAlxqpLnKSofIRMrVKVHZ6SyuLioNm
X2L6W6aJU6xzNwdM/tQJJD4UGTS8H3KRnfkUI+rlC/pULHpEO/u5ByMl7riS/OOz
+n+T3sWSwKtWEKt0k/d5wgihIeyAU1cbIKiYNCCclQfilTOUVOpcVsOrTt8aeRNZ
fRYnvYqd87y8phAHXZERDgk74NuHrYR+1C50dNMa+nz94UcBm3w=
=7viv
-----END PGP SIGNATURE-----

--jvzey2fe25oykwvs--
