Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893359;
	b=MA6S7BxmPVM+ucFVRHMS26FnyahoU3d1OaeD+Ff/fTANjVWN7aejS1+HH4UREYPBo8yP
	 /CJ+UPfTgoEFXDXYhUtfIea6Ny4SQF5IJ3XjI8AL4guMVHWPtyzL9YV5agMQCotLIaxep
	 /yrq10IZ6P7RTfzkolmPWxXVa1cDpLogy/UD/Vk+VcfMIAYxsGb/dgswUI6SlMkVK9OHe
	 7EIXPcKOZHDe+eTGdwRbmtBWkk9e/9cRZTi6sx+HBx2e5z+b2sS/xixDpPhnyXv6D5nVg
	 Pk8+W4T0U31DRStDEx9zg+Ox7P8bbKwml8BZX01qxB99JyTmsNPLCguYNzftlmFFu4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893359;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=L6i7do4rCfiGm2ekuS9yoFnHsMMidXBI+LsYNKs6TVI=;
	b=sCHCKRZeEHG5ue49It4G4yxNI/gZXvNfRo+Z2EQS3oHheKLcC6TRjE1iZs7+IOhyO2g6
	 ZCq7iJ5wlnyNCGpXcBf8kxIoIv0lPXfBedCjFWYZ0XrNvY5f7umaJIBwh8lDH6426sI1H
	 asqXHjo+iTf73J5IHu7URFD2j5R+5sPl9N55DmVOOMOeIy1iD531UBJdQ34qZMWBv2gE5
	 RsVP9BhQmZdnm/yXs/KZ2WRlK/3l/lCmivvbKJAYDLd+2HNE8Eu46QjtpsLPPSWmvM87t
	 BK7Vs3mTvHdW5vZZZZyeJV/QnZo8EspsWxNKXxpbB/5kIjsq29oliiFfVAJD11goFpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=JYJMka6B;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FAE606A327
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 09:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06FAE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=JYJMka6B
DKIM2-Signature:  i=1; m=1; t=1796893357;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWhhcmRlbmluZ0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:od35GHqqO89lq+Ru26UpnY6WhBEn
   B8ReUjJC1qQLLwn4aLHn3X+Ge1GIOMCnpVor3nkcjWxgvHRUZZjCq8CJLX4GHt454zHQmBNfc2U
   94C5pV1QxWnYMcAeKRNEzpEOXiZGSbBkvECBbvZdNXg3DuZ0EdxrvUzO2+8HPy5sUoj+SHqfciS
   /dYegGO+LuB756koXkyHepcxpXzLGwIf684Fh6yKvJ2di9Vb7XK934tiawBONcwfMaU+5aFBeqL
   T0w0+p4AfriMy5VbdqICF32/Hs3CnE5iLJnPLBq/bf9Kx0gDExtuknFPKbgxj9mrzaQJYsUQ8RC
   gZpu2FzLcaf9JQ==;
Message-Instance:  m=1;
 h=sha256:
   jDjsRUcDRW5W4qRp/6DwKBimhMbsPRF67z/yrh197UY=:
   XBf2EE4ByTFx904fcSeI4d9/IKv7c6LPvp/TPiKuvJQ=,
  sha512:
   9KJX4+/zFDfjE7gLEm6jsa4wxYXKfrOmNY4jqNW/wIDtaDcaEeuSUjU+u1EBgzCzfuzfByNUEITUpPuyBgaKcw==:
   GrBmtjTZ37a0yFkJEROTNB/sznAVHEAdxhm0G2YfjjiY319PPiPXMpQRV/N1KBefwoLvBYnugbyg1LKUCn1U9g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796893344; x=1797498144; i=markus.elfring@web.de;
	bh=L6i7do4rCfiGm2ekuS9yoFnHsMMidXBI+LsYNKs6TVI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=JYJMka6BcggCuLvJY4m5rTpAYpbpuwcOwrFNBAKHg8pkToOvbm2SITeDiBEKGMF0
	 wcnKI0a3ncesZd1y96CF3Co4AaqWRFBpCg+gxlveoQZC3ivO0zMtSP+tYd/GYPmKG
	 MnVDfu7Im8EDy3bB6SeGG4l/fwMV5BXdTfXaCILzLTDyO3T/pSKfIGcusefjm+Kz/
	 s+trHIhGB4mFPqcCl1NKRDGv6JOv1dHQW1RJ3IORtM9eid2E2hOf8fsp4gTVNfE2J
	 7y19z+BULVCJldEIYxT6a9DmjuBwrF/OtzosWirkcW8+h2dKtfQj2ifYfBSAfScwZ
	 prBnHyuuZA9118Kdew==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MnpKq-1yCXM21dbm-00bgVh; Thu, 10
 Dec 2026 10:02:24 +0100
Message-ID: <ec583a98-9e60-43e7-bd30-fbc52d3527fc@web.de>
Date: Thu, 10 Dec 2026 10:02:20 +0100
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Shan-Chun Hung <shanchun1218@gmail.com>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hardening@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, "Gustavo A. R. Silva"
 <gustavoars@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>,
 Kees Cook <kees@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261210000342.1841100-3-shanchun1218@gmail.com>
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261210000342.1841100-3-shanchun1218@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:zfZNXqIU/yh5man0xdQmJjSSOoyZIKknmezdfM34OMy2yYLyrEC
 VjOHUjGgwgOj3CO7xNULY1MXEpv0sVz3/H3xtIrQSMcv1JYy413RVW2DahTEiCAKWc+x1Uc
 x1R2NiV5bi7QampUBCtCufajsXIitrZn8LMUOYqP0XHOI5kT1w5CX1A8llpWt1ANpZesM4n
 bTAav9K9c5XNKSgDR+3Mw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:w8r3+BucnRA=;CX/FnKA7LgnPawH+3X0DUOoq+97
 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
 ==

=E2=80=A6
> +++ b/drivers/dma/ma35d1-pdma.c
> @@ -0,0 +1,685 @@
=E2=80=A6
> +static int ma35d1_pdma_probe(struct platform_device *pdev)
> +{
> +	int i, ret;
> +	struct clk *pdma_clk;
> +	struct reset_control *rst;
> +	struct device *dev =3D &pdev->dev;
> +	struct device_node *node =3D dev->of_node;
> +	struct ma35d1_chan *ch;
> +	struct ma35d1_pdmadev *pdmadev;
> +	void __iomem *reg_base;
=E2=80=A6

Would you dare to reduce the scopes for any of these local variables?

Regards,
Markus
