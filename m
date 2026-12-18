Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625194;
	b=KNbQD73E+d/RpJ5Yq/UHAiGgZWEJ4Iliee6NP+OMwqtw+OOLRq/ILoCzWdX5s6C29/Yp
	 AVIQPP5bl7+fDpwet9+XTH4d+4fljf73Um9yQ2agh7/FIo3nOC4Zeo0ThmrJIVB7rzxP0
	 WwGAYGxZe8eeSsbhhBKatneDeyIGb7HZE+0APf+YsyB9lwBlWbd//oZdMH/44mtCKRxpM
	 BoGnWVlu9M5KGbNcxeHLlIWzsM0jp+sBfhMRt4npZulNKtHjXi1na95yze6dzkBkljkAk
	 AhBzwNHSCUMHGVuyo8+lkyu49CaNzJjnFEy4wwFegP4OcTBurhTiEwWNA5SuhAo+C7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LVarnUuGH7k0zNKf0CdfYrf1/6J/oxp3bpEMytq9NOU=;
	b=zdgN6ht1IowceR5R6qV7RCpZviIBAtEzcZ9tigfpTC9tZnp3aRv8897Nz6nGCRfKMMlK
	 I3Cv4Q8CxeWWNlGLl8Xl1ANt/h/eDAtSmYUhRDnZ8pTOdofa8TtsW26L8mH5HZAGbSTaE
	 NLLJ6uHpHjjZN8bMJWvyzjrrAABrOXMk9jLSzzvhC82uVSEzHpAOvmRJQmX/sQFbMekDX
	 19d1dyLefyQ1kjyZJpvgBiqeMmG4DQQ2035EiJl0gD3WNLlx/t74ij2Yo08SQ4eMkf2cK
	 HVVu6T9PrzyaNOuDqTxnezpFlNPtM3if+xvHV0Cr/paap22AaGAADusVk7rmIIavbkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7I9uG8V;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FB4606A32E
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 20:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10FB4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7I9uG8V
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso391615f8f.1
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 12:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625192; x=1798229992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVarnUuGH7k0zNKf0CdfYrf1/6J/oxp3bpEMytq9NOU=;
        b=e7I9uG8VKiEQxLqwOTEgtNI192mlEFmkgpFFRZRHh5ihbW/pVW4/uJda2WcF+1Jpku
         MAHer80ndabk6mG22EU5xpkPEEZzf+Nvh5Dn3b64XxG6gLmuLGJDoKnVH/Dvq4xriTQG
         OCR+FYdr/D8Ttw8yS9zvackSGvGggQNuh6wcwM/zutirrZUs2UaxjMfPrDXbv26zX0bN
         5TS49i3DGPCR/69fZPlltdbnyQAMK79STTcdhFrBlR8/3UBGDoYb8UMaM6BiGRYnp9Mt
         ChJhwYKa34vkmf/Qf1zr0JwCsT4oCkBCgCocBPenJycJ284T/ELpk0E52mhF1lKLOryj
         /pPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625192; x=1798229992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LVarnUuGH7k0zNKf0CdfYrf1/6J/oxp3bpEMytq9NOU=;
        b=mAV50wgfXe55j57JeurGoQDdHYKknjnx9EM7O/MuNSaoq9fIDl282DvOj/PTgPuKTF
         p/EoMQoL9ZG8NdgdVDdzWvt24uLsJ22QLUHfCLs8tFZjMhqf6nbgNeHRLHYAsMtwxBsx
         fIaEaC2HhcsLSC8RXIjv9Zp7XrKBS8xogPsq484s7aSk6l2BhNi2+aGK8iArGSku02un
         VFwtCT+pK5cx1/pGBM6sZo6JVXdlkRqByeweYTlmwGwQtF+7Dfdt4h6e3QxKOjWhGRfw
         VO+nf8i8CU0y6mD9nSPBJXITuelDdWZBMsHgS5h519tjzuz+MjVthDmnO9691dRPj/fm
         h1nQ==
X-Forwarded-Encrypted: i=1; AL+hErFxmSlbn8rtP/UyB7NBOJaQzlPgRGEN/rF/p0EPpgRceBSjVvuMRw8Zb8or2dKG0CXhaQ6Ox6dFB5BMgtoXylo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+xfNxfXwKYFiWnRwIa1kBY/15K2vv4lGEfdxtHHsH1E5TRon7
	EulHRiiEZlPyxplh5slIrN6QgBt01nhfskzuPlfDBHnqtkeRJJMcEH4m
X-Gm-Gg: AZFdTZdN+NLZXNCG2xgeI/M18otzZWKfIymZc2TvYn1yvNTVg4IrIUZEwac9qx55OBs
	GemyYxnLzhfz/2R73D19pd4VUhALWSfuiPdfn4X6xdbo6aksu123l2Mz7bwA7xAEQXH1A5MXQT2
	bshMv2iqgnSafRG02mwoIGWDvhFPjUVMKAMmvd+VaUA/jOpdzAQNjPKmAn8T0eOLP6uR7sTpKxx
	BDsMvYOqzAp7gyuXE11wPXVtanmU05uzs/G9YpPQyE5H8KoJjQ/pNLK9r6fT0CvJWnRt8yCTCA+
	/piAC6Sn8+VUkaByWaMKTgfLclGNImP+xAUOPutVoQkSq0S4ZePPLXCSVNWuLxwrqWIHpqCW5Qs
	sCqFMano6c5HcFzuf8X8zBmdjoHVI/BiKR7TGTsjc4eyqUx4xi6wQ7na+b9vYngRSaY6C1VeDhf
	2fOIdR0KrG/UPQaNE12efTC9WwHlLbAiZEj0tq+TEn4GX/AzBs/1rsoSshg2k13Qb8o9/3O1lAQ
	CTdR7R/BP/TuX34YfGrOmy8Hze9xj2Q5+WHqhhSKvEROkxxgz9JRQpUQ0qMHb2ASUyPJfvrCaKX
	6IWrP68NA8XU3Ekfj5SUAUVphkDT3qXwAZv3c20Wkr1yqSi7K875jtJMH1hh0L7s4Ye2kTFLODP
	+EX3clWt/COxaUwi/EHiaVLNvtcLm8qNmz//ypA==
X-Received: by 2002:a05:6000:288d:b0:4e5:3ff8:841d with SMTP id ffacd0b85a97d-4ec1df53cc3mr12055808f8f.15.1797625192449;
        Fri, 18 Dec 2026 12:19:52 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:52 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next v2 3/5] net: test: Check typed skb access at the linear data boundary
Date: Fri, 18 Dec 2026 20:19:25 +0000
Message-ID: <20261218201927.1956829-4-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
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

Use the same Ethernet header to check the return type and bounds of
both helpers. Start one byte short, complete the header and append
a one-byte fragment. Pull a byte from the front so the total length
still matches the header but the linear length falls short.

Check that neither operation advances the data pointer on failure.
Restore the byte and pull the full header. The returned pointer
must refer to the original header and only the fragment should
remain in the packet.

OpenAI Codex extended the KUnit case from v1 and drafted the
changelog.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/core/net_test.c | 47 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6..15da3ebf8 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
+#include <kunit/skbuff.h>
 #include <kunit/test.h>
 
 /* GSO */
@@ -1928,7 +1929,53 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 	kfree_skb(skb);
 }
 
+static void skb_linear_obj_test(struct kunit *test)
+{
+	const struct ethhdr *eth;
+	struct sk_buff *skb;
+	struct page *page;
+	void *data;
+
+	static_assert(__same_type(skb_peek_linear_obj(skb, *eth), eth));
+	static_assert(__same_type(skb_pull_linear_obj(skb, *eth), eth));
+
+	skb = kunit_zalloc_skb(test, sizeof(*eth), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	data = skb_put(skb, sizeof(*eth) - 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_linear_obj(skb, *eth));
+	KUNIT_EXPECT_NULL(test, skb_pull_linear_obj(skb, *eth));
+	KUNIT_ASSERT_PTR_EQ(test, skb->data, data);
+	KUNIT_ASSERT_EQ(test, skb->len, sizeof(*eth) - 1);
+
+	skb_put(skb, 1);
+	eth = skb_peek_linear_obj(skb, *eth);
+	KUNIT_EXPECT_PTR_EQ(test, eth, data);
+	KUNIT_EXPECT_EQ(test, skb->len, sizeof(*eth));
+
+	page = alloc_page(GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	skb_add_rx_frag(skb, 0, page, 0, 1, PAGE_SIZE);
+	KUNIT_EXPECT_PTR_EQ(test, skb_peek_linear_obj(skb, *eth), data);
+
+	/* The packet still has enough bytes, but the last one is in a frag. */
+	skb_pull(skb, 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_linear_obj(skb, *eth));
+	KUNIT_EXPECT_NULL(test, skb_pull_linear_obj(skb, *eth));
+	KUNIT_ASSERT_PTR_EQ(test, skb->data, data + 1);
+	KUNIT_ASSERT_EQ(test, skb->len, sizeof(*eth));
+	KUNIT_ASSERT_EQ(test, skb_headlen(skb), sizeof(*eth) - 1);
+
+	/* Pull exactly the linear header, leaving the fragment in place. */
+	skb_push(skb, 1);
+	eth = skb_pull_linear_obj(skb, *eth);
+	KUNIT_EXPECT_PTR_EQ(test, eth, data);
+	KUNIT_EXPECT_PTR_EQ(test, skb->data, data + sizeof(*eth));
+	KUNIT_EXPECT_EQ(test, skb->len, 1);
+	KUNIT_EXPECT_EQ(test, skb_headlen(skb), 0);
+}
+
 static struct kunit_case net_test_cases[] = {
+	KUNIT_CASE(skb_linear_obj_test),
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
-- 
2.53.0

