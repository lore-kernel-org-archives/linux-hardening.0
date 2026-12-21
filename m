Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859908;
	b=oee854Ld9SSBDhYs3h50+5u8zmmNKmHhsTEs2oZC4n3nxG+3HXmatd04NCnVqNYmXSu0
	 LTBbrpJwrPryqmSrC75mVQQ2f5zd6naY4y4Ymg+rmZQux9N88vThLmLlMb5nZpAo/yO1T
	 ssFbPnZWxZqYw3TpeZ6jGLidGHd+c2jWBvtXkDKiZOWIUqj3wt+qJ28Cudjb3d9JiujJK
	 tKcDZzNxJdZ4+HaH69YWSOs846HXq7fW6pFbkKgZ7txSi7XT4jgYXh6Em05sKbOKZc1NF
	 Xvyhnu4bMjRn9nq421VpXMFPasM5mG+/8G4SQBZr992D6Wrg9B1+wsElYpThWFXKKdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859908;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=++RWRT+wKeO36hlXx6SoEiOnK01XWSuksRisLxrFyM8=;
	b=eqf7qJvsemLqWpS2/pT6GWW+jHeVJYy7Y+dKXzy+fWLqQGWkz4RQJmpKwPC4mReHk9w8
	 SPnMNWObgFsHUJrTVd7Z2lZ4qMeWir28EX4n9LiDVFzvatgAMo23uL25BGBh0dgRwa6uS
	 2AI6A/28jUHmsvmAduY1rzWBRVPAUlKYvUsJRQ3Uztx3mDhO6SMl8iom9vfeYJ4ScsCbN
	 0hOX4VyVlJnd0WqMoh77zoDTYPTXHLj2+2+O66DNRf5BK9QoyJR6EKIvg6EoUL366j46t
	 izs3HAw6pEiqaCFu8jfU0KknNA1a8a/Trdnc1sB4rQd6Rabiz7POtKb12ZpugGntDCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gY5l/OLU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90BD606A31A
	for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 13:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gY5l/OLU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6351F1F000D9;
	Mon, 21 Dec 2026 13:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859908;
	bh=++RWRT+wKeO36hlXx6SoEiOnK01XWSuksRisLxrFyM8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gY5l/OLUSlp3GmsUXuRllaV0lkPvlN9a8caPthoyfTKBXAbQvxyP7ZX/4rVThWTjW
	 AHcW5pkUqtSLlMwUXzsd5GY64uPePQTn5f76N2TpptThe52vejWwof1YgOgo8cyOqz
	 Za9G5ebTJ7JErboPiFmxoCg3IthWiUKhjkX3CBfRuis6StRcvBL5Ay4up1HJ5PqQbQ
	 Jqz8LQSzoVsAPBewGRNIypluXTY0bAoplZpIWLku51J0e5x1ax8ZN05JjL3leeT9Jw
	 WEzgveOU3/7scGk83cEOpNaMqi11E5BacoDe5zFmI8Ar6mwrbtaFuNcBcHDpsINf13
	 2IIYD0XhGAPpA==
Date: Mon, 21 Dec 2026 14:31:44 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>, 
	Alejandro Colomar <alx@kernel.org>, linux-hardening@vger.kernel.org, 
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 1/2] args: Add DEFARG() to implement macro default
 arguments
Message-ID: <aykgRXtrgOT0g96P@devuan>
References: <cover.1797803692.git.alx@kernel.org>
 <8fe8d29579d30ef8b89cf0be786d7f49caebd043.1797803692.git.alx@kernel.org>
 <CAHp75VfZV1ex6bJtnp=1303ODS8hGThwAQzvU5KE+rzL4fm-Jw@mail.gmail.com>
 <aykMDSywMUEWEkZu@devuan>
 <aykbiRzLG6PVe7vi@ashevche-desk.local>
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
	protocol="application/pgp-signature"; boundary="ckmxisey55ex6td7"
Content-Disposition: inline
In-Reply-To: <aykbiRzLG6PVe7vi@ashevche-desk.local>


--ckmxisey55ex6td7
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>, 
	Alejandro Colomar <alx@kernel.org>, linux-hardening@vger.kernel.org, 
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 1/2] args: Add DEFARG() to implement macro default
 arguments
Message-ID: <aykgRXtrgOT0g96P@devuan>
References: <cover.1797803692.git.alx@kernel.org>
 <8fe8d29579d30ef8b89cf0be786d7f49caebd043.1797803692.git.alx@kernel.org>
 <CAHp75VfZV1ex6bJtnp=1303ODS8hGThwAQzvU5KE+rzL4fm-Jw@mail.gmail.com>
 <aykMDSywMUEWEkZu@devuan>
 <aykbiRzLG6PVe7vi@ashevche-desk.local>
MIME-Version: 1.0
In-Reply-To: <aykbiRzLG6PVe7vi@ashevche-desk.local>

Hi Andy,

> Date: 2026-12-21 14:28:57+0200
> From: Andy Shevchenko <andriy.shevchenko@intel.com>
>
> On Mon, Dec 21, 2026 at 12:45:06PM +0100, Alejandro Colomar wrote:
> > > Date: 2026-12-21 12:34:23+0200
> > > From: Andy Shevchenko <andy.shevchenko@gmail.com>
> > > On Mon, Dec 21, 2026 at 12:03=E2=80=AFAM Alejandro Colomar <alx@kerne=
l.org> wrote:
> > > >
> > > > This could be implemented in a simpler way with __VA_OPT__() --it a=
voids
> > > > COUNT_ARGS(), CONCATENATE(), and PP_ARG_2()--:
> > > >
> > > >         // DEFARG - default argument
> > > >         #define DEFARG(def, arg)    DEFARG_(def, arg)
> > > >         #define __DEFARG(def, ...)  ARG_1(__VA_ARGS__ __VA_OPT__(,)=
 def)
> > > >
> > > >         // PP_ARG_1 - first argument
> > > >         #define PP_ARG_1(...)       __PP_ARG_1(__VA_ARGS__)
> > > >         #define __PP_ARG_1(a, ...)  a
> > > >
> > > > However, sparse(1) doesn't support __VA_OPT__() yet.
> > >=20
> > > The commit message misses "why?". What do we gain with this exercise?
> >=20
> > The subject mentions it's for implementing macro default arguments.
> >=20
> > I guess I can expand the commit message to say it allows simplifying the
> > implementation of strscpy(9) and friends, which currently hardcode this.
>=20
> What about the rest?

These others can be simplified too (not tested):

	diff --git i/include/crypto/acompress.h w/include/crypto/acompress.h
	index 5d5358dfab73..04468804d91d 100644
	--- i/include/crypto/acompress.h
	+++ w/include/crypto/acompress.h
	@@ -263,13 +263,8 @@ static inline struct acomp_req *acomp_request_alloc_e=
xtra_noprof(
			acomp_request_set_tfm(req, tfm);
		return req;
	 }
	-#define acomp_request_alloc_noprof(tfm, ...) \
	-       CONCATENATE(acomp_request_alloc_noprof_, COUNT_ARGS(__VA_ARGS__))(=
 \
	-               tfm, ##__VA_ARGS__)
	-#define acomp_request_alloc_noprof_0(tfm) \
	-       acomp_request_alloc_noprof_1(tfm, GFP_KERNEL)
	-#define acomp_request_alloc_noprof_1(tfm, gfp) \
	-       acomp_request_alloc_extra_noprof(tfm, 0, gfp)
	+#define acomp_request_alloc_noprof(tfm, gfp...) \
	+       acomp_request_alloc_extra_noprof(tfm, 0, DEFARG(GFP_KERNEL, gfp)
	 #define acomp_request_alloc(...)       alloc_hooks(acomp_request_alloc_no=
prof(__VA_ARGS__))
	=20
	 /**
	diff --git i/include/linux/cleanup.h w/include/linux/cleanup.h
	index 1fb8058b897d..6c78349a9aa5 100644
	--- i/include/linux/cleanup.h
	+++ w/include/linux/cleanup.h
	@@ -407,10 +407,8 @@ static __maybe_unused const bool class_##_name##_is_c=
onditional =3D _is_cond
	 /*
	  * Default binary condition; success on 'true'.
	  */
	-#define DEFINE_GUARD_COND_3(_name, _ext, _lock) \
	-       DEFINE_GUARD_COND_4(_name, _ext, _lock, _RET)
	-
	-#define DEFINE_GUARD_COND(X...) CONCATENATE(DEFINE_GUARD_COND_, COUNT_ARG=
S(X))(X)
	+#define DEFINE_GUARD_COND(_name, _ext, _lock, _cond...) \
	+       DEFINE_GUARD_COND_4(_name, _ext, _lock, DEFARG(_RET, _cond))
	=20
	 #define guard(_name) \
		CLASS(_name, __UNIQUE_ID(guard))
	@@ -574,9 +572,7 @@ __DEFINE_LOCK_GUARD_0(_name, _lock)
		static __always_inline int class_##_name##_ext##_lock_err(class_##_name##=
_t *_T) \
		{ return class_##_name##_lock_err(_T); }
	=20
	-#define DEFINE_LOCK_GUARD_1_COND_3(_name, _ext, _lock) \
	-       DEFINE_LOCK_GUARD_1_COND_4(_name, _ext, _lock, _RET)
	-
	-#define DEFINE_LOCK_GUARD_1_COND(X...) CONCATENATE(DEFINE_LOCK_GUARD_1_CO=
ND_, COUNT_ARGS(X))(X)
	+#define DEFINE_LOCK_GUARD_1_COND(_name, _ext, _lock, _cond...) \
	+       DEFINE_LOCK_GUARD_1_COND_4(_name, _ext, _lock, DEFARG(_RET, _cond))
	=20
	 #endif /* _LINUX_CLEANUP_H */
	diff --git i/include/net/libeth/xdp.h w/include/net/libeth/xdp.h
	index 898723ab62e8..f02fd206aaf1 100644
	--- i/include/net/libeth/xdp.h
	+++ w/include/net/libeth/xdp.h
	@@ -61,32 +61,19 @@ static_assert(offsetof(struct libeth_xdp_buff, desc) =
=3D=3D
	 static_assert(IS_ALIGNED(sizeof(struct xdp_buff_xsk),
				 __alignof(struct libeth_xdp_buff)));
	=20
	-/**
	- * __LIBETH_XDP_ONSTACK_BUFF - declare a &libeth_xdp_buff on the stack
	- * @name: name of the variable to declare
	- * @...: sizeof() of the driver-private data
	- */
	-#define __LIBETH_XDP_ONSTACK_BUFF(name, ...)                             =
    \
	-       ___LIBETH_XDP_ONSTACK_BUFF(name, ##__VA_ARGS__)
	 /**
	  * LIBETH_XDP_ONSTACK_BUFF - declare a &libeth_xdp_buff on the stack
	  * @name: name of the variable to declare
	  * @...: type or variable name of the driver-private data
	  */
	 #define LIBETH_XDP_ONSTACK_BUFF(name, ...)                               =
    \
	-       __LIBETH_XDP_ONSTACK_BUFF(name, __libeth_xdp_priv_sz(__VA_ARGS__))
	+       __LIBETH_XDP_ONSTACK_BUFF(name, sizeof(DEFARG(struct{}, __VA_ARGS_=
_)))
	=20
	-#define ___LIBETH_XDP_ONSTACK_BUFF(name, ...)                            =
    \
	+#define __LIBETH_XDP_ONSTACK_BUFF(name, sz)                              =
    \
		__DEFINE_FLEX(struct libeth_xdp_buff, name, priv,                     \
	-                     LIBETH_XDP_PRIV_SZ(__VA_ARGS__ + 0),                =
    \
	+                     LIBETH_XDP_PRIV_SZ(sz),                             =
    \
			      __uninitialized);                                       \
	-       LIBETH_XDP_ASSERT_PRIV_SZ(__VA_ARGS__ + 0)
	-
	-#define __libeth_xdp_priv_sz(...)                                        =
    \
	-       CONCATENATE(__libeth_xdp_psz, COUNT_ARGS(__VA_ARGS__))(__VA_ARGS__)
	-
	-#define __libeth_xdp_psz0(...)
	-#define __libeth_xdp_psz1(...)         sizeof(__VA_ARGS__)
	+       LIBETH_XDP_ASSERT_PRIV_SZ(sz)
	=20
	 #define LIBETH_XDP_PRIV_SZ(sz)                                           =
    \
		(ALIGN(sz, __alignof(struct libeth_xdp_buff)) / sizeof(long))

The remaining ones can't be simplified, as they have more than one
parameter with default arguments.

> ...
>=20
> > > > +/* PP_ARG_1 - first argument */
> > > > +#define PP_ARG_1(...)          __PP_ARG_1(__VA_ARGS__)
> > > > +#define __PP_ARG_1(a, ...)     a
> > > > +
> > > > +/* PP_ARG_2 - second argument */
> > > > +#define PP_ARG_2(...)          __PP_ARG_2(__VA_ARGS__)
> > > > +#define __PP_ARG_2(a, b, ...)  b
> > > > +
> > > > +/* DEFARG - default argument */
> > > > +#define DEFARG(def, arg)    CONCATENATE(PP_ARG_, __DEFARG_SELECT(a=
rg))(def, arg)
> > > > +#define __DEFARG_SELECT(x)  CONCATENATE(__DEFARG_SELECT_, COUNT_AR=
GS(x))
> > > > +#define __DEFARG_SELECT_0   1
> > > > +#define __DEFARG_SELECT_1   2
> > >=20
> > > No way. It's a non-scalable solution. Too much code to just make
> > > *some* of the APIs be happy. Note, we have some calls that want up to
> > > 15 arguments (or close to that number). This only changes something to
> > > the functions up to 3 arguments.
> >=20
> > DEFARG() works fine for functions with more arguments, as long as
> > there's only one default argument:
> >=20
> > #define func_with_many_args(a,b,c,d,e,f,g,h,i,j,k,l, m...) \
> >       __func_with_many_args(a,b,c,d,e,f,g,h,i,j,k,l, DEFARG(42, m))
> >=20
> > These are the majority of functions with default arguments (it's usually
> > just one size argument that can be omitted).
>=20
> So, then add the summary to the commit message.

Ok.

>=20
> ...
>=20
> Also, where are the test cases, please?

I was relying on the existence of strscpy(9)'s test cases, since they
implicitly test this feature.  I could write specific tests, though.
Where should I add them?  I see tests for COUNT_ARGS() in
<drivers/gpu/drm/xe/tests/xe_args_test.c>, but that doesn't feel the
appropriate place for them.

> ...
>=20
>=20
> > > I think __VA_OPT__ is not such a bad
> > > approach,
> >=20
> > Also, the variant implemented with __VA_OPT__() works in the same way:
> > It only decides on one specific argument.
> >=20
> > You could decide on various arguments, but then you need empty commas at
> > call site:
> >=20
> > #define func_with_many_args(a,b,c,d,e,f,g,h,i,j,k, l,            m...) \
> >       __func_with_many_args(a,b,c,d,e,f,g,h,i,j,k, DEFARG(7, l), DEFARG=
(42, m))
> >=20
> > and call as:
> >=20
> > 	__func_with_many_args(a,b,c,d,e,f,g,h,i,j,k,)
> >=20
> > This is something NAKd by Linus (and Kees, IIRC).
>=20
> Hmm... Any pointers to those discussions?

There's <https://lore.kernel.org/linux-hardening/CAHk-=3DwgYBrhvo2NAG_Ja-0o=
vPf=3DxO20Gcopv9Yrr1u=3DQVxECZw@mail.gmail.com/>,
which already mentions an older discussion with Linus.
I don't remember where I first discussed this with Linus.

And here's where Kees said he dislikes empty arguments:
<https://github.com/shadow-maint/shadow/pull/1410#issuecomment-3968422512>


Cheers,
Alex

--=20
<https://www.alejandro-colomar.es>

--ckmxisey55ex6td7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmspKjoACgkQ64mZXMKQ
wqlJAQ/+P7WSD23ttdPCo3FFoOqM/RBDm051kreqsHsNleyQ71f6YBP1ENRTi2NN
dePqIfSItVrW7SbpCdkX+C9Q5xx2+GwxnhDvGE/3Vtu56s9z0jdjl/3pzJiAdbo2
K2ZLbo0ZPNZc7FaVg2a4dIc0yMJx6KunIMqqtJFibsS0J15GK5x8zYyGVVu/S96Y
7Gd29MNYxPmocx89G2pk6w1ozEgudJdpBgNO6efKP2RrHM+NqHsPKUHrVlvaQpVG
IVRIALiDDlp8tt6pmJw6s4bRciCLgfFLD0H59Pmb8y55DaviDO0OYReEtWcP3hbG
3zeX3GRtJk4uXE13kpQouoe97Qdvw5jevsVs5ZTz4y4GsguJ/pdu6k5O/yMbRV7G
DVVTaeXWT/YDduwII/ThkrxqFBBqk4GZy/RwpVNP8ywJhUKEhHfP0ksxyZO6bWYM
oKLi6IpEyFHGscV8q22QuITb15/qKCXsGOE+spL1KhN1YchKU/x9r3Jq3xe7pYsf
1CpmqZsOrG/OY4bL7khEX0GLQd83Bcssn8BcS00f9KGw4dhaz9UCK/XAi5eorL6U
8JWArasqOXM6OXCHBhV5LjAfbt0YyMp/kG0us9NQy1P4nKlaobNriOPz+444ihQh
0YVG11TsWPdcTT1lpOQUVM3riKZIUb4dU58jFyCEKVZrLaTLCrY=
=8/cI
-----END PGP SIGNATURE-----

--ckmxisey55ex6td7--
