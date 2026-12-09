Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815680;
	b=5CKxwNT3RljCf8ehDGDF5UtyLjLFLguZg45XujzPQHvOeYdH1Jo0rzWFnjL/P1rHA6z1
	 pWptdN1BBVmV2+GjWElYfLR8mmffh5z9a5H/6YvJDkSK6KF1r3HcjT9pvglhBBXIxCXk8
	 aFAennROt5A8i+NPBjZSIaiNH+5vFPoA0pj/QR2IxVGE7pCavljzEQHwjMhRORhbnf+pw
	 /poELVkrqRf5fmff9XVXdEshTrcjdb/8Q2CaJW+T/4GglKxb60tdIGy63ubP78vQYdG6t
	 JWmdjeOBHf1AUDrLMINqaeGhckOoBwcmFdje9lRCTsCVICOzgJTeCDthdQBpJXP3gng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
	b=2nxi2ipm35Ihmd9soXma86cRRqUNy8XtZhl95DwDNR4AZM6pLUZrqrxupczpIO5g3Tpx
	 SZkuKgKwHvJ0XddAMbDR+XjwZDPjV1hQm2EMeTnXswoNPuegVNQvKwwEgeM32vlvDa1IL
	 dHta3uGuVEzQqLuCqqH755fM3zFCPpvmhnH77CPlkX1b19FAanjvJWffjNeAp6diNr+Y8
	 SpNhPZZz4i4vKy1XmHferCe5h3Sxnf/5AtN0HKVG8hBaTZj7kQ3q/s2RLw5mCKr2d2lhz
	 ULoPPa7SE4pipwQiMnAQ2HvWPbGB6EPoOha/56CNg+wkPqiNBEqFDIV6rRxQZc9xBEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="u+Ri4i/T";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F394606A33B
	for <linux-hardening@vger.kernel.org>; Wed,  9 Dec 2026 11:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F394606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+Ri4i/T
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso1028454a12.3
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 03:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815679; x=1797420479; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
        b=u+Ri4i/TSZUKj8FGK3fl1QyIjmPKmtR4SAZRlw2bNrIlw6OvEDNVPyvspZrmb916Kk
         Nr/D8wS34c2QFj7jX1WLIGXWNfjOEgRqToyyCmnHvyxA91RFP2hZLGHWXBqOfHtD2+Xm
         yQ1URowlRq0SicCXfGEMrqF6T+wEXhUHu6YK/PdwJpAgAm7rH1OhTUkxkAGDcdJFA/n/
         3BJ+m/zXrL8EGbR0Q00Q7WODy3yDHIU5cdHy4Nf4hT6QY2KnlwqZ3V4STxBjWbktwDNL
         CyDuh05JiVZbWjB5Ggr4I9dPTk9vZR5RAOVNEONLG39PvMLSrSESGXhAWv68OdOwVrVD
         lj/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815679; x=1797420479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
        b=PTR/76nnp93+3LjougMyKefC0Ufjz27Epvati8gj5td4O/6dg2dy+hcj/RN1y47Eur
         s55QUz9qUKCVmSo3h9QWMUNxDCSxnwPFOLBD14GyW2qMBwAt6HKAKxTmt6Bd4TCJVGCS
         pg4qFmY6JcoSwJWOKm2T7Sl89BHoMt83g/TziCORq5TmCoFidb2J6FCKmuG5Ue0ewJDC
         UHXv6hU555W5VYUZ2C0R4E8Cg/kSBioAeZAb959J5euml1fqM4caBpSDsTkL9wa7CZsR
         D9QMUkivxUH+rGT97+0jmRPCHgzov7StRD5ccdngIVEDFedL4wgy03KAbdHoSCsCFdM6
         5RnQ==
X-Forwarded-Encrypted: i=1; AL+hErEjjXzw/RMpMPYE4B05gn7hCVg1SWKRPs4FFanfT1WeZxXMtTYLzGt8rFP7jApJgwnwsImBEDh/Ygs3tqQRIGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdNjMoJwa48uzdBval1Fb+lc4RouM57SlwILgUaQyUxtv28PkG
	5jXhbgiC2RxDdTuNWH0vPyR1CG44PRyvmQsboEdKpx0SvRd+Npadz9R62M4EtI28Yy0=
X-Gm-Gg: AZFdTZdDKFSO1JvyyKUo3DSD/7aINZQ5jTez3wSldswoe183tG3OmkgAZ0k/jhEJeyd
	eDQ3ZXAZGxa8YW/SYm0Vc5lVvMH8Sam2HWtO8e5P2FxWHnxZgqpakSvq6kvZ9U8MvioEkXj4B+f
	WfML9+T1S0Dxjafva0APgMaB/pXU6B+3eXdZV1yKJhoN6dZuoCVJsfi7itdew6sjt7S1A2ExFTS
	fj5irx6ERQ7dYzx4Fkt2UCyBxvQjRaLwXXvHcKb4uvI0SvQ8veoGzww7Q6J5abJqih2ee+NpDph
	KL+G2/KGK8BnsPrptAl1E+DZ3dZleiRvDHWhuq82gE4+ZmrNCaS1WN+9CnHd53KLBptZMdmnBk5
	qP5EL4lVpw0wNaqfujql3HMaR+bW0yuDP5J8OwaJv7/Z++gKWw8C+mVosReMUNnwnNZDnmJDZJk
	04rqEM4CUaPvgtmZhx84TNRpYFDpVU+a1UX94THRCiIIgK7A/Lv/OhlWNYebJ7mXHsIebaYE5E7
	9tbLCIdbbPQ3ccC6xFPJq70V2vj1KFCvq3PYgm4BTzRTM+Dsir65puoF7Ki45dOLs/caM31JcYh
	tpPGq4Ved7nfvewxjjb6Y5Z5jiIi+1HpC+TBoDipGrIirwA14qUX2K84KyyLermQcbzTlDdlBX2
	rxBG7Gig/0ecoraWW2A==
X-Received: by 2002:a05:6402:5188:b0:6bc:a422:faa8 with SMTP id 4fb4d7f45d1cf-6be6660cd7amr1767760a12.43.1796815678718;
        Wed, 09 Dec 2026 03:27:58 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be69ce4d38sm609876a12.36.2026.12.09.03.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:27:58 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:27:52 +0000
Subject: [PATCH v2 1/3] phy: samsung: gs101-ufs: terminate pre_pwr_hs
 config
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
Message-Id: <20261209-gs101-ufs-phy-oob-v2-1-ae799b9ac9a5@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

Booting a gs101 platform with KASAN triggers a global-out-of-bounds
read during UFS PHY calibration:

    BUG: KASAN: global-out-of-bounds in
     samsung_ufs_phy_calibrate+0x144/0x530
    Read of size 1 at addr ffff8000825a894d by task (udev-worker)/179
    Call trace:
     kasan_report+0xb0/0x108
     __asan_load1+0x98/0xa0
     samsung_ufs_phy_calibrate+0x144/0x530
     phy_calibrate+0x70/0xc0
     exynos_ufs_pre_pwr_mode+0x280/0x2b0 [ufs_exynos]
     exynos_ufs_pwr_change_notify+0x208/0x2b8 [ufs_exynos]
     ufshcd_change_power_mode+0x58/0xd0
     ufshcd_config_pwr_mode+0xf4/0x1f0
     ufshcd_post_device_init+0x2fc/0x4c8
     ufshcd_init+0x12bc/0x18a0
     ufshcd_pltfrm_init+0x200/0x3d0
     exynos_ufs_probe+0x48/0xa0 [ufs_exynos]
    The buggy address belongs to the variable:
     tensor_gs101_pre_pwr_hs_config+0x2d/0x40

samsung_ufs_phy_calibrate() iterates through each configuration table
with for_each_phy_cfg(), stopping only when cfg->id is 0.
tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel,
so the loop reads past the end of the two-element array into adjacent
memory (offset 0x2d is cfg[2].id).

Add the missing END_UFS_PHY_CFG terminator to
tensor_gs101_pre_pwr_hs_config[].

Fixes: c1cf725db106 ("phy: samsung-ufs: ufs: Add support for gs101 UFS phy tuning")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-gs101-ufs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/phy-gs101-ufs.c
index a15e1f453f7f..d4af94f3fed4 100644
--- a/drivers/phy/samsung/phy-gs101-ufs.c
+++ b/drivers/phy/samsung/phy-gs101-ufs.c
@@ -98,6 +98,7 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pre_init_cfg[] = {
 static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[] = {
 	PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
 	PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
+	END_UFS_PHY_CFG,
 };
 
 /* Calibration for HS mode series A/B */

-- 
2.56.1.987.g2ec0ab4260-goog

