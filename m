Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927429;
	b=XuE4cXDOXh6JntnCraQaIM2+DMPqPOWPaTZQDVjNPVNuxKp0xRp1PaQKWyWSETLpnRMj
	 qg1g9dv5m9alQ4PdHsxjBsUBfLcJuQjAQ4XOdE/Y7ExDP7RYuulTRs1qFbI1evZNeLKkW
	 gx7NOMGZFNQ/sEaiCFQqz9FAEC9oUJrtg9veEWd0sjxSvgKWD77bkhYKo2VkIzEdjnN7+
	 I9qvt89dIN5bkye+4eQVA9B2RSs8TB7Iz55Bcp8wSifu6t2HWu3z83hEcTKL6UQFctCA5
	 mVrsW4ztLukPuzaHb9ktEPuhQmoZv2gGsYxMZlam8MfAn6+TBCtcnhCDnNlM+ZUTUUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KkNTFtrsJqy9JR8n6rUvA1frWCsVH3DftxBfKNcXMVA=;
	b=S3Ww9Kfc43lyiezolai0HXfwDPbwj2kDlKVZcbB9+U3mJLwhGztHhVuqQ159khOHu6wr
	 MoY2egKVOPzaLj1SgRPxUF9R5UkMug9QeH13Mrm1lgELNFP2X8RLvHOzC2g28DYH/4Sjw
	 LJLrcpuJ1040fcl7V58+4ztnCVAr64Wv5VnHFOd89k+2D0qAWZMmXI8xE/9TKD+tK9pdT
	 WEQ6dmfe/EnkLKenKyO0TZJN6ztPuXlTPhosLZ9YTaAZkHEokzuRiwytXLv6vJzQPaSkS
	 4aX2+qobCgAQFogTRqYtqEFnM5S+8UuJT/gQkFb+8WQpJF6ZDwmlD81pl8iroN/eUww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/wUI2nM";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23633606A31A
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 18:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23633606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/wUI2nM
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1541079b3a.3
        for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 10:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927428; x=1797532228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KkNTFtrsJqy9JR8n6rUvA1frWCsVH3DftxBfKNcXMVA=;
        b=K/wUI2nMtj9aqm9xfqatLMi9nbJEvI4UpNL0jx+KwZlKCKk5fEOgM69w4bLEuvcs6R
         uOG3TfAPZivrxuW8oPixnNx5CJHvQ2Sw27hJ1f7TZ8tp6dkYrOtE2j9VKgsSLBQPVFxB
         apvkYJhRZ9fzCqqWZqtyLWuCwrZNPd4RNYu7cdmtRg5ri6B9SWAOcAK5D1YE+bthUCXN
         GSwAFeoRT3FMiyiqJ4JbS0wHC69Nj1iecqEPQSvS9Nm11X84CRrMKlxVvcQl3D2g1/CB
         r3c8vInSqJu5ElBPcbNQqqt98FIHhC4j8ng9vzmlSJbqOmqCqVAMpY++PCljTPudDnNF
         rWbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927428; x=1797532228;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KkNTFtrsJqy9JR8n6rUvA1frWCsVH3DftxBfKNcXMVA=;
        b=t8tWtDsDPPm7wFgPHSc6lx7rUd38rSKRODPwCEGEtY70L+k1YQ2l1bGeyd3CgaGQzp
         YmL0J/O13Ws7HyhpZx6IN2+z11KTTCCz38FBAk6KiWjF0gglUmXTVAYPtJ417pUE0AZq
         +Ey6FvYjSAShtpojylYxvdHuzhoEZl24nkvRJNkiowawbw7vtYEe+DwJbJxq4djBUFIy
         KfZyKQjLIf/Gwi4YVMIURCI1tPhyMgoPpJ0EZ9ioCKPJiv+04D6kMXm/X5H55tzM0OJC
         +2P3U4tDVH2QjhgBkm3KgNJpbsEtni7oU5jZupzWahAy/I/psSO1/Z2RO2Qs4Kdj81zO
         wI2g==
X-Forwarded-Encrypted: i=1; AL+hErHZQwsqcQLc0YjlXgQ4N4SXhk5rEvp+HCaMzflNLm5FzMeALqAqhmXZxi7AGHZXOaY8ZqOr0bl6PKujIE0pBXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEctAORaKxEWe762UWqd3FvflGKAn1VBQyaaRnGC75nspDd5mI4
	k4wR+2KhWbnJxkgLpzChH4Ss5zK5SEnnzHd/H1XX2Tj8LNgMDA19xMKNqeG09xaJ
X-Gm-Gg: AZFdTZcsQvkDGcMRr2USlQ3Y7iRCLeA6Nx8EMhLbZCErmXVsJzL/7HR88joVBMK0Hc4
	lpiShFyHhKc2tl8W7K0+3wp95zLDYBCQGNwXRD7M95xHcX1IkGur5MTy3msc3gNNXM7wqrRS55v
	5IvQkHsOnF0xz7XwDhfnPzAq1oU6PnWVkInq1wpm6kzMrIol4LmIK8kpZIqi5RFR3xN19uvFR2o
	3hf3K232aHS5+bl8MF+ZsKcXVMO0mjJQ4RqfdLmqnR83H7mUiIpF85wHL2uVf7zUuNhSIY5E0ey
	V7YsaHY7ySKOwSdgaxYD+LitVIQrvdVWau9N3tWpc63yKteI4aNC9p0efG8OnErrFy8nPz/BFyq
	wS7Y6EDeKgB5u/7wr8xeeFFKkM/YYM7uxbZK+ApqdE+05yZKRZTjkQqD/kk4odheBqVRsl5MON6
	cZ1zU9G9JhyujFMGoAzg036GLSlsoansWIB7VpyKSAJkqLHag9bbWRKjg6KKtQERMr3OgTrlUsq
	xFhtlet2fmyX04Mv4FvVZnxmyx6A3O/kTMyUmL9LGGH4nRX28NlSQYeLoadwXHxIq3YTzE36aCT
	TKN/8+68vI7IC827mOPEOHUaAj3zRWN9RmJaSt5LPLeFmcbXoWGOYrHSOHkENJqCs6mvOHko
X-Received: by 2002:a05:6a00:228b:b0:8e3:8df6:2d8f with SMTP id d2e1a72fcca58-8e7c8c4afacmr424837b3a.34.1796927428323;
        Thu, 10 Dec 2026 10:30:28 -0800 (PST)
Received: from jets-psd-laptop ([2401:4900:c328:a125:d41c:d998:e9c5:dcbb])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d03c0sm4299923b3a.20.2026.12.10.10.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:30:27 -0800 (PST)
From: Preetam Sundar Das <daspreetam4@gmail.com>
To: kees@kernel.org
Cc: andy@kernel.org,
	andriy.shevchenko@intel.com,
	linux-hardening@vger.kernel.org,
	Preetam Sundar Das <daspreetam4@gmail.com>
Subject: [PATCH v2] lib: add KUnit tests for parse_int_array()
Date: Fri, 11 Dec 2026 00:00:19 +0530
Message-ID: <20261210183019.17580-1-daspreetam4@gmail.com>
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
 lib/tests/string_helpers_kunit.c | 58 ++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/lib/tests/string_helpers_kunit.c b/lib/tests/string_helpers_kunit.c
index 9fbe91079c7e..5829218b0e81 100644
--- a/lib/tests/string_helpers_kunit.c
+++ b/lib/tests/string_helpers_kunit.c
@@ -548,6 +548,63 @@ static void __test_string_get_size(struct kunit *test,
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
+	} test_cases[] = {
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
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(test_cases); i++) {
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
@@ -622,6 +679,7 @@ static void test_escape(struct kunit *test)
 }
 
 static struct kunit_case string_helpers_test_cases[] = {
+	KUNIT_CASE(test_parse_int_array),
 	KUNIT_CASE(test_get_size),
 	KUNIT_CASE(test_upper_lower),
 	KUNIT_CASE(test_unescape),
-- 
2.53.0

