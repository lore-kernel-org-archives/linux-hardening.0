Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942599;
	b=PXYf29pkT7w7dVKXgWTbRjNQrDsyMyBhUSeqSbQFgq4zugzUg8iFIEYwrY7XQXY/cz6N
	 NeO5nT7Ez43Dq8HLxBqNxeFqVp8T+QZ/tiSk7TiDW0frwV/6ztapE8twXQpNE20EXYiDw
	 gdhkblUdhe2fNYkyv0kN49zmQBPwlz7/PFU1/2sVnljhieoFildu5qVDr4o4SQBNTsB/y
	 paAQfjsVFGsNYHqazJ1+kvQvuTS+x+isiVdyWyMPhAfMNSmL1SaK3DoPPofcMoP0dekLM
	 PErpNDPiR50gtoxnHrC6QRe2jmPGxcv6RxX5uU2TyOCgdfESSfNCPJWJ3+4XmFoo/+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xPC+7vndETRjzCcPMWaGbOmskcoM3UXWQyI3d9ci1Vw=;
	b=lEX8C3LY2gtxyQ/bjbO/GoFMnc2iAdMXqfFqgo7Y1B8XAJZ7Ej0uyMgf3Q6uFsCngg74
	 fkHVdDg46NBJpd/GCW+kiE55dNxa6IjNgWGYcs5cdzGKNmA5KT75tzQNcgLAt9Gn6zWoX
	 PoLX2skyEeLUsKyq4uzPiASnxNj+7f7ewkdnSXTlUjqpEkhIO50wXDxXA2iKJYHX6KEx6
	 3lcotLHgzjtfIxHXiWlxZq6kfOwaeauoTEG6FykHLhFqPZRuGF3Qj1Y3AdbYp0p3NIdB6
	 2TfaFl9nbOhfLrBAqivk/CD6ezuxsSy23oy2SUaZCMNaR8fcFN7rrC77dnVf3R+40iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbA479zU;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7FF606A335
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 08:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E7FF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbA479zU
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04b676219so50950785ad.0
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 00:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942599; x=1796547399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xPC+7vndETRjzCcPMWaGbOmskcoM3UXWQyI3d9ci1Vw=;
        b=KbA479zU9b/kDxUSXI7D+XYPwjf2s0dLbGpTX4tJJNB32nm1hd0lcSuavpODoDBssZ
         i0JRXpwpHAjWkvEpiORoaL2F7FhuPKuhEiS5sY1vr7RnfiPVSYwVAW8lZH5zzNFMyvgj
         +yvKXFv0LvbgPuOqWB/zAjjQGpi48DgR6/goOZA3vNkdzbvXcyb7hQm51u1XT0W4+o9O
         c629J45kCP7Hs1lAD8ksfwxDDfQxtEgHZG5xFOoBMqaRwhKKOPwOu9fdiGxZ5jyj6VHq
         x8j5OPxD6MyOQUuWYm/Ei3go2qIFdimHuBrsitA7bdocx0PX0o9QG4g+6w5G1FDrXi8D
         kaYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942599; x=1796547399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xPC+7vndETRjzCcPMWaGbOmskcoM3UXWQyI3d9ci1Vw=;
        b=vSKHQ5/uYSLrAfxajxH9dtJFCdCPRmKWVwIDL3bpd2o7MLHbG2UEztN1u941I32MkP
         PiOIVSE0uxVKTjk9iJWEbBhAuHvUdOpsDwdBKFsXLQvP/2qoH/0xacMbTBfQiPoysKNW
         jcT0iOh5KNhG+y2Nban04sxJ5VwGLNZ9DYb6jKp3U3Z10NWL77GdrxK1zLhth3v8FKZv
         H5pwKMm+UBQoPzI0x5FVhMheIK5RuadYyCODkKwmxwTzt/++BRZV9GFLQsICxVoKNNMm
         34b7IdYX4FW4jzdYnJOwdsAfh3EY7RjBX4740Bs8CMwROFrldX/N8OZTHlaAvUo9kuM5
         v8kQ==
X-Gm-Message-State: APuU4Z80r2P5ia58DiIZnzNrr7C4D/XymocMFhYBDw6rB9DFXIO6rfXg
	KXYHDcqpLwdqKi//1AtrOwbjpCz1r61+YF48R1fRR16tIYamzRtFCKDr
X-Gm-Gg: AZFdTZdsyO+JuCANb4PULMvEnglChZfUvrqnVpN4pt1K2hTJYrr7MX9ZO6dni5OlJnh
	bl2r6vUxiXQ3uT4xVrCNwsalM5e9YPC+AD3VHyznhpaAFQj8bwEUAS6s6MYPSNcutgpZIcAhom7
	8WayDIvZy6UhLyiiiV6BANW86j5TU2Hp4S4NZIPJHdBZyUSCYEjPp81BdOxRnRdsgJj2I49Fwst
	I6EkK4rgMljQGkuci3Vln1VuoHYMMi6ogsmAFHvMz0duGN/+3UaqSXVsrWLWjEx7F8vVwnGMeqv
	XRNAaIJ9JTrsiTaM0gYt2W2DxqquDPWTpmh2gEhzk0ZHemKt028suGj5vdiL26LuUXTsfZxvFFa
	qizv+pofgIRuBKUAsNuc3wa4IpjBXyiriN3Z97yNc6Xvo6AuGwhxV24XhMjDc4uHV3ARIkyFTwb
	iY3HlAetojP1v5vKTFG+mRB9v5tyJr4esyM7gziJ/TqY7Dcb83XikAv1etkQpuN6t2oC9ZGCkIr
	ZIo83njxj0XjBIYOr3IsKIbQ07sAvlxVPzsIkFkQwyMP8SZVv78/uVre2sPHUavKjqT0DEuYHdZ
	3e09zo/4x2LtUz2tl1QYvlmElFzn0NKlnnLuZc59gUpV2X3KCV7iF7A7y3AOTQp8HaUhOtU9O09
	77Qin6R8ZZtm/7eczN1Do/UGFtnsE3iV+1P9IGyXMLNXyCiAzbnCBRl+BuhH44+c8DXDnJY387t
	JXLfTN
X-Received: by 2002:a17:902:db11:b0:2ef:e13e:779c with SMTP id d9443c01a7336-2f03ef873cfmr315870045ad.6.1795942598696;
        Sun, 29 Nov 2026 00:56:38 -0800 (PST)
Received: from localhost.localdomain ([2601:1c2:4100:453:29cf:2f71:51d4:4a57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2091sm144767735ad.20.2026.11.29.00.56.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 00:56:38 -0800 (PST)
From: Jack Wallner <jackwallner@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: [PATCH 5/8] octeontx2-pf: Use ALIGN() on a DMA address
Date: Sun, 29 Nov 2026 00:56:07 -0800
Message-ID: <20261129085612.22266-6-jackwallner@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129085612.22266-1-jackwallner@gmail.com>
References: <20261129085612.22266-1-jackwallner@gmail.com>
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

PTR_ALIGN() is meant for pointers. cn10k_outb_cptlf_iq_alloc() passes it
a dma_addr_t. That compiles because PTR_ALIGN() casts its argument to
unsigned long and back.

A later patch in this series makes PTR_ALIGN() do pointer arithmetic on
its argument so that the compiler can keep track of the object size,
and documents that the argument has to be a pointer. Use ALIGN() for
this address, which works in the type of its argument.

No functional change: the driver depends on 64BIT, where both macros
give the same value.

Compile tested only.

The change and this changelog were written by an AI coding assistant
(Claude, run in Claude Code) at my direction. See the cover letter for
how it was used and tested.

Signed-off-by: Jack Wallner <jackwallner@gmail.com>
---
 drivers/net/ethernet/marvell/octeontx2/nic/cn10k_ipsec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_ipsec.c b/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_ipsec.c
index 443435608..7ba0f4a28 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_ipsec.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/cn10k_ipsec.c
@@ -248,7 +248,7 @@ static int cn10k_outb_cptlf_iq_alloc(struct otx2_nic *pf)
 
 	/* Align pointers */
 	iq->vaddr = PTR_ALIGN(iq->vaddr, OTX2_ALIGN);
-	iq->dma_addr = PTR_ALIGN(iq->dma_addr, OTX2_ALIGN);
+	iq->dma_addr = ALIGN(iq->dma_addr, OTX2_ALIGN);
 	return 0;
 }
 
-- 
2.43.0

