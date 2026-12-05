Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796466517;
	b=LYHTcnJ0D/FoNfN31c4IqqF+QdxW+aXTu2f0nnTdCB+Om/vegDr+GJZVlp2SyMVluhGR
	 9LGKvWb6H1XXZSe9pi9U13YRswgdi5F+b4rbFxuyGP9JsEmUsEh3fEyoYymk7vMEgTRfK
	 OfWurWGamY2PNuL/Yrl2c54OX6emZV1Er3wCkAllBTyclvHedhwxQrCSb/M9Dkd2eAPWk
	 MS/8jpGAnqfVcNxELn/qOvcJverx2lX6sjWLD+M4nnVjgGElm8ClYLyrYxFwj77IMSVdy
	 lhTSyargHl+yheVV5BC3PLm8+qpT5GapdOwthGyMJNuGMgQ4u8M19MahdjYtZnezmow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466517;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gqqHMUxmFtD5p/rjP67kz8fhdg6srbUwBkpBtrZN5FQ=;
	b=01wtmDhOnAk00l1wo5JK//WyXbQT3Ce2LuAsfA23QvG7ckWXPTMrNketB7uAiPiT295o
	 WK5oWw2XY5v22ae7dhRFRxfGRC+HQ9LRLwu1TGdiJ1WN7e9HMx+X4GqqO15hTK8TbDWtE
	 4jjO8o0RjO30Pw2uWo6mpLD2hfKUFtqgaeYWBAhd6+r4rF3qLTKRNuHApMYcOB/5MuWk3
	 maPUuevq+VdsJUMfUvDsP5OhkNDGDgnWVTDR768QTwEvS3dTJNngEy/C+1U1hhrRxoXqf
	 KDb+1asAi4CphK+fq2xFNFdG3ASq+cJDu6MLuFkM350J5VJGAbdT+9F8kUAUUevce0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejYKD12P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87299606A322;
	Sat,  5 Dec 2026 10:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejYKD12P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 142581F00936;
	Sat,  5 Dec 2026 10:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796466517;
	bh=gqqHMUxmFtD5p/rjP67kz8fhdg6srbUwBkpBtrZN5FQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ejYKD12Pjz3FwXgC9xXxzUZtT3fphaaj1GunYRFgZ2R2xsN9hrfs4wzqCoVxoRqgQ
	 nUS9PH5os/ShNhSxDRN0EMFKom0B4YGt2zMwTRb398bWXZQ9Q2aoS8QWYdBbFAFmn5
	 qYIn1IAyN/55Xr/XH/Y8IQ/uflcppQRQGz4vNNt1gy53P74WdgUKqafHh5IJj5W3YF
	 5NoBx+GTrpDTOHzHh6HU1CQIebnPPlU/bF2PDCHtyRA5dNbn3+Dbp8mfhJN+SLC5ZT
	 nbEPFJiYHLYnWR4wWvzrMJNWub3lwD0rpQa3HQXmqtZlS8fN6R+sEDju5jdibL3W7s
	 bKPjZXwhHqW9w==
Date: Sat, 5 Dec 2026 11:28:32 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	Justin Stitt <justinstitt@google.com>, Bill Wendling <morbo@google.com>, 
	David Laight <david.laight.linux@gmail.com>
Subject: Re: [PATCH v2] media: radio: Replace strlcat() with scnprintf() in
 TEA drivers
Message-ID: <axPmz3NFRjKWee-u@devuan>
References: <20261106074639.452630-1-nikitash.mariiaw@gmail.com>
 <20261204-strlcat-removal-tea-radio-v2-1-107a2e4c9d61@gmail.com>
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
	protocol="application/pgp-signature"; boundary="yxwjtsxqiovqx7uq"
Content-Disposition: inline
In-Reply-To: <20261204-strlcat-removal-tea-radio-v2-1-107a2e4c9d61@gmail.com>


--yxwjtsxqiovqx7uq
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	Justin Stitt <justinstitt@google.com>, Bill Wendling <morbo@google.com>, 
	David Laight <david.laight.linux@gmail.com>
Subject: Re: [PATCH v2] media: radio: Replace strlcat() with scnprintf() in
 TEA drivers
Message-ID: <axPmz3NFRjKWee-u@devuan>
References: <20261106074639.452630-1-nikitash.mariiaw@gmail.com>
 <20261204-strlcat-removal-tea-radio-v2-1-107a2e4c9d61@gmail.com>
MIME-Version: 1.0
In-Reply-To: <20261204-strlcat-removal-tea-radio-v2-1-107a2e4c9d61@gmail.com>

Hi Mariia,

> Date: 2026-12-04 18:03:33-0800
> From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
>
> In preparation for removing the deprecated strlcat() API[1],
> replace the strscpy() and strlcat() calls used to construct
> V4L2 card names in the TEA5777 and TEA575x radio drivers.
>=20
> Construct each card name with a single scnprintf() call, preserving
> the original output and truncation behavior.
>=20
> Link: https://github.com/KSPP/linux/issues/370 [1]
> Signed-off-by: Mariia Nikitash <nikitash.mariiaw@gmail.com>
> ---
> Changes in v2:
> - Use scnprintf() instead of seq_buf based on reviewer feedback.
> ---
>  drivers/media/radio/radio-tea5777.c | 3 +--
>  drivers/media/radio/tea575x.c       | 4 ++--
>  2 files changed, 3 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/media/radio/radio-tea5777.c b/drivers/media/radio/ra=
dio-tea5777.c
> index fb9de7bbcd19..63e7369bedad 100644
> --- a/drivers/media/radio/radio-tea5777.c
> +++ b/drivers/media/radio/radio-tea5777.c
> @@ -257,8 +257,7 @@ static int vidioc_querycap(struct file *file, void  *=
priv,
>  	struct radio_tea5777 *tea =3D video_drvdata(file);
> =20
>  	strscpy(v->driver, tea->v4l2_dev->name, sizeof(v->driver));
> -	strscpy(v->card, tea->card, sizeof(v->card));
> -	strlcat(v->card, " TEA5777", sizeof(v->card));
> +	scnprintf(v->card, sizeof(v->card), "%s TEA5777", tea->card);

Should we use ARRAY_SIZE() instead of sizeof()?  It will make sure that
v->card is actually an array.  And since it's a char array, it shouldn't
matter whether we count the number of elements or the size in bytes.

In any case,

Reviewed-by: Alejandro Colomar <alx@kernel.org>


Have a lovely day!
Alex

>  	strscpy(v->bus_info, tea->bus_info, sizeof(v->bus_info));
>  	return 0;
>  }
> diff --git a/drivers/media/radio/tea575x.c b/drivers/media/radio/tea575x.c
> index c37315226c42..9a91ccedcf30 100644
> --- a/drivers/media/radio/tea575x.c
> +++ b/drivers/media/radio/tea575x.c
> @@ -223,8 +223,8 @@ static int vidioc_querycap(struct file *file, void  *=
priv,
>  	struct snd_tea575x *tea =3D video_drvdata(file);
> =20
>  	strscpy(v->driver, tea->v4l2_dev->name, sizeof(v->driver));
> -	strscpy(v->card, tea->card, sizeof(v->card));
> -	strlcat(v->card, tea->tea5759 ? " TEA5759" : " TEA5757", sizeof(v->card=
));
> +	scnprintf(v->card, sizeof(v->card), "%s%s", tea->card,
> +		  tea->tea5759 ? " TEA5759" : " TEA5757");
>  	strscpy(v->bus_info, tea->bus_info, sizeof(v->bus_info));
>  	return 0;
>  }
>=20
> ---
> base-commit: 05441d697f7f9a927264f4058cbbc6a03dfcac9d
> change-id: 20261203-strlcat-removal-tea-radio-8a531e00f706
>=20

--=20
<https://www.alejandro-colomar.es>

--yxwjtsxqiovqx7uq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsT50oACgkQ64mZXMKQ
wqnMhBAApK0PC1SU2ms2T58eSXPcNod0GrqzxURDVGTC98+KYkW+Dv1/s7YXCqEj
mtBVzQYqCv820zEpa/skYOF2kTouYGyu+D4UGQ8vkqanOeHGNTRGZ5NnQUwt92nV
0JjGbtrvT3Amz0hUI0bp1umtLzGWr48gJF5Ms3y26NiuE51ncnc2s09LgMusT+16
Fc0uGzmfrrZaOSxHlPC6HII0HEb0AnUp6HPuGVM4XsfJKgo/Ce7u+YP5QtTrV/hM
HmqCyQrmALh3BQPSeEi7Zyp6GikrEwc6eHoig0Gxb+eJJSxUqCbr5M5vZK4jHSdN
dEvBRxOPmsQBBjC+oem3w9rsYFWADZ/No6W/1rqSG6pLJQJUGjtfEzsyFyfyCpyj
CidNJm+bud3ZGhI7nrIpDC+5aG5lgAyeIsnMG4WHZaV2+R7NtYfNwVZlR2BSAw3F
C1PF405MpNpevG0jQtW/d6BbCU78ZqF2BsVg5qMRc+6Q9sTLmz7EUCBdUkrIaGbj
JLeu2q0DelEjQE+sVyIVuejMzpSBcYaAC9pEm4p0kyEscuqcRHKUXP7teusFv0xt
eXXu1UMpxblIRTCgiFINQu58LQ8EZeyvBGQxCTh6Z5EX9qPpc1ZRNe5H9ykj7w6K
SDsnmBwqBM4qIie/a2qW7Qwuwj/3vXg5I/OCYOzi8qk/m3DzZgQ=
=fqGg
-----END PGP SIGNATURE-----

--yxwjtsxqiovqx7uq--
