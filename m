Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796283453;
	b=M1eXfW+GNzLCIMZZ82UGTk81L/N38tuXfq+0O+ik578HFtt35+gkyNzg3GApPsIBoK4I
	 3Ug4175MEVFnHiTSThqRxXtFQ4tLRPjMEBwU1HHJ3vXrn1WlODhwUV0/0wnKnqOCgisK1
	 MY1fbX+R7B36TdoI6lWmKjmm/lktjqMyflfaYb24h7F6tK0UBl6Y4OshbSbui4W5+6QDI
	 SaqFt8ExixS4hqZ8qIHCV2iVfiop0SCcq/IBobFVcRpRJ+9lCF+VeOEx9aBzS5nZcQ+R0
	 ugIf9kK8Re6vaDm5LEoPb7qEfUGQIk3orCO0qGenktvxB87Kt6N+BVXbUfIeVTIMuDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=31YluVxX2svW7Q+TpYP1wd5H9le25upgurYN0HupRIM=;
	b=wjUQRWCo+bWGK7TRpFFTseI2QT4hr7n62Je3844Km56JiPqFxRVqjhUrRB2htZPJVBnh
	 DGPCDvjXVpLh3GyskUmjtrQP2aAIYEy9EgpVm2kDz6zAmRywzZX7+Yrs7yF15kk9qR++e
	 bhtIzpZ3B1Rr3SbPYc0YoEqQtvOs2rnBKo84+OYINKjcl/sTEimhKT/6064Q0/Q+QtCc3
	 psCgWs3qUcE/LChcHnWncsF6jv2aFX5I9Lk9/ryzeytacuAPc6S2fIfsQLFWiyZCncTIn
	 Qu/Dm7FxgXRwMcEpUgj3nOOHC3+mbxpR8OgL1bH101JS877RZVzY5Bi5ojNtjGprfGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=medios.digiscrypt.com;
	spf=pass smtp.mailfrom=medios.digiscrypt.com;
	dkim=pass header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=q1+t6Z+r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D0B606A322
	for <linux-hardening@vger.kernel.org>; Thu,  3 Dec 2026 07:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D0B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=q1+t6Z+r
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c523e545e45so224775266b.2
        for <linux-hardening@vger.kernel.org>; Wed, 02 Dec 2026 23:37:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796283452; cv=none;
        d=google.com; s=arc-20260327;
        b=kVIj1S43H9ck7cwBRRXXyEkqQJuKf6ow6fUDAp1/tjAe6P9pkFO1vjG6pz0vXyUVOx
         g/UGeSKYD2+r15qHY/RhEIb/54kmDoX0BhNlmWsBFsO5KyWWSFXpy9dSKAMUb+nrg4JC
         rtXlY7mJxJR6CUimAvxH56S+tRLPIZfUnZG6W1QPJD8nI0UoYQT2jJFe1W+wrq7WMpL1
         PdWVHZZ/S2sNbRN4tJ1Vg95TXofRvsUP5yNVD8aJfoeu5PGh2W/cWp0UpDxF+VISGaQc
         mdAOg14NjjH5PZtk5x339uqwx/qyYnYQNMWbRKRow9FkMnYqW+9M6lY3ojG6qDbSw+BE
         ziSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=31YluVxX2svW7Q+TpYP1wd5H9le25upgurYN0HupRIM=;
        fh=cwK4rRt+/Js4c+3VEmbPJ1e8WzcGR27MpunX3j3EkDI=;
        b=ItCL0g19jJEqng64sVCDvAv5t9xc9ronScd5yKVFKod0nFdFSuijotg/f4uLZPAWox
         U0fyfDmEWY0rbayxXfc5XLiU2IPtF2CAcbuu/jBOGODfGV3yQYigTFklFeD2QBy2G6sk
         BpSd/To2MEVWjyH0m/LBfWagOU8zt1h3lPUQ7q2q/flIj6WaPg5EfWMZfBFk/OyZGsCz
         8dc44inHDmHHVXA+eMP+/tBKgV4yEB/fkazVKIoUmKk6oqg/gyE4QK3gKbJ9lRfuJzoL
         0a/nNME/wFeNV9OjB1mckq5nu1xc6ApBZ8ZdDiLn1HfAnOjvgi/AtrID2mihhLNTZfRT
         NijA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=medios.digiscrypt.com; s=google; t=1796283452; x=1796888252; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=31YluVxX2svW7Q+TpYP1wd5H9le25upgurYN0HupRIM=;
        b=q1+t6Z+rFVvW3FemKCIkreTZJxl9rWKIi/LowdHAgV1xc89L1fcj3uYcgtQOzdwhLV
         gZh2M0rGfiSWX+Xkly+KURZr3/TfXAW1/Ss8oFWPh1fkwvc7RwUCDiCfcYUz7rX0FqP1
         2XsIrkFPGiJ3HPXwjEnmIsn+z+5hlyVU2ftJWEKH9wyXHJAFu4JWS52Ux6hSnsUP2AwV
         vCDWMcudDIbu+mErkzZUdZlF59TkAS4BgXrQsSlnRq14gjaLfPQ/1KB/f9dlFZtvh86O
         9TM/42cek3s1v9FNrMd6z5EpgiZVh8uLCA1eYPocIg8Z3BQc7Ia2J6Dsw2YyPgEcQ50r
         v1KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283452; x=1796888252;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=31YluVxX2svW7Q+TpYP1wd5H9le25upgurYN0HupRIM=;
        b=hcaRl3nmGjiQRf7Wb1h0EX9Ml8BSIYsGWxxAf+C29gHiAZD5KPVGfsywp44SRkveXf
         PaDdUtLWTVhKc0Snla87go2Eoqiv3YdCgzRKJ2FLHQ2Tigv6KUGISE1LoKY/35wiXGre
         ckkGfXjLNnzZSQLSx3tEst7Ksu8OBaRUYqqxzIkmgjtck84KEbslVbFe5bQPSQlYyF36
         ooqgRwEeHtKNX8OFj3o+7nop4qR0U7cdfA8uoelHX5faCo+RSUC2aZALSgCMq4bQxSCg
         dKLt07aPyoROOHGt/UG4KTtN98ogwvXHMTMxdkDqouWy8k/E0yeBKsImQ33b4BQBANiI
         f9NQ==
X-Gm-Message-State: APuU4Z8meoBuRX5vLFfsl7Kb5z6A0AIzxdr0K/PUlhg+tTqlCE7fxoIh
	X8QH1Njs4xAHuh3l96YjLuoox39pDJbvq6sgR9i8f7Z8ji8rsjenRg00VAP+3buCVn68CHSaw9e
	hnmahPLZ67VYRuuUBsjIynUPKLQaf5noZXTjRtZ5InkpLXKFFdBl2VQ==
X-Gm-Gg: AZFdTZe4bOILJ7Srg8k5P1DjlaaPYosYUI+y2lONC5syhlxyVvbvQ3Ypc/Zr0QT/I9u
	j2TgEeF53ExZlAGiN4ynFTKq2Rq9sDugzUninE5zlSJfJsQcbWroFI4v388kx8V0aSoWzwp37nn
	oYyGCw5zu5Z/1ITUGmbzUOylRggtcfHZt5QZrNozvTBvQfqHSpII9hnTOCyWY5h3UWIqSbAWpHe
	/24H2B1rrzFBu9TGnUlyZCDpRixYk6kupd2ISWx6Fyn5PqKn6GwYlSlg+AHt3sNRXSzbK+jOYEk
	etALqJK++gE9feU0h+4glF3yNuhteY6i5jnvIQqZHwLl7J4XDjpW0kuLm53vGd6f8csRZj5RPHA
	vmd8a+fCapZusgIpCtC3h0LVKnk7QjTJgXTzt
X-Received: by 2002:a05:6938:e04f:20b0:c2e:8eb7:53dd with SMTP id
 a640c23a62f3a-c513ab1349cmr2539947466b.42.1796283451264; Wed, 02 Dec 2026
 23:37:31 -0800 (PST)
Received: from 796743478778 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 23:37:30 -0800
From: ramsha <ramsha@medios.digiscrypt.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 23:37:30 -0800
X-Gm-Features: Aa3M54oj103--CBBEWKG0ySS1bt5yKUrk_au8KzjIcXkRFwtCczwp4J2KrjYf2Y
Message-ID: <CAHUbcTOxgps+R+Nve4CWWJR-=cb36CTR=Ef2ZnKUdbdGp_kH-g@mail.gmail.com>
Subject: [PATCH] ipv6: validate csum_start before completing checksum in fragmentation
To: linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

skb_checksum_help() only checks that the checksum field lies inside the
linear area. It does not check that csum_start is past the network
header, so a CHECKSUM_PARTIAL skb whose csum_start points into the IPv6
header gets the checksum written into that header.

Commit 6785011f8b16 ("ipv4: validate checksum_start before completing
checksum") added such a check for IPv4 in ip_do_fragment() and
nf_br_ip_fragment(). The IPv6 fragmentation paths, ip6_fragment() and
br_ip6_fragment(), still call skb_checksum_help() unchecked.

Add ip6_check_csum_start(), the IPv6 counterpart of
ip_check_csum_start(), and call it before skb_checksum_help() in both
functions.

In both IPv6 paths hlen and nexthdr are saved before the checksum is
written, so the likely effect of the missing check is a corrupted
outgoing header, not memory corruption. This is defence in depth and has
not been shown to be exploitable. No reproducer was written and the
patch has only been compile-tested.

Signed-off-by: Ramsha <ramsha@medios.digiscrypt.com>
---
 include/net/ipv6.h    | 12 ++++++++++++
 net/ipv6/ip6_output.c | 10 +++++++---
 net/ipv6/netfilter.c  | 10 +++++++---
 3 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/include/net/ipv6.h b/include/net/ipv6.h
index 3de07e738538..a499a2c2da77 100644
--- a/include/net/ipv6.h
+++ b/include/net/ipv6.h
@@ -169,6 +169,18 @@ int ip6_fraglist_init(struct sk_buff *skb,
unsigned int hlen, u8 *prevhdr,
 		      struct ip6_fraglist_iter *iter);
 void ip6_fraglist_prepare(struct sk_buff *skb, struct ip6_fraglist_iter *iter);

+/* Refuse CHECKSUM_PARTIAL skbs whose checksum would be computed over, and
+ * written into, the IPv6 header itself. skb_checksum_help() only checks that
+ * the checksum fits in the linear area.
+ */
+static inline int ip6_check_csum_start(const struct sk_buff *skb)
+{
+	if (unlikely(skb->csum_start <
+		     skb->network_header + sizeof(struct ipv6hdr)))
+		return -EINVAL;
+	return 0;
+}
+
 static inline struct sk_buff *ip6_fraglist_next(struct ip6_fraglist_iter *iter)
 {
 	struct sk_buff *skb = iter->frag;
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index cb648c839431..864102aed122 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -942,9 +942,13 @@ int ip6_fragment(struct net *net, struct sock
*sk, struct sk_buff *skb,
 	frag_id = ipv6_select_ident(net, &ipv6_hdr(skb)->daddr,
 				    &ipv6_hdr(skb)->saddr);

-	if (skb->ip_summed == CHECKSUM_PARTIAL &&
-	    (err = skb_checksum_help(skb)))
-		goto fail;
+	if (skb->ip_summed == CHECKSUM_PARTIAL) {
+		err = ip6_check_csum_start(skb);
+		if (!err)
+			err = skb_checksum_help(skb);
+		if (err)
+			goto fail;
+	}

 	prevhdr = skb_network_header(skb) + nexthdr_offset;
 	hroom = LL_RESERVED_SPACE(rt->dst.dev);
diff --git a/net/ipv6/netfilter.c b/net/ipv6/netfilter.c
index a7025ec87035..709f98f4115e 100644
--- a/net/ipv6/netfilter.c
+++ b/net/ipv6/netfilter.c
@@ -144,9 +144,13 @@ int br_ip6_fragment(struct net *net, struct sock
*sk, struct sk_buff *skb,
 	frag_id = ipv6_select_ident(net, &ipv6_hdr(skb)->daddr,
 				    &ipv6_hdr(skb)->saddr);

-	if (skb->ip_summed == CHECKSUM_PARTIAL &&
-	    (err = skb_checksum_help(skb)))
-		goto blackhole;
+	if (skb->ip_summed == CHECKSUM_PARTIAL) {
+		err = ip6_check_csum_start(skb);
+		if (!err)
+			err = skb_checksum_help(skb);
+		if (err)
+			goto blackhole;
+	}

 	prevhdr = skb_network_header(skb) + nexthdr_offset;
 	hroom = LL_RESERVED_SPACE(skb->dev);
-- 
2.56.1
