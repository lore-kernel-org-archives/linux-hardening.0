Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612969;
	b=bKINjIvUtczWWO6UlrUti/m/OzBAq8lhR31IUZBrQk7CG73R+9KpGJHP53IaZOK6rSF2
	 4+jm86ECmpXEyAWQN2xAqBs+3CyFm2FOQgJBhRcsc6E40MV2ChMWuBJbQo+RAPeR5KFh+
	 NNH4tyzBBwDZdxHtRAxH7OqN562I+iBT7P1vpydV9jBm15+7ZM5T6m2e1vfAaiQ+lqXAk
	 aAjgYXljRIlCabQ83Fl+E5ngus6ecrLXU8nQhvQBYjcXvhiGS30Zg3nWN+hjR+lXJn4V0
	 WWPY3gFldxXP2PMZqIPmSPDeqjJiX1a8Fz8ogyMe0dgt/8jLoITskL7xd5L2SbUlhqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=8c/YOFfDy6tM67Yz63oTJ6EAhuHg2+MAD/YDzL343f4=;
	b=eQ2NCjXM5bZDRS3pqXQxbpteUkJUDcaNyOo+tgsQOMWnL+NXuU+4ybh/CpjpwnEit4eE
	 sPQ8XDOrKKAxBuwYisubIdoNl3Pzh3Lzzd+ZpasXQjwYlfpViwyUfs6I+AMJX3NgzG0Eh
	 WkcC5A9ZInS1g0E2Dtmi+sqfmO2UmDND+v2scYaJWaTcNyjQyD5uqEvvsegEmoOnYuUKP
	 utCblDJsJgnobqY7Y8vlhVvqu50twMfNu7Tp70qmFr+QSc6Ukf2s4lJAGAXy2WvcZ55O1
	 bFq+SNd/1VGgB1J5Tj1oHrMOz4xWcT8cWMqdTGsdlpDdOMTysHulNh5IPU9ih/IDMkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VS6whija;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB970606A680
	for <linux-hardening@vger.kernel.org>; Mon,  7 Dec 2026 03:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB970606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VS6whija
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-679a0b1c35eso959861d50.0
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 19:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612968; x=1797217768; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8c/YOFfDy6tM67Yz63oTJ6EAhuHg2+MAD/YDzL343f4=;
        b=VS6whijac8xdvBJUaX/+wZVN1ozhoVD3esgWmKrSCoSHplvL1mjDvA0TCN3ewuF7qV
         mHxzrFR7gJ/Z+1CtJtUZqd0+s/p7Z4FZmuekP/zdcJTd2KgOuSLTr7ZLbcTBBYwjnTny
         FYCv99kiUtZz28JM60gwH8Af3WwN1hYLHy46Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612968; x=1797217768;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8c/YOFfDy6tM67Yz63oTJ6EAhuHg2+MAD/YDzL343f4=;
        b=ME4dd9UHPDW5OMNA3/xrw+6W2INAgyXyKehrD1znRQK4s4wbx52ocl2sO8sGmBzo8z
         8ISZm1rZ8rQYYKP90OBUJcquNKkiO2/SEZwdAPKyvuFkkKSZHoQabP6+BcKyTzOmAOFk
         R/kciIll9sOWzw7GmUXCpyJdTgotPKKzj2IBRmH/Glbmc6S1aS1ZClv9b7pfEEG2j6Db
         YAQxplOH8ouIvgBtGE7cAcr/Ec7rHoHznPVaKMmzyxEDJk8n2YSII9ibi+AlLBeCSXni
         CR22krHYtte3UHIhrdz2drRmRAr+GsgkANw6Js53/+8SjzvC24/MYSAq4AuiPLOcrIOC
         LcxQ==
X-Forwarded-Encrypted: i=1; AL+hErFUnYgItHNRNDi1onJGcbDdVZ4eQeAHWErukfgiXBoa8m8PMQIEzVYB0jXrmiTm2sLytr8e6QyD5mj4aXxeJNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMG+E+3yR39cFL1gwNSHAg26qOK5W1FogpRhU7gzdzjKOyGtGv
	sIww9KXRx0jfm1IHpvZSPxwI/8XUrvxyNFjaYg1PqIooEnbXIA/R2EodijOMOm6FMjg=
X-Gm-Gg: AZFdTZfhIZOi33vYhPQrgdvGE43oSCD+Wdp4AeSMD+X4izycNn4YH3H4xFyiu2KRdXR
	HfoQ97Ql9feKqlV/jxG4UjMEdsnVoEY58szsfdDmIeSvJd3ITlexVL9qbPmLIjneQM5EH2ZVDcw
	8PoldHpP2as3Gebaou10ViBU9LUQSso9+LGqfWnZdrYJAiCaxhmyBfifT1x6lUqibv2ObLV65nK
	ej4oma4Ef7adxHzK5B/yKwk7LunaqfuqkgxXQcolOqs5OicRUoIno8jDQ2BwEnE+7Vv47O0vghz
	lnYMlc8Wime7LHtsSN6JGcZZs1r4WvwoyVKX50NXn/U8+3jecVNoy6gK9CwXpAlUTF5w9VPHZsc
	Gu1YNRZF86lBE50yE8OxsSM2c6uDhPf99g9bVVVxmoNMf/nOfSsVEWzlmvuokl6Ui9T5yU7cYgI
	dCX+qAwzks71kRG5QPZznQiYAcYIuubWs9Y4hPkXyA+S/o9Eaq+Md7SXYfrBfq0hb20iWE/ybSc
	4n1PmvBS19MdgjNstxVJMekuLDm8YPlYdVEInh2wsLu2YfzU1xOd6+mnrPu2/AFwuFn/CHonmIQ
	rl3WftgzrMGh9sHLkAac5TV0S59/Vc+JLq6NEVb7X5K6HtjHe0gKHVLU0cdu1Lakw8Nt/5wX83r
	tWAyAhxLmQgS8y+FHOy0pGdsKtQYaP1X/14JDuUdMpRg0g+bHmuMvlwbq+b/Rw3mI0JonhLQX3R
	ZvC8mZZsX2CvEsMdbq3Kdi5h543pIjR013BNT+nBtjapOrSnSllUTe5rZ5OKC/FciCjggkQ5RNJ
	Jx+YPn8DIPJwHP8LKKqA/Q=
X-Received: by 2002:a05:690e:191a:b0:67c:332f:3fdc with SMTP id 956f58d0204a3-67f7248bd41mr4262467d50.82.1796612967849;
        Sun, 06 Dec 2026 19:09:27 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1e19asm3923302d50.18.2026.12.06.19.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:27 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:25 -0800
Message-ID: <52dee5b5e00d5f469729485690e981800184b5ce.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 5/6] mm/slab: Support disabling KMALLOC_PARTITION_CACHES at
 boot
To: Vlastimil Babka <vbabka@kernel.org>,
    Harry Yoo <harry@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
    Christoph Lameter <cl@gentwo.org>,
    David Rientjes <rientjes@google.com>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Kees Cook <kees@kernel.org>,
    Marco Elver <elver@google.com>,
    GONG Ruiqi <gongruiqi@huaweicloud.com>,
    Jonathan Corbet <corbet@lwn.net>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

KMALLOC_PARTITION_CACHES creates several copies of each normal kmalloc
cache and spreads allocations across them. That costs a fair bit of
memory: Harry measured about 18 MiB more slab memory after boot on a 64
CPU, 64 GiB VM, mostly from under-used slabs [1]. It can only be chosen
at build time.

Add partition and nopartition options to slab_hardening=. Partitioning
is still enabled by default on kernels built with
CONFIG_KMALLOC_PARTITION_CACHES=y. When it's off, the copies alias the
normal caches rather than being created.

Unlike SLAB_BUCKETS, the config option still decides whether the code is
built, because with it every kmalloc() call passes a token and picks a
partition from it. Kernels built without it shouldn't have to pay for
that, so partitioning can only be turned on at boot where it's built in.

Let's leave kmalloc_type() unchanged since each index simply resolves to
the same cache when partitioning is off.

Link: https://lore.kernel.org/r/179312451613.474906.1475329637924619088@kernel.org [1]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../admin-guide/kernel-parameters.txt         |  7 ++++++
 mm/Kconfig                                    |  5 +++++
 mm/slab_common.c                              | 22 +++++++++++++++----
 3 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index df77d75a1de1..0061767a99f6 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -7010,6 +7010,13 @@ Kernel parameters
 				When disabled, allocations use regular
 				kmalloc caches.
 				Default set by CONFIG_SLAB_BUCKETS.
+			partition, nopartition
+				Enable or disable kmalloc cache partitioning.
+				When disabled, the copies of the normal
+				kmalloc caches are not created.
+				Only available on kernels built with
+				CONFIG_KMALLOC_PARTITION_CACHES=y, where it
+				is enabled by default.
 
 	slab_max_order= [MM]
 			Determines the maximum allowed order for slabs.
diff --git a/mm/Kconfig b/mm/Kconfig
index 86b10b5f2d0c..7c1b09769fc5 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -265,6 +265,11 @@ config KMALLOC_PARTITION_CACHES
 	  limited degree of memory and CPU overhead that relates to hardware
 	  and system workload.
 
+	  The partitioning can be disabled at boot with the
+	  "slab_hardening=nopartition" kernel parameter, in which case the
+	  copies are not created and all normal kmalloc allocations use the
+	  regular kmalloc caches.
+
 choice
 	prompt "Partitioned slab cache mode"
 	depends on KMALLOC_PARTITION_CACHES
diff --git a/mm/slab_common.c b/mm/slab_common.c
index 9fadd8e723ac..ddae8721ba4c 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -422,9 +422,13 @@ static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
 EXPORT_SYMBOL_IF_KUNIT(slab_buckets_enabled);
 
+static bool kmalloc_partition_enabled __ro_after_init =
+	IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
+
 static void __init slab_hardening_set_all(bool on)
 {
 	slab_buckets_enabled = on;
+	kmalloc_partition_enabled = on && IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
 }
 
 static int __init setup_slab_hardening(char *str)
@@ -443,6 +447,10 @@ static int __init setup_slab_hardening(char *str)
 			slab_buckets_enabled = true;
 		else if (!strcmp(opt, "nobuckets"))
 			slab_buckets_enabled = false;
+		else if (!strcmp(opt, "partition"))
+			kmalloc_partition_enabled = IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
+		else if (!strcmp(opt, "nopartition"))
+			kmalloc_partition_enabled = false;
 		else
 			pr_warn("slab_hardening: ignoring unknown option '%s'\n", opt);
 	}
@@ -1032,10 +1040,16 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
 		flags |= SLAB_CACHE_DMA;
 	}
 
-#ifdef CONFIG_KMALLOC_PARTITION_CACHES
-	if (type >= KMALLOC_PARTITION_START && type <= KMALLOC_PARTITION_END)
-		flags |= SLAB_NO_MERGE;
-#endif
+	if (IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES) &&
+	    type >= KMALLOC_PARTITION_START && type <= KMALLOC_PARTITION_END) {
+		if (kmalloc_partition_enabled) {
+			flags |= SLAB_NO_MERGE;
+		} else if (type != KMALLOC_NORMAL) {
+			/* Use the normal caches, which have already been created. */
+			kmalloc_caches[type][idx] = kmalloc_caches[KMALLOC_NORMAL][idx];
+			return;
+		}
+	}
 
 	/*
 	 * If memcg_kmem is enabled and this is a KMALLOC_NORMAL or
-- 
2.56.1

