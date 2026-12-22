Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907892;
	b=a6gP09khdVkUVXypocHSXJkVpTf1h9xA8QDqYTPhAeO7+9e8FK2yOBuZT3AieVCuW8mn
	 9N3kdVxEeXizwefinjx/p8wAZQUa0Z8RmAQDCAs1vcoTt7Bfi+dmUutFq7AwRXLsfeYmT
	 D6B7lk7UkaIUhfoenuDSCydh0ecHIIJzTXMRqRxFopsJocIz9LWQ1xRH4+Dsy0RB5U8bW
	 7nLIVuFbjvQoQfjZ2cI35ljPbPXGFfwl8AjbEcj69di9FZ0hhjnJQhxPxq4IFYPFshf5j
	 GFjYRhS7/RSgsjkP4CtgamTNm7qxBNr+g2ZgcHNRdwBxU8pdzMIpYU/Dokq9+NMerbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=H/pDc7G6t73XWuxGa9yXWqodW7y0WRDbnrsAJgGdk1k=;
	b=LAQVkd8AGaiTIc4AnLl8tV09iVRtYAFayrZXzSGpxl3yQuyLdU3Dm7dzaDEkpQjfg8k+
	 hN6eJelCFfW4t2bjNpL3xApj8+Xrz/1otkGktD+IK+OBl9g/v199A1ohFNy+5WqC5j7tp
	 SmiZwRAVLxxxxnaMWLT7s0AbWWd/MDf02SiMXAzoSY9s4mTSf6IqyHo6sJaU4zmAOkHgW
	 WxugN/PoqpSuih/LiDiORXrg3XUH27WpMryFF6X13krjOB1lA1IDgYEf2mt/dZGndII82
	 PBpz+aSzjWTjYkDYhUUvT6PRDerFOyo6kTrbaVqIqbbnbX9kqO99ftVu2/LIAcWhdkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p5AfR/Un";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F31606A333
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F31606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5AfR/Un
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f242854902so290303b3a.1
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907890; x=1798512690; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H/pDc7G6t73XWuxGa9yXWqodW7y0WRDbnrsAJgGdk1k=;
        b=p5AfR/UnbHS7ey0lW8ld0F1yY2AczrQQit6RbSN7Ccc0xtYWv2QSXJNFavzylGRXyc
         swqpOP5+K0d+13FEuRY4CU6YHhWCQC/yNKSNyplpfRbD9LHLAlIincPn2OK5ee8eVu/b
         vTER8dO6Dbx9QAEWw09SDhOn5TLOxrae0QFhoJcZzdoUp3gjksdgvQT42dzHd0xMVlPH
         LW3Kmddd9GV/dU9TNg3Q3kAY2sDkimI6vkYJ36haf9GTVFo3x5nhbuTVz/OgOMa+jy3y
         DWXmrIID4SRZV3suyDuezXbhl6yPQW6duoubkzWcZeTupQ55vwm/b/Bitv67P3mfZHyV
         QUgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907890; x=1798512690;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H/pDc7G6t73XWuxGa9yXWqodW7y0WRDbnrsAJgGdk1k=;
        b=LuFY+jK8OYXieDohOwNZxF0X51jKyQ4MGDxsNne+uAIeAUDoNPFtVFheXNOofhqbVH
         r6qYkFqKJcdKOh5VT13+QBwlENy3HKsZUrCFwZPyhBPhU2k9lc0TrxMrxTRRRh7PRkLP
         oxJydGmLXKtolWUp7TDrdmYbbOc70QJAIm9GGKXIpG6evVAQ5+qtlvs/v51VE5chWcZt
         pZPEni9vcPTploapSLknPDxK3EiNm4Not9r2xId46Pnp+8xQXegDUOCVXu5jUELnvB5J
         fXmBDNJqjfBhaFWbf8Zh0Q/pumxHO4VfPclAbTB1VZMiwvPc5K/Ce1vefOr03tacETVu
         7Nuw==
X-Forwarded-Encrypted: i=1; AL+hErGvUoa78uGVwf8S3pc5x+eHSMMbbDIRYbeu6wBxpRmvWO7KySi9RKemtYDFzjUq68CbRWVwvr9o2BH+niGedeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQTo0klE6dWnbRn5JT3MougU2VcxQaAyNU+LgsDgOi53e/Wvbu
	D964bQObSmunziCWVXv5JOBeroy8FzUuy/aMb3LHK6fsfs5jOrPCoAuA
X-Gm-Gg: AZFdTZezZylQoReL/3x0pM499AaFPfEQA8sWhSIZLtCQ3uztBxr3E/RfZR4aFY2Z390
	f0mfgnA0PfwJp4sJiiNwoD1riLtPSN/3wSmToPkfiiRxUaqwUZzHNcVhW+6K/HxGmiZS8NJ5eLY
	+oQbF1yQfegl+5prl5tQMnQld+4L46/R8PJEffUyovBOmQ1VDj3C3h4lud/J9pdKT6PXVCbFlEQ
	CAAn/VB6OrUoyPLiMoESSOdl+405aRYAGyyFX0x43tD3MLozzeQdVPHuEBIZCQxN+c8ItXsII4z
	5NSwbUjpzwfZ9fnN1VZq47UypWx1yFEgU6FGkv4hyDuIxvSZTBgNU5V3ozmL0iXY9lDSFbKgGIl
	DpQFst47F9I4NNslw8T6PXiQw8bT/qEFIakd7NvkEseaXXX5dUprk62kRgyF7DAjs4C45FssO5h
	y6ztAICYw6PJc8wdWft1Wh3WlA6M11MdKlRpW3wOEGJl1lpiXdNzTrzlEMO5wDcTx4LfZT8pMOP
	W33BAh1Jpb8FqaPIEoXJ5YYiGr3RNe3ytd8Bf975XWTdRpx0+Hn34P7L1oqkHT0/lmmWYmiJzSZ
	3HMIuZPSmM3NnSUxxqAsxa3Ox1Tr80akW3CMi3J/ZIOmj3K4wcC0xFAKthFUfLIfkbdktLDhhes
	GTqP9Fk8=
X-Received: by 2002:a05:6a00:844:b0:8f2:3d03:83e5 with SMTP id d2e1a72fcca58-8f274df6e7dmr553335b3a.58.1797907890370;
        Mon, 21 Dec 2026 18:51:30 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:30 -0800 (PST)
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
Subject: [PATCH v6 04/15] mm/swap: clean up and document swap device availability flag locking
Date: Tue, 22 Dec 2026 10:50:44 +0800
Message-ID: <20261222102026.16f384397572-5-lianux.mm@gmail.com>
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

Narrow the lock scopes in swap_device_enable() and swap_device_disable(),
drop the swapon boolean from add_to_avail_list(), and document the flag
lifetime and locking rules in include/linux/swap.h.

Before:
- swap_device_enable() held swap_lock and si->lock across nr_swap_pages,
  total_swap_pages, swap_active_head, setting SWP_WRITEOK, and
  add_to_avail_list(si, true).
- swap_device_disable() held swap_lock and si->lock across
  del_from_avail_list(si, true), swap_active_head removal, nr_swap_pages,
  and total_swap_pages.

After:
- Setting or clearing SWP_WRITEOK still holds all three locks in order:
  swap_lock, si->lock, and swap_avail_lock. Any reader holding any one of
  those locks remains serialized with SWP_WRITEOK transitions. After
  clearing SWP_WRITEOK, swapoff takes and releases each cluster lock to
  drain operations that may have seen the flag set.
- swap_active_head, total_swap_pages, and nr_swap_pages updates stay
  under swap_lock, while si->lock is released right after the SWP_WRITEOK
  transition because si->lock only protects per-device cluster lists and
  SWP_WRITEOK checks in isolate_lock_cluster().
- add_to_avail_list() runs outside swap_lock under swap_avail_lock and
  rechecks SWP_WRITEOK and SWAP_USAGE_OFFLIST_BIT. If a concurrent
  swapoff clears SWP_WRITEOK first, add_to_avail_list() skips adding; if
  add_to_avail_list() runs first, swapoff removes the entry under
  swap_avail_lock.

Suggested-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 include/linux/swap.h | 25 +++++++++++++---------
 mm/swapfile.c        | 51 +++++++++++++++++++++++++-------------------
 2 files changed, 44 insertions(+), 32 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index a3a98dc474c3..e1589b995bd2 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -188,6 +188,20 @@ struct swap_extent {
 	((offsetof(union swap_header, magic.magic) - \
 	  offsetof(union swap_header, info.badpages)) / sizeof(int))
 
+/*
+ * Most flags are immutable while the device is active. Teardown clears
+ * SWP_ACTIVATED after draining allocations and live references.
+ *
+ * - SWP_USED reserves the descriptor under swap_lock. A failed swapon
+ *   or a completed swapoff clears it so the descriptor can be reused.
+ * - SWP_WRITEOK updates take swap_lock, si->lock and
+ *   swap_avail_lock, in that order. Readers holding any one of these
+ *   locks serialize with the update.
+ *   Cluster locks are taken separately. After clearing SWP_WRITEOK,
+ *   swapoff takes and releases each cluster lock to wait for users
+ *   that may have seen the flag set. This does not wait for pending I/O.
+ * - SWP_HIBERNATION pins the device under swap_lock.
+ */
 enum {
 	SWP_USED	= (1 << 0),	/* is slot in swap_info[] used? */
 	SWP_WRITEOK	= (1 << 1),	/* ok to write to this swap?	*/
@@ -255,16 +269,7 @@ struct swap_info_struct {
 	struct block_device *bdev;	/* swap device or bdev of swap file */
 	struct file *swap_file;		/* seldom referenced */
 	struct completion comp;		/* seldom referenced */
-	spinlock_t lock;		/*
-					 * protect map scan related fields like
-					 * inuse_pages and all cluster lists.
-					 * Other fields are only changed
-					 * at swapon/swapoff, so are protected
-					 * by swap_lock. changing flags need
-					 * hold this lock and swap_lock. If
-					 * both locks need hold, hold swap_lock
-					 * first.
-					 */
+	spinlock_t lock;		/* Protects cluster lists and SWP_WRITEOK */
 	struct work_struct discard_work; /* discard worker */
 	struct work_struct reclaim_work; /* reclaim worker */
 	struct list_head discard_clusters; /* discard clusters list */
diff --git a/mm/swapfile.c b/mm/swapfile.c
index ad694890359c..46f7eebfce2d 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1270,11 +1270,11 @@ static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
 
 	if (swapoff) {
 		/*
-		 * Forcefully remove it. Clear the SWP_WRITEOK flags for
-		 * swapoff here so it's synchronized by both si->lock and
-		 * swap_avail_lock, to ensure the result can be seen by
-		 * add_to_avail_list.
+		 * Forcefully remove it. Clear SWP_WRITEOK for swapoff under
+		 * swap_lock, si->lock, and swap_avail_lock so the update is
+		 * visible to add_to_avail_list() and isolate_lock_cluster().
 		 */
+		lockdep_assert_held(&swap_lock);
 		lockdep_assert_held(&si->lock);
 		si->flags &= ~SWP_WRITEOK;
 		atomic_long_or(SWAP_USAGE_OFFLIST_BIT, &si->inuse_pages);
@@ -1299,21 +1299,21 @@ static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
 }
 
 /* SWAP_USAGE_OFFLIST_BIT can only be cleared by this helper. */
-static void add_to_avail_list(struct swap_info_struct *si, bool swapon)
+static void add_to_avail_list(struct swap_info_struct *si)
 {
 	long val;
 	unsigned long pages;
 
 	spin_lock(&swap_avail_lock);
 
-	/* Corresponding to SWP_WRITEOK clearing in del_from_avail_list */
-	if (swapon) {
-		lockdep_assert_held(&si->lock);
-		si->flags |= SWP_WRITEOK;
-	} else {
-		if (!(READ_ONCE(si->flags) & SWP_WRITEOK))
-			goto skip;
-	}
+	/*
+	 * Add the device to the avail list if SWP_WRITEOK is set and
+	 * SWAP_USAGE_OFFLIST_BIT is still set. Swapoff clears
+	 * SWP_WRITEOK first, so the device won't be re-added after
+	 * swapoff starts unless swap_device_enable() re-enables it.
+	 */
+	if (!(READ_ONCE(si->flags) & SWP_WRITEOK))
+		goto skip;
 
 	if (!(atomic_long_read(&si->inuse_pages) & SWAP_USAGE_OFFLIST_BIT))
 		goto skip;
@@ -1369,7 +1369,7 @@ static void swap_usage_sub(struct swap_info_struct *si, unsigned int nr_entries)
 	 * add it to the plist.
 	 */
 	if (unlikely(val & SWAP_USAGE_OFFLIST_BIT))
-		add_to_avail_list(si, false);
+		add_to_avail_list(si);
 }
 
 static void swap_range_alloc(struct swap_info_struct *si,
@@ -3141,14 +3141,19 @@ static int setup_swap_extents(struct swap_info_struct *sis,
 static void swap_device_enable(struct swap_info_struct *si)
 {
 	spin_lock(&swap_lock);
+
 	spin_lock(&si->lock);
+	spin_lock(&swap_avail_lock);
+	si->flags |= SWP_WRITEOK;
+	spin_unlock(&swap_avail_lock);
+	spin_unlock(&si->lock);
+
 	atomic_long_add(si->pages, &nr_swap_pages);
 	total_swap_pages += si->pages;
 	plist_add(&si->list, &swap_active_head);
-	/* Add back to available list */
-	add_to_avail_list(si, true);
-	spin_unlock(&si->lock);
 	spin_unlock(&swap_lock);
+
+	add_to_avail_list(si);
 }
 
 static int swap_device_disable(struct address_space *mapping,
@@ -3182,12 +3187,14 @@ static int swap_device_disable(struct address_space *mapping,
 	}
 	vm_unacct_memory(si->pages);
 
+	/* Serialize with the WRITEOK check in isolate_lock_cluster(). */
 	spin_lock(&si->lock);
 	del_from_avail_list(si, true);
+	spin_unlock(&si->lock);
+
 	plist_del(&si->list, &swap_active_head);
-	atomic_long_sub(si->pages, &nr_swap_pages);
 	total_swap_pages -= si->pages;
-	spin_unlock(&si->lock);
+	atomic_long_sub(si->pages, &nr_swap_pages);
 
 	end = ALIGN(si->max, SWAPFILE_CLUSTER);
 unlock:
@@ -3196,10 +3203,10 @@ static int swap_device_disable(struct address_space *mapping,
 		return err;
 
 	/*
-	 * Called after clearing SWP_WRITEOK, ensures cluster_alloc_range
-	 * sees the updated flags, so there will be no more allocations.
+	 * The swap allocator doesn't take swap_lock. Looping through every
+	 * cluster lock after clearing SWP_WRITEOK ensures that allocators see
+	 * the updated flag and that no allocation remains in flight.
 	 */
-	BUG_ON(si->flags & SWP_WRITEOK);
 	for (offset = 0; offset < end; offset += SWAPFILE_CLUSTER) {
 		ci = swap_cluster_lock(si, offset);
 		swap_cluster_unlock(ci);

