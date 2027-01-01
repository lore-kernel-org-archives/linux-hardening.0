Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827810;
	b=aYtTV1f48GSvPBhvxTe3YVIakniu5Pulx7V3OyjwtSODUufzHU6YH+ZdOy0tgDJS25V9
	 qqMMLONK2oBJQFBd2BTPoI4JEDunILeIZmj2o7QNV7E7EsJj+A37G2EZNZGRUcS+om5jH
	 6An+sF4uRSA6KZU+GEN614PU/oBsJkZ/fPOuhkAIcCidpzMspka6wwv/fNiYRM4YQj6M5
	 Ar9b0WuW2lfSx9+Uy3Uh6V9NDDSe/VwKy+JCqm9DO2flK2miwlneK1wklbZfJeHZqkDp6
	 XJV0xQmq5zW3VvhwW4Eu9G2FFDz+MKqOA8W56SKBeuRmMnDCGMolk2g51MlaLVtITjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FpJvBIvW3eHaVTPFj+iwW4VcLgr4PqFdF3JpVxm6cbM=;
	b=Gn1gHt6ULy9oGqseqB9q0pOOVMLg18vucK/hjUHZhuJUeCr6+eTaJaHLlPHkrGsSiy8h
	 dO7egepCK1rYpYS8aeTOH8tll+VwWL2aGsvK9oPjRnZyLt5u6yqmuft7j44GjZtAPDf6Z
	 fwb0rHKAVamnu1vOi1mAuRrAvoiW05D4v/xjvQUkMIL448bpnwoNKQ2u/yqb/hy07KYDy
	 yU8rTY2SZ5d7sGFnh8HLNHTHcEM3kV9KD2NqlwILAO3BkStwJnzXgAFbeY1FIuBhVOnrv
	 4w/VgA8L/wpMEFkiRb0ap2vo/NM5CG4U4eNusVjk++1Ft2RIQM3Xah3QCREoAY+786Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qckBNlaH;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2C5606A68E
	for <linux-hardening@vger.kernel.org>; Fri,  1 Jan 2027 18:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC2C5606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qckBNlaH
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1d46385cc95so6456515c88.0
        for <linux-hardening@vger.kernel.org>; Fri, 01 Jan 2027 10:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827809; x=1799432609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FpJvBIvW3eHaVTPFj+iwW4VcLgr4PqFdF3JpVxm6cbM=;
        b=qckBNlaHu3IHxfsWAvEsskGylVLixjGh2mu50z9FNLONZqT/aZfG3dde56yT0rbyPn
         nwTC0tZwvROrf3GPmJKzPUMsgFQwSyPmBkgtHJW3xlGgb0pjrtQIRxvuHAbTX/WkFyhL
         Jp0oMrbIovqPZlsNL6Ea4IyEXqGkJSc/7WMjgdXRLMbN10If4bFoeXBE8QjVxmfEYuAU
         BaibgWiw+v8+5rBdg1QEmMmXy6e/3mG2krhpkazLea64FTrc59HGG44OQH06cmhaGgi9
         7uo9mVvL/t+e7Fg7YMhuA5cekR8qLzp4pBPE2k/64PiZEl51SLyvHbxCxJeHgLJRNrL1
         sBfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827809; x=1799432609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FpJvBIvW3eHaVTPFj+iwW4VcLgr4PqFdF3JpVxm6cbM=;
        b=dxXFium4AD7T+NHl+o058c+tENd1eY6WLS3J2hRtSEA2PXtNHe+QUKGXBQ60q+DV0X
         TbIcfULvlMXdJ1iCPgxyO9YopUptWhEAiFCjhJb369V1VzlqqxjA67vUL6VnwPyTdAGh
         cCkLFPlx0WxfA81nXQbLnYVwmzcOEwMZkXv4/gbTZjmNar+gtFeHBEcKvfeCrOrZgJM1
         vxUTed1R/zVm3ae6GtReBjFFYzoJVamOU5oR/FSKrfpNBoPxxVOhHSFcJDkiIVHUzAgw
         OslG5qyuNbMdy+oZVu/rIulDY1Iez/X4RHaU7+xwf4BUxA1BAU5334TwnneZkuV0zYlL
         4dVA==
X-Forwarded-Encrypted: i=1; AL+hErHr8KRXI0xWvXjMYJie0cFJk8YOZYrAQEHsIZSlc9OHVjRYJPrrdVwh0lMjSDOKQqXTNHkWmDfMKevjZp1rjRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGluYD02nPQmdbZnxioBOLEqZPxWrgxPbGA3L8XBYD6Inq8l9JU
	3M12KkR2IvYkl86llE6Ms3f5EtF3ESc4QFPVs7oVtcG57iHVDRwGvsGt
X-Gm-Gg: AZFdTZfzt7jYpJsa/KlOdpjfcDNLyzOHB4romdJPsdcZueWIK6LeYoyhg/74RdKKpjd
	5DelTgou4V7kPumEjvfYxqh2dMKW/aNONyfRI6yoU7hkx+nSl0a2X/LRG8EBeGKwsVm0uBlU0EQ
	zEPqHAun1Y0dIAnlxgvyFpoWRiUkbO1Pd7DePfMa/kf/JxihoINrlupeC0VOBIIPm0dmMGsZSVz
	TrDA4addUKE/iGA17U2WWLhnD+oMEoQ60/0thqys5zjFiIztKFZa4rlGamq29jc8AMX2ArsC0VR
	R3jlL9NbJ/ui7Ft6gQCHIBlqdb/8zbjEfuF9H3lMzaEQxyIIsTtAIkglZyNYSpD6jfXmqaK/3ME
	pPe61ydR9xcpJQq1D4PSxTbrYQq2u87fSI6yrWmek6anuZiGvx1Wp4pWKHXevhL8CI/BvTe7nF9
	UldDrTlGwHDnSFb4PyL3vZzpaP0iGVucp+fbhvZofIcPIbHW4l+ISMuGDzw27/Ii6S+AGcktmGT
	lf7jiDoldbg56fGXrbcHiUv8sH095h7zG/E/5ZX282i9aEL0rma6Tprn5+BYg9Eg8qai3wZLO6B
	jjhcSX8eIlNDp5OjdP4EyZG5VNS18X0gQ59ncA/7XyhqVDr6ZCgewpyRPptGSH1BwSDlGvUcllG
	S8JWNlR+MmeRg4gRmwfEhx0hybmzyvo9C1SjMm8NUYkUmLfvV12ztr9mNUdnZQRyZf0y+LfTHR1
	UE6QK4nxTf2nEg91P7ebC6triWExRfuWHiaSGhrngLvIaM8NcmR1cV0o8Wt7hhi+FrqA8QV9K+J
	zLxJbeO1n2/XaZZDeswvNs1L2GaKkPGXN38GSu+GE8=
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr49700325eec.3.1798827808666;
        Fri, 01 Jan 2027 10:23:28 -0800 (PST)
Received: from JB-DELL ([70.9.97.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm81895974eec.27.2027.01.01.10.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:23:28 -0800 (PST)
From: Ievgen Bondarenko <sactransport2000@gmail.com>
To: Kees Cook <kees@kernel.org>,
	Marco Elver <elver@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Will Deacon <will@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-hardening@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] list_nulls: Check hlist_nulls with CONFIG_LIST_HARDENED
Date: Fri,  1 Jan 2027 10:22:44 -0800
Message-ID: <20270101182245.1976-3-sactransport2000@gmail.com>
X-Mailer: git-send-email 2.51.2.windows.1
In-Reply-To: <20270101182245.1976-1-sactransport2000@gmail.com>
References: <20270101182245.1976-1-sactransport2000@gmail.com>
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

From: Ievgen Bondarenko <hi@ibondarenko.com>

hlist_nulls is a variant of hlist, where the end of a list is a marker
instead of NULL. It is used for the hash tables of TCP and UDP sockets, for
connection tracking, and for the hash tables of BPF.

__hlist_nulls_del() has the same problem as __hlist_del(): if the node has
been freed and its memory is reused, it writes a value from there to an
address from there. For example, ping sockets could be removed from their
list twice before commit a134f083e79f ("ipv4: Missing sk_nulls_node_init()
in ping_unhash()"), which was an exploitable bug (CVE-2015-3636).

Add the same checks as for hlists.

Signed-off-by: Ievgen Bondarenko <hi@ibondarenko.com>
---
 include/linux/list_nulls.h    | 63 +++++++++++++++++++++++++++++++++++
 include/linux/rculist_nulls.h |  6 ++++
 lib/list_debug.c              | 56 +++++++++++++++++++++++++++++++
 3 files changed, 125 insertions(+)

diff --git a/include/linux/list_nulls.h b/include/linux/list_nulls.h
index 248db9b77..74aee17f1 100644
--- a/include/linux/list_nulls.h
+++ b/include/linux/list_nulls.h
@@ -89,11 +89,71 @@ static inline int hlist_nulls_empty(const struct hlist_nulls_head *h)
 	return is_a_nulls(READ_ONCE(h->first));
 }
 
+#ifdef CONFIG_LIST_HARDENED
+/* The same checks as __hlist_add_valid() and __hlist_del_valid(). */
+bool __list_valid_slowpath
+__hlist_nulls_add_valid_or_report(struct hlist_nulls_node *new,
+				  struct hlist_nulls_node **pprev,
+				  struct hlist_nulls_node *next);
+
+static __always_inline bool __hlist_nulls_add_valid(struct hlist_nulls_node *new,
+						    struct hlist_nulls_node **pprev,
+						    struct hlist_nulls_node *next)
+{
+	bool ret = true;
+
+	if (!IS_ENABLED(CONFIG_DEBUG_LIST)) {
+		if (likely(*pprev == next &&
+			   (is_a_nulls(next) || next->pprev == pprev) &&
+			   new != next && pprev != &new->next))
+			return true;
+		ret = false;
+	}
+
+	ret &= __hlist_nulls_add_valid_or_report(new, pprev, next);
+	return ret;
+}
+
+bool __list_valid_slowpath
+__hlist_nulls_del_valid_or_report(struct hlist_nulls_node *node);
+
+static __always_inline bool __hlist_nulls_del_valid(struct hlist_nulls_node *node)
+{
+	bool ret = true;
+
+	if (!IS_ENABLED(CONFIG_DEBUG_LIST)) {
+		struct hlist_nulls_node *next = node->next;
+
+		if (likely(*node->pprev == node &&
+			   (is_a_nulls(next) || next->pprev == &node->next)))
+			return true;
+		ret = false;
+	}
+
+	ret &= __hlist_nulls_del_valid_or_report(node);
+	return ret;
+}
+#else
+static inline bool __hlist_nulls_add_valid(struct hlist_nulls_node *new,
+					   struct hlist_nulls_node **pprev,
+					   struct hlist_nulls_node *next)
+{
+	return true;
+}
+static inline bool __hlist_nulls_del_valid(struct hlist_nulls_node *node)
+{
+	return true;
+}
+#endif
+
 static inline void hlist_nulls_add_head(struct hlist_nulls_node *n,
 					struct hlist_nulls_head *h)
 {
 	struct hlist_nulls_node *first = h->first;
 
+	if (!__hlist_nulls_add_valid(n, &h->first, first))
+		return;
+
 	n->next = first;
 	WRITE_ONCE(n->pprev, &h->first);
 	h->first = n;
@@ -106,6 +166,9 @@ static inline void __hlist_nulls_del(struct hlist_nulls_node *n)
 	struct hlist_nulls_node *next = n->next;
 	struct hlist_nulls_node **pprev = n->pprev;
 
+	if (!__hlist_nulls_del_valid(n))
+		return;
+
 	WRITE_ONCE(*pprev, next);
 	if (!is_a_nulls(next))
 		WRITE_ONCE(next->pprev, pprev);
diff --git a/include/linux/rculist_nulls.h b/include/linux/rculist_nulls.h
index ffbf5ed4f..07bb63b87 100644
--- a/include/linux/rculist_nulls.h
+++ b/include/linux/rculist_nulls.h
@@ -108,6 +108,9 @@ static inline void hlist_nulls_add_head_rcu(struct hlist_nulls_node *n,
 {
 	struct hlist_nulls_node *first = h->first;
 
+	if (!__hlist_nulls_add_valid(n, &h->first, first))
+		return;
+
 	WRITE_ONCE(n->next, first);
 	WRITE_ONCE(n->pprev, &h->first);
 	rcu_assign_pointer(hlist_nulls_first_rcu(h), n);
@@ -137,6 +140,9 @@ static inline void hlist_nulls_add_head_rcu(struct hlist_nulls_node *n,
 static inline void hlist_nulls_add_behind_last_rcu(struct hlist_nulls_node *n,
 						   struct hlist_nulls_node *last)
 {
+	if (!__hlist_nulls_add_valid(n, &last->next, last->next))
+		return;
+
 	WRITE_ONCE(n->next, last->next);
 	WRITE_ONCE(n->pprev, &last->next);
 	rcu_assign_pointer(hlist_nulls_next_rcu(last), n);
diff --git a/lib/list_debug.c b/lib/list_debug.c
index a137d23bc..bdd598a0b 100644
--- a/lib/list_debug.c
+++ b/lib/list_debug.c
@@ -11,6 +11,7 @@
 #include <linux/bug.h>
 #include <linux/kernel.h>
 #include <linux/rculist.h>
+#include <linux/rculist_nulls.h>
 
 /*
  * Check that the data structures for the list manipulations are reasonably
@@ -125,3 +126,58 @@ bool __hlist_del_valid_or_report(struct hlist_node *node)
 	return true;
 }
 EXPORT_SYMBOL(__hlist_del_valid_or_report);
+
+__list_valid_slowpath
+bool __hlist_nulls_add_valid_or_report(struct hlist_nulls_node *new,
+				       struct hlist_nulls_node **pprev,
+				       struct hlist_nulls_node *next)
+{
+	if (CHECK_DATA_CORRUPTION(pprev == NULL, NULL,
+			"hlist_nulls_add corruption. pprev is NULL.\n") ||
+	    CHECK_DATA_CORRUPTION(pprev == LIST_POISON2, NULL,
+			"hlist_nulls_add corruption. pprev is LIST_POISON2 (%px). (next=%px).\n",
+			LIST_POISON2, next) ||
+	    CHECK_DATA_CORRUPTION(*pprev != next, pprev,
+			"hlist_nulls_add corruption. *pprev should be next (%px), but was %px. (pprev=%px).\n",
+			next, *pprev, pprev) ||
+	    CHECK_DATA_CORRUPTION(!is_a_nulls(next) && next->pprev != pprev, next,
+			"hlist_nulls_add corruption. next->pprev should be pprev (%px), but was %px. (next=%px).\n",
+			pprev, next->pprev, next) ||
+	    CHECK_DATA_CORRUPTION(new == next || pprev == &new->next, NULL,
+			"hlist_nulls_add double add: new=%px, pprev=%px, next=%px.\n",
+			new, pprev, next))
+		return false;
+
+	return true;
+}
+EXPORT_SYMBOL(__hlist_nulls_add_valid_or_report);
+
+__list_valid_slowpath
+bool __hlist_nulls_del_valid_or_report(struct hlist_nulls_node *node)
+{
+	struct hlist_nulls_node *next = node->next;
+	struct hlist_nulls_node **pprev = node->pprev;
+
+	/* See hlist_nulls_add_fake(). */
+	if (pprev == &node->next && is_a_nulls(next))
+		return true;
+
+	if (CHECK_DATA_CORRUPTION(pprev == NULL, NULL,
+			"hlist_nulls_del corruption, %px->pprev is NULL\n", node) ||
+	    CHECK_DATA_CORRUPTION(next == LIST_POISON1, next,
+			"hlist_nulls_del corruption, %px->next is LIST_POISON1 (%px)\n",
+			node, LIST_POISON1) ||
+	    CHECK_DATA_CORRUPTION(pprev == LIST_POISON2, pprev,
+			"hlist_nulls_del corruption, %px->pprev is LIST_POISON2 (%px)\n",
+			node, LIST_POISON2) ||
+	    CHECK_DATA_CORRUPTION(*pprev != node, pprev,
+			"hlist_nulls_del corruption. *pprev should be %px, but was %px. (pprev=%px)\n",
+			node, *pprev, pprev) ||
+	    CHECK_DATA_CORRUPTION(!is_a_nulls(next) && next->pprev != &node->next, next,
+			"hlist_nulls_del corruption. next->pprev should be %px, but was %px. (next=%px)\n",
+			&node->next, next->pprev, next))
+		return false;
+
+	return true;
+}
+EXPORT_SYMBOL(__hlist_nulls_del_valid_or_report);
-- 
2.43.0

