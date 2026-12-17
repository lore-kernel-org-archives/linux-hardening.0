Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527507;
	b=5pNWXAxTBocRtFvBMDHXKNMjznbjw4k1Th342kJdKsCdMsYIsCuoj1WAl7VFC2ADQsR9
	 t+Rh/tShGU1BSb2YQ29k4bO/TdT8xuUxYnfXppzckaNUcOsvDBMNvCbajvUvFfQJoqlbK
	 d22R/9mb1hmga9pEjxKjwDryFO1ISA3LcIbIOTebP3zxECreFOd/0XnDaGfAS3rX2NVix
	 KaiO+Larvd7fR0hdT/8BlQTH8vY+wL+c3ei3MXJp2F1OVsHFhaUQy8lORVADf6/U1h6Oc
	 soHbW3wI/8qQ4OfxxHrSOC0uq4huFDbaTLZ+9/E0nieN6ppW7HRczDMjN8JOM51Ibxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8iTVLsX0IyhZyGA0tlaWc8EPI0Po+N+Pc3LJ011FoJA=;
	b=m+yf9y4s4PXiYVLSXXCW/6JhRX3wgWdL8rlECHletKWisvYh7uLny92viFWckgrbpP/S
	 Fr6o0dPKn1vmfZjI45+UGPoUqemtwymXQDVMDRmGwQJ1MsPNcwIO68schUz+EfTPn/u/Z
	 nc2c63/EJNKcJIx7/StgMwrBTBWoTim7EIEl/UQ5VHzHmm5MCOggy1wDgPhZJuSQVrp1w
	 KaBY+qIvXcggk9Aln08PtHqUhLRx+/6MW6qcWF4RU6uUPBL5SVpJm9mF2//MzPmKowbRq
	 TYbgQAUfDLWlmus5yCXRqBn+W5hlBmAwp1rodfYANe+BI6yNyshaZ36xmP36EqYd15w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4xkRFEY;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872CB606A6B5
	for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 17:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 872CB606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4xkRFEY
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso923684f8f.1
        for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 09:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527506; x=1798132306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8iTVLsX0IyhZyGA0tlaWc8EPI0Po+N+Pc3LJ011FoJA=;
        b=y4xkRFEYB7O1txQWHCQvElAWtxcXAEImC45VEG7EKbNGwrzGsEsRAz5hFDpfCtLEAo
         piYeSKpEcEKN/6ff2H7dApFikglOzNwkINwiJ4mOnCOHn1y1i4iL/sVvbHr8FEG2PGLV
         fQZzTiPeWAw4WL3jI7GGvdBH1TR6StheRQ+VadoHTMlXoF1qp8KrqgE64Fj8ri8YgaD5
         92PwqfR+tEhSlOp+NnhBesba7+krtsLCsLMqjEulbYc7SXWuup86VzDSG3HNhffdAtaC
         cu+EPquxnFr2JeyfaAh53Jbu+C1A31jBiJ2EWUWhO9l4jQHYpuNYRTyhYBq0oLk8cxCx
         m6Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527506; x=1798132306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8iTVLsX0IyhZyGA0tlaWc8EPI0Po+N+Pc3LJ011FoJA=;
        b=LIFvc6olrfgNJKlOEqV0r9AkmcaeHR/SeDR4wnBQEFU14+ar0oEh7Fg1ydptLY2lD2
         PlPzzWR614ZdtiSX19HHEDqv8N0pCkPUSNxsI9UO3j7bJo2OWH94M0ElYh5qJe0Lwsc+
         n4KKd2du7iELqpCjO1aEOemrymTjelpmUpmDHQqHfu9vyGEIuWmhropm8uGU7x3P4Ayr
         vlTpd5kUtWUN1vX+rncZLqxxftdKrlTYXzNFm8fvgnPH0ItEPDcVaq7KW4Oih8rsAddD
         4PaePz3TKil8swK43CjNY0pSLznyCh/lGrlD/VkbQCMNC/dPEQJTIcyMmSLx1mr1WRUo
         54+w==
X-Forwarded-Encrypted: i=1; AL+hErHsYZbfeCFD/fm0uKTLizBHBEkn3kuCRC4Kmi4inRo7+Y3+Zn3uvN+t7nhmBK4PpHM9quK4Xyyhgm0UNJX6m5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGBBkkwC/Rxk/xFxLGFIr69ujOgGT+7jjfrvV7e+0wrWznjrih
	AgeBQqqYDAWmiol1nrp66EW29qXaIetw6nM3+aJNhqpM6qWqCYsDW1Vf
X-Gm-Gg: AZFdTZcW06o2bqrjcFJI89z0XiAhdQHpVSxNEJhEuZ2lG9TZ9+y3tuMGKsyJQIzHQ0r
	l7H37zObJnbcJzctttUHaH87mxYA736IWQIOsDuLPIdvANRtzCyxKr6kxBkMligwyOP30XbByHO
	Hkh15NTidC8xZejakvxwHbtHVUCoH8WF6rrZWvXhQzqedZdUHmMCYdov8doIdspu+9HQBAxrble
	UusfHJz2BneufZ+Xyb/MYVSz/vKz8YXOdTdPhnIMIpGVTe1KlDikySt38xFfKQGGL/hOOAo+0u8
	o7CR/UbQDOBM9mYXEqHVZCQDejX+SfGz00R/zna4z0b7pbPTmAxA0HvrNv4G/uxfaQUxFmYCUUY
	MZeRgrKbczdPNerk7979Z63ozVUtOSkDhFepRwy5yLdJ8/CqlnfluTctQgUatRxy4RZNEhZFrAJ
	MDzU/2evO/QqBTNpzBKC9loId+8tO9FtiswZA1x0QBpUahKSv6je645tYIf8cvuKZr01RsZ9c0q
	ylwskubAd6iXldYYB9ZhnV8gkpH7+Y+4A0omR7nLJhCXvoN+gSPYBvENSiIxxQQR5kbqbtGumgy
	CFQpRODN2hl5Sa6VzlNPjEtnqjkt4VvnfLKF13T5uWhzNwEjcKgvI6dI0E3UNnirnOh4DghdBzn
	vQjPBLw7nfzHwNxrNnA==
X-Received: by 2002:a05:6000:2709:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4eb8483ec17mr7223992f8f.19.1797527505876;
        Thu, 17 Dec 2026 09:11:45 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm2896567f8f.50.2026.12.17.09.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:45 -0800 (PST)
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
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next 2/3] net: test: Check skb_peek_data() at the linear data boundary
Date: Thu, 17 Dec 2026 17:11:13 +0000
Message-ID: <20261217171114.1457818-3-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
References: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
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

Use an Ethernet header to exercise a head one byte short and an exact
fit. Add a page fragment to verify that a complete header is still
accessible, then pull one byte so only the total packet length is
sufficient. Also check the return type and that the peek leaves the
data in place.

All 32 net_core KUnit tests passed under User-Mode Linux.

OpenAI Codex drafted the test and commit message.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/core/net_test.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6..86f893063 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
+#include <kunit/skbuff.h>
 #include <kunit/test.h>
 
 /* GSO */
@@ -1928,7 +1929,38 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 	kfree_skb(skb);
 }
 
+static void skb_peek_data_test(struct kunit *test)
+{
+	const struct ethhdr *eth;
+	struct sk_buff *skb;
+	struct page *page;
+	void *data;
+
+	static_assert(__same_type(skb_peek_data(skb, *eth), eth));
+
+	skb = kunit_zalloc_skb(test, sizeof(*eth), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	data = skb_put(skb, sizeof(*eth) - 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_data(skb, *eth));
+
+	skb_put(skb, 1);
+	eth = skb_peek_data(skb, *eth);
+	KUNIT_EXPECT_PTR_EQ(test, eth, data);
+	KUNIT_EXPECT_EQ(test, skb->len, sizeof(*eth));
+
+	page = alloc_page(GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	skb_add_rx_frag(skb, 0, page, 0, 1, PAGE_SIZE);
+	KUNIT_EXPECT_PTR_EQ(test, skb_peek_data(skb, *eth), data);
+
+	/* The packet still has enough bytes, but the last one is in a frag. */
+	skb_pull(skb, 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_data(skb, *eth));
+	KUNIT_EXPECT_EQ(test, skb_headlen(skb), sizeof(*eth) - 1);
+}
+
 static struct kunit_case net_test_cases[] = {
+	KUNIT_CASE(skb_peek_data_test),
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
