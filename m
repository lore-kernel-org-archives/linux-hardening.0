Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796563361;
	b=2eNm5U4RHvZHN5p9hPoy+oDxeaCquyYmAsiExVH0++ltZOWLmS6b64M3sdpiXzglm+j8
	 Lqe7Bpg5CBEhEoCZWWAT6tuK8LAaeE729OQ1FtvcnNvpT4Gh5+BuZ8wOOvzhpHu9iO4j9
	 KtuyExeCvhKyzNAnX5Q1VQQiPK8dkHSGWvAgITBKnu+n0upU5yj9DULDEb871TpksAX69
	 cYPhWsEmJpcqaBKLMYxip2NxTzEkfInBGhYzup6N/raS4D9aJYVM9mrDJOOv/08sS1PFp
	 P8MX50izF4hWODyc+gmnvM245DsnXfSdBxQmkaFadmzZSa7PZs3texoxmFbfxD6fudQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=QvVEMxhNQwWf/37NxQ5rKR2NjKSIVhhZHZp/Qpbh+58=;
	b=JBiolIJldLYjV58L8iV4r13Chfd9arbI/QIxZ1JXCtAQgQVY9WWXvKRKd+kKmnwR1Ik0
	 isSBtmPaeN95jXBiJmAepvy2vXH5SnUWJD26/V3Srjl7GdLR3AMfDMefXPehFiEXexHGp
	 wEtrC0PAEUdzhC6rpmpKr4z01pfNNIZZzueQYhncNoUNwFmLJcsY0p9B/wyQoJ2Jj4Pz5
	 vxTUCIZiqRF766dsjWP+4x8AMwCoMBPd5RVISStviO7LuXf36oAaD5FAr3IRgajLBnqy+
	 DGJKTEgQv3N7Slv9YGdySNkwtZcUuyOzx0ejrulCt5xCC6Q4VOYS5M9ZGZYICnuw7mA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJru8N+8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371C6606A31F
	for <linux-hardening@vger.kernel.org>; Sun,  6 Dec 2026 13:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 371C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJru8N+8
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7db1bb9523aso49653137.0
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 05:22:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796563359; cv=none;
        d=google.com; s=arc-20260327;
        b=KlG1zrXzG3Z1myrEduU2qsNWxL1uCvRRZ6z390Pk62I9EVUu1UzXdJ4fFRjFd+APoN
         Qn5K5p9fkZhHi//21ss8F+AgaUKcGrzuz3saBbylO+UfZnDPhIFwFml4a+vL7jMLwQlD
         YFkBTb6QaphaXDgou3Vj9A+YdBxAhtx03Mfcg2PrA1q6a8wTcUls9LdEDNkNI9G++NkA
         5y2d0NREl7Z+5InNEUVFaJQ9Rb3sW56XNo5iwMEE15VKIhI/uJ5y58SODgwuTUMdqlOg
         dkoXtRifpJhwxS0j2cRpYr8pxxxygfpgJcBSQy6Q0zbOF2alRIrDkSqqIrCkCFCZ1Ziz
         mBXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=QvVEMxhNQwWf/37NxQ5rKR2NjKSIVhhZHZp/Qpbh+58=;
        fh=bdcBZ2BCj3HEY2fz7ukvJMcCc94KVY6SiweOqas05wM=;
        b=TXYpQaZz3FuGGmmkRLfl7I92Rb8ln+qXZtDJbWaeenoLlIuAZq4Yp07wHquXSV/Dmu
         ShmuzySoEF3s82m5ZTO617dVqo3Ve4x/wj9jFSEfq//khSUzVdvB9xKAFTlBhUGpRd77
         YLOu90mCt0WkfhecBq5eCKo3smQ2gQqC2dKir8Oiz5QGsHD2xtvRMUAh9v3wolzJZ2Se
         YR9/Tv0ar7DBX1sEjMun1gI/dFU0hKBbE8XrxszhhSl5IHRXO3u4y1AH6SN31IfCmIkQ
         yHJunxo66bHW4BcDl2AJ0nxGh356nyG2jTXBuIdYH2lHOhaaLKZODTd6d1f/ffmyIQ4/
         wxVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563359; x=1797168159; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QvVEMxhNQwWf/37NxQ5rKR2NjKSIVhhZHZp/Qpbh+58=;
        b=sJru8N+8qoFVRXdJUmW0Z4NEH/Mofjhx2rgOvdPMZVaPHImQHPiJQhWL8aArAyDKYv
         ylvQ2hiBpHbbUNoHN3qB8ntNG2z+6ZQIb+xcn3b2T1DUqsKrcBdihv9Nn1m29IAn3E7P
         otqHq7sFRbw0EMswK5TeWR5rKKl1l8cKA30X+YtjQPbYV4G8rbV0KvFA+34Wpu+P9CNU
         Bbnyf1ny7jgPOZd7HNPq81bUXcwkVBefOC0lf8KgRCv76srdeGt3nrcF/eXbgXC44eYh
         esdmH9Oguhu78czCA/KC8zSnvDc/mzbQxHYFdI7URrUmehk5bpvxQXkKpEisOy5hw/i+
         TYLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563359; x=1797168159;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QvVEMxhNQwWf/37NxQ5rKR2NjKSIVhhZHZp/Qpbh+58=;
        b=QExq9xG5Q4TB864LUs12QkfGpoITChdtPNgKoa//jV7pIeRd8b4uQaLPIRvtapy+yl
         Ujkp102msBD/S5XGZtNTMEOOt8BCHzLN1ioPdJQqnosAxPdG+sOgBbemgfF1YIK9L+2i
         d/KbOdg7yL2+6fpMrvc7cXYAtPn0Ka36PU0zbI+R7dM1j7VOtQDKAJ0OrF87Ap38nzs3
         AgnbnnbgZa9Zc6x/ZZkxp6Vn1sgELtz4RCKA0u9896ly3Yg2t/87emyKlGiM04M+0c1b
         KC09lXVzcdNbc0tfoHHosjOqDBtp4PLwvrPeJWrUbh7NXyFA8tYmvvL5FkGki0lnBCK3
         C23g==
X-Forwarded-Encrypted: i=1; AL+hErHRYcg8dm4fa+0jrLC3k89wZCZWNiJmyZtR80UwzZdKywnpAjI3HmEtARDi2Um9cIeU0B2u0rxXOD53wUZh2CY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3pOUCBiPeJzmrJiYfijyWShDsVUpEolToBMYhprzHBGdLg2Jt
	AIpCPt/Ut/9+iNirUNqUsCu/+N8o6OWCIPPBErhJXuJWwWGDh6Cr3ESsry0L1ftb8lNxhJyW1eF
	f3T5HO61IUx2K7C5J/WQ/b5cJQonPuYM3wbCaAjQ=
X-Gm-Gg: AZFdTZe+05dUuw1hTVOQ8auaoE/mN84yMPS/IhzILxTbjt1YkBky47wxxLy5qgk2GAP
	Cls3Y5hseV1MtAT/htQkSkbPqJ/AzZI7WHJHEvr9yUE+XTRUhRisapbFEK9w6K3fUk8k86/xaE2
	VbiMMh39ItMY47rPcqIbwOgCeD4HEj7zOATepo5tRmzHH6TFt4ThpYXhuadtpJzDX7cVKf1cXsR
	mstC1qJMAzG/6w+sCtwVPaVQ5mRu3bOlMAyqeKZ8dqg3KEZtF8dATF03tnU4kITSzsW69SjwoD1
	scn9bUJKx0owsxpEeFfz8rOTtbI8D0WmSYxYQQkw2gBsCJwS2tixoxLvRBnEsdoIYxOsqU3v7/N
	vfdeELMhMP7Qyw554Hj7IpLKYTQH9+hH817GtaQ==
X-Received: by 2002:a05:6102:1484:b0:7cb:bb7b:77e4 with SMTP id
 ada2fe7eead31-7daec72fd29mr4900835137.3.1796563359139; Sun, 06 Dec 2026
 05:22:39 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:22:38 -0800
From: Anggara Putra <anggaraputra87.ap@gmail.com>
In-Reply-To: <CALo22m1gHimbHb+-cf+C3ZfMszTssCNwAOfZpq-buE_w8tNeYw@mail.gmail.com>
References: <CALo22m1gHimbHb+-cf+C3ZfMszTssCNwAOfZpq-buE_w8tNeYw@mail.gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 05:22:38 -0800
X-Gm-Features: Aa3M54qxMP0kdjm6BbVD78Wh3ZDspFTbY_N78ultwkfYveBfAx0tBPzYdPgrfDI
Message-ID: <CALo22m2RcSLLg7iB6F_07SdgGZ10uuXSL_pGKs1crM3VMEW+MA@mail.gmail.com>
Subject: [PATCH net-next v2 RESEND] net: tcp: Mark TCP-AO key derivation
 labels as nonstrings
To: netdev@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The IPv4 and IPv6 TCP-AO key derivation inputs each contain the
six-byte RFC 5926 label. The protocol uses all six bytes and does
not include a terminating NUL.

The kernel build currently suppresses GCC's
-Wunterminated-string-initialization warning. Enabling it flags both
label initializers. Mark the fields as __nonstring to document their
fixed width and avoid those warnings when the check is enabled.
The existing inputs are correct and their bytes do not change.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Link: https://github.com/KSPP/linux/issues/382
Link: https://github.com/KSPP/linux/issues/383
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
v2: Explain the opt-in warning and drop the Fixes tag.
    Shorten diff hunk headings to avoid line wrapping in transit.
Previous posting: https://patchwork.kernel.org/patch/15051434/

The IPv4 and IPv6 TCP-AO objects matched their pre-patch x86-64 builds
byte for byte. The connect, self-connect and key-management kselftests
passed for both address families in QEMU.

 net/ipv4/tcp_ao.c | 2 +-
 net/ipv6/tcp_ao.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_ao.c b/net/ipv4/tcp_ao.c
index 857b868..ecf397f 100644
--- a/net/ipv4/tcp_ao.c
+++ b/net/ipv4/tcp_ao.c
@@ -445,7 +445,7 @@ tcp_v4_ao_calc_key
 	/* See RFC5926 3.1.1 */
 	struct kdf_input_block {
 		u8                      counter;
-		u8                      label[6];
+		u8			label[6] __nonstring;
 		struct tcp4_ao_context	ctx;
 		__be16                  outlen;
 	} __packed input = {
diff --git a/net/ipv6/tcp_ao.c b/net/ipv6/tcp_ao.c
index 01a8472..e448ea3 100644
--- a/net/ipv6/tcp_ao.c
+++ b/net/ipv6/tcp_ao.c
@@ -20,7 +20,7 @@ tcp_v6_ao_calc_key
 {
 	struct kdf_input_block {
 		u8			counter;
-		u8			label[6];
+		u8			label[6] __nonstring;
 		struct tcp6_ao_context	ctx;
 		__be16			outlen;
 	} __packed input = {

base-commit: c1165beb053a652299b1503b2dd7674ced0b1596
