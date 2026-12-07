Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612971;
	b=0uty+px5zX69csLtYsL2zXGHrT6uJIbcuMF9Emg0zodWV/6WgfYY57FwFDp19aYNA48P
	 9hgrVvef67hswnwUz5IgpYvMKVg73QfFEjat2RQM8/hARn/6Ts5qQbEriEHPYxFDHTjnL
	 fXI1f4CNTuTI/wDl2pQ4EpJkJz0DqmPfo54tTu7nuosE8iRhouTqVTVFoeVowllnhdAq/
	 ZZAlDgJpN4MD8w/weB4GYGNHUsN5IS6PDxbt1ZrS9SzOGF2loP4M7n3mtYe+sb5C0i1vL
	 irFJ15WB+Y/nVh39wy/Y4Jx3ldS+s8bHqvZtjmpdBYLz2XxH7JZ8nlyGfhjW9UusnLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=IBCVw7ZIdG4mUiat0zbKmqu5ZIN6mHiScwWFfhmPwHY=;
	b=ByQfQDikusTQaIY/X9TSnPCD4UUexuTnOR9PGLPnyX84qZdWQvUuur6s6zWvf3AlPy8B
	 dKOrL8hMhC6JZ6o1Ib2nlCe0lvnTneKrsk4RVU/mpxzoq+DAsIDHC4pdegYB9mQios+HG
	 VHOtESbd9371WiAql31BRwmYjPEfNV12ZYIKJAgfjpwi7DjO5OElMxLNpNlkM3IJhy9ib
	 4Dv9bGWjXZU0ex6/sOGDIDstp/wGL7vpb+9sLWhTr8eGcwxQeJQ73A+p6UkAPf0xLoDOV
	 X0tdtkbPj4HY+ERzEx9mPzT9fPrVCB3Z1w/y4sE6ErlV3MGMy5EFFYfEUn6kJls4oPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RQXInv0E;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D93606A326
	for <linux-hardening@vger.kernel.org>; Mon,  7 Dec 2026 03:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D93606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RQXInv0E
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4d86f5328so18635127b3.0
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 19:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612970; x=1797217770; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IBCVw7ZIdG4mUiat0zbKmqu5ZIN6mHiScwWFfhmPwHY=;
        b=RQXInv0EmyAe+CHRKoxPYE61ivWRfSLHrwjVK344Hykc5zqcciesvNdhbn5WMUqJ+H
         shTgrP9X9eE1CKnfBh3hNGUjz74m+xf64W1UN9w6SbnLa+4W/b3m7KgS4/bZotfIu38P
         9qt8noDJLZpp+gP6kxkvJPe3xVroVQevXRwpA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612970; x=1797217770;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IBCVw7ZIdG4mUiat0zbKmqu5ZIN6mHiScwWFfhmPwHY=;
        b=i0INVDCagDcLJsh1ckXO3e4HdZzlVlHIW4favgTedyxUB23L+uByJtmID6gFCF8hBV
         nQPPQ0ZoZGrZVVtJJZw4hWaQHIqSvT2GyAFtYZ4Cg2XzHIS7mYJWNoZOKYaDk3BGN/m/
         PS4/IXdzajA1re2KahDJG0rpGmJabud9/HHHAPp3NIT26iEQ6CLwnEEDz9WI9S+MqlwZ
         Pu9MkT9sOVWkldWQZLT81uWjUFHVnUnZpT+kdSsuYduQcRVtCTau0zTORVQUotv2BaPS
         MiaXpm/50ufcb1CLBsEEhQcVnVYJg9FFUxSCGz/G5d47HPASebC+7wPIQ2jb6kuPbnh9
         L4oQ==
X-Forwarded-Encrypted: i=1; AL+hErGMqfHFKg4G2ddBpd/vQnnwVJsIwbbcoJyl+UfYpdL5QXpwATeUjZLDhnMCBmEQC5sVSnkNoZgH/ntNdfSEAzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoMb5cgCEZoAftcHU+7gC4ZYiY4JF9x2kk/pK42TvIns5jFSyJ
	tIewsV5m7mjOMFbkssMjbQnca7h/5y2CKP7vSqobeLyuLye4BnI0+6J6SMV5GO4UVTY=
X-Gm-Gg: AZFdTZcREFaDXdcms6YJwPpIjP8x2AbjtAFnNF8KGwqrQOdop4tx4BtN/VBz5XJKKC/
	ENemA9775XNhLqJQo+WNjV8FvSGwp2rdwYvNPj+qdE4UMjRWX+pPQ2tvPq7ejOiD3oDoP3npvpx
	cKjzv3BuSl2TzA0ka9bSxDizkU+fMpp4HVfP24f7FHfSO/3qAaHkOa/CBbriO8QdrBzqfFGfWre
	GfGN46PMsY7xNDbjVWhl/j4jWElhq9taE8dzTU64oNKcP7cSOJVUcUYMuxW4qdO5+RIGE+ZpYa8
	FIb23IqGXLS4tfRMxSghU1pOe98tMMZfO7eHbT87uyYlUVZViQ/ECKRZGhC7tcWPF2WstUIuaiM
	PqJOKbnzLoDQp63U8HyWor6COFuiakS/SlZEESSpaFzNsyXnMnowRRwDzH0kJhwQ8aDF+d7oj/0
	rqsBbxpCgQd7zlKTHxQ5LFR5jUaonVSPs7HYneY6xjDs7fjVBu5O793j/gW1Zd0EOlbmBOk+YTX
	FiF7CRn2wMAlkrIHwwsh3qgURUTuObuEC5PhQ07wNDa4zjkLj7Gv/JaGCRc8K9wz1ibGG8Rknyp
	3o6G+E1KuJ7JqPOz92HN3ClBsvz1KNR1+WHw5YiJXAkhEno9xEusk9XEdl7oZ4/6JSNOckcGUsd
	cHWzlsXsXmU9Wu5t+lOLW93dxbwcm1CAL5otbsmalUNWbU8Fk1TSLtDzx27U4hlmv3KHSdIGMf8
	hni6N00hacqZiESxhG0RUrUO1wvOeZ+DB9MJ3FdEp7g7Xtqv9UIf5rwKJ63UmQu165Dxq94gKHW
	KeUhEvJaEympE8Xhnyl664s1x7fLv2slMlzQcHS4mTz
X-Received: by 2002:a05:690c:6207:b0:8b3:5121:3d57 with SMTP id 00721157ae682-8b660e13573mr37497777b3.63.1796612969958;
        Sun, 06 Dec 2026 19:09:29 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d59e7esm40363837b3.19.2026.12.06.19.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:29 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:26 -0800
Message-ID: <fc642c2ac7003ef4da583c859f4f43d182a3877d.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 6/6] slub_kunit: Add a test for disabling
 KMALLOC_PARTITION_CACHES at boot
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

Check that the kmalloc partitions are separate caches by default, and
alias the normal kmalloc caches when they're turned off with
slab_hardening=nopartition. The test is skipped on kernels built without
CONFIG_KMALLOC_PARTITION_CACHES.

Make kmalloc_partition_enabled global and export it to KUnit so that
the test can see it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 lib/tests/slub_kunit.c | 45 ++++++++++++++++++++++++++++++++++++++++++
 mm/slab.h              |  1 +
 mm/slab_common.c       |  3 ++-
 3 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 30820e041d34..4409e727659a 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -359,6 +359,50 @@ static void test_slab_buckets(struct kunit *test)
 	kfree(p);
 }
 
+/*
+ * Each partition copy is a separate cache, unless the copies were disabled
+ * with slab_hardening=nopartition: then they alias the KMALLOC_NORMAL caches.
+ */
+static void test_kmalloc_partition(struct kunit *test)
+{
+	enum kmalloc_cache_type type;
+	struct kmem_cache *s;
+	unsigned int idx;
+	bool found;
+	void *p;
+
+	if (!IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES))
+		kunit_skip(test, "requires CONFIG_KMALLOC_PARTITION_CACHES");
+
+	for (type = KMALLOC_PARTITION_START + 1; type <= KMALLOC_PARTITION_END; type++) {
+		for (idx = 0; idx < ARRAY_SIZE(kmalloc_caches[type]); idx++) {
+			struct kmem_cache *normal = kmalloc_caches[KMALLOC_NORMAL][idx];
+			struct kmem_cache *part = kmalloc_caches[type][idx];
+
+			if (!kmalloc_partition_enabled) {
+				KUNIT_EXPECT_PTR_EQ(test, part, normal);
+			} else if (normal) {
+				KUNIT_EXPECT_NOT_NULL(test, part);
+				KUNIT_EXPECT_PTR_NE(test, part, normal);
+			}
+		}
+	}
+
+	p = kmalloc(64, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	s = virt_to_slab(p)->slab_cache;
+	idx = kmalloc_index(64);
+	if (!kmalloc_partition_enabled) {
+		KUNIT_EXPECT_PTR_EQ(test, s, kmalloc_caches[KMALLOC_NORMAL][idx]);
+	} else {
+		found = false;
+		for (type = KMALLOC_PARTITION_START; type <= KMALLOC_PARTITION_END; type++)
+			found |= s == kmalloc_caches[type][idx];
+		KUNIT_EXPECT_TRUE_MSG(test, found, "allocated from %s", s->name);
+	}
+	kfree(p);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -553,6 +597,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
 	KUNIT_CASE(test_slab_buckets),
+	KUNIT_CASE(test_kmalloc_partition),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif
diff --git a/mm/slab.h b/mm/slab.h
index 9fbbd6ea5755..179a82d52f8c 100644
--- a/mm/slab.h
+++ b/mm/slab.h
@@ -401,6 +401,7 @@ extern struct list_head slab_caches;
 extern struct kmem_cache *kmem_cache;
 
 extern bool slab_buckets_enabled;
+extern bool kmalloc_partition_enabled;
 
 /* A table of kmalloc cache names and sizes */
 extern const struct kmalloc_info_struct {
diff --git a/mm/slab_common.c b/mm/slab_common.c
index ddae8721ba4c..bd966d8afcc6 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -422,8 +422,9 @@ static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
 EXPORT_SYMBOL_IF_KUNIT(slab_buckets_enabled);
 
-static bool kmalloc_partition_enabled __ro_after_init =
+bool kmalloc_partition_enabled __ro_after_init =
 	IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
+EXPORT_SYMBOL_IF_KUNIT(kmalloc_partition_enabled);
 
 static void __init slab_hardening_set_all(bool on)
 {
-- 
2.56.1

