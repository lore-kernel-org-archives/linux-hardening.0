Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796563402;
	b=T3OQu2M+leTeUv0OUpKDKf276ZP0CCo2qxYM59fDSubAYEEa7MZB6c5vhqwYz44Q/yQK
	 C/35lnSWdfJv2jlOXTgBoO7eEBX/HRYNxUIh1fn/IW7OL9Lg2PHEA59Sp70eDHost3lJV
	 lRr4HMxglE60e8j6u1t6Jurlp3Hk60VRJCB3osEv9MxrPDtDGknpVlBSGjo9g9eGmRjd/
	 kYEKCumg9f6IEWj7mYsCbGhL7pnTDYuJL/C3EwieVPISwnz7m7uEtiI8KUz3LEXNj7qem
	 bGwQFjFCZd6k4TJSvRlsM9UKcUe4JzJOd0b21iBjA4htSsPqAtX51R4Xl1G5nF/jQpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=K7zPeDYuU64iHya4LlR7vMd/BCFnio8qHEpzaXvzGBw=;
	b=PDSp0Afur3LYxv+Scj9Q267PLI+/ufsWNmcixvG+vScHyVU11d9Brjfr73zgXeBmUUvw
	 w4rsr6hXfPJe2sGKd3ZkXjTT1iJT9g7Vo66OGnYwqixZLT3bxqEwqs6pJiALM0VX1lywi
	 TXk5FavzlA+egbW4uSk6l/q1CjBxXgdHiN+Ht3N/aHiww3A3xmMM7t3FDMVQ3GlpAepnI
	 qQ8ET6GU204cauRTXvVNUihMk71dwDfCfa2h3ICiZY0Kz2Z/6fJyy0l/OrlnzWxh5aCQr
	 N4Gd0ZkFcd6oAK88LVEv2HLcKIawfulpSn/zc4hL2X7ZVnkqX8vYtjEcWSdYDKjI77w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+EgKCKm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D51606A337
	for <linux-hardening@vger.kernel.org>; Sun,  6 Dec 2026 13:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D51606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+EgKCKm
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-99f22e15866so1362859241.1
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 05:23:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796563401; cv=none;
        d=google.com; s=arc-20260327;
        b=FCaoSP5mF+fNy/shxE8Le42qASNnsZItQPOdCRQsODwfiMCqkkk/nVTxdk1Q424puX
         BgxrMz4CjI/8MHeew8aVzYPFM+wzjLlmbRmvdEKQeZpcetV/dfsy9ECGHsvfVX9aB/NT
         LHFSg2GTsIzaS/jKpu4BqPYa2NsO1rr1WJvMTu9EzwI1vU2Wwz6aoQ1TbK/s5Y/uf0hN
         r0i9HIoVLsvExj+uhKFPW8ullbqe/5UsUgTss19yXPTLK3y0s5xQvU7pC2RJYcRZuJFU
         f7dhpR292+IMcF396ju9bUqioPeCKB0SdepTuAv5rKEGUHoV418gDPWz0JFCyDzy/NS9
         0YRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=K7zPeDYuU64iHya4LlR7vMd/BCFnio8qHEpzaXvzGBw=;
        fh=WSTlWap/Mn3kh9a5rNIfLc2YmqjU8c/58M9c/L+qp4Q=;
        b=iQLJdS2WC1ndOuCwMNqVpY3TKO5jSc7vaWUjS8RM/g6BcTuqqvIhaNy9uuhoUNc5Wn
         S6BoAQzNSoci4I1Ypgv8Zegosu8cIdeuCBzDoXjpk15zkd7Ntj9hu+VkerioIJALmS/U
         D242ZFYj6KEV4uz9T+KpclNeed9WdIgvD3V7s3NFAZn66C4AOlyr+DPOfho6rptBwIT1
         vWsThXoKV4fkD2bbNfPe1E7i9RMwJDS4lyd7T3A8HXPh/6gnKz978mFfEzp2hCNWojGX
         ZuijyCY2oszikW8ndXqwC04rou+RIP7xU1eWxoOq0eLdPt8oNoGID8qlMn2m5HXKujcf
         B/9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563401; x=1797168201; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K7zPeDYuU64iHya4LlR7vMd/BCFnio8qHEpzaXvzGBw=;
        b=F+EgKCKm6KN9sYxAPgSJimcYA89qFGX4r0gM3kvVgEKTKzpaI/SbYdjmA62OhlO1bs
         e7n8wTIlKe0ZAulNFPO3QwsGBghvYnSo6dLNjbsUFwVOGxuh/k1Rs2GPL7SNBYloRd/4
         xk40gTXvTYIB6O33OzhNUo3J3lXDEBM+3heZ9iYldbqvX9ljU/C1eexOlzz6+8YMl8Dd
         OxRVm6LrE0sGmRr0zw0hh9afURcHch2eLPV4AgkDE8IYj13cK2nVnvVidkhWvzrVxib2
         1KYQ4tZWjFmsRCZgsGfy3234Q7c6wiA4mlh3NtmKuZ2YTY6kagXh7yQFNPOgTw+21qm5
         5ONA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563401; x=1797168201;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7zPeDYuU64iHya4LlR7vMd/BCFnio8qHEpzaXvzGBw=;
        b=1x6hQOCHYPr3JOi/xroog7KrGJiQSlfn36NzLQE/WA7+accw5iwoabBHvAkRKmyV0x
         +RepCMI10H50Vb4gWkC0EKhf18CAwKX7EPs9OL6rUAD4n8wkMQwQ95IJl0jBzG66hJ1T
         IwExthCkxGNy3fTi2ZjPWEO2bLY8jPQDuDVoYfxBHVDuNjXRfxP1dmioPwf5UkeVc9a7
         jr0SaXhgDjmTkB+JQ1eAQ5ECWGvQ3I40rigNTIuEXDx+qS1RCN+QIGuGLc37Ls0QyFkz
         c+lyr6WH/Tesrmhr19z1ornWmYwSrqW2Gp7Ajc1SKCURUQYe0ZctSZtmYwnWX3yM/sk8
         RqDg==
X-Forwarded-Encrypted: i=1; AL+hErH5RFGnI151hzITbAMTfQl9Cz9EioUgmzLAntqmlIVNRUtT5LgVLCHZXj9FDca3S30+2hK5FlUJV48UFlJ3/qI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXmidarCXrKC5DlseQjxXfV928ALSk/DIBJPPTp/t6nPREMwTZ
	7Pd1JUMV5qoe/CxzrtvgIYYliGpJcvewJZHh1iUdlU3216U6sxztgf2HyIo4VMzcBg09Z4U0MVg
	i8GjSTHgfy65suVJRYxqpJaxzo1vU/Fk=
X-Gm-Gg: AZFdTZcfS5LoPVj86ECIFcoS95j+cBx1ocqkDGKRlHjQ/495XQBC+7lumho53ws8BrC
	pcqlZ5FCb/FpzfqVj/TXEMnLvViqO5Qr08YARv8fFlsaakbNOYAERG5z0HxIDFl+a2bG7HQ56zc
	gdcyB24X4n//vfX8g/5V06XktoFtDOvd+rId8fGL8Cnfx4dXvbz+rnxlUdsV1eH8xZ9VtzaMJNW
	IqsgdlB6DhrIOQRorY8ATXy2ZMm2hihPvvcXskindO2U7sO1v5u7hESLFCDhJi9Z1QZ3p2OfLyW
	ZYKhUEJ0EdYokR74dRKzqcsVnWK7UhFn2LVfqGcvsPzgbjYi2FlVJR5QNAd/0oNWy5sKODhTNRS
	B4fZ43GOW2tKlKHC6qmhXiqUKSS2WTvC0eoEyFg==
X-Received: by 2002:a67:e115:0:b0:7a6:b18e:6d24 with SMTP id
 ada2fe7eead31-7daec83bf3amr5361250137.23.1796563401168; Sun, 06 Dec 2026
 05:23:21 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:23:20 -0800
From: Anggara Putra <anggaraputra87.ap@gmail.com>
In-Reply-To: <CALo22m3rhaVB6QMMNT6GPqoyw043xtGt_es6Aor0f2fO-dcdFg@mail.gmail.com>
References: <CALo22m3rhaVB6QMMNT6GPqoyw043xtGt_es6Aor0f2fO-dcdFg@mail.gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 05:23:20 -0800
X-Gm-Features: Aa3M54o4oANOKXnSGT3hT9KSAAtI5mYOso-J_8An44-olgpQAb8-oL9fHNPxgZk
Message-ID: <CALo22m1iSCRw=Jdq6+EWYvcATfE=WjtXCuzFLqUwONY2hn+pcw@mail.gmail.com>
Subject: [PATCH net-next RESEND] rxrpc: Mark binary crypto test vectors as nonstrings
To: netdev@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The FCrypt keys and IVs and the DES test plaintext are binary data.
Their arrays intentionally use every byte. Enabling GCC's
-Wunterminated-string-initialization flags the string literal
initializers because there is no room for a terminating NUL.
Mark the arrays as __nonstring to describe the contents while keeping
the bytes consumed by both tests unchanged.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Link: https://github.com/KSPP/linux/issues/384
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
Both RxRPC KUnit tests passed on x86-64.

 net/rxrpc/tests/rxrpc_kunit.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/rxrpc/tests/rxrpc_kunit.c b/net/rxrpc/tests/rxrpc_kunit.c
index 95fd05a..dcd93e6 100644
--- a/net/rxrpc/tests/rxrpc_kunit.c
+++ b/net/rxrpc/tests/rxrpc_kunit.c
@@ -9,8 +9,8 @@
 #include <kunit/test.h>

 struct fcrypt_pcbc_testvec {
-	u8 key[FCRYPT_BSIZE];
-	u8 iv[FCRYPT_BSIZE];
+	u8 key[FCRYPT_BSIZE] __nonstring;
+	u8 iv[FCRYPT_BSIZE] __nonstring;
 	const u8 *ptext; /* plaintext */
 	const u8 *ctext; /* ciphertext */
 	size_t nblocks; /* length of ptext and ctext in blocks */
@@ -97,7 +97,7 @@ static void test_fcrypt_pcbc(struct kunit *test)
 static void test_des_pcbc(struct kunit *test)
 {
 	/* This was generated from the original pcbc(des) crypto API code. */
-	static const u8 expected_ptext[24] =
+	static const u8 expected_ptext[24] __nonstring =
 		"\xc8\xe2\x3c\xdf\x80\x61\x8a\xad\xa5\x52\xb4\x20"
 		"\x74\x32\x1f\xe4\x2c\x15\x7d\x21\x57\xda\x3f\x31";
 	u8 key[8];
