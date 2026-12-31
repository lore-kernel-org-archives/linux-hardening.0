Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721194;
	b=AiQQNRgU8Iw+kzl7yAWx4p3IMYICoANFZfhDUQGIMYD7mrln8W55c2/KtD5V5yAx0Wdp
	 XdeUMOPShQ+wdu/5Oll9cKAtMNV+3Jn++39jfe7bIIz4DslR8TGDvTkfZcQGcWEffJbQj
	 Gclzb5JJiB5GXqgVVZDZPhtF/+VqMEQ+R+w+j9bOi9cQ4KiHWO5g2OFa2XKzeP5iDcVZo
	 pIBPFY7X4UfSQAunwydQ0+vGtMBF2SD7PsZIdR6sg+DoXYHS4+CSNw+7QwdXLs8lvu06b
	 IXGeAb9EXf8XWl2UL7Kl7zXmSe0Is4ERo+0rPi+Ff9FiAZ0txdgn+b5B/1CTnhWo1Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bV6qrPlA/Lm2HMM8bN868WXzNfFX06bIGnVZV43YVAQ=;
	b=bCtX374NcN1EuEZIKqUlnKUcY3g6+ZeSc/jbViorE7ABnS1CnAYAD8WPj88sBRDkFzm0
	 fUmPNM3SpNLU9X6ZNoPqWQdAwc3PTFhGiz9v9emQB3GHxN6fIaiBeH/8aXPiEZk3vfkMG
	 ze53mJhPKoUcHZdZyUgZjQwA1FkTn4myjDntT6BQmbWM4dwawMVzuOqOQ8K9jEy7j0Peo
	 V/VsHOiiSTPIwZa1ghCpuVwSRMPGoVSpKltesPBARwtcejwu4EvtAJ+PrC8d0xL9XaC+s
	 CqbNnwftXPJ+R9StdMVNc36SXdDaNLQSsS9B1QFxK11BfnamibMrBN5BaitpwZA+ATQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8evtTS+;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F3260A260E
	for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 12:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F3260A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8evtTS+
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c598f0c533fso1119199666b.0
        for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 04:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721191; x=1799325991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bV6qrPlA/Lm2HMM8bN868WXzNfFX06bIGnVZV43YVAQ=;
        b=E8evtTS+EYVl1EdcnCEcu3VDwctzzvPLX9GxEKX95YnjwahusAMX23wrNPvi31cAL3
         Y8iAmfor+ixfWMJ+R/RH+maVv6lVNhEvCCvrtx+PJHQoq3TgeEsGksLCXUrLbwwHaC4U
         jK94hFqnb8URTHPPNFdQv0o6TCjO4UVGpsKQinar37UtULZl2absY3sKHFbk2sRk43N+
         dHj8eMkv+CZ7k3+kGnEwal3fFCEbcaDmYgot5dP3n7qTZFxluChCSBBFsXbQIY0x5nQM
         pw5jac5fLnSKSeRxNu+spzSPtnelyfP+vWmigK8VUAihAzE+o+4MTPZ/GvfE3RD8xbLS
         Q4aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721191; x=1799325991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bV6qrPlA/Lm2HMM8bN868WXzNfFX06bIGnVZV43YVAQ=;
        b=zPYDWz1jF2ZwHJVMSegSUEekGy9SwEz6MIjqwcZy11pN4Njm/KcWpkNSJJZZi0dpsL
         HY5V1Sx6DsaGNZOrdKP+9TCzbV/8gOmSLjO2XJBZfBj+9/bn0ptp2lCq3ksJJo8/8yx6
         3v9Dnp1T5FDZfP7Jo2JWR6KF0ifuCUvS+Z/8+mYtuiHsa4+//wDQHoOyH07fEqfncRas
         TI2hJnXiBECUfEq1IECTn+WEm8xurgpghmbhtvV83PU9NuARMupE1HJJT9BjklGOO4Y0
         OsUyrCRMmyVwWi2/+pGZKGNLIkSuSD10+iyq2Gf55zi3hxr9dGu9nGRYuXGQGcVnujgS
         wC3A==
X-Forwarded-Encrypted: i=1; AL+hErEITHsCfXfFMgNRkBuAeX7UtAUVnBVIHHzbVbsJa6Q9/Vn5w4cK94WL7h8prtti+KJh1DMA+UE7HKKBRa+QerM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl0hu/9fHKSR7PgAWJ8ThW65+y8M2kt7w8Ai2OBlbglIY8twKB
	w6K/xiQbE4a/+FBwMRp9ZbAvIcyXuP6uWG94HeE/QL7fgkzZQaC0aJ6O
X-Gm-Gg: AZFdTZcIUV2LbW0KnlQnYvqtokpnuQ576HG+NWFQn8VU5MRpzMQAPw0X0iIOATMX3Ch
	NjYILLrXz9M748DYeisRqwGxM/vOQ2jyqOY4yJCW8WpCRVlyKjufYXTcq6aB1Ppv2pSnhYCvI9b
	6p5ytqhleNRBHvwWATwUi92eteCvH8QxCvU9/bZpst+P+PJGurXTNoUHTSJ6yZ9qW4amUk35gAq
	983lMYKebBxUOb1o6cvxtNXx/YzxCOpq4U6CoHR4EHOMTbRooXLydOLC8VCiq7LsH5sGNS919YN
	xeLJtEBjtW5e6PY8Pb5goFcjgFH/46q5q1Z4etdbBxZOXuHeP1yL8n4g6ql3uc2X8WJYiSdkuzf
	uykNsjNnvRz7zDtHrls4Tep9Iy+6FDQd7UtCglOYsYJadQSId8YAmLPZbBXH8YKuQ6zLWu0ixzE
	ubgxJSTBAtYyVrw/Vx2grNY+oIAZm6Yon7GbVN9Zp1vYHwtOsX11SWcd4vOrDj7oAJU5iFiOfGY
	hnEQfj4j1HIxo9+J1MwDWERjJnSF8LE2K867QDZG8lz/bGSU44GUEOgRhl1KMvW3q4Yl9SkoweX
	OvdZlXIGHfRcZTKxEcMg21e7yrGBa2GcfbWruO+bv0q56OQClhC8d23ZD4BGepJMztZlPMD/Ud+
	OJQuw3LBaxz5Lwt+T
X-Received: by 2002:a17:906:7307:b0:c56:cc8e:ea5a with SMTP id a640c23a62f3a-c59ea5fc8c6mr1677619366b.3.1798721190969;
        Thu, 31 Dec 2026 04:46:30 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:30 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 8/8] kunit/usercopy: check that clear_user() clears the exact range
Date: Thu, 31 Dec 2026 13:45:30 +0100
Message-ID: <20261231124614.1639465-9-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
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

clear_user() must zero every byte it is asked to and leave the bytes
around them alone. No KUnit test checks this for unaligned ranges.
Both Alpha versions got the trailing bytes wrong, each in its own way.

Try every offset within 64 bytes with lengths from 0 to 320, and check
the cleared range and the bytes on both sides.

Without the __clear_user() fixes, the test fails on Alpha at offset 1,
length 8 with the EV6 version and at offset 0, length 1 with the other
one. With them it passes under QEMU on DP264 EV67, DP264 EV6 and
GENERIC. It also passes on UML, i386 and x86_64.

Claude wrote the test and ran it.

Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 lib/tests/usercopy_kunit.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/lib/tests/usercopy_kunit.c b/lib/tests/usercopy_kunit.c
index 80f8abe10968..4615417fbcf4 100644
--- a/lib/tests/usercopy_kunit.c
+++ b/lib/tests/usercopy_kunit.c
@@ -171,6 +171,40 @@ static void usercopy_test_copy_struct_from_user(struct kunit *test)
 		    "copy_struct_from_user(usize > ksize) gives unexpected copy");
 }
 
+/* Test that clear_user() zeroes the requested bytes and nothing else. */
+static void usercopy_test_clear_user(struct kunit *test)
+{
+	struct usercopy_test_priv *priv = test->priv;
+	char __user *umem = priv->umem;
+	char *kmem = priv->kmem;
+	const size_t size = 512;
+	size_t start, len;
+
+	KUNIT_ASSERT_GE_MSG(test, priv->size, size, "buffer too small");
+
+	/* Cover every offset in a cache line and every number of tail bytes. */
+	for (start = 0; start < 64; start++) {
+		for (len = 0; len <= 320; len++) {
+			memset(kmem, 0x5a, size);
+			KUNIT_ASSERT_EQ_MSG(test, copy_to_user(umem, kmem, size), 0,
+					    "legitimate copy_to_user failed");
+			KUNIT_ASSERT_EQ_MSG(test, clear_user(umem + start, len), 0,
+					    "clear_user(start=%zu, len=%zu) failed",
+					    start, len);
+			KUNIT_ASSERT_EQ_MSG(test, copy_from_user(kmem, umem, size), 0,
+					    "legitimate copy_from_user failed");
+
+			KUNIT_ASSERT_TRUE_MSG(test, is_zeroed(kmem + start, len),
+					      "clear_user(start=%zu, len=%zu) left data",
+					      start, len);
+			memset(kmem + start, 0x5a, len);
+			KUNIT_ASSERT_NULL_MSG(test, memchr_inv(kmem, 0x5a, size),
+					      "clear_user(start=%zu, len=%zu) cleared too much",
+					      start, len);
+		}
+	}
+}
+
 /*
  * Legitimate usage: none of these copies should fail.
  */
@@ -321,6 +355,7 @@ static struct kunit_case usercopy_test_cases[] = {
 	KUNIT_CASE(usercopy_test_invalid),
 	KUNIT_CASE(usercopy_test_check_nonzero_user),
 	KUNIT_CASE(usercopy_test_copy_struct_from_user),
+	KUNIT_CASE(usercopy_test_clear_user),
 	{}
 };
 
