Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852120;
	b=AmTmtSsP1UPG3nkV4QMfKE9cbPSN0+WFF08J8kPNHtPjYZ2KwNYWZQZRgJcKT3tiEJiV
	 ln5DXa0yOXLDwetqM9FyNeaiN1A1P7ySlmhwjJJdY23U8Y/mxPNNF+3sMUWY44kkz7ysR
	 aKa/l4fIVCDkJgVoezdp62EoUJidDIDSESgD7ke+WCOwnEZFCCjjbIEaDQKUdP2sObk+P
	 A6+BaL2vV6oONdU2JqAVliWpDgxfX1dS0ndMKu1BVUuv1nlBBEZlTEn8b3wl/O+U+Muqu
	 /aOMLZjadieF+52SqIfAalPwh37MiWPGYxYLLg29GFHii5yPnOqS+JzNWHjkEQttiPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852120;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GbGDa3t3RWLNORzBOoCMkuugqaVWGPWQ6wU/5Q4t1wE=;
	b=UQH5EOQzkuHeX5hm48N1VxSeW1kmhCsTqZdQ+8RUgecy8nvSkRDpJpnuOEKtrpC4Zj5V
	 0pmsVM45p+gapoMmOBQy5rUlXVAYJ170Y68lscr5CMP6ilRF3uA4I/xfAp0d/3jAJSeqZ
	 jmONwSXWpnS8mweKdi44DlTzj4auEP+sOkZHfbXsrG0iANM7vbt/BPnSJBIDUmrkwnHfc
	 QaWwbsbieHXCdRCQO/efH9EvP4oLZQtBs2EAjBJ+G8c/X7TFZRtIBAcsItyOsIrYCmQnM
	 OqjrI6TKeYKhpKLKM8VtF6TgtIPODOU5khyabdfL9JtkpFyrK5B79rnFLR6n4AFWJpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fs0yaNfk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B602606A31A
	for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 11:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fs0yaNfk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE36D1F000DA;
	Mon, 21 Dec 2026 11:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797852119;
	bh=GbGDa3t3RWLNORzBOoCMkuugqaVWGPWQ6wU/5Q4t1wE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fs0yaNfkmBcla0fc4aP8WQo3iKRc9SdEgSzeU6uXxRbAYJc6Pe0UZyXnv6a3FYunL
	 yRuwkBvkEpQtkAMXvE52IrHXZZlENXY5+VwbBXxlpDh2HquMsAtwsIKIYn3mL4k3i4
	 Ofok98w1j/ljwf2R8AJB6sFqqIpNkYcTy97ITDn2nC9c4LhzuS7qX+FrBUMPfbzuru
	 8Wa4u73WaR9PSY4q6k2E61/82mleE7Y/jcaAPB3jC0+Mtc0OCBBfa86bTiRD3gFagi
	 u5Ke3ec2IwDKmvtv44WwBQ9sxAspyEUEytgVvul40eNgy/19ThJcfKrQsT7O5f2bzM
	 yGaqWYvse3h1Q==
Date: Mon, 21 Dec 2026 12:21:55 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>, linux-hardening@vger.kernel.org, 
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 0/2] Simplify implementation of strscpy()
Message-ID: <aykKRNUv6EK_fF1M@devuan>
References: <cover.1797803692.git.alx@kernel.org>
 <CAHp75VebHx+SrNrSxWCnVGc6LXJB=wYTt9gpbm3UGQzFBqN4mw@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="7xhck3mlss3ausfe"
Content-Disposition: inline
In-Reply-To: <CAHp75VebHx+SrNrSxWCnVGc6LXJB=wYTt9gpbm3UGQzFBqN4mw@mail.gmail.com>


--7xhck3mlss3ausfe
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>, linux-hardening@vger.kernel.org, 
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 0/2] Simplify implementation of strscpy()
Message-ID: <aykKRNUv6EK_fF1M@devuan>
References: <cover.1797803692.git.alx@kernel.org>
 <CAHp75VebHx+SrNrSxWCnVGc6LXJB=wYTt9gpbm3UGQzFBqN4mw@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAHp75VebHx+SrNrSxWCnVGc6LXJB=wYTt9gpbm3UGQzFBqN4mw@mail.gmail.com>

Hi Andy,

> Date: 2026-12-21 12:28:08+0200
> From: Andy Shevchenko <andy.shevchenko@gmail.com>
>
> On Mon, Dec 21, 2026 at 12:03=E2=80=AFAM Alejandro Colomar <alx@kernel.or=
g> wrote:
> >
> > Here's a simpler implementation of the default arguments in strscpy(9).
> > It avoids having to build concatenated names, the ignored '...' in
> > __strscpy0, counting arguments, etc.  It's replaced by a quite simple
> > macro that takes two arguments, and picks the last non-empty one.
> >
> > The DEFARG() macro used for this is itself using concatenated names, but
> > the API is more obvious, and the implementation of strscpy() remains
> > more readable.  Also, if sparse(1) adds support for __VA_OPT__() in the
> > future, DEFARG() could be significantly simplified.
>=20
> You forgot to include maintainers.

I forgot.  I was focused on not messing the In-Reply-To header field
this time, and forgot about adding Kees.  Sorry!

> What `get_maintainer.pl` returns to
> you?

$ ./scripts/get_maintainer.pl patches/v2/v2-0001*
Alejandro Colomar <alx@kernel.org> (commit_signer:1/1=3D100%,authored:1/1=
=3D100%,added_lines:14/14=3D100%)
linux-kernel@vger.kernel.org (open list)
$ ./scripts/get_maintainer.pl patches/v2/v2-0002*
Kees Cook <kees@kernel.org> (maintainer:GENERIC STRING LIBRARY)
Andy Shevchenko <andy@kernel.org> (reviewer:GENERIC STRING LIBRARY)
linux-hardening@vger.kernel.org (open list:GENERIC STRING LIBRARY)
linux-kernel@vger.kernel.org (open list)
GENERIC STRING LIBRARY status: Supported

(Should I add lkml too?)

> Or do you use `b4`?

No.


Have a lovely day!
Alex

--=20
<https://www.alejandro-colomar.es>

--7xhck3mlss3ausfe
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmspC84ACgkQ64mZXMKQ
wqkFNA/9FjR8Up8JHOPVQtknBnfBFN5HqxfRvFCTKnW9heiCHUkUT4LVunDONbtI
c99a+APblAwyieEMxigevucLWn69iTJj4OOuUSZD82CRYOkeCkG88udKsXWRe9z4
MmHv6x8By6ijxRAA+q5UrH0tqv1jrZjtiQ3N/MPihu+p0MNJRQmxg9jY45/exus8
wTCtPJyVIaLYvf95EHWMq15+ZBwtuilAkpQTXTOSQ48X4Y7H2GBXg+kIr1ymxJSm
9Q6ZRYsTXBJw3jAdCpNSAoTNRKOSF+jia36eUDPz9um/bSDi7M7peaQdcQYnAUgc
biI/zH4F3C+T+T8aL9H/+zEn1h68pqIk3SuPqbD1wCNVxp1e7YQqnQawxjy0+mMM
KtDcRU0SdKj5dbK2Pm/t1s+yp//lyPR0pxw/WNYCUpB3HtMJqCg2M0zqgf5H6jzJ
t1TL5oSxLT0xqjQb4pRAyMx0TgaXBlpSDHTyCDq2sH4bHkwSlwkpCVdo4/ufQXxR
0Kip502b0PQlXwB59OuDFsffFjAo0dN8zF39hd/8YhdRtY0GuPXPJ8tT8YguoYOR
n2lpGYk2Yh7hsogC/Tc5h3Ue+5fSNIg3G+5XfvBhUtQHxlivtnvSjKi+sqlGFUOi
UAClPvpJkQeKmmoxPbmzV5VnX2SSivUmtusWBUkiZihdr+1KBfI=
=p192
-----END PGP SIGNATURE-----

--7xhck3mlss3ausfe--
