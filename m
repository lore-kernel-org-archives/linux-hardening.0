Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856205;
	b=y41QceldwFLCZqirheia28A8vJdDIMCWrH4OE/dB8MA/115O3/hRMQ/DUwM7Y27T1qXF
	 ipKDyH842VzsgR52QwfyAeAKnmTjEHU88cP5eQxvhH4VNO106KYicznBBan9sZ5PiXr7F
	 hL7QWJ5h/MmgtJhvxyMDlmXMObmSBUjBL2M6VCSU+xesATk+A510Q1QJNTTREZm3wm15a
	 UQSTBzHj7y4cJZitUG48krjyDQXqUOOwlIF+ixTGUcspuyCKDzvIvUKkqT5lFHUlqV93U
	 PYhakjsQrAiRhfmLCu5qwXV/61dNX/8VkyQqtn/KRKY4SPgRfInmHeBPvgkw0VT5xdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bbEbqT5eq0BxwiyqTHlhOCRf3VJI3oCk3M881rOCpk8=;
	b=EDsuRj/MB25/sDSJFzlXFrOpecY2JvXON4sq6CmNUBl7h4MlpJQCkCCyg7ArJp2Tn/Vb
	 zYRHHJfKrx4OAn2l0UZUxQe2JylWTVnvVfIU25/3tIdeOkgY7DIhM5Gd58EFLTK/lIiPP
	 h0/8TH5Wmy4cqh5GbfkOKaCqMC1HaxLkyCRWwzubEOH/JDjM+YqrhfyGqEwFpvzAEPnqn
	 ffeusYRLURUm9TAOWzkkEdoeN4/yT5johw0Tb/16GZiDjNFdytOrjgrS7t3cWW9STQK2X
	 s+1x9SBEtiXCFwj9dkWn+I+9vYJr0zy2wDwzHb+KLO15EjNiNbrpvbAr4ij18RIGJkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jR1SlXMS;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39726606A31A
	for <linux-hardening@vger.kernel.org>; Wed,  9 Dec 2026 22:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39726606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jR1SlXMS
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1525052a1so651873a12.2
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 14:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796856205; x=1797461005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bbEbqT5eq0BxwiyqTHlhOCRf3VJI3oCk3M881rOCpk8=;
        b=jR1SlXMS2CUUTpN+A9j7uPYFiMZFPQgb7JI3YSHR2RDA8MEpHSwXgUoba8U/tMhncw
         ecLlFQVFEl39hBx1l7ZeMYmIzlYbf4C+U3oD8zDs+9ttHXJX3Vu8bWmpFAPJ53ESOfYE
         4VyxaWNBbGfWtB1yLCWHagYbUdZa/mSyDio2ef82yx1qAx3u0U4bC/mses6Oa4/rbnMJ
         EgNyuYjukVhuHpIsyWANZ5mk3+/SO9LryUwTPq3tFhHRm9y19kCyFdPN1qd7gDpmQFL8
         RriC7l7g03giJmQf5LecInU5Br9WUQI82ok5NsBwHsc8l8u52IH1IdAKLrYSKyuwvC0R
         8JRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856205; x=1797461005;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bbEbqT5eq0BxwiyqTHlhOCRf3VJI3oCk3M881rOCpk8=;
        b=wtCUfsmciKbw8CwURtPsWoUVg6vey5+onqf4MO7SyPood/7OAOy4KRIuUWeDZrIJ6q
         6jbM4xNfcGP2cFr43rFRhrHizSkCYicK8B+ZmhnsaU4ahfzFEwWE7PTFGhpbZ6LVq5Le
         EVKrSVpjunteYJJzWKspTqD56KETK9qtXvEI+XTLQc+mOr+g44Bhjx/qZ6TWRfQD+qri
         c0FKa1NQcGqthx3ejeqqEioEUpK40i9ZkucNksV9ZnlEdfg2q0U0OWKOkRjldLm/Qv4q
         d2KVoDkZ6xdDPDkwNFhLXTFLckFvBUS24Pf5O3c1iXqdFsTyfGCN9JQ1Z37+71U8daAi
         YpXw==
X-Forwarded-Encrypted: i=1; AL+hErGYC3O2zXZMDqwEqh1ApvepzCrbWMh/RpVoJXadTCPiWyqbagfUwHLKWfB51UKlK5riuTxKrWNivsv5BczIR2I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mAk2dP39+yNSlkuD3QGriCQxjiBa4lYzIE0jaG4kY16QjeR7C
	CpRmlh8cIVjskFIgMdz/tEchYPkmaCMPD09aif0YqCG/AAL7WOEtwi91gisN6XSYHHE=
X-Gm-Gg: AZFdTZdOt7QmOzAKfO42cVycziLb4fCcRqAGlCXus67Qsqq0Fo2vR6jZHZadtYrW3r6
	hcWbLCK8K4kSCi4wfjG2L+ZIMEEEC1q+704lopzlIsd0BVsTR6/+2whC+M5hL/Br4RtLufRz1uq
	muc0nX6TFaGHxWZ4lDzX7rWnLsGuqCBKA5huXKYrltTn1DJaCMuFPsg9DeM3D8BQqzZXjqW5qHb
	6VD7dG6vhEg85bw1MAfzGsJyqyNczfB//V1UoMlJgspaxzUJ7ynQBsKhpqgGl5pLb/2OUKG28aa
	lieME0ztTmQmdiNF0rYSDio3ZXkiXHfVahJnf4wf6TF4U8wvwu/CNCpnMM3ZZ5Hc2AvMqBF3Vn8
	GGBpqcedBC1NLx4x7CtOcIUxojMqvV3LGshw7Yf1AuuJASU3YcRrs/MbpS5HGqkakHrk0uFW5s4
	UC3IFuGaKJjx0CH0ctRjj5oH2q+f8ihG18CaCBxB6Gze+iwmoypS5NdMHSAQhcyBDtOU8awBIfI
	QCRaDW+VVbpIsWT53G6X2Som9Ij+PhNKt3FWCv/fVX9g7Jl4Xwmkz1cDBdSenxx3ICRFCjaxNx6
	onhYRONeDUrZ6KB1pFXpp/HzmZr4eVxJQ9z6UpltpC/ezH9m9lZDG18Vkbl2zCm3Zuay/y4=
X-Received: by 2002:a05:6a20:c793:b0:3e1:bb35:476c with SMTP id adf61e73a8af0-41c5bfcbf96mr3973908637.72.1796856204500;
        Wed, 09 Dec 2026 14:43:24 -0800 (PST)
Received: from jets-psd-laptop ([2401:4900:c422:c2fd:712e:76f:2cec:64ee])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b59sm2283290a12.14.2026.12.09.14.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:43:24 -0800 (PST)
From: Preetam Sundar Das <daspreetam4@gmail.com>
To: kees@kernel.org
Cc: andy@kernel.org,
	linux-hardening@vger.kernel.org,
	Preetam Sundar Das <daspreetam4@gmail.com>
Subject: [PATCH] lib: add KUnit tests for parse_int_array()
Date: Thu, 10 Dec 2026 04:13:13 +0530
Message-ID: <20261209224313.93511-1-daspreetam4@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Patch adds KUnit tests for the existing parse_int_array()
function in lib/tests/string_helpers_kunit.c.

Test case 1 - tests for comma-separated integers
Test case 2 - tests for integer range expressions
Test case 3 - tests for empty input
Test case 4 - tests for invalid input

Signed-off-by: Preetam Sundar Das <daspreetam4@gmail.com>
---
 lib/tests/string_helpers_kunit.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/lib/tests/string_helpers_kunit.c b/lib/tests/string_helpers_kunit.c
index 9fbe91079c7e..afc16b940266 100644
--- a/lib/tests/string_helpers_kunit.c
+++ b/lib/tests/string_helpers_kunit.c
@@ -548,6 +548,36 @@ static void __test_string_get_size(struct kunit *test,
 					   get_size_test_cases[i].cut);
 }
 
+static void test_parse_int_array(struct kunit *test)
+{
+	static const int comma_expected[] = { 3, 1, 2, 3 };
+	static const int range_expected[] = { 4, 2, 3, 4, 7 };
+	int *array = NULL;
+	int ret;
+
+	ret = parse_int_array("1,2,3", strlen("1,2,3"), &array);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_NOT_NULL(test, array);
+	KUNIT_EXPECT_MEMEQ(test, array, comma_expected, sizeof(comma_expected));
+	kfree(array);
+
+	array = NULL;
+	ret = parse_int_array("2-4,7", strlen("2-4,7"), &array);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_NOT_NULL(test, array);
+	KUNIT_EXPECT_MEMEQ(test, array, range_expected, sizeof(range_expected));
+	kfree(array);
+
+	array = NULL;
+	ret = parse_int_array("", 0, &array);
+	KUNIT_EXPECT_EQ(test, ret, -ENOENT);
+	KUNIT_EXPECT_PTR_EQ(test, array, NULL);
+
+	ret = parse_int_array("not-a-number", strlen("not-a-number"), &array);
+	KUNIT_EXPECT_EQ(test, ret, -ENOENT);
+	KUNIT_EXPECT_PTR_EQ(test, array, NULL);
+}
+
 static void test_get_size(struct kunit *test)
 {
 	/* small values */
@@ -622,6 +652,7 @@ static void test_escape(struct kunit *test)
 }
 
 static struct kunit_case string_helpers_test_cases[] = {
+	KUNIT_CASE(test_parse_int_array),
 	KUNIT_CASE(test_get_size),
 	KUNIT_CASE(test_upper_lower),
 	KUNIT_CASE(test_unescape),
-- 
2.53.0

