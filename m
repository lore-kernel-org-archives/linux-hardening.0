Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721186;
	b=QRQ64ir7CUruaZBfnodI7NqZL6OYYj4V7eg/n+qm80Np3f2Gj75c6vIelOAE0EeEtb+K
	 lMOy5AjRXxYi3DYzaSvNHHJDKSvDWxvfR3wsGJj0oP7AI6p71nJRJjrzCRpBDlJYn5L50
	 8Pja3983l6DIjAiZwJl7JhtCK9wIfVC18dvEcMCei+WlWs/PAI5qFdRr06PKyh/Uu8ERt
	 ytrsT1WFTYoev8Lbj3RrPtSaHTQfAW4LZTlOtog/hq4+cTdcP6AVPG30oqt/kCzc0risR
	 iGmMXRL4ErzjnYT3JernX8b0aGyqcPi1QbBmyHm35F4CIrbF2htcF50Vjzpn6ZiAKTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lAMOaTqpBkMHWbtOiYPU14ll4BD3yxe1W0ZzgGhGXTA=;
	b=cIiFYvcwgG/FI9+zCNYOVw7Mfm6Pk/fhYOSzyx2GemIzQVYLzQdaxjBJ36rVxXHsyGnW
	 4Uz6LKdO8L9Ndu/iuobq9qjSdVh7jdSgd4X9URMOYhgNuxPOGMVvm3Y6FR+9a/fVd3yDG
	 KlpbTAIH5VXekn/YW5iUVYFrpgY4ikACPeu1VTfV55GJTU6kVpvR+mv1PmwbY3HFcdnhA
	 6brxjdEFZJt7fRrwNJ2U2SufcsV0OGcoXzsGlg7UJcVSz+AIceKDVzBBVJ0+Qz2+qlm7M
	 6KTgtaG3tWJcq8YocsUk3KfuOj8o0RCu+JouBwtugcoijO1hMZg5ZNSOVYUTglY+sCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQCzlAd3;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29208606A696
	for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 12:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29208606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQCzlAd3
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c59a1620ef2so1293013266b.1
        for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 04:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721184; x=1799325984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lAMOaTqpBkMHWbtOiYPU14ll4BD3yxe1W0ZzgGhGXTA=;
        b=nQCzlAd3io+EhEcHJFOwlsHT5xD/2TMkl8duiBItRkYDK3qoeROneyu+Dx+Cl6hgBw
         zxqbb+9ESfliUCyHihteiA+ZZdPpeCQrtDqUYsr8ZyTb4Or49gYZuopKP80uhm1BR0Ur
         gJbXBWp+yHuBtp3CtU1TyQ5EPC4xRopO5Twu4WdE4rRPmuFa2lC5R5gtO67yZgD3EtnA
         +GvdY3tlro9+ZM8WZtzFHubPztGQdq4+ZWxhJ61NyO9UNq/KN82tR/h9NNCZipMoagI6
         18jchLPum0s+BSWGuUnPFd1DYhQF9EDP9D4pS+lmog0n25K2AjGOD2dArNDXvs6q18CY
         7Q5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721184; x=1799325984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lAMOaTqpBkMHWbtOiYPU14ll4BD3yxe1W0ZzgGhGXTA=;
        b=FlL1fu/hC0TRhlfQvt2hxptr3ZJ9l5kvjPDm5LD6OwNJDcgISMXqmH/IHj+iC7I3Sk
         yqODN9R6DWQvpKFa5vjbHgdlk9R4oQ9Ls1IT694Mwt9lqv+UUJZUW/W3zPy7cWaGUCzG
         +orNd2LIgzfUrIL1qioGgEzn58xALYafAxEmG7sR7VSPVnwXRUDmCuEqm84zTSu9P3SY
         W5s2WAQi8BpoxMP68tkuBc7Ho/iX4T76tr2I/9v9sfPD99+u+plzrsHyF59gN6UfYVnb
         dXcZ7IeTez4i5mI/t/c5X59AullMyZd+uOs3XEHU7y/PmhQ04wzWEOaqoSrI2CTrr09C
         lTSw==
X-Forwarded-Encrypted: i=1; AL+hErFFR8Z5+qHwKYxAOlKQC5xsaJisFV+SMe6BwP576cTsQw5Ca9dnUaC21rho9XIhcMeI3ik+CmmyeYoEGLYHjKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxAeMOKt4gN34akO/dc9HMMEdPBXzJKr+Z8NUc55UfNCpxIb0A
	0CTmk6bzPvuGj4c+n7Yrv0zsQQi+pXpFWxFt2K7O0eteIdsMRYZPwc48
X-Gm-Gg: AZFdTZed3IxTENDcN7ts0woQ4fcUyt2ToyxewAsKwC4Nqtx/m4hdVA7DU/++zsFqP05
	mnTXC5Tei4SNDpXmoDSxb8M4eWcUv2jPX5EQ3oKo/Fk24NqJrRjxHVSS2jAyFdkgc4W19N/liGq
	k3Q+gqfaCQvNR03lqdLsNJ80Ue7Xr2L4ECotCCyxwpgzbqdJli1jjN+r2DtWaGoiXDEuMDAF/nk
	CcmT1YhONS3H5+0dnOtHXPIgsTC2bffZ+vAtS6DP8y6Et5yQsPb9S0ioZ8I1FcMcjya9ReYN4+P
	q/KbcvnlB7ENgMQvo7wCQR0se1vtOJK+WOG4zjdFHtRXQ0SM1MzBhYkx9xI8wGcm14ZGnVrCcV1
	qd1ffvJjFuRO2zIOWYS+RFRevEYQe5EtkHZ13DjMraIgJcI6k5dve4OyDTx6mIigrsUEWyD2rpR
	7X+Dq2SJp4B6gSLTQV2iEHNlNAb82+zAQm08Q0Bz3keZugtJJ7ivVUl2cQRouDowqy8BsCvpRur
	i/kjnXDBX7bQpCDIGE4m5/jOH7Of7P3YCsLQ8TfANCZcOIDZ9WA7Gl89bi08zsjty2l8gRglQ66
	qmuZpkKsPoHXZ2wh1VNCBA4Vm8skZRoU4zNylFaH6GsM2lMs3jsglLKjpWDcs7GSCnBVXAQd8Ql
	g1/EQMnqBWj5/Qn7DTWh4w+2uJMIgeZoqZftaEA==
X-Received: by 2002:a17:907:a287:b0:c55:410f:73a1 with SMTP id a640c23a62f3a-c59ea7bfd12mr1726527166b.14.1798721184234;
        Thu, 31 Dec 2026 04:46:24 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:23 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 2/8] lib/string_kunit: check strncat() termination across word boundaries
Date: Thu, 31 Dec 2026 13:45:24 +0100
Message-ID: <20261231124614.1639465-3-linmag7@gmail.com>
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

A zero-filled destination can hide a missing NUL when strncat()
appends exactly count bytes. Seed the next two bytes with nonzero
values and check both the terminator and the following byte.

Vary the starting offset so that the last character and the NUL
land in different words in one iteration. On Alpha with
CONFIG_ALPHA_EV67, offset four fails without the strncat() fix.
The test also passes on UML, i386 and x86_64.

OpenAI Codex helped develop the test and ran it on Alpha under QEMU.

Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 lib/tests/string_kunit.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
index 0819ace5b027..9ecce617b843 100644
--- a/lib/tests/string_kunit.c
+++ b/lib/tests/string_kunit.c
@@ -595,6 +595,23 @@ static void string_test_strncat(struct kunit *test)
 	KUNIT_EXPECT_STREQ(test, dest, "fourAB");
 }
 
+static void string_test_strncat_alignment(struct kunit *test)
+{
+	const char src[] __aligned(8) = "d";
+	char buf[16] __aligned(8);
+	int i;
+
+	/* The appended byte and its terminator can span two words. */
+	for (i = 0; i < 8; i++) {
+		char *dest = buf + i;
+
+		memcpy(dest, "abc\0!!", 6);
+		KUNIT_EXPECT_PTR_EQ(test, strncat(dest, src, 1 + unconst), dest);
+		KUNIT_EXPECT_MEMEQ_MSG(test, dest, "abcd\0!", 6,
+				       "destination offset %d", i);
+	}
+}
+
 static void string_test_strlcat(struct kunit *test)
 {
 	char dest[8] = "";
@@ -902,6 +919,7 @@ static struct kunit_case string_test_cases[] = {
 	KUNIT_CASE(string_test_strscpy),
 	KUNIT_CASE(string_test_strcat),
 	KUNIT_CASE(string_test_strncat),
+	KUNIT_CASE(string_test_strncat_alignment),
 	KUNIT_CASE(string_test_strlcat),
 	KUNIT_CASE(string_test_strtomem),
 	KUNIT_CASE(string_test_memtostr),
