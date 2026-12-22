Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907898;
	b=q2tk49+GPvGKOZM8BJHDhWUql8ic6FEHG5D+jxkVOij5/u1VKu9evdJI5HgVNZuqjoHv
	 wNSND6AvXTvT1h5sxeBIL/MDUGPL3svQW6cImuitxr1/crLrPQML5i1VnJlzsIv+bgMgA
	 PUH/4/f3YALVmAKp+vO654Vh566kN7QKXQOdHxpT5u2R6dq+TjNjhpvZU2S4/FKbacoB5
	 Z/9o6QBszldRnQbQ3G6l0sUq8Em0poT9C0IqP+TMLvaziCpWjVXLvTU7NSg8St0Zo2+Ql
	 KYOx02xYQK7uLMO3uA0O4sRClsEOgVqK97ots5dZnT6zvLhu6gR1VZzRUk5JHm1SCVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fEBdUxapXR6RQGP86HZWgvz3NdPxEIH3N2F0SvvKTtk=;
	b=b7fZsLgq5bi7NgtJqVlUKSuV9gQzQlT3yV0/Iq99fzWO6E95wfaomngEhYjTnRc0yEXG
	 WEzq4kYX6wPlQ6diyiOGU/jIe7NDd38JVYBWdovbBkPKaf6UlIKJx++sZb5mI4eJWHRMZ
	 3sZoJh3tBAHvGZEc1jsQde7MHxzxEPBgriMcCkSF50M+xdaFqIgALNj0y0MYzSpfcwf/i
	 GNiek5ARJNEDXgtt6A8LY/9dtaiWlPCzlNFyO5bSUniwR5oZMjp2f+RJ47lrhV1xwofo+
	 syB6mV6fLef5n9wQADZjBqeWkmdwt/eTqi77M+WEqTYaL0ptkLGnPgIHTykImHTBtig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBDseizK;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D813606A33E
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D813606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBDseizK
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so317277b3a.0
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907896; x=1798512696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fEBdUxapXR6RQGP86HZWgvz3NdPxEIH3N2F0SvvKTtk=;
        b=gBDseizKWYQWgFne5MSJPqrm5mWKUSkUhutluqkbIllCS68Qz2JLlj+fTpecZ7Jqqo
         HjpEjR6nOHahAlJlfylhx8a5oEv/7G8wnqW4sdFkhdmvwfCZW66a5Ub3V3IPs82SofF4
         tt1rwqEc+g7H+O1+iZhqzR5qYn+CAcGjU2opuz7r6zejqUzPmJQ7F4O5w5dM20HuZXqT
         WnIFuxSI5FuNerEcaOKGEyegoH+fvrKDq6Ib2N7Zihe6E+BJxaDoFfUJUjka74ka9ftl
         UCdDs835vtBlDdsPlEtKyijindLuVrzw9jx2nfEbYMZiimvC/n1DoYdqW0h3O0HrcLab
         ax6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907896; x=1798512696;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fEBdUxapXR6RQGP86HZWgvz3NdPxEIH3N2F0SvvKTtk=;
        b=w/4HsIl9ESmKQBRvQjNOPHwE/odxz4eo2h6wOpDxe1xAGw8OUVyL1fVZBG/2evB5qL
         a8G7rNIK20MwF3umWK2WZPwQCMkbGIgCHuvEnCJFTpnt15KdoHAzXZZrcY5HTijr7Q3e
         p7fqfYA+SkUtlnl/Nw8I9zzXwDkY2xvn0LzveK5QEca5OhrQ15778vLi8wXKVB93STbr
         TdQDFFaMY9kUJT7lX+JQ/0ejG0N5Lcd8/UmTO0hLCTwSbc+WnONdYAG6wTsmhGYSeOij
         jX+oQP4jff42w/qhj2sSDdTQk73ddVPksLSj8HmKLVIypPkf4H2qCDC8RPasoS2j1QQ3
         vDeg==
X-Forwarded-Encrypted: i=1; AL+hErFYQ2UEZrZrSca122tTEgwsMLTez+fBJStoGQWTsNBi1xzdmXXKV//Ad6QR0Pm/0laQaCUBpgz5q1OJnTKe8jU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDcgJlu1LY6EXx3+yXs+PDi9HyX+iuriVoTsFj6lJ01OEqIx4e
	8H2otDUODkGPHQ2FrqCWEargIs1j9+9twjDdLilqknD5jmyt3i3V18G/
X-Gm-Gg: AZFdTZdQEBF11cgZ8+lF2QE2GTB1IiKB3o+X+6OMtumjq0K0zSH+F6sZFlg+sMjNs4J
	evkOZBO+qHn9YIWmN9RhQQJJtL2ToZvJ/2dXSBz4bN7puAlZes8ReUbsZyZapq007PRnBpxtnYM
	O6KxVSae4F7eXpIJGgUSYLU4UhPCDb90feP9LW/Dn8Vri12seE2M3Dr08rDGXsK2p+FHoyQ1Y+r
	pHAchJ7DW0z4qODTW1nwwqo4Aqw2r9tatr7abObOZCgtP/AQeNASeIWcHOvuFd505wiOPhT3WmZ
	ZlXq5GNg0xyaSMeW07f9T5PpxrjWQ/Af9MDEcKXr8Ha8cogFm803N/rLsHuqO35wn8Vy0wR2dMa
	oIReewKgG9fAtqIXsxyaH4JizspG8Jnsx2cntREcgrY9uVd/cMagKTBPsbtDdT2A10bi8BIqdpD
	fadkuDJmXyyKJtRVtFBIq0/cMkvWtEWjphoPemWYXF0EALLNV4GC4WdQ4ndpAFzRdbv18+h/JA+
	KyOIQ5rWcDJSeVVGVTt47GFzP15BRML46E8bv3zTWUMx6Jp3Tou1BpAhkYPWZKKLOELNkWdIB2M
	JWhQebIiQ3dXFgrWDqoe1fJlyZ8AqE/YzdmbW+GL6cJ2//X6Pi3EOggTP+V1GGrUezh8qa8z7fw
	FClkZdXRm
X-Received: by 2002:a05:6a00:3cc4:b0:8e1:1559:8fb8 with SMTP id d2e1a72fcca58-8f274da67dbmr604031b3a.18.1797907896447;
        Mon, 21 Dec 2026 18:51:36 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:36 -0800 (PST)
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
Subject: [PATCH v6 05/15] mm/swap: introduce swap device iteration helper
Date: Tue, 22 Dec 2026 10:50:45 +0800
Message-ID: <20261222102026.16f384397572-6-lianux.mm@gmail.com>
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

Separate iteration over allocated swap_info descriptors from iteration
over writable devices. Hibernation lookups require SWP_USED and
SWP_WRITEOK under swap_lock. Take a single snapshot for each flag
test, since unrelated bits in the same word can change during setup.

drain_mmlist() only needs the atomic usage count; walk every
descriptor without loading flags there. In si_swapinfo(), count
usage only for descriptors that are in use but no longer writable.

Move the live-reference warning from __swap_type_to_info() into
__swap_entry_to_info(). The iterator must inspect descriptors before
applying its flag filter, including descriptors whose device reference
is dead; entry-based lookup retains the warning.

Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 mm/swap.h     | 12 ++++----
 mm/swapfile.c | 84 +++++++++++++++++++++++++++++++++------------------
 2 files changed, 61 insertions(+), 35 deletions(-)

diff --git a/mm/swap.h b/mm/swap.h
index bcba3196bfff..ebb14df4b31c 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -106,16 +106,16 @@ static inline unsigned int swp_cluster_offset(swp_entry_t entry)
  */
 static inline struct swap_info_struct *__swap_type_to_info(int type)
 {
-	struct swap_info_struct *si;
-
-	si = READ_ONCE(swap_info[type]); /* rcu_dereference() */
-	VM_WARN_ON_ONCE(percpu_ref_is_zero(&si->users)); /* race with swapoff */
-	return si;
+	return READ_ONCE(swap_info[type]); /* rcu_dereference() */
 }
 
 static inline struct swap_info_struct *__swap_entry_to_info(swp_entry_t entry)
 {
-	return __swap_type_to_info(swp_type(entry));
+	struct swap_info_struct *si;
+
+	si = __swap_type_to_info(swp_type(entry)); /* rcu_dereference() */
+	VM_WARN_ON_ONCE(percpu_ref_is_zero(&si->users)); /* race with swapoff */
+	return si;
 }
 
 static inline struct swap_cluster_info *__swap_offset_to_cluster(
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 46f7eebfce2d..f1eec98a8ad4 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -106,6 +106,41 @@ static DEFINE_SPINLOCK(swap_avail_lock);
 
 struct swap_info_struct *swap_info[MAX_SWAPFILES];
 
+static inline struct swap_info_struct *__swap_iter(int *i, unsigned long flag)
+{
+	int _i = *i;
+
+	lockdep_assert_held(&swap_lock);
+	while (_i < nr_swapfiles) {
+		struct swap_info_struct *si = __swap_type_to_info(_i++);
+
+		if (unlikely(!si))
+			continue;
+		if (flag && (READ_ONCE(si->flags) & flag) != flag)
+			continue;
+		*i = _i;
+		return si;
+	}
+	*i = _i;
+	return NULL;
+}
+
+#define __for_each_swap_dev_flag(si, flag)		\
+	for (int __i = 0; ((si) = __swap_iter(&__i, flag));)
+
+/*
+ * for_each_swap_dev - iterate over all allocated swap descriptors
+ * @si: the iterator
+ *
+ * Visits all allocated swap_info descriptors, including unused ones.
+ *
+ * Context: The caller must hold swap_lock. The lock may be dropped during
+ * the loop body but must be re-acquired before the next iteration.
+ */
+#define for_each_swap_dev(si) __for_each_swap_dev_flag(si, 0)
+#define for_each_avail_swap_dev(si) \
+	__for_each_swap_dev_flag(si, SWP_USED | SWP_WRITEOK)
+
 static struct kmem_cache *swap_table_cachep;
 
 /* Protects si->swap_file for /proc/swaps usage */
@@ -2283,26 +2318,18 @@ void swap_free_hibernation_slot(swp_entry_t entry)
 
 static int __find_hibernation_swap_type(dev_t device, sector_t offset)
 {
-	int type;
-
-	lockdep_assert_held(&swap_lock);
+	struct swap_info_struct *si;
 
 	if (!device)
 		return -EINVAL;
 
-	for (type = 0; type < nr_swapfiles; type++) {
-		struct swap_info_struct *sis = swap_info[type];
-
-		if (!(sis->flags & SWP_WRITEOK))
-			continue;
-
-		if (device == sis->bdev->bd_dev) {
-			struct swap_extent *se = first_se(sis);
-
-			if (se->start_block == offset)
-				return type;
+	for_each_avail_swap_dev(si) {
+		if (device == si->bdev->bd_dev) {
+			if (first_se(si)->start_block == offset)
+				return si->type;
 		}
 	}
+
 	return -ENODEV;
 }
 
@@ -2469,16 +2496,13 @@ int find_hibernation_swap_type(dev_t device, sector_t offset)
 
 int find_first_swap(dev_t *device)
 {
-	int type, ret = -ENODEV;
+	int ret = -ENODEV;
+	struct swap_info_struct *si;
 
 	spin_lock(&swap_lock);
-	for (type = 0; type < nr_swapfiles; type++) {
-		struct swap_info_struct *sis = swap_info[type];
-
-		if (!(sis->flags & SWP_WRITEOK))
-			continue;
-		*device = sis->bdev->bd_dev;
-		ret = type;
+	for_each_avail_swap_dev(si) {
+		*device = si->bdev->bd_dev;
+		ret = si->type;
 		break;
 	}
 	spin_unlock(&swap_lock);
@@ -2995,12 +3019,14 @@ static int try_to_unuse(unsigned int type)
  */
 static void drain_mmlist(void)
 {
+	struct swap_info_struct *si;
 	struct list_head *p, *next;
-	unsigned int type;
 
-	for (type = 0; type < nr_swapfiles; type++)
-		if (swap_usage_in_pages(swap_info[type]))
+	for_each_swap_dev(si) {
+		if (swap_usage_in_pages(si))
 			return;
+	}
+
 	spin_lock(&mmlist_lock);
 	list_for_each_safe(p, next, &init_mm.mmlist)
 		list_del_init(p);
@@ -3995,14 +4021,14 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 
 void si_swapinfo(struct sysinfo *val)
 {
-	unsigned int type;
+	struct swap_info_struct *si;
 	unsigned long nr_to_be_unused = 0;
 
 	spin_lock(&swap_lock);
-	for (type = 0; type < nr_swapfiles; type++) {
-		struct swap_info_struct *si = swap_info[type];
+	for_each_swap_dev(si) {
+		unsigned long flags = READ_ONCE(si->flags);
 
-		if ((si->flags & SWP_USED) && !(si->flags & SWP_WRITEOK))
+		if ((flags & (SWP_USED | SWP_WRITEOK)) == SWP_USED)
 			nr_to_be_unused += swap_usage_in_pages(si);
 	}
 	val->freeswap = atomic_long_read(&nr_swap_pages) + nr_to_be_unused;

