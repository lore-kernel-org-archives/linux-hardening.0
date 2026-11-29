Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795985274;
	b=5NbFpz/SGOVC27HOUVzWvU06CyQ1l2JRVY6Z6tl42Soog0Xldngkx1HfMKnHgasQzJhc
	 7iSW2mW88PLebT5KeQ4hEYTzQMAQ3jskZu+8zJEpWWvCr4c+xNGKHVXD69xpVhbiPP2c/
	 rL5AF/+PgIrGVoYAsFW/8WT8Ux9LRO8giBu4Zfcnrydw4gJ9BIq9VTMPjoY5Yan0rdwxd
	 K3+ZFHZIX4UIbduACDvTXAXQHjYgEj2bxzo2JFtN2U9MnxtU34AAgJrWuzGnYOs6iC+2a
	 ChG2sKNKPCQ6mHE1DEfDYwOlzECjb1PKoksznU20PX3R6+71aJoKMi92uNM9Tm1HrXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RMQXWsRPmpsE7gFgPXuL1Ql1/yGU055GY56e0Hvfqj0=;
	b=q0LvS6lAoXkk30irGHGD7N6snKITu2gNTSO3wEXU/vdAvSuPNOCwCI+cbf6rUVKxHb+i
	 qvYkekYWjlCs/pCFSE2sEuz0AavmtdwDKjfqt6FJ//6g4svf2r1IROeSdmPn54ePl88e/
	 +2zp8Hz+7iI3sbhK2tIRS4TasqDp8TTbuSJTYpd7EoLc6TekcfvNRTIHrIJLh2xlEw3pm
	 WTCurQYdjH2hy0ImdkhrqUhX+vESME9iu2fCpyChINoOOaUVczzQJ2GA0ueeCGwgzXuIu
	 v80lbYBFyDqvmowHVwYjqQVcq/s5nWulPZ311Gs19QOOASUObZmoBFJAMt91B7ydNQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHDA3we5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0423606A325
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 20:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0423606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHDA3we5
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99ac154431bso1631661241.0
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 12:47:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795985273; cv=none;
        d=google.com; s=arc-20260327;
        b=kuqrGJlaNAduCe5M5tlUcwc2cMnoYzeFLw5Qygxn8CV3tOVBMudBu3iimRzW+NTuGo
         OEFv6gtpdZj696ayygn8fvSCibFXb4AzZWDiBi/0qK9KOWkuTumowwP/wtvR1KILBiEl
         fhWLhXWDWauHQRsVuIUAfo08miImkrJ2XjFevPtvw5ZOIkp2CyvwGstlCdq+q60r7Fq0
         TG+YUKteUjmEmvW0aahwnBQad/Mf1Rh5wkrCJp8IqDXSo6JBZ7GrbZ53NniEKUS1cTP3
         xinW4GD75b9Ol+NmXcVi3UZAhUYUnlhE706MwR7vUr2WGo19yHi6Osrg+P7IMICl63rW
         3xUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RMQXWsRPmpsE7gFgPXuL1Ql1/yGU055GY56e0Hvfqj0=;
        fh=nEDboWpizpVnqagtt1YOVeXJLpA+fE9MQ5DaBjBZggU=;
        b=VBuc8UDjI1h+aEGuCGxa70q0q2gGVUCPGFxq8+/9MeunWIoB44RR9ZPWE9C0cGQWZl
         hXvbhznxyzGi3RG3lc3duGWUGQ8q2WsnadKXenLwps89l7Xe5qBj/AOtlOpAcc5fm4nc
         ePCa+PR0vlPCQALCr7epUxiRNCQaxWgWDTIgTQlCDE6ThpWEtMeKm/rZERwpXl4d0sUr
         SJF3fu54aSgwRGT7n9j8KxDeSkYewJ7EAObI07QG9rK8HH93LRM4NkN5fkQJBrr56J2A
         Wm0Km3mUxn/iOQ5yQp+1cujF6AA01QnEWOYmtkeQIkboVo3a3EcWPRx1jjT9ErLUrn+h
         H2iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795985273; x=1796590073; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RMQXWsRPmpsE7gFgPXuL1Ql1/yGU055GY56e0Hvfqj0=;
        b=GHDA3we56qmUNwiK4W8G3TZ8/29s2u3N/RaW39HZjHqLsiVhpxrcOwpiQe6uwpBNd5
         NwtCP1EsYj9fabAjaaCL9G3U4EJ7xS+RnwdQRXJSLkm8gEFuA7Cr1YGpHKa+3muiLwf9
         145xNLRzxhqRJWkNMMgl1ONJ9G8P2uPS70JK0PYfv7JB8rDUiaSHPNSHgBwrDYxi8cVZ
         QD/wFbV8t2eG3k1gCnzUPn2cIePA5BrgPunMALehPa5lpYRC6NjrzflLjamhbBWAZ4L/
         4qlkZ3qfs7Fg4Yf0ValDVDIHq/prF45hKg9w37ikWnOayEKTsiipycBUiUuCauKR50ex
         sZjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985273; x=1796590073;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RMQXWsRPmpsE7gFgPXuL1Ql1/yGU055GY56e0Hvfqj0=;
        b=VVh9+scxK/cmFDaEXbxtlL4ubYqdwjPHTcQcSczcqCUhK42vjxoIrwcN2QzMuceOIy
         gRrdFicuKd3p++6YMVmvJNfFADZTqD2LjfCTNvuflE8RMYCsiejsWP0b3OwcDr2twdeH
         +aEW7mXVTU0EfBf9lXBRRYDecObTxT1jwlQJPhf5wr7JBLnSB+TaRCO/4a0WCp9Wg7g1
         uKvRgTQ5OBS/zQFYS6VUIKLY3vTViN4nIN3pJuQdx4dSdE34Z3sC11Xh2wnMIgS5BSZ8
         F0s512xX884YiNBHUEs/Jq8dyD4f+9NLWresLOqB6s2tLx4V1YA8jQUPN+rqOJlmrMzz
         /Vww==
X-Forwarded-Encrypted: i=1; AL+hErGQx+UHL05IiRD/PQNXBdBvdQi35OUaBnh/g+AsU1jHoWeMflPZiDEHh0K/Xmscbd5u+fi7MABAmPS2vQCYXSI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8586vjc/1Q49a4U7KATb29oTsBHniju3T6FJe084cbYmXWqaKL
	gfdp2qO43Ybw/kaqmdyybKq2mtnjVfFILzbk4VX5Foou5c68gJR524uW6hSssxVTpnQbqmXWhQp
	FQQowyhcg3qbp0p0p6wrOPY3uOCcvozs=
X-Gm-Gg: AZFdTZfWLzUrP0v6PiovgM2Jw23etH0NB1NTWYe48sohaIKdXOzcqt4uu7nMwaMwmKA
	f1Dpbe+H7AOR4q4fv54mRdlXv5xDRe+JYN0JLhxZDtt8Yv6k/F7t/ELBhjv++BQDmc+mDCvD0Qi
	k9zTWi1kukwpkv3ANSXdirwrE0+TlfdDeZzluUTlqWM1kQjT7A4j/jRpoDiTFSsOSMpk/V5HPIY
	kOqJWfiaX1YmrqpO8dtFn1H3IQv0csgN4J8TF7mk1+LSw/cY5V/fBP2Y+BYWZM0jnPlcO9mx5zs
	+o5w8XshokFyIVZrEITQCgY6A/tAxcdGHRl5/svFqpNaYjbxRRkD1h8g2eFddJ4cUDO7HpiOgWG
	9mvn7Pf0TxUegvBfEDWphiveqzArfGUbZzi2isKaZSQ6i8cL1N5mlDS8oI7pGTa0MQSdd+gHa+U
	6w84tVurhv/DtEVZN8Lk5I8DDYnOQDaOAZmt/SoB/NcSP1odz/BBXpTBiMPqfPvXOFJ6bQIPNFY
	gsD5PWWWiGaE1N0W++m+dvcF2dkaQ==
X-Received: by 2002:a05:6122:3d11:b0:5c9:a60b:e5d6 with SMTP id
 71dfb90a1353d-5ee8af30e79mr19443244e0c.16.1795985272473; Sun, 29 Nov 2026
 12:47:52 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129085612.22266-1-jackwallner@gmail.com> <20261129085612.22266-8-jackwallner@gmail.com>
 <20261129173816.1e27aa56@pumpkin>
In-Reply-To: <20261129173816.1e27aa56@pumpkin>
From: Jack Wallner <jackwallner@gmail.com>
Date: Sun, 29 Nov 2026 12:47:41 -0800
X-Gm-Features: Aa3M54ooj8u2QubHtcfqvsHHRHPxQtyHaONJFyRElL3X3osHf2Xgij7ZQIB-0xw
Message-ID: <CAPtfcKhoDEWA=xXQEQEkPJY3Fo-bfy6La0TD8NC9Rhs4k3ZNtQ@mail.gmail.com>
Subject: Re: [PATCH 7/8] vdso/align: Preserve object size through PTR_ALIGN()
To: David Laight <david.laight.linux@gmail.com>
Cc: Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Andy Lutomirski <luto@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Content-Type: text/plain; charset="UTF-8"

Hi David,

On Sun, 29 Nov 2026 17:38:16 +0000 David Laight wrote:
> scripts/bloat-o-meter will tell you exactly where the changes are.
> It might be that the code is actually larger in a few places.

You're right, it is. I rebuilt every C file that calls PTR_ALIGN() for
the seven compiler and architecture pairs in the changelog (allmodconfig
with KASAN, UBSAN and KCOV off), once on the base tree and once with the
series applied, and compared each object. Function text, leaving out the
new test:

  x86-64 GCC     +1394 bytes  (+0.07%)
  i386 GCC        +980 bytes  (+0.05%)
  x86-64 Clang    +758 bytes  (+0.04%)
  arm64 Clang     +536 bytes  (+0.02%)
  powerpc Clang  +1524 bytes  (+0.06%)
  arm Clang      +7860 bytes  (+0.38%)
  riscv Clang    +7496 bytes  (+0.39%)

Every architecture gets 12 to 18 new __fortify_panic() call sites (153
to 166 on x86-64 GCC). Those are the checks the patch is meant to
enable, and on x86, arm64 and powerpc the functions that gained one
account for most of the growth; ovpn_aead_decrypt() gains two, for
example. The two largest growths on x86-64 GCC have no new check,
though: ath12k_dp_reoq_lut_setup() grows by 416 bytes and ismt_access()
by 256.

On 32-bit arm and riscv the checks are a small part of it. There the
growth is spread over hundreds of functions (834 grow on arm, 351 on
riscv), and on arm 7360 of the 7860 bytes are in functions that gained
no check; gf128mul_lle() is the largest, at 184 bytes. So the changelog
is wrong to put the growth down to the object size. I don't know the
cause yet and will find out before v2.

> How did that happen?
> Why isn't it just ((x) & ~((a) - 1))

It is older than this series. ed067d4a859f ("linux/kernel.h: Add
ALIGN_DOWN macro", 2017) replaced three local versions, the metag one
being the mask form, and kept the udl form, ALIGN(x - (a - 1), a).

The mask form would need a cast to typeof(x), or an unsigned 32-bit a
clears the top half of a 64-bit x:

        ((x) & ~((typeof(x))(a) - 1))

I'd rather keep that out of this series, but I can send it as a
separate patch if you think it is worth doing.

> Too long.

Cut down to:

/*
 * Add the padding to @p instead of casting an integer back to a pointer,
 * so the compiler still knows the size of the object @p points into.
 * Use ALIGN() for integers.
 */

> Doesn't belong here at all.

Dropped. That reasoning stays in the changelog only.

Both will be in v2.

Thanks,
Jack
