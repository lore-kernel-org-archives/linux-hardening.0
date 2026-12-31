Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721190;
	b=gwvKTmUwr3NQr5THTPToKQiFZKvvxIe/+R+8cO6nD/7bvHYyBYHTNYPeY4y8BIlQUko9
	 iLtbZwOMi7frbdycHC7szz+oHbdM3AJUSC1tr7z67tsAp1j0GAgM/SwrcPttxe7PIcjnG
	 Xo1pcVIunQO9hYT1SxhFxB4H5BTg7J1G1zMhwl6aTJZK5bMObCRJAjq1ibwKds6onqmjI
	 9Ng8jucA8fSRo8Fflfy1EC2oa2ZqLc8SYQFCEQUKGq6UYcFVrn87xkBEILmhdOZKLFX05
	 lxzILo2nVshIZz36VFBDKZj2FSUKRNRJXBEwghlJGDXqFy2fGY0Muh+zgQOnBsIbTrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ADzP5nWnQ3Dlr80AcAK9VguaHC7fqdI5PTsyhLYuZUk=;
	b=jmxZyS6dNXai353tt/fzNomFlxLR2hUx64nF7ucNXZfC/aX2jKRflM2DinwyZ9mOMUot
	 DYaZLYd/Hl+V1lwwqZSNqls74ZIfvLH4QMTRqB3bVvj0azDCYgMOY33IcoaljvWpxmklh
	 PxRy+e4XZobEQfWdJArGOiyOnVnpoiNqW7h7dKjf8fXkIQN1UPcgoF8vaUpbLsy4M0RKS
	 UAvxRQqzZO2R7VRswlquqG8c+WWnG6Y5XLUpvfJv8dWWI9/hYEaCXnEvZKW7dsbU+nZmm
	 S/fV1XN3icD5tv8lX1dhZHjRJLo9UsA5rJd4GCiYGVTtYS3lpaf/SFxgwHZA8NTdnpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NGeyuvEa;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2EC606A68A
	for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 12:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C2EC606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NGeyuvEa
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c59da68672dso1286345866b.3
        for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 04:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721189; x=1799325989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ADzP5nWnQ3Dlr80AcAK9VguaHC7fqdI5PTsyhLYuZUk=;
        b=NGeyuvEaNA91icFx4KtPSMsf9sJqBNWNxDbKnIs3kX8AZ6w1HV7yoVmgVR78KXRjqL
         /MA5LPebg1twXG0Wk8FeHM20/ECkKRLhVNOVRZJzQ1gV4SGmuvk45iWzl1k7Mbcjr6oB
         IKXY3E5oaTnt265uef35fgZ4W/qs0/496Rfe8X7HGYCceyrdX2CzM+9H6bzNnKbsyTuz
         NiBhTzDxYDxhkcObwbl0lNhumcbMCtUQyqLw45epTuMCOMnEcVD7+A1+SM0MTOkl5BOj
         +wA6JoDewcinb88dEdCYxqbYfHoOkAu7j0S0L9g0rbC4BEBOmtNaGQLfTVC2ZHS2m0fH
         FiHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721189; x=1799325989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ADzP5nWnQ3Dlr80AcAK9VguaHC7fqdI5PTsyhLYuZUk=;
        b=pbBDS5n+DhBdIJQvV8KS7/YQUPoGXxUlrERZLFy8pdPzB1GVdYQMZOFehha08CcYc5
         IArefLIJR+w+SI2kr9vd8HQKlIBK9OIvAFn0ApZAAtd5NSdDHyPqWMGB7xiD6z6QVJL4
         +eAtJqOE/KSXgoPazgnNExBlknH0xUvxpMREWJWD39GHpc3e3DuwawFmvMEB2PFoKjD2
         GatqMnYwFHPn3S15jMnkQ4aOC8Xmg2x3NjHMfo9XwozKt0ss0LJmW+B+zIhzpYPHlxXN
         NWEdq01650umbWo1+82OZRsWvLJ7usGxVlynt6P/sGlbtNii2p1exXU6gy2PDqvQBxza
         4jzA==
X-Forwarded-Encrypted: i=1; AL+hErG9iWAvUXC03hva66VPDFDqIjUMzcG1gh4jcD4/iBN7K0zvAVfcLGeRkcod6RhtYnQ9nKbdUcolks+qubsgm1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuRKpkQtVIoecOZ8VIJVrY5whswKjAPsQbDvKKHf4oALA0mIE/
	XDPv3uMjjSRleJ7b6hQIPvmpSb8aPFUY765FTmMGCOPsd069/aXbL9t6
X-Gm-Gg: AZFdTZdPiKuszcXvubfOtCN7CW+fa/ooV8nqp7n82xrCNIfMq57iB1d0AoEfOTLu39y
	btKzAtkijmgulDC073HvzfrNZeAA46V8STVgTkOJoWKGc44pXpGu7NNaTm8/i2mqxSa3GRuNQc+
	tnxQ4VDwaUwlLD9DgVcNG5Z3b+VZjYYrRILaf3tlwN/xSEndg0Vce8m2hL0LFl3izBqn3b1zzqe
	2R3WWDueDYjpeuB53+22vzGn6HzgeYEiF4Uau9c7GTSLSqiewJpDkxURMHTgoM1KidSeg4IdV3g
	IqPgUs7FSVMVFGng1QY0kSNgYUT7HALMMf8eeDb/Hh/h6TGDsl7WSzhE45KS5iDIMHkdvLfbow5
	ETX+Sq/1C4LSAqMo16wDlVWCrvowqnyahqtO6ggXnp7QGpWdD2p8JfIqdJ90aoXpDEaO0ost2oO
	M2WP9rE9ZZP3uE+5PtWlFZ0N/G8ntnDm1KMtXxBMcOS0yiOT+Q5z7b3vm7KEko8PaVg97h9xrhO
	B+WCkvtjc5cKbTc558uTQQR7Ahlfx8BV3NqxzZyT/ediPNBVbfLAYcazjtGbrtNnqNo1DjCrfFR
	8RdYp0Nnv71Urk5csK+f2E/bt+zfqp10wCxzpHjH/8ZnbrvMmIyU9nKU4BjpLdnlzu2dpcUgTL0
	59h4ixqkEJIQwgsXK
X-Received: by 2002:a17:907:2d2a:b0:c55:47e4:686f with SMTP id a640c23a62f3a-c59ea7f87edmr1757327366b.12.1798721188874;
        Thu, 31 Dec 2026 04:46:28 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:28 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 6/8] alpha: fix unaligned clears in EV6 __clear_user()
Date: Thu, 31 Dec 2026 13:45:28 +0100
Message-ID: <20261231124614.1639465-7-linmag7@gmail.com>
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

When the destination is unaligned, the first masked store clears
the rest of the first quadword. Adding eight to the original
pointer leaves its low bits set. The unaligned quadword stores
ignore those bits, but the final byte stores use them.

For example, clearing eight bytes starting one byte into a quadword
should clear seven bytes in the first quadword and one in the next.
The byte loop skips that last byte and clears the following one
instead. If these stores run into an unmapped page, a read can
return a short count even though the whole buffer is valid.

Reads from /dev/zero reproduced the misplaced clear on an ES40 and
under QEMU. Under QEMU, 516 of 1,600 valid reads near a page
boundary returned short counts before the fix and none afterwards.

Compute the base of the first quadword in $2 in place of the unused
tail count. Advance from that base after preparing the masked
store. Short clears that fit within the first partial quadword
still enter the byte loop with the original pointer.

On both systems a user-space test checked the return value, the
cleared bytes and their surroundings at all 64 offsets within a
cache line. Mismatches fell from 56,280 to zero in 72,768 calls.

OpenAI Codex found the problem and assisted with the patch and
testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/ev6-clear_user.S | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/arch/alpha/lib/ev6-clear_user.S b/arch/alpha/lib/ev6-clear_user.S
index 35f8f8b58055..85a6fe038462 100644
--- a/arch/alpha/lib/ev6-clear_user.S
+++ b/arch/alpha/lib/ev6-clear_user.S
@@ -54,9 +54,7 @@ __clear_user:
 	beq	$0, $zerolength # U  .. .. ..	:  U L U L
 
 	addq	$0, $4, $1	# .. .. .. E	: bias counter
-	and	$1, 7, $2	# .. .. E  ..	: number of misaligned bytes in tail
-# Note - we never actually use $2, so this is a moot computation
-# and we can rewrite this later...
+	bic	$16, 7, $2	# .. .. E  ..	: base of first quadword
 	srl	$1, 3, $1	# .. E  .. ..	: number of quadwords to clear
 	beq	$4, $headalign	# U  .. .. ..	: U L U L
 
@@ -67,7 +65,7 @@ __clear_user:
 	EX( ldq_u $5, 0($16) )	# .. .. .. L	: load dst word to mask back in
 	beq	$1, $onebyte	# .. .. U  ..	: sub-word store?
 	mskql	$5, $16, $5	# .. U  .. ..	: take care of misaligned head
-	addq	$16, 8, $16	# E  .. .. .. 	: L U U L
+	addq	$2, 8, $16	# E  .. .. ..	: next aligned quadword
 
 	EX( stq_u $5, -8($16) )	# .. .. .. L	:
 	subq	$1, 1, $1	# .. .. E  ..	:
@@ -79,7 +77,6 @@ __clear_user:
  * (The .align directive ought to be a moot point)
  * values upon initial entry to the loop
  * $1 is number of quadwords to clear (zero is a valid value)
- * $2 is number of trailing bytes (0..7) ($2 never used...)
  * $16 is known to be aligned 0mod8
  */
 $headalign:
