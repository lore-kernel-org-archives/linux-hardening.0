Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588709;
	b=Afu7lX21F99CyX+K16TqsdQoxb9vKvnRQMZALVtqitbGEk8jGKSxA1VI7T8rJlsLONL0
	 lQo6iU4WmfPbN/8jy8spwru/rqsZvbmPH+Dl90gdiNSwFHciGjEv/0RS7yBhHXk/zgVW/
	 NyevLd7OrjjBWcU742ukqoQyQkDTMMkzJhs7hAgdVSb7q4zvV//xxIlVFmJ+DSBxaMZOC
	 4ZDdezzyrpFDOmWl3h48ARrC7ToxPZL3xRLmHyM1RGOWnEMRs9st67P3FB3XLBObwQKQG
	 KQAU8zMsn/WrMHgj6/peBu+fZCrBbT8W8C248hNmCubATIZjj/4TNyF+YZKmZ1mH7kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=;
	b=JWPxKNvnDrX2Iuaubvpg62tGMxUol/WWl/E+Ac/lbhHM8Svvtts09vV/92GUv/Zxvq+n
	 iJbHXmEoTD/rYM0PN2neiB0xMY6cXX3gsFuqMwT4okyrXprgHFJxYlWseQ9SZKtuLevRs
	 iUXAX1NpgkEEhBPkLlPK/yP4r5ihCij0ml2tJ8T8i7KDUDejlLyKDFv6714PloCp94lPS
	 52nUSreYCuFpnXzWv5Ijgg9+qtIqgseA85ojNqIOdh7Oz0/D54qDGOzfJefLpNG5ihRLE
	 B5gS86VdHE7yOsAK4h3JiE3829ZQVw7sBHmHIx9gyGvWJ1WPiTnKyqncMFmXfGElQ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LkB+cViK;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB144606A684
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 10:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB144606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LkB+cViK
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso1743816a12.2
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 02:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588707; x=1798193507; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=;
        b=LkB+cViKflNmXy3dHVCoWYIKN00bbPO+HlhgPnGrg2h6nnTBqi9q2O04HoeabQc1pO
         dS4g1sMubUacBNVzCbOkWVJ8uFjfi7BXhkzccft1iOEsG0o7l5OdoNhF2IhCjHcjDSYX
         C6A8sPd9ObQmDykLhtJZJKjVRuo1RfTmiPgGeCnhq9wb8t9pxYBH6A3Md+URUE940j4z
         YdleflDghWw72uf2nNN4dOpNod11slsCUEApOm72C1vKTVeWnUMuuJh9Z1lHA36KlbEf
         lPYEzjAl5GQP/wdmydDLfFrwPokf3jVCzjVflqvQ8ZOEZxCS0jcr0jGaPOjImAPCVcWt
         hukw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588707; x=1798193507;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=;
        b=13aGEIeBhJ7wZdqHAKh+IzDJEAb9z7ehigYSuX0G+tnAUmUIMNp1J07QJvNgR2DIzd
         ljgpcy7n+7t8IHvcYDccKWwMuNZ9vurdO34yiW1DWaWl+Y+CW4/0PY5zF01qKfEML1uK
         /iXTorhyrGobqogaKg/ZHeloZocuYMpgIDtstKmHOvcP5apYomAmg4ksPMD02pqv1uMN
         Zzo6QTaiRnVcHhHXOMAWlqWpuwfSMwTntW37cThuAUwJVKkl67B5+2W+F3FhcKGVpnwl
         0MmqKdbhCAWz3/us36ZwNdx0z0kW0oWwqFJsBgaWH+CYBmFTPh/QKUwN6pAkeG0dFx1h
         +/kw==
X-Forwarded-Encrypted: i=1; AL+hErGOQ/fcSRHWdTet4zSux+ubdGPxOk0bm0Oepaf+8qGMKPhh0HmcVHoxiyffrN4iGKQI9AyRuBpw0VzTb4altO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUwIUnRnBftSFg+/oafm2kK4xJBzQs93e+mp1TXcoH61LE3oPS
	KcbY6wVJeQ6Jdw9arUBnAQCpVdQBC3+m46UkLpPzrkjaoF7aYx141c/76j4kgMmbLAc=
X-Gm-Gg: AZFdTZfCDCuVHcQlgppZkPHbKzXPZbWl7BFoGtoWn+QUgq94zU3kKMnDmAK3tpnSZ4s
	BXjQa/VAgXCPlK2XFfJ4l7WJvHJZVVGAPeo1EyTzBAbeZkSxwt4DL0+LLCXg37w0rY1vfi7T+v1
	9PUrqBMm1nQPuRrMlsCbNni4mLgiELCUSUR0n/CBawpcru3+6htgDLhftJYctneb1ivX6D6XZdl
	PHrj+hVMG9CqpsPoSF5H3S5yokJghz9drJlFkWK/lCJOEf6vpvGphynAvEWIn12OcNUfwberyJN
	gu/QvXO32EjmnFaNLdl5TBHNH/CeluFuK/fZ9+PZzdG4bU8Z4K8iYycHUURGf6OrZxPsBABZpJV
	wbo/A15TFQWxYsBMfYAo70GDW8RGFh442UJ9CD1+/ah98uvPOmC7NQuhvtiSb+ZOeNT+02IpXC1
	VBPZVUPXHIjPb3xTsoxmkqcvRtmehSxRIhqAKzRGaVJ/WJHawdpZWN+c6ZhF5RfJ4ZtVIKYIY/n
	bWFLdEEMvXCSGUJCIxWPayaYI5kgfk0nxypFOWCJlttmUCW61MJX26NfNPuWBdokqDn2TrBQCsw
	gnoXBopVqJaUz/nOR/Qrug0QyjAZugeIzlick4iTjC8aQHAHx0eng9FhgTKMCW9S88ke2m4TVod
	Mw3FMRbU0977yhJ/rcmXPXOcf1skYoI7l9bmBqvE=
X-Received: by 2002:a05:6402:c542:b0:6ba:6ec7:abed with SMTP id 4fb4d7f45d1cf-6cb35483337mr1909889a12.27.1797588707057;
        Fri, 18 Dec 2026 02:11:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3882837a12.21.2026.12.18.02.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:46 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:11:38 +0000
Subject: [PATCH RESEND v2 1/3] phy: samsung: gs101-ufs: terminate
 pre_pwr_hs config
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
Message-Id: <20261218-gs101-ufs-phy-oob-v2-1-446067929919@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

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
2.98.0.rc1.299.g237ac43ce3-goog

