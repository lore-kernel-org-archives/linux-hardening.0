Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757703;
	b=nIrErkHP3ypw8UzQ6cuuR3MevRIxJ4fGzPDkxQJRg1/HYzYDEA1sYmnGvovcySjHjvir
	 Wtodr5rfFht4de935M82OvsbYLKnxJkr0dsBa7NMvCMGXl+wNcijMxw451dUhwKEQDjpH
	 5ASrAE7kTKtRq29zz2+0/Sg6As8Ul/PQI7zgBLFz4PlFdYntMk2phRjETvDbJPnV3mf8U
	 +C290xikM84+tOoxL/imPnEoDBpJpKXvAPVlFGSG6L8ze4m155yVczimH2ChvSea02KEG
	 csUbVYdv4Y/CUnlF1QCX5IcNtD1QIImXUNpgL//y9gaz3hsU0u4tMpx3ijTCYi2/7Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757703;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8Vz9g7l2n/t98rwvj+9MHo5mmsLdG3t8hGMpnitUz9w=;
	b=jr0X9KdMAQSYZMVvmvR0SrKvlh7vyJKYS6WNz2oNqjqBcRsT22iHuzG/N6LQbMgYCLbe
	 sPnKIltDg523rZUCHfMyZy9r/q+UKHx7xvT5yf+unNOQ5pE8PkwDNbPTs5j9xrHCJ7toh
	 jku/NXvcXZFCGLLcLDjRddKJK++D1HPW6I8H7HsaQstJfSLrm6lTCK+fuFWcGPm2Kxqwg
	 gm8JHlAvOxoUZhefT+Hu4MQLp7jZbrOeJqIaxEB6VGvEsUR8sKPRuavYSv2w2LIY2Nc2Y
	 SNgJo9tx/Z1pKIvuPEncbdTnJf5gI8JZx8MxEntWGOa4HppQbGUDoVSIGWvSOB3I0qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVIhA00O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC81606A31D
	for <linux-hardening@vger.kernel.org>; Tue,  8 Dec 2026 19:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVIhA00O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5855C1F0092B;
	Tue,  8 Dec 2026 19:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757703;
	bh=8Vz9g7l2n/t98rwvj+9MHo5mmsLdG3t8hGMpnitUz9w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mVIhA00OolARJymaQFhTtELpyREjHwQpw2ryi1Ut1Nl8PywSm5mXUbnPGurKkItPW
	 V0CLUFs3kblf6DEl090UWDyfQ10YOD/K+NGqjvS2CM2yZdIycB5NEjeYK7Xjt0TFUU
	 HeRJzNtFCIYnuz9xA5AUJKhB0S9nEGDC5dv70pTAhNnY+la9dYsrg63TQfA9u3Ljmc
	 sS0grfn5LslnQqVCRZrHD8hSeOIJIijfrZNnR2TKlhk5zHl7JPzj/EHeTBYungYi8B
	 hnO5jE4Cn3qwWGFOqp8wy9Lhmziiy0d80lHxWfO7d8jcd//99Byeb9x5aePgOM9gIK
	 kr6aiebwsvNTw==
Date: Tue, 8 Dec 2026 20:21:38 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Anggara Putra <anggaraputra87.ap@gmail.com>
Cc: linux-hardening@vger.kernel.org
Subject: Re: [PATCH RESEND] riscv: kgdb: Use string prefixes for XML transfer
 requests
Message-ID: <axhX_cfV2it2JaPw@devuan>
References: <CALo22m1U85H5u18eH=RUt0bSb8qifamq=5ueGVJeHyxxwBR7Kw@mail.gmail.com>
 <CALo22m0xiyfG-oMK2Nh82V4FeMxUvX3iDAqypaaL=jiL-xaUBg@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="j455hqdkvyq3wyuy"
Content-Disposition: inline
In-Reply-To: <CALo22m0xiyfG-oMK2Nh82V4FeMxUvX3iDAqypaaL=jiL-xaUBg@mail.gmail.com>


--j455hqdkvyq3wyuy
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Anggara Putra <anggaraputra87.ap@gmail.com>
Cc: linux-hardening@vger.kernel.org
Subject: Re: [PATCH RESEND] riscv: kgdb: Use string prefixes for XML transfer
 requests
Message-ID: <axhX_cfV2it2JaPw@devuan>
References: <CALo22m1U85H5u18eH=RUt0bSb8qifamq=5ueGVJeHyxxwBR7Kw@mail.gmail.com>
 <CALo22m0xiyfG-oMK2Nh82V4FeMxUvX3iDAqypaaL=jiL-xaUBg@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CALo22m0xiyfG-oMK2Nh82V4FeMxUvX3iDAqypaaL=jiL-xaUBg@mail.gmail.com>

Hi Anggara,

> Date: 2026-12-06 05:20:05-0800
> From: Anggara Putra <anggaraputra87.ap@gmail.com>
>
> The RISC-V KGDB stub uses fixed-width arrays for two GDB packet
> prefixes. The arrays omit the terminating NUL, which GCC diagnoses
> when -Wunterminated-string-initialization is enabled. The existing
> strncmp() calls compare only the prefix bytes.
>=20
> Let the compiler size the arrays and use strstarts() to preserve that
> prefix match, including when packet parameters follow the prefix.
>=20
> OpenAI Codex assisted with the patch, commit message, and local tests
> using the public KSPP compiler diagnostics.
>=20
> Link: https://github.com/KSPP/linux/issues/373
> Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>

Reviewed-by: Alejandro Colomar <alx@kernel.org>

> ---
> The kgdb object built for both RV32 and RV64.
>=20
>  arch/riscv/include/asm/gdb_xml.h | 6 +++---
>  arch/riscv/kernel/kgdb.c         | 6 ++----
>  2 files changed, 5 insertions(+), 7 deletions(-)
>=20
> diff --git a/arch/riscv/include/asm/gdb_xml.h b/arch/riscv/include/asm/gd=
b_xml.h
> index 0934211..db7aa4a 100644
> --- a/arch/riscv/include/asm/gdb_xml.h
> +++ b/arch/riscv/include/asm/gdb_xml.h
> @@ -6,10 +6,10 @@
>  const char riscv_gdb_stub_feature[64] =3D
>  			"PacketSize=3D800;qXfer:features:read+;";
>=20
> -static const char gdb_xfer_read_target[31] =3D "qXfer:features:read:targ=
et.xml:";
> +static const char gdb_xfer_read_target[] =3D "qXfer:features:read:target=
=2Exml:";

This transforms the non-string (it wasn't terminated) into a string.
(Same with the two below).

This is necessary for the transformation below to using strstarts().

LGTM.

>=20
>  #ifdef CONFIG_64BIT
> -static const char gdb_xfer_read_cpuxml[39] =3D
> +static const char gdb_xfer_read_cpuxml[] =3D
>  			"qXfer:features:read:riscv-64bit-cpu.xml";
>=20
>  static const char riscv_gdb_stub_target_desc[256] =3D
> @@ -61,7 +61,7 @@ static const char riscv_gdb_stub_cpuxml[2048] =3D
>  "<reg name=3D\""DBG_REG_CAUSE"\" bitsize=3D\"64\" type=3D\"int\"/>"
>  "</feature>";
>  #else
> -static const char gdb_xfer_read_cpuxml[39] =3D
> +static const char gdb_xfer_read_cpuxml[] =3D
>  			"qXfer:features:read:riscv-32bit-cpu.xml";

I have also verified that nothing else is using these.

	$ git grep gdb_xfer_read_cpuxml
	arch/riscv/include/asm/gdb_xml.h:static const char gdb_xfer_read_cpuxml[39=
] =3D
	arch/riscv/include/asm/gdb_xml.h:static const char gdb_xfer_read_cpuxml[39=
] =3D
	arch/riscv/kernel/kgdb.c:       else if (!strncmp(remcom_in_buffer, gdb_xf=
er_read_cpuxml,
	arch/riscv/kernel/kgdb.c:                         sizeof(gdb_xfer_read_cpu=
xml)))
	$ git grep gdb_xfer_read_cpuxml
	arch/riscv/include/asm/gdb_xml.h:static const char gdb_xfer_read_cpuxml[39=
] =3D
	arch/riscv/include/asm/gdb_xml.h:static const char gdb_xfer_read_cpuxml[39=
] =3D
	arch/riscv/kernel/kgdb.c:       else if (!strncmp(remcom_in_buffer, gdb_xf=
er_read_cpuxml,
	arch/riscv/kernel/kgdb.c:                         sizeof(gdb_xfer_read_cpu=
xml)))

LGTM.

>  static const char riscv_gdb_stub_target_desc[256] =3D
> diff --git a/arch/riscv/kernel/kgdb.c b/arch/riscv/kernel/kgdb.c
> index b833408..ae45a5b 100644
> --- a/arch/riscv/kernel/kgdb.c
> +++ b/arch/riscv/kernel/kgdb.c
> @@ -264,11 +264,9 @@ noinline void arch_kgdb_breakpoint(void)
>  void kgdb_arch_handle_qxfer_pkt(char *remcom_in_buffer,
>  				char *remcom_out_buffer)
>  {
> -	if (!strncmp(remcom_in_buffer, gdb_xfer_read_target,
> -		     sizeof(gdb_xfer_read_target)))
> +	if (strstarts(remcom_in_buffer, gdb_xfer_read_target))
>  		strscpy(remcom_out_buffer, riscv_gdb_stub_target_desc, BUFMAX);
> -	else if (!strncmp(remcom_in_buffer, gdb_xfer_read_cpuxml,
> -			  sizeof(gdb_xfer_read_cpuxml)))
> +	else if (strstarts(remcom_in_buffer, gdb_xfer_read_cpuxml))
>  		strscpy(remcom_out_buffer, riscv_gdb_stub_cpuxml, BUFMAX);

The uses of strstarts() are correct.

LGTM.


Have a lovely night!
Alex

>  }
>=20

--=20
<https://www.alejandro-colomar.es>

--j455hqdkvyq3wyuy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsYWLwACgkQ64mZXMKQ
wqmbkA//Uk2td7j7480uldQiOlOWgCqc5Xt9F08Nh6u2Aje55qw/qaUmkNl8MZ9j
lGgU/xcs+8FrlYj11V/clySwYtJo2TuxLiIqCvFMqHzrl5tJnZDJT1kWuTvn0aHA
FVJN/YN0R2akbzanKf2F/x3B37p/Wq4QZAO8HYGvuXt6Xm8T3But8yWTPnMVHhV0
RJTFXB+vNRo7msd+QgusWp1SB/duhcrABXZswLK53oABm5bc1/8TFnAGeHruGTyz
hpjUpmw8Rs9qdpd45gVtMoPIJdlXte5t4CcmF+XvZ8Lequy7asHeB9NuYgOPkGs9
+/OIdegfziu0oS5e4VZ5NnWQ0WMIfqJa0s9Hfooh9CmnmOA8sN3tZhSsXcOen6rG
1XUrMzFD9TeZjpk3uydoMThEfu2U2bi0SBIqnZb7TkQVMTL4ba8wXsvapSPo4vlr
Ef0la2/Yod+mgB0WtDrb9nHMa/PXlUyYuF2JIlz+i8F2X5c3moz97YQjKnyJxZoY
4LzKo8R7RtrSl5Z/zBwH5UQL6atZUo0NcucZZSrOjkqh9scEApS8+W7WlGhEYcCX
tLN3Vr8cVzFlAb/RJHqPWxj806iO2hitZMlYQ5eGeyCH78zlndYkgpQy9C5Cqczv
Yjm625v8ylTNwpi2eHYkNy3VtKxIw1eeBea40EASSJ8ya/ob8AA=
=6ESS
-----END PGP SIGNATURE-----

--j455hqdkvyq3wyuy--
