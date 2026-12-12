Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060926;
	b=z31bJhAmYfI1AFKK9ycZxQ8uqRydqTE/J6wDzr3YPBEds/rVzHmwTNqFPxOJJiD+QYf6
	 OV7UnaqK19V8bkYNjogHiFNRdNIEkzOPe5o018/pd+v1n2EcSRpGjZ9l2CzBQ+cxKmeWt
	 ZcrbflzdQGgUMDlc6oe7TQYqfnR5ecKqZIVUA0FsT2blSLyWwiXAPQAmvm6alxTP8FeVp
	 bTmzYM9oaPnyou8Zzwq0RAaliwxtl3V6/lWKdVSwpnTKsG80KpsRMbT7DCb3ugKuAeHDg
	 ZzKUfrkrVybUsft44q6xpkatWPSqvYI7gjB3uM1bC6RIThMQ+ANrtFovOCvIQwSz4hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lYkA4retE/nlBMY0YXS14rLuATuzCN2MtWAidL3quzo=;
	b=raaqaoSm6LpPvqXk4zI2PciAD+5xfp71aP37THIHitHWx5kIU0WDGjaRmpAuG4mWusFH
	 fH2O6bkL/o6l0f+JoXPZIUSelVvwUFK9X/60Es2qwO+lZs08Jo5RVeQ7cztvJbkA9ctZd
	 IOxPVW9dNxIxwtmPerKEiSsAM0rdSPKP1wzrQYcHUUZKBquEvFLRS6aHyo4jwwU1qZuYr
	 GYlZ+rFUKzEsMxy2wgJZwvJXt9CDOkmgd7zC5CNbXNQPhm7r9Tc6WhT5p4t5RQkVxtF1F
	 u+AYX6X9gTWodGqB5OVkNed0NUCBK7tIxmx9axe9zFiFibnRXHWN7V4ELGDHCw2Am+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RM+4ACCc;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99206606A31A
	for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 07:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99206606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RM+4ACCc
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso975325a12.0
        for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 23:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060925; x=1797665725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lYkA4retE/nlBMY0YXS14rLuATuzCN2MtWAidL3quzo=;
        b=RM+4ACCcJT87ArZuZEMAxvugeMJXohkcrHuqA2PMtYk2WvngJY1E5HULckOR7aoCKv
         vHTah/7HacxCN42zl7pWBNomUlMNshBeIXjTMXwuJPw3cjl4sR5KvmCH801TOOnp/T7a
         K+I3FUc+k2xSh/hmmdOMWsNG+CNcRomM1Q7Ty7NwZjzN15ClQVXwBx4MGnu+AVhVboAd
         RfZw3WnoQ9NTlICKz2KOtALd96CNDDd/5lxm2igJdS1IjQNxBgi/dCFEPtlWZc3jOycb
         k+tIN5NvdL+W27km55BqKIjBNv4bRVxzRajI1NMGomqV2vWPlfMVucgGGPR2H4LHfNdS
         pg5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060925; x=1797665725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lYkA4retE/nlBMY0YXS14rLuATuzCN2MtWAidL3quzo=;
        b=A4DMH8WPHfL8IVVmCwfShgsc19W9TvpxbMC4s7n1xReDKaoTk6eN3PmYPIAofCumDC
         x8TZ1vOXQwR4J5eAApJ7DceACEChXtD4Wf1J91JFCRBw2cymJcfxNs74u3wWER44JeyE
         OZ6xEVExwKwhFj2N/CYw80C917028h3JgLyLN9C+eL577eIQLsmEwHvci4W9LUedkBvm
         ipdDFS7+ydzoSWw/omOzEapMEtUYeFPM8jn2VrMaApmAvth0W3pTC7lyBdV56Q7KmMcN
         mu8FWYeROf1VVfUdpvJ4KyWTToIXwB1SCMoZQh5NiXXEPuGFV0dV6dCSWo99NV3gdgWm
         YIkQ==
X-Forwarded-Encrypted: i=1; AL+hErFYpbJi85y6h/XFMWN524qbgVBaLypMRe7sIgtFvz8a6cjOo2ZMgzeVcvLYutKRkoxjP7VONLzEbxEM7O/+kas=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGGLZnnssH0LsJBXWmYa2sEFCnG/lju+sY3PnxRUIGP6jx+8xk
	SGb6V/OXMpyfk4xUFc1lk+r/miQh8kS+3MXpV0ulR5oiVEHXN1+6Wbcg
X-Gm-Gg: AZFdTZeBoI+vdlDC1Qem6Dsw4a39TZ5ilO5J6HVjhy5ILK7TWC7GsNxz8ekv9epR+Tx
	AG4FLUF9ywUSA4b8vMcK5fGt99T97V2Hy8vkhK+DxJmwZHqOUxyDhH+kdqL2IPFUD6v97g68dyO
	2ZLUOZcutoxLn2ITROJewJATdiWHFZzS0KrjZixHxTYempQ09OtXJ95u5KZlr+AcAIwXHZQ2p/A
	GWKls/grMvU0VPdR1bTtLTQNGp8zlAom3sOjXMrmlms5uS7gBiVWMY3+azNBBjELCmSeyqPCZFg
	eISkXeh/JBq+pk9xZHTVY6HK+fjPXlOTsWh/DkqgviHrsE2oXwAX/847vNC/9XRKCw0u0EHMzvI
	eC4XivdHzfl1cWx8nTmyDmuxT3SsAtnBpAGRnWdEUYGoLksB53xfhogj+HMyKROx8/ofMpfrgab
	HTke+KQJ9H2c+iMmb/MMbQWrYuuEOxNOvuWigsgY1tDDPtfBnLVZEaareAsYGBRtfTGTQ9ic7nH
	EzUXXCsRns1SuxgYYfl+L+5O7jR4c9rqjLAMLER3XW8LqLeiKbaQTPEUvUDhJQU+LkUOFe2ATsK
	4XO2n1JZ07wpfnXyV1xd/BvAlHXsWnELwb52+g31qiYppHvMPXvUU3w28/P7daPcMWiU5I+K
X-Received: by 2002:a17:90b:2550:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b8ea025870mr99395a91.35.1797060924912;
        Fri, 11 Dec 2026 23:35:24 -0800 (PST)
Received: from jets-psd-laptop ([2401:4900:ab88:8534:7fdb:4d7b:40af:5fb6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm7372340a91.6.2026.12.11.23.35.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:35:24 -0800 (PST)
From: Preetam Sundar Das <daspreetam4@gmail.com>
To: kees@kernel.org
Cc: andy@kernel.org,
	andriy.shevchenko@intel.com,
	linux-hardening@vger.kernel.org,
	Preetam Sundar Das <daspreetam4@gmail.com>
Subject: [PATCH v3] lib: add KUnit tests for parse_int_array()
Date: Sat, 12 Dec 2026 13:05:05 +0530
Message-ID: <20261212073505.31532-1-daspreetam4@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axq6GCT0w3eRemCb@ashevche-desk.local>
References: <axq6GCT0w3eRemCb@ashevche-desk.local>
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

