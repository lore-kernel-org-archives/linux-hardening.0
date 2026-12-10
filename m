Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894611;
	b=5ckLBHt+z8FegnSnHL3IVWCdekTM7Ku8yXFvUvZQNGbyHpxirFbOXniPW5eOJNfMWtlD
	 3a0zLq59S71QL6n1rBOv5e6mNhBatKFARVtJTGg4Paldi6katkPSfBPf2xryZzSwQ8Hu/
	 MtTzSUcu9e7TfrM47V044CfjuxD+YyNd4O58GdVcr2G0C4IiS2TzRpBv+YuN44cUVnc1m
	 KRGuB39a3KJr6Ex4FP6NSxpY2EEEUfUFxJduaRYHRy8x/Kft2goC9Ww2ETk/82sWyCxaX
	 /BHpAKhl0a3ACE8kqnri48QH9tKMnlqN7cHqEWy5CYB/UVSRaPw8n3NmOZljRqlS2Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894611;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=UNcwfQiX4+X0ecUK/a0w3m7ok6MfIzapDoZ2QR2hVqw=;
	b=RBgsXKn/wv/H6sRpLwnbUZzat5vlT9XWb08pqrpJ4abAV5GhaI/xcASvefbbEXi3X/XG
	 7V+UGwiRjZuyzroIogP93fn/uBhavY+5S/esBqcFwhPKtm5QrtpWzC0LHo0WIeVh2rBeI
	 Vzhoxg1xT7UiDCXGEPx/toeVzTNvr4txngf267krpS8pl8GpTdujD8ZaRDDvd4xqcavkS
	 326II2/BiWejTCPlSTckxGWlc9JQdE2WOmnAu1qYWP+ODasBp2cDhEGsl1XGNC2EhvWnJ
	 vfnBJc5tET0nxatgoL9RHwerCUXShjmVC/7bKezYVUBF6X22L6GO+WTAEXDGwgtjZcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=bxmtN+Iv;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383F9606A334
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 09:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383F9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=bxmtN+Iv
DKIM2-Signature:  i=1; m=1; t=1796894608;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWhhcmRlbmluZ0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:t4xFRwcsrkzbS2byuHqb/BqOy89i
   ktUXNOfzpfG8tmzqZeyFSgEVm3TY9TOJra6OZvDmsznOPIKs0MZ74kx1ClZUGgbmd+QdMdPxAaf
   OBM+/iI01sLIFPLxiA03IA4nsVo3H4cjuTOgR9gDvDbyseKylyC4YGp5WUWRsW7/+UvGPq8jdIg
   f8OsKuPFVZ6/9b51u3XVPCX4LVa+s2AAyj8NAGlsLdAP5v+Xy2VnDF1REv020wVNbFCziqWT7AI
   S98P+v/i75o0752xhIA9kVjo4SrxbFysnHsBgpFSomaCRcAXC7iYPN+HUdg5qkXqiT4X5ib+kVm
   vdHq0HFpYxRHTw==;
Message-Instance:  m=1;
 h=sha256:
   sfcd9h2r49CLP1llIX6f3cbEAvdIFqBAzyuuh9Ah0vQ=:
   UNcwfQiX4+X0ecUK/a0w3m7ok6MfIzapDoZ2QR2hVqw=,
  sha512:
   Q2GTNkvccwdHb8KVb4UbWXoCD653Iq9wquMP+RCS5Wp7WhF6jQvTIj76qJVtHntKOTL7c9DMSiXScoWrjJ5m1Q==:
   QFhgUt0CkEBz0Yne6oQymY1y/8sZqtRfy9838Zm5xafJFc19s5y+hthQCsZVLIO895sIi0rmNA9JYqtQ83Iygw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796894601; x=1797499401; i=markus.elfring@web.de;
	bh=UNcwfQiX4+X0ecUK/a0w3m7ok6MfIzapDoZ2QR2hVqw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=bxmtN+IvoT3/SjgPnMOwW09WrzqpWnAxFkwVlAxfQCJBzp+N7dd+dNRe1um8K2f0
	 uQBvlPbgcKvl3TuONSFn7kQM1E+mGmgNb4MQmgV0jwZWhEMMZ2MqQhFwOF2IOFSYP
	 rJdFZRgJlamYhzssXh5TIdnfEFeBRF+4h54TcaKyaNruADgBztWyoWhxL1gyOUVk2
	 XBwbDpLU/I/ye3HRPmg8DunjBeyISPRi9bOF3/nq937yBXpnC0LQ7I88+MUprho/T
	 gmlP9ajemObz57O3T2F9kD53sy95FckU/qH0/0/66dVhzs2ITX2CNLVP5HRuSDUhW
	 itwE14jdCzmo6NObuQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1N4627-1ybUQi24af-00vRS6; Thu, 10
 Dec 2026 10:23:21 +0100
Message-ID: <3a5ae17b-1481-48c1-a206-da84d3617753@web.de>
Date: Thu, 10 Dec 2026 10:23:19 +0100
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
Subject: Re: [v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
To: Shan-Chun Hung <shanchun1218@gmail.com>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hardening@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, "Gustavo A. R. Silva"
 <gustavoars@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>,
 Kees Cook <kees@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261210000342.1841100-3-shanchun1218@gmail.com>
 <b0dc032d-fa43-4f36-86c6-117af5cdcd74@web.de>
 <0f485390-98d5-4356-ab0d-21af4e7ba0d3@gmail.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <0f485390-98d5-4356-ab0d-21af4e7ba0d3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:OIMuhlSfBddn3q3BzNrc2sAGycjJhyoKUW3dfbRHsc+bsY4B2rb
 ZjPsKu2Gb5JUb6hiTCrywzAm4Ptpuk6OaMmdi7NQS1NCk3hdELAQwVZj1cOLEgQXf985YAV
 YPlpIlFm7JM31VHlxHUUjvMSlqPgcz3A7kP0xkk1aCd+sA7gVlr2w7RcjtgNSNe9cDoBtYQ
 FYV2EbQdazNN7LUJpwO7Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:GBKoRwYYqXQ=;7+o3ohpBrIIaJcFlO0XBvLImMDQ
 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
 9XM=

>> https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock=
.h#L642-L645
> Thanks, I will use guard(spinlock_irqsave)() in ma35d1_issue_pending() i=
n=C2=A0the=C2=A0next=C2=A0version.

How do you think about to extend applications of scope-based resource mana=
gement
any more?

Regards,
Markus
