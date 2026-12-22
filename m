Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907928;
	b=NOIWaibi+zpzc3X9gceAi4Wk7vos2O2OOARZzxJNVyCSvo1K/l2VtVKOnitlyS+gEd3b
	 HZHC/N859I28bT4lxDlh0AfLTgQnuVv5WQT3b0v67fJGhj+gFfZsnre8QgGqIlYKowt2D
	 x5DbUdLsT+5pc33np8O3xMfvtgsmo47cBv8fJEhOHiHauTuWV3FaRv3Pd0ssSWD0lZUGe
	 ud8PBZ6GswWuFf6VBoTz6ZH6TcYkzRuInvO8FGeyW+ko/muF5zuFwHyZrC6bgwiorXaUr
	 ic3ni7/mGEugSmVpQkiWghVbpgmchtw6+ycMzPPyvXs7OvVSNE1MkurZY97KsuKqHqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KLik/MOH8GvFYAhXZfoCurgJSmVEp/g3nvKxvIj61UE=;
	b=hvXb8+B+z/uukoad/A3u0frIxmrNY9GVS526y2nptRM5O7/xZIVIKYv3BkJRje04xTJa
	 LspXjl7RZqmzkQVDWkjfZcUrF1qkU1TO8sUw9h3GJmWVtddGbZOJLwYHqOfVch+IEalEP
	 roN5jHNYaoMfEOAqD0RFD8pCookgq2J3kvBgtly5UBU0bK2pkDMJJGZb8VNBW/UbBzDiV
	 VzKKeiTZApTuHW6TrLdVquHElT/OSszM3dXrznLhwX1QVvWYetkVpryeHEeiIPIi9aKMt
	 TBpUTlzT2wzeDsm+o37c6Qy2LdnF4+CA/LTtqSW06B6O/WmjDKxgBP6X0bqImf2LliA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I/c3sCYD";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984D6606A31A
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 984D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I/c3sCYD
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-89d6bd67045so176424b3a.0
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907927; x=1798512727; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLik/MOH8GvFYAhXZfoCurgJSmVEp/g3nvKxvIj61UE=;
        b=I/c3sCYDYbcXVA8JvTPfqSZ1pqRXIYThbqpUoWOvHoEgIvVepngNAZwdiJ/Q0Ozpnu
         0RFCXJel0E/E8mvNcxYTHAlzUuaiu6zhTXByCyzS5eLIYv3uPlUoxok+RzgtVHeaRtXw
         endQg3EJtz4G1Yl7O1rE1swMarFP6YwMaGo0eINYyAb+T3UFlBTku0i9qwWB7I0D/Jsi
         TSHesgm2SL3CcAHAMf05Vx+qSsX7aMXzZYo6rn4RvQNv+KxrAg0d1JxDpJE2FkkZnI7l
         IoZqwRTiLF2xbfEoWjfs3u+VRUTTkO0RaYll5tTVdEOE+1O+LR9VeXlG0L9eyxPvVwaY
         LdVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907927; x=1798512727;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLik/MOH8GvFYAhXZfoCurgJSmVEp/g3nvKxvIj61UE=;
        b=TjAVpL2ofS/kXA012RqvNpwMI7bLhACO5TsPm47HTKG0qHPt1h64GCnPVLvaPKwE8y
         pqLrVm7vlaz0sEB7u5IDa/QRoNc7abnP8VNHBive55KkP+OAjLXkpcZRiW60xtYN7tUX
         MrVBKtS2ZD50q9KTHFm+O90gQwqFpRuAnjblCQ/LE+eS2236hSIfu8GvN3eMQWRq/Acu
         xbWslCnZXH+kLU7qoWWxDNVcstiUFYLeeF0wH1dU6KTeyI7SKoFwBLn8shWMnVWDK1wP
         iQRtzn/6uVYmDtOhAgcpgL1K6lBbpn5wwLXyT3sUiAN7oUkPN8TxW5UQr96h8klCx/JX
         2owQ==
X-Forwarded-Encrypted: i=1; AL+hErFn14aatjsNl1WYlhYAEJhtPEp2WrcduEqLn3qpedPHsu7DXf93vwDZf+OlQfQhq48LVepZWc6rXwLnmdESnU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHCJrsKYqNmA4jf2XjsKSYeDK5d6BSA5oUSrYK5p28xEjIe70G
	wnRAqYySE/jhYzbEVMOZlIFYrsCT3Qlwl8s+cVtmHfNgx0oDRpLnk8EZ
X-Gm-Gg: AZFdTZfxNn3lrQVP4BBGqRSyppd9Y7y0rrOUC7E61/5cFUv6RCfUm84VFWBTY+Rv6p4
	2WdxmPiWx6opYt+hmc3gDJInVVo505KlsmDC+JDlNcNnq5u5uay37WFSfddap9omQ1d0BL18aE1
	jVidUflrQXo2qCr5PNsioKE6/IQVoTRlfYPqi3zhAILCPmp8GOPhM1kJuhN1zx1yTrDsX64+mgW
	auZlbhxxFDM5olWwKdWHJc1lezqXIOsk/auj47tcUFuQIpWmZMCoy8KhSPTrQV4zseiqzgRRjie
	/usE7Qzdbit4DdPNaay/2R4GfPupQhRqEwxSqCjVeZ7sdBqqAAEki/vLoCbUxpocZSHabl++VjQ
	HMynKubOqpFweE9zBTRw1fXZHICqBCPj64ayRnNGtbxZ0FVQZ2P245QQ9eNDrqas3lAF7pL134U
	xpTBGSHFCU6n4GRjJaXqdc4LfXODWuRIKrNsRhONCld5xnI6+s2q6uigAB2+l3FcbCCMXVlJU5a
	Fwudb7ppu/DtVONltnck1AquE9vS348kCvvDhpOVS0yFBVRd8xfhCA2PxhSyoI3ORQiXLh7ecpL
	MbUdu3sFnHW8BqtfNf3KF2eb83gpjYqI0aWDtGphW2dSLksxKiIN9TscBIglkJT1iPbtvrUFMrm
	dmgPf4ZI=
X-Received: by 2002:a05:6a00:2303:b0:8e2:80ca:5334 with SMTP id d2e1a72fcca58-8f274e1e1e6mr417797b3a.26.1797907926914;
        Mon, 21 Dec 2026 18:52:06 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:06 -0800 (PST)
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
Subject: [PATCH v6 10/15] mm/swap: avoid direct reclaim when populating swap cluster metadata
Date: Tue, 22 Dec 2026 10:50:50 +0800
Message-ID: <20261222102026.16f384397572-11-lianux.mm@gmail.com>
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

Swap cluster population is entered from swap allocation and may itself
need memory for slot metadata. Its fallback drops the device and cluster
locks before allocating with GFP_KERNEL, which can reenter swap
allocation through direct reclaim.

Make this allocation boundary explicitly non-reclaiming so callers can
retain outer synchronization without a recursive swap allocation.
Clear __GFP_DIRECT_RECLAIM from the fallback request while retaining
__GFP_HIGH and __GFP_NOMEMALLOC. The retry can still wake kswapd, but
fails without direct reclaim when memory is unavailable.

This can make metadata allocation fail earlier under memory pressure.
Keep the existing isolated-cluster rollback and restrict this request
without adding a task-wide PF_MEMALLOC scope.

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 mm/swapfile.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 4eb0adc6522e..ea378222cc11 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -589,13 +589,15 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
 }
 
 /*
- * Allocate swap table for one cluster. Attempt an atomic allocation first,
- * then fallback to sleeping allocation.
+ * Allocate swap table for one cluster. Attempt allocation under the locks
+ * first, then retry with the locks dropped without entering direct reclaim.
  */
 static struct swap_cluster_info *
 swap_cluster_populate(struct swap_info_struct *si,
 			 struct swap_cluster_info *ci)
 {
+	const gfp_t gfp = (GFP_KERNEL | __GFP_HIGH | __GFP_NOMEMALLOC) &
+		~__GFP_DIRECT_RECLAIM;
 	int ret;
 
 	/*
@@ -613,9 +615,11 @@ swap_cluster_populate(struct swap_info_struct *si,
 		return ci;
 
 	/*
-	 * Try a sleep allocation. Each isolated free cluster may cause
-	 * a sleep allocation, but there is a limited number of them, so
-	 * the potential recursive allocation is limited.
+	 * Drop the device and cluster locks before retrying. Metadata allocation
+	 * must not recurse into swap allocation through direct reclaim: callers
+	 * can retain outer synchronization across cluster population. Restrict
+	 * this request instead of granting the task PF_MEMALLOC, which could
+	 * give allocator hooks and failure cleanup reserve access.
 	 */
 	spin_unlock(&ci->lock);
 	if (si->flags & SWP_SOLIDSTATE)
@@ -623,8 +627,7 @@ swap_cluster_populate(struct swap_info_struct *si,
 	else
 		spin_unlock(&si->global_cluster->lock);
 
-	ret = swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
-					     GFP_KERNEL, false);
+	ret = swap_cluster_alloc_table(si, ci, gfp, false);
 
 	/*
 	 * Back to atomic context. We might have migrated to a new CPU with a
@@ -3159,9 +3162,8 @@ static int swap_device_disable(struct address_space *mapping,
 		return err;
 
 	/*
-	 * The swap allocator doesn't take swapon_rwsem. Looping through every
-	 * cluster lock after clearing SWP_WRITEOK ensures that allocators see
-	 * the updated flag and that no allocation remains in flight.
+	 * Drain cluster-lock users after clearing SWP_WRITEOK, so swapoff
+	 * does not race with operations that started before the transition.
 	 */
 	for (offset = 0; offset < end; offset += SWAPFILE_CLUSTER) {
 		ci = swap_cluster_lock(si, offset);

