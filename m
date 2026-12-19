Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684163;
	b=WcNgK1JIlVzSnPN1okJL/Y+9vccyjv94hj9ImWGOEMEjY0CQcgbVuHZyoAwvegk7Vaml
	 s4Hy6MrMyIrPus5mGkrxXrRnui6y8kst4dkjz/caWUsC63b3xhoQhtfendszm2STIZtS7
	 W+eOY65S+x0q4DDDzcgpw/zqysQFDwlMWM3mLu/FGAJjmuySOCpJbtEYWUYxtI28agovX
	 nCQQRqLK2yv6a9NLzxAmHwcGA20UFQ1krASzXfeLOcsp2tcDNM6DUrbXC6yHaVg/hWdWp
	 trP+39KzpULBrmqkTN6BBHX21m9AP6l+5yOMwWkcrVxPWlkNBa/2xv+f5Nf5TqBcsZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684163;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XUb16mOOCxWsZtgnmbvsIg0ynOsM9AHe/eIVtZcFCIY=;
	b=MIiesUbBirwHKhF2m59/eshE7kRpqVolh3uKHhtpbUKAXrDlh5zWdyo7u+X2GBtnVMF5
	 VzDkwxnSbzeWVNpxZi4TMbrojv73DclN7kRFShXNpOQ5ZfBPyysHi7K3QqvwOFi4nG/jk
	 R9t3lHIhmDCgikPeLGi0VvGb4TIlH8l+RJUhGjzVbRGa9r7DNYKkppSZwaMS1XePN5keB
	 jiDxUrB4Z1gnWfbyMZyGUniYsh6W5bGmlzEEDJlCU2WWNCkCoZEb8D4N9sIs0wXWLRDBs
	 qxZaS1CdRhvQgdU6YJ0P9MFQNKXLY49MxbpzQjPM5YpYMprDxcqG5reV6A5fhet9Y5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYUb8DcN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BDE606A32F;
	Sat, 19 Dec 2026 12:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYUb8DcN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB9F41F000D9;
	Sat, 19 Dec 2026 12:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684163;
	bh=XUb16mOOCxWsZtgnmbvsIg0ynOsM9AHe/eIVtZcFCIY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hYUb8DcNECC5MMXqiV/62QL+KZr8CjJIWHItKiNwS8l4iL4Oqx8Gz7D0hlVEXTeSJ
	 Ws6H7ciiaMwrUJw/ZJoD6jDRr5H2d8rOUMAx2JBnipJ1klZcAfy4p6E1GVFfrWuhrn
	 EQeJB0qiLVBORnIUyah1kz8Nz/iHhLs/QYWJsUHXAZvifIuaiZsL9IDRrwPKH3IT2J
	 FrT0B9mLyUdsL0g5YX/G+oWesm9eiNH6WZDtVeh1LwXrZra2Hn48PcCVMq0+BoYlk0
	 qvZZW5nysxyCBkzLZrN5n9o2/YeaFKWDnCG8YC+ErHAC5WKx8EF8BFZ0B5m0jadU+W
	 h4xoRaRz1YztA==
Date: Sat, 19 Dec 2026 13:42:39 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Kees Cook <kees@kernel.org>
Cc: Iurii Trukhin <yuri@trukhin.com>, Andy Whitcroft <apw@canonical.com>, 
	Joe Perches <joe@perches.com>, Andrew Morton <akpm@linux-foundation.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] checkpatch: add vmalloc() and vzalloc() to alloc with
 multiplies check
Message-ID: <ayZ6SKEjp3rZH8_9@devuan>
References: <CAOx7e9K707oLMN94TC=FBBZYKnwACsN-8mDVjsL+N+BBCmWTOA@mail.gmail.com>
 <atXD1bP8NqDfnaoE@debian>
 <CAOx7e9J=HPvJem1fcD6coi=wQeBLUzsGiuAyLWToq0y3aqeh0w@mail.gmail.com>
 <1797502807.108f731726a44d81@kernel.org>
 <ayWU1aq4Bd9K5I50@devuan>
 <1797635978.cc36d8dbe7a19915@kernel.org>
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
	protocol="application/pgp-signature"; boundary="f4z3zi6emorcdkrp"
Content-Disposition: inline
In-Reply-To: <1797635978.cc36d8dbe7a19915@kernel.org>


--f4z3zi6emorcdkrp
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
Message-ID: <ayZ6SKEjp3rZH8_9@devuan>
References: <CAOx7e9K707oLMN94TC=FBBZYKnwACsN-8mDVjsL+N+BBCmWTOA@mail.gmail.com>
 <atXD1bP8NqDfnaoE@debian>
 <CAOx7e9J=HPvJem1fcD6coi=wQeBLUzsGiuAyLWToq0y3aqeh0w@mail.gmail.com>
 <1797502807.108f731726a44d81@kernel.org>
 <ayWU1aq4Bd9K5I50@devuan>
 <1797635978.cc36d8dbe7a19915@kernel.org>
MIME-Version: 1.0
In-Reply-To: <1797635978.cc36d8dbe7a19915@kernel.org>

Hi Kees,

> Date: 2026-12-18 21:07:17-0800
> From: Kees Cook <kees@kernel.org>
>
> On Fri, Dec 18, 2026 at 09:20:50PM +0100, Alejandro Colomar wrote:
> > Yes, the current kmalloc_objs() uses typeof() internally, but is that
> > something we really want?
>=20
> I think so, yes. :)


> You're right that typeof(*p) is more explicit, but
> what makes these helpers work is that they're easy to use.

The idea is that new code should not use typeof() explicitly either.
It should use T, where T is the type name of *p.  That would be easy to
use as well, as it doesn't need much typing, and one knows the type of
what they're using (or they should).

> I know you're
> not a fan of how things aren't as robust as possible,

Apart from the robustness, one useful consequence of explicit types is
greppability.  With kmalloc_objs(struct foo, ...), you could grep(1) for
all allocations of a given type with a very simple regex.  That's
something I found very useful when working with programs that make heavy
use of threads and events, since you never know where objects came from.

> but changing this
> just isn't something I think we want the churn for. What we have now is
> flexible, and I think that quality is more important here.

I kind of agree about the churn.  But for new code, there wouldn't be
churn.  I propose writing the new code as kmalloc_objs(struct foo, ...),
while leaving the old code as is.


Have a lovely day!
Alex

>=20
> -Kees
>=20
> --=20
> Kees Cook

--=20
<https://www.alejandro-colomar.es>

--f4z3zi6emorcdkrp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsme7gACgkQ64mZXMKQ
wqla+BAAhSUeFXXzh8Xe5rlRtO4DotlLOUPgg8+cXcNhOA9wTn9DP1GH7QNEp5Fg
OGhZqLl1M7mcnRie15y7pHpaasJ9T+70jaFK64lKoEzaFEfBytxn6QYA+llo7Z4b
7+50jmNcC+JIKPDm5C0PkyQy733v7BYzARzv9fmh0jVVHdZjCk5dnQSyVVDCYnL4
Ui3sN6AM+rmdz49e7gGZ2nW0G7cftBWDWwgQSj5AvLsBqQJXQmmSrQqoTq1PCLWS
nS8Giur+AD4F6OXzNpJDz9Fuy/TQCnyToum9al9DqZt1DlMNBrZbtrytBT0fzPh6
I6aH4gb0LO+oj1nvJSEaPjHQEeR02nc6F8OjF7TzGbS6YZwDenLR8dRBLSzaGMb4
VBZHqMvBTkIj/xSl9MpKoguBXWOD3hqKVUwXBui0NQTQJGpTKzNW3jV2gms//ULT
IbwwCXAvdlIFBERhfQC+5XwDL1BWmIUIV1AyR2zqJa6llv0jgWMP8u/Oep7hzr9c
79DFpOLzZ+OsFBLwnO33ninLEhWgt6jmyzrWNqckX68vHD6wjbMikQFmWQN9GMBh
MKlLJkh3k3edSWTHmuLQHKIWfnCMv12Db/8qIRwVFeuYJOTFQT3AHh6+fB3f+sny
LxsibmRY7Y9O3xQHJ5xlLPxLYZMm+r3CqbWu5V9ra1EKIRQXqUE=
=XTE1
-----END PGP SIGNATURE-----

--f4z3zi6emorcdkrp--
