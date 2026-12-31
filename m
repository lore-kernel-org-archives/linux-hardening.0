Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712888;
	b=qww48rIR9upDnRTyOuTs6Nv0i7XaYCi/W3dehUzuU9smtUzDwkmQR3LgdmrsUCjvMKtR
	 hB+HBuydoT/bAxBsQuc+dERm4sid09Xd1jSR+bvrW+rdQKRfKo5ntNR6sUb5PQupRh2R0
	 BPecswS39Mu0SA9F3RNCxx1MufIoBBH6jg31zDZI3kd9kLIf1ej0EHIPQgLxSqvjohC84
	 l3yDjjAbLVSyLjC28bk/wWD2j1cN5tfu+B4hAClTzDZvmDhfVIvqu1Up5huTyB4F+9mkv
	 jPkmaS4t9ePpbMQHXfYy987nNlDLjMFo4Y7YVewgOAbsTyRe3bE5wLrAg7NvvkAVdvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712888;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fVTvVU2AAlVGe3Ud79t/CmVMMxY1skdNeeKWvht8tXE=;
	b=xOBC4+ua6PhtobkGOIHxmhIGdh8qigEFgwHZ8naczrJSGflo5T6At+CzUFu3zorIadxu
	 3qQ7cWSMOf/A/47PCoK0XqCpnQhgYiKMB+ZGB7bLaUH3WqdiMUwXVccFbtxB8ExuIq6XT
	 w15YtcGSEaI55SSNq0k58L3aOgJCq26aqh6P2Cf4KkcS844E91/EBCf5cqE4ljLoQ8VTT
	 IQuXDvSgIltLz1sXpeOhHY+rYTcqjmJAyzCM4RoywrsRaLVAXSxsQB1OFd0m3XKxY6OoX
	 NCm8V2SOil86MIQECxJYA+0TpvgmZfRCpZI76o+z+I2AsJs+wwawjx5pHX7XdiUB3QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrHeElyO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A568606A698;
	Thu, 31 Dec 2026 10:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrHeElyO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0A531F000DB;
	Thu, 31 Dec 2026 10:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712887;
	bh=fVTvVU2AAlVGe3Ud79t/CmVMMxY1skdNeeKWvht8tXE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mrHeElyOAJOVMcgqnbYoKUIr41PRTS6lrZ1zs6CPJWsDzPR1DUqA5Gn4OUpKW7rzq
	 l2r+q0wx2iqT9f17GYViXmA1hQVM6L0YW9qm7UHZFho/U5PJS2teH23zGOKUMsdK7H
	 x5Dhpg/npM6LX1GgDBu4VJlgTOaU8WQE3JA/uj8hL8xYI+0IAKnlqTS0oQBdjds8jB
	 ht3XHrMulVD/ZJtubZacevWaEnZZ9v7ledPbxC5qv25We52qJVXqj+7y/zeF2EGLRt
	 sNlvpnLMS+Eh26Wz//ncCeXrNFAhRcIb/XEU617rvtcKFLcRU/apFQvG3QrnKRhhWr
	 VQ9Egqr93TEaA==
Date: Thu, 31 Dec 2026 11:28:01 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Cc: arend.vanspriel@broadcom.com, linux-wireless@vger.kernel.org, 
	brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, 
	linux-hardening@vger.kernel.org, morbo@google.com, kees@kernel.org, justinstitt@google.com, 
	pkshih@realtek.com, alx@kernel.org
Subject: Re: [PATCH v3] wifi: brcmfmac: Replace strlcat() with snprintf() in
 brcmf_fw_alloc_request()
Message-ID: <azYt4ml62RYUSSQZ@devuan>
References: <20261224080315.16715-1-nikitash.mariiaw@gmail.com>
 <ay0T78UUXkb-ddjF@devuan>
 <CAPDEY+XNe=XxfFEJ=jx+_+Q0N-+ZUc+2omtTyZanF7H6EPvcQA@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="zfwxerrgzfuhtn72"
Content-Disposition: inline
In-Reply-To: <CAPDEY+XNe=XxfFEJ=jx+_+Q0N-+ZUc+2omtTyZanF7H6EPvcQA@mail.gmail.com>


--zfwxerrgzfuhtn72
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
Message-ID: <azYt4ml62RYUSSQZ@devuan>
References: <20261224080315.16715-1-nikitash.mariiaw@gmail.com>
 <ay0T78UUXkb-ddjF@devuan>
 <CAPDEY+XNe=XxfFEJ=jx+_+Q0N-+ZUc+2omtTyZanF7H6EPvcQA@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAPDEY+XNe=XxfFEJ=jx+_+Q0N-+ZUc+2omtTyZanF7H6EPvcQA@mail.gmail.com>

Hi Mariia,

> Date: 2026-12-30 19:57:02-0800
> From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
>
[...]
> > > +                      (mp_path_len && end !=3D '/') ? "/" : "",
> >
> > I find positive logic slightly easier to follow on average than negativ=
e,
> > and I think in this case it'd improve the code.  How about this?
> >
> >                         (mp_path_len && end =3D=3D '/') ? "" : "/",
> >
>=20
> Thanks for the suggestion! I think it would change the behavior when
> mp_path_len is zero, as it would insert a leading '/' even when no
> alternative firmware path is provided.
> An equivalent alternative would be:
>=20
>                           (!mp_path_len || end =3D=3D '/') ? "" : "/"

Ouch!  Indeed!

> However, since Arend confirmed in the v2 review that the
> implementation is equivalent to the original code, I think we could
> keep the current expression.

That's fine too; thanks!

> > Sorry for not having seen this in v2!
> >
> >
> > Have a lovely day!
> > Alex
>=20
>=20
> Happy holidays!
>=20
> Best,
> Mariia

Have a lovely new year!

Cheers,
Alex

--=20
Alejandro Colomar
PGP fingerprint: A9348594CE31283A826FBDD8D57633D441E25BB5

--zfwxerrgzfuhtn72
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAms2LicACgkQ64mZXMKQ
wqn0XA//YSsCHA46mKcYOkwXqwuFYsT/kRxcVAHzedh/KBoDNVBo9GS4N7mosFKd
6DIkvfaIvf1gC98P7vacEZvRpUc33MlCmGwKB35fzLF5Mqi4M+iClGVTfY5otZnk
xyd3qv2+P4ussn++WUgGGHXJfbBOjJrt17SK6dgk0NbYz6YHMlRfbGg0NM79Lzut
j8jaq7JqLfBVSksZjklg5JX6ljXhGu08mG2GFdoMRlz7iYyFLGMOdAzLNRAUk5kN
RMVrLHFgwUd8IgaxwPLQgXyxAB6idZmd9XhG23NiB/3GOdHrVvRwE0D1cB2dPctG
pXttBYiFhllqo7rO/kyXXbHLNjWAA5WQvWFEAjIR+GcRHRXIKeWI1xXlBo0oJjBK
YvtXrIP7YauSeQpJaBJL0KCbecs1leSchXrj1n0k3oQV22nCCeaFWwAFPuh3+6qL
UjqJ4sA6Ne0cS69RYm7egt6B2nm4ykWNSyG1DOe82vrvdP3b1jMmsQFQrPNmXE4k
RaNS9/rkpwpI80duGRm/6fxgWYDSYLIhyWadoGOVUkndbHn03XMw1YVSMhS/RPub
HpEDmxekW8BT/gVnBNrn+Nukp2BN2k1lv+Jsc1WUb807LWigfNImzrVpJ2slsTn7
F5ZaOjPMZU3vU6Cf2nYbcdX/f16ZjDycczfhELXnIze0w3xK40U=
=z+u8
-----END PGP SIGNATURE-----

--zfwxerrgzfuhtn72--
