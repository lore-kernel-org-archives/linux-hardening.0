Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059056;
	b=auqQd1mqaynkLxg/tlep4B4Mc3t2N9YX+eQb4UFey2VY+gVVScpxl4P35eiWvu5XOH3s
	 mTz2qBEvHdoK6DdXqqgjlbiG1+bJvh7e7PJcUwLxZ33UScORMBlpHTQ66YzHGamunc57s
	 mimxjKvXc6ePwsyeCWRe6j4tHLKab4zU+lsDxfc8MyA65cXUUdQzXYKZoTkj96PbhI82T
	 xREtmlr4HURgCIPwlWOtXwgm5rm2zEEV3VodWRHFPtyHOx6zO33QmWv8Zn130ZcLQUQ1o
	 fdMNTL9UTa5dUQvf8KicevQlJCaRZyNlfsaX8EQhCzGks2VJil22lfEeMv64WXBTc9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IqxYuGJu7I19E7Xpi/+Dlfq4y2c3Jglj9DfBxBTNvGk=;
	b=Ga0ML1D3k9teaJtqWBXma6K5fLDVnQkXclLVqs4OVgbF9H+tW30UHuHbO3rCfcDh0GQf
	 R/QoV0lEmTYL+sulpAn1Vbbb5dJKCtl96w7a+TieCSfj7Y0j+qx8rBgT39p93EausUw2U
	 fgs7YcM5NVZGzYz0YbZ6zH3sA2qqi6hsaAnAyF+2LUfd/WXN0ZJv6uaCkvTJsEGqL0tYd
	 YVPJDnO+G6OhaWR0GpVgE6iQFetbV2OF7dnr8OIhC87iOdU4MZorTKRUC3wK0iZ97RVjV
	 Z7F4MtgJPOIvqSIwXgRAQX7Tgp4oORh/SqDB7MhX+5K+uAemqd/WlAcZCJizygqrFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hH7cJnMl;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A9E606A31A
	for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 07:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hH7cJnMl
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04f61282dso9444295ad.1
        for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 23:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797059055; x=1797663855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqxYuGJu7I19E7Xpi/+Dlfq4y2c3Jglj9DfBxBTNvGk=;
        b=hH7cJnMlk2TQwUR/ZH+hhKw9RWtZ1vnEDOuGqdPjKUHjxF8Q3zqyRE1KXIsyiA/FV0
         SoS3qTnsid5qGyKE1Z+j5o5Oy8VdFKpQ8XwGJ0D8nLiD43N5qgdBOIvkC1rqjEWALYjs
         d5jsTgknMfrMPI022CMyS8QfrLtPWB2llHC7zBrVAy783etNDNlAoKnuvJFSwix+02W0
         /jany2o0WI3Mkae0t5O9HVU9dnDdYbuRu+CoE55QDo5/atTBUl4OFqPvfHdF2otw9hXu
         7uBnogQFBgwJp73KvxrLMt4jCuAOKycxV090igLVS5u/HiQURHLdPJSiO0Eed+L0IMSI
         kkvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797059055; x=1797663855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqxYuGJu7I19E7Xpi/+Dlfq4y2c3Jglj9DfBxBTNvGk=;
        b=ocb8l9VaX9ykrHiOeMYSfudOF5ZgEmTcthWtJ9/TzKoxlnutHv4MqH06BOgwxMNdf9
         DoM2fSAImCt/0MwAghqx3Pp/afKZVTzqS13qTxgUl8whffdQ2Oh2XmZeEsT65p0fqB8C
         KB2zofyeCbjug5Via32HONQUcN8yZH/l68E4VebxfqhW83PXllEsbdF/RjhzMs3u8J1a
         WEdKmuvpqETUeoMGCuFxgj2azwAaS6wbHtxajudb05AWt/Odd4MlstIFqBD9U5K4y32q
         PWacH139AZubDmsz9wnYNE58hyihhc788Dq/6AET0aXf4C3zfGwNM6Y9hl8MNdNP74Hi
         Hupg==
X-Forwarded-Encrypted: i=1; AL+hErFiFjA40+uLLbOu9zdt3xUgJH+JQXADVubHDJpILUjqITRJVApSe/Paqf+m3Oex4a8v7HvqB112A7XQ2UkQ6Ow=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1Q4txvaWPVJH/x2OsOIwx+JNFkpn/VWuzs9oaa6ORMMTQnz6W
	H9KZqCz5rVUYVh6D7jnNj20D0+Gpg+P8wkurpDgJfP2nUVQgqc3BxAAP
X-Gm-Gg: AZFdTZfOoIoqhy675G2bBQ5UUHkEMaOuYjSMaOS6hZocRyWxafCFzQ0rHMq1IywXG3f
	vQx1r/jCWMJOQQ1fPY/qVGFW/2kC4A8zQYJ6dg8Rgf2bAlNxkIWKDy9QTQFLcAJiHMcMU1PDKjK
	sJ8xNfzO6vjRvGz64U0djBh9OZE+f0doOanvZiyHdxBP7si7ubgs+YEumsL1vC2oYCNcqt2WhiB
	CF12zvDoflUm2YZhCQWCKMi1yN7Z+7gPo5geOHoihDCw/vv3kcgTSK9Ltc1Qs/fB2S4bixZcSgJ
	byxhLUWgPPHFoB8I9nInpayl0ru3NeZBFgKcVZzv1qkrAAs8uXO2e7cWa0xuiReWSmEtCgnFnFP
	7rMPPiX2fJ4n7qv/zG6sKK//wOgMqDnMv4Otmn5dXO2lFrBd7xSSCbb81uVcMKRlZlZEsmiHfhw
	9sKvCaaOYJichqnKV3a4L/psaDV1hqrrMEvoqDePH094L7+BETT9A0hiSNsQD7XtLqh2H17VY2j
	4zOaxJ8y5Z13USpEHgj22Xls5CsmlQLng+Zg4foPefEUuHKIZUAdRf7VbWKCN4ywY8sz+dwqBY/
	AmVcUhjY0NNtG6a136ut5IXMmp6hYj7Azcl516DfOdR/N1zzCo0cPVeyf7FsFVuUVjKZdgAPYA=
	=
X-Received: by 2002:a17:903:13cf:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f4a93e4078mr1793965ad.59.1797059055062;
        Fri, 11 Dec 2026 23:04:15 -0800 (PST)
Received: from jets-psd-laptop ([2401:4900:ab88:8534:7fdb:4d7b:40af:5fb6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ad493adcsm141735ad.1.2026.12.11.23.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:04:14 -0800 (PST)
From: Preetam Sundar Das <daspreetam4@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: Andy Shevchenko <andy@kernel.org>,
	linux-hardening@vger.kernel.org,
	Preetam Sundar Das <daspreetam4@gmail.com>
Subject: [PATCH] lib: add KUnit tests for string_escape_mem() buffer boundaries
Date: Sat, 12 Dec 2026 12:33:16 +0530
Message-ID: <20261212070317.13257-1-daspreetam4@gmail.com>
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

This patch adds KUnit tests for the string_escape_mem()
function present in lib/tests/string_helpers_kunit.c

Test case 1:tests passthrough characters
Test case 2:tests space escaping
Test case 3:tests multi-character output with truncation
Test case 4:tests special-character escaping
Test case 5:tests null-byte escaping
Test case 6:tests octal escaping
Test case 7:tests hexadecimal escaping

Signed-off-by: Preetam Sundar Das <daspreetam4@gmail.com>
---
 lib/tests/string_helpers_kunit.c | 92 ++++++++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)

diff --git a/lib/tests/string_helpers_kunit.c b/lib/tests/string_helpers_kunit.c
index 5829218b0e81..8223c8267e73 100644
--- a/lib/tests/string_helpers_kunit.c
+++ b/lib/tests/string_helpers_kunit.c
@@ -678,12 +678,104 @@ static void test_escape(struct kunit *test)
 		test_string_escape(test, "escape 1", escape1, i, TEST_STRING_2_DICT_1);
 }
 
+static void test_escape_mem_buffer_boundaries(struct kunit *test)
+{
+	static const struct {
+		const char *src;
+		size_t isz;
+		unsigned int flags;
+		const char *expected;
+		int expected_len;
+	} test_cases[] = {
+		{
+			.src = "A",
+			.isz = 1,
+			.expected = "A",
+			.expected_len = 1,
+		},
+		{
+			.src = "\n",
+			.isz = 1,
+			.flags = ESCAPE_SPACE,
+			.expected = "\\n",
+			.expected_len = 2,
+		},
+		{
+			.src = "\nA",
+			.isz = 2,
+			.flags = ESCAPE_SPACE,
+			.expected = "\\nA",
+			.expected_len = 3,
+		},
+		{
+			.src = "\\",
+			.isz = 1,
+			.flags = ESCAPE_SPECIAL,
+			.expected = "\\\\",
+			.expected_len = 2,
+		},
+		{
+			.src = "\0",
+			.isz = 1,
+			.flags = ESCAPE_NULL,
+			.expected = "\\0",
+			.expected_len = 2,
+		},
+		{
+			.src = "\x7f",
+			.isz = 1,
+			.flags = ESCAPE_OCTAL,
+			.expected = "\\177",
+			.expected_len = 4,
+		},
+		{
+			.src = "\x7f",
+			.isz = 1,
+			.flags = ESCAPE_HEX,
+			.expected = "\\x7f",
+			.expected_len = 4,
+		},
+	};
+	char dst[8];
+	size_t i, osz, written, j;
+	int ret;
+
+	for (i = 0; i < ARRAY_SIZE(test_cases); i++) {
+		for (osz = 0; osz <= test_cases[i].expected_len + 1; osz++) {
+			memset(dst, 0xa5, sizeof(dst));
+
+			ret = string_escape_mem(test_cases[i].src,
+						test_cases[i].isz,
+						dst, osz,
+						test_cases[i].flags, NULL);
+
+			KUNIT_EXPECT_EQ_MSG(test, ret,
+					    test_cases[i].expected_len,
+					    "case:%zu osz:%zu", i, osz);
+
+			written = osz < test_cases[i].expected_len ?
+				  osz : test_cases[i].expected_len;
+
+			KUNIT_EXPECT_MEMEQ_MSG(test, dst,
+					       test_cases[i].expected,
+					       written,
+					       "case:%zu osz:%zu", i, osz);
+
+			for (j = written; j < sizeof(dst); j++)
+				KUNIT_EXPECT_EQ_MSG(test, dst[j], (char)0xa5,
+						    "case:%zu osz:%zu byte:%zu",
+						    i, osz, j);
+		}
+	}
+}
+
 static struct kunit_case string_helpers_test_cases[] = {
 	KUNIT_CASE(test_parse_int_array),
 	KUNIT_CASE(test_get_size),
 	KUNIT_CASE(test_upper_lower),
 	KUNIT_CASE(test_unescape),
 	KUNIT_CASE(test_escape),
+	KUNIT_CASE(test_escape_mem_buffer_boundaries),
 	{}
 };
 
-- 
2.53.0

