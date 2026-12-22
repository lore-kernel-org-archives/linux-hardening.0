Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907952;
	b=g1JFVPNLG9kfiULmiDCkAuSbZdbExO7SVEFgE7Oxwu/MqfuUWqm3gyZUsv9EKjF/YNIR
	 q34dCFa5PCZ+sr+C15h4ioYX+LljDqrJP+DQ9eWoxWQtzd6RanBUAUkVZcBgDs19G714C
	 v9nnU6T2iwT3nj+DRmV02jqSlAqc2RpCupNzwY2cT0nnkcBK4l+RRN/q17UDpm67IjIRW
	 YAkWqUom8eAQlNmCskjFDZSVwmkdDG3lhNj9O9/Eo0spomx1i6OqE54xdMHUvrlB4hJGA
	 hK7kmIh9Alxh50kuWk3imD9+4y7qgNQBrOiRxToaBaA9kEN7H6kFIVG0xX9QwbEXwcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/xeE98QbBDnqyQ6RQ9Rio0LX996qeCvKBNpT0u80lOM=;
	b=ZfbVAm89PywdgzIpqLeCDd8RrZNg7u1JtrFHPe98ibUeF52gnuEUuXYHTlvX1F9BiW+I
	 ZANmzcY4NpGsNyRG8/vL7b49/nrOldh1pTi1cNUcVPXMrm6o2LlQlW/+9HWV+H2ymQEDC
	 MjCUlMgKF1XJouHvaouVnY9ccMhM5LR6hC8z2ESRjPPw7PDd+iMEQmTxpG7tfuQfm9TCj
	 spkVohZedw5vk4KZgxyJSEQrDg6ryMtipeWWXZSB3mR4ygRVFqttB8TQqHqOs4c5J64VW
	 hNC2+GbN+S8lW0pC3GZ0hf9igYL/War3nsv8CxeJ+vjoFS3TKUNQCDxE3vnFaLGSWog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tt0gL9wH;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26522606A333
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26522606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tt0gL9wH
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f738ca2b60so1976345ad.2
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907951; x=1798512751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/xeE98QbBDnqyQ6RQ9Rio0LX996qeCvKBNpT0u80lOM=;
        b=tt0gL9wHRS85z1BOTCV2TtQvL6Pci4P32axNstm4hA4eYcBw48JBfrRwpk7cWAPqns
         Rxj/NTBXJ6TbbKQq+Vfbtuwqqz+t+30+c7TmclNS0O/6HhLy30VHJ+XT+4GfpTGAS5Lh
         1gK28daYBsDpr05WuASL1Xv1HewIzhU7GTozQpUbawXNVVfhsU2QlNh1JZTAlr47tNX3
         c1Y4iZ06tmRSkRHDC/fc16gfhY33Q5/K9Q+N9lmxmZ/jNSXkN5aZNVOEkXWkaQnYW7tH
         EIQGawsTWH2+MnOFvPIp1rix2yrFDDVisYPas0Q3wNB2rs0rP7HfGUP6Psfd+nh2rq2n
         IR7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907951; x=1798512751;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/xeE98QbBDnqyQ6RQ9Rio0LX996qeCvKBNpT0u80lOM=;
        b=jWOdudzDSg5hUYrHPxfGD0u4GREn2SDk1GQ2nl8w0wkBqIQw+zhr2sTk5CXlhBMUAP
         Qs73dEWpaJ/2qWZzif+3BorqtWpUxKHLroBQ7oX4kxoLN9yXHfJnij+ZhM0R9Xtz87GR
         eytKZvScJYlnuZ1nZaMqHi6kpkczol8OK7za0C+RJ1vxwTxi4qPrF+MGF7gqehAGFMSF
         swiU4NXo9KLJ0IDdKEvzeIokEuAO0RsDGA5rBaJaH0v75tN+Yot/57TkiOuZjayu0tIk
         R2/+00KzKslIYTOIUtF+I45hqZe8Ix+JXSCsKf4leJplqq+7gQnzgEB1LcTS65kg6mx+
         Z8KQ==
X-Forwarded-Encrypted: i=1; AL+hErFiRkH9i+UQGd19xmCoU0VCjdVOm5qLwo0zMhwPyMuygDSqmK4zKbzNOHW0SWPVhfelB8CWBkU/rptTlf914MU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtHDniiEBW7N9z9l0DO/U+8tLeM5IdoCvgOyeAjKZeZfL6xnAm
	JMD02HL1xM5g0V/B7g8ilbrri4GDhX5WRvkXPxK0BMp6NFujC9+xBxtD
X-Gm-Gg: AZFdTZcRP2DuN2L08qly42zK2WoQoXVvFtJtFHnFUrCXaEmmEc5zAwCPnn+lfQt5aHA
	G3Mdk1X5bHP7zeasocpqrbPonxonRoRlwuDT3JdTP2+GGh9eiRalmYMGq+NCBsgcdR2dVXKOWvy
	Ep7CSu68mCe0RaqKuBRWmmLP7dFY482sJJRoT2L4iWma83b6bjT5tpWoJ3aGAkKtQGkNZS80AQM
	3+Wlqe/f3Zv2htWA3P7HAEtyzotJdYR9ZC2I07pzeRudfXy8dDY/C6RDPtw77FuSFzh63zIh9L3
	Uxa1WB+j2yYSlULloXufV6SofUMDNEKmNLSVBDUS0EISKL6AhgCnuwFG0fHCVVBRBkTBnGUrL3c
	x77J6ek0hHfsGta4pTUES6ttaCPRRpCn2ODjdnA2jUPsDYwT37SyEIRxMWZI7TgzD+/PAo+vaHp
	4EgrwEbJpCFY/AV9SegVP3mHxUmS7CxBqYn6OEEyIZg97xKZ3EFsQkjhHuHdUhZmPFJNdyLjyao
	d1w6tU0o2AFU0Vl+E9XV8xe5jH2ms7Wt8VJHdS/FiNtA5tXA6Q4jnWKz1EjYDZ2LPWfb13PD76D
	2G5ySwGLA3/C7wCA4npLbXVd981oXvYK/MY9BFC6sAIhUCaizvgweBhZNnCf7RgkB93PMTR02ft
	y/MH3hmko
X-Received: by 2002:a17:90b:4c48:b0:3bb:2cd2:8ca8 with SMTP id 98e67ed59e1d1-3bbbb436914mr548438a91.28.1797907951400;
        Mon, 21 Dec 2026 18:52:31 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:31 -0800 (PST)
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
Subject: [PATCH v6 14/15] mm/swap: extract the discard of one pending cluster
Date: Tue, 22 Dec 2026 10:50:54 +0800
Message-ID: <20261222102026.16f384397572-15-lianux.mm@gmail.com>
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

Factor the body of the discard loop into
swap_device_discard_one_cluster(). It returns true when it has
removed a pending cluster and returned it to the free list. Keep
the discard flag set during I/O. Both existing callers continue
to drain the list in this step.

Based on the single-cluster helper in Kairui Song and Lian Wang's
v5 patch. Keep the change in foreground policy separate for review.

Link: https://lore.kernel.org/all/ed722bf572f44133ee44f5b2c3d90f53b99f38e2.1795439990.git.lianux.mm@gmail.com/
Signed-off-by: Kairui Song <kasong@tencent.com>
Co-developed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 mm/swapfile.c | 63 +++++++++++++++++++++++++++------------------------
 1 file changed, 34 insertions(+), 29 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index f809799f0866..9ab45e3050e7 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -869,44 +869,49 @@ static struct swap_cluster_info *isolate_lock_cluster(
 }
 
 /*
- * Doing discard actually. After a cluster discard is finished, the cluster
- * will be added to free cluster list. Discard cluster is a bit special as
- * they don't participate in allocation or reclaim, so clusters marked as
- * CLUSTER_FLAG_DISCARD must remain off-list or on discard list.
+ * Discard one cluster. After the discard is finished, the cluster will be
+ * added to the free cluster list. Discard clusters are special because they
+ * don't participate in allocation or reclaim, so CLUSTER_FLAG_DISCARD must
+ * remain set while a cluster is either queued or being discarded.
  */
-static bool swap_do_scheduled_discard(struct swap_info_struct *si)
+static bool swap_device_discard_one_cluster(struct swap_info_struct *si)
 {
 	struct swap_cluster_info *ci;
-	bool ret = false;
 	unsigned int idx;
 
 	spin_lock(&si->lock);
-	while (!list_empty(&si->discard_clusters)) {
-		ci = list_first_entry(&si->discard_clusters, struct swap_cluster_info, list);
-		/*
-		 * Delete the cluster from list to prepare for discard, but keep
-		 * the CLUSTER_FLAG_DISCARD flag, there could be percpu_cluster
-		 * pointing to it, or ran into by relocate_cluster.
-		 */
-		list_del(&ci->list);
-		idx = cluster_index(si, ci);
+	if (list_empty(&si->discard_clusters)) {
 		spin_unlock(&si->lock);
-		discard_swap_cluster(si, idx * SWAPFILE_CLUSTER,
-				SWAPFILE_CLUSTER);
-
-		spin_lock(&ci->lock);
-		/*
-		 * Discard is done, clear its flags as it's off-list, then
-		 * return the cluster to allocation list.
-		 */
-		ci->flags = CLUSTER_FLAG_NONE;
-		__free_cluster(si, ci);
-		spin_unlock(&ci->lock);
-		ret = true;
-		spin_lock(&si->lock);
+		return false;
 	}
+
+	ci = list_first_entry(&si->discard_clusters,
+			      struct swap_cluster_info, list);
+	/*
+	 * Delete the cluster from the list, but keep CLUSTER_FLAG_DISCARD
+	 * set while the discard is in flight. A percpu cluster may still
+	 * point to it, or relocate_cluster() may encounter it.
+	 */
+	list_del(&ci->list);
+	idx = cluster_index(si, ci);
 	spin_unlock(&si->lock);
-	return ret;
+
+	discard_swap_cluster(si, idx * SWAPFILE_CLUSTER, SWAPFILE_CLUSTER);
+
+	spin_lock(&ci->lock);
+	ci->flags = CLUSTER_FLAG_NONE;
+	__free_cluster(si, ci);
+	spin_unlock(&ci->lock);
+	return true;
+}
+
+static bool swap_do_scheduled_discard(struct swap_info_struct *si)
+{
+	bool done = false;
+
+	while (swap_device_discard_one_cluster(si))
+		done = true;
+	return done;
 }
 
 static void swap_discard_work(struct work_struct *work)

