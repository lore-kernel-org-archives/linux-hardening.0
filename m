Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853510;
	b=l7Yq039yGbgY3obIuyTyYczHs6DKji+3lvCz8mGqYS0FeKdNbwHPzfht9/loX4/OD6b6
	 zHFd3Edj180U1hu4w++qQOcIBkmNz/BnR0npJs9oIzwDzlMMECsa82IJKDJGLEiYbsrC0
	 oTbY00Lo8RCCaMvLGhotWkPTYKfOwG1a2ymSvYa7u32JWQ8bUrgkuuYXZZ8ufypsk4MgK
	 mRH4mcEuKJvOC1RvO15UisjY87iGgwQ9XtS0iSrTdGMChjaGGO3M711A4hbrtlRTkb/wW
	 VfA+7Dev9imcrwDBHnj81QR77D/Fb2CeLI7E5rPpYID2LDcceW7pQqWIn1iYI/a25hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853510;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WFB+es1xa5Fv6aP3aoQnbyGuEnU9+xxwNjRBhkbWtKo=;
	b=iS4jsGt1bONKypm9OiebtqKOFVHQ46JZevpJDooyr4yGCD5aQ8ikJ+vAtKewRf2Y9OBm
	 3bJD9H66CDKOAaDuhvbwFc7+5Px8sQdevf3dbBICZFDamKf5IN2zBf7AeewMvZwW0gzCG
	 bU3pHJrlmLZpXPTarGa2TD+4twQRpqTGBnLe4eB0656JHSI/zr1wEkZzUKEOvLIzGcw4f
	 aJ8aRWv5Chnnh6fe+hiH8kJQPo2bb/wJL3h/oKnPUSfwWpLT++HeQKpefponrQ8Y9OpGF
	 OjRAO4T12L64qixdHNsrfqE4jBe3SQTyYhdVvAI2uKHnt/iG8olQ+hUQZQMvF3VHncw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ijii4ap+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EFD5606A31A
	for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 11:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ijii4ap+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA5B21F000D9;
	Mon, 21 Dec 2026 11:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797853509;
	bh=WFB+es1xa5Fv6aP3aoQnbyGuEnU9+xxwNjRBhkbWtKo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ijii4ap+v/vViS9bB8fdyzehI47Aq5uARnma/TYjoEYomjjckcQWkOSrIqFdYONPW
	 3jkGCwnYsJSj70j51UQqOXhkgcyJzaeG030MW2piqg+l+qzL+KUYzufuVNa5UPAZlk
	 tb73Eh6AkXy4AX9aIQCQTmCc4RBrA4cUAjzmM9+TMKsHYkXis5J8vttvEFvsDyibqm
	 QTzbP8lqd0Cj6ht3s4fKdaar+dEmQfxHoiPYzGsRqokqysOdvNVIBEpdPHftU+iFX2
	 Qpi1PMdJE4fj1xoPNa0sQy2cJEKQcmF8frjVtXHWx7OdBvZ3Upjylo+1uzFYfjkSV1
	 W29O1BuU8mBQQ==
Date: Mon, 21 Dec 2026 12:45:06 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>, linux-hardening@vger.kernel.org, 
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 1/2] args: Add DEFARG() to implement macro default
 arguments
Message-ID: <aykMDSywMUEWEkZu@devuan>
References: <cover.1797803692.git.alx@kernel.org>
 <8fe8d29579d30ef8b89cf0be786d7f49caebd043.1797803692.git.alx@kernel.org>
 <CAHp75VfZV1ex6bJtnp=1303ODS8hGThwAQzvU5KE+rzL4fm-Jw@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="g6oafbijjhuoiwq3"
Content-Disposition: inline
In-Reply-To: <CAHp75VfZV1ex6bJtnp=1303ODS8hGThwAQzvU5KE+rzL4fm-Jw@mail.gmail.com>


--g6oafbijjhuoiwq3
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>, linux-hardening@vger.kernel.org, 
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 1/2] args: Add DEFARG() to implement macro default
 arguments
Message-ID: <aykMDSywMUEWEkZu@devuan>
References: <cover.1797803692.git.alx@kernel.org>
 <8fe8d29579d30ef8b89cf0be786d7f49caebd043.1797803692.git.alx@kernel.org>
 <CAHp75VfZV1ex6bJtnp=1303ODS8hGThwAQzvU5KE+rzL4fm-Jw@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAHp75VfZV1ex6bJtnp=1303ODS8hGThwAQzvU5KE+rzL4fm-Jw@mail.gmail.com>

Hi Andy,

> Date: 2026-12-21 12:34:23+0200
> From: Andy Shevchenko <andy.shevchenko@gmail.com>
>
> On Mon, Dec 21, 2026 at 12:03=E2=80=AFAM Alejandro Colomar <alx@kernel.or=
g> wrote:
> >
> > This could be implemented in a simpler way with __VA_OPT__() --it avoids
> > COUNT_ARGS(), CONCATENATE(), and PP_ARG_2()--:
> >
> >         // DEFARG - default argument
> >         #define DEFARG(def, arg)    DEFARG_(def, arg)
> >         #define __DEFARG(def, ...)  ARG_1(__VA_ARGS__ __VA_OPT__(,) def)
> >
> >         // PP_ARG_1 - first argument
> >         #define PP_ARG_1(...)       __PP_ARG_1(__VA_ARGS__)
> >         #define __PP_ARG_1(a, ...)  a
> >
> > However, sparse(1) doesn't support __VA_OPT__() yet.
>=20
> The commit message misses "why?". What do we gain with this exercise?

The subject mentions it's for implementing macro default arguments.

I guess I can expand the commit message to say it allows simplifying the
implementation of strscpy(9) and friends, which currently hardcode this.

> ...
>=20
> > +/* PP_ARG_1 - first argument */
> > +#define PP_ARG_1(...)          __PP_ARG_1(__VA_ARGS__)
> > +#define __PP_ARG_1(a, ...)     a
> > +
> > +/* PP_ARG_2 - second argument */
> > +#define PP_ARG_2(...)          __PP_ARG_2(__VA_ARGS__)
> > +#define __PP_ARG_2(a, b, ...)  b
> > +
> > +/* DEFARG - default argument */
> > +#define DEFARG(def, arg)    CONCATENATE(PP_ARG_, __DEFARG_SELECT(arg))=
(def, arg)
> > +#define __DEFARG_SELECT(x)  CONCATENATE(__DEFARG_SELECT_, COUNT_ARGS(x=
))
> > +#define __DEFARG_SELECT_0   1
> > +#define __DEFARG_SELECT_1   2
>=20
> No way. It's a non-scalable solution. Too much code to just make
> *some* of the APIs be happy. Note, we have some calls that want up to
> 15 arguments (or close to that number). This only changes something to
> the functions up to 3 arguments.

DEFARG() works fine for functions with more arguments, as long as
there's only one default argument:

#define func_with_many_args(a,b,c,d,e,f,g,h,i,j,k,l, m...) \
      __func_with_many_args(a,b,c,d,e,f,g,h,i,j,k,l, DEFARG(42, m))

These are the majority of functions with default arguments (it's usually
just one size argument that can be omitted).

> I think __VA_OPT__ is not such a bad
> approach,

Also, the variant implemented with __VA_OPT__() works in the same way:
It only decides on one specific argument.

You could decide on various arguments, but then you need empty commas at
call site:

#define func_with_many_args(a,b,c,d,e,f,g,h,i,j,k, l,            m...) \
      __func_with_many_args(a,b,c,d,e,f,g,h,i,j,k, DEFARG(7, l), DEFARG(42,=
 m))

and call as:

	__func_with_many_args(a,b,c,d,e,f,g,h,i,j,k,)

This is something NAKd by Linus (and Kees, IIRC).  It can be improved by
using the 'default' keyword to explicitly ask for default parameters:

	__func_with_many_args(a,b,c,d,e,f,g,h,i,j,k, default, default)

(it needs a more complex implementation, of course, but it's doable)

But that's not perfect, so it needs parenthesizing non-trivial
arguments in the defaultable argument, which would mean changing around
1k call sites, which is too much.  Which is why I used this
implementation.

The thing is that, for being able to associate a default value with
a parameter, we must name that parameter, and once it's named, it is not
variadic anymore (except for the last one, which can be made variadic
with x...).  So, for anything other than one variadic argument, we can't
use DEFARG().

I'm trying to get the default keyword to work better, by not requiring
the parentheses, but that'll take many years (need to convince GCC,
Clang, and/or ISO C of adding a feature in the preprocessor for
comparing tokens).

> just make sparse work with it.

Hmmm.  Yeah, that'd be interesting, even if just for simplifying
DEFARG(), even thought it won't help using it with more than one
variadic argument.


Cheers,
Alex

--=20
<https://www.alejandro-colomar.es>

--g6oafbijjhuoiwq3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmspETwACgkQ64mZXMKQ
wqkzdRAAs83ogT51XDkjTWpe5/H9PYEfwd87S0xnpzsrJfJhdnUX/+rEn9Of8Bj0
VUq/YADf8Esj2MdBKzU0RKImzHPBMlX16Kcc+zrNMGMMXV1pq5fUMKHXFUIerZMP
pKjJSlgPpEJO6rx/frCz0nqqAKz9fCSSJQueTV2Mp80XnLBhzCLpiwCQP6C8hHF3
lXjJB55WEpmFaKap/Jp3LmU5yNzLdM0khvSp/fNAtMao90mf+b4sEL8GPa6zrRaK
TAhsbDvLhosXAZlvHRjAs8JfY6soGcHRjmNLMp+7hCA/OL63rTvCyGU1yYxLWGgA
di4AZUh/1LAEeAyicRtJDRuTcHHewVvGPl9nWMbQqqWlRIvWrlpBZq0AtBs8f81w
Pou/XcvVmAO1ZsspQqsV00b3PqBaVMLRLHaksP7q63yur+m/0k+Q5Bs/FFUJpM95
vVL1JTb6Vhx2Mbvz4L056IuA1OGjVWP1UDsYtDd5qjoI257T0xa0ocovnzHvssbB
6Kvm5LjuUsiATFDDB3u6h8sPVTFzCsCDvcpIsF7s04cP6XpxPmiyqkTH3YNypPOL
RXSXjNO8DQy2rW4Sx6cDArbWR0zxY+q2XZaBEJVPJKER3ocxMiXi3SzFD0+56hoz
U7iB3HkZDcxOx/OfrNmYmylrt2kz57Q3Jv2ukmKqooEjJc+vEoU=
=vta4
-----END PGP SIGNATURE-----

--g6oafbijjhuoiwq3--
