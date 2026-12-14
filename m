Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239172;
	b=EpHopt825BF58bdBrKS1jwl0klXxwzf/V263R7aX+BNazy9t0nZ+kxEUalAob1qd9YFu
	 VyhUKMRusmPEK1zHX45aNoEdE/Si7PhhOCex43z386l3EpB/KaTbDg3sEoPjFed9YvRUK
	 ZFDUe0Yu2stuZ6OVlO/w+cYTS6P8tErgctriaiNhLWvWkW6uFTo1lCaW4SLNmyEiDwe91
	 UOimPTXFexrHfkDtb+G8R65a6Wy39D/QHT9RCDU+FaO4hm96CRunczhkls3fwrR3CNqjc
	 EvffJWZngzrjfyr0cYvEHBe9nwKWnevdhZSjlnELYIMKmkyfQeEm42YFNzCk02aZJDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239172;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=AVAIYyWiMppE/XLJMVhkYK4yUan3FsskEafQ+0lsg5E=;
	b=O/DrA94GhOulksW37hgC2/8e6ZLxqVtF1pW6yaYO3QeuLJoV21Jb8GSxh9yggnJSW2Vp
	 HFgGs00EjdOA6kA//0e2qgFNxIminiUxYTFJFYJ7m2pRe0JFjvBYpT13ljd3DPEOnyF/l
	 W4n12RKnhdRvxTzMOnMROr29EwqSu+hrPdskxL9uEY7u1+oZjuyvLykkpE1UgfLY8GgSe
	 3c/F6EuFtBJ1pk24YwrGrknLWK/UIh6IhqOFaShSW8bcqMD6AgXg4zaLMdQm+lVsOJrwN
	 UUoO+wDVDHUAZsffDdJyzVpaF11BwV+HvgG6DJxhgAwJGxVNHOLVxkugRWhzsEmhQ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=klfaovH5;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16846606A31D
	for <linux-hardening@vger.kernel.org>; Mon, 14 Dec 2026 09:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16846606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=klfaovH5
DKIM2-Signature:  i=1; m=1; t=1797239169;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWhhcmRlbmluZ0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:GXSAfA7AUjeqe7etwXlfEfyGVUW7
   zIrq7smJue8/2R+2A8F+nblBTwHOtOCnxVUYppL/5bSEsWh+gQLGZN6IfglAv5n8hHSHDOu4lDz
   NRijLqQgkHTglXeqI3xWrTfuH6F9lT2JliQGYqkqn76lfpiGYowbYQeRsQSsE7ynJXen905FRAi
   JH+dkSAapXVrf3Umt9y5Zus96lsRMaX494a+gF2OkCoF2czmALZFlD9tRNHRdYUpA26B34Zodx/
   vaEYjreET4k/cwcMLtc3S4L2F06nB0dLchZbKfnWmXWXEVmURTA4lrWfyPVvhdWzAzZyl3+kMrE
   ljv4O8RlIpndeA==;
Message-Instance:  m=1;
 h=sha256:
   xpuSzMOjRl2nE5pmWPw0R36/QE2Xjt49FLeo36Z2KpM=:
   F+BSO2MGJ/DQZ2er7wJiciAKc/c/mcNTVsJkBGo8o4A=,
  sha512:
   eOmj7DUT54lzpHlX2w743AplqqOIOqiuYjH2RDvCZ04LRWvi72S7X+p1YjHqH7mdLFZIWSjnmrN2X1s/YxZQ3w==:
   2jwYsAbbrAhYjk0hAJCkB0+8HiXtUI6fmrjr5uONnlxJhMKdXk5Gch24IqGX7ZQVSIr4vScYaMyRgICLJ0bpiQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797239155; x=1797843955; i=markus.elfring@web.de;
	bh=AVAIYyWiMppE/XLJMVhkYK4yUan3FsskEafQ+0lsg5E=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=klfaovH5Da+vv/FsZMJpuho8jw/mOci15UWyYQbwvb0iAcY/gMj3QymD6ioDY/qg
	 apnysmZ7O+umwdHnP73FuprzY1QUxXTaTZ3MRB0yPFKnIb9ASJyjBp6H3WSDLMQrV
	 lX3nVsmJVIF1tX4XU/mlieKsrDqfQh3eQLzH/i6C8cL0QwL3t3fmx41b1PeTg8F7K
	 ssdZUmcXoS/uVIckjP/Xcc0t3ZyLQavMfwpiFNwfuY6ZNX0GG2R1MxwA0huywaDGd
	 3XNSOjqdv+UMjiyAP7oifoVoxN90a1hUS/bnQHYT6ycE23cBtF3qykRVMJpQiKVAn
	 RTnd7splMyjKPvHe0g==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1M1rPI-1xaq9D0btY-002Cnp; Mon, 14
 Dec 2026 10:05:55 +0100
Message-ID: <6bef917c-d30d-4708-8f78-87c222528660@web.de>
Date: Mon, 14 Dec 2026 10:05:46 +0100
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
References: <20261214062306.1936887-3-shanchun1218@gmail.com>
Subject: Re: [PATCH v5 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261214062306.1936887-3-shanchun1218@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:3n00hYHWpuVsN/w+elyx4RLUV5IAXHEiXPWY96DN7znvx/Rplbu
 qOcB+VhONbTtjvcK4EyNW6E0Tg02++NBirO8YaAMkpnGj1Z4QRB9bm6M5S0SMfMtdGAoq18
 6AOOpV3caHJXpvqqz/O8dZsvEGRQCfjUij/JLamjfH5NrgoH1GBhAjcruyq6Cvriur1lyFb
 Y/EjmBGGwyVcbkp2LHu5Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:JvyaGTo+xbc=;Xb0UMYnLsGTegkbcVnMgoVqJuCr
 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
 hdsAWSO2m4Zq/pgPeenypKsiTXQBwo=

=E2=80=A6
> +++ b/drivers/dma/ma35d1-pdma.c
> @@ -0,0 +1,663 @@
=E2=80=A6
> +static irqreturn_t ma35d1_pdma_interrupt(int irq, void *devid)
> +{
=E2=80=A6
> +	spin_lock_irqsave(&pdmadev->irq_lock, irq_flags);
> +
> +	done =3D readl(pdmadev->channels[0].base + PDMA_TDSTS);
=E2=80=A6
> +		spin_lock_irqsave(&ch->vc.lock, flags);
> +
> +		if (ch->desc) {
=E2=80=A6
> +		}
> +
> +		spin_unlock_irqrestore(&ch->vc.lock, flags);
> +	}
> +
> +	spin_unlock_irqrestore(&pdmadev->irq_lock, irq_flags);
> +
> +	return IRQ_HANDLED;
> +}
=E2=80=A6

Will further lock guards become helpful also for such a function implement=
ation?
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/spinlock.h#=
L642-L645

Regards,
Markus
