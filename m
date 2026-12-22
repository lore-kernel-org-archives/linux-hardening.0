Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907885;
	b=WgQo0lOOs6yLISqF9Np1jAvLSE5q1LIxdPlvr028cCF5H2/Li/Zz2acHJ+jV0dmZ3w0+
	 3Iz18T28+y117fONNAkmgYQvKRVXo6iuQl515mZ2zDJeGRXTmqk9Xlf3+PDaQtslHWkcP
	 RCMQ5YJzcLgX/0xcnZkWmXvGFrS+oKhS1jxLVahKdUCtpYrbpC9a4/6v5hnVOcO7ywabn
	 k65emCcxINNZvin38yjq6DvBNDJQ1f1GDhdoofqgk5zYmEAv3RHe4S6yc+SJUxbAOU/fl
	 vOrja3EcavwPhrbPHLe76TPwNrqUe9XJ4LChTHrjBx4xNH6Fy3+7dtuKxcNA1f+11GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+6w8LCelVVX5A3xSY148+KnSRUHcnh8iExgM93pT+gk=;
	b=AR32rsETDCX/LBZ0c2FBHBYFsF7e2c/DGphFy618iXxSmLUy5Vqw/ozucShkPp70LOBh
	 0dM/zgiqt2l9ZEEs1a5oF1pCAhl+eyxoLaD3QnEu/y8IPQ5uisZjtaYFsOrgZUfSiwgS+
	 phLR+iG81LepPW91N3VVXrqiOVf3ZhqPNDxp7snGYmTse+G2XzOyp7Iy6LojVdP4Ey5rU
	 LVTdyjcidze5Mfodi2XqexsrHOG66wt6EtBeyJczLmjVPOZm8yGnU+SluOWf9fP569yGC
	 r/i+lkb4a6L+OnvIUP9bUUV4RUXyRvqLdCHLstDSoi8+Myaxy1u+F/6oNewWAShND7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y0Kxkw9d;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179B3606A336
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 179B3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y0Kxkw9d
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f242854902so290252b3a.1
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907884; x=1798512684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+6w8LCelVVX5A3xSY148+KnSRUHcnh8iExgM93pT+gk=;
        b=Y0Kxkw9dc9VST6NGhxD5h7DqRxB44/F/OwT+/sA8fwyHhhUwkpXlYdJhUgt7zgudZY
         EiGqfVT1ubsYNu1PDUjwmUaaZXmmlaWFG/6C2HMIW7+q3/eI+a7KHloY69yqnBWd+e2f
         TofAe2Ceab0wFqFDF0WdxI6nRnA5vFoUVahAhhXmIFo8nk/+6W3mOw72C7jE0iTHsBuk
         AhagI74DbcJedzKKEQF+QsivGldHpp4I/i28d3t1/fHHo2CHCxDK5ECTTuvaL0geXLeP
         /AoW05X/Fwa6zRKKZmaZ3Urr2t/B05ithbCYDtIHM1mtM8tk9Fe0MoTjowo1QakKZ/nR
         p7qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907884; x=1798512684;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+6w8LCelVVX5A3xSY148+KnSRUHcnh8iExgM93pT+gk=;
        b=DM+fekro8lCGuXj40e4HqEfeGFPJy5JbNyq7DXYQWQ2cu86pw14XGXL2S+T2+SWjWm
         H2ldx4M4ktkMSPRt1HDcw8N2Qit9WdqcZFkYiEeqXLeK/NuSyV8Qx/Zo52JvaEHwEP16
         5kvBbOxxQTRNrsT2TZhz4fw1zdasFtPS9a7FtiYtc3vzlBcxzOodmr/MxdChkG/PIt6N
         CH7/MIbYsqsvg0FpJunZkt55Ne8FV2ePkJMGicfwasQXyYcbLgshgB1zAu2xv/VK0T4T
         BG7bo3T4ocQcJ9LBRRAIBY6zECnI408SP5jl4yPNuvfG4lNAcT/12ZQqs1wMD8F+OBat
         bc4g==
X-Forwarded-Encrypted: i=1; AL+hErEbAyDK8Iszb9GJbBpyZVvTibbIWnLrcCJ6oXTU0hiiL29nqGqP+s5gwXuxMnvC1W3tlOtEAhdBgC/fkuhI4T0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvzswBeT+g1dsSn5mr2QtdCdVg3PNx3l2kiP1hom+3K1OHhnHd
	SzQRyGi0Hr6Kl/XBHCBDdM067hfNSL4U+d+xJ0OzPai00Fltb7dtDrhp
X-Gm-Gg: AZFdTZcFWYLJ6E869MwpZ69f8+IA0RQGQFZ/0C30EXLCaLGPigS5Bx6jFhYZFuS+XZ0
	+qEPzsY1k42K7pIlET2dbqnxbnwYGVIfqPdGEgdURohuEJNeRTcgaecq4ru1LQbdqXzcjgJI7j3
	ni/AD9Xw+silt0ambznHx0r8S0hqfTxKWsmPAwiF6nS8eqrvX6RzJJ2vOdbYc8ereS7HY/eQnS5
	3XuS4BYKK8Ht7i1raj8skmmo0X4h3XnDx07jejjoxlvlxBGan4I6HNQhthQ3JM01K7z1viD5FX1
	NaaT0FdoEeMnok5IZCs/edPy9rInwcGGOUCsFCTdD0ZDF0kzrlHRvV2cp7+DOi5ifvO4QQ8Ycp4
	MlQ3nUjqmolDXgCwLDgAto15LQEV/tWkJsVyzoEQbOY1FhyTzaZLwjtCEpa5ryAOTlg5R8QL6C7
	3dTohB8A1eCYuiHYOTwBM7S6NJl4+g4QbpZD83GoUXeoAdEmBBCy6wCde5PPV58wwoj/zF01FVv
	j3KnzuoWCdBxFUQPn0L8sJTZPfnfmusSVSwShlOyffHjWtzNQIMagpcjCzQrr+QbdsjX/xkjCms
	jYCicm4zEke4L/SOb87kMTZXh4DIAqfkh2n/fWUktWPs4Mz4q+v5TZTv4lnrJKJcJWAfOQypz7p
	43EGMp4mEssW6TnXdXnxSHHD0d1jo
X-Received: by 2002:a05:6a00:4144:b0:899:67fe:3c52 with SMTP id d2e1a72fcca58-8f274c6bb79mr543592b3a.15.1797907884283;
        Mon, 21 Dec 2026 18:51:24 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:24 -0800 (PST)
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
Subject: [PATCH v6 03/15] mm/swap: extract swap_device_enable() and swap_device_disable()
Date: Tue, 22 Dec 2026 10:50:43 +0800
Message-ID: <20261222102026.16f384397572-4-lianux.mm@gmail.com>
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

Introduce swap_device_enable() and swap_device_disable().

Both swapon and a failed swapoff make the device writable. Resurrect
si->users in swapon before calling the common helper. On rollback the
reference is still live because try_to_unuse() failed before
percpu_ref_kill().

Preserve the existing swap_lock critical section across mapping lookup,
hibernation checks and the disable transition. Drain cluster allocators
after dropping swap_lock, retaining the device-identity protection
without holding swap_lock over all cluster locks.

Keep the existing cleanup path for the temporary file opened by
swapoff. As Chris Li suggested, leave the locking changes for a
separate patch.

No functional change.

Suggested-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 mm/swapfile.c | 147 ++++++++++++++++++++++----------------------------
 1 file changed, 63 insertions(+), 84 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 940ec5e4ef9a..ad694890359c 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1415,14 +1415,7 @@ static bool get_swap_device_info(struct swap_info_struct *si)
 {
 	if (!percpu_ref_tryget_live(&si->users))
 		return false;
-	/*
-	 * Guarantee the si->users are checked before accessing other
-	 * fields of swap_info_struct, and si->flags (SWP_WRITEOK) is
-	 * up to dated.
-	 *
-	 * Paired with the spin_unlock() after setup_swap_info() in
-	 * enable_swap_info(), and smp_wmb() in swapoff.
-	 */
+	/* Order the live reference check before subsequent loads from si. */
 	smp_rmb();
 	return true;
 }
@@ -3141,58 +3134,79 @@ static int setup_swap_extents(struct swap_info_struct *sis,
 	return generic_swapfile_activate(sis, swap_file, span);
 }
 
-static void _enable_swap_info(struct swap_info_struct *si)
+/*
+ * Mark a fully initialized swap device writable and expose it to the
+ * allocator. si->users must already be live.
+ */
+static void swap_device_enable(struct swap_info_struct *si)
 {
+	spin_lock(&swap_lock);
+	spin_lock(&si->lock);
 	atomic_long_add(si->pages, &nr_swap_pages);
 	total_swap_pages += si->pages;
-
-	assert_spin_locked(&swap_lock);
-
 	plist_add(&si->list, &swap_active_head);
-
 	/* Add back to available list */
 	add_to_avail_list(si, true);
-}
-
-/*
- * Called after the swap device is ready, resurrect its percpu ref, it's now
- * safe to reference it. Add it to the list to expose it to the allocator.
- */
-static void enable_swap_info(struct swap_info_struct *si)
-{
-	percpu_ref_resurrect(&si->users);
-	spin_lock(&swap_lock);
-	spin_lock(&si->lock);
-	_enable_swap_info(si);
 	spin_unlock(&si->lock);
 	spin_unlock(&swap_lock);
 }
 
-static void reinsert_swap_info(struct swap_info_struct *si)
+static int swap_device_disable(struct address_space *mapping,
+			       struct swap_info_struct **swap_info)
 {
+	struct swap_info_struct *si;
+	struct swap_cluster_info *ci;
+	unsigned long offset, end;
+	int err = -EINVAL;
+
 	spin_lock(&swap_lock);
+	plist_for_each_entry(si, &swap_active_head, list) {
+		if ((si->flags & SWP_WRITEOK) &&
+		    si->swap_file->f_mapping == mapping) {
+			err = 0;
+			break;
+		}
+	}
+	if (err)
+		goto unlock;
+
+	/* Refuse swapoff while the device is pinned for hibernation */
+	if (si->flags & SWP_HIBERNATION) {
+		err = -EBUSY;
+		goto unlock;
+	}
+
+	if (security_vm_enough_memory_mm(current->mm, si->pages)) {
+		err = -ENOMEM;
+		goto unlock;
+	}
+	vm_unacct_memory(si->pages);
+
 	spin_lock(&si->lock);
-	_enable_swap_info(si);
+	del_from_avail_list(si, true);
+	plist_del(&si->list, &swap_active_head);
+	atomic_long_sub(si->pages, &nr_swap_pages);
+	total_swap_pages -= si->pages;
 	spin_unlock(&si->lock);
-	spin_unlock(&swap_lock);
-}
 
-/*
- * Called after clearing SWP_WRITEOK, ensures cluster_alloc_range
- * see the updated flags, so there will be no more allocations.
- */
-static void wait_for_allocation(struct swap_info_struct *si)
-{
-	unsigned long offset;
-	unsigned long end = ALIGN(si->max, SWAPFILE_CLUSTER);
-	struct swap_cluster_info *ci;
+	end = ALIGN(si->max, SWAPFILE_CLUSTER);
+unlock:
+	spin_unlock(&swap_lock);
+	if (err)
+		return err;
 
+	/*
+	 * Called after clearing SWP_WRITEOK, ensures cluster_alloc_range
+	 * sees the updated flags, so there will be no more allocations.
+	 */
 	BUG_ON(si->flags & SWP_WRITEOK);
-
 	for (offset = 0; offset < end; offset += SWAPFILE_CLUSTER) {
 		ci = swap_cluster_lock(si, offset);
 		swap_cluster_unlock(ci);
 	}
+
+	*swap_info = si;
+	return 0;
 }
 
 static void free_swap_cluster_info(struct swap_cluster_info *cluster_info,
@@ -3246,7 +3260,7 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	struct address_space *mapping;
 	struct inode *inode;
 	unsigned int maxpages;
-	int err, found = 0;
+	int err;
 
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;
@@ -3259,52 +3273,17 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 		return PTR_ERR(victim);
 
 	mapping = victim->f_mapping;
-	spin_lock(&swap_lock);
-	plist_for_each_entry(p, &swap_active_head, list) {
-		if (p->flags & SWP_WRITEOK) {
-			if (p->swap_file->f_mapping == mapping) {
-				found = 1;
-				break;
-			}
-		}
-	}
-	if (!found) {
-		err = -EINVAL;
-		spin_unlock(&swap_lock);
-		goto out_dput;
-	}
-
-	/* Refuse swapoff while the device is pinned for hibernation */
-	if (p->flags & SWP_HIBERNATION) {
-		err = -EBUSY;
-		spin_unlock(&swap_lock);
-		goto out_dput;
-	}
-
-	if (!security_vm_enough_memory_mm(current->mm, p->pages))
-		vm_unacct_memory(p->pages);
-	else {
-		err = -ENOMEM;
-		spin_unlock(&swap_lock);
+	err = swap_device_disable(mapping, &p);
+	if (err)
 		goto out_dput;
-	}
-	spin_lock(&p->lock);
-	del_from_avail_list(p, true);
-	plist_del(&p->list, &swap_active_head);
-	atomic_long_sub(p->pages, &nr_swap_pages);
-	total_swap_pages -= p->pages;
-	spin_unlock(&p->lock);
-	spin_unlock(&swap_lock);
-
-	wait_for_allocation(p);
 
 	set_current_oom_origin();
 	err = try_to_unuse(p->type);
 	clear_current_oom_origin();
 
 	if (err) {
-		/* re-insert swap space back into swap_list */
-		reinsert_swap_info(p);
+		/* Re-enable the device. p->users is still live. */
+		swap_device_enable(p);
 		goto out_dput;
 	}
 
@@ -3791,9 +3770,8 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 		return -EPERM;
 
 	/*
-	 * Allocate or reuse existing !SWP_USED swap_info. The returned
-	 * si will stay in a dying status, so nothing will access its content
-	 * until enable_swap_info resurrects its percpu ref and expose it.
+	 * Allocate or reuse a swap descriptor. Keep its percpu ref dead
+	 * until the device is fully initialized.
 	 */
 	si = alloc_swap_info();
 	if (IS_ERR(si))
@@ -3960,8 +3938,9 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	si->avail_list.prio = -si->prio;
 	si->swap_file = swap_file;
 
-	/* Sets SWP_WRITEOK, resurrect the percpu ref, expose the swap device */
-	enable_swap_info(si);
+	/* Make the reference live before exposing the writable device. */
+	percpu_ref_resurrect(&si->users);
+	swap_device_enable(si);
 
 	pr_info("Adding %luk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
 		K((unsigned long)si->pages), name->name, si->prio, nr_extents,

