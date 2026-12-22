Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907909;
	b=jme0fOmZkshy0Pr+jyHnaRF18VOqUoFRKd1yXAxtO2KTWBU1cd/CTbnZcuHn1eZASorY
	 M+w0IEqj07YL9t6+Ccht5XPdmvRbbp0jd83UXx9t8t+jhoZM5lQ5ENCFZct94KHbdEl3M
	 FstAg/Ncpj4+UIdO1YebTs2NBI98tkodvptJf5fVUWY+QGursR0jdVoz6JIsqkgeR8V8l
	 qLxMOGwdfaWZWe64lqz7DdoxBdVLU7WgwzTYhyVW+Exe8jKAa4v/rTqJHHxPnApmDFRYt
	 OwnwHmRQsYMV7p9S6wLt5jqCYhMcmhKBLMOAkop1i4/pEXIkx6UUd5caSRMrQL8m1gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=73i6Isk2bXecwePs195RcM62zzOpDgyaUdu09G9qJ+M=;
	b=zqQAVFwnAO44RNVOznxK5MeuiVU2trkYtlWC1KxchBrM8a6ZK679aQ6RNY5Zu1VNw5p6
	 mu7khj4Dk/Aarp6FZ0+A0XA6V0qlTZuGza7uipQ9mwaAedKAozg++Mk6baJ6rqkF2//pH
	 YYMAhuYDuktzdbsj4G4N7RXUX7NgOp/xTMq0C1tFNJTrwS5X81WtnRQtp5mqJanao2kCR
	 rJNpv7wHspL7hF6PGxmFUwRmRlYQTuC71FKJLY1l5QpMTltQF3yX2DNKRjaJgx+o52gYy
	 8rppixvUOmLUdl42MCZdRYBbAhfIUqqc2EFREhlROqtE/BXfdq4mAmCrDO1rRYwJTJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uhtea9w+;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B24606A336
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B24606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uhtea9w+
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so317377b3a.0
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907909; x=1798512709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=73i6Isk2bXecwePs195RcM62zzOpDgyaUdu09G9qJ+M=;
        b=Uhtea9w+Kpey0H2/uEZd6U8A3SJuRbMVq4VcqW1qVqEL1H0VXQvIph+TW5L2MIqAda
         8BLiSXZKN2g2GHATF6gypggIV6DcK3u0wxG61Ftlxyd4Pg6hptjF/LcIw5PhzFd1Ypl3
         0uELdYKU6tn2kYS5G6oh+GlTpIHs+RgTlFZUARAYNQMgGwKAePbdAB+DcWK8Q5OrT+wz
         cH4SksO+xYlbPbqjzrpntdmnXf95Qhdq8xOJQhDQPOFaV3MrZsieh2U43n3WwgM2fnCH
         ZsG15lyVNxlReRSGhQ5WnePUDuG5DsIG4qVCA3QN9Ca9fK8W2HITt1pkrlFBzG5Acix6
         z3QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907909; x=1798512709;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73i6Isk2bXecwePs195RcM62zzOpDgyaUdu09G9qJ+M=;
        b=eZSJNh1ITzvo4MxeK5apZT9HDDavovaeMmqqxnilkqobu+s5CgpTCrKkR0hMQD6gAZ
         Zv4MtCflUeGo1NmWb+FpR4jrfpQL4h0AXPbwKy4FNfKYghTbT6TwzNpOdrnChlH6hSCN
         COCpeSLceUMf59FMDJB2l+fN4n141RMbGbiS8JsGgLuJrSmXuqaKeIMrysFsrnpqBjoQ
         md7j36GemfvzaTT2L26Yy7aaYHrUds0fildnYliPvQ5EyksboX5gjsE9d3FVqDoiVcaX
         1hBt813Oxh53cuDYy8cOFhLbjcXUhvEGYZKsJaVwhnWekPbpaT3prODjwbchYhooK+Y0
         61UQ==
X-Forwarded-Encrypted: i=1; AL+hErGyDrjfWK/9FhBOIgTQy0xlqjnqVQJXUc/y8B4yBEMe+6pCk1ksG1ZSD/rUlVajFQTbuaRi0SUYCGqzs9+XCtg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX2pghln5T/TrlvM1sfHIT0nDkx28k9k/HuoVdv6BHTTxwTgcb
	I+Z+9zMTocwA75my7zdRqtERRECUWrNjYD4jv5YnhusimAhpvIEiFOz7
X-Gm-Gg: AZFdTZegQ/jdhyTCyYJv5IqTZBOVa5iOGVqWnMrRYs9MVD8MubhSyvu8+W1hn3sTCRm
	Hvhn9DRZ0bDE6Af9/NaPTp+yGoC422ADvZ9+bEgr4nWWXRqQaPlgE6DQa31UjIXu3NCzC62vVH2
	NQzX8fBhHD74fV8W+QzPRHX+CLz+w2BMCs6Vm++wmf711lTZwW68D9nrA7XIskCAq/XI55+i1uA
	TZkJK2S+NBV7kWoSO34tYt1PDDKbYpw0GNGo0bucyUJSUvboZ25aAJ9+piAWqNek9r8mDm7N7XQ
	Hb/yJFrbPLJnfyY7ae4rRNoN941SZ5mY9xqnY/hCPDRj5ESjkNzm2poE3muqDNWiJkZ8NELbgxA
	zhB+V/kV+yHWEEIALRTm5mEBROIKe959CeL1aMe2TePzS5koaXwuJo1B40J7XIM/r5iNCxRL26J
	HFZBggwNtCvOgPsmQjC1ml+6lzbLBmLFcQeCjztVq++59REJga6qUjmYYeOfNzXTZ4C7Uouoqo+
	sGNTtUB+Grm1O3cZSMjUbszajWS/pKJYye49XrBginlvJy9gR7kZFz/4LslzKXFU3OnBxKQgFf5
	twAHpb3MN2PhPfBp5MgWv5aKnW31m2Htum1GYAHrkP+eEZau/8HWkFfNsGDLVCUsAwg6OPD1YwZ
	+lPtxIQc=
X-Received: by 2002:a05:6a00:2e95:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8f274e02ca8mr555129b3a.38.1797907908621;
        Mon, 21 Dec 2026 18:51:48 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:48 -0800 (PST)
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
Subject: [PATCH v6 07/15] mm/swap: serialize swap publication before removing swapon mutex
Date: Tue, 22 Dec 2026 10:50:47 +0800
Message-ID: <20261222102026.16f384397572-8-lianux.mm@gmail.com>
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

Combine swapon_mutex into swapon_rwsem and serialize swap_file
publication, reference resurrection, and the writable transition in one
swapon_rwsem writer section via __swap_device_enable_locked().

Before:
- /proc/swaps held swapon_mutex from swap_start() to swap_stop().
- swapon() published si->swap_file under swapon_mutex, while
  swap_device_enable() separately acquired swapon_rwsem (write).
- swapoff() cleared p->swap_file under both swapon_mutex and
  swapon_rwsem (write).

After:
- swapon() sets si->swap_file, resurrects si->users, and marks the
  device writable in that order inside a single swapon_rwsem writer
  section.
- /proc/swaps holds percpu_down_read(&swapon_rwsem) across iteration and
  skips descriptors with NULL si->swap_file.
- swapoff() clears p->swap_file under swapon_rwsem (write) before
  closing the file: any /proc/swaps reader that observed swap_file
  completes before the writer can clear it, and any later reader skips
  the entry.
- Users that do not take swapon_rwsem continue to rely on the live
  percpu_ref (si->users), which swapoff() kills and drains via
  synchronize_rcu() + wait_for_completion() before tearing down state.

Suggested-by: Kunwu Chan <kunwu.chan@linux.dev>
Suggested-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 mm/swapfile.c | 41 ++++++++++++++++++++---------------------
 1 file changed, 20 insertions(+), 21 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 8b32734af98a..538e073509ca 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -142,9 +142,6 @@ static inline struct swap_info_struct *__swap_iter(int *i, unsigned long flag)
 
 static struct kmem_cache *swap_table_cachep;
 
-/* Protects si->swap_file for /proc/swaps usage */
-static DEFINE_MUTEX(swapon_mutex);
-
 static DECLARE_WAIT_QUEUE_HEAD(proc_poll_wait);
 /* Activity counter to indicate that a swapon or swapoff has occurred */
 static atomic_t proc_poll_event = ATOMIC_INIT(0);
@@ -3164,9 +3161,9 @@ static int setup_swap_extents(struct swap_info_struct *sis,
  * Mark a fully initialized swap device writable and expose it to the
  * allocator. si->users must already be live.
  */
-static void swap_device_enable(struct swap_info_struct *si)
+static void __swap_device_enable_locked(struct swap_info_struct *si)
 {
-	percpu_down_write(&swapon_rwsem);
+	lockdep_assert_held_write(&swapon_rwsem);
 	spin_lock(&si->lock);
 	spin_lock(&swap_avail_lock);
 	si->flags |= SWP_WRITEOK;
@@ -3176,11 +3173,16 @@ static void swap_device_enable(struct swap_info_struct *si)
 	atomic_long_add(si->pages, &nr_swap_pages);
 	total_swap_pages += si->pages;
 	plist_add(&si->list, &swap_active_head);
-	percpu_up_write(&swapon_rwsem);
-
 	add_to_avail_list(si);
 }
 
+static void swap_device_enable(struct swap_info_struct *si)
+{
+	percpu_down_write(&swapon_rwsem);
+	__swap_device_enable_locked(si);
+	percpu_up_write(&swapon_rwsem);
+}
+
 static int swap_device_disable(struct address_space *mapping,
 			       struct swap_info_struct **swap_info)
 {
@@ -3340,7 +3342,6 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	if (!(p->flags & SWP_SOLIDSTATE))
 		atomic_dec(&nr_rotate_swap);
 
-	mutex_lock(&swapon_mutex);
 	percpu_down_write(&swapon_rwsem);
 	spin_lock(&p->lock);
 	drain_mmlist();
@@ -3355,7 +3356,6 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	percpu_up_write(&swapon_rwsem);
 	arch_swap_invalidate_area(p->type);
 	zswap_swapoff(p->type);
-	mutex_unlock(&swapon_mutex);
 	kfree(p->global_cluster);
 	p->global_cluster = NULL;
 	free_swap_cluster_info(cluster_info, maxpages);
@@ -3400,20 +3400,18 @@ static __poll_t swaps_poll(struct file *file, poll_table *wait)
 	return EPOLLIN | EPOLLRDNORM;
 }
 
-/* iterator */
 static void *swap_start(struct seq_file *swap, loff_t *pos)
 {
 	struct swap_info_struct *si;
-	int type;
 	loff_t l = *pos;
 
-	mutex_lock(&swapon_mutex);
+	percpu_down_read(&swapon_rwsem);
 
 	if (!l)
 		return SEQ_START_TOKEN;
 
-	for (type = 0; (si = swap_type_to_info(type)); type++) {
-		if (!(si->swap_file))
+	for_each_swap_dev(si) {
+		if (!si->swap_file)
 			continue;
 		if (!--l)
 			return si;
@@ -3434,7 +3432,7 @@ static void *swap_next(struct seq_file *swap, void *v, loff_t *pos)
 
 	++(*pos);
 	for (; (si = swap_type_to_info(type)); type++) {
-		if (!(si->swap_file))
+		if (!si->swap_file)
 			continue;
 		return si;
 	}
@@ -3444,7 +3442,7 @@ static void *swap_next(struct seq_file *swap, void *v, loff_t *pos)
 
 static void swap_stop(struct seq_file *swap, void *v)
 {
-	mutex_unlock(&swapon_mutex);
+	percpu_up_read(&swapon_rwsem);
 }
 
 static int swap_show(struct seq_file *swap, void *v)
@@ -3560,8 +3558,8 @@ static struct swap_info_struct *alloc_swap_info(void)
 		defer = p;
 		p = swap_info[type];
 		/*
-		 * Do not memset this entry: a racing procfs swap_next()
-		 * would be relying on p->type to remain valid.
+		 * Keep p->type and p->users intact. swapon() will resurrect
+		 * the existing percpu_ref before enabling the device.
 		 */
 	}
 	p->swap_extent_root = RB_ROOT;
@@ -3956,7 +3954,6 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 		goto free_swap_zswap;
 	}
 
-	mutex_lock(&swapon_mutex);
 	prio = DEF_SWAP_PRIO;
 	if (swap_flags & SWAP_FLAG_PREFER)
 		prio = swap_flags & SWAP_FLAG_PRIO_MASK;
@@ -3968,11 +3965,14 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	si->prio = prio;
 	si->list.prio = -si->prio;
 	si->avail_list.prio = -si->prio;
+	/* Publish the file, live reference and writable state together. */
+	percpu_down_write(&swapon_rwsem);
 	si->swap_file = swap_file;
 
 	/* Make the reference live before exposing the writable device. */
 	percpu_ref_resurrect(&si->users);
-	swap_device_enable(si);
+	__swap_device_enable_locked(si);
+	percpu_up_write(&swapon_rwsem);
 
 	pr_info("Adding %luk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
 		K((unsigned long)si->pages), name->name, si->prio, nr_extents,
@@ -3982,7 +3982,6 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 		(si->flags & SWP_AREA_DISCARD) ? "s" : "",
 		(si->flags & SWP_PAGE_DISCARD) ? "c" : "");
 
-	mutex_unlock(&swapon_mutex);
 	atomic_inc(&proc_poll_event);
 	wake_up_interruptible(&proc_poll_wait);
 

