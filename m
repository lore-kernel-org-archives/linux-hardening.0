Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827811;
	b=Gpotb1gWLKsv22PLdJtXyC2OoQjQO4G/JcY/rrDKIwTaV5+EPzGmck2PoLPt7vcb/WkN
	 1UNcDBDDGeHBR3U+6q7pBXNI4IzrUSFWkDcL4KwGAysbi10ygOIY/67UBq6GQT99pxc/R
	 UMqezm3RexvPWttAFw02JUeHf/CuS8BnIsjy7ehrmH/LlXX23y3V+A7wZp/Myg4HLUDMQ
	 SrWqg0dI/aG2Y6l6xEV20NY+ALKs+4ykOozIwqnzUiWkDRRiKltJ32DmqR6lV05eGux98
	 QXggCQgAUsq4ZmIC+9IBVhiYQRWlrOBFuQQet19fk2MA8shQpEzIjwTg07HkUwgaOmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aPhZwg0c/JiF3P1Q5aQXduCfgRh+ld5lVP9eVVOwTDE=;
	b=aotRrH5Wtb3lFFUHToVOBKRzcz5uqSOQyOptmeij3w2hpfP1HGjy9ZdXukfjyQsDo8aR
	 OQ4D+ObL281sGIjmdHlbHi0fJdqVbIBa2xb3P8jSsjn0LHiA7yVxpqZqbjeTo+XFlaX7p
	 +HSWP8thYG9mbgnteXv2vO4G5Zj3d0MtlfwaD+TayffcMc2rZuwfg5lZL58LnRLGEeQlH
	 FEdATf5vQKUW9SsunVLVSC2bFzOOD9ned3toEAfIOYfvDh6QftS2S8hraUq5qsg7eUHEG
	 yVfb8BzBApPGbikbeAlXYC1RiinTMyasiTbbHGSmjBqTMwxic5wwSR59hB4T4Auz/5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGfNXLi+;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF928606A69A
	for <linux-hardening@vger.kernel.org>; Fri,  1 Jan 2027 18:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF928606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGfNXLi+
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso6748eec.0
        for <linux-hardening@vger.kernel.org>; Fri, 01 Jan 2027 10:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827810; x=1799432610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aPhZwg0c/JiF3P1Q5aQXduCfgRh+ld5lVP9eVVOwTDE=;
        b=GGfNXLi+kqoTxvDiNK07unxSWw/B17ikoUpaE5zHJR91Eap1eEh5dTY+CkC4sRoJfd
         WL1gZYuJ5jHdo2r22Ama7cyiXnl+gWkfw/Mzo6IAPcfRJCgrmliEKYny6rLyEQ1Ia2kb
         1xSFpdoX8zNQqeS4iu3E9e+etkFx/L32a5oNW62L1l8J4z4DJcnWAKEts7G3kTg6K2QP
         8DxphOB/wPwDyPmFOyBeLm1sB9otw3h/XNOdiIHRzxGFe0+9N3IlGstdqcquaPHj+Lja
         QiWhWz/9AiQWj7iq+gcHe4yPy3mI64KHaxwscMomo0ZaKyxpwbvH4R4T+HnxcsevKnhz
         3n8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827810; x=1799432610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aPhZwg0c/JiF3P1Q5aQXduCfgRh+ld5lVP9eVVOwTDE=;
        b=BhTP7ZG22PpzGRqEZliNVCXkEK6H4ZguUQX9XSBDu8zMTA6LA/pPo8XsIhWRDBGo24
         BowWFBLbvnpPOL4bPkjPoFWQ9+WJ2S3covmhSca3Qq4w9+fokUGvEc95D2FpQlqsk/CJ
         OGgeVPALvb8X3cZ2Kq2c581mHUT4+KiTT5HPkQLU2J07yapbeN6qfSDPe3hTNdsaooSK
         TtVFRj50HcGL9gDV1sjr7FNSItyQocQReLHYIucKaY+iff+hT5WM73/tvxSCw/Z0MZW8
         bLmCUr8tgZtrdSSDTzulgubQcPoVOxKs8bDN+22GHy8RG+/b3YngiEB4tyxi1UPAtkmI
         1mxw==
X-Forwarded-Encrypted: i=1; AL+hErE1eL0/+SLsPbt9qoeqysXTf/THIluuVjGvwcMqQIgefKCAp0NOOz5zPEOIXtZ7/EanS9KI5OgtYHC14pQress=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnvFFxqeqQBuzRJRezBqkZNiNKxztGdOtF2Z4YIZ21VDMxivB4
	5oGHBmgjCLHjXbUZ9kQxPjIt+lwLb5lIFpF/hGlQmlJ/16iuysBWSWVb
X-Gm-Gg: AZFdTZeEtQP6AlcDiAXVsHRdQeqE2jk3GuyNZ9OZWDOBqxiRJyS46m5jiWKNAYij7fR
	Sg1gxwSpZJ9FKpYGB5caXvI5YQQll5wASjuQ+a1uu4J1iWcoDkdSuPUZ/GQ6BP61XVu+0ma6L4t
	ZnOCEPrLIKoQZQI2LH9UVDN1ouStbmsHEyj5jDRdREGd9xU2zwXvvFBL68vt6ultzjc0kz5eVP4
	KW/PbrchveRpfEAE66ah+Euwk8W13G6ryHgCzrMw3uZ3GzO8ivYHCqIwF26wT3mykw2yknmorL/
	d7SusV/oVaAwubTrE8RYLu2a4n6lrZVr1+e0OoKEZ1Ju6LAP9wJJN1hBnSDai6hgrfx+8MOivGq
	x3Q8HqDDb2s2PZxNEnGyvz3UdVMUUsCqb0kGxVoh7YICJq2XOK5GzJGpwogmteR2aC1ZqiggUMw
	bGGT6wiV92ALKy5ZcowpjIGJ3v5s48M3QccQMZbiGshLSQZGGKciEegwKZG8DDfifvyEeK3Kg61
	RmCQ6/rEmO6Abzu5J+pxwcf4I18ghezjtZsapddD3Uniux8Dur/BKWZK9h1JqxVU7M3ksgBao2h
	RahLvON8ut9sljPNT58GVdvTtpYSyjHL4mxVgtZkG75oAfCn4vP6g+wBJ6mMNCNi3Fo6ByE+6Ec
	bm1kGyKVgs3uaIDPQ9DvBy0lj60Hu+zLmZ+gImtlhRwojIyKZ7pREm/IXKdMe1aiBwJ5oXTQcXl
	9tUfYdE/rlhvjKVOAU+FcELW2jQa1EjcXp7shKgRxNUYPriDSsFowsKAXLbQLwQ3n+KuPVDWbY2
	nSIhjuPm/jdbsmnGv92PGRKif71jZCO/uVPcK1aDxY=
X-Received: by 2002:a05:7300:50a:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38b27918350mr49479862eec.30.1798827809647;
        Fri, 01 Jan 2027 10:23:29 -0800 (PST)
Received: from JB-DELL ([70.9.97.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm81895974eec.27.2027.01.01.10.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:23:29 -0800 (PST)
From: Ievgen Bondarenko <sactransport2000@gmail.com>
To: Kees Cook <kees@kernel.org>,
	Marco Elver <elver@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Will Deacon <will@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-hardening@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] lkdtm: Add tests for corrupted hlists
Date: Fri,  1 Jan 2027 10:22:45 -0800
Message-ID: <20270101182245.1976-4-sactransport2000@gmail.com>
X-Mailer: git-send-email 2.51.2.windows.1
In-Reply-To: <20270101182245.1976-1-sactransport2000@gmail.com>
References: <20270101182245.1976-1-sactransport2000@gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Ievgen Bondarenko <hi@ibondarenko.com>

Add CORRUPT_HLIST_ADD and CORRUPT_HLIST_DEL, which do for hlists what
CORRUPT_LIST_ADD and CORRUPT_LIST_DEL do for struct list_head.

Signed-off-by: Ievgen Bondarenko <hi@ibondarenko.com>
---
 drivers/misc/lkdtm/bugs.c               | 56 +++++++++++++++++++++++++
 tools/testing/selftests/lkdtm/tests.txt |  2 +
 2 files changed, 58 insertions(+)

diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
index 7c799fef8..fd257c6c1 100644
--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -650,6 +650,60 @@ static void lkdtm_CORRUPT_LIST_DEL(void)
 	}
 }
 
+static void lkdtm_CORRUPT_HLIST_ADD(void)
+{
+	HLIST_HEAD(test_head);
+	struct hlist_node good, bad;
+	void *target[2] = { };
+	void *redirection = &target;
+
+	pr_info("attempting good hlist addition\n");
+	hlist_add_head(&good, &test_head);
+
+	pr_info("attempting corrupted hlist addition\n");
+	/*
+	 * hlist_add_head() writes the address of bad.next to
+	 * test_head.first->pprev, here target[1].
+	 */
+	test_head.first = redirection;
+	hlist_add_head(&bad, &test_head);
+
+	if (target[0] == NULL && target[1] == NULL)
+		pr_err("Overwrite did not happen, but no BUG?!\n");
+	else {
+		pr_err("hlist_add_head() corruption not detected!\n");
+		pr_expected_config(CONFIG_LIST_HARDENED);
+	}
+}
+
+static void lkdtm_CORRUPT_HLIST_DEL(void)
+{
+	HLIST_HEAD(test_head);
+	struct hlist_node first, second;
+	void *target[2] = { };
+	void *redirection = &target;
+
+	hlist_add_head(&second, &test_head);
+	hlist_add_head(&first, &test_head);
+
+	pr_info("attempting good hlist removal\n");
+	hlist_del(&first);
+
+	pr_info("attempting corrupted hlist removal\n");
+	hlist_add_head(&first, &test_head);
+
+	/* hlist_del() writes the address of "second" to *first.pprev. */
+	first.pprev = redirection;
+	hlist_del(&first);
+
+	if (target[0] == NULL && target[1] == NULL)
+		pr_err("Overwrite did not happen, but no BUG?!\n");
+	else {
+		pr_err("hlist_del() corruption not detected!\n");
+		pr_expected_config(CONFIG_LIST_HARDENED);
+	}
+}
+
 /* Test that VMAP_STACK is actually allocating with a leading guard page */
 static void lkdtm_STACK_GUARD_PAGE_LEADING(void)
 {
@@ -904,6 +958,8 @@ static struct crashtype crashtypes[] = {
 	CRASHTYPE(PTR_BOUNDS),
 	CRASHTYPE(CORRUPT_LIST_ADD),
 	CRASHTYPE(CORRUPT_LIST_DEL),
+	CRASHTYPE(CORRUPT_HLIST_ADD),
+	CRASHTYPE(CORRUPT_HLIST_DEL),
 	CRASHTYPE(STACK_GUARD_PAGE_LEADING),
 	CRASHTYPE(STACK_GUARD_PAGE_TRAILING),
 	CRASHTYPE(UNSET_SMEP),
diff --git a/tools/testing/selftests/lkdtm/tests.txt b/tools/testing/selftests/lkdtm/tests.txt
index bec57a029..f86eb4346 100644
--- a/tools/testing/selftests/lkdtm/tests.txt
+++ b/tools/testing/selftests/lkdtm/tests.txt
@@ -15,6 +15,8 @@ FAM_BOUNDS call trace:|UBSAN: array-index-out-of-bounds
 PTR_BOUNDS call trace:|UBSAN: array-index-out-of-bounds
 CORRUPT_LIST_ADD list_add corruption
 CORRUPT_LIST_DEL list_del corruption
+CORRUPT_HLIST_ADD hlist_add corruption
+CORRUPT_HLIST_DEL hlist_del corruption
 STACK_GUARD_PAGE_LEADING
 STACK_GUARD_PAGE_TRAILING
 REPORT_STACK_CANARY repeat:2 ok: stack canaries differ
-- 
2.43.0

