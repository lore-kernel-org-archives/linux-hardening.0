Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950917;
	b=CsiW8aPfIBxpCvgwCSlprsjeWUDH++ZtP4Qo/qepGW3nISf0L3NG5pl8ERiGgP5Q91Mq
	 oxf7kGxqcYxCjM3RjImJ3dtpnsytgpmhx9L3cey55GLAKvLYDEaONPHy7TNSlfV8M77jm
	 71y9RZlDwioLVc3b6z68tnUceOZcfuKZ6u3X/xA2T5yNVXPlcASWZ/hKv5GIVLIaEKGVo
	 x2D+EhoCqCFFDwakAh7VPhgMM7w4jsCkDxbdD9h0S+QJind/MvWQTdDreV3FbNQNmwg/v
	 AI8ARoFo+g0X7zGaoe1Wtyh00peTWtpAg2w7csL8deU15CQRFRRKoXrZwiI80Yh3i+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950917;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gC+IwSzZIVse3qU3ku28MuAKOXlrm/ilwD5TfnPhjh8=;
	b=p6uExJxAWr4CRurxE+v09iny1xIe13Az4zssWqi7HyPT/dEoLcLZ6b+BrqHi7z8yUK6A
	 lbR2cx1gNPpLYZd+HoBNSN1g2FG4xrZqRfNheU5+naxOHlPO1TRPE5PkbTZ5XfKeW/Ce/
	 hP+5pcv/yT/dOzOBZ1wsezVFHEt0f6UUVBHnIcxjDbwMDYNXX9yONmnINQvdZTS1C/vR6
	 kq3kaW8lwK8v+iYJkWwt8f1Co5mwXTEYXNIhhseWFBwD8I+zdflkDta7BMeVuPbo1gX+C
	 RSAZvhmI7BEs0JGmEKq5nb2wcWZiBpbWpMseB2Dmd+Y4OEakwYzc6HiwMgIUBYndEBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQr9Wj4f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5271C606A31A
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 14:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQr9Wj4f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2F71F000D9;
	Tue, 22 Dec 2026 14:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797950916;
	bh=gC+IwSzZIVse3qU3ku28MuAKOXlrm/ilwD5TfnPhjh8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mQr9Wj4fKWf8EimYo20s8SNNffwe6NNPbYgVXjwOHR9E9LaUyAok5UGmQdSGYE1/l
	 k0+XcwKLn7uhWCwfbO6WP6DtYno8t4Vnwrp9ULc/UL4NH0ZIVQCGWpnPPoyViexRvG
	 3AOaYBTKED4N8LsOXM8qlMNfUAyVmA2LYf8DswM4KEW8015X+sQXXEO9KcBwlPMSVR
	 /fNXYeZpTdDg8MbsIGcnJ3NseWVBYHJaKP9UFVNd4C2QplIJPzK0+Nx6vztOTFlwcg
	 WhF75mwCtBZGxSOIRtHySaolZ4/1ampT6+qiNKvI+ZF/pGNK0Ovl5wrSOOQDMnOH2T
	 lt+U+fgRmNLyg==
Date: Tue, 22 Dec 2026 15:48:33 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: ramsha <ramsha@medios.digiscrypt.com>
Cc: linux-hardening@vger.kernel.org
Subject: Re: [PATCH] wifi: mwifiex: debugfs: bound multicast list in info read
Message-ID: <ayqNBQfNnwu4DNnp@devuan>
References: <CAHUbcTO6dWLADduEoAf_huGV8FZBPnqLYhfdFjGVZn54FDBRZw@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="l7n6kmkyciuehlfl"
Content-Disposition: inline
In-Reply-To: <CAHUbcTO6dWLADduEoAf_huGV8FZBPnqLYhfdFjGVZn54FDBRZw@mail.gmail.com>


--l7n6kmkyciuehlfl
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: ramsha <ramsha@medios.digiscrypt.com>
Cc: linux-hardening@vger.kernel.org
Subject: Re: [PATCH] wifi: mwifiex: debugfs: bound multicast list in info read
Message-ID: <ayqNBQfNnwu4DNnp@devuan>
References: <CAHUbcTO6dWLADduEoAf_huGV8FZBPnqLYhfdFjGVZn54FDBRZw@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAHUbcTO6dWLADduEoAf_huGV8FZBPnqLYhfdFjGVZn54FDBRZw@mail.gmail.com>

Hi ramsha,

> Date: 2026-12-22 08:59:08-0500
> From: ramsha <ramsha@medios.digiscrypt.com>
>
> mwifiex_info_read() formats the "info" debugfs file into a single
> PAGE_SIZE buffer. For station-mode interfaces it appends one
> "multicast_address[N]=3D"xx:xx:xx:xx:xx:xx"" line (41 to 43 bytes) for
> every address on the netdev multicast list, using plain sprintf() with
> no limit on the remaining space.
>=20
> The list is not bounded by the driver. MWIFIEX_MAX_MULTICAST_LIST_SIZE
> only limits what is sent to the firmware (seemwifiex_set_multicast_list()=
),
> not what the netdev holds, and local sockets joining multicast groups add
> entries to it. The fixed part of the output ahead of the list is roughly
> 650 bytes, so a list of about 85 or more addresses runs past the end of
> the page when the file is read.
>=20
> Stop the loop with scnprintf() once the page is full. The statistics
> and tx queue state printed after the list are also written with
> unbounded sprintf(), so keep MWIFIEX_INFO_TAIL_SIZE (512) bytes free
> for them. Their worst case is about 411 bytes: eight counter lines of
> up to 43 bytes, the carrier line, and four tx queues. Four is
> IEEE80211_NUM_ACS, the queue count passed to alloc_netdev_mqs().
> Addresses beyond what fits are not printed. The multicast_count line
> above them still shows the full number.
>=20
> The file is under debugfs, which is root-only by default, so the reader
> must be privileged, although the list contents are influenced by
> unprivileged users.
>=20
> Tested: compiled drivers/net/wireless/marvell/mwifiex/debugfs.o with
> W=3D1 (defconfig plus MWIFIEX=3Dm, CFG80211, DEBUG_FS), no warnings, and
> checkpatch.pl --strict is clean. Not tested: the overflow was not
> reproduced and the patch was not run, because no mwifiex hardware was
> available.
>=20
> nxpwifi/debugfs.c has the same loop and is not changed here.
>=20
> Fixes: 5e6e3a92b9a4 ("wireless: mwifiex: initial commit for Marvell
> mwifiex driver")
>=20
> Signed-off-by: Ramsha <ramsha@medios.digiscrypt.com>
> ---
>  drivers/net/wireless/marvell/mwifiex/debugfs.c | 17 ++++++++++++++---
>  1 file changed, 14 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/net/wireless/marvell/mwifiex/debugfs.c
> b/drivers/net/wireless/marvell/mwifiex/debugfs.c
> index 573768b6ad91..5914680bb858 100644
> --- a/drivers/net/wireless/marvell/mwifiex/debugfs.c
> +++ b/drivers/net/wireless/marvell/mwifiex/debugfs.c
> @@ -28,6 +28,12 @@ static char *bss_modes[] =3D {
>  	"P2P_DEVICE",
>  };
>=20
> +/*
> + * Space kept free in the 'info' page for the fixed-size statistics and
> + * queue state printed after the multicast address list.
> + */
> +#define MWIFIEX_INFO_TAIL_SIZE	512
> +
>  /*
>   * Proc info file read handler.
>   *
> @@ -111,9 +117,14 @@ mwifiex_info_read(struct file *file, char __user *ub=
uf,
>  		p +=3D sprintf(p, "region_code=3D\"0x%x\"\n",
>  			     priv->adapter->region_code);
>=20
> -		netdev_for_each_mc_addr(ha, netdev)
> -			p +=3D sprintf(p, "multicast_address[%d]=3D\"%pM\"\n",
> -					i++, ha->addr);
> +		netdev_for_each_mc_addr(ha, netdev) {
> +			if (page + PAGE_SIZE - p <=3D MWIFIEX_INFO_TAIL_SIZE)
> +				break;
> +			p +=3D scnprintf(p, page + PAGE_SIZE - p -
> +				       MWIFIEX_INFO_TAIL_SIZE,

This feels quite brittle.  How about using a pointer variable to mark
the delimiter, which would simplify the arithmetic?

Also, the conditional break would be better after the scnprintf() call,
avoiding unnecessarily finding the next iteration.

	diff --git i/drivers/net/wireless/marvell/mwifiex/debugfs.c w/drivers/net/=
wireless/marvell/mwifiex/debugfs.c
	index 573768b6ad91..22735293b7a6 100644
	--- i/drivers/net/wireless/marvell/mwifiex/debugfs.c
	+++ w/drivers/net/wireless/marvell/mwifiex/debugfs.c
	@@ -101,6 +101,8 @@ mwifiex_info_read(struct file *file, char __user *ubuf,
		p +=3D sprintf(p, "mac_address=3D\"%pM\"\n", netdev->dev_addr);
	=20
		if (GET_BSS_ROLE(priv) =3D=3D MWIFIEX_BSS_ROLE_STA) {
	+               char *e;
	+
			p +=3D sprintf(p, "multicast_count=3D\"%d\"\n",
				     netdev_mc_count(netdev));
			p +=3D sprintf(p, "essid=3D\"%.*s\"\n", info.ssid.ssid_len,
	@@ -111,9 +113,13 @@ mwifiex_info_read(struct file *file, char __user *ubu=
f,
			p +=3D sprintf(p, "region_code=3D\"0x%x\"\n",
				     priv->adapter->region_code);
	=20
	-               netdev_for_each_mc_addr(ha, netdev)
	-                       p +=3D sprintf(p, "multicast_address[%d]=3D\"%pM\"=
\n",
	+               e =3D page + PAGE_SIZE - MWIFIEX_INFO_TAIL_SIZE;
	+               netdev_for_each_mc_addr(ha, netdev) {
	+                       p +=3D scnprintf(p, e-p, "multicast_address[%d]=3D=
\"%pM\"\n",
						i++, ha->addr);
	+                       if (p >=3D e)
	+                               break;
	+               }
		}
	=20
		p +=3D sprintf(p, "num_tx_bytes =3D %lu\n", priv->stats.tx_bytes);


Have a lovely day!
Alex

> +				       "multicast_address[%d]=3D\"%pM\"\n",
> +				       i++, ha->addr);
> +		}
>  	}
>=20
>  	p +=3D sprintf(p, "num_tx_bytes =3D %lu\n", priv->stats.tx_bytes);
> --=20
> 2.56.1
>=20

--=20
<https://www.alejandro-colomar.es>

--l7n6kmkyciuehlfl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsqjboACgkQ64mZXMKQ
wqmsaQ//aRm+mPWUZaBLjETF+7Rypmqs3QWyE3OS8pq3hMyYbdoEVr7P/6j+7XRm
dtaD7jM3CZfBpr/7Re3BVdfeLB6Zpfv867lFFUXGexiwV41h0QgSbp6SM2lsmZ+D
V2GfvJT9EE0gCLwvDi2pfx77l6sC8vvPLI0BnOR1qdXCAxHa7dOYinSEV7gV/Rom
y4ard76j5WBhM7n0a+lBtCi8gr82bIk+LLo+azBKDi7jYoKe41ZJz8Tsj3KMICnu
MCFmyMc/Mu2X4cO/uRvRIvKnY27JXetUyV0dqPHvCUaNZyamByXBNeSK8TzPPNz3
ECYeIvdR1xHrJj/2gpDDea5y8tmscsmpL7dQjFqNVUNHJF7GbKJHq3EqH6WkXHo9
xZeOxg+NXfZUPAwXrTX+XkO56C4z3WCkCgsxuB5x3GktPwutu3qlPxvZ0qA+AkzG
8heNlq7ABznoSjDqAgksvngUKT7mVcDMt0rSh9TMr2JcBGDckD37nAKdVC8XWeId
qsMBMVixZQS5FFRBXE2z4wEPXeTJzI60yMqQaMmXpn3Tpc5yPcIAnKnbQVMTIv9O
EcwUioepVfoC8fOGxoRjdY9A/jp3J1ReWwJLhbLY+5TrSeLZVCwti2C6D4Ni6qLJ
WE5pW3ZuclonvKFujRWkQgeLof+Du0fqCbFAR+eVcg5DzL5oKpI=
=PxhU
-----END PGP SIGNATURE-----

--l7n6kmkyciuehlfl--
