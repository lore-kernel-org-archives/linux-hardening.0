Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907903;
	b=v8tf7D8OJqCsd3DwgE4vvvFiKJAwCNBoI9/w81MFRrlhg73FLh5SnkuMsbN6g8WccDfg
	 6hCbl3QUQCWhuSSYunDn3xpoBVDnyxLUAhp7DGUDECoeZ8ijEdt5Bf4FKmqmZku5VuL6U
	 beODxRT+R3DypahuFYA7+IK/4DlQNsML4UcfIF8sDisG00r2fRrLR4q4LBRSzEJ2UVKTN
	 OgYdLQ2cNLNkmfIjDZzME3IWztweFnCDF/H8labg8lxnbMOzBMU2AcsGnAdpxqpvaIans
	 52uLFCk59fGGS9CI46s95PVqqbdZgFb8TQPNKx4PLO2rIAr/jtN5uHmsML5hJxWzntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x3W/m7dy++GpY23OJFOjgLiBiEJDTPs39pezvd5dLRQ=;
	b=xyH4Bczqerh1hjwlzA6LwdxnEUcQKn+gb/SzdCcSo237zIJG8gk+sJuXJZWdz8f8MIQ6
	 sna56HnwHOsJD6L4VaMshDDasP1aV09bHa6f/7PvOS6EcV4uQoU5MmyvXdK32TZ/1zS8y
	 slrqxg4IBVWg3X3s8k3rRygF8xdPOq00eYqK/S0ubwlXWD4v6rOf2dke+9U1Coi3ZkCWt
	 bzVv0sDNXnhTOIQgJmktyzxeSfTPACNmNPhV9GeMNvKQFiJ1b4vHCAgzUfKIH8UHUyiBo
	 kQTL9iKpW7VviLCVCEAfBQQ3t5E5dTsuQOSR52lSyXFW2wTufxf8CKcnOzQjaOgU8rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTtMUXSG;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537BD606A31A
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTtMUXSG
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f22cb83019so186735b3a.0
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907903; x=1798512703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x3W/m7dy++GpY23OJFOjgLiBiEJDTPs39pezvd5dLRQ=;
        b=FTtMUXSGP6r8jVKxNZRHrWYClxD5iEiFc7xfL0N5lkwmAwqdyXMbzun0z3U93Mda0f
         D0BGapks2g3ZDi7Cy5HNlbU3i6OawxPeJ27WK4BQY/KdQvpCLCYC+SIEA8Sr8KehzG1y
         oUodQhbzXH3Yf3BwOQZn00sfKZ4eFJT1P2P+AnvhbSjdk9vd/GR34Eic3P/0fqotVy+4
         df8oTPaW//NjQCyrWuP5j8Fy7OKUtGDyoSwWa/w6SnkTm5ofGlU8JAl99qkNc7mBvh4c
         JDT39VEi/3bpHtIRVpbEm/WB3+kz/Xl+3pUYjR8zlOscglEzqxqUsY0kcGvVTSzEvH0S
         OC1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907903; x=1798512703;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x3W/m7dy++GpY23OJFOjgLiBiEJDTPs39pezvd5dLRQ=;
        b=l4uc6FtajfNXV92/vVq+gmxcqwzdtocdW8c3SUvwWf1hmYPvb9H+BOWt1dau+x85Ue
         0N7kzThQIhX7ulZ4p8lfpgwXaDNcpnSqF+DnZQg+YZdP8ggd/2uikOe1KUiOBjNFHjne
         N2dvefqFd36FOoSRkJyZWIlKGw+EC+NVkDpRDgrRL7D+207ZsXLb5ykIgphF+F/0e2Zh
         Am9SIaw3/2zM8qkmwLru9MyPUrCK1cfsO7IcgGmVgeDPZkBzg61YLTWZcOHFXGv2FbkS
         fn6LTp/5xeqXJLMEVED/DDoD7q0mA7zdZ5GZHAIeYBSskfGLRmT8IjAfEe0f+/oILXBb
         9wTA==
X-Forwarded-Encrypted: i=1; AL+hErHlKg8zgHQy/Fjtu3sBjx8dhlON+t9A0gIPiS1SWbFY33lkj7SFo4TJSq9NdX2YONBPXKRo1uuGvqFyiFKpGDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKY4wWv0mTFB2zfBTtRHg8BQ4EN6lKfTyUBUKDujmepxjppzC0
	pSPHIEH+UdhJngfK+HU6UQ8nWSV2NB0O8o+Nbt9YhjWyxUSW514Vhk04
X-Gm-Gg: AZFdTZdzXVXFdG3H8tamXncdwvkkD4ggjduTpggPIBvQRJnVy88BXKVhp3OY/p8VNQP
	f3/y3YCo+EaAsu/H5XQ0JLRZ5lfLEfMNYoGgzAXq8znnyejX0qX4sTO9j2hrBPDq/OaxYolD+ym
	7+wo8hNHSJiXuE6IvhAyulg0/kDDBJ/qYT+649fWc0hDMvxpF8uW9lBPPjFpJefuGBcLLuVaiAi
	84m+RCi6F6ar20NjXISrl1hKryTFG5RcYQ/DkXRzE+xpqz3H+3h6AzFpx9aEsvifs/3BC/jZ94A
	/VTQbqTzMGzvp0Sw27GxCEm2BG0AEkYQfdkZT5aVT14Uw05WL91sLKi7PJfAyubtw9re5q+PLBY
	DoSfKCYGe3FT1Uy5oS3I08w78rk+Q9Mec797jV+0NHu1pvCw1gDAocTtDlteVCvZkPnRHooz+bH
	yXBzHO8v7A8sypnr2K6s4XULIKAfjb+Sd+t/jL7+jYvVpMUMoO0G1wxiPIK7z54zvzBi1d06BlH
	ruf9jJLzb1kOCGYyatPADylNABRzPTCxnooE4j+uMSrlSPE4aET3EWUjMR6v+noricicUuqVmUp
	7IcyAIuD+Hztox7kHVm1I/V//fOm4tRVoUuFYkg/K9CquvEzWgrxgWe1M3OSuNiZK1oNoljQBzr
	sgZEF1BA=
X-Received: by 2002:a05:6a00:a244:b0:8e1:3ccf:bc40 with SMTP id d2e1a72fcca58-8f274dad7e6mr470066b3a.46.1797907902550;
        Mon, 21 Dec 2026 18:51:42 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:42 -0800 (PST)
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
Subject: [PATCH v6 06/15] mm/swap: change the swapon lock into a percpu rwsem
Date: Tue, 22 Dec 2026 10:50:46 +0800
Message-ID: <20261222102026.16f384397572-7-lianux.mm@gmail.com>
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

Reading swap metadata is a common hot path, while swapon and swapoff
are costly and rare. Convert swap_lock from a spinlock to the
swapon_rwsem percpu rwsem so metadata readers (si_swapinfo,
swap_sync_discard, hibernation lookups) can run concurrently with only
a per-CPU counter update. Writers (swapon, swapoff, hibernation pin
updates) still serialize topology changes and exclude readers.

The existing swap_avail_lock protocol for writable/off-list/available-list
transitions is unchanged here; a later patch uses swapon_rwsem on the
device-selection path as well.

Also update comments in swap_info_struct and mm/swapfile.c to reflect
the lock rename.

Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 include/linux/swap.h |   6 +--
 mm/swapfile.c        | 113 +++++++++++++++++++++----------------------
 2 files changed, 59 insertions(+), 60 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index e1589b995bd2..2aa48afa5ae3 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -192,15 +192,15 @@ struct swap_extent {
  * Most flags are immutable while the device is active. Teardown clears
  * SWP_ACTIVATED after draining allocations and live references.
  *
- * - SWP_USED reserves the descriptor under swap_lock. A failed swapon
+ * - SWP_USED reserves the descriptor under swapon_rwsem. A failed swapon
  *   or a completed swapoff clears it so the descriptor can be reused.
- * - SWP_WRITEOK updates take swap_lock, si->lock and
+ * - SWP_WRITEOK updates take swapon_rwsem (write), si->lock and
  *   swap_avail_lock, in that order. Readers holding any one of these
  *   locks serialize with the update.
  *   Cluster locks are taken separately. After clearing SWP_WRITEOK,
  *   swapoff takes and releases each cluster lock to wait for users
  *   that may have seen the flag set. This does not wait for pending I/O.
- * - SWP_HIBERNATION pins the device under swap_lock.
+ * - SWP_HIBERNATION pins the device under swapon_rwsem.
  */
 enum {
 	SWP_USED	= (1 << 0),	/* is slot in swap_info[] used? */
diff --git a/mm/swapfile.c b/mm/swapfile.c
index f1eec98a8ad4..8b32734af98a 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -57,13 +57,12 @@ static void move_cluster(struct swap_info_struct *si,
 			 enum swap_cluster_flags new_flags);
 
 /*
- * Protects the swap_info array, and the SWP_USED flag. swap_info contains
- * lazily allocated & freed swap device info struts, and SWP_USED indicates
- * which device is used, ~SWP_USED devices and can be reused.
- *
- * Also protects swap_active_head total_swap_pages, and the SWP_WRITEOK flag.
+ * Serializes swapon/swapoff (writers) and protects the swap_info
+ * array, nr_swapfiles, total_swap_pages, and part of swap device
+ * info content (see comment of swap_info_struct). Read-side users
+ * take percpu_down_read() while inspecting this protected state.
  */
-static DEFINE_SPINLOCK(swap_lock);
+DEFINE_STATIC_PERCPU_RWSEM(swapon_rwsem);
 static unsigned int nr_swapfiles;
 atomic_long_t nr_swap_pages;
 /*
@@ -72,7 +71,7 @@ atomic_long_t nr_swap_pages;
  * check to see if any swap space is available.
  */
 EXPORT_SYMBOL_GPL(nr_swap_pages);
-/* protected with swap_lock. reading in vm_swap_full() doesn't need lock */
+/* protected with swapon_rwsem. reading in vm_swap_full() doesn't need lock */
 long total_swap_pages;
 #define DEF_SWAP_PRIO  -1
 unsigned long swapfile_maximum_size;
@@ -85,7 +84,7 @@ static const char Bad_offset[] = "Bad swap offset entry ";
 
 /*
  * all active swap_info_structs
- * protected with swap_lock, and ordered by priority.
+ * protected with swapon_rwsem, and ordered by priority.
  */
 static PLIST_HEAD(swap_active_head);
 
@@ -95,10 +94,10 @@ static PLIST_HEAD(swap_active_head);
  * This is used by folio_alloc_swap() instead of swap_active_head
  * because swap_active_head includes all swap_info_structs,
  * but folio_alloc_swap() doesn't need to look at full ones.
- * This uses its own lock instead of swap_lock because when a
+ * This uses its own lock instead of swapon_rwsem because when a
  * swap_info_struct changes between not-full/full, it needs to
  * add/remove itself to/from this list, but the swap_info_struct->lock
- * is held and the locking order requires swap_lock to be taken
+ * is held and the locking order requires swapon_rwsem to be taken
  * before any swap_info_struct->lock.
  */
 static PLIST_HEAD(swap_avail_head);
@@ -110,7 +109,7 @@ static inline struct swap_info_struct *__swap_iter(int *i, unsigned long flag)
 {
 	int _i = *i;
 
-	lockdep_assert_held(&swap_lock);
+	lockdep_assert_held(&swapon_rwsem);
 	while (_i < nr_swapfiles) {
 		struct swap_info_struct *si = __swap_type_to_info(_i++);
 
@@ -134,7 +133,7 @@ static inline struct swap_info_struct *__swap_iter(int *i, unsigned long flag)
  *
  * Visits all allocated swap_info descriptors, including unused ones.
  *
- * Context: The caller must hold swap_lock. The lock may be dropped during
+ * Context: The caller must hold swapon_rwsem. The lock may be dropped during
  * the loop body but must be re-acquired before the next iteration.
  */
 #define for_each_swap_dev(si) __for_each_swap_dev_flag(si, 0)
@@ -1306,10 +1305,11 @@ static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
 	if (swapoff) {
 		/*
 		 * Forcefully remove it. Clear SWP_WRITEOK for swapoff under
-		 * swap_lock, si->lock, and swap_avail_lock so the update is
-		 * visible to add_to_avail_list() and isolate_lock_cluster().
+		 * swapon_rwsem (write), si->lock, and swap_avail_lock so the
+		 * update is visible to add_to_avail_list() and
+		 * isolate_lock_cluster().
 		 */
-		lockdep_assert_held(&swap_lock);
+		lockdep_assert_held_write(&swapon_rwsem);
 		lockdep_assert_held(&si->lock);
 		si->flags &= ~SWP_WRITEOK;
 		atomic_long_or(SWAP_USAGE_OFFLIST_BIT, &si->inuse_pages);
@@ -1534,12 +1534,12 @@ static bool swap_sync_discard(void)
 	bool ret = false;
 	struct swap_info_struct *si, *next;
 
-	spin_lock(&swap_lock);
+	percpu_down_read(&swapon_rwsem);
 start_over:
 	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
 		if (!(si->flags & SWP_PAGE_DISCARD))
 			continue;
-		spin_unlock(&swap_lock);
+		percpu_up_read(&swapon_rwsem);
 		if (get_swap_device_info(si)) {
 			ret = swap_do_scheduled_discard(si);
 			put_swap_device(si);
@@ -1547,11 +1547,11 @@ static bool swap_sync_discard(void)
 		if (ret)
 			return true;
 
-		spin_lock(&swap_lock);
+		percpu_down_read(&swapon_rwsem);
 		if (plist_node_empty(&next->list))
 			goto start_over;
 	}
-	spin_unlock(&swap_lock);
+	percpu_up_read(&swapon_rwsem);
 
 	return false;
 }
@@ -2355,7 +2355,7 @@ int pin_hibernation_swap_type(dev_t device, sector_t offset)
 	int ret;
 	struct swap_info_struct *si;
 
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	ret = __find_hibernation_swap_type(device, offset);
 	if (ret < 0)
 		goto unlock;
@@ -2379,7 +2379,7 @@ int pin_hibernation_swap_type(dev_t device, sector_t offset)
 	si->flags |= SWP_HIBERNATION;
 
 unlock:
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 	return ret;
 }
 
@@ -2391,7 +2391,7 @@ int pin_hibernation_swap_type(dev_t device, sector_t offset)
  *
  * Look up the swap device for @device/@offset and atomically transfer
  * the SWP_HIBERNATION pin from @old_type (if valid) to the new device,
- * all under a single swap_lock critical section. This closes the
+ * all under a single swapon_rwsem writer section. This closes the
  * swapoff() window that exists when callers unpin and re-pin in two
  * separate operations.
  *
@@ -2411,28 +2411,28 @@ int repin_hibernation_swap_type(int old_type, dev_t device, sector_t offset)
 	struct swap_info_struct *old_si, *new_si;
 	int new_type;
 
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 
 	new_type = __find_hibernation_swap_type(device, offset);
 	if (new_type < 0) {
-		spin_unlock(&swap_lock);
+		percpu_up_write(&swapon_rwsem);
 		return new_type;
 	}
 
 	new_si = swap_type_to_info(new_type);
 	if (WARN_ON_ONCE(!new_si)) {
-		spin_unlock(&swap_lock);
+		percpu_up_write(&swapon_rwsem);
 		return -ENODEV;
 	}
 
 	old_si = swap_type_to_info(old_type);
 	if (new_si == old_si) {
-		spin_unlock(&swap_lock);
+		percpu_up_write(&swapon_rwsem);
 		return new_type;
 	}
 
 	if (WARN_ON_ONCE(new_si->flags & SWP_HIBERNATION)) {
-		spin_unlock(&swap_lock);
+		percpu_up_write(&swapon_rwsem);
 		return -EBUSY;
 	}
 
@@ -2440,7 +2440,7 @@ int repin_hibernation_swap_type(int old_type, dev_t device, sector_t offset)
 		old_si->flags &= ~SWP_HIBERNATION;
 	new_si->flags |= SWP_HIBERNATION;
 
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 	return new_type;
 }
 
@@ -2458,11 +2458,11 @@ void unpin_hibernation_swap_type(int type)
 {
 	struct swap_info_struct *si;
 
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	si = swap_type_to_info(type);
 	if (si)
 		si->flags &= ~SWP_HIBERNATION;
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 }
 
 /**
@@ -2487,9 +2487,9 @@ int find_hibernation_swap_type(dev_t device, sector_t offset)
 {
 	int type;
 
-	spin_lock(&swap_lock);
+	percpu_down_read(&swapon_rwsem);
 	type = __find_hibernation_swap_type(device, offset);
-	spin_unlock(&swap_lock);
+	percpu_up_read(&swapon_rwsem);
 
 	return type;
 }
@@ -2499,13 +2499,13 @@ int find_first_swap(dev_t *device)
 	int ret = -ENODEV;
 	struct swap_info_struct *si;
 
-	spin_lock(&swap_lock);
+	percpu_down_read(&swapon_rwsem);
 	for_each_avail_swap_dev(si) {
 		*device = si->bdev->bd_dev;
 		ret = si->type;
 		break;
 	}
-	spin_unlock(&swap_lock);
+	percpu_up_read(&swapon_rwsem);
 	return ret;
 }
 
@@ -2534,7 +2534,7 @@ unsigned int count_swap_pages(int type, int free)
 {
 	unsigned int n = 0;
 
-	spin_lock(&swap_lock);
+	percpu_down_read(&swapon_rwsem);
 	if ((unsigned int)type < nr_swapfiles) {
 		struct swap_info_struct *sis = swap_info[type];
 
@@ -2546,7 +2546,7 @@ unsigned int count_swap_pages(int type, int free)
 		}
 		spin_unlock(&sis->lock);
 	}
-	spin_unlock(&swap_lock);
+	percpu_up_read(&swapon_rwsem);
 	return n;
 }
 #endif /* CONFIG_HIBERNATION */
@@ -2872,10 +2872,10 @@ static unsigned int find_next_to_unuse(struct swap_info_struct *si,
 	unsigned long swp_tb;
 
 	/*
-	 * No need for swap_lock here: we're just looking
+	 * No need for swapon_rwsem here: we're just looking
 	 * for whether an entry is in use, not modifying it; false
 	 * hits are okay, and sys_swapoff() has already prevented new
-	 * allocations from this area (while holding swap_lock).
+	 * allocations from this area (while holding swapon_rwsem).
 	 */
 	i = prev + 1;
 	while (i < si->max) {
@@ -3013,8 +3013,8 @@ static int try_to_unuse(unsigned int type)
 
 /*
  * After a successful try_to_unuse, if no swap is now in use, we know
- * we can empty the mmlist.  swap_lock must be held on entry and exit.
- * Note that mmlist_lock nests inside swap_lock, and an mm must be
+ * we can empty the mmlist. swapon_rwsem must be held on entry and exit.
+ * Note that mmlist_lock nests inside swapon_rwsem, and an mm must be
  * added to the mmlist just after page_duplicate - before would be racy.
  */
 static void drain_mmlist(void)
@@ -3166,8 +3166,7 @@ static int setup_swap_extents(struct swap_info_struct *sis,
  */
 static void swap_device_enable(struct swap_info_struct *si)
 {
-	spin_lock(&swap_lock);
-
+	percpu_down_write(&swapon_rwsem);
 	spin_lock(&si->lock);
 	spin_lock(&swap_avail_lock);
 	si->flags |= SWP_WRITEOK;
@@ -3177,7 +3176,7 @@ static void swap_device_enable(struct swap_info_struct *si)
 	atomic_long_add(si->pages, &nr_swap_pages);
 	total_swap_pages += si->pages;
 	plist_add(&si->list, &swap_active_head);
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 
 	add_to_avail_list(si);
 }
@@ -3190,7 +3189,7 @@ static int swap_device_disable(struct address_space *mapping,
 	unsigned long offset, end;
 	int err = -EINVAL;
 
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	plist_for_each_entry(si, &swap_active_head, list) {
 		if ((si->flags & SWP_WRITEOK) &&
 		    si->swap_file->f_mapping == mapping) {
@@ -3224,12 +3223,12 @@ static int swap_device_disable(struct address_space *mapping,
 
 	end = ALIGN(si->max, SWAPFILE_CLUSTER);
 unlock:
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 	if (err)
 		return err;
 
 	/*
-	 * The swap allocator doesn't take swap_lock. Looping through every
+	 * The swap allocator doesn't take swapon_rwsem. Looping through every
 	 * cluster lock after clearing SWP_WRITEOK ensures that allocators see
 	 * the updated flag and that no allocation remains in flight.
 	 */
@@ -3342,7 +3341,7 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 		atomic_dec(&nr_rotate_swap);
 
 	mutex_lock(&swapon_mutex);
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	spin_lock(&p->lock);
 	drain_mmlist();
 
@@ -3353,7 +3352,7 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	p->max = 0;
 	p->cluster_info = NULL;
 	spin_unlock(&p->lock);
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 	arch_swap_invalidate_area(p->type);
 	zswap_swapoff(p->type);
 	mutex_unlock(&swapon_mutex);
@@ -3373,9 +3372,9 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	 * can reuse this swap_info in alloc_swap_info() safely.  It is ok to
 	 * not hold p->lock after we cleared its SWP_WRITEOK.
 	 */
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	p->flags = 0;
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 
 	err = 0;
 	atomic_inc(&proc_poll_event);
@@ -3538,13 +3537,13 @@ static struct swap_info_struct *alloc_swap_info(void)
 		return ERR_PTR(-ENOMEM);
 	}
 
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	for (type = 0; type < nr_swapfiles; type++) {
 		if (!(swap_info[type]->flags & SWP_USED))
 			break;
 	}
 	if (type >= MAX_SWAPFILES) {
-		spin_unlock(&swap_lock);
+		percpu_up_write(&swapon_rwsem);
 		percpu_ref_exit(&p->users);
 		kvfree(p);
 		return ERR_PTR(-EPERM);
@@ -3569,7 +3568,7 @@ static struct swap_info_struct *alloc_swap_info(void)
 	plist_node_init(&p->list, 0);
 	plist_node_init(&p->avail_list, 0);
 	p->flags = SWP_USED;
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 	if (defer) {
 		percpu_ref_exit(&defer->users);
 		kvfree(defer);
@@ -4004,9 +4003,9 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	 * Clear the SWP_USED flag after all resources are freed so
 	 * alloc_swap_info can reuse this si safely.
 	 */
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	si->flags = 0;
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 	if (inced_nr_rotate_swap)
 		atomic_dec(&nr_rotate_swap);
 	if (swap_file)
@@ -4024,7 +4023,7 @@ void si_swapinfo(struct sysinfo *val)
 	struct swap_info_struct *si;
 	unsigned long nr_to_be_unused = 0;
 
-	spin_lock(&swap_lock);
+	percpu_down_read(&swapon_rwsem);
 	for_each_swap_dev(si) {
 		unsigned long flags = READ_ONCE(si->flags);
 
@@ -4033,7 +4032,7 @@ void si_swapinfo(struct sysinfo *val)
 	}
 	val->freeswap = atomic_long_read(&nr_swap_pages) + nr_to_be_unused;
 	val->totalswap = total_swap_pages + nr_to_be_unused;
-	spin_unlock(&swap_lock);
+	percpu_up_read(&swapon_rwsem);
 }
 
 /*

