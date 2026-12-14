Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239640;
	b=ViY3De9jOvx5NCz9Mw7HAS+jwjb3+ZUhSc5HUbkd67xxvSN5/CcYAvPv4Ntj+8Zh+4Cc
	 6BPFYNHuFwQGqKxBkpp55R8lS7HJlcbiUgXjgZS4T5y0oQFMTT8q2EzTrJgcCGqpAUr8J
	 mTwk6fNYr7kJQoyeo/RYibyJeJb+7lFBIEV2Uvp+72faqGj48iBeTiaSHhZz2ajj1juhK
	 25h2zdVaeVQbdZCe5o6B1Xb7Q4te7F0iJAsJm8trfJaRI60ykwHQa+493DA2QbGPNZ556
	 hWDP301YtpMbnqZ3Yv0hg8JvJXCQ/OOt7oW00mdt2aafzL58M3WmBNTonBAJ7RhCZaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239640;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=4yQYhc7DqQAQSwKVCtWs7RItxxG1V4qRx8ljDeeobOQ=;
	b=ad5iyoAfr/SLqY14BmyjEonyVlFaijW6YsV3W4k9lGmhiiAactxg+KUrSnVk/TEl3HRO
	 JxGZlOMBAk2TmUwPon5QDuO7MvmZhzsl9QNTxaNowbVn+JxGn9RGXfvWWi+K4WhSF1a9e
	 SSQTwyTWEioCWjlGUQ5UmQ2rWEGbYa0aFMfhVyhxv2Qnj0LCPXLwOsZb/4w2wkF8+Xwek
	 Qi7MQMxYTtvYBTtJN7cU4zsaHS/Quf+otq0p5EXcHFkwWgftLIcdhXrzLsVxgJRURCBWY
	 mAq/1AesfvdeAzNjORQJDwxyVcAnrsqp7YsY/Sdn6G8dqQhsnUFxao+oq9v/y7Coulg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=eEFlk5jY;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301FF606A68E
	for <linux-hardening@vger.kernel.org>; Mon, 14 Dec 2026 09:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301FF606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=eEFlk5jY
DKIM2-Signature:  i=1; m=1; t=1797239637;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWhhcmRlbmluZ0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:AFpAvGF5oKeZ8yckSsFZ3BsmEJCc
   HkbZ6twkwqj794AB45GwC9ABiZ3PtJHBpCjjDmu4zpdzUHjUPTOdxbpEXIpQmD1ViJQTrpGvhYG
   iqi9SGOj37g+cpq4Z+4zeHmkBFhNyRuw2SQTVPfuC/euGqY8e/jfUrpbmOzVM+PMiHWOe+yVaQm
   SmV7ZeyBL/le8Ta39uK01UQ+yOgslQdTujVKNsjHj70qYmzl0ih5eiXgLmimLDLv9Sba0qnKgjj
   YKV0PH6HLcNdaZWdsabI7Af2ec8eXgKbBvKDO1Uyhn/Lut/pqDKqcCoiaHYOUNP0Ntx+WU7EVy/
   v8+a4nFpOnplYA==;
Message-Instance:  m=1;
 h=sha256:
   3RxKxUFAFqRA+O3jZSFEsYd1KXYQyn4urSclPa2/csA=:
   AczqpzE+Y46KG3bLJxRaWDnpF/LV9omYUfgHWkDptVE=,
  sha512:
   oH5qlGflCbUkZFzBUhLfPXDlM9E0dH3GZJVw3g/EgiRVQFMgBWoCQ6dFkuvncqZ8C3ZEz/ObXcY/CfuMcN3dKg==:
   F0wZkvWCGjiPcCQQiGrOhAFs12NbnfSLB1fGckDmamtsJi6+sR1TAgDBbPKKsIMYXqAVeB5IgfHp5YL/HHmYWw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797239630; x=1797844430; i=markus.elfring@web.de;
	bh=4yQYhc7DqQAQSwKVCtWs7RItxxG1V4qRx8ljDeeobOQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=eEFlk5jYK9LZjKflvgR+6bXl824yxBl85P/D0gWSE9gJBq+RU4R0HqTP+qajEaaY
	 A2IdMgoDnsg22BdseBcFcTgVJTxkdkzskxz0x+t4lP8KcbWd4japhbwFFwuQVhxfR
	 wRxYbh2oAWWjaOzzAITPSeQZacZovvCoflW5dFEa02eC5nuxs1MMmElcUkt6YzCNC
	 Uy7RYk+U8gOo9TfuBbdGACsFmyG2LiBnbGgtfvVjuoJmmIqiaV/e8xZ/aQ4OTptYV
	 vZrjQ9Gpqi0E2Vv7exybp7pqJib9nCB69pMqWLXDGQLNI9eESy+ak+9PzPzX7aBUl
	 xSFR/9tr7JkDer29KA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MzkOL-1yP4JQ3QAL-0121tm; Mon, 14
 Dec 2026 10:13:49 +0100
Message-ID: <a1bacf52-fcee-43b3-a67b-8e26aca7a75f@web.de>
Date: Mon, 14 Dec 2026 10:13:47 +0100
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
X-Provags-ID: V03:K1:dmexpDq20/8dhNNC3jUhvIIvObMYpUgMp+tN6bPVnjilZ5XN+Xo
 JOmhJl//HcBeEGGFCzs50VepHsYHA0Khhd0O6ZhGV+AwsOyhfswobrQoxlzgyvdjJ4/C9pR
 LBbN+v9oc8J2vtwBKmQMCZ/4b8V+YYQcCerqfS6ceJmrXHOU5PN52SjgTUvHpI30XouN0Yb
 khkcSZm+UUoi7HUCJzz2g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Uem0ko+qFAk=;Te6oSorbhG+DzJ5wyCzke0UqLVH
 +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

=E2=80=A6
> +++ b/drivers/dma/ma35d1-pdma.c
> @@ -0,0 +1,663 @@
=E2=80=A6
> +/* PDMA global registers */
> +#define PDMA_CHCTL		0x400
> +#define PDMA_SWREQ		0x408
> +#define PDMA_INTEN		0x418
=E2=80=A6

Would another enumeration become helpful for such constant values?

Regards,
Markus
