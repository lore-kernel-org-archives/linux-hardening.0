Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535728;
	b=IYsdsIe/YjpdBRm6U6smxyJHwS/j6pfvi5c/lUAgoJOtjRaUcux4Se2yGvxeBXJKDNpZ
	 aZF+oX8bM94QuTdkfTO3SkBaot2z0WUtDGh4oDxLB7C8yc9K5NcH2KtjLwZ2E38+sXi03
	 /nkdXLe2F5SJuSngrhFh3+Z1J4BCM7+Rb27/wDLnYtHp88B3+25VTsVbqSenzBlKSDtR6
	 OAVf+IOo6ohM0sMr5lpOq1E8OQfNR9wYVNSdT4C198U6DgxUrVASsamylB4XGStMgVYxD
	 ilY3DnIm43ben1XMzlfzQrfdYUtLOMvvC5MjfbfPnu+mxnzHkaS1h16s4eLEOvsJzWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535728;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=gFtWxNRS7o67b2W76qr+29HoqVYtWAy+LKBzKSVu8aI=;
	b=41wdhcT6g1ZacsqM7mPouzXgNbQlnieGqbkiS826qtlV3vNavITdkAWRLXKCzS4rpuFX
	 KseQ3Wi19Z7tXHdjD1CK4eAv2cP7txQK+MSZ3AzkP9sDzHcDzpFmuPxUMpcX/9MiYow9c
	 CigmnQQKi2A/VK+x61mIvlDSG8T0cMNgtQUSiRQbPAbuZuhkPtNBcCK6DTain8ESZaBao
	 F2bz/MHAwByaGGDx0phWoLmUJwOF3m5FB4g+hK3H61muNV347zSF69pdp7JQP8w24ipJb
	 /KAkFn2Vmt5voQFSL5IPWDh+Uwib1iUefFacvEV4tQBWQqosncT0XffAtob/PSo7d8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=k6A13VNh;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14484606A6A2;
	Thu, 17 Dec 2026 19:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14484606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=k6A13VNh
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 2B0604065D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1797535727; bh=gFtWxNRS7o67b2W76qr+29HoqVYtWAy+LKBzKSVu8aI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=k6A13VNhseNxuniugou3CuI2lORIRuc8hkc1svRPFy3Cgc1uxVno8a4YFmrjt3Bw5
	 1r5ftQ+7PhvwaMJHai2ethoK+jAw1o8u2hsR54MmBVeckO7Uv/UgFOai+/FTUVnAic
	 Vhzb3M3eVjsSozClF3SRl2ECm8Yz0h2xCs9e2gh8K/7UwZg1UcIydFDy7XIpLI2jTo
	 QERDqsQS34PkhEqgJMup72H7lbhrjn7xzkZIP2O6uB+0XyCO5pUs7fiMfJg9Jtj2Gz
	 pRUqYSXicJnYMNHVijXSZYgMQ+M7WC5RDlwGSEJIzOCIZwSr5PYQGmH7sAT7O1rAxo
	 /5mG3XrnKUW4g==
Received: from localhost (unknown [67.162.132.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 2B0604065D;
	Thu, 17 Dec 2026 19:28:47 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Kees Cook <kees@kernel.org>
Cc: Daniel Pereira <danielmaraboo@gmail.com>, Carlos Bilbao
 <carlos.bilbao@kernel.org>, Alex Shi <alexs@kernel.org>, Yanteng Si
 <si.yanteng@linux.dev>, Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan
 <wy@wyuan.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Nick
 Desaulniers <ndesaulniers@google.com>, linux-hardening@vger.kernel.org,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Dongliang Mu <dzm91@hust.edu.cn>,
 workflows@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Documentation: embargoed-hardware-issues.rst: Remove
 myself
In-Reply-To: <20261217071707.2135364-1-kees@kernel.org>
References: <20261217071707.2135364-1-kees@kernel.org>
Date: Thu, 17 Dec 2026 12:28:46 -0700
Message-ID: <8733rvpuz5.fsf@trenco.lwn.net>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Kees Cook <kees@kernel.org> writes:

> Remove myself as Google's ambassador for embargoed hardware issues, also
> from the translations. Leave Google's entry empty until somebody else is
> named, as was just done for Oracle.
>
> Signed-off-by: Kees Cook <kees@kernel.org>
> ---
>  Documentation/process/embargoed-hardware-issues.rst             | 2 +-
>  .../translations/pt_BR/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/sp_SP/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/zh_CN/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/zh_TW/process/embargoed-hardware-issues.rst    | 2 +-
>  5 files changed, 5 insertions(+), 5 deletions(-)

Applied, thanks.

jon
