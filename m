Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969774;
	b=ava6MXhUIzfz4r34SZCQdTaMfzXn6qAo/1imI8NgGbuxttcXBidWX/B94r2Umex4Jghp
	 x5lcloq616zWlGkR069Ye4l9CTbrd8pDmal5EQf2yKyfoNtTIgKmqcx/bws1m8qJjz3nk
	 R32CTtDKobnt2XskJND5Yjm6jNDfz5QenFaEP33756Srip5MTAkKitFSIkqHSwLl5mN3z
	 bCTrCu7o4Pa+YdUBhLSySFHefZH2K5t8cJZW6GXuTwT9RekguE2+6/b+nnGSVqN+gdVt8
	 IjAbLuUjaStxzwKxFM8CuS7wXzxiPZ317TXTLmr2pctKyWE/bpYzBQDAGvm8mTTOXoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=mjxl/qsUGU7+UYnR9Bw2nf4jXcAuP6yW2WudsTuTYGA=;
	b=sNDfGJjGfbAGnrNiJzpjSnshpRHd5ckimLoWgi7H+hXRMtTlC1sDP8qSuhq0c0Wf+2MU
	 TT8qcfGdWKgUakgdWrgOowKeOYatfh/Tqjn6nj+5SBTB2fvtoT6jwP8uOY7aIqfhrxuCA
	 JZpjuYVzAQ0VRf6uBiopi7GxpSDmPs3W/IVmmd6xaWnRXevDlqSNs14VXMdgygwNQgY+1
	 yZg5j7LnoexqoETBMhVWFHwYEhDNlVdloatXZX3Fg3VSYf098cqOoSON7011+M/KzWQz4
	 Rh+X6jNUQT9XaxXyzSRZ6yr4WcgMe9aWiREaJk03qm/vaa9xN1tUK1y7chUuTlP1BlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RM1W5Jh;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3515E606A33A
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 20:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3515E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RM1W5Jh
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55eafee7931so15202841cf.3
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 12:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969773; x=1798574573; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mjxl/qsUGU7+UYnR9Bw2nf4jXcAuP6yW2WudsTuTYGA=;
        b=0RM1W5JhgQXDpyWQMCb4HDeHVl4AZJnNDzeVxvndsb2FCe0xQw3aNEYznsklh0x7/3
         Udt8V0qeYg6CduOseipLhGqCt9DA8+Wu46kW/46Kmrf4C5sHnnCk42VATzVu+b3EzV+h
         9SkK8lLrrN60XocpKQmTjcVn10nxRu5utvmbgyckCccwWy3ujIOo/t/O1DP5S5OV/0+x
         7cJAyGGQpCllwMTzZt1+hcd5vtAcavIhNieplIiiMwXXh9szr7hin6Jv1T5a7Nv3OIkp
         W+p0sZIcJWevHKOvYrVe+tFZ1CQy2NDiTf+SodVIUIpwU0cUEsPSDRU8/xZjHhX8CHIm
         ozxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969773; x=1798574573;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjxl/qsUGU7+UYnR9Bw2nf4jXcAuP6yW2WudsTuTYGA=;
        b=ZKmxoAvaI5rZd7NDQ7tuovExU+R+7zAPDLu5lnWDcINYSvu+I/eGCVqAcAcT6eyGi8
         SXJFIS9+HtV7EOLILtzm14AnEYhuRt5tqqrRWqdhp44IJhSlxwExopWN2WRyJePy+bqZ
         p6E9iABycqabL59LqgndxBynTkmgGucQyeh+AlIfhSHZwSZXnxh8BJIR429II/uFFD/V
         fJ89a/r79dM/ZkTolPbtpwe2mb9S9NFDd63j45LV+8RjB5g7eaXS2LXF0kzXANHKHcpa
         r/xXRmATeRIL6r38J3ZNjc3hFoVbpe92k5mdDE2XwIWMdYm5H/RyDT23zR05MwpDPEjt
         1obg==
X-Forwarded-Encrypted: i=1; AL+hErFwAn/SlJPkLCA007haKA94fhwlO+15ORkEyEbm8rbvIlI5BydLqTdh4bYwUO7U+sp6AUcSLFaqgQpnGLkjGGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8e9i/GbyuDvZTdwcnlJegQuSMuBd97OoB3FViVxBOXFiQn1+d
	I7xM6fQjdiPr1qZ2KbjXMLVmK/ujJNumC9Dqf4juZE9k3b5BjQQ50D29
X-Gm-Gg: AZFdTZfAKozxu9hg4c+r4/Ri7ASWRFDP4qhaIt6YJkpB1XMGG0jebcThxz99+88G/c3
	Xx2vEU310XQC7chUsrVgZBg2PdM5Hq/+5yFzs1DJCumW8kd7jLYEizOfZ80obJnkfT+Rry5EyjZ
	7PukDbIwDErJn5XtZx347firMr2+OdqkQNPkahxqweqB0PT8jdkVzFyxQ5YXac49Fkmp15VNz7O
	jFJ65/hLGaaf88ZZvdXC2wIaFTzhae+skXIKgkDj7/63HESkAyFIrI79YdyDszrmFUqfr+gWzqo
	+BV3YReuz7L6tHRGbhjeZJLlOLOU6B8nXl2u4CKlyR+bbPZ1NAZsZz+4CtFv1u78aijJH4shiD5
	OUGRTUDC4LIsBW+/7tfBVD/9jbAYeTma6A84WIoaHMYqNHNX9QzfxGcTxCmpg1tiMNGWpYrfaNe
	T9mCB1cFPqRFXQNtGxCA9N8HAP2ata6SzhKK7YcN5ZY5NgpXeycfLmCsVpZy+hZHw8rcBD5If9a
	P/c7iCCSajzufS1lSNbIc0vl0Fy7iCJ1XXCI13/Kyi7CBBcQLItr7L5CfGMYklcqYuBLZLimQnO
	IAqAqHiN/c/c4c1MUhhOYD42jhL3QGbj7BmY
X-Received: by 2002:ac8:5d4f:0:b0:560:70d0:999b with SMTP id d75a77b69052e-5608f509c70mr64365101cf.67.1797969772718;
        Tue, 22 Dec 2026 12:02:52 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560813f7c3csm56819561cf.28.2026.12.22.12.02.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:02:51 -0800 (PST)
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
Date: Tue, 22 Dec 2026 15:02:50 -0500
Message-Id: <DNRJ39YAUK7K.1BX0GRYQUEQKU@gmail.com>
Subject: Re: [PATCH iwl-next v2 07/14] idpf: psp: add support for psp rx key
 allocation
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
 <20261216102331.1525250-8-stani@google.com>
In-Reply-To: <20261216102331.1525250-8-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for allocating PSP RX keys on demand:
> - Introduce VIRTCHNL2_OP_PSP_ALLOCATE_KEYS (560),
>   enum virtchnl2_psp_allocate_response_flags,
>   struct virtchnl2_psp_allocate_keys_request/_response and
>   struct virtchnl2_allocate_psp_key_v0/_v1.
> - Implement idpf_send_allocate_psp_key(), which allocates one V0 RX
>   key with a synchronous request, validates the reply (key type,
>   keys_size_bytes and length) and wipes the key from the mailbox
>   buffer. The key, its SPI and the generation of its master key are
>   returned in struct idpf_psp_rx_key.
> - Implement the rx_spi_alloc PSP device op. It gets the adapter from
>   the netdev of the PSP device.
> - Keep a copy of the vport ID in adapter->psp.vport_id: the PSP requests
>   are sent without vport_ctrl_lock, while a soft reset rewrites the
>   vport and a hard reset frees it.
> - Wipe the RX keys of late replies, which libie passes to
>   idpf_recv_event_msg() after the request timed out.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Minor comments. LGTM overall.

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_lib.c    |  3 +
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 43 ++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |  6 ++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    | 20 +++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 82 +++++++++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  2 +
>  .../net/ethernet/intel/idpf/idpf_virtchnl.c   |  3 +
>  include/linux/net/intel/virtchnl2.h           | 78 ++++++++++++++++++
>  8 files changed, 237 insertions(+)
>
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/eth=
ernet/intel/idpf/idpf_lib.c
> index 4491ab610c56..bb6bb1b0e666 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -1145,6 +1145,9 @@ static struct idpf_vport *idpf_vport_alloc(struct i=
dpf_adapter *adapter,
>  	/* fill vport slot in the adapter struct */
>  	adapter->vports[idx] =3D vport;
>  	adapter->vport_ids[idx] =3D idpf_get_vport_id(vport);
> +	/* Copy for the PSP requests, which are sent without vport_ctrl_lock */
> +	if (IS_ENABLED(CONFIG_INET_PSP) && !idx)
> +		WRITE_ONCE(adapter->psp.vport_id, adapter->vport_ids[idx]);
> =20
>  	adapter->num_alloc_vports++;
>  	/* prepare adapter->next_vport for next use */
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/eth=
ernet/intel/idpf/idpf_psp.c
> index 1164698a7060..50ef5c037a38 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
> @@ -100,6 +100,9 @@ void idpf_psp_init(struct idpf_adapter *adapter)
>  		return;
>  	}
> =20
> +	/* The counters cover the time since the core init */
> +	atomic_set(&psp->keys_allocated, 0);
> +
>  	WRITE_ONCE(psp->enabled, true);

I don't have any familiarity with idpf, but this looks like the kind of
thing where a store release would be needed.

>  }
> =20
> @@ -122,9 +125,49 @@ static int idpf_psp_set_config(struct psp_dev *psd, =
struct psp_dev_config *conf,
>  	return 0;
>  }
> =20
> +/**
> + * idpf_psp_rx_spi_alloc - Allocate a PSP RX SPI and key
> + * @psd: PSP device
> + * @version: PSP version
> + * @key: filled with the allocated SPI and key
> + * @extack: netlink extended ack for error reporting
> + *
> + * Allocate one RX key with a synchronous VIRTCHNL2_OP_PSP_ALLOCATE_KEYS
> + * request.
> + *
> + * Return: 0 on success, negative error code on failure.
> + */
> +static int idpf_psp_rx_spi_alloc(struct psp_dev *psd, u32 version,
> +				 struct psp_key_parsed *key,
> +				 struct netlink_ext_ack *extack)
> +{
> +	struct idpf_adapter *adapter =3D idpf_netdev_to_adapter(psd->main_netde=
v);
> +	struct idpf_psp_rx_key rx_key;
> +	int err;
> +
> +	/* Only version 0 keys are allocated, see idpf_psp_register() */
> +	if (psp_key_size(version) !=3D sizeof(rx_key.key)) {
> +		NL_SET_ERR_MSG_MOD(extack, "Unsupported PSP version");
> +		return -EOPNOTSUPP;

PSP core checks this. I think you can remove this.

> +	}
> +
> +	err =3D idpf_send_allocate_psp_key(adapter, &rx_key);
> +	if (err) {
> +		NL_SET_ERR_MSG_MOD(extack, "Failed to allocate RX SPI and key");
> +		return err;
> +	}
> +
> +	key->spi =3D rx_key.spi;
> +	memcpy(key->key, rx_key.key, sizeof(rx_key.key));
> +	memzero_explicit(&rx_key, sizeof(rx_key));
> +
> +	return 0;
> +}
[...]
> +/**
> + * struct virtchnl2_allocate_psp_key_v1 - Allocated PSP V1 key entry
> + * @spi: Security parameter index
> + * @pad: Reserved/padding
> + * @v1_key: 256-bit key
> + */
> +struct virtchnl2_allocate_psp_key_v1 {
> +	__le32 spi;
> +	u8 pad[4];
> +	u8 v1_key[VIRTCHNL2_PSP_KEY_SIZE_V1];
> +};

nit: IIUC the driver at this point only ever advertizes v0 in its
psp_dev caps, so some of these v1 defines are probably not needed unless
they are for something like aligning message types for FW ABI.
