Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907915;
	b=Y/mj3Jz8H734ErgQShc9DIzfN58P4HgCio9GL+PP0xU9MJCntpiZq1ZsTeC4dlaqQUzm
	 B5iPjEsz5fGX2zGU353Kx5U4P2jNuZ+1lBNTVJr5V9nDbUVKRW5HOiBpOq22ivHnB5QVv
	 reJu6YmbNIQesJjlAirpYxc+L4USZePxF4A65YEcqnkFjO4EA+Dm+GrujWaBpQgOrao+5
	 jdk0orrCb4xmbvInn7eFXu/PR6e+JT93jEjOloyqXw/5CKXb+PwqMPzsDBkvkebsaWBxz
	 2HyEziPBSD5PlnRZ6obn48zBRAMuaK9INxA6l4RWWWrZZd+ufaXRi7Hd0tnP+w8z43g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZZYXw8NbJ3rIItTTm3q+ScbbMMKbh6IyjFZPAN5tSEc=;
	b=mG+4a3MMYxI2eXsc4UEP2h80n92TD0IQvG7K6M5N1eWy5rbEX1gPUi7yXvj4Z5M1tt+f
	 6daYkm++i4ZlUwuauH50ceo4RuudaFVXBgO1vfQj5cS+pfWP2QTjJa1hht2v2cNMbYM0x
	 XBC9Yr7Cd98FB2xypiLg+oGi1HfJgGlIed+xvF2dTvRfA4Zzf8y8tZyOhAJQUSqVHWgcg
	 1RBCncB4GBZEaPYdvQlOKO4d/lMA0YqY9l2dTk6za9SnDbjORPYrHCrYjktL2EjakuhCQ
	 Hv9Z2gSl025nYuI1CISyu8N+crd9gnwt+m4EDU4SpWz8uKYWOq+pZ/XwxKrgkXu5Vng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vhu9nNQ4;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83153606A688
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83153606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vhu9nNQ4
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f22973cad1so189964b3a.2
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907915; x=1798512715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZZYXw8NbJ3rIItTTm3q+ScbbMMKbh6IyjFZPAN5tSEc=;
        b=Vhu9nNQ4Vgn4o3mgdKWpZ6lCjtue8+3mC15aaXeEptsJRBdL37iBRGVB8p3duaFRay
         rtiqCekfYjB8onLU7dA7CXnJ6b80h/g88s78A3WRoLpcRTMEqedGjvm/pMtwYyJGzvwy
         d7lqDqtJCKS3uZKXOIW3Z3K9HMV31+OLNH3dsoYQTLTpCFG+8cuJU1iEqwEstAkAWD/G
         p4vtq3gF60Yv76m/95G1K/wwUswUQSTEcjcQQR4Po6Lp4XcslwZKaStmH+rCdQT4/d40
         DoORD+iLfaWpDiXwbzyu+6nnkKv8FaiRoEhdpBnIO4nKBpSJobl6eQuq5tItLNNfKYZp
         K9ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907915; x=1798512715;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZYXw8NbJ3rIItTTm3q+ScbbMMKbh6IyjFZPAN5tSEc=;
        b=evOuddeOofi04gM/sk3wQAQcK3I8lxkFAsV/xRBcVZVswhiZm2JeMLxXOH/TTjhvGX
         IA3Z2KhkAjIqWi4cOMho2bQFw0uestVGPiwMpDoxJ79X+r/3ANfLXzmmPj9B5JUxI0TR
         dGrSkVTjGxdY78pUpymt/ZNt5z/hCtdeS/LICc1k7i/SnJiQ7o3Sv5d5T1cCuQVGNYjy
         3QneXrSIpH+VBzLB/XZqPUmb4AmnlhipBvOK0ZXxOpzUHbYAz9etkvEr7EkghFGyDAKh
         5QnwStSxJjBl8j3ehS80PBgiHrmZI2exrXAt6eYxHx6D0AWrLskThFY0Fs2nOLILG4NL
         xt7g==
X-Forwarded-Encrypted: i=1; AL+hErHV+ML43H49OORqzc/682ANzsZ8m7WKEZJxjJtg0oYuEVdz9D0C9OscZD8125JfK00Cq2Uk5NOSLb9l10v4tZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ4+bj9CFX3dyoCo2JrxHsCmC9OXQa/MUfiUbr59RizlHAcoIt
	qsAYFz2LUkDm323mdpIP3hl2xIq1zp5x8ty1kHOo+SnI7XxrGCM7BxDL
X-Gm-Gg: AZFdTZdMuXQsHVGwDY0baxT2G/T6OcUCo/4+2SHZmw4rA/XqEcyD+AMrORu1uCm7pZX
	y/W9jHdG/HaJ1xpeH8UDDr3h/xROV380DjylHkfSePvd166QZZLz1t0whWQqvzlH0on0AE1SIli
	XqTRtqXwIwqwP1unynNYfNdLtpNib1B4j9qC5hOXdj19mSbA1XTd1x3LtlMmu+IW3LXB/UnOwQR
	t7oCeomB+LFsOj3NjPV3POn1CdjLXhJ7TgNU5bZre/fANbuNCzGYw2kCDg3CCghDkHgE2HSans+
	0+b7e6GsPlN9K9/pxhqYr7tsapxCYPMPKdUJ3YLcvn+KckQd98y+0gnjwur8MEhJhamiQwc2isy
	ac5LLNjBEjgS0HzbzKeC9uBcAFlwBH/wFHQ/NNzc1OizLYyfcqnOX4fq9MfVQP5vgRmL7ebStRx
	SDVycCsToFW6gw3TX9V/3C6myFjDzyFuNVcOSNQR3/OSLk2e+F17WqRrrelA35ApQXJvSScQc8E
	gs4S6VoAHgIHf3Hz1QsHkJoQ5g91U40n5CKGFCg6/rLfFVCDTa5j6MM8oj9dQVKXc6z6WYDI16H
	uX3YWHZxhu5Jxo7wqNBQidKNFNbF+TkTDUwLqg0oRcvmz5rWTh0jsYUycP6op1h5uKHlsC46EfY
	kV773AD8=
X-Received: by 2002:a05:6a00:21ca:b0:8f2:3b31:7617 with SMTP id d2e1a72fcca58-8f274bc832cmr520873b3a.4.1797907914740;
        Mon, 21 Dec 2026 18:51:54 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:54 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 08/15] mm/swap: consolidate swap inuse accounting helpers
Date: Tue, 22 Dec 2026 10:50:48 +0800
Message-ID: <20261222102026.16f384397572-9-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

Inline swap_usage_add() and swap_usage_sub() into their only callers
and rename the callers to swap_device_inuse_add() and
swap_device_inuse_sub() to reflect that they track per-device
inuse page counts.

Keep the existing ordering of availability updates, reclaim work
scheduling, slot-free notifications and zswap invalidation.

No functional change intended.

Signed-off-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 mm/swapfile.c | 60 +++++++++++++++++++++------------------------------
 1 file changed, 24 insertions(+), 36 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 538e073509ca..d1992a2456f7 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -49,8 +49,8 @@
 #include "internal.h"
 #include "swap.h"
 
-static void swap_range_alloc(struct swap_info_struct *si,
-			     unsigned int nr_entries);
+static void swap_device_inuse_add(struct swap_info_struct *si,
+				  unsigned int nr_entries);
 static bool folio_swapcache_freeable(struct folio *folio);
 static void move_cluster(struct swap_info_struct *si,
 			 struct swap_cluster_info *ci, struct list_head *list,
@@ -1048,7 +1048,7 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
 	if (cluster_is_empty(ci))
 		ci->order = order;
 	ci->count += nr_pages;
-	swap_range_alloc(si, nr_pages);
+	swap_device_inuse_add(si, nr_pages);
 
 	return true;
 }
@@ -1372,53 +1372,34 @@ static void add_to_avail_list(struct swap_info_struct *si)
 }
 
 /*
- * swap_usage_add / swap_usage_sub of each slot are serialized by ci->lock
- * within each cluster, so the total contribution to the global counter should
- * always be positive and cannot exceed the total number of usable slots.
+ * Updates within a cluster are serialized by ci->lock.
+ * Different clusters update si->inuse_pages atomically.
  */
-static bool swap_usage_add(struct swap_info_struct *si, unsigned int nr_entries)
+static void swap_device_inuse_add(struct swap_info_struct *si,
+				  unsigned int nr_entries)
 {
-	long val = atomic_long_add_return_relaxed(nr_entries, &si->inuse_pages);
+	long inuse_pages;
 
 	/*
 	 * If device is full, and SWAP_USAGE_OFFLIST_BIT is not set,
 	 * remove it from the plist.
 	 */
-	if (unlikely(val == si->pages)) {
+	inuse_pages = atomic_long_add_return_relaxed(nr_entries, &si->inuse_pages);
+	if (unlikely(inuse_pages == si->pages)) {
 		del_from_avail_list(si, false);
-		return true;
-	}
-
-	return false;
-}
-
-static void swap_usage_sub(struct swap_info_struct *si, unsigned int nr_entries)
-{
-	long val = atomic_long_sub_return_relaxed(nr_entries, &si->inuse_pages);
-
-	/*
-	 * If device is not full, and SWAP_USAGE_OFFLIST_BIT is set,
-	 * add it to the plist.
-	 */
-	if (unlikely(val & SWAP_USAGE_OFFLIST_BIT))
-		add_to_avail_list(si);
-}
-
-static void swap_range_alloc(struct swap_info_struct *si,
-			     unsigned int nr_entries)
-{
-	if (swap_usage_add(si, nr_entries)) {
 		if (vm_swap_full())
 			schedule_work(&si->reclaim_work);
 	}
+
 	atomic_long_sub(nr_entries, &nr_swap_pages);
 }
 
-static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
-			    unsigned int nr_entries)
+static void swap_device_inuse_sub(struct swap_info_struct *si, unsigned long offset,
+				  unsigned int nr_entries)
 {
 	unsigned long end = offset + nr_entries - 1;
 	void (*swap_slot_free_notify)(struct block_device *, unsigned long);
+	long inuse_pages;
 
 	zswap_invalidate(si->type, offset, nr_entries);
 
@@ -1440,7 +1421,14 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 	 */
 	smp_wmb();
 	atomic_long_add(nr_entries, &nr_swap_pages);
-	swap_usage_sub(si, nr_entries);
+
+	/*
+	 * If device is not full, and SWAP_USAGE_OFFLIST_BIT is set,
+	 * add it back to the plist.
+	 */
+	inuse_pages = atomic_long_sub_return_relaxed(nr_entries, &si->inuse_pages);
+	if (unlikely(inuse_pages & SWAP_USAGE_OFFLIST_BIT))
+		add_to_avail_list(si);
 }
 
 static bool get_swap_device_info(struct swap_info_struct *si)
@@ -2062,7 +2050,7 @@ void __swap_cluster_free_entries(struct swap_info_struct *si,
 	if (batch_id)
 		mem_cgroup_uncharge_swap(batch_id, ci_off - batch_off);
 
-	swap_range_free(si, ci_head + ci_start, nr_pages);
+	swap_device_inuse_sub(si, ci_head + ci_start, nr_pages);
 	swap_cluster_assert_empty(ci, ci_start, nr_pages, false);
 
 	if (!ci->count)
@@ -3002,7 +2990,7 @@ static int try_to_unuse(unsigned int type)
 success:
 	/*
 	 * Make sure that further cleanups after try_to_unuse() returns happen
-	 * after swap_range_free() reduces si->inuse_pages to 0.
+	 * after swap_device_inuse_sub() reduces si->inuse_pages to 0.
 	 */
 	smp_mb();
 	return 0;

