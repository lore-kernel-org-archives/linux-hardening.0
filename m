Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967757;
	b=mG8tbMlrblgt41g7r/IpufrZfjMRIw5gejJWA4CD65O6HJyMUcQj4aFUzvKGOidjO3HT
	 n8p+/lVLsPfGzg1F9GBnE982cZnIBEoB3cSKi/84pRFKC3vUXg5MdhpbKt134z/h/h9NA
	 CRFvp4yKPed/MLBt8OhymiBynmEwQu+rU4mVYN3oGqTYaJoD872uSDuQUR8xIDl8377K+
	 ssAz3fXcm7bI4XHcnM+twSYUfPYxw+D+yFugNP7/1e23aD1yKlwxiomW7yYbCiU+Gy6/V
	 04oiyHshi9+kuj1GNVGyfYUtMXoKz55kuDcyNm0+92YuqmyrrGv5pCHzQhGj775TcxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=wb7jDgSEo5HRDhL+T3Pqf/njjfWEKKyNW+3iDnj+PPc=;
	b=c22UOrNUFvJJeW2kj3c5f19p3diANqfjlFNfpKmlZk2GxH8eSx0OJHFBzAnSVJdsp/Me
	 JsT40DlOH5JJt6u7U9JHZTD2TWImgCWnltFfsHj3MWrZvu8oQKpfJNQDyrfcSJgb3Zzu1
	 SDj50P69vyEwm0CZl8d27CSgp4vsJeC4IjSDGWvyjGh8QPZFmzCTwnIU2r0j9yHlWe8W4
	 hpKXWukfclO3y8cprPGJS9t/DocQVsZToWSyL7oxRosQNS83qWjw6q10HhohM8ED8+R8L
	 zBraOBUgmYV1Jle2EDlbN+XQ9SLkWNOs68gjGvC4bvtSdWCkMVm0jcTg3fJtB7NUj4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEcY7cxt;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9ECC606A334
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 19:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9ECC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEcY7cxt
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c649bfee7so82409785a.0
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 11:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967756; x=1798572556; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wb7jDgSEo5HRDhL+T3Pqf/njjfWEKKyNW+3iDnj+PPc=;
        b=pEcY7cxtie8rFd8vOuK6/mwgZqTLtAFFjRkmG3MK7d7Sn6ysInKoN5Wqi2j02vflvo
         ohQjyXmd+qxI59OtVK9jG9Er3MGSSFziJzNlmD0QhOIZ8e7lfx3ZQ6pof855qp3hZzXd
         yG+GXgiwoyC5omtgPqmIDjqL97oH6JQiL+u7uPZ2ZXQeOz1UEk5FqnyVYDFuts0i9SM5
         /Hgu7ZZC15eFh45xHHb8Oib4MxBbaL3Qyng8f4wKDaYn2HmCy5N0bd/92hd+Dos3Bh/c
         q2wZj03iEpVv/NOxtj69x10JtRy6d2HoXYyNizDWVIZr58SBzBskxl3p9m+y1ikOOTIA
         GYWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967756; x=1798572556;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wb7jDgSEo5HRDhL+T3Pqf/njjfWEKKyNW+3iDnj+PPc=;
        b=l4nxOyzTplUe1AWS0ohaBzEMIFVhrdTOHMZ0VlgqBb6bme0mHakM4ynlw9ppeIx+1T
         MJmn6ILKXu4F1NMZDuHF3r39JmP+NqtcRGigv1iKvKsPtgYpSxPV4q2EpdD/9u4mHVPu
         5EjrSxXv8uAk4uhHJ0eZWvw8KZu4mAh7d86bZwMQHnMgRbKCpzf1A5tYb01hsX4Axiki
         4u66bbiYa14F3x9mipjnhexWnPRx6jDkooe7tUnstCFF9A9cqsz4tIiud5qWW2PaXYzA
         PLjdtvIO2v9a/BML21EC8cBPi6d8sMg6BLAREmexLfUgWyIyMJCifFK7x7e5jHJJiIQu
         Mypg==
X-Forwarded-Encrypted: i=1; AL+hErGLlx0/Slk4BQjtrVcV2gRpKf+m5nTaxgia+hQLZAskKrLE3eT6yAtf6hRogWlJmSRvBVlr2cvWIB4/tCRzoTw=@vger.kernel.org
X-Gm-Message-State: AB4q+uETqz0/wpkGQbIN3OSE3ELQu7DFNkgT6WfzZ89Mdowc4QXy29/n
	dsZXQ8mg8igYpUlMHBXW5af64PtGZSw4iTpFcpPz8Hn8fKL6putQQzfD
X-Gm-Gg: AZFdTZcnURllsxgF6rGr2JX8MesdmIxy6OOKxtTnu5eRW1lt040d5lfEL6sKY6wggpS
	eUzXd+OwS8+ECQJ7uMVKlQCS3y4UzeBxHQwBRDEYc17K5KEhV4xx2VbgkOww2125nLfBliDDumD
	vRh2UA61uvzpQMyo70ANVY5RIgfoVOL7iAMG4lfNiBevjMFNT5gEglPf7TUBYUyOSJuuW/zZSq+
	IoFzDGwm4OzwmEajegxRE4yguG3RxHq0NP+F7dJqCt+kmQph5npGP08GNX3Fzxr+9o5XIBudaox
	mawqrvi+YIEd3pcFj1kB4KzRAsPCivt6WhksuyG8v/MZjH6eWdc8NxOia6ZkP3XVJXU4T5AFkCo
	4vtZCLPxgYOJkuM8ERwn1Z5NOzslCAUg/f774UnrscBV4iVjY9TXDB4CFrrhSrpdGY8LZ5HxfpA
	Sk3YUO2A0Oqx9Z40pz1XH9rABVpedR/737Fpr72jiYhvVbFmZ9NsC/MUyK7r8VbEE2S/ikTQlI/
	u1cdpZEdT3pS9q0YCTRosETovs2dsdfUOfhUUzmB9yT7s/grN5FK/ojLWrVWzBtM9FXcvEfbWFJ
	yO1x9KTnic1oW4a5QcLgSkGYh+t1/w8o+pfg
X-Received: by 2002:a05:620a:280d:b0:953:72f6:2be1 with SMTP id af79cd13be357-9562d93af82mr600679985a.42.1797967755561;
        Tue, 22 Dec 2026 11:29:15 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95316516c2dsm698603385a.10.2026.12.22.11.29.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:29:15 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 14:29:14 -0500
Message-Id: <DNRIDJI4E1NJ.26D6SQ2JYT8F0@gmail.com>
Subject: Re: [PATCH iwl-next v2 06/14] idpf: psp: add support for psp
 capabilities
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-7-stani@google.com>
In-Reply-To: <20261216102331.1525250-7-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for negotiating the PSP capabilities:
> - Introduce VIRTCHNL2_OP_PSP_GET_CAPS (565), enum virtchnl2_psp_caps
>   and struct virtchnl2_psp_get_caps (64 bytes, sent from the stack).
> - Introduce the common PSP key definitions:
>   enum virtchnl2_psp_key_type, VIRTCHNL2_PSP_KEY_SIZE_V0/V1,
>   enum virtchnl2_psp_domain_type and struct virtchnl2_psp_key_domain.
> - Implement idpf_send_get_psp_caps(), which requests all PSP
>   capabilities, and call it from idpf_psp_negotiate_caps(). PSP stays
>   disabled unless PSP version 0 keys are granted. The granted
>   capabilities are stored in adapter->psp.psp_caps.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 15 ++++-
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  3 +
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 66 +++++++++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  2 +
>  include/linux/net/intel/virtchnl2.h           | 62 +++++++++++++++++
>  5 files changed, 147 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/eth=
ernet/intel/idpf/idpf_psp.c
> index 8d371a3a446a..1164698a7060 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
> @@ -18,8 +18,9 @@
>  static int idpf_psp_negotiate_caps(struct idpf_adapter *adapter)
>  {
>  	struct virtchnl2_crypto_get_caps crypto_caps =3D { };
> +	struct virtchnl2_psp_get_caps psp_caps =3D { };
>  	struct device *dev =3D &adapter->pdev->dev;
> -	u32 sadb_entries;
> +	u32 caps, sadb_entries;
>  	int err;
> =20
>  	err =3D idpf_send_get_crypto_caps(adapter, &crypto_caps);
> @@ -51,6 +52,18 @@ static int idpf_psp_negotiate_caps(struct idpf_adapter=
 *adapter)
>  		return -EOPNOTSUPP;
>  	}
> =20
> +	err =3D idpf_send_get_psp_caps(adapter, &psp_caps);
> +	if (err)
> +		return err;
> +
> +	/* The driver only allocates and inserts PSP version 0 keys */
> +	caps =3D le32_to_cpu(psp_caps.psp_caps);
> +	if (!(caps & VIRTCHNL2_CAP_PSP_PROTO_V0)) {
> +		dev_notice(dev, "PSP version 0 keys not granted by CP\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	adapter->psp.psp_caps =3D caps;
>  	adapter->psp.sadb_entries =3D sadb_entries;
>  	adapter->psp.saidx_width =3D crypto_caps.saidx_width;
> =20
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net=
/ethernet/intel/idpf/idpf_psp_def.h
> index 3a9e40284106..0829d0bbd92b 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
> @@ -17,6 +17,8 @@
>   *	     idpf_is_psp_ena()
>   * @sadb_entries: SADB size granted by VIRTCHNL2_OP_CRYPTO_GET_CAPS
>   * @saidx_width: SA index width granted by VIRTCHNL2_OP_CRYPTO_GET_CAPS
> + * @psp_caps: PSP capabilities granted by VIRTCHNL2_OP_PSP_GET_CAPS, see
> + *	      enum virtchnl2_psp_caps
>   * @psp_dev: the PSP device, see idpf_psp_register()
>   * @caps: capabilities of @psp_dev
>   */
> @@ -24,6 +26,7 @@ struct idpf_adapter_psp {
>  	bool enabled;
>  	u32 sadb_entries;
>  	u8 saidx_width;
> +	u32 psp_caps;
>  	struct psp_dev *psp_dev;
>  	struct psp_dev_caps caps;
>  };
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/driver=
s/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> index 65f7a9f63f90..ba114324d818 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> @@ -69,3 +69,69 @@ int idpf_send_get_crypto_caps(struct idpf_adapter *ada=
pter,
>  	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
>  	return err;
>  }
> +
> +/**
> + * idpf_print_psp_caps - Print values inside virtchnl2_psp_get_caps
> + * @adapter: Driver specific private structure
> + * @caps: Pointer to virtchnl2_psp_get_caps structure
> + */
> +static void idpf_print_psp_caps(struct idpf_adapter *adapter,
> +				const struct virtchnl2_psp_get_caps *caps)
> +{
> +	u32 psp_caps =3D le32_to_cpu(caps->psp_caps);
> +
> +	dev_dbg(&adapter->pdev->dev,
> +		"virtchnl2_psp_get_caps: psp_caps=3D0x%08x (PROTO_V0=3D%u, PROTO_V1=3D=
%u, REQUEST_ROTATION=3D%u, DOMAIN=3D%u)\n",
> +		psp_caps,
> +		!!(psp_caps & VIRTCHNL2_CAP_PSP_PROTO_V0),
> +		!!(psp_caps & VIRTCHNL2_CAP_PSP_PROTO_V1),
> +		!!(psp_caps & VIRTCHNL2_CAP_PSP_REQUEST_ROTATION),
> +		!!(psp_caps & VIRTCHNL2_CAP_PSP_DOMAIN));
> +}
> +
> +/**
> + * idpf_send_get_psp_caps - Send VIRTCHNL2_OP_PSP_GET_CAPS request to CP
> + * @adapter: Driver specific private structure
> + * @caps: Output buffer for virtchnl2_psp_get_caps
> + *
> + * Request all PSP capabilities, PSP capabilities that are not requested=
 are
> + * not available.
> + *
> + * Return: 0 on success, negative on failure.
> + */
> +int idpf_send_get_psp_caps(struct idpf_adapter *adapter,
> +			   struct virtchnl2_psp_get_caps *caps)
> +{
> +	struct libie_ctlq_xn_send_params xn_params =3D {
> +		.chnl_opcode	=3D VIRTCHNL2_OP_PSP_GET_CAPS,
> +		.timeout_ms	=3D IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC,
> +	};
> +	struct virtchnl2_psp_get_caps send_caps =3D {
> +		.psp_caps =3D cpu_to_le32(VIRTCHNL2_CAP_PSP_PROTO_V0 |
> +					VIRTCHNL2_CAP_PSP_PROTO_V1 |
> +					VIRTCHNL2_CAP_PSP_REQUEST_ROTATION |
> +					VIRTCHNL2_CAP_PSP_DOMAIN),
> +	};
> +	int err;
> +
> +	err =3D idpf_send_mb_msg_stack(adapter, &xn_params, &send_caps);
> +	if (err) {
> +		dev_err(&adapter->pdev->dev, "Failed to get PSP caps: %d\n",
> +			err);
> +		return err;
> +	}
> +
> +	if (xn_params.recv_mem.iov_len < sizeof(*caps)) {
> +		dev_err(&adapter->pdev->dev, "Invalid PSP caps reply size: %zu\n",
> +			xn_params.recv_mem.iov_len);
> +		err =3D -EIO;
> +		goto release_rx;
> +	}
> +
> +	memcpy(caps, xn_params.recv_mem.iov_base, sizeof(*caps));
> +	idpf_print_psp_caps(adapter, caps);
> +
> +release_rx:
> +	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
> +	return err;
> +}
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h b/driver=
s/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
> index cf82ac9182ef..b1c64575b417 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
> @@ -9,5 +9,7 @@
> =20
>  int idpf_send_get_crypto_caps(struct idpf_adapter *adapter,
>  			      struct virtchnl2_crypto_get_caps *caps);
> +int idpf_send_get_psp_caps(struct idpf_adapter *adapter,
> +			   struct virtchnl2_psp_get_caps *caps);
> =20
>  #endif /* !_IDPF_PSP_VIRTCHNL_H_ */
> diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/inte=
l/virtchnl2.h
> index 9df7e417e2ce..98f6795ae534 100644
> --- a/include/linux/net/intel/virtchnl2.h
> +++ b/include/linux/net/intel/virtchnl2.h
> @@ -86,6 +86,7 @@ enum virtchnl2_op {
>  	VIRTCHNL2_OP_DEL_FLOW_RULE			=3D 553,
>  	/* Crypto/PSP opcodes */
>  	VIRTCHNL2_OP_CRYPTO_GET_CAPS			=3D 564,
> +	VIRTCHNL2_OP_PSP_GET_CAPS			=3D 565,
>  };
> =20
>  /**
> @@ -1845,4 +1846,65 @@ struct virtchnl2_crypto_get_caps {
>  };
>  VIRTCHNL2_CHECK_STRUCT_LEN(256, virtchnl2_crypto_get_caps);
> =20
> +/* PSP capability flags */
> +enum virtchnl2_psp_caps {
> +	/* PSP capability 0 is reserved */
> +	VIRTCHNL2_CAP_PSP_PROTO_V0			=3D BIT(1),
> +	VIRTCHNL2_CAP_PSP_PROTO_V1			=3D BIT(2),
> +	VIRTCHNL2_CAP_PSP_REQUEST_ROTATION		=3D BIT(3),
> +	/* If not granted, the domain field of PSP requests is ignored */
> +	VIRTCHNL2_CAP_PSP_DOMAIN			=3D BIT(4),
> +};
> +
> +/**
> + * struct virtchnl2_psp_get_caps - PSP global capabilities
> + * @psp_caps: See enum virtchnl2_psp_caps
> + * @padding: Padding to 64 bytes
> + *
> + * Request and response of VIRTCHNL2_OP_PSP_GET_CAPS. PSP capabilities a=
re set
> + * per function: a capability that is not requested is not available.
> + */
> +struct virtchnl2_psp_get_caps {
> +	__le32 psp_caps;
> +	u8 padding[60];
> +};
> +VIRTCHNL2_CHECK_STRUCT_LEN(64, virtchnl2_psp_get_caps);
> +
> +enum virtchnl2_psp_key_type {
> +	VIRTCHNL2_PSP_KEY_TYPE_V0			=3D 1,
> +	VIRTCHNL2_PSP_KEY_TYPE_V1			=3D 2,
> +};
> +
> +#define VIRTCHNL2_PSP_KEY_SIZE_V0			16
> +#define VIRTCHNL2_PSP_KEY_SIZE_V1			32
> +
> +/* PSP key domain types. Types VIRTCHNL2_PSP_DOMAIN_RESERVED_START to
> + * VIRTCHNL2_PSP_DOMAIN_RESERVED_END are reserved for future versions of=
 the
> + * API.
> + */
> +enum virtchnl2_psp_domain_type {
> +	VIRTCHNL2_PSP_DOMAIN_NONE			=3D 0,
> +	VIRTCHNL2_PSP_DOMAIN_RESERVED_START		=3D 1,
> +	VIRTCHNL2_PSP_DOMAIN_RESERVED_END		=3D 0x7fff,
> +	/* 0x8000 to 0xFFFF are reserved */
> +};
> +
> +/**
> + * struct virtchnl2_psp_key_domain - PSP key domain
> + * @type: See enum virtchnl2_psp_domain_type
> + * @pad: Reserved/padding
> + * @value: Security context used as part of the PSP SPI binding, must be=
 0
> + *	   if @type is VIRTCHNL2_PSP_DOMAIN_NONE
> + *
> + * Key domains prevent steering attacks: PSP does not authenticate the I=
P
> + * header, so a compromised VM changing the destination IP address must =
not
> + * be able to decrypt the packets of another VM on the same host.
> + */
> +struct virtchnl2_psp_key_domain {
> +	__le16 type;
> +	u8 pad[6];
> +	__le64 value;
> +};
> +VIRTCHNL2_CHECK_STRUCT_LEN(16, virtchnl2_psp_key_domain);
> +
>  #endif /* _VIRTCHNL_2_H_ */

