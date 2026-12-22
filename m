Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907946;
	b=Ya0E7N2N5lgMfVTYSih+HOGZ7Gpci4yws13xWrdYsAmCWezkCcwOkXSk9zFYpmUjusMr
	 WKqSxvZcyGVWXas2JYP8l0Xl/Krj0pGUjZNVdi/3GV+5OEnQtHiJ29m71lnk+8tw3ZQVR
	 eC9u5td7jtYlU6Ue1FK/Pn72LIcxxSuEtTlp90YEGbPmPxVXSep9zmawJ5ojf3hm4YWSp
	 dEHz+5Y3xyPt9IUf3LEhTiAC4bCoe05AZEKxhmKQgetXLx3+B4GlDz4mEwPRNkNmCgezE
	 tazwxj778/5fALhbGuE6FUXQwmOeocyB045KWR2UdOpo2P4n8BpdIZYEUz+FbCek3oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=f0ZQ5ONpY+2+38S46IQvGsuWO9C8+TPatCYweJiAKQ4=;
	b=roJXIKy+xBC2QIjz0DMgP1PA7KtIQ/1pgt7KXstQscdA6htKxQm4f0cCSCbzO2UXKVGD
	 ln3okt2Q3icNJmWIkIs05cJQezKqGrovoUk61XTTjOywmL+9rsXvUjDfshH9Do1Lp4BaL
	 MaevstyemBSRSIuIiimeclmUfmGATW+xYfc6r1iT5vSfLww3NDKtBrb3EkXOPSGa1D6qg
	 S9TeKQHJkFkltjjxiE6vKKQwcC8Q3KaaVXDr7P8NIYuuAxon7zaC5FhLgwn1T23RpstMh
	 Dti168sRXICKXsLVU3rPhoDs7WtfrcePPcBo3An8Jjkz0uuhQSJOR+kiOTkKzWlxmvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q338Fzz5;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2D9606A31A
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B2D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q338Fzz5
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f2468a852dso168241b3a.3
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907945; x=1798512745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f0ZQ5ONpY+2+38S46IQvGsuWO9C8+TPatCYweJiAKQ4=;
        b=q338Fzz5Ll1QgU5TKF8z3Ox+js8L1LznBwHl2QEjPMcdu/gCXZhwLCUZUJhuSb5WOK
         uwzfzBMNuRBJ9JysHhxncCWFjunlGSE7QlFFdYGAWxOHRwfkvtG9m9GHzLRVI1P0X5s6
         OmxBurscJ3mzRdEtoRgMgCjNnGtzB7gg2cQdYZnZ1oUkR8RIJGAgxGwn+pNHjJm5YJd9
         LRw1O3Q3JwSsEvzOWCcdo+TmYVTYQGNQ2pbrndFxxP6zhHFRArk0bKyFomzEyFESieQq
         Gm3kzIjdPRvTa72zgx9FrFE0mrjd/eGuRZs2J7pSKHGjeSx9DA4UCWBajfPVPNWEpnHb
         Pd5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907945; x=1798512745;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f0ZQ5ONpY+2+38S46IQvGsuWO9C8+TPatCYweJiAKQ4=;
        b=kqFOPQFEc16aDmz52xZKtE90X3ZvvI1QvvgHQBE6mv5+EywRemCGTeHHheaEkdzg5U
         r8egdyaFo86DOlVJvTFvUR3cE+TlGtTh8+qk1BNc7Nj1tCUBKhqGpIQpCg1GVrpniUuR
         gejB/tbluR0M4fdZPVFEanGS3Dz9pnovo6HRp4Alub5/R1O9ryfiP5cihd5Hnd1QLc99
         KzsG6DQ39JLEcrie69p0cZEMfSrEZuVNjRKADnXo08ZxFOzB+Vv+d+t+3SSdUGTJP0WJ
         9liiwc4beCz9qmEw/8T1/0Fu04Nj4nTu4y6umXB2ocewNKVwnnycj4sgUsV3A89d41bc
         LUVw==
X-Forwarded-Encrypted: i=1; AL+hErGPAtcpilqWjdauLVeqK4Quzqh3G/Q5Njvb9+3lIALhSk/6wJQljyLWJRxr1aIDrzSZPOejJdY8+5QdZMjBq7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGwqbnxd3T1kJQ0FFtn9w8MJE1Draw05DjqA1qZsa6kU+n+Hwa
	ThH4IFonNh0ket9RAgVHzU9n8h2mDngoeq+wdqPRd9jpoFwv5Vm9iU5o
X-Gm-Gg: AZFdTZfy67/pzRwO3RpVW3Kgi4OZfaxKjFsjWDiejrc6uRD1PHyUMfqbpI3zgo94qn2
	3fdYoPG+8uzP/ebeWyUBF+RSuAw3RidtykVgTKIkMwFk7xnJV+Xvui9HrtZcueWWNjlqVqSVglh
	38S4Rj7C+AFIjawG3/TDSeSJju3JbcyBjQL814a9L2ZFe0QCqsNMclF3ftM23efD3/k7p6myRQj
	vhTuIpdegewMKsvlp1lcoV30SXyWY4EcGYNQ8GLV4G1fqM7THB7c+gKdQ5h94VEPNPOFh7CZFGU
	JxhFenwlC17xoQo91r/0dwAhJ70mKVJYng8D64g0BFCBQj4OYvV4GzI8yZVCemyvTrUu2QDcUFk
	3+4d6uDCJp/8q+4HCG1710B7u3JuNggZbL27OynxcCkK5lDNtw9waeDJNdO6S41P84tdq/aZQ1B
	4Cb2wxoBOIi+CfJle77+9xS8epB+ixLSKWsDKrtFnmY//L4kgcuJLhid9hu1hKczfXgBgdzgM8O
	dwdaY/Lkewkyc06Nx7XCnuJHwE26kJQsWdrmjA+fCfNhBIaVeuEka3pj6400995SY3ZUIxYPg+E
	QbfoU1qYznBBg0ySZLQ/RN4RlHAvhnSULLFZlXrMml4rLI2NSYxSOegqKJ+ONMVX48iFKB2bClX
	8KxvKhAcg
X-Received: by 2002:a05:6a00:6f46:b0:8f2:453f:2852 with SMTP id d2e1a72fcca58-8f274e08079mr481505b3a.43.1797907945283;
        Mon, 21 Dec 2026 18:52:25 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:25 -0800 (PST)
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
Subject: [PATCH v6 13/15] lib/plist.c: remove requeue function
Date: Tue, 22 Dec 2026 10:50:53 +0800
Message-ID: <20261222102026.16f384397572-14-lianux.mm@gmail.com>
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

Now the last user of plist requeue is gone, this function can be
removed.

Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 include/linux/plist.h |  2 --
 lib/plist.c           | 71 -------------------------------------------
 2 files changed, 73 deletions(-)

diff --git a/include/linux/plist.h b/include/linux/plist.h
index 16cf4355b5c1..73d359c1a053 100644
--- a/include/linux/plist.h
+++ b/include/linux/plist.h
@@ -132,8 +132,6 @@ static inline void plist_node_init(struct plist_node *node, int prio)
 extern void plist_add(struct plist_node *node, struct plist_head *head);
 extern void plist_del(struct plist_node *node, struct plist_head *head);
 
-extern void plist_requeue(struct plist_node *node, struct plist_head *head);
-
 /**
  * plist_for_each - iterate over the plist
  * @pos:	the type * to use as a loop counter
diff --git a/lib/plist.c b/lib/plist.c
index b0273533c04d..b05ae7ffea87 100644
--- a/lib/plist.c
+++ b/lib/plist.c
@@ -142,65 +142,6 @@ void plist_del(struct plist_node *node, struct plist_head *head)
 	plist_check_head(head);
 }
 
-/**
- * plist_requeue - Requeue @node at end of same-prio entries.
- *
- * This is essentially an optimized plist_del() followed by
- * plist_add().  It moves an entry already in the plist to
- * after any other same-priority entries.
- *
- * @node:	&struct plist_node pointer - entry to be moved
- * @head:	&struct plist_head pointer - list head
- */
-void plist_requeue(struct plist_node *node, struct plist_head *head)
-{
-	struct plist_node *iter;
-	struct list_head *node_next = &head->node_list;
-
-	plist_check_head(head);
-	BUG_ON(plist_head_empty(head));
-	BUG_ON(plist_node_empty(node));
-
-	if (node == plist_last(head))
-		return;
-
-	iter = plist_next(node);
-
-	if (node->prio != iter->prio)
-		return;
-
-	plist_del(node, head);
-
-	/*
-	 * After plist_del(), iter is the replacement of the node.  If the node
-	 * was on prio_list, take shortcut to find node_next instead of looping.
-	 *
-	 * prio_list is a headless ring, so from the LAST bucket ->next wraps
-	 * round to the first one; in that case node_next is the list head.
-	 */
-	if (!list_empty(&iter->prio_list)) {
-		struct plist_node *first = plist_first(head);
-
-		if (iter->prio_list.next == &first->prio_list)
-			goto queue;
-		iter = list_entry(iter->prio_list.next, struct plist_node,
-				  prio_list);
-		node_next = &iter->node_list;
-		goto queue;
-	}
-
-	plist_for_each_continue(iter, head) {
-		if (node->prio != iter->prio) {
-			node_next = &iter->node_list;
-			break;
-		}
-	}
-queue:
-	list_add_tail(&node->node_list, node_next);
-
-	plist_check_head(head);
-}
-
 #ifdef CONFIG_DEBUG_PLIST
 #include <linux/sched.h>
 #include <linux/sched/clock.h>
@@ -238,14 +179,6 @@ static void __init plist_test_check(int nr_expect)
 	BUG_ON(prio_pos->prio_list.next != &first->prio_list);
 }
 
-static void __init plist_test_requeue(struct plist_node *node)
-{
-	plist_requeue(node, &test_head);
-
-	if (node != plist_last(&test_head))
-		BUG_ON(node->prio == plist_next(node)->prio);
-}
-
 static int  __init plist_test(void)
 {
 	int nr_expect = 0, i, loop;
@@ -269,10 +202,6 @@ static int  __init plist_test(void)
 			nr_expect--;
 		}
 		plist_test_check(nr_expect);
-		if (!plist_node_empty(test_node + i)) {
-			plist_test_requeue(test_node + i);
-			plist_test_check(nr_expect);
-		}
 	}
 
 	for (i = 0; i < ARRAY_SIZE(test_node); i++) {

