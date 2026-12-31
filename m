Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721185;
	b=fVuckO4dFFhA+njQILJLpql/7aGpNgsmN8IKbLvOYk2O7EfgPEetLy7K+J8f5JXVuyTm
	 lD23JzBIh9zIwnof/hodLnXR8bkmEQNX8GXZoCl6KXte2KjIN4KtL3qw51YbDH6EDCQjb
	 vmxAPQKK7brl82RdKdZFeudhPGQIOVnDag6OT39pkjwRNBIVwb8gm2N572liBfZ2Y/C0c
	 9ZnEAGbwqolKXCxvJ5Xe9tIpVXzZLczsDvqpvc3+ZUu5MpTKQ+KvyndPmnKURxTZ/VPhc
	 JlPD2FwQiH79Zx4kVqPvokOu4KLRX3MeqN17aHe+CY35yA1E4EAB9jXyQZvHEhb/8PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZ8zXiRTsakv5nF/l4a+Q2Ima9JX8Cdbds6TkLFhJDM=;
	b=zRrrmg+A1bn5WxkwOMn4uQw6qMf0ejfnFN//dkUrRopjCwQnF8mVf3E7hcp0Fx+ARZjg
	 ojykBrGb6inuo/PJECdm+yJFRcMOlPn8zR5lM27LeV4PoG+sqQPaOuxJKjs13Ja4dRkhI
	 qoX+Gei4orbLTjUNtCszHicKppGlIXvqMDzPtMKooN2hBTzIG07wYDRcNh2pIsAd3L5/0
	 HdHfixBiomQJICrj/KQUIUV1KH6Sj+iEzekM3noNME9VB35JSPijsQ6XQ7cAwS8rmOx+f
	 rbXsmAZLDzjZJU0HVATKtBONsZYvCud+DJP+JwOUud3ipi+cn6WuIMJdCnvqsLS4tUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o52xEcox;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34DD606A31F
	for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 12:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o52xEcox
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso8688954a12.3
        for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 04:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721183; x=1799325983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ8zXiRTsakv5nF/l4a+Q2Ima9JX8Cdbds6TkLFhJDM=;
        b=o52xEcoxJZ4PmpfVsIYWbeHhYwiDbeq7rL5DFvwsuMGmCkynkun/DQKrtKgcs0dXfo
         iIT9uODYW8iKtHRxHsky2EPhSTCYrjHQ7qLa/0RL3p1p3A9qahKXyCiqEbky7VL1Mx5v
         QoWM16iA+aI4sbER9gl2mwVY3PlbGVivi2psRueKozJ+8X90kfEJHAFW7PikBEeSYoM2
         KtFPv9goEA8lH32SY+pVkyuRj9gHbdZhrjibE/9h1sTsOZyNlq6p54M5NlA1JC41g8p3
         coqssFgsN7OWySsX82ywhkjZl9hft67UAZ7HuNEeOddQpmEKnnQveG/3Ppwb5/oe2d1E
         5fMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721183; x=1799325983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZ8zXiRTsakv5nF/l4a+Q2Ima9JX8Cdbds6TkLFhJDM=;
        b=OrFGUv9Y5s6ZcMVQNnQYy91zGpx4lFba3qUyt6tEe8XjdbBXt46T6LTecswP9tDcPQ
         MkgqM0TMA8iruhDaku61ZHO4Z6OEGrTcNOMsck+kCAuPxcG1rWX11jP/AI4BhIFCVGKN
         Ebn4thdf4bYps1nwo9QmoniyQksPpIkWqUiCbd8ohyQY0ftOITRPnWhOWTxs6r0QcYqE
         T8p7eHRsDThK0zfHliPVj7n4H39LXrAmG6DVnU9XKseWro8W1C0Yq6iz9t89TvjbDlVi
         857eArFHd0pzx8RxEggR+yuZ0rqWg2GFv8Zf1MkM328qKyP5e4N/uD+aoCOQdJq0FlGl
         0G7A==
X-Forwarded-Encrypted: i=1; AL+hErGRONmIr+k08ob8ZveyrjabqwkQspJjrTMeCTbEK6pBrGhqUthUiUPY4zljxcjicZg9Ht5YxIxnXMgB7jNkP9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBnYsHJAMpwJt8azI9ixjPREmfljmvjMbCww9l1gyE9I3OCmHW
	Sgbtbnhr74UH2yWRDHNZ5sauQXu2P0gDSqaHLuQQ+Mty4W3z59A9o5kh
X-Gm-Gg: AZFdTZfZAEAlBi1FKWRBFrodltSrstlLLm+mBwW7W7YJuWRqr5Kdw3Jl3kToQ3Nu2xD
	Cd+g5JoHY8vdZIpvq7uH4plrPZsFLGrtQfp3JN/l4TrO2bAaXL5BxGAb+GPXorU9V+NhI5uv+18
	doguX/55AJIE0c0Q7xd4nQJZKnO61FJXGd+EbItKBn0Wp1+FVC1jTbdHAC4UiBAh9b8L/HMWvsy
	HHk1IPOsO0BavcBVe4xINflTYh+tG4GH690KSonXsFW3PhrooZGIwIvGIBMro+4uxYUD+p5GZwv
	XBhh/SKXpuVKJhDxIC1jEWHAo+0WRYS/hXT6OGU3uNqBElwX5FtKGiu8rNoNF4dclxtJEGc2iNP
	I/5EsDOH9BHKjgsMBrseHOjfqjiSnAohF2ekpEStHHOqr6DovWylp389mxpWFDV/cT4xwacu1ZN
	yYEaUSIf2bMjdwdhk4JDYqdz2hu/UazkgHwzF/D08IMT/eq0MpKof0AodH7fstCBKnThKjZw508
	9BhC6INsb0PyUTpCSLt2Fn3yq51glHW80i7Z5LJOF19HMU32zzgP+7wXpHm5O2npObkO3Bb4Mwp
	qtsOteeL6B4KxuzvevyZ2euIoFMlt6BFkq/n3kSIKyYuFyE75fFBJ62/+rGp0RT2Ez7QdhpUQhM
	qudvrtskD6F5koaVjPCxk8llKEOd1MhsMpirYYQ==
X-Received: by 2002:a17:907:d643:b0:c50:52b4:eb04 with SMTP id a640c23a62f3a-c59ea7f87bfmr1875668066b.16.1798721183235;
        Thu, 31 Dec 2026 04:46:23 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:22 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/8] alpha: fix strncat() termination at quadword boundaries on EV67
Date: Thu, 31 Dec 2026 13:45:23 +0100
Message-ID: <20261231124614.1639465-2-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When strncat() exhausts the count at the last byte of a quadword,
it must clear the first byte of the next quadword.  __stxncpy returns
an address in $16 that still has the low bits of the append pointer.
Unlike stq_u, stb uses those bits, so storing at 8($16) can leave the
result unterminated and clear a later byte instead.

For example, appending one byte to "abc" at offset four in a
quadword puts the appended byte at offset seven. The byte store
then lands seven bytes past the intended terminator.

Clear the low three address bits before the byte store. Use one of
the existing nop slots, keeping the code size and the other paths
unchanged.

The source need not be truncated.  Appending "d" with a count of one
uses the whole count even though the source fits. I know of no
production caller in the tree that triggers this on EV67.

A new string_kunit test, added separately, fails without this fix and
passes with it on a DP264 EV67 kernel under QEMU. On an AlphaServer
ES40, a userspace harness running the kernel code went from 57,344
mismatches to none in 788,480 strncat() checks.

OpenAI Codex assisted with the diagnosis and testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/ev67-strncat.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/alpha/lib/ev67-strncat.S b/arch/alpha/lib/ev67-strncat.S
index 8f313233e3a7..6c52d2a66ab6 100644
--- a/arch/alpha/lib/ev67-strncat.S
+++ b/arch/alpha/lib/ev67-strncat.S
@@ -81,9 +81,9 @@ $found:	cttz	$2, $3		# U0 :
 	ret			# L0 :
 
 1:	/* Here we must clear the first byte of the next DST word */
+	andnot	$16, 7, $16	# E : __stxncpy can leave $16 unaligned
 	stb	$31, 8($16)	# L :
 	nop			# E :
-	nop			# E :
 	ret			# L0 :
 
 $zerocount:
