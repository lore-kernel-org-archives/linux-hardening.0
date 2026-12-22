Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967468;
	b=RO7RBXGd4dIs8HF91oX33pPLKXV8h0WSSec2cYdK9yJl3ge3TREpqsCgiKsL5QHILsot
	 EWiLowy4QeNCC8Sh+TZQUuM8q5j+7v+KSoPaGnDNs3d+XQWEOoXUjCfJdDTS9xiWxDo06
	 6hoRaL3Gs71G5nfbxdAnL2SaYMrI7JZMDAgEN/ohUZnmAXJbKINN1Eh5vaVCt+zfG1fax
	 GqCJmGtHQF+XhmdUR1D+Tfbi2Un416Em3ODDx/mU8nlopxTz8Dcqpsa1D7eKLkcP4WfcD
	 0hCK/WpOPCK73O5ZKaTzBsZFToFk/yIxyLBwNPIkLxluAvCyjBmmkuFmOlQ73dziDWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=9s6HVGd3vwk/YTmxcuV0Ma4/TFJGiBCQxGwAEfH2kl0=;
	b=uHcyy5cM/n4R99IcKQnO6QFO/LOBwAxjMFyXOIj6dXLk8sXnM0Ad2e6XKzSXi69Bc/S3
	 qnruC201gJsGhtrbkm5dBgFx6YiViUeWpDvyUGm/UuFLcNIdQwV4WiyMtTHV4FBS68jaV
	 1BbDkUgAd5fESxZ/VsEzcagMZuq6uUWWVrtNsjY08uBOArCR829qgtSdsrUpN7uzZQIvs
	 lbeERfheHJ2bqJI8XFkRBnj3zBuzMiqFLwnVFYT3ASoKVP/oYzoDSLMXASALPc+npauWG
	 uCcWLtgacuIM1nrFmJJC4r9/nEh84KXLP06enZqJiG86WJSgQXn2N0PtpGaHglfl6Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDkbG4cG;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8172606A338
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 19:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8172606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDkbG4cG
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9264d6f5122so4391716d6.1
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 11:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967467; x=1798572267; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9s6HVGd3vwk/YTmxcuV0Ma4/TFJGiBCQxGwAEfH2kl0=;
        b=hDkbG4cGQ83l2//bCehAUMCR4dgwMsvAi/r6D2pujdCkD063eJjXYYmEdIaQZr/uYM
         8WyRwsz8tqH8wsy/f5RuocyqttS484JHHqK0QVhmjFOP9Ybj92veXiF64jxeGh0U1Nar
         VU8Aq0JQlF6+HDC1gVMpl9hj8SRNegeCccTAgdQh+ViWHUA7Sq5TB/j6MvzXwvptsTF2
         +9UASmyeCeDf/D9yxIGBpLWfSY3RlvGo8g43iuSSHoHYqgZ4vsx4VRZEAC+Zp7ap5OTZ
         cY+17Nk70ql+A7zeD0vh/ha36xr52JFkPUV/q7m7p2ATozDJNnTxyqECFH1H0HjYexI5
         osgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967467; x=1798572267;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9s6HVGd3vwk/YTmxcuV0Ma4/TFJGiBCQxGwAEfH2kl0=;
        b=0EzHjf5xz+2EY7XeNjEiq1UUY7Azkv44UhoM059Pdw8uew4iZOrtJR1WEv7rmJvTPG
         K4ptrLqmQnLWmxslwBKk11as6WiZL/rlxAlv11pkG2nhGvqDgOzkh4WkwvDGPE4oZkco
         6wHqS7OlnkrtCjgWTksUKIoaUuRyIuB9Ob/7OzGYjtGr90dH+XeA+R0gHphtp/lQLndV
         S+1UcexwDmspDHzZjep38TvsGfYc3aIU2yzIseg7xzMjF85emlrq5mZ930VBoTiLs4Sc
         n7JdrpZqBRoDR6Rg3Q43bDltkcR7T24cfif5kRToI6y8hrRZ8+7x9w+WGYjO9mxopCsA
         xrNA==
X-Forwarded-Encrypted: i=1; AL+hErFSs42s7qVgugw0MY4pAczDMp8t2wGD2l3l0lVAp85jaAL0iljrOeOk4g6sEWBRxzFelX8tI2PayisHbtq3zSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVg3EV8LeLH7vLq0KnGYlp+/c5+AgbG1Ec/FRwuxNCMGa/03Xe
	BD3naEtvvuNE21jdDZlu4HnSMhdnDccqpDzThyiBGfHiBUvDsc4WWp9e
X-Gm-Gg: AZFdTZc6cbQctv6FC98ANw2lSkrEJQ9a1lCWByoYP6nLf95jV6TEvGOb9qgP+HrWZih
	o2vUVQ7aHLDL3CprQeMIFpKfC39HBrAHiUiJhpr1tPoCnivAcwaL2y/8cilatKJL+b6/JyxbRv/
	dr4nmBcyH8JgSDvejM3ACjqkuChzeNxx5bfZUbjXfInCjIaEU5QVvI6TFTj1j/GmUTazaWzeA3x
	bfQBwrbxFuclr/DJdgiCx6Wmarn1xAbWRhMpuKkOAVtRr9Tb7z+hk7qxo9A+1T/IvuqIpFy6pP/
	Gc4pE/OqCabTThhQIDvN3PnnjBSjBOJcWBmZZgyS4Jqv5oV3idvBwuqKzEvTlNF78Fru+gA2DUQ
	w78jR2ugwFQtJju4eMZMIEWg+YBgCaa/MIW29CFpiB7Qhfk0B/87wnOkeiarDtMfywcHMItYgAh
	NZ2+NVws5+CEOkb5gYH7GLOckRQLPTNAzK2XgzObfHsxo3Od1jiuj3UyGInySTylHPqlnwOg2S4
	dDalgVrA984ZF++YYva6ClY7HuDCHbXcboW9h+sliFxb2TbrPIB1erqVpvClR7mo4gDBC1jsnSx
	hSEEI04ZvNnKMPN/RAqV3mZfszF3AbHAicxV
X-Received: by 2002:a05:6214:230b:b0:924:963a:63d0 with SMTP id 6a1803df08f44-9249fe7e269mr62043976d6.54.1797967466793;
        Tue, 22 Dec 2026 11:24:26 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249900e86esm43088926d6.12.2026.12.22.11.24.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:24:26 -0800 (PST)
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
Date: Tue, 22 Dec 2026 14:24:25 -0500
Message-Id: <DNRI9USFNIM6.2QMTS2MKNKZK8@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>, "Aleksandr Loktionov"
 <aleksandr.loktionov@intel.com>
Subject: Re: [PATCH iwl-next v2 05/14] idpf: psp: add support for crypto
 capabilities
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-6-stani@google.com>
In-Reply-To: <20261216102331.1525250-6-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for negotiating the crypto offload capabilities:
> - Introduce VIRTCHNL2_OP_CRYPTO_GET_CAPS (564),
>   enum virtchnl2_cap_crypto and struct virtchnl2_crypto_get_caps.
> - Implement idpf_send_get_crypto_caps() in the new
>   idpf_psp_virtchnl.c and call it from idpf_psp_negotiate_caps() in
>   idpf_psp_init(). PSP stays disabled, without failing probe, unless
>   PSP crypto offload and SADB entries are granted with a 21 or 26 bit
>   SA index width, and the SA indexes of all the SADB entries fit in
>   the width.
> - Store the SADB size and the SA index width of the adapter in
>   adapter->psp.sadb_entries and adapter->psp.saidx_width.
>
> Signed-off-by: Stan Iliev <stani@google.com>
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/Makefile      |  2 +-
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 61 ++++++++++++++++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    | 10 +++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 71 +++++++++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   | 13 ++++
>  include/linux/net/intel/virtchnl2.h           | 26 +++++++
>  6 files changed, 182 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
>
> diff --git a/drivers/net/ethernet/intel/idpf/Makefile b/drivers/net/ether=
net/intel/idpf/Makefile
> index 3162ea913417..8db28c228e04 100644
> --- a/drivers/net/ethernet/intel/idpf/Makefile
> +++ b/drivers/net/ethernet/intel/idpf/Makefile
> @@ -21,7 +21,7 @@ idpf-$(CONFIG_IDPF_SINGLEQ)	+=3D idpf_singleq_txrx.o
>  idpf-$(CONFIG_PTP_1588_CLOCK)	+=3D idpf_ptp.o
>  idpf-$(CONFIG_PTP_1588_CLOCK)	+=3D idpf_virtchnl_ptp.o
> =20
> -idpf-$(CONFIG_INET_PSP)		+=3D idpf_psp.o
> +idpf-$(CONFIG_INET_PSP)		+=3D idpf_psp.o idpf_psp_virtchnl.o
> =20
>  idpf-y				+=3D xdp.o
>  idpf-y				+=3D xsk.o
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/eth=
ernet/intel/idpf/idpf_psp.c
> index 16b5354b02c4..8d371a3a446a 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
> @@ -3,6 +3,59 @@
>  #include <net/psp.h>
> =20
>  #include "idpf_psp.h"
> +#include "idpf_psp_virtchnl.h"
> +
> +/**
> + * idpf_psp_negotiate_caps - Negotiate the crypto and PSP capabilities
> + * @adapter: private data struct
> + *
> + * Query the crypto and PSP capabilities granted by the CP, check that t=
hey
> + * cover what the driver implements and apply the negotiated values. Mus=
t only
> + * be called if VIRTCHNL2_CAP_CRYPTO was negotiated.
> + *
> + * Return: 0 if PSP offload can be used, negative error code otherwise.
> + */
> +static int idpf_psp_negotiate_caps(struct idpf_adapter *adapter)
> +{
> +	struct virtchnl2_crypto_get_caps crypto_caps =3D { };
> +	struct device *dev =3D &adapter->pdev->dev;
> +	u32 sadb_entries;
> +	int err;
> +
> +	err =3D idpf_send_get_crypto_caps(adapter, &crypto_caps);
> +	if (err)
> +		return err;
> +
> +	if (!(le32_to_cpu(crypto_caps.crypto_caps) & VIRTCHNL2_CAP_CRYPTO_PSP))=
 {
> +		dev_notice(dev, "PSP crypto offload not granted by CP\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (crypto_caps.saidx_width !=3D IDPF_PSP_SAIDX_WIDTH_21 &&
> +	    crypto_caps.saidx_width !=3D IDPF_PSP_SAIDX_WIDTH_26) {
> +		dev_err(dev, "Unsupported PSP SA index width %u\n",
> +			crypto_caps.saidx_width);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	sadb_entries =3D le32_to_cpu(crypto_caps.num_sadb_entries);
> +	if (!sadb_entries) {
> +		dev_notice(dev, "No PSP SADB entries granted by CP\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	/* The SA indexes of all the SADB entries must fit in the width */
> +	if (sadb_entries > BIT(crypto_caps.saidx_width)) {
> +		dev_err(dev, "%u PSP SADB entries don't fit in %u bit SA indexes\n",
> +			sadb_entries, crypto_caps.saidx_width);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	adapter->psp.sadb_entries =3D sadb_entries;
> +	adapter->psp.saidx_width =3D crypto_caps.saidx_width;
> +
> +	return 0;
> +}
> =20
>  /**
>   * idpf_psp_init - Initialize PSP offload
> @@ -18,6 +71,7 @@ void idpf_psp_init(struct idpf_adapter *adapter)
>  {
>  	struct idpf_adapter_psp *psp =3D &adapter->psp;
>  	struct device *dev =3D &adapter->pdev->dev;
> +	int err;
> =20
>  	WRITE_ONCE(psp->enabled, false);
> =20
> @@ -26,6 +80,13 @@ void idpf_psp_init(struct idpf_adapter *adapter)
>  		return;
>  	}
> =20
> +	err =3D idpf_psp_negotiate_caps(adapter);
> +	if (err) {
> +		dev_warn(dev, "PSP disabled, capability negotiation failed: %d\n",
> +			 err);
> +		return;
> +	}
> +
>  	WRITE_ONCE(psp->enabled, true);
>  }
> =20
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net=
/ethernet/intel/idpf/idpf_psp_def.h
> index 2edb114784c1..3a9e40284106 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
> @@ -5,15 +5,25 @@
> =20
>  #include <net/psp.h>
> =20
> +/* SA index widths supported by the driver, negotiated per adapter with
> + * VIRTCHNL2_OP_CRYPTO_GET_CAPS, see idpf_psp_negotiate_caps().
> + */
> +#define IDPF_PSP_SAIDX_WIDTH_21		21
> +#define IDPF_PSP_SAIDX_WIDTH_26		26
> +
>  /**
>   * struct idpf_adapter_psp - PSP offload state of an adapter
>   * @enabled: PSP was negotiated with the CP in the last core init, see
>   *	     idpf_is_psp_ena()
> + * @sadb_entries: SADB size granted by VIRTCHNL2_OP_CRYPTO_GET_CAPS
> + * @saidx_width: SA index width granted by VIRTCHNL2_OP_CRYPTO_GET_CAPS
>   * @psp_dev: the PSP device, see idpf_psp_register()
>   * @caps: capabilities of @psp_dev
>   */
>  struct idpf_adapter_psp {
>  	bool enabled;
> +	u32 sadb_entries;
> +	u8 saidx_width;
>  	struct psp_dev *psp_dev;
>  	struct psp_dev_caps caps;
>  };
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/driver=
s/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> new file mode 100644
> index 000000000000..65f7a9f63f90
> --- /dev/null
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> @@ -0,0 +1,71 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +#include "idpf_psp_virtchnl.h"
> +#include "idpf_virtchnl.h"
> +
> +/**
> + * idpf_print_crypto_caps - Print values inside virtchnl2_crypto_get_cap=
s
> + * @adapter: Driver specific private structure
> + * @caps: Pointer to virtchnl2_crypto_get_caps structure
> + */
> +static void idpf_print_crypto_caps(struct idpf_adapter *adapter,
> +				   const struct virtchnl2_crypto_get_caps *caps)
> +{
> +	u32 num_sadb_entries =3D le32_to_cpu(caps->num_sadb_entries);
> +	u32 crypto_caps =3D le32_to_cpu(caps->crypto_caps);
> +
> +	dev_dbg(&adapter->pdev->dev,
> +		"virtchnl2_crypto_get_caps: crypto_caps=3D0x%08x (PSP=3D%u), num_sadb_=
entries=3D%u, saidx_width=3D%u\n",
> +		crypto_caps, !!(crypto_caps & VIRTCHNL2_CAP_CRYPTO_PSP),
> +		num_sadb_entries, caps->saidx_width);
> +}
> +
> +/**
> + * idpf_send_get_crypto_caps - Send VIRTCHNL2_OP_CRYPTO_GET_CAPS request=
 to CP
> + * @adapter: Driver specific private structure
> + * @caps: Output buffer for virtchnl2_crypto_get_caps
> + *
> + * Request the PSP crypto offload. Must only be sent if VIRTCHNL2_CAP_CR=
YPTO
> + * was granted.
> + *
> + * Return: 0 on success, negative on failure.
> + */
> +int idpf_send_get_crypto_caps(struct idpf_adapter *adapter,
> +			      struct virtchnl2_crypto_get_caps *caps)
> +{
> +	struct libie_ctlq_xn_send_params xn_params =3D {
> +		.chnl_opcode	=3D VIRTCHNL2_OP_CRYPTO_GET_CAPS,
> +		.timeout_ms	=3D IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC,
> +	};
> +	struct virtchnl2_crypto_get_caps *send_caps;
> +	int err;
> +
> +	/* Too large to be sent from the stack */
> +	send_caps =3D kzalloc_obj(*send_caps);
> +	if (!send_caps)
> +		return -ENOMEM;
> +
> +	send_caps->crypto_caps =3D cpu_to_le32(VIRTCHNL2_CAP_CRYPTO_PSP);
> +
> +	err =3D idpf_send_mb_msg_kfree(adapter, &xn_params, send_caps,
> +				     sizeof(*send_caps));
> +	if (err) {
> +		dev_err(&adapter->pdev->dev, "Failed to get crypto caps: %d\n",
> +			err);
> +		return err;
> +	}
> +
> +	if (xn_params.recv_mem.iov_len < sizeof(*caps)) {
> +		dev_err(&adapter->pdev->dev, "Invalid crypto caps reply size: %zu\n",
> +			xn_params.recv_mem.iov_len);
> +		err =3D -EIO;
> +		goto release_rx;
> +	}
> +
> +	memcpy(caps, xn_params.recv_mem.iov_base, sizeof(*caps));
> +	idpf_print_crypto_caps(adapter, caps);
> +
> +release_rx:
> +	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
> +	return err;
> +}
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h b/driver=
s/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
> new file mode 100644
> index 000000000000..cf82ac9182ef
> --- /dev/null
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
> @@ -0,0 +1,13 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +
> +#ifndef _IDPF_PSP_VIRTCHNL_H_
> +#define _IDPF_PSP_VIRTCHNL_H_
> +
> +#include <linux/net/intel/libie/controlq.h>
> +
> +#include "idpf_psp.h"
> +
> +int idpf_send_get_crypto_caps(struct idpf_adapter *adapter,
> +			      struct virtchnl2_crypto_get_caps *caps);
> +
> +#endif /* !_IDPF_PSP_VIRTCHNL_H_ */
> diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/inte=
l/virtchnl2.h
> index 926396e4410c..9df7e417e2ce 100644
> --- a/include/linux/net/intel/virtchnl2.h
> +++ b/include/linux/net/intel/virtchnl2.h
> @@ -84,6 +84,8 @@ enum virtchnl2_op {
>  	VIRTCHNL2_OP_ADD_FLOW_RULE			=3D 551,
>  	VIRTCHNL2_OP_GET_FLOW_RULE			=3D 552,
>  	VIRTCHNL2_OP_DEL_FLOW_RULE			=3D 553,
> +	/* Crypto/PSP opcodes */
> +	VIRTCHNL2_OP_CRYPTO_GET_CAPS			=3D 564,
>  };
> =20
>  /**
> @@ -1819,4 +1821,28 @@ struct virtchnl2_flow_rule_add_del {
>  };
>  VIRTCHNL2_CHECK_STRUCT_LEN(8, virtchnl2_flow_rule_add_del);
> =20
> +/* Generic crypto offload types */
> +enum virtchnl2_cap_crypto {
> +	VIRTCHNL2_CAP_CRYPTO_PSP			=3D BIT(0),
> +};
> +
> +/**
> + * struct virtchnl2_crypto_get_caps - Crypto global capabilities
> + * @crypto_caps: See enum virtchnl2_cap_crypto
> + * @num_sadb_entries: Number of SADB entries of the function, not shared=
 with
> + *		      the other functions of the device
> + * @saidx_width: SA index width in bits
> + * @padding: Padding to 256 bytes
> + *
> + * Request and response of VIRTCHNL2_OP_CRYPTO_GET_CAPS. On input @crypt=
o_caps
> + * holds the requested capabilities, on output the granted ones.
> + */
> +struct virtchnl2_crypto_get_caps {
> +	__le32 crypto_caps;
> +	__le32 num_sadb_entries;
> +	u8 saidx_width;
> +	u8 padding[247];
> +};
> +VIRTCHNL2_CHECK_STRUCT_LEN(256, virtchnl2_crypto_get_caps);
> +
>  #endif /* _VIRTCHNL_2_H_ */

