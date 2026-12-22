Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907959;
	b=Tx0UnMuFo6QNnLDNDqMHncnAIaVZ+38L+8tVwXC5BYSWm6pPKQ7IrD171RmtvJmAuK4M
	 AKQEg364QHDL59jtSA2BcuCkq2HJpVSh2eASHikAlQTuA7/IejYQmCCird9nL8MQZgiDR
	 /fC6gXp/KzT3JcFx/o0a++eSyW9IxwBeqsCiEyDdGGMUG58+RSbyulZhgqqklo6jpvHDb
	 P3ywgpIxL4a4VHekY+IanYIcDvAaVX0wW54yxRRFJMgvNnZOi1jQEGAjZ0diF4qDg8nTj
	 8bVplUNn6fW5OxcezRq3inHH4MNsm94Ye6V7ObLs05XQkwI4TMHuxIazJXKvPl0c5hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vcjd1VGhrzEj7wxdvU6txwsCJPXEyIB6JZ4GqorAaO4=;
	b=MKkR/cXnuCMKR1UspY0REop/1UqCT43qlZKpmDxpO0fpPWii65U7GC+uTSY+VX0WF9W1
	 H1h2Z42sNf4m5fqdIB8ThDFSUVgZ0epxJ754Ll4bNYjk+Ty1X7dz8J5byGZ6vU4e+l0ov
	 /wf2qHSSxehok4pSBIdXUvyIU1dNnObc6oA2HN/w614YyPXI5ewGI3GJC3GVWxIhP7k1o
	 PXqzIb0XQ4xuLdsR1aM8AbuUV5dONh65BMRJr/yX9/GSt9Sdc0YZyQuaHrn/pogdK+CP6
	 GPJGR6VocsAVpibj1ggaSlH6c1R2TUhNQXdBbpI/UHPhEU5GdFnYsYHjLvU9ZVbcP2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bkl5wr7;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B646606A333
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B646606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bkl5wr7
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so158063b3a.2
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907957; x=1798512757; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vcjd1VGhrzEj7wxdvU6txwsCJPXEyIB6JZ4GqorAaO4=;
        b=0bkl5wr7tqkffcObLIalVoHY0K/oIxdwVqVszu2KrsJRcvwaHNturc1aTHQLExJRzu
         f/qvdhmlDL7QrZhE/Jua7OimS2WotErNGHSsGYe1oTnk45E/WaQOh/IBrBOjtFbaRy6f
         k/iNUfLSuCoD5U88+oaicVq2vEB95Ne9MUnWJbFc8nDKiDGzhQRN0cbPxaVFEKuXGOkY
         4EOpOlTn1Yf2lLAcgTXeF2G1xKxhuDO159HLdJfz2a3X0Pdftw6cjEJbUxlopjhNli3t
         1LQZKKbwtPh6UuIL5/+SlQwAoAXcLu1KOn9uNHoacjJfKbDk5WtZOsSwQmZu4XC7YUna
         E+8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907957; x=1798512757;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vcjd1VGhrzEj7wxdvU6txwsCJPXEyIB6JZ4GqorAaO4=;
        b=rva7FQsIY2LYJ6t/0OXPZ308lCZ25TvU+ndjdrBFqQorsd2q8cyRH1QOc1nhzKyuaD
         PCq6BTGicaM00pel/8ZT8W2Nu8dJDZqB6K0HxdNg/wmizdrwe3JasPW15xAxFsH+SGwL
         JmkddPFAWxro+5lohYoWHRn0frHC7MpAnwNxtDx2IWaM8ZKqz/DTAThVA3aqVCbAdxkC
         i1khhaBWVuF9Isfu+5WUNI1SjtjHASHB/HtA5GpdUpfCAWqNRXgFbuBhcLBH9/n14kUT
         Y60t3Ok0IF2/7JflrziatGVwbAKEZkQuOJl4yiLbsof5u1k/AK8Je4TxrZhgFkg2aYzL
         a7lQ==
X-Forwarded-Encrypted: i=1; AL+hErEd/MMyLpjXswJd6yGtRP2b5dDk+PvErbvFUeIqRTnPZy7XuwFUmLC8qWtGtLiasHVXCYCgWrT4VyDsq4aEPbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE4C8vqlwYBnB0dIW2yLPQJSPdduekaXysnKQlxj411htS6yti
	hlgvoE7IHn5m+Fj1nIFhGB1rREcv6m2zePPQqtXzXQwQuy7fZl8Ap3Ft
X-Gm-Gg: AZFdTZcKIaU/uDwtAiCT5plJyYapy/s7342ZCQWXqEHYff28ok7w7IkY9bLUk8qQvGw
	+ZUCMykgEJh2r6iIwV/8F+/COJ1f8XWIKbbr9oRXFlDNXcdAhY7p2wbxnrLThmjZ3i7VkRLUZsP
	/Tc/PCGk6iXaDwaDmc9o3R/CXCMMq0SNmoFp553royCtYhXc4Or6FEEjkbYPx4lE0tI4zoMWYz5
	Rn5UbRlPNfXNA3xGxvspm+euBxLDYnXjo05+CFLz6nOxUVWHtlbo2g5o/mMsesd0ORXL1S8UQ/o
	L53r3IXVta9Aj1Eku+B2FtS1XA0/tGZyFpsWrKVHTSrs2rwvUEqnvF7M+0OW4e4X9ScgvtY32EG
	C02ydlLXKcJNvqqs7oAmP8qcQH/geY+MrI1VDsCOwtFg25eSBnCjVcrQS6FfB5x9tFU2/InCXSH
	/Bei2fLlN+is+aO6vS84jewFqJTLh6J7saIaiEBVEhjL/VQKwoqnnNuhjbm+Rj7O3hzU5xB6AaK
	WKvGcYxhf7/H/Bdk/p39dMvz/P6dSunRrosXeABgQPxkbrCOnc9R0Q/gHU66MXBL5eMIlRpqZf8
	aSaqnEyIoI3bVzhiYMRGsXTRFkIHEXBcTbECE9sY70gv/4cvFvg5j2BjHmP00HeNNSXNttg2+/I
	NF9CRd+M=
X-Received: by 2002:a05:6a00:a8d:b0:8e1:899b:ebf8 with SMTP id d2e1a72fcca58-8f274c09de1mr607282b3a.5.1797907957533;
        Mon, 21 Dec 2026 18:52:37 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:37 -0800 (PST)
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
Subject: [PATCH v6 15/15] mm/swap: bound synchronous discard to one cluster per swap type
Date: Tue, 22 Dec 2026 10:50:55 +0800
Message-ID: <20261222102026.16f384397572-16-lianux.mm@gmail.com>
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

A failed order-0 allocation can drain a discard list while other
tasks keep adding work. Process one cluster, then give the allocator
a chance to use it. Let the worker drain the rest.

Walk the priority-ordered array including full devices. Pin one
candidate before dropping swapon_rwsem and recheck its list under
the device lock. An empty list costs no discard budget. A returned
cluster consumes that type's budget for this folio even if a peer
takes the cluster first. Track types because queue indices may
change while I/O runs.

Adapt the foreground bound from Kairui Song and Lian Wang's v5
series to the flat swap queue.

Link: https://lore.kernel.org/all/ed722bf572f44133ee44f5b2c3d90f53b99f38e2.1795439990.git.lianux.mm@gmail.com/
Co-developed-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 mm/swapfile.c | 80 ++++++++++++++++++++++++++++++++-------------------
 1 file changed, 50 insertions(+), 30 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 9ab45e3050e7..f27ef5649bbf 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -905,22 +905,14 @@ static bool swap_device_discard_one_cluster(struct swap_info_struct *si)
 	return true;
 }
 
-static bool swap_do_scheduled_discard(struct swap_info_struct *si)
-{
-	bool done = false;
-
-	while (swap_device_discard_one_cluster(si))
-		done = true;
-	return done;
-}
-
 static void swap_discard_work(struct work_struct *work)
 {
 	struct swap_info_struct *si;
 
 	si = container_of(work, struct swap_info_struct, discard_work);
 
-	swap_do_scheduled_discard(si);
+	while (swap_device_discard_one_cluster(si))
+		cond_resched();
 }
 
 static void swap_users_ref_free(struct percpu_ref *ref)
@@ -1594,33 +1586,56 @@ static void swap_alloc_entry(struct folio *folio)
 }
 
 /*
- * Discard pending clusters in a synchronized way when under high pressure.
- * Return: true if any cluster is discarded.
+ * Return a referenced, discard-capable device in priority order. A full
+ * device can have pending discards, so scan all devices in the queue.
  */
-static bool swap_sync_discard(void)
+static struct swap_info_struct *
+swap_queue_get_discard_device(unsigned long skip_types)
 {
-	bool ret = false;
-	struct swap_info_struct *si, *next;
+	const unsigned long flags = SWP_WRITEOK | SWP_PAGE_DISCARD;
+	struct swap_info_struct *si;
+	unsigned int i;
 
 	percpu_down_read(&swapon_rwsem);
-start_over:
-	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
-		if (!(si->flags & SWP_PAGE_DISCARD))
+	for (i = 0; i < swap_queue.nr_devs; i++) {
+		si = swap_queue.devs[i];
+		if (skip_types & BIT(si->type))
+			continue;
+		if ((READ_ONCE(si->flags) & flags) != flags)
+			continue;
+		/* Recheck under si->lock when removing the cluster. */
+		if (list_empty(&si->discard_clusters))
 			continue;
-		percpu_up_read(&swapon_rwsem);
 		if (get_swap_device_info(si)) {
-			ret = swap_do_scheduled_discard(si);
-			put_swap_device(si);
+			percpu_up_read(&swapon_rwsem);
+			return si;
 		}
-		if (ret)
-			return true;
-
-		percpu_down_read(&swapon_rwsem);
-		if (plist_node_empty(&next->list))
-			goto start_over;
 	}
 	percpu_up_read(&swapon_rwsem);
+	return NULL;
+}
+
+/*
+ * Process at most one pending cluster. Track swap types across I/O since
+ * queue indices can change while the topology lock is dropped. An empty
+ * list only rules out that device for the current scan.
+ */
+static bool swap_queue_discard_one_cluster(unsigned long *discarded_types)
+{
+	unsigned long checked_types = *discarded_types;
+	struct swap_info_struct *si;
+
+	while ((si = swap_queue_get_discard_device(checked_types))) {
+		unsigned long bit = BIT(si->type);
+		bool done = swap_device_discard_one_cluster(si);
 
+		put_swap_device(si);
+		if (done) {
+			*discarded_types |= bit;
+			return true;
+		}
+		checked_types |= bit;
+	}
 	return false;
 }
 
@@ -1925,12 +1940,17 @@ int folio_alloc_swap(struct folio *folio)
 		}
 	}
 
-again:
 	swap_alloc_entry(folio);
 
 	if (!order && unlikely(!folio_test_swapcache(folio))) {
-		if (swap_sync_discard())
-			goto again;
+		unsigned long discarded_types = 0;
+
+		/* Retry once per swap type that returned a cluster. */
+		while (swap_queue_discard_one_cluster(&discarded_types)) {
+			swap_alloc_entry(folio);
+			if (folio_test_swapcache(folio))
+				break;
+		}
 	}
 
 	/* Need to call this even if allocation failed, for MEMCG_SWAP_FAIL. */

