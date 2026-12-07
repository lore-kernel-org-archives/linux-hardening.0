Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612965;
	b=4Tr1PeNiqW4rMgUVom0aUyhtn9aLXnGc5SnXXVr0HAXh+uhSK2vwJ+RFzMZ/dQky5q6s
	 PvxF/fUu+AaQTr0Ursh78ELJ4eXCpmmYVZfIdQWVzXCnxqUikFopIJCJsekAT/6vYI4OC
	 NF5o8C8JLytIROsQdfceUCh5wRot4SrgA0lvV+WMKSVcgi9BF7QWdtN/6SsC31vbkqJu7
	 gzaR8XES9KqhDxvgkzDSAMmnxhb5UL+s/ivVqNZG1NJY5+cmcRZi7fDittIsEYlcJf5Pu
	 TaRVhkau3rPfWZIovb1x0nQMRvGZ/V6aZIH9+7PPRf9lwJ8GPSN5/OE0gIyLZol/lmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=AF+7tPHlE9YgQu2AwiKRmuK7BaZSlXbTYiX9l3n6xwI=;
	b=KQ5Zp7Yvp8wiA5j82HExXp5omjVjIPPdIvv1yolOPHIXDCTuJQi1W3/xCB7nABErfxvb
	 2ht/lFTgFpzok3CZQp3b0hcSle4Zqma9gOmVcxFE0jzDiiyZFPw8jM2J1H8/3LKLE5o+P
	 SXIz03ZrCoGyH6dEqW2moinOE9+v/8qn+thjpzB2yIp2XHcWjKxhtzv2dmPY/PlbC399U
	 +/OAIrGSdKuc5vXbtCcct+80RbLQL4XWczB+yEnE/mjMd3V0uk4ADpD26zwZhwho1T2gi
	 /zDcN/tKPqCe/iKvrEoCWfwwlHToQWydTcJ9saJz2sls8cZnrsry73yd4c4l/p5tpFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NDWOZD3Z;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAE2606A681
	for <linux-hardening@vger.kernel.org>; Mon,  7 Dec 2026 03:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DAE2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NDWOZD3Z
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67ea52372f7so3249486d50.1
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 19:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612965; x=1797217765; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AF+7tPHlE9YgQu2AwiKRmuK7BaZSlXbTYiX9l3n6xwI=;
        b=NDWOZD3ZPOWDQ5RCdkGOhiSHG0aX24/U6Q/bFpAK5V1BOrNpqH9mXzTRX+xLIvVqMj
         fdilgXgHTneJjGTBxtHp3cRi5gBYc8HhLqsB1YOqAM9aQspwxodPPPle8h5qCWS6dVNt
         xyG4C7QDlai0dch2/uwAQIJ0c3F7EzqEqa6YM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612965; x=1797217765;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AF+7tPHlE9YgQu2AwiKRmuK7BaZSlXbTYiX9l3n6xwI=;
        b=kHukWB+NfPa1sXckONs4mInj9BX8Aeh0O18zsjBimXwFAwdw3iEolfHyvmOFPJCj/z
         dqv4ZZtjCSemqfk/T/RYomgXS+uVPRW1v4BbU9JyQsHa5HM+aaEzdvkc5oyRxxyMonW+
         QczdFgfsEhmzywxWX4zl7iwb1UYTlgYxUlFAyLAKZ2QIVsXLSSRqFXjzQGcQ9B0Axgt1
         +oO2JASp4hPrZTYL6jSn0h7j7NqQfmqWzzkDPD0VGc4rpewkxwTrDfB7L3WZGXOnArxr
         4nght6os7ub2QE/steGgCh/reuu6LeVBZTvJDuk2eJF566Al+eIVIcrcABS5aDQdF3+k
         jZsQ==
X-Forwarded-Encrypted: i=1; AL+hErFRi0x88gQjrvwzkNOEWQiGYsAsG+EOx6rhzxZHlo1f37MX/BnKOce+VnTzE48QjatNBDNoLfUfaCZXO02qUfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uER30xK9Z9bFkPfC0GCpCXhk9qTshr4giIffeDRvEvuDIFBO/88
	5wtOic6f3C9/Dfg8J8bs3F4ZYVM5gR3s+bLhy8E3tcHOiF3vERX0jJq92d0ROlO+0lc=
X-Gm-Gg: AZFdTZfsL4z1lxErcbX+HZ+0d6hv7cuDmrWchF5rqtGK1oRds7cGKdu2REcDMZ7nKp9
	JPnfveL7eNq2mx7cG/kMjRdCR17CRz57SL/AtZYJ5o9Hb62RUGcmOHspUj7A1/nvA7Xiqn6dAa/
	pvFyLaDfFGZ7kDqzPPaQyDFc7ROS0JapqqilIVFR1+hh2ZyhXj4u54533BpW5yy70P0hSPKTM/F
	VMOGzFKXUm9VXto7UC/cPJP5koC0L3xpFCCzrjt8u3nRJKlm38yoY73CF6TqyWwyMxYfKtvMb0t
	cEUbJpt+cRKizAWIGmBGdZX05LJ8WswatkO+kit5ZDVqSdHHYy8dcTlFtKMw+SHwZPR0sBJ1xup
	6To9/3DLbAHBrJzzGZGQOCCK8cnMNNpyvxJP1cMaf1K+962YOka02zO7WuhLZS5cBwca26Y6Jx/
	NhTk24CW+8jtpWrvg5LlWBT9aZhOttBeGv1muV0iyUExvYY3PFkXimb0alMtlSQ86TxkiolIKrr
	NXtQBFQWUZlgOQBy3NA3/iWN/DIwkYMt+xfWy3jpVafrOQ5ssXkZXUe+pWoEjxpMUskWr/y8WiQ
	8ftVXAxwGJBkdhXLQzRdEYzseMqAU4jBv/PrVuP+aPtcod7kk/oy0BHg18OTcuoR+i8sOw1Td/l
	zZSJD03SH503yeC6S+nurPttWdrwi6tMOxc1Pj+CtZbNW8MNbzZohTRP6JFLUAf8eASbsKsPgOS
	AdS67/VEEa+a+ENwg9KTVcM/aAOLz/oulFZ4B5emrJnL0/rvH0Bx56YCT51TNIkj8DmLqZgcEln
	yr/CHwynaAsBtJiq/Xtx4mvfZeRBly8Ndup+BgKmocO
X-Received: by 2002:a05:690e:1689:b0:67d:a102:b8f4 with SMTP id 956f58d0204a3-67ecdd77380mr5922823d50.0.1796612964436;
        Sun, 06 Dec 2026 19:09:24 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd04b79sm4252718d50.10.2026.12.06.19.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:23 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:21 -0800
Message-ID: <eb48b4b725265420361362019100cabdd1d327fb.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 3/6] mm/slab: Support selecting SLAB_BUCKETS at boot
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

SLAB_BUCKETS gives allocations with user-controlled size and contents,
like memdup_user() and msg_msg, their own set of kmalloc caches, at the
cost of the memory for those caches. It can only be chosen at build
time, so hosts which want it and hosts which would rather not pay for it
need separate kernels.

Add a slab_hardening= early parameter which takes a comma separated list
of options, so that the buckets can be turned on and off at boot with
slab_hardening=buckets and slab_hardening=nobuckets.

kmem_buckets_alloc() and friends now have their own entry points, so
building the buckets code no longer adds a parameter to the
kmalloc_node() family. So, let's always build it and have
CONFIG_SLAB_BUCKETS only set the default. Kernels built with
CONFIG_SLAB_BUCKETS=n still have the buckets off, but can now turn them
on at boot for the hosts which want them.

When the buckets are off, kmem_buckets_create() returns NULL, which
kmalloc_slab() already takes to mean the regular kmalloc caches, so
nothing on the allocation path has to check the setting. It no longer
returns ZERO_SIZE_PTR, which was only for kernels built without the
buckets code. Neither of its callers checks the return value.

slab_hardening= is intended to dictate every slab hardening feature
which can be selected at boot rather than only this one, so it also
takes "on" and "off" to switch all of them at once.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../admin-guide/kernel-parameters.txt         | 15 ++++++
 mm/Kconfig                                    |  7 ++-
 mm/slab_common.c                              | 52 ++++++++++++++-----
 mm/slub.c                                     |  9 ----
 4 files changed, 61 insertions(+), 22 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 34fe7d926ab2..df77d75a1de1 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6996,6 +6996,21 @@ Kernel parameters
 			option which can be undone by adding the
 			"hash_pointers=always" option.
 
+	slab_hardening=	[MM,EARLY]
+			Format: <option>[,<option>...]
+			Select which slab hardening features are enabled.
+			Options are applied in the order given.
+
+			on
+				Enable all of the features below.
+			off
+				Disable all of the features below.
+			buckets, nobuckets
+				Enable or disable separate kmalloc buckets.
+				When disabled, allocations use regular
+				kmalloc caches.
+				Default set by CONFIG_SLAB_BUCKETS.
+
 	slab_max_order= [MM]
 			Determines the maximum allowed order for slabs.
 			A high setting may cause OOMs due to memory
diff --git a/mm/Kconfig b/mm/Kconfig
index dee16cb0e238..86b10b5f2d0c 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -217,7 +217,7 @@ config SLAB_FREELIST_HARDENED
 	  freelist exploit methods.
 
 config SLAB_BUCKETS
-	bool "Support allocation from separate kmalloc buckets"
+	bool "Allocate from separate kmalloc buckets by default"
 	default SLAB_FREELIST_HARDENED
 	help
 	  Kernel heap attacks frequently depend on being able to create
@@ -230,6 +230,11 @@ config SLAB_BUCKETS
 	  of extra pages since the bulk of user-controlled allocations
 	  are relatively long-lived.
 
+	  This option only sets the default. The separate buckets can be
+	  enabled or disabled at boot with the "slab_hardening=" kernel
+	  parameter. When they are disabled, these allocations use the
+	  regular kmalloc caches.
+
 	  If unsure, say Y.
 
 config SLUB_STATS
diff --git a/mm/slab_common.c b/mm/slab_common.c
index 193b5a03bc47..3659ad7f3f7d 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -418,6 +418,37 @@ EXPORT_SYMBOL(__kmem_cache_create_args);
 
 static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 
+static bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
+
+static void __init slab_hardening_set_all(bool on)
+{
+	slab_buckets_enabled = on;
+}
+
+static int __init setup_slab_hardening(char *str)
+{
+	char *opt;
+
+	if (!str)
+		return -EINVAL;
+
+	while ((opt = strsep(&str, ","))) {
+		if (!strcmp(opt, "on"))
+			slab_hardening_set_all(true);
+		else if (!strcmp(opt, "off"))
+			slab_hardening_set_all(false);
+		else if (!strcmp(opt, "buckets"))
+			slab_buckets_enabled = true;
+		else if (!strcmp(opt, "nobuckets"))
+			slab_buckets_enabled = false;
+		else
+			pr_warn("slab_hardening: ignoring unknown option '%s'\n", opt);
+	}
+
+	return 0;
+}
+early_param("slab_hardening", setup_slab_hardening);
+
 /**
  * kmem_buckets_create - Create a set of caches that handle dynamic sized
  *			 allocations via kmem_buckets_alloc()
@@ -432,10 +463,11 @@ static struct kmem_cache *kmem_buckets_cache __ro_after_init;
  *
  * Context: Cannot be called within an interrupt, but can be interrupted.
  *
- * Return: a pointer to the cache on success, NULL on failure. When
- * CONFIG_SLAB_BUCKETS is not enabled, ZERO_SIZE_PTR is returned, and
- * subsequent calls to kmem_buckets_alloc() will fall back to kmalloc().
- * (i.e. callers only need to check for NULL on failure.)
+ * Return: a pointer to the cache on success, NULL on failure or when the
+ * separate buckets are disabled, see the "slab_hardening=" boot parameter.
+ * In both of these cases subsequent calls to kmem_buckets_alloc() with the
+ * returned value fall back to kmalloc(), so callers that can live without
+ * separate buckets do not need to check the return value.
  */
 kmem_buckets *kmem_buckets_create(const char *name, slab_flags_t flags,
 				  unsigned int useroffset,
@@ -448,13 +480,9 @@ kmem_buckets *kmem_buckets_create(const char *name, slab_flags_t flags,
 
 	BUILD_BUG_ON(ARRAY_SIZE(kmalloc_caches[KMALLOC_NORMAL]) > BITS_PER_LONG);
 
-	/*
-	 * When the separate buckets API is not built in, just return
-	 * a non-NULL value for the kmem_buckets pointer, which will be
-	 * unused when performing allocations.
-	 */
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		return ZERO_SIZE_PTR;
+	/* NULL makes kmalloc_slab() use the regular kmalloc caches. */
+	if (!slab_buckets_enabled)
+		return NULL;
 
 	if (WARN_ON(!kmem_buckets_cache))
 		return NULL;
@@ -1064,7 +1092,7 @@ void __init create_kmalloc_caches(void)
 	/* Kmalloc array is now usable */
 	slab_state = UP;
 
-	if (IS_ENABLED(CONFIG_SLAB_BUCKETS))
+	if (slab_buckets_enabled)
 		kmem_buckets_cache = kmem_cache_create("kmalloc_buckets",
 						       sizeof(kmem_buckets),
 						       0, SLAB_NO_MERGE, NULL);
diff --git a/mm/slub.c b/mm/slub.c
index 29bc004f186d..e051d4a3fafd 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5783,9 +5783,6 @@ void *__kmem_buckets_alloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, token
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		b = NULL;
-
 	return __do_kmalloc_node(b, flags, NUMA_NO_NODE, PASS_TOKEN_PARAM(token), &ac);
 }
 
@@ -5798,9 +5795,6 @@ void *__kmem_buckets_alloc_node_track_caller_noprof(kmem_buckets *b,
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		b = NULL;
-
 	return __do_kmalloc_node(b, flags, node, PASS_TOKEN_PARAM(token), &ac);
 }
 
@@ -7264,9 +7258,6 @@ void *__kmem_buckets_valloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, toke
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		b = NULL;
-
 	/*
 	 * It doesn't really make sense to fallback to vmalloc for sub page
 	 * requests
-- 
2.56.1

