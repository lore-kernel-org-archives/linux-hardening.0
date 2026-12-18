Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588711;
	b=Rcf9dULS19itmIZ6fW7EOohV+WMGC4kw+dKiGd71/lI5huPLAtntitcLlJULOnYVQaU5
	 65Crugq/wyN4OEY6NeFsiXk7fuE/P6ClYklZ5VOwFZbTxbYi3zCGC+rGloIE9ev1Bwf39
	 LnvC9RjKhnVnzQafY5axtXR5NBR2CJ9Ph+17EdHSX8xNMGqwGj+oYjQVk7DseJSN+BDIY
	 Ak2bbZdibaNV8EX2246ZreyNVGi7Q+y2fwGzz/ERyj0hxU+bmyGVXGeFU1kDFEqhjS/bQ
	 HdszyJoTQE3LMWPwu2HvffHDK+E7Ez518PLC2arkIezFBq7PqfuZfSh6rcgVxO/VVEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YBhEkdzndmvaXh5tM3Dki52gbiES1EDAeUrS/5fdkMY=;
	b=gnowLpRwXbYZjxamsoTZx5IsEg1ICvM4lbYT9/1xF2oqyegBHqW15ziB0afo5toIKidm
	 9Ql4ec4SlL85x8iKhzdv6bImarJqB48PBs9ubI+C1DWsCVAupdsoZSPH2/xLfjrg0mlxr
	 MTA6b1MeUKKrN5kZojWSoG4+pvK+KSZoFzCDNHreQz1TpJ3OYk//lMexuQuvS1KbKEL/k
	 I3Zu8M1I+upiEAao00Z5MefQXBvSc3Q3ldgssnLhAf2vPAJfpXojIFqOZf9k3w5YRqZGU
	 q9clMsFWMBZAjKaO9vZ2iqAg2XHvRmwZwzqh8c3LaRs7qgTgW4FJn7P9z7ogB3Q/IFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="a/gNDAvf";
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D03C606A32D
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 10:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D03C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a/gNDAvf
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1923807a12.0
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 02:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588709; x=1798193509; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YBhEkdzndmvaXh5tM3Dki52gbiES1EDAeUrS/5fdkMY=;
        b=a/gNDAvfVT1yYWI/fLzwqVYRKSRu9hTr+C44UUVXngy6zFFNw//XAbYGMdeelmTPgh
         0JBKkjm4NAKt0UCJoXraPt7YcjIzoJT9ussU0XAbT4/PG8xbu8CA5/6KKU7lWrHNo1rp
         Mh3H3GluTKcHtyM5pmbjzOoCdSUZZ2GIBb/Fx3BJa6P7OSdTOUMVyFz8ohnNTASXyKe9
         ou3DpsIYXGsoa5UtwGtqOilxZNUH9MlV9Sj74MuvmCmeUfE/sRJbqj/5awr51lvosb1l
         tIXdyH66tzaC2rmd0wYjfVpJecIJ9STKgD5VM1F9Vx5kArfFV2Aw8uNAtm+bK6ZCLioi
         /wig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588709; x=1798193509;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBhEkdzndmvaXh5tM3Dki52gbiES1EDAeUrS/5fdkMY=;
        b=Y/dmUd0U4/6K7RSZZKr12pWAgfvrxD2hcg6j/tu3qYvXCOw1C3FOdkZqph0MWSJutc
         220i21BdNZ5zDLYxZaGAlQXUEK5XnSqDy1I8iqv/WShb+oBzBjL+Nq6BCeNK/ArThDbB
         nfSMBrV3fpE87tL0u+VP5T9p3IqXirNLWlJ+3Z+XuqrjoM5hS3WswkhoQP6aVvay61uY
         eRLVauVmfNQgjDCiU652UPnjbZQVDAPZLqRK1AYCSE7cFmt/tGGBd/aSwcbptTgIuaLo
         f+V7urlSQGAijrq0vwRIRsBPPdoODAQGn+MUJnGfzwefPFHeDYnUwGXXXDyJw1vO9kpp
         hzrA==
X-Forwarded-Encrypted: i=1; AL+hErHxtBlE8MLP0R6xLRL2OJ7nT0Mfl24IZQFAwsoeErQ/Pd+74ba8EUE6hVmKPG69RiyagN7PTyPPc248/tMg/JU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSbVeGrhLMnPnkM5ftvDMRCuZDQVv6J6bUU0N2y1DzE+Wskxvp
	uCXOVYD9P3m7yZUodSCfNRD4JGMbPyhbyF8sox0RhRedREVnJmJBl2ivzQ6cCfD2hMA=
X-Gm-Gg: AZFdTZeIRe9dW7EZwpoGXt4GIB44euCPq5iXFspEgH09PR3hw8PFNrcXf8eFNLGKlwg
	Nq269JNAVK/gh7Q05muk47SgVKyEtFNXW3Jw9ufyoJwYBjJxrBI2LSkQQwgAinMpUmouUH2CPUa
	MNQDmoDPQTRSuZ7Bx7PpDmA/gqFDpXteyMzDYPdPTDz51QjBCpCWUTtKjX9z6hBFDTsd5+BK/gs
	IcP4WjmOHCCaQkPugDTzXg0vopeoQ3PtgpaXwy/WYQxBe0d5DByMp8vkxrdmftKthj9f1nGNSRz
	RAS/rlDpRXjukEpZC5thgKkWcZ9nDk56W9iUcvugFdDtRX4Eh/VFQCQf73JUbFiXYCOOQOheMVh
	snCz3/RNmYOkfJp4RABbpza9uPaSjJNaPBJUTKx8t6bQ3WY143/+jkGwUoNNHKA6tQETmoyBiPG
	xY55hwbb13TnXwBotgqqRhqs3eOpRi+wetgW1kfdiXMoqPivyd/lPQXzjDdji/Hz3ktD9dB4iVc
	V/HYq7QZDRR8RKJ+OSlJpOAaGb1Msqq7t6X+XvC1GZeei2ywSWybCZjHlejBcYSicMVeL2Ih4C6
	ejhdkLXDIZpb1U/HrX75/mKRv1u+WVa41EiqJZm9UqtTeqrbnVwaqE4i0I/ChmuLyaBkilsn4Q0
	y3VqHoxvZz0RmYFW+IBd03slDbxWgb7ZNtue+B00=
X-Received: by 2002:a05:6402:28cd:b0:6ba:85c8:9fd3 with SMTP id 4fb4d7f45d1cf-6cb363428d2mr2866006a12.31.1797588708964;
        Fri, 18 Dec 2026 02:11:48 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3882837a12.21.2026.12.18.02.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:48 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:11:39 +0000
Subject: [PATCH RESEND v2 2/3] phy: samsung-ufs: embed cfgs arrays in
 drvdata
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
Message-Id: <20261218-gs101-ufs-phy-oob-v2-2-446067929919@linaro.org>
References: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
In-Reply-To: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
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
X-Mailer: b4 0.15.2

Each SoC keeps the pointers to its calibration tables in a separate
array, and gs101 keeps the pointers to its hibern8 tables in a second
one. struct samsung_ufs_phy_drvdata refers to these arrays using a
plain pointer, which samsung_ufs_phy_probe() copies into struct
samsung_ufs_phy.

A plain pointer doesn't carry the number of elements, so neither the
compiler nor CONFIG_UBSAN_BOUNDS can check the index used with it. In
particular, nothing ensures that the gs101 hibern8 array has an element
for both CFG_POST_HIBERN8_ENTER and CFG_PRE_HIBERN8_EXIT, as only its
initialisers determine its size. In addition, the arrays are never
modified, but are placed in .data, because the pointers they contain
aren't const.

Embed both arrays in struct samsung_ufs_phy_drvdata instead, with
CFG_TAG_MAX and the new CFG_HIBERN8_MAX elements respectively. This
makes the number of elements part of the type, moves the pointers into
.rodata together with the rest of the const driver data, and removes
one level of indirection. Drop the copies from struct samsung_ufs_phy,
as the driver data is reachable from there.

The hibern8 array now exists for all SoCs, so test the selected table
instead of the array in samsung_ufs_phy_notify_state(). SoCs without
hibern8 tables still return 0 without waiting for CDR lock. They now
return -EINVAL for a state other than PHY_UFS_HIBERN8_ENTER and
PHY_UFS_HIBERN8_EXIT, as gs101 does already, but enum phy_ufs_state
has no other value.

On arm64 (non-debug build), embedding the arrays shrinks
phy-exynos-ufs.o by 48 bytes overall (.text -32, .data -176,
.rodata +160).

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-exynos7-ufs.c        | 12 +++++-------
 drivers/phy/samsung/phy-exynosautov9-ufs.c   | 10 ++++------
 drivers/phy/samsung/phy-exynosautov920-ufs.c | 12 +++++-------
 drivers/phy/samsung/phy-fsd-ufs.c            | 12 +++++-------
 drivers/phy/samsung/phy-gs101-ufs.c          | 22 +++++++++-------------
 drivers/phy/samsung/phy-samsung-ufs.c        | 15 ++++++---------
 drivers/phy/samsung/phy-samsung-ufs.h        |  7 +++----
 7 files changed, 37 insertions(+), 53 deletions(-)

diff --git a/drivers/phy/samsung/phy-exynos7-ufs.c b/drivers/phy/samsung/phy-exynos7-ufs.c
index 15eec1d9e0e0..ea3951ca1331 100644
--- a/drivers/phy/samsung/phy-exynos7-ufs.c
+++ b/drivers/phy/samsung/phy-exynos7-ufs.c
@@ -62,18 +62,16 @@ static const struct samsung_ufs_phy_cfg exynos7_post_pwr_hs_cfg[] = {
 	END_UFS_PHY_CFG
 };
 
-static const struct samsung_ufs_phy_cfg *exynos7_ufs_phy_cfgs[CFG_TAG_MAX] = {
-	[CFG_PRE_INIT]		= exynos7_pre_init_cfg,
-	[CFG_PRE_PWR_HS]	= exynos7_pre_pwr_hs_cfg,
-	[CFG_POST_PWR_HS]	= exynos7_post_pwr_hs_cfg,
-};
-
 static const char * const exynos7_ufs_phy_clks[] = {
 	"tx0_symbol_clk", "rx0_symbol_clk", "rx1_symbol_clk", "ref_clk",
 };
 
 const struct samsung_ufs_phy_drvdata exynos7_ufs_phy = {
-	.cfgs = exynos7_ufs_phy_cfgs,
+	.cfgs = {
+		[CFG_PRE_INIT]		= exynos7_pre_init_cfg,
+		[CFG_PRE_PWR_HS]	= exynos7_pre_pwr_hs_cfg,
+		[CFG_POST_PWR_HS]	= exynos7_post_pwr_hs_cfg,
+	},
 	.isol = {
 		.offset = EXYNOS7_EMBEDDED_COMBO_PHY_CTRL,
 		.mask = EXYNOS7_EMBEDDED_COMBO_PHY_CTRL_MASK,
diff --git a/drivers/phy/samsung/phy-exynosautov9-ufs.c b/drivers/phy/samsung/phy-exynosautov9-ufs.c
index 9c3e030f07ba..00b8eabd3cf2 100644
--- a/drivers/phy/samsung/phy-exynosautov9-ufs.c
+++ b/drivers/phy/samsung/phy-exynosautov9-ufs.c
@@ -52,17 +52,15 @@ static const struct samsung_ufs_phy_cfg exynosautov9_pre_pwr_hs_cfg[] = {
 	END_UFS_PHY_CFG,
 };
 
-static const struct samsung_ufs_phy_cfg *exynosautov9_ufs_phy_cfgs[CFG_TAG_MAX] = {
-	[CFG_PRE_INIT]		= exynosautov9_pre_init_cfg,
-	[CFG_PRE_PWR_HS]	= exynosautov9_pre_pwr_hs_cfg,
-};
-
 static const char * const exynosautov9_ufs_phy_clks[] = {
 	"ref_clk",
 };
 
 const struct samsung_ufs_phy_drvdata exynosautov9_ufs_phy = {
-	.cfgs = exynosautov9_ufs_phy_cfgs,
+	.cfgs = {
+		[CFG_PRE_INIT]		= exynosautov9_pre_init_cfg,
+		[CFG_PRE_PWR_HS]	= exynosautov9_pre_pwr_hs_cfg,
+	},
 	.isol = {
 		.offset = EXYNOSAUTOV9_EMBEDDED_COMBO_PHY_CTRL,
 		.mask = EXYNOSAUTOV9_EMBEDDED_COMBO_PHY_CTRL_MASK,
diff --git a/drivers/phy/samsung/phy-exynosautov920-ufs.c b/drivers/phy/samsung/phy-exynosautov920-ufs.c
index 21ef79c42f95..7cf229b2b261 100644
--- a/drivers/phy/samsung/phy-exynosautov920-ufs.c
+++ b/drivers/phy/samsung/phy-exynosautov920-ufs.c
@@ -144,18 +144,16 @@ int exynosautov920_ufs_phy_wait_cdr_lock(struct phy *phy, u8 lane)
 	return -ETIMEDOUT;
 }
 
-static const struct samsung_ufs_phy_cfg *exynosautov920_ufs_phy_cfgs[CFG_TAG_MAX] = {
-	[CFG_PRE_INIT]          = exynosautov920_pre_init_cfg,
-	[CFG_PRE_PWR_HS]        = exynosautov920_pre_pwr_hs_cfg,
-	[CFG_POST_PWR_HS]       = exynosautov920_post_pwr_hs_cfg,
-};
-
 static const char * const exynosautov920_ufs_phy_clks[] = {
 	"ref_clk",
 };
 
 const struct samsung_ufs_phy_drvdata exynosautov920_ufs_phy = {
-	.cfgs = exynosautov920_ufs_phy_cfgs,
+	.cfgs = {
+		[CFG_PRE_INIT]		= exynosautov920_pre_init_cfg,
+		[CFG_PRE_PWR_HS]	= exynosautov920_pre_pwr_hs_cfg,
+		[CFG_POST_PWR_HS]	= exynosautov920_post_pwr_hs_cfg,
+	},
 	.isol = {
 		.offset = EXYNOSAUTOV920_EMBEDDED_COMBO_PHY_CTRL,
 		.mask = EXYNOSAUTOV920_EMBEDDED_COMBO_PHY_CTRL_MASK,
diff --git a/drivers/phy/samsung/phy-fsd-ufs.c b/drivers/phy/samsung/phy-fsd-ufs.c
index f2361746db0e..d02742289654 100644
--- a/drivers/phy/samsung/phy-fsd-ufs.c
+++ b/drivers/phy/samsung/phy-fsd-ufs.c
@@ -40,18 +40,16 @@ static const struct samsung_ufs_phy_cfg fsd_post_pwr_hs_cfg[] = {
 	END_UFS_PHY_CFG
 };
 
-static const struct samsung_ufs_phy_cfg *fsd_ufs_phy_cfgs[CFG_TAG_MAX] = {
-	[CFG_PRE_INIT]		= fsd_pre_init_cfg,
-	[CFG_PRE_PWR_HS]	= fsd_pre_pwr_hs_cfg,
-	[CFG_POST_PWR_HS]	= fsd_post_pwr_hs_cfg,
-};
-
 static const char * const fsd_ufs_phy_clks[] = {
 	"ref_clk",
 };
 
 const struct samsung_ufs_phy_drvdata fsd_ufs_phy = {
-	.cfgs = fsd_ufs_phy_cfgs,
+	.cfgs = {
+		[CFG_PRE_INIT]		= fsd_pre_init_cfg,
+		[CFG_PRE_PWR_HS]	= fsd_pre_pwr_hs_cfg,
+		[CFG_POST_PWR_HS]	= fsd_post_pwr_hs_cfg,
+	},
 	.isol = {
 		.offset = FSD_EMBEDDED_COMBO_PHY_CTRL,
 		.mask = FSD_EMBEDDED_COMBO_PHY_CTRL_MASK,
diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/phy-gs101-ufs.c
index d4af94f3fed4..5b6dca37b5a3 100644
--- a/drivers/phy/samsung/phy-gs101-ufs.c
+++ b/drivers/phy/samsung/phy-gs101-ufs.c
@@ -131,17 +131,6 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pre_h8_exit[] = {
 	END_UFS_PHY_CFG,
 };
 
-static const struct samsung_ufs_phy_cfg *tensor_gs101_ufs_phy_cfgs[CFG_TAG_MAX] = {
-	[CFG_PRE_INIT]		= tensor_gs101_pre_init_cfg,
-	[CFG_PRE_PWR_HS]	= tensor_gs101_pre_pwr_hs_config,
-	[CFG_POST_PWR_HS]	= tensor_gs101_post_pwr_hs_config,
-};
-
-static const struct samsung_ufs_phy_cfg *tensor_gs101_hibern8_cfgs[] = {
-	[CFG_POST_HIBERN8_ENTER]	= tensor_gs101_post_h8_enter,
-	[CFG_PRE_HIBERN8_EXIT]		= tensor_gs101_pre_h8_exit,
-};
-
 static const char * const tensor_gs101_ufs_phy_clks[] = {
 	"ref_clk",
 };
@@ -197,8 +186,15 @@ static int gs101_phy_wait_for_cdr_lock(struct phy *phy, u8 lane)
 }
 
 const struct samsung_ufs_phy_drvdata tensor_gs101_ufs_phy = {
-	.cfgs = tensor_gs101_ufs_phy_cfgs,
-	.cfgs_hibern8 = tensor_gs101_hibern8_cfgs,
+	.cfgs = {
+		[CFG_PRE_INIT]		= tensor_gs101_pre_init_cfg,
+		[CFG_PRE_PWR_HS]	= tensor_gs101_pre_pwr_hs_config,
+		[CFG_POST_PWR_HS]	= tensor_gs101_post_pwr_hs_config,
+	},
+	.cfgs_hibern8 = {
+		[CFG_POST_HIBERN8_ENTER]	= tensor_gs101_post_h8_enter,
+		[CFG_PRE_HIBERN8_EXIT]		= tensor_gs101_pre_h8_exit,
+	},
 	.isol = {
 		.offset = TENSOR_GS101_PHY_CTRL,
 		.mask = TENSOR_GS101_PHY_CTRL_MASK,
diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index 56c2fa53bf77..4f2db2ca83c0 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -76,7 +76,6 @@ int samsung_ufs_phy_wait_for_lock_acq(struct phy *phy, u8 lane)
 static int samsung_ufs_phy_calibrate(struct phy *phy)
 {
 	struct samsung_ufs_phy *ufs_phy = get_samsung_ufs_phy(phy);
-	const struct samsung_ufs_phy_cfg * const *cfgs = ufs_phy->cfgs;
 	const struct samsung_ufs_phy_cfg *cfg;
 	int err = 0;
 	int i;
@@ -87,7 +86,7 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 		return -EINVAL;
 	}
 
-	cfg = cfgs[ufs_phy->ufs_phy_state];
+	cfg = ufs_phy->drvdata->cfgs[ufs_phy->ufs_phy_state];
 	if (!cfg)
 		goto out;
 
@@ -223,16 +222,16 @@ static int samsung_ufs_phy_notify_state(struct phy *phy,
 	const struct samsung_ufs_phy_cfg *cfg;
 	int i, err = -EINVAL;
 
-	if (!ufs_phy->cfgs_hibern8)
-		return 0;
-
 	if (state.ufs_state == PHY_UFS_HIBERN8_ENTER)
-		cfg = ufs_phy->cfgs_hibern8[CFG_POST_HIBERN8_ENTER];
+		cfg = ufs_phy->drvdata->cfgs_hibern8[CFG_POST_HIBERN8_ENTER];
 	else if (state.ufs_state == PHY_UFS_HIBERN8_EXIT)
-		cfg = ufs_phy->cfgs_hibern8[CFG_PRE_HIBERN8_EXIT];
+		cfg = ufs_phy->drvdata->cfgs_hibern8[CFG_PRE_HIBERN8_EXIT];
 	else
 		goto err_out;
 
+	if (!cfg)
+		return 0;
+
 	for_each_phy_cfg(cfg) {
 		for_each_phy_lane(ufs_phy, i) {
 			samsung_ufs_phy_config(ufs_phy, cfg, i);
@@ -324,8 +323,6 @@ static int samsung_ufs_phy_probe(struct platform_device *pdev)
 	drvdata = match->data;
 	phy->dev = dev;
 	phy->drvdata = drvdata;
-	phy->cfgs = drvdata->cfgs;
-	phy->cfgs_hibern8 = drvdata->cfgs_hibern8;
 	memcpy(&phy->isol, &drvdata->isol, sizeof(phy->isol));
 
 	if (!of_property_read_u32_index(dev->of_node, "samsung,pmu-syscon", 1,
diff --git a/drivers/phy/samsung/phy-samsung-ufs.h b/drivers/phy/samsung/phy-samsung-ufs.h
index f2c2e744e5ba..f9680915545a 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.h
+++ b/drivers/phy/samsung/phy-samsung-ufs.h
@@ -95,6 +95,7 @@ enum {
 enum {
 	CFG_POST_HIBERN8_ENTER,
 	CFG_PRE_HIBERN8_EXIT,
+	CFG_HIBERN8_MAX,
 };
 
 struct samsung_ufs_phy_cfg {
@@ -112,8 +113,8 @@ struct samsung_ufs_phy_pmu_isol {
 };
 
 struct samsung_ufs_phy_drvdata {
-	const struct samsung_ufs_phy_cfg **cfgs;
-	const struct samsung_ufs_phy_cfg **cfgs_hibern8;
+	const struct samsung_ufs_phy_cfg *cfgs[CFG_TAG_MAX];
+	const struct samsung_ufs_phy_cfg *cfgs_hibern8[CFG_HIBERN8_MAX];
 	struct samsung_ufs_phy_pmu_isol isol;
 	const char * const *clk_list;
 	int num_clks;
@@ -129,8 +130,6 @@ struct samsung_ufs_phy {
 	struct regmap *reg_pmu;
 	struct clk_bulk_data *clks;
 	const struct samsung_ufs_phy_drvdata *drvdata;
-	const struct samsung_ufs_phy_cfg * const *cfgs;
-	const struct samsung_ufs_phy_cfg * const *cfgs_hibern8;
 	struct samsung_ufs_phy_pmu_isol isol;
 	u8 lane_cnt;
 	int ufs_phy_state;

-- 
2.98.0.rc1.299.g237ac43ce3-goog

