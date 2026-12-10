Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892350;
	b=J4wquISd9SubNiSjd1L0aDKP5OgTQ98+wAWCObKXKnpmUqzBsTlpcB5g9P7iXOlCcR5T
	 lP2bEiCYiizuL1sfEwHMxnA+R0kFfiWeuRpAXqWb2BAxGIsASP/DKNN8FgCl/22eCbBji
	 t+t8COSpbbqq/Xn+5DfKFtnyGREE41auS3KMbSlrUf3raikNN7hhG8bnHg6PZbkPWuyRg
	 UyrbSg7TqJ5OkpMOszmNjq0rkiTspi5QASUR2kV67GnNuMcj5OP9SkNZbYiYqK0jvj/uV
	 lq9rWoDdVlKUQiPrO3PUvBdyjer24iJ9UEyneSaY2/yZt639yUgq3+KqeMqFl4q3R7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892350;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=95rDA+6d0K3W7e5HSB0m1VgQ6fy2lsepbo8uimycRdE=;
	b=p797KUq1GM4sSVG0BQcOcLr822N+juDJVwYq25VZXBEJ5pS+z7RKhy6ZStx5LPCJ4DTa
	 RXFkJTTdbwdpMAmlzTqxirlz6rPmHFaVdTxDwXl9OKk/7RHDz06oZeruXMDRESnRRDAcN
	 ANSh31d/P0MhJSTSxHssLA2GiNN/rDWuvFVDEDTyJUcp6gp7OOLP8tfvqZoasSjFQy8o5
	 GKyR0AppIuKnX4/Wemd4ukLlAH18bVSEVoHJSPfYb/3zSbpnmqx3Y0piGGxgBuS7mZbWc
	 +mrPvtCzIX3R5EXbx43VJqfrLlYIU93KliifpR1yTFOintv8UNdR5fbMRWL5s9i3ZNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=GU4xwwk1;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928C8606A327
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 08:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 928C8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=GU4xwwk1
DKIM2-Signature:  i=1; m=1; t=1796892347;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWhhcmRlbmluZ0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:O1APQsMJIF0zK2c4xenBtUOp3mxc
   iHbGequTg3ag5ikLNGXNAFiVhkBLC7MEZ6oe8Zqo3rPtNy+m/fKCycOxDISGmVXZqHt5bC46wU5
   5tFUHbh3bxhO6buQWZ3amnJm3Rxcyl8cPt20CWfKRjkZbeEqu+PQbZTGv+bscDe3VtZFtz9RMu3
   Stw4TGeeHEAGKCCLY1JMh2EE8ZfMImep94ZlTRzuzqYlXF12PZYIsLa3aNW74+Nx9N/xW7P+Spa
   y2wgss0mS6f36MUqHzibYHlVjkOfbwbtH7EUPVRTnfrMt3eMlU9DFLicxN68UBTE39W5+5uVa2P
   KWXc8vTwwjYH7A==;
Message-Instance:  m=1;
 h=sha256:
   N8ll0jN+xAjEs3DKIshLCgS0dySi4q6YNPTxrgEQ/QI=:
   UVYzxMFUsZzjDoASqzhWWZZspS0VBOURHMG5qwOfUVs=,
  sha512:
   hbLy2qBJ2O3FxoM0Un7hleyYRBvAsikkgstME+QgU14ar20+rJKyL230IbMSvzpRekMxihhz440ZXJiH3Gseqw==:
   Bkx0J+BDUcsfI9rUTLV/+aLnhiLRvVaG//FTLR3CGA+Sks8lOA65rhCiU+ZN3Yq4ZqvO8g5rmTkRM+X8Rye1Ew==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796892297; x=1797497097; i=markus.elfring@web.de;
	bh=95rDA+6d0K3W7e5HSB0m1VgQ6fy2lsepbo8uimycRdE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=GU4xwwk1WBLCWW3QtG1oLIS6Q+WaFDa4cKbJHB9B3cFSha6s9qvVh0a2db/R/EzB
	 eGF4aKyb7793IFc7/FsN/FV0cTxlN+Nh00G1VykP2hX5ua49RpyVCYdcEdAhsDAa9
	 t0afefdjeHt5DMEbsVvaWGOsmZ6tnmWkfiOWaQihRZ20xynRhexa+JSy2elA07u0L
	 md2ywiPAxjQxBGr+3VsFo9qZzgk8EAAj/qc2pquncO1GJARA2Itl+yZku5/IOpYJl
	 SHgtqXyC5e1RDOdudI7USaw2OzW/at/JHDdMW6t5VilWsg0JWmKlkpfhws7RhaKur
	 RWJtvQJecpDbuERVtg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MWQuP-1xv1PO26Qd-00K18L; Thu, 10
 Dec 2026 09:44:57 +0100
Message-ID: <b0dc032d-fa43-4f36-86c6-117af5cdcd74@web.de>
Date: Thu, 10 Dec 2026 09:44:45 +0100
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
X-Provags-ID: V03:K1:X6lBgLqLfbLZ2jLdyMZNEMBNEIv1BHG2ykvqjnddYtX+MCFdTtd
 fqbAPh/nTc+YXwSx3jbf+S41ZzfJr6qeD8a13MRP6z6dKwMderl/PPCVL9ixCiDM8YeglKw
 5N3l3CM5xHG4EvNhPIoFzemxhksP1vAgIAbjTtbEvvh92ou8QBw4AWkgOL5nF0r4gbHS8P5
 kkVW1qkGKQhKUI66iA+NQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:+v39W4w4WNk=;3072YRtgWDFFUB9LCJIT7mXodXD
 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
 ZxbxMB0nYnJTePO8nwliM4Q+WtoUvpmjZ

=E2=80=A6
> +++ b/drivers/dma/ma35d1-pdma.c
> @@ -0,0 +1,685 @@
=E2=80=A6
> +static void ma35d1_issue_pending(struct dma_chan *chan)
> +{
=E2=80=A6
> +	spin_lock_irqsave(&ch->vc.lock, flags);
> +
> +	if (vchan_issue_pending(&ch->vc) && !ch->desc)
> +		ma35d1_pdma_start_desc(chan);
> +
> +	spin_unlock_irqrestore(&ch->vc.lock, flags);
> +}
=E2=80=A6

Under which circumstances would you become interested to apply a statement
like =E2=80=9Cguard(spinlock_irqsave)(&ch->vc.lock);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock.h#=
L642-L645

Regards,
Markus
