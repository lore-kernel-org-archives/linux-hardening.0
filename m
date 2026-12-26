Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290045;
	b=y9IhsbYFZNIIn7Gzf6rJcP2nzcg+BXhM8ylBmNBZBfrRXhdjzmzLce/WnKsYfK8qEDT9
	 PINYOAWAaQpDkpB1zALtaibGh9jOyX9iliP9CI5RPtPcyxNyl9E92m7tmvikGm1//QJhD
	 moEtpk2dd9SKCxIiyTM0ho3rr5XZP6iXgi3UekpyadgU8M7EjUJ+1csyUHK2ubgfgHWZ6
	 Z63rqS/XsTrn2/eyvBI6xMWOHkSrlpILoYCZ5ZWP3wyLIephAYHUz7n3s9srCWwhOOb0r
	 eJtrvJCfA3NFT4QDD47n6KQvxvhNilGKGIo5orSwvO53vP2YZXqa3DjCmZZEo/S04gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y4aN7jrO33G/918bhMhGCareyKXNX8q7XwsvIbIoXkY=;
	b=gIAXlpTJ0c22aB5meNL+H5Zsm9xKhtQG0kjpn8Uj0f34ziJOJr9+QmD3ki/5ztD95BUn
	 ajd5p289oIHyvUZ5xa6XZng/OU0knwET99Cuv0CKss3wPt7rMSJRCVQzypfCX0Shjismp
	 DFyPItCRCe9VgoeIyhGHSQoBz+My7ABeXWqIY/1H/6Cqkunc7A7WGv7eMjdijYfuwGJax
	 6pYKsdWitHra3Wo8q4/eyBwQnbZnNiPmDkRVk7IU5V7+mryWu1QHaikdbo9TD8GR670qQ
	 WuJ9uFNTi4Zv/lkKoFkZebPvvmsWi8YvQ/WKmLUuIcupjf0PnSRD+/oyw86pCph7GPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ierRgFYk;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0079B606A31F
	for <linux-hardening@vger.kernel.org>; Sat, 26 Dec 2026 13:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0079B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ierRgFYk
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1949926b3a.3
        for <linux-hardening@vger.kernel.org>; Sat, 26 Dec 2026 05:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798290044; x=1798894844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4aN7jrO33G/918bhMhGCareyKXNX8q7XwsvIbIoXkY=;
        b=ierRgFYkgcmRPSPZGHql1+SljnPh7aobj6NTJjuKXSgQ903nTs8Msiji2skZnx6M2G
         NdTEvcQtGirHec+aSIvJz9c6HT5D5N8qRRSf0x7rBSDF+et4yGOnxG4yL8s2k3BipyZm
         n2vZWMjh5GXXZrDYMP1Ng80h7Y/2j6TiA1+ugOFOwwcNPTK6qfRHmPRX+bKCbVdr+Rxm
         dBKjVSNBjj68CX4dWz0uD2agZlMha1iMusUfI5Srx397QbDnRiyd99SehqamDLOTprm0
         kmvg8cY1nGi6+emJLt5/GYhboPd089ka5+jxSc/KIigGU1b//ilmcaZvRFSbfo81cSSj
         8mPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290044; x=1798894844;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y4aN7jrO33G/918bhMhGCareyKXNX8q7XwsvIbIoXkY=;
        b=RuI/68kIHCQGXwhTzhcpPN7JwJEd9bv/7b3yvvYI2Mi6Rx23ylMvrnBytFAbWpo1xh
         UoEERNecjmjI8ym11BsJ8+UqisAA4sCmORNE6RFh6A8qFxwr/7+diKay5e3Blc/PFvPf
         U8I0zFdqFTz3RLW9Wx6EiIUcRBoMy/hLHcj6NdTB5pCCiFc2qKMDtze0GiWTURoo/ZDa
         gm1I7l86PoNh2OpERZJ4GU/K8tgtaGM7u5eTww7GIYdwDLqcyKi7TZXJWhTvpdCbFCdL
         da+1QwtEBaZF8Ovv4Gl7SKHz6JqGeu4Vq8xd6gjyiIUTaRQ81ygWBHtk7w7K5/mWRKfb
         PL7A==
X-Forwarded-Encrypted: i=1; AL+hErG6tryXfnL9ns4Y2Vj9H0+jpSjrhJQYMiX+dqpsNWixCPzdP15AWVRc5p7msScqMHW+FnSL2Y9BpR4tT+3apVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6JyLdm1Savv8DTSObHjEz+D/AgSJIhLhUYPf4k23mIwiDyXTW
	SH/6Mhfv7/LbiovDEkyuyfQzvkv18KiaQM6k1QHUC0KYNFEjFEXiom5I
X-Gm-Gg: AZFdTZcd+TEI38UYH04FAm7UvpmQng1fc0fHrs8OmDH0QLswi366M7Rs3+X5IXCFE4Y
	c+VCw82Az3TIlDZIUHUKnWsaq4viFVYU1RgXUx5KjQbEHO7UFlmpTi5NKQaDzyKfgSn49zD2fHo
	HeGrfapK3kqCXPHfpraU2fQKeh2qz0THFXwL0+chr3JimJLQaacJbtbEjJcIw935DY49t+Y1w9T
	Asv0/kU6xCxkcsvljGe5sbiNbqU4iwUIydYMoSwvKi5c4ezyY1++Pz23amV1RC5hWyqal7+5iH4
	fhnvrjHvQe0CiphzGruLyQCuJEHOA5sgGCiLazFm2DK8TlQagPybm4+B/fj51mK9FtwpR20xGk2
	34Zmc5mRU4vp5QmMSvKX51kXIZ8Vm6JK3jvYjthkhhsWQQK0JUBnSuzk2qq5z7cbCWd0UWkAl8h
	qstMu0OQ35BzkheszerjLzubdzplCQ5RcVeGzbF40iHNnJjMImDkiPn0dewOiypYVW+pUuoyP08
	tQspx1sweu9WTJt3DK5gK22sT7OTNOCrpdbxphk3uO+vDJEqiH6TKmTn/8KrAEPvs27/cqE4yjj
	JSQJZMXgLxBuGamMkZjPn/anbDK1nfNZYWeYHMbUuI2TQBgMBJFbVWDB2ZU=
X-Received: by 2002:a17:902:fc86:b0:2f7:4ed9:3bbb with SMTP id d9443c01a7336-2f772110a99mr95336015ad.4.1798290044228;
        Sat, 26 Dec 2026 05:00:44 -0800 (PST)
Received: from [192.168.1.199] ([129.225.233.215])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm148431775ad.60.2026.12.26.05.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:00:43 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Brendan Higgins <brendan.higgins@linux.dev>, David Gow <david@davidgow.net>, Rae Moar <raemoar63@gmail.com>, linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org
Subject: [PATCH] lib/tests: string_helpers: Test sysfs string matching
 boundaries
Date: Sat, 26 Dec 2026 21:00:19 +0800
Message-ID: <179829001994.15208.2866272516152050934@gmail.com>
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
Content-Transfer-Encoding: 8bit

Exercise the sysfs comparison through sysfs_match_string() with one
and two trailing newlines. Check both sides of the explicit count
boundary with __sysfs_match_string().

Place a valid entry after a NULL in the same array so an implementation
that skips the terminator can be distinguished from one that stops there.

Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: OpenAI Codex helped draft the test and run validation.

 lib/tests/string_helpers_kunit.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/lib/tests/string_helpers_kunit.c b/lib/tests/string_helpers_kunit.c
index 9fbe91079..fc1e3ff58 100644
--- a/lib/tests/string_helpers_kunit.c
+++ b/lib/tests/string_helpers_kunit.c
@@ -8,11 +8,13 @@
 
 #include <linux/array_size.h>
 #include <linux/bug.h>
+#include <linux/errno.h>
 #include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/random.h>
 #include <linux/slab.h>
 #include <linux/sprintf.h>
+#include <linux/string.h>
 #include <linux/string_helpers.h>
 #include <linux/types.h>
 
@@ -621,11 +623,25 @@ static void test_escape(struct kunit *test)
 		test_string_escape(test, "escape 1", escape1, i, TEST_STRING_2_DICT_1);
 }
 
+static void test_sysfs_match_string(struct kunit *test)
+{
+	static const char * const names[] = { "red", "blue", NULL, "green" };
+
+	KUNIT_EXPECT_EQ(test, sysfs_match_string(names, "blue\n"), 1);
+	KUNIT_EXPECT_EQ(test, sysfs_match_string(names, "blue\n\n"), -EINVAL);
+
+	/* Neither the explicit count nor the first NULL may be crossed. */
+	KUNIT_EXPECT_EQ(test, __sysfs_match_string(names, 1, "blue"), -EINVAL);
+	KUNIT_EXPECT_EQ(test, __sysfs_match_string(names, 2, "blue"), 1);
+	KUNIT_EXPECT_EQ(test, sysfs_match_string(names, "green"), -EINVAL);
+}
+
 static struct kunit_case string_helpers_test_cases[] = {
 	KUNIT_CASE(test_get_size),
 	KUNIT_CASE(test_upper_lower),
 	KUNIT_CASE(test_unescape),
 	KUNIT_CASE(test_escape),
+	KUNIT_CASE(test_sysfs_match_string),
 	{}
 };
 
