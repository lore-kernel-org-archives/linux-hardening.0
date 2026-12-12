Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069771;
	b=5ZSC1wXamfv8uCi/GgyrBjVyYOvxqa9oTi/7l+LP/avT3DCptN/8gTh9GEEiDMoksAQg
	 pjJclt5ks0Is7bohoH/mYRQS35mf4sf8aVAfOQkeYvFNbhbRLVEQmSOXBFVLevjMsDhZ6
	 nf2ouyNjJrz9yTiI0ZxjoGtbdm1LmMRC35/th3IX3E0FaqgdHZ24il/UYqxQL8rg22okm
	 7zpxwcZ8ALEgrkSskD+2R78Bc+ik7sA9ZOUAEwHqvfHML2fM5thn3rEdDpWuYi0da3tGU
	 voSWxgUBXFXyrBUKONvxVwISGMW6xgcLgrUhA8529PY1VpV+BRwotrDZgwk/epzn0pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4QKLUwfMov9UMnh80l5hFlYYTYmZaX8F3pyM1u6uq6s=;
	b=QX/ag4MTKyM2AjtddMVzhM0+h4zjv6uqRpqIFszLGn9MviUmrgQRhEXng9bGJO2Ww69l
	 u3RoCVnBAyvOx/qdDAu7GzmdVQLRqQZNNnF+EtPDg6Qwvy1cRYN7bpWnVhK/6MY64C9Jb
	 SK4fWOPVVBGjCs91EFJc/jawQ+jiqMcEJEBWJR+lYAE1jSVIwv7+vPpmUws0K+eXKZlEr
	 ccyjVsBavZwJUH/7g6LAnWlGyoClp4KRt0Z91DxjE0Rop7bjy+cY75D55QP3X/gVizRLZ
	 nrbyqhVUD4u1qi3FXJh/dIB+9NG7VwraK37zSy6M+5qCyOtghR1e0frF2sPyHVTyi9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUPWbrfS;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CA1606A32E
	for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 10:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96CA1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUPWbrfS
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so162434a12.0
        for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 02:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069770; x=1797674570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4QKLUwfMov9UMnh80l5hFlYYTYmZaX8F3pyM1u6uq6s=;
        b=hUPWbrfSo8sBRSJu7hnJsZlvuQtG3M0/b7vlood5XaQ5YfZv26IUydScfcWTsXOgvu
         6ocZrPn8izxNiZbmf66HRFCdj4am+tO1Q3BuA+evrHRrOiKQpnCLBJvh1+wALyfxf4GV
         1YSgPX/39YYxXwgTt75qXAVyzm5cXyV27OKMRTIAlXmPLN3RON/Ci9DApMKRchtxzThZ
         B+8duSKzbKLpLTGwj0/CQuISm+6jbJtH0vCxsQ779zZR9VdagebsNr9Z6JXKgiPuL/ye
         /vYOMogoN0ELR/GZ2qaInO3zwpAEY98Bxyn4EPZpB2uzxICnEJ+vT4JszcenFkuRwfQV
         JK6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069770; x=1797674570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4QKLUwfMov9UMnh80l5hFlYYTYmZaX8F3pyM1u6uq6s=;
        b=UyPJ+3yk28TCxln+2UifpBOhadLPNUAKbGn9wGAzkzUeBLTW17+Y1PXyr3k1gp4Bpq
         7dF2CCrLAt1x4pj2LMzA5oKHvVuNJLH925AMNwJ4irugpxrsbhjuJxaA0nxupi+oFSld
         QriSCsC+US+yhTaAiHv92KKpKM0eAeg43kRNOI+7RF7QtIm61D2+jd+NFVZ54qFVgCip
         20FLQt+JCNXhuRmFENa1nQNNvrkqqOMqROcw1gfIex8kd5DDhM5MsTkWSKoOZWT/VO23
         hgZ90a5MIOlFbeZqF8eZwiC8iQMJn0NwaKMQDBKW9VElf2JDB5ejJxW9nZdnbhrUvYz9
         0Uaw==
X-Forwarded-Encrypted: i=1; AL+hErHWB31UCZ8EaJlZhIYEvnM3+boVHFxL/DuvupP5SKkeMWdAwoOFFy6Bs1ecDE6/uVuPja9QIrPGViBCBchRIRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMzTohmyCEtjxslOM62IxVdOWZcw3YJL6vsrM1VLcsqs7h6kIK
	djw/JHomUU/5rvYzR7DvrGn/EVeUcvUiDO59Snqj0XvatcdhJTCX8zdMmpTgvTic
X-Gm-Gg: AZFdTZeUExTZ/jAzwqFHo38d434L0IvKUpg4wHhNiyEyad/9tLbTOEd1VzNnHdN8yrp
	WR5Kk4pvMu9Z6C0YGSuGELdiJZReS4uT5Cb8NQ2XFogw+HCXA31iHDoJ/jZGA1JJOjJGvHITVP5
	l93uMsdpjoOUTsOwIreFDVuJAirbjSZveBB0eGW6p9FTXvZQxD5TqMa2oFPzDemHRLrIp13Zsb9
	Co2DCMuJ/KvqPvHWf5Ek+yrP6bX5ujHd9YbpuJs6z93FRcjJkxcl5X/AkON5KRW8bn+fLw1Ho9B
	SON2qhAs6ulyPMkDqU8kmJzQrl5Vg5ENRHYBZo5SJqcB3rYv40Zflq+ewXjc8BmxQ12fCE7Oc5H
	hmtnCSLRaSyqaPbV5PE6YE+x91mpxVENbkUavMjiXpA1CwQUQLxIjbjNAA0HXS4rJxdcxBwE581
	bWDLmFB8Vp84nijKNMwhHbHpTqRBA5GLlPY3rWGoRkpF6y0O4jMDo85usUr2oev4OT5lbnp1wyR
	7X6aMHV6as+vDDRjUFAC/q2ZS61c544P/MoHZkmepzZAffQXrNV/WqFdyUyTRO146uhwstGF0Gw
	gFVk2dEtXXt6Hvk/ePmVnqoR7nbbgVDQyfe1S8n8wKFPZY9OSJmHFy4/Amr5KjxEWqctxOsW7J3
	wapZ8vBmTH0IuBjdb
X-Received: by 2002:a17:90b:3d92:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b8e05c03a7mr977964a91.16.1797069769810;
        Sat, 12 Dec 2026 02:02:49 -0800 (PST)
Received: from jets-psd-laptop ([2401:4900:abae:c59f:1985:ed1f:dc3:a5f9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm7592681a91.4.2026.12.12.02.02.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:02:49 -0800 (PST)
From: Preetam Sundar Das <daspreetam4@gmail.com>
To: kees@kernel.org
Cc: andy@kernel.org,
	linux-hardening@vger.kernel.org
Subject: [PATCH v3] lib: add KUnit tests for parse_int_array()
Date: Sat, 12 Dec 2026 15:32:32 +0530
Message-ID: <20261212100232.11057-1-daspreetam4@gmail.com>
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

Add table-driven KUnit coverage for parse_int_array()
in lib/tests/string_helpers_kunit.c.

Test comma-separated integer lists, range expressions,
empty input, and invalid input.

Signed-off-by: Preetam Sundar Das <daspreetam4@gmail.com>
---

Changes in v3:
- Make the test case table static const.
- Use size_t for the test case iteration.
- Move test_parse_int_array() registration after test_get_size().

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

