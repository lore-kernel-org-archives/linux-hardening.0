Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612968;
	b=lAJwE3RnwBw/qWEkASXf5eEvyh2K+aPabjy0lUpQ1QAFVGp3amrmhAMO1SgPDeion369
	 L2LuIn4bLqW37oIXe2ID6zViqo+dFqa8/extEG2/KJ4FcO2balHbM5bJnaOcPhnAoLNYN
	 HrSPP8vg6Ktuo1VQdhBO6pb5cUwkzqdh7cnXAo0bBUPq5TZ3Cj3v4TGhiYu/LZMVm2TtK
	 jqUgXm/IqRBUsJbw1Wg/WRDpJfMGmswVJuCfMVNe1SC0dYx05KIRB25cTPOcAuxO1XTZi
	 IlBKaULK0W2nBBod5DhjWRM2p6+xnm7KIE48fHwCpL+gYpcD/ZqxI+FnT/fzk6IOyEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=hnF6eigSYXBSwTBXGakYilXcK2H00H/Sv3VqngorEow=;
	b=4Nz3xegsMLD52PKhYzenCaGSPOD5qER/6oHORvSzB38hKm04fn43vmI443YJ3IOrSV3g
	 oWnvui05x7GeEmYQK3CglvC3mPlfSsdR4LlQNuS77qno6pCRhst0Fu2uedZoM7yQ2vk53
	 xT8H5jA56SnIdQ6cB5Or9J8TQikJv4xtH/ziQ4KXB5tOI42DBaEMkB2mRqp7PovHCsdP0
	 hl+mDGx32LxI3VCgiDlIhCQXnuoUORgJXq6WBHMGZokX2ArrcOcp24ml2zsFAHZUh0NOm
	 /F8yg8QZMW7MmktN/RX4coCu4QGySPB9qlOF3KNsqYdshspiCGMvHUMS20RgsATqBBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Tqob9Ppl;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956FA606A339
	for <linux-hardening@vger.kernel.org>; Mon,  7 Dec 2026 03:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 956FA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Tqob9Ppl
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b5f67966adso24172517b3.3
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 19:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612967; x=1797217767; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hnF6eigSYXBSwTBXGakYilXcK2H00H/Sv3VqngorEow=;
        b=Tqob9Pplli4TlUWwk/BJ9fFHjnGEW0vtu6y+bcgST7ZmnF/xX4hFrRrDwGq/dr2yBY
         b9slJUSmjmQBik86FD7OvQEtx/Q/5J4B3UFtbeCddzNqeILjzYboMbznUqV2fIym0nA7
         YdsLJbOYLlYNOnefXw25YAC1EcB6ybiIS7GTQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612967; x=1797217767;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hnF6eigSYXBSwTBXGakYilXcK2H00H/Sv3VqngorEow=;
        b=YgF/denC8qQRSrKiJiETAi3Jd3sAj+f6/Er1PhobQfUlVbtXCVkA+dzlzVwoVGp1v5
         LvG8zBcOBbGuOQeXJy2qo3/jzmyOhMOJZxgBlvOfBAYFcfvAcCry815V9Td4fHviHJwv
         o8/NiFyhnOY0X7IJSxm8Zw1uxzmZbrJWHNO9wKCt1fbTxeTnJsBE74ipEpPTCml77ytB
         s4rEYcJmSZ+8pXgWAnXzDPSgxEJ8tS9VeHSXCofyi33RJv8AqdVEkmxDmgsfC2wutnv4
         Wzw05Zza+xhraN9JK9cnkruHphu4WV/LviosNBkwtTczSdDsEf3XQ6yH9xX8nn0Xo4Re
         jEyw==
X-Forwarded-Encrypted: i=1; AL+hErE+/jbXlC8Jov+uV/tNf2qJXcYvaTQdf65ne1zIKrDTXXe7N9qXjyBPNLVfq/s9SBpjSbuX9cvfzU/uzI6Pa0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1mgL0D48kBzuWj8sU3kuHXvYYLuJHwiNeTTgvTjtMPiUZq2Lt
	R7sH4Y3vtUfzDNoKbZ8NZIYaNEN2ecFgE1cnkxiZoWJEJ43xahxJsIKpGXsU1B9Tc0M=
X-Gm-Gg: AZFdTZfbkkVIeGt8b+nGV4iBtTbRLJCRkgxiTswWNMwTmUGZwTTS+gN5/ZLxOfxW8kP
	nQlMb0ZvmK25mgfc351LMH0yHiZ4X08pJ8bLClBVOpEdEMJB2x7l/nbWptgBGkmxYt/lNMXn8ig
	iN/Ige88pIqUJcAnbd3cTLlvy2/JleXF7sbgwhHVt9xXh9N3BKqUKy+vLNLO2sU+A9COdE0vUtT
	rbaCV9WpAo3+4p+7vtG0P9DzY+x5UXXte2n0MF49KPrm2lvAZ5gIEODvphh8rqC5RnRNFftMCMO
	3X9gF4WRuVl30K3zMZZMjRF/TvOtJDp9sMnP+KZVrA01G0hyT4+k3yAQejLiT4t5vfgmFRHW38y
	mSoHErIcMm9/5uK08hs7GSBNBAnRuI4ibzXWz9FV9WGZLx2T73QR7Du1FgH849pc7iDnUYRKhlr
	FUZi/QNyZsm5Spk6YQKTOEiEBxDd9wNROy+hzpdu1gp8x6Mg2rPw0Z/SDmavNIC/Ru04Cp3e1nu
	lD8SzA+opoazjqHZm4GLUPtoB+i/yah4vAH39bAyagignFe9yxyMc39/uuw0HmrbEVHNEW87FX1
	R/3W9UTRlmJ/a8ta8YHciN6b+nAdn7JgBfIXZ6Hm+lQ+7Ckf0bfW39cCzQWcH/htOhETe7DtYgA
	uO4OmpOvT9TgXGrPsf8p2K8JlMpLJMKchO1tzhFU/V97jmkXqpLtdDIruArGFyYXtxd4PhqsR+M
	gX2RfE77PxoF9RzMBb4J1jbPapbcezZunjc+JVRmuXl/vZof5TrGAqwO+8MxKQ6zcTIA2XVt4Pk
	4mEFFkh2h5+9hUFXUnzHrg=
X-Received: by 2002:a05:690c:7443:b0:8b4:c545:7cd4 with SMTP id 00721157ae682-8b660df9862mr39279597b3.66.1796612966532;
        Sun, 06 Dec 2026 19:09:26 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6603fedbcsm40285797b3.2.2026.12.06.19.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:25 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:23 -0800
Message-ID: <b888236ca1176e84a5ad3557b0adb4f1833c7e00.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 4/6] slub_kunit: Add a test for selecting SLAB_BUCKETS at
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

Check that memdup_user() allocates from the memdup_user buckets when
they're on, and from the regular kmalloc caches when they're off, as
with slab_hardening=nobuckets.

Make slab_buckets_enabled global and export it to KUnit so that the
test can see it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 lib/tests/slub_kunit.c | 37 +++++++++++++++++++++++++++++++++++++
 mm/slab.h              |  2 ++
 mm/slab_common.c       |  4 +++-
 3 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 40427f7edf4c..30820e041d34 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -9,6 +9,8 @@
 #include <linux/delay.h>
 #include <linux/perf_event.h>
 #include <linux/kprobes.h>
+#include <linux/mman.h>
+#include <linux/string.h>
 #include "../mm/slab.h"
 
 static struct kunit_resource resource;
@@ -324,6 +326,39 @@ static void test_krealloc_redzone_zeroing(struct kunit *test)
 	kmem_cache_destroy(s);
 }
 
+static void test_slab_buckets(struct kunit *test)
+{
+	unsigned long user_addr;
+	const char *name;
+	void *p;
+
+	if (!slab_buckets_enabled)
+		KUNIT_EXPECT_NULL(test, kmem_buckets_create("TestSlub_buckets",
+							    0, 0, INT_MAX, NULL));
+
+	if (!IS_ENABLED(CONFIG_MMU))
+		kunit_skip(test, "userspace allocation needs an MMU");
+
+	user_addr = kunit_vm_mmap(test, NULL, 0, PAGE_SIZE,
+				  PROT_READ | PROT_WRITE,
+				  MAP_ANONYMOUS | MAP_PRIVATE, 0);
+	KUNIT_ASSERT_NE_MSG(test, user_addr, 0, "Could not create userspace mm");
+	KUNIT_ASSERT_LT_MSG(test, user_addr, (unsigned long)TASK_SIZE,
+			    "Failed to allocate user memory");
+
+	p = memdup_user((void __user *)user_addr, 64);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, p);
+
+	name = virt_to_slab(p)->slab_cache->name;
+	if (slab_buckets_enabled)
+		KUNIT_EXPECT_TRUE_MSG(test, strstarts(name, "memdup_user-"),
+				      "allocated from %s", name);
+	else
+		KUNIT_EXPECT_TRUE_MSG(test, strstarts(name, "kmalloc-"),
+				      "allocated from %s", name);
+	kfree(p);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -517,6 +552,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_kfree_rcu_wq_destroy),
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
+	KUNIT_CASE(test_slab_buckets),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif
@@ -533,5 +569,6 @@ static struct kunit_suite test_suite = {
 };
 kunit_test_suite(test_suite);
 
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
 MODULE_DESCRIPTION("Kunit tests for slub allocator");
 MODULE_LICENSE("GPL");
diff --git a/mm/slab.h b/mm/slab.h
index 47a6cc8b22ff..9fbbd6ea5755 100644
--- a/mm/slab.h
+++ b/mm/slab.h
@@ -400,6 +400,8 @@ extern struct list_head slab_caches;
 /* The slab cache that manages slab cache information */
 extern struct kmem_cache *kmem_cache;
 
+extern bool slab_buckets_enabled;
+
 /* A table of kmalloc cache names and sizes */
 extern const struct kmalloc_info_struct {
 	const char *name[NR_KMALLOC_TYPES];
diff --git a/mm/slab_common.c b/mm/slab_common.c
index 3659ad7f3f7d..9fadd8e723ac 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -29,6 +29,7 @@
 #include <linux/memcontrol.h>
 #include <linux/stackdepot.h>
 #include <trace/events/rcu.h>
+#include <kunit/visibility.h>
 
 #include "../kernel/rcu/rcu.h"
 #include "internal.h"
@@ -418,7 +419,8 @@ EXPORT_SYMBOL(__kmem_cache_create_args);
 
 static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 
-static bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
+bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
+EXPORT_SYMBOL_IF_KUNIT(slab_buckets_enabled);
 
 static void __init slab_hardening_set_all(bool on)
 {
-- 
2.56.1

