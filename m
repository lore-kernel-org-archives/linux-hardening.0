Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907934;
	b=4fbb38iaP/2giNiP4ZASVJ+WqrEi0j/JNPTb95WuCVu8X+D8yFCcykmtNEC4gnmcLkOm
	 vZx3sEnexsKiYkx80FpZTzK697BIdP8Yg007kvT2ZC1/c2OKGmTp0GjfV2PT+dlx2JzE8
	 bY6L/poRHVUJH7KmKJemlNrZvbE5KS+q4QtLCq0T+5729HjyJU6lf2XDl+j1AWobC0JfQ
	 boUFClT5qsRP2Sy4XcKa84jPuQLRemmoamPFStPW2tHOu/nFwNhtFsh+HChTYRI4RqF7o
	 ZtlPvXeSZan+1Qq44/InZSBrrOohpv7pelSvEIkg3brnJg9MdDcGbdPH6TfBPwCkWkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FvyS1H5Xy7y73vd9jS1jkwutpZ58IdZHezO4mVQ0Two=;
	b=DaB7XaPhs4VZjSI1xn4ZJHXg99T3zyjRhAEgR/28PXumI9GwkLxLMok5/qCt3Kt+tU5c
	 FIP0RlL1uuFgBWHFDec+HgR0UUVThOmzZ7FwVPajndN47QuN5Z+8tvPecMmF2mAb+wvUO
	 0YALnrjUYm0Iknc/JOVBwqa4pz/SV0R2SeDRKp4mowGTUrTaXrKi5bjQQEyMGr0EPjVZM
	 QGJFGBrAubPfrGbk9xTkU3iB2IEqkAK3/aXVoCac++NDqzHALn1OwrPEhVLeNOItyoTeP
	 QJxs16zmxD6f0D0Daihh+Mm2kuUnHJOvu9jCEOGffHBniYb83fJCYO6Stf8+k3i6xsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8ZDfC5y;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE71606A333
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE71606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8ZDfC5y
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f156ce1844so193881b3a.1
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:52:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907933; x=1798512733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FvyS1H5Xy7y73vd9jS1jkwutpZ58IdZHezO4mVQ0Two=;
        b=H8ZDfC5y2VLHtbZ32HnxHWdIfYH+X2jhnZ1Vf27u/UqG4xCEKODJTA3mQF3Se6IECj
         GeZwbKoMTbEtc+YVh0Yd35S6HxUAXJm9TqB/08G6mmA57HriqsIg228w7lhR0w7R4948
         rrAe/kw/NA02yGRLgt3XUHL5Db5VmgWWDDMKmaxKuznVfEx4LrWPM+8DS6sonEG8sagW
         UfZgvYcluS114VDOlo4FS5n3XsHwJLEljy4mXoocFA9gGp9F63PJudorZV+iqxgQTU0f
         Z4tR+UxMGz27eg+NrMoxnQQbwRvQURwgo9/0WuiB9d/V0EaFymhysf5WpB6K7/2VsrDM
         KxZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907933; x=1798512733;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FvyS1H5Xy7y73vd9jS1jkwutpZ58IdZHezO4mVQ0Two=;
        b=DgYZpNRV1TMsdzSJbG82rB2MSBPtB+FSU93bc1U1BGa7Yiklbx2sWZJAZP73Qso0X3
         +l58bsvXlJhHvlZCldlbkvIopcJRA9xwHMdGIZsHgNtGc6tI5a7G4NJ1m3p5YQoNUxb2
         Ecg4jZByBgUSrbIZlfUETmfNUnxSzhB6sICriM2fG7FCWhHIW4CGq8eox5rnvoWmOpph
         IOITtTIo+q/VuBmicmM9WqmZA4Wnz3g6Fa3YJhJJJzt3dhsYS7ynhlzZOs94q4VjxRce
         b9jfKysbX5gQNMMQhb489B/rCeeUGhjm4R+anClOwuJLBgruLKq4ZLQqZwx0JDH88Yhf
         MA3g==
X-Forwarded-Encrypted: i=1; AL+hErGPaSiDFecIHOJihp63d355RCShMfLOPI8ER2pgbNj+eReP/Kx1aSxZQg8gGTKtIzjpPlxvFgfCuc+CG0otth4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyLjwpFiCN9CdWqrMZtTrx9LmkZJr18DxqTRklBu7y/x4cJliP
	wwdW77HeqIM/BTK/bUtQMr8k5eS5QACVNkvAWdQXM7xfA+6Wau6X0RtL
X-Gm-Gg: AZFdTZc5x6x0GdKV2dITq/IuOARuBxRTkvwx82O8FMgnneVGqbwAceUhuB8eP97VCEB
	FdCUrt2QS6O6aUa7ULoZiuZtPhPjCb+upasmYnM8xcO7mmmACq2Ps1TnC9CBEIesa/YFgx66G2y
	V8UmNv7QIEwY4Y4JBQdRmrDbh8YK4E+IGdb8/oOfcykNbL7UfiUGxSjZ1hpIkXlQaja0vZjhaZE
	g40aRjoxhK1LyDKDtFmvjgOAzsa9OFE70MormfJsfvweBcZWzCD8/2nRUTTLKyi/GMsMLNvZAkN
	wmS4Cw5h5bHmwEYfC8lR5LXxrPXyisSAXHfMCtdtJv3RruUyj/Lbs+zzP71P8Xew1IInU6rOTMk
	YlqpxGlQiDhKzzRKDFOlMo6TdSBiUx30AZfoDRZ2rCtvTF8KDNf/btimEzF1zp/zVV928obiMQh
	XwK68EakvFxEPXvkJyB3yBkGntn0zVLCJiuO60wA2jSRbkCcfOZCd8kVrz8bTP/Pg4qsZNxekC4
	7LxBfXFjfEcw3XQdB6n09k7Yihui4KZYKXyBAIhrs9lpo6lOXqYDtYjd4ukRjzTyrPlYxE5fTzF
	ZtT5rM3l92iykP6FKJki4ETFBv92jpAIcBRB8kcHpHcOFFjQswPTs0fqf0EqLF3LrIOkj2Hyqfi
	/8dnhNdA=
X-Received: by 2002:a05:6a00:2ea6:b0:874:705d:f659 with SMTP id d2e1a72fcca58-8f274dfeb9fmr539419b3a.39.1797907933031;
        Mon, 21 Dec 2026 18:52:13 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:12 -0800 (PST)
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
Subject: [PATCH v6 11/15] mm/swap: add flat priority-ordered swap device queue
Date: Tue, 22 Dec 2026 10:50:51 +0800
Message-ID: <20261222102026.16f384397572-12-lianux.mm@gmail.com>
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

Replace swap_avail_head traversal in swap_alloc_entry() with a static
array of swap devices sorted by descending priority. MAX_SWAPFILES is
smaller than BITS_PER_LONG, so a single word holds the availability
mask for all devices.

For a device at index i, dev_group[i] gives the priority group g.
Devices in that group occupy [group_start[g], group_start[g + 1]).
The final boundary is nr_devs. Store the reverse index in si->queue_idx
so a full or newly available device can update its bit directly.

Rebuild these mappings from swap_active_head on swapon and swapoff
under the swapon_rwsem writer and swap_avail_lock. Reconstruct the
mask from SWAP_USAGE_OFFLIST_BIT. Rebuild before setting SWP_WRITEOK
so a concurrent slot free during a failed swapoff can only restore
availability using the new index.

Keep swapon_rwsem held for reading across the allocation walk. Take a
snapshot of avail_mask and clear each attempted bit in that snapshot.
Use the first set bit to locate the highest eligible priority group.
Only consult the per-CPU rotation head when several peers remain.
Redistribute starting offsets and reset the page budget for each
shared group when membership changes.

After a large folio fails on one device, limit retries to peers of
the same priority so the caller can split the folio before falling
back to a lower priority.

Co-developed-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 include/linux/swap.h |   1 +
 mm/swapfile.c        | 211 +++++++++++++++++++++++++++++++++++++------
 2 files changed, 183 insertions(+), 29 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index d1dd28a84341..fdd53d35e59c 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -260,6 +260,7 @@ struct swap_info_struct {
 	signed short	prio;		/* swap priority of this type */
 	struct plist_node list;		/* entry in swap_active_head */
 	signed char	type;		/* strange name for an index */
+	u8		queue_idx;	/* index in swap_queue.devs[] */
 	unsigned int	max;		/* size of this swap device */
 	struct swap_cluster_info *cluster_info; /* array, one entry per cluster */
 	struct list_head free_clusters; /* free clusters list */
diff --git a/mm/swapfile.c b/mm/swapfile.c
index ea378222cc11..36e1359b446c 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -182,6 +182,158 @@ static long swap_usage_in_pages(struct swap_info_struct *si)
 	return atomic_long_read(&si->inuse_pages) & SWAP_USAGE_COUNTER_MASK;
 }
 
+/*
+ * Devices are sorted by descending priority. For a device at index i,
+ * g = dev_group[i] identifies its priority group. The group's devices
+ * occupy [group_start[g], group_start[g + 1]) in devs[]. The last
+ * boundary is nr_devs, including when the queue is empty.
+ *
+ * swapon_rwsem stabilizes this layout for readers. Rebuild it under
+ * the write lock and swap_avail_lock so each device's queue_idx stays
+ * in sync with its bit in avail_mask. Set bits identify candidates.
+ * Full devices keep their index. Their availability can change under
+ * swap_avail_lock while readers walk a snapshot of the mask.
+ */
+static_assert(MAX_SWAPFILES < BITS_PER_LONG);
+
+struct swap_queue {
+	unsigned long avail_mask;
+	unsigned int nr_devs;
+	u8 dev_group[MAX_SWAPFILES];
+	u8 group_start[MAX_SWAPFILES + 1];
+	struct swap_info_struct *devs[MAX_SWAPFILES];
+};
+
+static struct swap_queue swap_queue;
+
+/* Each CPU keeps a rotation head for each shared priority group. */
+#define SWAP_ROUND_ROBIN_QUOTA SWAPFILE_CLUSTER
+static_assert(SWAP_ROUND_ROBIN_QUOTA <= U16_MAX);
+
+struct swap_rr_head {
+	u8 offset;
+	u16 pages_left;
+};
+
+struct swap_pcp_rr {
+	local_lock_t lock;
+	struct swap_rr_head heads[MAX_SWAPFILES];
+};
+
+static DEFINE_PER_CPU(struct swap_pcp_rr, swap_pcp_rr) = {
+	.lock = INIT_LOCAL_LOCK(lock),
+};
+
+static void swap_queue_reset_rr_heads(unsigned int nr_groups)
+{
+	unsigned int group, cpu;
+
+	lockdep_assert_held_write(&swapon_rwsem);
+
+	for (group = 0; group < nr_groups; group++) {
+		unsigned int count = swap_queue.group_start[group + 1] -
+				     swap_queue.group_start[group];
+		unsigned int next = 0;
+
+		if (count <= 1)
+			continue;
+
+		for_each_possible_cpu(cpu) {
+			struct swap_rr_head *head =
+				per_cpu_ptr(&swap_pcp_rr.heads[group], cpu);
+
+			head->offset = next++ % count;
+			head->pages_left = SWAP_ROUND_ROBIN_QUOTA;
+		}
+	}
+}
+
+static void swap_queue_rebuild(void)
+{
+	struct swap_info_struct *si;
+	unsigned int nr_devs = 0, nr_groups = 0;
+	unsigned long avail_mask = 0;
+	int prev_prio = 0;
+
+	lockdep_assert_held_write(&swapon_rwsem);
+
+	spin_lock(&swap_avail_lock);
+	plist_for_each_entry(si, &swap_active_head, list) {
+		if (!nr_devs || si->prio != prev_prio)
+			swap_queue.group_start[nr_groups++] = nr_devs;
+		prev_prio = si->prio;
+
+		swap_queue.devs[nr_devs] = si;
+		swap_queue.dev_group[nr_devs] = nr_groups - 1;
+		si->queue_idx = nr_devs;
+		if (!(atomic_long_read(&si->inuse_pages) &
+		      SWAP_USAGE_OFFLIST_BIT))
+			avail_mask |= BIT(nr_devs);
+		nr_devs++;
+	}
+	swap_queue.group_start[nr_groups] = nr_devs;
+	for (unsigned int i = nr_devs; i < swap_queue.nr_devs; i++)
+		swap_queue.devs[i] = NULL;
+	swap_queue.nr_devs = nr_devs;
+	WRITE_ONCE(swap_queue.avail_mask, avail_mask);
+	spin_unlock(&swap_avail_lock);
+
+	swap_queue_reset_rr_heads(nr_groups);
+}
+
+static inline void swap_queue_clear_avail(struct swap_info_struct *si)
+{
+	lockdep_assert_held(&swap_avail_lock);
+	clear_bit(si->queue_idx, &swap_queue.avail_mask);
+}
+
+static inline void swap_queue_set_avail(struct swap_info_struct *si)
+{
+	lockdep_assert_held(&swap_avail_lock);
+	set_bit(si->queue_idx, &swap_queue.avail_mask);
+}
+
+/* Pick an index in devs[] from the highest priority group in remaining. */
+static unsigned int swap_queue_pick_dev_idx(unsigned long remaining,
+					    unsigned int nr_pages)
+{
+	unsigned int idx = __ffs(remaining);
+	unsigned int group = swap_queue.dev_group[idx];
+	unsigned int start = swap_queue.group_start[group];
+	unsigned int end = swap_queue.group_start[group + 1];
+	unsigned int count = end - start;
+	unsigned long group_bits, high;
+	struct swap_rr_head *head;
+	unsigned int off, chosen;
+
+	/* A single candidate needs no rotation or quota update. */
+	if (count == 1)
+		return idx;
+
+	group_bits = (remaining & GENMASK(end - 1, start)) >> start;
+	if (is_power_of_2(group_bits))
+		return idx;
+
+	/* Start at this CPU's offset and wrap within the group. */
+	local_lock(&swap_pcp_rr.lock);
+	head = this_cpu_ptr(&swap_pcp_rr.heads[group]);
+	if (head->pages_left < nr_pages) {
+		head->offset = (head->offset + 1) % count;
+		head->pages_left = SWAP_ROUND_ROBIN_QUOTA;
+	}
+	off = head->offset;
+	high = group_bits >> off;
+	chosen = high ? off + __ffs(high) : __ffs(group_bits);
+	if (chosen != off) {
+		head->offset = chosen;
+		head->pages_left = SWAP_ROUND_ROBIN_QUOTA;
+	}
+	head->pages_left -= nr_pages;
+	local_unlock(&swap_pcp_rr.lock);
+
+	return start + chosen;
+}
+
 /* Reclaim the swap entry anyway if possible */
 #define TTRS_ANYWAY		0x1
 /*
@@ -1321,6 +1473,7 @@ static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
 			goto skip;
 	}
 
+	swap_queue_clear_avail(si);
 	plist_del(&si->avail_list, &swap_avail_head);
 
 skip:
@@ -1362,6 +1515,7 @@ static void add_to_avail_list(struct swap_info_struct *si)
 			goto skip;
 	}
 
+	swap_queue_set_avail(si);
 	plist_add(&si->avail_list, &swap_avail_head);
 
 skip:
@@ -1437,41 +1591,37 @@ static bool get_swap_device_info(struct swap_info_struct *si)
 	return true;
 }
 
-/* Rotate the device and switch to a new cluster */
 static void swap_alloc_entry(struct folio *folio)
 {
-	struct swap_info_struct *si, *next;
+	unsigned int nr_pages = folio_nr_pages(folio);
+	unsigned long remaining;
 
-	spin_lock(&swap_avail_lock);
-start_over:
-	plist_for_each_entry_safe(si, next, &swap_avail_head, avail_list) {
-		/* Rotate the device and switch to a new cluster */
-		plist_requeue(&si->avail_list, &swap_avail_head);
-		spin_unlock(&swap_avail_lock);
-		if (get_swap_device_info(si)) {
-			cluster_alloc_swap_entry(si, folio);
-			put_swap_device(si);
-			if (folio_test_swapcache(folio))
-				return;
-			if (folio_test_large(folio))
-				return;
-		}
+	percpu_down_read(&swapon_rwsem);
+
+	/* Each bit in this snapshot gets at most one attempt. */
+	remaining = READ_ONCE(swap_queue.avail_mask);
+	while (remaining) {
+		unsigned int idx = swap_queue_pick_dev_idx(remaining, nr_pages);
+		struct swap_info_struct *si = swap_queue.devs[idx];
+
+		remaining &= ~BIT(idx);
+		cluster_alloc_swap_entry(si, folio);
+		if (folio_test_swapcache(folio))
+			break;
 
-		spin_lock(&swap_avail_lock);
 		/*
-		 * if we got here, it's likely that si was almost full before,
-		 * multiple callers probably all tried to get a page from the
-		 * same si and it filled up before we could get one; or, the si
-		 * filled up between us dropping swap_avail_lock.
-		 * Since we dropped the swap_avail_lock, the swap_avail_list
-		 * may have been modified; so if next is still in the
-		 * swap_avail_head list then try it, otherwise start over if we
-		 * have not gotten any slots.
+		 * For large folios, retry remaining available peers at the same
+		 * priority, but do not descend to lower priorities (split instead).
 		 */
-		if (plist_node_empty(&next->avail_list))
-			goto start_over;
+		if (folio_test_large(folio)) {
+			unsigned int group = swap_queue.dev_group[idx];
+
+			remaining &= GENMASK(swap_queue.group_start[group + 1] - 1,
+					     swap_queue.group_start[group]);
+		}
 	}
-	spin_unlock(&swap_avail_lock);
+
+	percpu_up_read(&swapon_rwsem);
 }
 
 /*
@@ -3096,6 +3246,9 @@ static int setup_swap_extents(struct swap_info_struct *sis,
 static void __swap_device_enable_locked(struct swap_info_struct *si)
 {
 	lockdep_assert_held_write(&swapon_rwsem);
+	plist_add(&si->list, &swap_active_head);
+	swap_queue_rebuild();
+
 	spin_lock(&si->lock);
 	spin_lock(&swap_avail_lock);
 	si->flags |= SWP_WRITEOK;
@@ -3104,7 +3257,6 @@ static void __swap_device_enable_locked(struct swap_info_struct *si)
 
 	atomic_long_add(si->pages, &nr_swap_pages);
 	total_swap_pages += si->pages;
-	plist_add(&si->list, &swap_active_head);
 	add_to_avail_list(si);
 }
 
@@ -3152,6 +3304,7 @@ static int swap_device_disable(struct address_space *mapping,
 	spin_unlock(&si->lock);
 
 	plist_del(&si->list, &swap_active_head);
+	swap_queue_rebuild();
 	total_swap_pages -= si->pages;
 	atomic_long_sub(si->pages, &nr_swap_pages);
 

