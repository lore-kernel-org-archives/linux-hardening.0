Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631373;
	b=U4V+SdItbSGyuSlWW55PKXwUjYmfme1AG0ZXJuR7Re3xFfCKvtdpsL7BkxEnZldsVLle
	 5N1XhHRCG52NCQZx0IMAZsZJbWhrU1AIx2/oXhGXp2KVgdWUB58VjxFRbnmaL9p6Zs3gI
	 PDBVbd31KM98HpLzLspFXlIeyoCm7zA0KqgbB3ofZZeHZsOgKGeoWKX1xoqmquLUbFi2X
	 YH9Vz4cAJm3QhPhUI5+HBXlT3u2FbHCXmL8aFJitS7Czs1YybAqIuiVwjo7es5L7Sni+4
	 OQa6zmKu1XXrLdml8MXhZKx3pKbJ2Ms5HsQ5sRQ/2fQ/r+TU3a2MF0sGt/9hSX9qhVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631373;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=c30E7F+O3WhRx03Whzbfaf451LlSRCAw0vb/iAp4jqg=;
	b=Sd9CSZN31/TSQaIpG2gn/hCA85ozjpdbarp/sMXRiFESMlmslD2Xlkr05zObZr6Jac0Y
	 tgYs5MsfOWjHsUccFUDXN5hCDpSJKT776r/z5I67MSLRxbeMBqIbpd1fmOZh4JKiPQAOw
	 0vcvAQhPc1sx+1MkDX8jPku3PG0sMkIFVtywgzh3vBdrhX7fCYO+5G6V30yJR74Lzut6w
	 PsiYav7AEMBpNMZhrwpfwwBkt0fEgBzffZr4oC6c4zBBQJ7Pl38iqhu0qS284FFsMc8TG
	 4oRhC3dYwEX/lmsEhTKiF/6LJl7wOOnUEKoUEVkSJIgWMGKw+3SSFMiszB85mEDWTFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=E5H2xs9J;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6D3606A32D;
	Fri, 18 Dec 2026 22:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA6D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=E5H2xs9J
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net E1EFF415CF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1797631366; bh=c30E7F+O3WhRx03Whzbfaf451LlSRCAw0vb/iAp4jqg=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=E5H2xs9Ja7elYi2Y2c6HGbA9McjY7lG21XAA/zBskEignbQh/ddYfKnWkE+pG6SBL
	 vIGzDdOeBjlcX21fFUnxjBs/0/mmvwlbD6yowZymJqURM5bmEeXw+TAKSifO0Gw1EI
	 8IVtWWs09G/h2VSF26C9JklL7w1v88ihvLHZedJePSqBPSEcmsqk0C9ipcPUI63GG0
	 AI/OSS6eCyHI/8J0N3dFhZhpjVsUt1T4c3++mPcT/MnSt2+XiJEVJTMidbwkIQdaz/
	 x+uzmDo+cnt5Wx572+vq64fCCIXNpyOy0KlZlTUCaVnsyg4MMM3hHmw/gMsv3iZi88
	 LZwgCoI0jjlCw==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id E1EFF415CF;
	Fri, 18 Dec 2026 22:02:45 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Alejandro Colomar <alx+linux-hardening@kernel.org>, Kees Cook
 <kees@kernel.org>
Cc: Willy Tarreau <w@1wt.eu>, Security Officers <security@kernel.org>, James
 Bottomley <James.Bottomley@hansenpartnership.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-hardening@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] docs: security-bugs: ask for a fix up front for
 AI-found bugs
In-Reply-To: <ayWQ7XCQel9z5NpH@devuan>
References: <20261217135322.3660927-1-kees@kernel.org>
 <ayWQ7XCQel9z5NpH@devuan>
Date: Fri, 18 Dec 2026 15:02:45 -0700
Message-ID: <87pkuyxn5m.fsf@trenco.lwn.net>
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

Alejandro Colomar <alx+linux-hardening@kernel.org> writes:

>> I found the line-wrapping hard to read the diff, so here's a trimmed
>> version of "git diff --word-diff":
>
> You may want to try semantic newlines.  They are great at improving
> diffs in documentation.  Jon, have you ever considered using them?  We
> use them in the man-pages, and they're just great.  It makes the source
> code a bit funny to read at first, but when after some time, it reads
> just fine (IMO).

I'm aware of the practice.  The kernel docs, though, are intended to be
entirely readable and usable in their "source" form, so that idea is not
going to go far here.  Even if I could get everybody to maintain their
docs that way, there would be a rebellion on the reader side.

Thanks,

jon
