Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733934;
	b=qRo4n6zMYzaLfS6MyT5fIv7wma7gbnLyKUYxnqO7wCmoj63hjCgWxChNCE/DAqYO+vJK
	 ecYdWnLAJ+Zbtj9JSObvW8XfeasNlZmDRk120/SWg9kY3RCDSV+Pw6f53lUPGsDp2SQz7
	 C9csbK/fMxqCw7MTd4v/Zgp4vPO+8AmDYMH4NMbJwd7taIMoThhsUniM80E2udbYwqPiX
	 Zlb4UHK9pVLniurQXf49Ab0+vIf/eNqumnSGGKntNRw3YmHrGh66j8IPseBtNA6zRfum+
	 obXZAJoIx8vVmuJsruLMQ707Rjrv0OJCe+sz1zXKDir5R2Xy3dcpQK55kYvBr6vg/Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733934;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Ys2o0WC5ZNXY8bgV23id5GE9NSd3SqLSeIbgKR9o1zg=;
	b=mzbWTNc1mcrRJ0O7M0K6/VajDKLcImtwYM3Hlf5vTmZc87gKFsWxpYg1k5Pkf9W3lrB0
	 2DavIbVxCIhOLCLbKYAgFKPcAsXp4sZdNNQ0g3s+0L3I8UqO65S5OEJo1zOXxux2C61M4
	 pwUjsoc730RtjrjgCJEwnpLensYrP0/22UPED+xxKQyRzHBzH8ADcXom+WuoUZq8NZiaz
	 XIE5HCldk4HrBeKOovpVxk2SQvoQrI8xrlMAZDUq+kXbBlKnoujsMAm5HTbQuTevtWBvF
	 MApEVlWAU0/l4Fu7k0WceU61+eXeipayGLPhwJcitIm4BYzlNBVH23xC2OPdGcV08lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=benboeckel.net;
	spf=pass smtp.mailfrom=benboeckel.net;
	dkim=pass header.d=benboeckel.net header.i=@benboeckel.net header.a=rsa-sha256 header.s=fm3 header.b=LqWoRCCa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=m1jDqwJ4;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E072F606A31D
	for <linux-hardening@vger.kernel.org>; Tue,  8 Dec 2026 12:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E072F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=benboeckel.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benboeckel.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=benboeckel.net header.i=@benboeckel.net header.a=rsa-sha256 header.s=fm3 header.b=LqWoRCCa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=m1jDqwJ4
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id E7945EC0359
	for <linux-hardening@vger.kernel.org>; Tue,  8 Dec 2026 07:45:32 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-09.internal (MEProxy); Tue, 08 Dec 2026 07:45:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=benboeckel.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796733932;
	 x=1796820332; bh=Ys2o0WC5ZNXY8bgV23id5GE9NSd3SqLSeIbgKR9o1zg=; b=
	LqWoRCCax26Ukj1ntm8TXiuurZThjrioYUFDJmiLTCMlcSCEzx0Lb79wZhhMoE7D
	zidPRjUyhQF7HjC5NPHBfw/m+1grdWdaJEJr4vXwjezIfugJtHg6omAG690ZaKSa
	lzZwAjLVSz/g5VE96OyZHkyNXIsMDEvdVIH3sGU43l36xitbMz+d9lYMaJILj+3Z
	jTqpMDhLWLSXYHATxuIdNLnAfp8mfAkGlEagkYY/OA21qsitgp3uaFroNnXqK+fC
	1/s4fsnKd+KqLlP+qByn89mDV/a77Y0dB0oeDTs6sT23/DJzo2+r8uWylJ7dojCO
	ank6wzJcswUBZJKBe8bAiA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796733932; x=1796820332; bh=Ys2o0WC5ZNXY8bgV23id5GE9NSd3
	SqLSeIbgKR9o1zg=; b=m1jDqwJ4SCfNokNPGfLeirxR9PAdy5FoR0ZtGROrh4p8
	SRAiLg0++swZWl0Zh4JJcj+gsHPva8nIk3JsjtjZ77C+Iuo30eXjgWbt+r9aecXv
	CYEeyRkuFkn/R+zJiy2IYv7MUJI5Qu/ngFFcBtPGNAy6uoYNCLLnfsu7L4NDd4Jv
	wZfA4vkjt4OXfrNCz/k8ztDV3x0z6E9q5M2Cnd8+1yBgdQFeZRC29K7HLlCoZE7b
	dJC0tqi6+L5Swk6TvLSfi6g4Pen5pN1kJ/9kHvjTIovKB5F2V9ToJ2RmZYPMlYDM
	61HPpFaRGrDyQeiYHq8ximgT2oqJbEgCjqSUV7jWqA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=benboeckel.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796733932; d=benboeckel.net;
	mf=PG1lQGJlbmJvZWNrZWwubmV0Pg==;
	rt=PGxpbnV4LWhhcmRlbmluZ0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:LEQmoqwtgjmOrnNghaw4mHXPJIKN5du/r3KkgBzc2f5JsZo
	Vit4xKsfdDgFH/qW538JdNy6nBw9JppVa/zj/y6CC/8KP/TI9/b2trvCDV8HeNvv
	ka8sc++AOEkKIabyKK6goSWJ0YD5JWeLEZGtDt9ZZLch2XfdQJZI+qshRQmKeW0I
	o0Je7c5X7x+o9fBPeVQxC5ey8PYbQMC4IkzqmZ8ClYQ5rSFevwJlqh18ze08b+8T
	9pZDwEIc2SjDZ4OQo8uUSc6Y42EnKgYI6prWywGoxwLMjTX3BALQHgPoN5riKmwA
	dgkygTM4XDa/yLyUK2XvKhMrZPYKbHVWdnEFuRA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to,user-agent;
Message-Instance: m=1; h=sha256:dXPkcijacJW9JkLS5tiNgem4Xhi4zuH9xcBNZh8MXx0=:uI4hbETbhUYVegvYKrWAO4oqyFoayPEpnxxyvpq32z0=;
X-ME-Sender: <xms:6_sXayPzvV1u1wDc7k7hH_JT8Zp0iHKe3Vm4DaMmGKUB9byiGfXzPQ>
    <xme:6_sXa-qwAYySv6xm0v-Nq4swLikVRzuYoeuUQy6yBgb1PTJgfBKKYIQu23NBQNgtZ
    ZaIfQx36Ed_lJ9To6Kp1RyMMspKbdFECQkYo7xp66DPbip8FG7OfCk>
X-ME-Received: <xmr:6_sXazsmvuWVsuTg-0eNURASlnKw8LZ3IjSTi99RMIgHiMNqfZhTBixzZg>
X-ME-Proxy-Cause: dmFkZTGa6L28tMcZQOBtr5F0QRSx69h3uGmwoh+mSety4XcFUXByFFosiB/I8ObsPeMhxk
    R90pDujCcIt5yqF++o6f4h7bXWMQOFa5OjZNaPl34UixsMosCT8NzZjZQDKZz+c5PjOQzW
    1EsFkTKXrrt9sVWPbxpEfYCTdAqwFqHAnAiUzAsKTnilZVk0oh1DiXZw6PUtPEcWlKXA6F
    NrJgJuCc5nseuEpD6xsgy2uh+gm2JyJWeGJdQEFpDHWuj2m+XpNQsJe6dUx8ZSt5/aVAZy
    TSFSttvV/EK4FlUBlXhV4u3Rt6EwzLV1XiN9ZTweJlB+64dWKf7saSiMCNX51KsBMtBaFm
    mE9dumHB0yO/f1sRz38cWs/bYzbVeDSpj8nw1zrrjVGxlBYoGAajLeAv/WMDvdoJXDp2VK
    Tglra+pcGlwt9AUsTygR+4F5xSVmgEiBhJjlUt+NA+J9fOj5zSdI/yQtNJzTorEx+BoSXB
    7NdTvt/g6W0ulSLLc/od4VFH5+Yqk6eNnWkORmwxJT+LQVaTFk1sw7LQb5BOTHwvUCJRr8
    b37804b8H+Uu/ooNTSCVqDjbFUD4VxvJHSAauI4/6niENyzTf2okgk5YK1ek/9VpL8lPTk
    AS6jR+j+jSljKj33h7Q3imRJ+4O2yPClMfNypLv/Voy1ihOe5rvC1yrt4yXg
X-ME-Proxy: <xmx:6_sXa65qfRpsGvzVE24dZA9u9mPDrH-qYMtLZ9C7Q9x_Mj3Zj6yGOg>
    <xmx:6_sXa0R0tfuBJQZ8BIhoKmJqwcLmbKoOAD39frH6mHAGXowqrCP40g>
    <xmx:6_sXa6mmIdhSqkkEgetRuhMa9kZ8dbmCu7vSv1BkgKLuo1r7BkqoHg>
    <xmx:6_sXazJ9rRFRjRjGIPSsuEJyyYBkMTOSHRrcx53_Rl65UQgHCqhcHQ>
    <xmx:7PsXaztYuZNEkQ67AL9q2hOgvqtQIzRa87wCWX6tmgIXSquYk1LvlQ0Y>
Feedback-ID: iffc1478b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 07:45:31 -0500 (EST)
Date: Tue, 8 Dec 2026 07:45:28 -0500
From: Ben Boeckel <me@benboeckel.net>
To: Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
	Eric Biggers <ebiggers@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v8 04/15] Documentation/security/keys: fixup function name
Message-ID: <axf76J5TOIG0qR0b@rotor.dev.benboeckel.internal>
Reply-To: list.lkml.keyrings@me.benboeckel.net
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-4-78b559207d47@kernel.org>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208-dhchap-keyring-v4-v8-4-78b559207d47@kernel.org>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Tue, Dec 08, 2026 at 13:21:06 +0100, Hannes Reinecke wrote:
> The function is called 'key_validate()', not 'validate_key()'.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> ---
>  Documentation/security/keys/core.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/security/keys/core.rst b/Documentation/security/keys/core.rst
> index 37ed42382f1672a5c822e7a042b077ffb84c7abd..c0f69e93e0c5f0efe0ae2e7a45a3a40391346423 100644
> --- a/Documentation/security/keys/core.rst
> +++ b/Documentation/security/keys/core.rst
> @@ -1306,7 +1306,7 @@ payload contents" for more information.
>  
>   *  To check the validity of a key, this function can be called::
>  
> -	int validate_key(struct key *key);
> +	int key_validate(struct key *key);
>  
>      This checks that the key in question hasn't expired or and hasn't been
>      revoked. Should the key be invalid, error EKEYEXPIRED or EKEYREVOKED will

Reviewed-by: Ben Boeckel <mathstuf@gmail.com>

--Ben
