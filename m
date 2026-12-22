Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907940;
	b=pApaZaHVy7DsLQpxXTkQB8GxP9yngvWnnIttXtjF8Sxkp3hSjgfC803ACBZ56ZUPX4lp
	 rd9oa1LBiSmByNU486NuUgtlvWByxhGzanmICiDrKs8prn+9tBQnKEFCLosiY1jUgycQl
	 WQZ4CHRwx035savnPwKENcyX285FeucH8XRUu2hsliU5qa/TvtpXAE5+TlG5jDNrbf4jM
	 USdG5XIEpUolrD2EEA7HwqyLV7PPHX0ausSdxs3h2fFV7HH3CsaRD21+BjYvqatiCS+IB
	 qVBcsyDRHHXIGVncz4XbQkogJZS82nswrgHLJZYtvMPy5/D1Mj72VUqcPCMCRMEk7Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=daU2CpvIjObdoDvOwGUGbM6hYN9LHTabuYoW53lblN4=;
	b=By/Nz5fmiGlSHrDL7zeWP8AYLWMOKM32IeobHXUhZ1VUJo3/0VXzJQ7PUZCvkC6HpCmX
	 lUiuVblYKPQf5TdgbARBqBjQt/ohu1MhdpQ+znNk9vSKmmlLLyCD0t3w8idcPE2Im0n1Q
	 rVuAb3i+0jtavgWWem0Qb2JuX9tzOGF3G75qaEu1pHFEpxtc4jJnF67znEj+2u83CEho9
	 gI36PLBJX+tkkbTOB2iSdgl7CoTScTnvYXp0Y7gjKOJ1pOxS6+FENUw4lVabhS8InEDFP
	 hOo2auTUVjt2iRqjNTHJk4Aj57TmTuWL5c9hxPwJ0L2vHX7ik4c3obAWBC64YbMA26Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCnBqXhW;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD29606A336
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD29606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCnBqXhW
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b586179dso162782a12.1
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907939; x=1798512739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=daU2CpvIjObdoDvOwGUGbM6hYN9LHTabuYoW53lblN4=;
        b=jCnBqXhWLFx5bUSdxeYhN1GiihAGlKV1dCXxeD10/wqUmYYM2dIVmURNpN++7XWXGt
         LekhfVM3FD6j79HkMTj4OjZD61a1jWRb+7nvoocEFrUAPBtsuYJRD+4GwJmbLjSHJ7eg
         qOie6m9NyGzyFvv5U5nQmZhJyCaDICiGNhA5OhxFWVCSlelQqPGtkwdeMSK5uo8B4oyM
         /4aiZBrvjnP1LcKQDmEh26xXZgoR/avPScpvF7NhC3nRQ/YRe9hneUzzokIUqoLIyc3x
         5O+42QYLm9PCgzykRrxUausJNmI+waqtr/MQtf7LfSMlMIr2e738yDwT1b6oud+uGwMl
         UkZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907939; x=1798512739;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=daU2CpvIjObdoDvOwGUGbM6hYN9LHTabuYoW53lblN4=;
        b=yB9JpPLEW6tX5RHXwVz8PHrkOkAnJQicjmefSqyH12At/f79Z60mzx9AZfCNJgvE30
         qZo0vyOjVFy1lmFAHa20bvUdBgXeO2oDZW1kBBPFZZGVAn/mTOpGMQAAVfb1m0uT5MtM
         RSR1zWLE4qXp7U2FaC2CI9Epcs+3Js2KoyIMFTCNxGv8X5QPZjLJ7RFHwtoIfo78mxaM
         /s8zvLClzZN640HD+SKQ0pBt0NaWHgX8/Xd7aA01a89Cj9YK91SCFLuqHOxHB0g6DQwf
         CwkknamRX7AhWTVYbAxM5JTqMf1Babst3aa6fnXdINb6G4gAsl+HGAViLG4QdR4KLbeD
         KOMg==
X-Forwarded-Encrypted: i=1; AL+hErGoPjxsCL4uTkXYDnsBQ844KqKL0ad9uImDN8iLwEQlXSBbzaqmoSuyjaGuC6bj+++FxzeKx/KIRrBgz5gAn8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQCW+A/fnh/AcqbnzoeOJIFZ0jsSd8ahtc/RzkDpkzYy6JWILa
	Zmg/9TuaE/6JAR9rLdctT2W3hime39BbCBV08ZB9nvTakx1OdV6jITdZGFb/nLOJMK4=
X-Gm-Gg: AZFdTZcDtrCR67NRUtLjaTflkeghEKQ4hQTOhF743V+OkKT95/xIXFQx610npi+xlks
	Yw9P+H3iGaCf59bfP1vJ4lDuElQq8mSJtndWIZg0bAgXiVENMBLBnShS7XxvtTEj3lh0s/xpUKB
	bnHiaQdHPTAuuMEdjhxQdVpF7a6GEybtB4xnSAW2pX4DTeQc5lDoO0SRz8nsANB8fgiEB2exZ5c
	qti8UHfOE1tKLh4a2wBHZximvWvcVj+BkvPCS9VQWS4nvMdAfEP7bjO+jzF4eqZBh6Yk7wwAwDY
	FUWrP/ZvExb9pBmT1qena43grw2FbFv5Zpe+E9WknbqOJWP+Qvfw871TguEgDWv+dHK4S1Rmhsc
	PpRPT9HUBczs5gxLui/YEEYUZijknXg08oVQWui8E8CjXSfGVqFfT+oiE66AqgKctvPw1UrMaTi
	W4THrx45fXBPQITFyWYC1R8vBy/9yAjjh6G5l0YobdodMDVl/Q7tpXUZIZ0K9rHVS4cWy7w9q8X
	aewLdE3apjkyVrpofyGMNbk2CIS18f6SQxEdGqxG2lGgsMxpjqsO4JTXVaKpyoXcKvD0tbjiYrf
	AmBPQMNyncoRntjcrWyfYTU+NJb7fPgbuinkR/8Tc18Qxgwp3VZL0KCFF8YLRxAnW5TAqH5aRJj
	SYtTEQRc=
X-Received: by 2002:a17:90b:4a46:b0:3b3:fe38:d8e1 with SMTP id 98e67ed59e1d1-3bbadc41f40mr1193167a91.46.1797907939176;
        Mon, 21 Dec 2026 18:52:19 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:18 -0800 (PST)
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
Subject: [PATCH v6 12/15] mm/swap: remove available list
Date: Tue, 22 Dec 2026 10:50:52 +0800
Message-ID: <20261222102026.16f384397572-13-lianux.mm@gmail.com>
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

The allocator now selects devices from the flat swap queue. Move the
last reader of swap_avail_head, __folio_throttle_swaprate(), to the
priority-ordered swap_active_head. Skip unavailable devices and
devices without a backing block device. Use a read trylock on
swapon_rwsem so callers such as GFP_TRANSHUGE_LIGHT can avoid
waiting for a swapon or swapoff writer.

Remove swap_avail_head, si->avail_list and their plist maintenance.
Keep swap_avail_lock to serialize changes to the device state and
its bit in swap_queue.avail_mask. SWP_WRITEOK transitions also hold
the swapon_rwsem writer and si->lock.

Name the state bit SWAP_USAGE_UNAVAIL_BIT since both full and disabled
devices are ineligible. Distinguish swap_device_mark_available() and
swap_device_mark_unavailable(), which check and update device state,
from the queue helpers that only set or clear the availability bit.

Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 include/linux/swap.h |   1 -
 mm/swapfile.c        | 126 ++++++++++++++++---------------------------
 2 files changed, 45 insertions(+), 82 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index fdd53d35e59c..f9d60601d609 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -281,7 +281,6 @@ struct swap_info_struct {
 	struct work_struct discard_work; /* discard worker */
 	struct work_struct reclaim_work; /* reclaim worker */
 	struct list_head discard_clusters; /* discard clusters list */
-	struct plist_node avail_list;   /* entry in swap_avail_head */
 	const struct swap_ops *ops;
 };
 
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 36e1359b446c..f809799f0866 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -89,18 +89,12 @@ static const char Bad_offset[] = "Bad swap offset entry ";
 static PLIST_HEAD(swap_active_head);
 
 /*
- * all available (active, not full) swap_info_structs
- * protected with swap_avail_lock, ordered by priority.
- * This is used by folio_alloc_swap() instead of swap_active_head
- * because swap_active_head includes all swap_info_structs,
- * but folio_alloc_swap() doesn't need to look at full ones.
- * This uses its own lock instead of swapon_rwsem because when a
- * swap_info_struct changes between not-full/full, it needs to
- * add/remove itself to/from this list, but the swap_info_struct->lock
- * is held and the locking order requires swapon_rwsem to be taken
- * before any swap_info_struct->lock.
+ * Protects swap_queue.avail_mask and SWAP_USAGE_UNAVAIL_BIT transitions
+ * (and is held alongside swapon_rwsem and si->lock for SWP_WRITEOK
+ * transitions). This uses its own spinlock instead of swapon_rwsem because
+ * full/non-full transitions occur under si->lock / ci->lock, and the lock
+ * order requires swapon_rwsem before si->lock.
  */
-static PLIST_HEAD(swap_avail_head);
 static DEFINE_SPINLOCK(swap_avail_lock);
 
 struct swap_info_struct *swap_info[MAX_SWAPFILES];
@@ -163,20 +157,13 @@ static struct swap_info_struct *swap_entry_to_info(swp_entry_t entry)
 }
 
 /*
- * Use the second highest bit of inuse_pages counter as the indicator
- * if one swap device is on the available plist, so the atomic can
- * still be updated arithmetically while having special data embedded.
- *
- * inuse_pages counter is the only thing indicating if a device should
- * be on avail_lists or not (except swapon / swapoff). By embedding the
- * off-list bit in the atomic counter, updates no longer need any lock
- * to check the list status.
- *
- * This bit will be set if the device is not on the plist and not
- * usable, will be cleared if the device is on the plist.
+ * A full or disabled device has the unavailable bit set in inuse_pages.
+ * This lets the slot accounting paths detect availability transitions
+ * with the same atomic operation that updates the count. Serialize the
+ * transition and the corresponding queue bit with swap_avail_lock.
  */
-#define SWAP_USAGE_OFFLIST_BIT (1UL << (BITS_PER_TYPE(atomic_long_t) - 2))
-#define SWAP_USAGE_COUNTER_MASK (~SWAP_USAGE_OFFLIST_BIT)
+#define SWAP_USAGE_UNAVAIL_BIT	BIT(BITS_PER_LONG - 2)
+#define SWAP_USAGE_COUNTER_MASK	(~SWAP_USAGE_UNAVAIL_BIT)
 static long swap_usage_in_pages(struct swap_info_struct *si)
 {
 	return atomic_long_read(&si->inuse_pages) & SWAP_USAGE_COUNTER_MASK;
@@ -267,7 +254,7 @@ static void swap_queue_rebuild(void)
 		swap_queue.dev_group[nr_devs] = nr_groups - 1;
 		si->queue_idx = nr_devs;
 		if (!(atomic_long_read(&si->inuse_pages) &
-		      SWAP_USAGE_OFFLIST_BIT))
+		      SWAP_USAGE_UNAVAIL_BIT))
 			avail_mask |= BIT(nr_devs);
 		nr_devs++;
 	}
@@ -281,13 +268,13 @@ static void swap_queue_rebuild(void)
 	swap_queue_reset_rr_heads(nr_groups);
 }
 
-static inline void swap_queue_clear_avail(struct swap_info_struct *si)
+static inline void swap_queue_clear_avail_bit(struct swap_info_struct *si)
 {
 	lockdep_assert_held(&swap_avail_lock);
 	clear_bit(si->queue_idx, &swap_queue.avail_mask);
 }
 
-static inline void swap_queue_set_avail(struct swap_info_struct *si)
+static inline void swap_queue_set_avail_bit(struct swap_info_struct *si)
 {
 	lockdep_assert_held(&swap_avail_lock);
 	set_bit(si->queue_idx, &swap_queue.avail_mask);
@@ -1441,8 +1428,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	return found;
 }
 
-/* SWAP_USAGE_OFFLIST_BIT can only be set by this helper. */
-static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
+/* Stop allocation on swapoff, or if the device is still full. */
+static void swap_device_mark_unavailable(struct swap_info_struct *si, bool swapoff)
 {
 	unsigned long pages;
 
@@ -1450,73 +1437,56 @@ static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
 
 	if (swapoff) {
 		/*
-		 * Forcefully remove it. Clear SWP_WRITEOK for swapoff under
-		 * swapon_rwsem (write), si->lock, and swap_avail_lock so the
-		 * update is visible to add_to_avail_list() and
-		 * isolate_lock_cluster().
+		 * Serialize the WRITEOK change with re-enabling allocation
+		 * after a slot is freed and with isolate_lock_cluster().
 		 */
 		lockdep_assert_held_write(&swapon_rwsem);
 		lockdep_assert_held(&si->lock);
 		si->flags &= ~SWP_WRITEOK;
-		atomic_long_or(SWAP_USAGE_OFFLIST_BIT, &si->inuse_pages);
+		atomic_long_or(SWAP_USAGE_UNAVAIL_BIT, &si->inuse_pages);
 	} else {
-		/*
-		 * If not called by swapoff, take it off-list only if it's
-		 * full and SWAP_USAGE_OFFLIST_BIT is not set (strictly
-		 * si->inuse_pages == pages), any concurrent slot freeing,
-		 * or device already removed from plist by someone else
-		 * will make this return false.
-		 */
+		/* A concurrent free or an earlier transition aborts the update. */
 		pages = si->pages;
 		if (!atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
-					     pages | SWAP_USAGE_OFFLIST_BIT))
+					     pages | SWAP_USAGE_UNAVAIL_BIT))
 			goto skip;
 	}
 
-	swap_queue_clear_avail(si);
-	plist_del(&si->avail_list, &swap_avail_head);
+	swap_queue_clear_avail_bit(si);
 
 skip:
 	spin_unlock(&swap_avail_lock);
 }
 
-/* SWAP_USAGE_OFFLIST_BIT can only be cleared by this helper. */
-static void add_to_avail_list(struct swap_info_struct *si)
+/* Restore eligibility only if the device is writable and has space. */
+static void swap_device_mark_available(struct swap_info_struct *si)
 {
 	long val;
 	unsigned long pages;
 
 	spin_lock(&swap_avail_lock);
 
-	/*
-	 * Add the device to the avail list if SWP_WRITEOK is set and
-	 * SWAP_USAGE_OFFLIST_BIT is still set. Swapoff clears
-	 * SWP_WRITEOK first, so the device won't be re-added after
-	 * swapoff starts unless swap_device_enable() re-enables it.
-	 */
+	/* A concurrent slot free must respect the swapoff transition. */
 	if (!(READ_ONCE(si->flags) & SWP_WRITEOK))
 		goto skip;
 
-	if (!(atomic_long_read(&si->inuse_pages) & SWAP_USAGE_OFFLIST_BIT))
+	if (!(atomic_long_read(&si->inuse_pages) & SWAP_USAGE_UNAVAIL_BIT))
 		goto skip;
 
-	val = atomic_long_fetch_and_relaxed(~SWAP_USAGE_OFFLIST_BIT, &si->inuse_pages);
+	val = atomic_long_fetch_and_relaxed(~SWAP_USAGE_UNAVAIL_BIT, &si->inuse_pages);
 
 	/*
-	 * When device is full and device is on the plist, only one updater will
-	 * see (inuse_pages == si->pages) and will call del_from_avail_list. If
-	 * that updater happen to be here, just skip adding.
+	 * A concurrent allocation may have filled the device while the
+	 * bit was set. Restore it unless a slot was freed in the meantime.
 	 */
 	pages = si->pages;
 	if ((val & SWAP_USAGE_COUNTER_MASK) == pages) {
-		/* Just like the cmpxchg in del_from_avail_list */
 		if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
-					    pages | SWAP_USAGE_OFFLIST_BIT))
+					    pages | SWAP_USAGE_UNAVAIL_BIT))
 			goto skip;
 	}
 
-	swap_queue_set_avail(si);
-	plist_add(&si->avail_list, &swap_avail_head);
+	swap_queue_set_avail_bit(si);
 
 skip:
 	spin_unlock(&swap_avail_lock);
@@ -1531,13 +1501,10 @@ static void swap_device_inuse_add(struct swap_info_struct *si,
 {
 	long inuse_pages;
 
-	/*
-	 * If device is full, and SWAP_USAGE_OFFLIST_BIT is not set,
-	 * remove it from the plist.
-	 */
+	/* Only the transition to full needs to update the queue. */
 	inuse_pages = atomic_long_add_return_relaxed(nr_entries, &si->inuse_pages);
 	if (unlikely(inuse_pages == si->pages)) {
-		del_from_avail_list(si, false);
+		swap_device_mark_unavailable(si, false);
 		if (vm_swap_full())
 			schedule_work(&si->reclaim_work);
 	}
@@ -1573,13 +1540,10 @@ static void swap_device_inuse_sub(struct swap_info_struct *si, unsigned long off
 	smp_wmb();
 	atomic_long_add(nr_entries, &nr_swap_pages);
 
-	/*
-	 * If device is not full, and SWAP_USAGE_OFFLIST_BIT is set,
-	 * add it back to the plist.
-	 */
+	/* A freed slot may make this device available again. */
 	inuse_pages = atomic_long_sub_return_relaxed(nr_entries, &si->inuse_pages);
-	if (unlikely(inuse_pages & SWAP_USAGE_OFFLIST_BIT))
-		add_to_avail_list(si);
+	if (unlikely(inuse_pages & SWAP_USAGE_UNAVAIL_BIT))
+		swap_device_mark_available(si);
 }
 
 static bool get_swap_device_info(struct swap_info_struct *si)
@@ -3257,7 +3221,7 @@ static void __swap_device_enable_locked(struct swap_info_struct *si)
 
 	atomic_long_add(si->pages, &nr_swap_pages);
 	total_swap_pages += si->pages;
-	add_to_avail_list(si);
+	swap_device_mark_available(si);
 }
 
 static void swap_device_enable(struct swap_info_struct *si)
@@ -3300,7 +3264,7 @@ static int swap_device_disable(struct address_space *mapping,
 
 	/* Serialize with the WRITEOK check in isolate_lock_cluster(). */
 	spin_lock(&si->lock);
-	del_from_avail_list(si, true);
+	swap_device_mark_unavailable(si, true);
 	spin_unlock(&si->lock);
 
 	plist_del(&si->list, &swap_active_head);
@@ -3627,7 +3591,6 @@ static struct swap_info_struct *alloc_swap_info(void)
 	}
 	p->swap_extent_root = RB_ROOT;
 	plist_node_init(&p->list, 0);
-	plist_node_init(&p->avail_list, 0);
 	p->flags = SWP_USED;
 	percpu_up_write(&swapon_rwsem);
 	if (defer) {
@@ -3635,7 +3598,7 @@ static struct swap_info_struct *alloc_swap_info(void)
 		kvfree(defer);
 	}
 	spin_lock_init(&p->lock);
-	atomic_long_set(&p->inuse_pages, SWAP_USAGE_OFFLIST_BIT);
+	atomic_long_set(&p->inuse_pages, SWAP_USAGE_UNAVAIL_BIT);
 	init_completion(&p->comp);
 
 	return p;
@@ -4040,7 +4003,6 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	 */
 	si->prio = prio;
 	si->list.prio = -si->prio;
-	si->avail_list.prio = -si->prio;
 	/* Publish the file, live reference and writable state together. */
 	percpu_down_write(&swapon_rwsem);
 	si->swap_file = swap_file;
@@ -4172,14 +4134,16 @@ void __folio_throttle_swaprate(struct folio *folio, gfp_t gfp)
 	if (current->throttle_disk)
 		return;
 
-	spin_lock(&swap_avail_lock);
-	plist_for_each_entry(si, &swap_avail_head, avail_list) {
-		if (si->bdev) {
+	if (!percpu_down_read_trylock(&swapon_rwsem))
+		return;
+	plist_for_each_entry(si, &swap_active_head, list) {
+		if (!(atomic_long_read(&si->inuse_pages) &
+		      SWAP_USAGE_UNAVAIL_BIT) && si->bdev) {
 			blkcg_schedule_throttle(si->bdev->bd_disk, true);
 			break;
 		}
 	}
-	spin_unlock(&swap_avail_lock);
+	percpu_up_read(&swapon_rwsem);
 }
 #endif
 

