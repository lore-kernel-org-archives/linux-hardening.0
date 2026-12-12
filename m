Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061167;
	b=n8o0W4WfqTiquIlG/kNpLnku9PkMWVPUmBiz5djAxqwEsEHsd/n+dHrFG+MqneugJA0D
	 7HpHtgaQiJ+3jmQHj3z0+ACgbou2i+GHG/d1dUWlX7QBkQgFbg5ez55kzMB9VpGkc3/N2
	 BGJ7hCkLwMPe1yhngQAoJ5jg9Q785xfJBLlE6zOVoDfZ+K4HMrFcrG7tRZwe6lh3d/oQP
	 QAJHt6xOzRFqXR3/xd54qTidaTiXOMLiv4LRmAdckSzxvt7pi9kXYeTkhIomASLiivU/N
	 2KDGTYPMXhLeQiLDrt5aP+Qtoh8PlSRz49Qxy3g8nDvX7cS/ntO+OKjeibwA5N/4Dbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lYkA4retE/nlBMY0YXS14rLuATuzCN2MtWAidL3quzo=;
	b=rfsbZa0+Li17EUFkSU58BNbijjyW2PUhRNqZ1VdzxNKbt/c9YH/LAj8ZDXq7nHH9hCqL
	 pZzlE+7NCARMuen4HyCOIJ40DMEUKGcOGv8LaHHX3m/oISJ2S5PAQAa9FyW+G6m/9PkoW
	 3TTrtvtVuOzk1E5V8v1aZsdCch+oFO8mThiv2rLjZ+yCu9HLzgpgfT/4RULeheKkA/Nt1
	 ulRuiK+hdLxjPFWitiHyYTNlGmG8PgoNai5frz8D+rhScSjY4+cac4Q9AdB6BdQW5Jy6I
	 8VcrjYcciYE6+GPTw6MbbMsd5y4b4amb5jzh9KHrEBTFAoC0wykGn07jj7W4fCnXr3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GinD76Bd;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BF7606A31A
	for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 07:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3BF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GinD76Bd
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so827227a91.2
        for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 23:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797061166; x=1797665966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lYkA4retE/nlBMY0YXS14rLuATuzCN2MtWAidL3quzo=;
        b=GinD76BdPdRBrenvoIvDcc1TB7ZesRAovwHo2x3H6XVc2Vg3Xnic1GubcP6q3kcTXw
         SGUKgSoni+7mU95qly9NuilkYJDgv0PDe8yFdA1eoKRUKsABXch1m7EQyGVRBAnc7nD3
         tN0WeDBKXuFf+iwbtL1L85elIiKEvfhZA4+6mPtFTkTItE7kZINIR+BWYHpetpWK4Pzv
         AfQjKb+UzWNrysWidJ3RYLei+fQciis1i71k/noYBdflUK7N2SuV5wUcLkfvfJ/o6LVk
         cFoCGA8HLvhI4qK5ivMG5nWbPZ41l1HWfAUquWI83DCDIAqkSXUiXtcOYPeDiN1L5fg5
         /0Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797061166; x=1797665966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lYkA4retE/nlBMY0YXS14rLuATuzCN2MtWAidL3quzo=;
        b=0avUkyQvYXwxydiYMVY5HAfxcscdkcxdDLb8VnaeVoVAA6s2dSuqgmizuFB1x3SKLV
         H86wuxzrpfiOOMDIofMY5wQ0znek2NMzrERkNFFyG137AXIRJ1MAicersRkfjQ526Xe9
         V/2I417/N4I9mFZaQ6jSFKTjjjlIrGu9D7Kw6SRsWs2lU7JtmFJn/ZdCn31e/utfYbll
         IVqTYziKuTHxYPNr067oD0j3RBJmMUTmqJ8ODzM3xADIG5PuZyoHtXwvMup1s2lafvPO
         hSuRw0cSrdFnEumT+qkiEMt+nC9hdcfMuF0OVvg6oNkcROElx9GePcAxgygJ1H8KyIk+
         nwNg==
X-Forwarded-Encrypted: i=1; AL+hErE1xtqDfGcTmWa8IkM8yR5x0y1Itd7k4UzVxKnad9NHeCxahRhCXhjkl006nTkyeOowxc8qLKdtY/gULD+2IhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWZgH0FLjzgL5QMFEEvmdVmyONbW25XnFXUp7mYMwW2SFD5Kbc
	zG7ZY7UL6uMfY9E9CvSQ8cS9pZS6u4gMPmievus/B6boOSubjUcSMF4N
X-Gm-Gg: AZFdTZcFZYwe6s9eNzS5dP7ehgN2ZDhtTFxrGZQeM55gntq9Lau1xoih/XrbjbUjtFN
	D6U8zyzEcQ/PF4MlO3PHFuxqTAxDBoCOE3qxcwHZgw+dtOJSKv/Lus66KLdL9sxPc4pOtPC2bEV
	Kegdu3hrQAzDgImDU4cWQczmU0+kjdXI8UG9dBkzSzjPtcNBDbmxQs02Vzc43U+cTXLhOZRp0pK
	HULeHNaBYyLk+xP0LQp/we6ZKmLDWRBQjlwBtcRFzKDBiGfSYR5fhO7c5dbCeFyKt2Zb4H7E6xK
	4bhq4+xYUD+PnSctO3JKZWEmg2PeY/oAK8fdZF8J8RaVM92E3YYNfiAisU79ddPhEbT71p3B3wZ
	96gdzOEZJ43Rff16F7X7DyvaBXN0dbjYwPRuk8VsJ45tzKmLSebZo1LAM2i61CkOtui9950F8Mk
	U2WPSfv147YsicylVrp9facCgUnJLw9a+0fnQdBkI6UxUH/nuXZFSaw+ViStS95hwi2six6nf1T
	GYKddAn3MiGRUlqujCrntPJ8Ky9jksaa6kX1bbRU1DBlZnf0ypTA1J8hHeCkg/gR0NFOZfCtYRH
	jfQtmQaZICtm3qgZXKR6HAPYXp1BPao1kRgoBwQ/pndFf/ZkZQIAoUC+U3TIwiCocOu3SNxc
X-Received: by 2002:a17:90b:2cd0:b0:3b4:1a5f:8664 with SMTP id 98e67ed59e1d1-3b8ea021c2fmr113953a91.65.1797061166043;
        Fri, 11 Dec 2026 23:39:26 -0800 (PST)
Received: from jets-psd-laptop ([2401:4900:ab88:8534:7fdb:4d7b:40af:5fb6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm7209774a91.5.2026.12.11.23.39.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:39:25 -0800 (PST)
From: Preetam Sundar Das <daspreetam4@gmail.com>
To: kees@kernel.org
Cc: andy@kernel.org,
	andriy.shevchenko@intel.com,
	linux-hardening@vger.kernel.org,
	Preetam Sundar Das <daspreetam4@gmail.com>
Subject: [PATCH v3] lib: add KUnit tests for parse_int_array()
Date: Sat, 12 Dec 2026 13:09:08 +0530
Message-ID: <20261212073908.32058-1-daspreetam4@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJK7woMpH08GdkVAu_mz9bV==05id_veTEAkEsvYMBASWsbfMg@mail.gmail.com>
References: <CAJK7woMpH08GdkVAu_mz9bV==05id_veTEAkEsvYMBASWsbfMg@mail.gmail.com>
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

Add table-driven KUnit coverage for parse_int_array()
in lib/tests/string_helpers_kunit.c.

Test comma-separated integer lists, range expressions,
empty input, and invalid input.

Signed-off-by: Preetam Sundar Das <daspreetam4@gmail.com>
---
Changes in v3:
- Make the test-case table static const.
- Use a size_t loop variable.
- Move test_parse_int_array after test_get_size in the KUnit case list.

---
 lib/tests/string_helpers_kunit.c | 57 ++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/lib/tests/string_helpers_kunit.c b/lib/tests/string_helpers_kunit.c
index 9fbe91079c7e..dfc80419d614 100644
--- a/lib/tests/string_helpers_kunit.c
+++ b/lib/tests/string_helpers_kunit.c
@@ -548,6 +548,62 @@ static void __test_string_get_size(struct kunit *test,
 					   get_size_test_cases[i].cut);
 }
 
+static void test_parse_int_array(struct kunit *test)
+{
+	struct parse_int_array_test {
+		const char *in;
+		size_t inlen;
+		int out_ret;
+		int out[5];
+		size_t out_count;
+	};
+	static const struct parse_int_array_test test_cases[] = {
+		{
+			.in = "1,2,3",
+			.inlen = strlen("1,2,3"),
+			.out_ret = 0,
+			.out = { 3, 1, 2, 3 },
+			.out_count = 4,
+		},
+		{
+			.in = "2-4,7",
+			.inlen = strlen("2-4,7"),
+			.out_ret = 0,
+			.out = { 4, 2, 3, 4, 7 },
+			.out_count = 5,
+		},
+		{
+			.in = "",
+			.inlen = 0,
+			.out_ret = -ENOENT,
+		},
+		{
+			.in = "not-a-number",
+			.inlen = strlen("not-a-number"),
+			.out_ret = -ENOENT,
+		},
+	};
+	for (size_t i = 0; i < ARRAY_SIZE(test_cases); i++) {
+		int *array = NULL;
+		int ret;
+
+		ret = parse_int_array(test_cases[i].in,
+				      test_cases[i].inlen, &array);
+		KUNIT_EXPECT_EQ(test, ret, test_cases[i].out_ret);
+
+		if (test_cases[i].out_ret) {
+			KUNIT_EXPECT_PTR_EQ(test, array, NULL);
+			continue;
+		}
+
+		KUNIT_ASSERT_EQ(test, ret, 0);
+		KUNIT_ASSERT_NOT_NULL(test, array);
+		KUNIT_EXPECT_MEMEQ(test, array, test_cases[i].out,
+				   test_cases[i].out_count * sizeof(int));
+		kfree(array);
+	}
+}
+
 static void test_get_size(struct kunit *test)
 {
 	/* small values */
@@ -623,6 +679,7 @@ static void test_escape(struct kunit *test)
 
 static struct kunit_case string_helpers_test_cases[] = {
 	KUNIT_CASE(test_get_size),
+	KUNIT_CASE(test_parse_int_array),
 	KUNIT_CASE(test_upper_lower),
 	KUNIT_CASE(test_unescape),
 	KUNIT_CASE(test_escape),
-- 
2.53.0

