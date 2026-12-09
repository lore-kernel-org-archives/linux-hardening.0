Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815683;
	b=2D8ybUq71Z1effwGBGdWkOc0FcerQ4TSZO3HnVVu4v+LkyP2QDbLykNjf+KmBxARJw/x
	 ThSKDMtqhrlFeNo02HOmrozLpKVAhLdDrKlHsbf8NI1iDccErjUscw52Bzsw8BTKvEHm8
	 Ah1oHVjhQ5lG5eCykZ6mIjeHXvLTCY3zEoksl0jckiF/GK6DPlAN/JMdyAy0cci5SC2D9
	 DfxJV9e52kVnGqlSK7K7B93Y+0D+bzQcukbJ116XHZEJs241vA1rcKQY//Dlp1wZ2Od7L
	 F2NLXdQWzFJULKEohK0q5hak5W6f2MhSVSxaENNM5OCyWYBp8+6VVu7SXKEFZK+gp7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QzrfWB/u51EEUYoa180Dwggxg70pL4VshHrnORF5p84=;
	b=gq9990SVSVj8UfoQaXn1F4RzMEvWX6XPtW2eUN444SWlamoDfdraRkZAY5mWZlPHYHIy
	 gj7oH4yhQlh4mS00CNAosZ9VFbA0+Y0YUFeIz5Vq195xgy/7pN9dAov31OqQPa3z+q/tZ
	 TbrQrNJ4jMxrJMMOPrjkScdlHjD+LH/qUvO+X67O3b/WvOEJ8GylXeZredIZYa7SEjy22
	 uVx/24J1bT3ZwtIA4dLKwhh6UCr8hY89uKnRPRhMi0ixs0jZmYY+pwPsZN9dwpNU6eVpO
	 swujxFpm+IhR1OHSl2AOZdoh00C5koxYa/Dj/bXgB/taJNdQaTvoA5/dSDOfIjz0FHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MAoN1EUr;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C2D606A686
	for <linux-hardening@vger.kernel.org>; Wed,  9 Dec 2026 11:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33C2D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MAoN1EUr
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1030226a12.2
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 03:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815681; x=1797420481; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzrfWB/u51EEUYoa180Dwggxg70pL4VshHrnORF5p84=;
        b=MAoN1EUreL1KHIIt4WV32tsOFikEQpXldfln8fjvrPqNkJE8keENAyepo3mss/x7xx
         mLFnWoaJLvvMs5wGDv7TMnoodcFwh8JqfAJTMfN6NkVqPQ1SWuvXKTt0/3CHMSaN8LPS
         eL4WC4axrTF5xJzN0O7qYHiu+mOnZwiXvXzqYHCFLzfZOZ7+IGzD+rK+Vvp7AfVTIF4U
         MUulUgv/kaOMbCGzp+Q75rjawhp1J48L/E6X+S/cZAfTIQy7jEymL4V741Fosee6UMsn
         +M0hly3I/0KyQhjnGL+UedhusyeCCV0Ck+lOfkaPlcql/5b3E6rPhq5xml7HLAi2mORD
         ayEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815681; x=1797420481;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QzrfWB/u51EEUYoa180Dwggxg70pL4VshHrnORF5p84=;
        b=WtyNL2nW0e6fDn1KR+7sJuSrotAAoBBCAIdFwV4FHMwp1FZvWSeoyt2L7xoe58L2eT
         oVn1SIls2k5GXG6IdBHooELNtA2JgeCGsitKQTPRcml1RiluN9kvfoARpBSk0aI7dkXB
         RzoX2yMd3N1qlE8FToQj+s+aBYTY/dVnsMvTocECiFa/YaTJxghJDg1uBhRfHbzhyBwe
         AADDNx1rQ7Fi81a3sHxyBPwwQyqFYmRQ8lPiWzYBq1V+sxvKDS6ODhMxk6his4Brnlaq
         SmS4+0qmq5zFCopaR1Ag/hPijKGyROt7pmUIIPH30BSFMTmHtbNt1OOxRaJ7oyE/n7Eq
         M1DQ==
X-Forwarded-Encrypted: i=1; AL+hErGfE5uzTdjR3O5i+OSD8uG3zkj8YyL3iSngzjC8HMP6K91SkRRpNHOYc965FjgfQWsDi+oBBYEKDwdwARnB2Vg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLF3zH1/3os2xAx6KWtX74lzaKBgzN/6q7eFBPBgAV0OZU8eFI
	foiqbg3W3OViaG4/p6jiZiOEYFydJ1DaR9nOBQqq7w3MXNgH2TLWidhcW65ahQ2sEPw=
X-Gm-Gg: AZFdTZfRIO/1IA8XnSmB+F6OyfKXlUE3tlnlOUkzZ9yl58RZzk4Il+l/3H8CohVZOas
	7BcgNMXpkJVQxoQ9u3oMdwx6Pt1/DxGsoduCwbZdR//usQvL5G8mTl4CS4dGcqlFqzkUNaxMrLH
	U+qkSq75nawq8c8+78NI9MGFjF1+9ldoLyE27YGO9BHdMFIN7Rk7CE34b88ZNB3ceto5irtW50/
	3NAMbiGKFs+/YWoCAo4d/29MxSUMkGM2OSvoA/WcZIHiQkLUO8OxvCwZ51rdQe2/k4waaT4JeMn
	setDXW2ZI6qxe2/8WnbFQMrQ4Zkhv+FSFvwAqIbLBGpv2MGBdk0Hjo4el7secgQQ9kIRmRAGGyF
	PoX16/nNQI8Q8ri6wHbZpWWFP8KL14W0LPMuHlII9t6GGUBpr1GrVBji8CCNKI+MNz/rY55jd29
	sZs+bup4hQ89F5TU3ss1S644kKE77lqroT5yFpa4/s75WMwXWKXf6G5fG1vsN4zTo998TheJ6S2
	63ijMpQLQA4UobhKgXBv0hdnXc2hzyOJZtrdggCmiIZRpffl+j8ukgVUYhPSMqkkJ42C3ZK9q76
	9a7hniLf+368L7XVOItrdYGsFcO0UvEy8CZzCykEsqO8nOW3NB+gvm4U8XJsyR0R6pLtX6T1Y0N
	K9vqa5oPkBfQByWDqCg==
X-Received: by 2002:a05:6402:5c9:b0:6b7:6c8:70d5 with SMTP id 4fb4d7f45d1cf-6be5d67d805mr1317257a12.3.1796815680541;
        Wed, 09 Dec 2026 03:28:00 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be69ce4d38sm609876a12.36.2026.12.09.03.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:00 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:27:54 +0000
Subject: [PATCH v2 3/3] phy: samsung-ufs: use counted config tables
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-gs101-ufs-phy-oob-v2-3-ae799b9ac9a5@linaro.org>
References: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
In-Reply-To: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
 llvm@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

samsung_ufs_phy_calibrate() and samsung_ufs_phy_notify_state() walk a
table of register writes until they find an entry whose id is 0, so
each table has to end with END_UFS_PHY_CFG.

Nothing checks that this sentinel exists. Without it, the loop reads
past the end of the table and writes adjacent memory to the PHY until
it happens to hit an id of 0. The compiler can't detect this, because
a table is just a pointer without a length.

To address this, this patch describes each table using a new struct
samsung_ufs_phy_cfg_table which annotates entries with
__counted_by_ptr(), and replaces for_each_phy_cfg() and the duplicated
calibrate/notify loops with an index-based samsung_ufs_phy_write_cfgs()
helper.

Compilers that support __counted_by_ptr() (GCC >= 16, Clang >= 22) can
now enforce UBSAN_BOUNDS and FORTIFY_SOURCE checks on accesses to the
entries against their count.

While at it:
- drop the unused sentinel from the non-iterated cfg[] array in
  exynosautov920_ufs_phy_wait_cdr_lock() and make cfg[] static const to
  avoid a 48-byte stack copy per call
- fix the "atfer" comment typo in exynos7 and fsd.

On arm64 (non-debug build), switching to counted tables shrinks
phy-exynos-ufs.o by 96 bytes overall (.text -128, .rodata +32).

No functional change intended.

Note 1:
To avoid copy-paste mismatches due to open-coding, add a new macro
SAMSUNG_UFS_PHY_CFG_TABLE() to combine entries with their count in one
place.
While it triggers checkpatch --strict's argument reuse check, that's
preferable to risking copy-paste mismatches.

Note 2:
samsung_ufs_phy_calibrate() only waits for calibration and CDR lock if
the table for the current state exists, even if the table has no entries.
ExynosAuto v920 and FSD have such an empty table for CFG_POST_PWR_HS and
therefore wait for CDR lock, whereas ExynosAuto v9 has no table and
doesn't wait. To keep this behaviour, turn the tables which only contain
the sentinel into empty arrays.

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-exynos7-ufs.c        | 11 +++-----
 drivers/phy/samsung/phy-exynosautov9-ufs.c   |  8 ++----
 drivers/phy/samsung/phy-exynosautov920-ufs.c | 19 ++++++-------
 drivers/phy/samsung/phy-fsd-ufs.c            | 17 +++++++-----
 drivers/phy/samsung/phy-gs101-ufs.c          | 15 ++++------
 drivers/phy/samsung/phy-samsung-ufs.c        | 41 +++++++++++++++-------------
 drivers/phy/samsung/phy-samsung-ufs.h        | 23 ++++++++++++++--
 7 files changed, 72 insertions(+), 62 deletions(-)

diff --git a/drivers/phy/samsung/phy-exynos7-ufs.c b/drivers/phy/samsung/phy-exynos7-ufs.c
index ea3951ca1331..44e8f71240e0 100644
--- a/drivers/phy/samsung/phy-exynos7-ufs.c
+++ b/drivers/phy/samsung/phy-exynos7-ufs.c
@@ -29,7 +29,6 @@ static const struct samsung_ufs_phy_cfg exynos7_pre_init_cfg[] = {
 	PHY_TRSV_REG_CFG(0x04c, 0x5b, PWR_MODE_ANY),
 	PHY_TRSV_REG_CFG(0x04d, 0x83, PWR_MODE_ANY),
 	PHY_TRSV_REG_CFG(0x05c, 0x14, PWR_MODE_ANY),
-	END_UFS_PHY_CFG
 };
 
 /* Calibration for HS mode series A/B */
@@ -52,14 +51,12 @@ static const struct samsung_ufs_phy_cfg exynos7_pre_pwr_hs_cfg[] = {
 	PHY_TRSV_REG_CFG(0x034, 0x36, PWR_MODE_HS_G2_SER_B),
 	PHY_TRSV_REG_CFG(0x035, 0x5b, PWR_MODE_HS_G2_SER_A),
 	PHY_TRSV_REG_CFG(0x035, 0x5c, PWR_MODE_HS_G2_SER_B),
-	END_UFS_PHY_CFG
 };
 
-/* Calibration for HS mode series A/B atfer PMC */
+/* Calibration for HS mode series A/B after PMC */
 static const struct samsung_ufs_phy_cfg exynos7_post_pwr_hs_cfg[] = {
 	PHY_COMN_REG_CFG(0x015, 0x00, PWR_MODE_HS_ANY),
 	PHY_TRSV_REG_CFG(0x04d, 0x83, PWR_MODE_HS_ANY),
-	END_UFS_PHY_CFG
 };
 
 static const char * const exynos7_ufs_phy_clks[] = {
@@ -68,9 +65,9 @@ static const char * const exynos7_ufs_phy_clks[] = {
 
 const struct samsung_ufs_phy_drvdata exynos7_ufs_phy = {
 	.cfgs = {
-		[CFG_PRE_INIT]		= exynos7_pre_init_cfg,
-		[CFG_PRE_PWR_HS]	= exynos7_pre_pwr_hs_cfg,
-		[CFG_POST_PWR_HS]	= exynos7_post_pwr_hs_cfg,
+		[CFG_PRE_INIT] = SAMSUNG_UFS_PHY_CFG_TABLE(exynos7_pre_init_cfg),
+		[CFG_PRE_PWR_HS] = SAMSUNG_UFS_PHY_CFG_TABLE(exynos7_pre_pwr_hs_cfg),
+		[CFG_POST_PWR_HS] = SAMSUNG_UFS_PHY_CFG_TABLE(exynos7_post_pwr_hs_cfg),
 	},
 	.isol = {
 		.offset = EXYNOS7_EMBEDDED_COMBO_PHY_CTRL,
diff --git a/drivers/phy/samsung/phy-exynosautov9-ufs.c b/drivers/phy/samsung/phy-exynosautov9-ufs.c
index 00b8eabd3cf2..1a3c77a16cdf 100644
--- a/drivers/phy/samsung/phy-exynosautov9-ufs.c
+++ b/drivers/phy/samsung/phy-exynosautov9-ufs.c
@@ -34,8 +34,6 @@ static const struct samsung_ufs_phy_cfg exynosautov9_pre_init_cfg[] = {
 
 	PHY_TRSV_REG_CFG_AUTOV9(0x042, 0x5d, PWR_MODE_ANY),
 	PHY_TRSV_REG_CFG_AUTOV9(0x043, 0x80, PWR_MODE_ANY),
-
-	END_UFS_PHY_CFG,
 };
 
 /* Calibration for HS mode series A/B */
@@ -48,8 +46,6 @@ static const struct samsung_ufs_phy_cfg exynosautov9_pre_pwr_hs_cfg[] = {
 	PHY_TRSV_REG_CFG_AUTOV9(0x04b, 0x10, PWR_MODE_HS_G1_SER_B |
 				PWR_MODE_HS_G3_SER_B),
 	PHY_TRSV_REG_CFG_AUTOV9(0x04d, 0x63, PWR_MODE_HS_G3_SER_B),
-
-	END_UFS_PHY_CFG,
 };
 
 static const char * const exynosautov9_ufs_phy_clks[] = {
@@ -58,8 +54,8 @@ static const char * const exynosautov9_ufs_phy_clks[] = {
 
 const struct samsung_ufs_phy_drvdata exynosautov9_ufs_phy = {
 	.cfgs = {
-		[CFG_PRE_INIT]		= exynosautov9_pre_init_cfg,
-		[CFG_PRE_PWR_HS]	= exynosautov9_pre_pwr_hs_cfg,
+		[CFG_PRE_INIT] = SAMSUNG_UFS_PHY_CFG_TABLE(exynosautov9_pre_init_cfg),
+		[CFG_PRE_PWR_HS] = SAMSUNG_UFS_PHY_CFG_TABLE(exynosautov9_pre_pwr_hs_cfg),
 	},
 	.isol = {
 		.offset = EXYNOSAUTOV9_EMBEDDED_COMBO_PHY_CTRL,
diff --git a/drivers/phy/samsung/phy-exynosautov920-ufs.c b/drivers/phy/samsung/phy-exynosautov920-ufs.c
index 7cf229b2b261..268d72b4763b 100644
--- a/drivers/phy/samsung/phy-exynosautov920-ufs.c
+++ b/drivers/phy/samsung/phy-exynosautov920-ufs.c
@@ -89,20 +89,20 @@ static const struct samsung_ufs_phy_cfg exynosautov920_pre_init_cfg[] = {
 
 	PHY_COMN_REG_CFG(0x43, 0x18, PWR_MODE_ANY),
 	PHY_COMN_REG_CFG(0x43, 0x00, PWR_MODE_ANY),
-
-	END_UFS_PHY_CFG,
 };
 
 /* Calibration for HS mode series A/B */
 static const struct samsung_ufs_phy_cfg exynosautov920_pre_pwr_hs_cfg[] = {
 	PHY_TRSV_REG_CFG_AUTOV920(0x369, 0x11, PWR_MODE_ANY),
 	PHY_TRSV_REG_CFG_AUTOV920(0x246, 0x03, PWR_MODE_ANY),
-
-	END_UFS_PHY_CFG,
 };
 
+/*
+ * Intentionally empty: samsung_ufs_phy_calibrate() only waits for CDR lock
+ * after the power mode change if the table for CFG_POST_PWR_HS exists, even
+ * if that table has no entries.
+ */
 static const struct samsung_ufs_phy_cfg exynosautov920_post_pwr_hs_cfg[] = {
-	END_UFS_PHY_CFG,
 };
 
 #define DELAY_IN_US	40
@@ -114,11 +114,10 @@ int exynosautov920_ufs_phy_wait_cdr_lock(struct phy *phy, u8 lane)
 	struct samsung_ufs_phy *ufs_phy = get_samsung_ufs_phy(phy);
 	u32 reg, i;
 
-	struct samsung_ufs_phy_cfg cfg[4] = {
+	static const struct samsung_ufs_phy_cfg cfg[] = {
 		PHY_TRSV_REG_CFG_AUTOV920(0x222, 0x10, PWR_MODE_ANY),
 		PHY_TRSV_REG_CFG_AUTOV920(0x222, 0x18, PWR_MODE_ANY),
 		PHY_TRSV_REG_CFG_AUTOV920(0x246, 0x01, PWR_MODE_ANY),
-		END_UFS_PHY_CFG,
 	};
 
 	for (i = 0; i < RETRY_CNT; i++) {
@@ -150,9 +149,9 @@ static const char * const exynosautov920_ufs_phy_clks[] = {
 
 const struct samsung_ufs_phy_drvdata exynosautov920_ufs_phy = {
 	.cfgs = {
-		[CFG_PRE_INIT]		= exynosautov920_pre_init_cfg,
-		[CFG_PRE_PWR_HS]	= exynosautov920_pre_pwr_hs_cfg,
-		[CFG_POST_PWR_HS]	= exynosautov920_post_pwr_hs_cfg,
+		[CFG_PRE_INIT] = SAMSUNG_UFS_PHY_CFG_TABLE(exynosautov920_pre_init_cfg),
+		[CFG_PRE_PWR_HS] = SAMSUNG_UFS_PHY_CFG_TABLE(exynosautov920_pre_pwr_hs_cfg),
+		[CFG_POST_PWR_HS] = SAMSUNG_UFS_PHY_CFG_TABLE(exynosautov920_post_pwr_hs_cfg),
 	},
 	.isol = {
 		.offset = EXYNOSAUTOV920_EMBEDDED_COMBO_PHY_CTRL,
diff --git a/drivers/phy/samsung/phy-fsd-ufs.c b/drivers/phy/samsung/phy-fsd-ufs.c
index d02742289654..316bab2c9ca0 100644
--- a/drivers/phy/samsung/phy-fsd-ufs.c
+++ b/drivers/phy/samsung/phy-fsd-ufs.c
@@ -27,17 +27,20 @@ static const struct samsung_ufs_phy_cfg fsd_pre_init_cfg[] = {
 	PHY_TRSV_REG_CFG(0x04c, 0x5b, PWR_MODE_ANY),
 	PHY_TRSV_REG_CFG(0x04d, 0x83, PWR_MODE_ANY),
 	PHY_TRSV_REG_CFG(0x05c, 0x14, PWR_MODE_ANY),
-	END_UFS_PHY_CFG
 };
 
 /* Calibration for HS mode series A/B */
 static const struct samsung_ufs_phy_cfg fsd_pre_pwr_hs_cfg[] = {
-	END_UFS_PHY_CFG
 };
 
-/* Calibration for HS mode series A/B atfer PMC */
+/*
+ * Calibration for HS mode series A/B after PMC
+ *
+ * Intentionally empty: samsung_ufs_phy_calibrate() only waits for CDR lock
+ * after the power mode change if the table for CFG_POST_PWR_HS exists, even
+ * if that table has no entries.
+ */
 static const struct samsung_ufs_phy_cfg fsd_post_pwr_hs_cfg[] = {
-	END_UFS_PHY_CFG
 };
 
 static const char * const fsd_ufs_phy_clks[] = {
@@ -46,9 +49,9 @@ static const char * const fsd_ufs_phy_clks[] = {
 
 const struct samsung_ufs_phy_drvdata fsd_ufs_phy = {
 	.cfgs = {
-		[CFG_PRE_INIT]		= fsd_pre_init_cfg,
-		[CFG_PRE_PWR_HS]	= fsd_pre_pwr_hs_cfg,
-		[CFG_POST_PWR_HS]	= fsd_post_pwr_hs_cfg,
+		[CFG_PRE_INIT] = SAMSUNG_UFS_PHY_CFG_TABLE(fsd_pre_init_cfg),
+		[CFG_PRE_PWR_HS] = SAMSUNG_UFS_PHY_CFG_TABLE(fsd_pre_pwr_hs_cfg),
+		[CFG_POST_PWR_HS] = SAMSUNG_UFS_PHY_CFG_TABLE(fsd_post_pwr_hs_cfg),
 	},
 	.isol = {
 		.offset = FSD_EMBEDDED_COMBO_PHY_CTRL,
diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/phy-gs101-ufs.c
index 5b6dca37b5a3..7b0c0afd16a4 100644
--- a/drivers/phy/samsung/phy-gs101-ufs.c
+++ b/drivers/phy/samsung/phy-gs101-ufs.c
@@ -92,13 +92,11 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pre_init_cfg[] = {
 	PHY_TRSV_REG_CFG_GS101(0x354, 0x01, PWR_MODE_ANY),
 	PHY_COMN_REG_CFG(0x43, 0x18, PWR_MODE_ANY),
 	PHY_COMN_REG_CFG(0x43, 0x00, PWR_MODE_ANY),
-	END_UFS_PHY_CFG,
 };
 
 static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[] = {
 	PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
 	PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
-	END_UFS_PHY_CFG,
 };
 
 /* Calibration for HS mode series A/B */
@@ -106,7 +104,6 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_post_pwr_hs_config[] = {
 	PHY_COMN_REG_CFG(0x8, 0x60, PWR_MODE_PWM_ANY),
 	PHY_TRSV_REG_CFG_GS101(0x222, 0x08, PWR_MODE_PWM_ANY),
 	PHY_TRSV_REG_CFG_GS101(0x246, 0x01, PWR_MODE_ANY),
-	END_UFS_PHY_CFG,
 };
 
 static const struct samsung_ufs_phy_cfg tensor_gs101_post_h8_enter[] = {
@@ -117,7 +114,6 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_post_h8_enter[] = {
 	PHY_COMN_REG_CFG(0x8, 0x60,  PWR_MODE_HS_ANY),
 	PHY_TRSV_REG_CFG_GS101(0x222, 0x08, PWR_MODE_HS_ANY),
 	PHY_TRSV_REG_CFG_GS101(0x246, 0x01, PWR_MODE_HS_ANY),
-	END_UFS_PHY_CFG,
 };
 
 static const struct samsung_ufs_phy_cfg tensor_gs101_pre_h8_exit[] = {
@@ -128,7 +124,6 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pre_h8_exit[] = {
 	PHY_COMN_REG_CFG(0x8, 0xE0,  PWR_MODE_HS_ANY),
 	PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_HS_ANY),
 	PHY_TRSV_REG_CFG_GS101(0x222, 0x18, PWR_MODE_HS_ANY),
-	END_UFS_PHY_CFG,
 };
 
 static const char * const tensor_gs101_ufs_phy_clks[] = {
@@ -187,13 +182,13 @@ static int gs101_phy_wait_for_cdr_lock(struct phy *phy, u8 lane)
 
 const struct samsung_ufs_phy_drvdata tensor_gs101_ufs_phy = {
 	.cfgs = {
-		[CFG_PRE_INIT]		= tensor_gs101_pre_init_cfg,
-		[CFG_PRE_PWR_HS]	= tensor_gs101_pre_pwr_hs_config,
-		[CFG_POST_PWR_HS]	= tensor_gs101_post_pwr_hs_config,
+		[CFG_PRE_INIT] = SAMSUNG_UFS_PHY_CFG_TABLE(tensor_gs101_pre_init_cfg),
+		[CFG_PRE_PWR_HS] = SAMSUNG_UFS_PHY_CFG_TABLE(tensor_gs101_pre_pwr_hs_config),
+		[CFG_POST_PWR_HS] = SAMSUNG_UFS_PHY_CFG_TABLE(tensor_gs101_post_pwr_hs_config),
 	},
 	.cfgs_hibern8 = {
-		[CFG_POST_HIBERN8_ENTER]	= tensor_gs101_post_h8_enter,
-		[CFG_PRE_HIBERN8_EXIT]		= tensor_gs101_pre_h8_exit,
+		[CFG_POST_HIBERN8_ENTER] = SAMSUNG_UFS_PHY_CFG_TABLE(tensor_gs101_post_h8_enter),
+		[CFG_PRE_HIBERN8_EXIT] = SAMSUNG_UFS_PHY_CFG_TABLE(tensor_gs101_pre_h8_exit),
 	},
 	.isol = {
 		.offset = TENSOR_GS101_PHY_CTRL,
diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index 4f2db2ca83c0..49c69855f7ee 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -23,8 +23,6 @@
 
 #define for_each_phy_lane(phy, i) \
 	for (i = 0; i < (phy)->lane_cnt; i++)
-#define for_each_phy_cfg(cfg) \
-	for (; (cfg)->id; (cfg)++)
 
 #define PHY_DEF_LANE_CNT	1
 
@@ -45,6 +43,19 @@ void samsung_ufs_phy_config(struct samsung_ufs_phy *phy,
 	}
 }
 
+static void samsung_ufs_phy_write_cfgs(struct samsung_ufs_phy *phy,
+				       const struct samsung_ufs_phy_cfg_table *tbl)
+{
+	unsigned int n;
+	int i;
+
+	for (n = 0; n < tbl->num_entries; n++) {
+		for_each_phy_lane(phy, i) {
+			samsung_ufs_phy_config(phy, &tbl->entries[n], i);
+		}
+	}
+}
+
 int samsung_ufs_phy_wait_for_lock_acq(struct phy *phy, u8 lane)
 {
 	struct samsung_ufs_phy *ufs_phy = get_samsung_ufs_phy(phy);
@@ -76,7 +87,7 @@ int samsung_ufs_phy_wait_for_lock_acq(struct phy *phy, u8 lane)
 static int samsung_ufs_phy_calibrate(struct phy *phy)
 {
 	struct samsung_ufs_phy *ufs_phy = get_samsung_ufs_phy(phy);
-	const struct samsung_ufs_phy_cfg *cfg;
+	const struct samsung_ufs_phy_cfg_table *tbl;
 	int err = 0;
 	int i;
 
@@ -86,15 +97,11 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 		return -EINVAL;
 	}
 
-	cfg = ufs_phy->drvdata->cfgs[ufs_phy->ufs_phy_state];
-	if (!cfg)
+	tbl = &ufs_phy->drvdata->cfgs[ufs_phy->ufs_phy_state];
+	if (!tbl->entries)
 		goto out;
 
-	for_each_phy_cfg(cfg) {
-		for_each_phy_lane(ufs_phy, i) {
-			samsung_ufs_phy_config(ufs_phy, cfg, i);
-		}
-	}
+	samsung_ufs_phy_write_cfgs(ufs_phy, tbl);
 
 	for_each_phy_lane(ufs_phy, i) {
 		if (ufs_phy->ufs_phy_state == CFG_PRE_INIT &&
@@ -219,24 +226,20 @@ static int samsung_ufs_phy_notify_state(struct phy *phy,
 					union phy_notify state)
 {
 	struct samsung_ufs_phy *ufs_phy = get_samsung_ufs_phy(phy);
-	const struct samsung_ufs_phy_cfg *cfg;
+	const struct samsung_ufs_phy_cfg_table *tbl;
 	int i, err = -EINVAL;
 
 	if (state.ufs_state == PHY_UFS_HIBERN8_ENTER)
-		cfg = ufs_phy->drvdata->cfgs_hibern8[CFG_POST_HIBERN8_ENTER];
+		tbl = &ufs_phy->drvdata->cfgs_hibern8[CFG_POST_HIBERN8_ENTER];
 	else if (state.ufs_state == PHY_UFS_HIBERN8_EXIT)
-		cfg = ufs_phy->drvdata->cfgs_hibern8[CFG_PRE_HIBERN8_EXIT];
+		tbl = &ufs_phy->drvdata->cfgs_hibern8[CFG_PRE_HIBERN8_EXIT];
 	else
 		goto err_out;
 
-	if (!cfg)
+	if (!tbl->entries)
 		return 0;
 
-	for_each_phy_cfg(cfg) {
-		for_each_phy_lane(ufs_phy, i) {
-			samsung_ufs_phy_config(ufs_phy, cfg, i);
-		}
-	}
+	samsung_ufs_phy_write_cfgs(ufs_phy, tbl);
 
 	if (state.ufs_state == PHY_UFS_HIBERN8_EXIT) {
 		for_each_phy_lane(ufs_phy, i) {
diff --git a/drivers/phy/samsung/phy-samsung-ufs.h b/drivers/phy/samsung/phy-samsung-ufs.h
index f9680915545a..fd2dd9e19bcc 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.h
+++ b/drivers/phy/samsung/phy-samsung-ufs.h
@@ -10,12 +10,12 @@
 #ifndef _PHY_SAMSUNG_UFS_
 #define _PHY_SAMSUNG_UFS_
 
+#include <linux/array_size.h>
 #include <linux/phy/phy.h>
 #include <linux/regmap.h>
 
 #define PHY_COMN_BLK	1
 #define PHY_TRSV_BLK	2
-#define END_UFS_PHY_CFG { 0 }
 #define PHY_TRSV_CH_OFFSET	0x30
 #define PHY_APB_ADDR(off)	((off) << 2)
 
@@ -106,6 +106,23 @@ struct samsung_ufs_phy_cfg {
 	u8 id;
 };
 
+/**
+ * struct samsung_ufs_phy_cfg_table - register writes for one calibration point
+ * @entries: the register writes, applied in array order. NULL if the SoC has
+ *	     no table for this calibration point.
+ * @num_entries: number of elements in @entries. Can be 0 for a table that
+ *		 exists, but doesn't write any register.
+ */
+struct samsung_ufs_phy_cfg_table {
+	const struct samsung_ufs_phy_cfg *entries __counted_by_ptr(num_entries);
+	unsigned int num_entries;
+};
+
+#define SAMSUNG_UFS_PHY_CFG_TABLE(arr) {	\
+	.entries = (arr),			\
+	.num_entries = ARRAY_SIZE(arr),		\
+}
+
 struct samsung_ufs_phy_pmu_isol {
 	u32 offset;
 	u32 mask;
@@ -113,8 +130,8 @@ struct samsung_ufs_phy_pmu_isol {
 };
 
 struct samsung_ufs_phy_drvdata {
-	const struct samsung_ufs_phy_cfg *cfgs[CFG_TAG_MAX];
-	const struct samsung_ufs_phy_cfg *cfgs_hibern8[CFG_HIBERN8_MAX];
+	struct samsung_ufs_phy_cfg_table cfgs[CFG_TAG_MAX];
+	struct samsung_ufs_phy_cfg_table cfgs_hibern8[CFG_HIBERN8_MAX];
 	struct samsung_ufs_phy_pmu_isol isol;
 	const char * const *clk_list;
 	int num_clks;

-- 
2.56.1.987.g2ec0ab4260-goog

