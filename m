Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080237;
	b=Hu3jJIAsnBpz+c0dHUFHkIqZZ+2XFNQmruUyE8531njJRogElvOoLhKeDVf3EK1abiJ8
	 YZ9f2mDE+MYWDwu57yltEVFXbO5YkoSrKiS2thieJDNTfyE8a71QVGwl+SYsCdL3OUTCC
	 VwBKGb6aGlLi1j3mQGFVOej/Q9or83VvLqJlqZPjpJeDVtkBRWhlJ/blRxD4/r51dpgTH
	 E/AA0eEGKZSrZmvNKVWYnkkOtQdKh5U4vmuJQ8eOrzyIE4lIlM8H4yerst7wrZjxI+WMi
	 4HcB6RRvhQHYd/4kF6lpwL1h9LHp/+qX6IKy9jvTuuxTxp0HheuECH7daXwvpwkTwVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080237;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BLVXXgZuqMjggucW2aT/iofsyxqbj34QzLQMVoNMPzY=;
	b=PMsY0BmnHWS+eVC/SnD/ojaZWjYC9T0S6nHDbKgc9mZDNeOTbV57Ryge+TwXisT6ytBf
	 h8wgvIR+vcw1V5UJPv64hJ4YsY2ad1y3WCS9bUOEvWgm3yE+JWTM2fk+xGsz2eQEqTc2Y
	 i08koPFz2QXYdVoqU56zX4PoPQi5cP+Q+vhcNr/1itix7Sdpl88MB6A9nYlJ8gPT/tlRP
	 7xEAfD852T/teIx2WGVhUxygE6beUmLewXcRMlFZYAGK2cIjmEj04JEDMuSX46G8qCJaY
	 Wl1oU5+W35bBDfRoZ/2I6niY2/67PQdkBKr15fQh0FbqBBK9qGdipV3YOg1eejTaBCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuHjzzNw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17948606A31A;
	Sat, 12 Dec 2026 12:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuHjzzNw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32ED1F00936;
	Sat, 12 Dec 2026 12:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080236;
	bh=BLVXXgZuqMjggucW2aT/iofsyxqbj34QzLQMVoNMPzY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KuHjzzNwSlX0kaENBAHe9sRT90gOsgqG9JpiBOv3v8l+N65WcMBW/0ASgbxBN17i+
	 HuTQM2sz52NdgdaSlJQBh084yObcYHm5N0iLTNE/LT2WY3PzUNr27hkuLPEwjNkzgw
	 KmqXOhyLU4AmubVtnnmee0i4Pm/Ewt1xgo4AwgCmNFBSTUS9uQvkEcwZdYTa1p9Sv3
	 iyoEtPnGQAT83OX+/shTGREe6OScvpI4ztAgrLxEkyigCnwVgQOlIp5K/V6oFVgE6s
	 DlEinW6huwFK06Juv00b9ioXZu0LueLuOlH4iLyeF5A1ITbTV47XUO/y+GG9tY1tDd
	 xMistjZgx6ODg==
Date: Sat, 12 Dec 2026 13:57:12 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Cc: arend.vanspriel@broadcom.com, linux-wireless@vger.kernel.org, 
	brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, 
	linux-hardening@vger.kernel.org, morbo@google.com, kees@kernel.org, justinstitt@google.com, 
	pkshih@realtek.com
Subject: Re: [PATCH v2] wifi: brcmfmac: Replace strlcat() with snprintf() in
 brcmf_fw_alloc_request()
Message-ID: <ax1DOBv2Z2OfcxcK@devuan>
References: <20261212071910.311041-1-nikitash.mariiaw@gmail.com>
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
	protocol="application/pgp-signature"; boundary="j2n465yrqpfhacqo"
Content-Disposition: inline
In-Reply-To: <20261212071910.311041-1-nikitash.mariiaw@gmail.com>


--j2n465yrqpfhacqo
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Cc: arend.vanspriel@broadcom.com, linux-wireless@vger.kernel.org, 
	brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, 
	linux-hardening@vger.kernel.org, morbo@google.com, kees@kernel.org, justinstitt@google.com, 
	pkshih@realtek.com
Subject: Re: [PATCH v2] wifi: brcmfmac: Replace strlcat() with snprintf() in
 brcmf_fw_alloc_request()
Message-ID: <ax1DOBv2Z2OfcxcK@devuan>
References: <20261212071910.311041-1-nikitash.mariiaw@gmail.com>
MIME-Version: 1.0
In-Reply-To: <20261212071910.311041-1-nikitash.mariiaw@gmail.com>

Hi Mariia,

> Date: 2026-12-11 23:19:10-0800
> From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
>
> From: Bill Wendling <morbo@google.com>
>=20
> brcmf_fw_alloc_request() constructs firmware file paths by chaining
> strscpy() and multiple strlcat() calls for the module parameter path,
> separator, base name, and extension.
>=20
> In preparation for removing the deprecated strlcat() API[1], format the
> complete firmware path in a single snprintf() call.
>=20
> Link: https://github.com/KSPP/linux/issues/370 [1]
> Signed-off-by: Bill Wendling <morbo@google.com>
> Signed-off-by: Mariia Nikitash <nikitash.mariiaw@gmail.com>
> ---
> Changes in v2:
> - Consolidate the two snprintf() calls into one, using mp_path_len
>   to preserve the empty firmware path behavior (thanks to Kees
>   and Arend).
> - Drop the inherited CodeMender Cc and Assisted-by trailers.
>=20
> v1: https://lore.kernel.org/all/20261014005553.71803-1-nikitash.mariiaw@g=
mail.com/
>=20
> I am shepherding this patch from Bill Wendling's original strlcat()
> removal series:
> https://lore.kernel.org/all/20260915081910.4142719-1-morbo@google.com/
>=20
> The initial implementation was developed with the assistance of
> Google's CodeMender agent.
>=20
>  .../broadcom/brcm80211/brcmfmac/firmware.c    | 19 +++----------------
>  1 file changed, 3 insertions(+), 16 deletions(-)
>=20
> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c =
b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
> index a2ee7b43aa21..bf2330abe79d 100644
> --- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
> @@ -850,22 +850,9 @@ brcmf_fw_alloc_request(u32 chip, u32 chiprev,
>  	fwreq->n_items =3D n_fwnames;
> =20
>  	for (j =3D 0; j < n_fwnames; j++) {
> -		fwreq->items[j].path =3D fwnames[j].path;
> -		fwnames[j].path[0] =3D '\0';
> -		/* check if firmware path is provided by module parameter */
> -		if (brcmf_mp_global.firmware_path[0] !=3D '\0') {

What happened to the conditional?  Why is it being removed?

I see kees mentioned in v1 that it was confusing, but it might be even
more confusing to remove it silently in a commit about strlcat(3) and
snprintf(3).  The commit message should say something about it.  How
about doing that in a preceding commit?


Have a lovely day!
Alex

> -			strscpy(fwnames[j].path, mp_path,
> -				BRCMF_FW_NAME_LEN);
> -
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

--j2n465yrqpfhacqo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsdRKIACgkQ64mZXMKQ
wqk4mxAAjRkaRjwMRqFJa4rPdKWCsNer+LLAo273Z8veRMHrjdaioEiDp5grPG7W
jaT0FFz3FE5+QfSDbvewfiwUAW5cKqoCFX7eiu7GRsM7wPnmAcsR115h3diBiAzu
bKpTg1aiWK6DqEAjbbipvVdIuhJqPZgPCTPtIWoVwLxJDpHYAxTrkHHCGCrKNXgL
fIvA4qCR6a9xyXNP3GYyQZEWebYOpgIE1DS+/URz89AZYJVutzTd/5v9m0eXUZeW
5Ab01j1PJdyLb3zLI+i+CkyDRl9iE0m4wcfVIzIpY0h/GBCixc06JGQ6X1dpz7Qt
nfmtCSn4NHKhMSleGuSV7k5eqtuqRNXnJrtcJD9cspb6oEn/JMxaBVn5sibJzxRM
SsKI/D29xvXpuMeokUVqmIVbUQ1ETqnYdUlGHRURsnvTfKgHA3eZhCncPRKbhaEN
SrQIlX52lcQ04ON0iGO7mOBvUnhL0Tsj0Gn5JyTuDzBxdrG93KFtSSP3lhKeSrGi
DD4zoOJDSzJ1ToN+rX58HNWNwTTySeCHVAaUvi5U7zsLaKguXDvBld27sXaEkg3y
dm2IBl+pD4HPFbjfndEAkCCJPDQVllaaAUgJPhjA19n1wBNPITYnuJVWUC1XB66y
0ibaF0T34iXXztXBLSx6/gTYt8HNp6jp76m0HgsUx7c8e1unuPM=
=ziAt
-----END PGP SIGNATURE-----

--j2n465yrqpfhacqo--
