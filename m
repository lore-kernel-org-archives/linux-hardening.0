Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815679;
	b=e/50lOIGpD95XvXP/Puc2evQt4Qr5CHyU3PGuAi+AMUtI0dCMPOKU0ZYXdmGPXt5A9mZ
	 6YpfRY4cwrioKMeQlEWSBVhdJMJPZxCo6ZExMJ20r7VLDXYWeEmakFFBxuX3Gd9zMb8dN
	 WxAYjiOMGYoolvlLdTiaadMwGPs00NhHlh7TtM0HMG4lSZ0bInNHHBtTHsuacKQ3lUQQL
	 wx8Ti7uWEIbWHKhuqhBPgFL4QlSBgkW0kSp9uGh5dDL8VReNrvuTUmmMPkRKhpp8gsYz4
	 n9Xk9ePbpf1o1UNLK6ABNopmfDeAXhtHDHaIhk7E1XxqiTcNWRj3v2clkoPqCnRkIOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
	b=vPK/nYjsajH5R+i0uiDqhfqv5Ae53avPlxNbrZ1uPu+m6gmQbq4BMXS8xfuET1iWZg2W
	 g3FeHGHaMrn6CYZshPMqGLv2+ClGSmIJrnF9JUG+tlanbKQRHS8czwKfkAPq/UaWW/ICo
	 fC5Dh+jiQVphb2GBB8QBZxUh0e2WwukODi+U4AhwmeojE7P+eSKMJFWqMCzdAuSWsj4aE
	 jaEqmvjpi44wG4yaF589vCvOg7D7WDWi1K4MCedKmy98UqfGmaLiqyzMDdhqKRhywI1E8
	 brJRt3uMOrQyqBicsbA0ZFtleTljJoJBrA46Cho/zZ5mj2Oxf8eZpO7Yr466UoIOiTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t+RNAA19;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F92606A31D
	for <linux-hardening@vger.kernel.org>; Wed,  9 Dec 2026 11:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11F92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t+RNAA19
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so923942a12.3
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 03:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815677; x=1797420477; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=t+RNAA19ykA0onOSRWT9ybMj9Gj8+YsG7I/TZVH7r+z0w5ho38snqmjBNR5tJWYRjw
         eOkMCBltsfcKJT/OYrZpDxVblqcr7z/i448YC+qQn7dUjE8Lx1BIL3SP5uCsU2f5nxMq
         dFq7SkIHILel5z0J4MA6GOH95kwljtFZ2QQVldbDiF3t/1q5C9chVbKASwU8ECtMZMOf
         mieTzAD6H+YWm0H9yHPauEnUDdt6+bFquPqKsoKq5h93ltlTFMPvF1ivt+wXJlu2y8Nk
         U2uSSNGGkmehxmlH5MbZZqR+G/jNwVnA3ICpKmw8BUM616aBZSAkscs+vr5CWZi80W5/
         81vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815677; x=1797420477;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=P06QzakXHtY77x6ZRatodA+4YOFQNUhAu17KuurPhLn8aAG4YI3G5BxDCysGWXCqBM
         nZw7FUoswwRO++gP3hxVxrtzzihtIYbc9j6NeGUGqmerwNN4s+t+tu7FF55XcqlJgA7b
         IpRfuvQ2im5wp8pD0L35SSymnm21VPoETCgrVfKMTnS4BeUoQ0PTaiWFS36mZ5+ZBCaF
         ZJvibCXVQYUnB2deU9HGq98eWWhNg9koxaXW+jQaTtVoHfusuijyjmc+lTqojFGd0uo8
         Z9v6YmUsv8/EcyEXSilm781IRRCxv+bh0wQ/FZhPVjic8N5wD7u0+XtpCUDWJoY20TXg
         h1Iw==
X-Forwarded-Encrypted: i=1; AL+hErGxhCIrkdlcJUYUik5wQanUEuuEhrBVSQt1u/3uxRIyQXEqj6B3Vd/f1JP0leQa4AkuPglZEDtD1GmzikLHPIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmHcP8GF7TCrSeXDfcVbKr4p1qqoZmuZekH427Dg2TgWoAj+6D
	kkQjJ2dYRx6bP+m28DV/mEwIOd0RaHUz8SgcBzjMpppweJEOaBCuLEmYAVN6jQR3diM=
X-Gm-Gg: AZFdTZcWbWoaf0R8BGgjoAzv4ozhLaE0NtYGyFT7WLNttl+ZdNivJGtcvcm3vvSfyWK
	E+gseFbtfayy1ZOWTF94d7fCkVp3GCWEpIu4CkFt45dat0OTmXBUmWdosDPeT9RJFcYaINY95FW
	7vfTkFipwfeG7WthwJ0Az0trper6FBSASU2qH9SAA3msrvqOkL9nerQpBP8XJWIbgiTg+0dUFgp
	KJVpvUjaaGh+DYpscyIR/smyM0YmW1My6ir8qu3k0tJq7CqgKFtD4ZXRHUNy7RqOzgAZhCS7Frx
	EYNcDJhE+pknoeHidsPbU7AlZB2Sw2mB9rD1+JSBMedvtq57ZcQdlIxE+AIZVC5N5iuMW8LH8vz
	Mq9M5Vmb1B8xda3GtCk3lUYj2spZzHDPtQXTLaFNrpTCYYf4BqxncWzp3M0T06mo8sn3DLDl94B
	CyFpbQJ6J6axUoVPUp7hxrpOxCDxSJQHD16V4eKK2jNSKHHENi/+bH2Eh3ywBjktDcU3MQaWoXS
	Zpb4utLx3tvKL3CGBcFLE1vvcPBOfaD142adV/ofIDxf5xWWy8EWEe33Muqbz2ZRB86sz8B+rmJ
	Itkx/PXTew8zFNYLfqbSsWpLeovb/anDBuVRmcEfxbFklp9ZiDlTPNCtCT1xYpNASiuw9joPcVw
	Nu7nZ7qHTQWIsQ/BR7gMXNDNg7pCr2LgRo6H1HVs=
X-Received: by 2002:a05:6402:42d3:b0:6bb:2a86:1a58 with SMTP id 4fb4d7f45d1cf-6be65fd74femr1415924a12.43.1796815677478;
        Wed, 09 Dec 2026 03:27:57 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be69ce4d38sm609876a12.36.2026.12.09.03.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:27:57 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 0/3] phy: samsung-ufs: fix gs101 OOB read and use
 counted config tables
Date: Wed, 09 Dec 2026 11:27:51 +0000
Message-Id: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIADc7GWsC/22NQQqDMBBFryKz7pSZJFrpynsUF9FGHShGklYqk
 rs3Fbrr8j347+8QXRAX4VrsENwqUfycQZ0K6Cc7jw7lnhkUqYpZlThGJsbXEHGZNvS+w5o0aVu
 VPJgO8m4JbpD30by1mSeJTx+242Llr/3VLn9qKyMhG9ORI9NrWzcPmW3wZx9GaFNKH3yIyIWzA
 AAA
X-Change-ID: 20261125-gs101-ufs-phy-oob-80303a651f4b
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

Hi,

Booting a gs101 platform with generic KASAN enabled triggers a
global-out-of-bounds read during UFS PHY calibration because
tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel.

This series starts with the minimal fix suitable for backporting to
stable kernels, followed by two hardening patches to prevent missing
sentinels and out-of-bounds config table accesses in the future:

- Fix the global-out-of-bounds read on gs101 by adding the missing
  END_UFS_PHY_CFG terminator (tagged for stable).
- Embed the per-SoC config pointer arrays in struct
  samsung_ufs_phy_drvdata with fixed bounds and move them to .rodata.
- Replace END_UFS_PHY_CFG sentinel iteration with ARRAY_SIZE()-counted
  tables annotated with __counted_by_ptr().

On arm64 (non-debug build), the two refactor patches shrink
phy-exynos-ufs.o by 144 bytes overall (.text -160, .data -176,
.rodata +192).

Note that exynosautov9_ufs_phy.wait_for_cdr is never called (before or
after this series), because exynosautov9 defines neither a
CFG_POST_PWR_HS table nor hibern8 tables - this series preserves the
existing wait_for_cdr behaviour.

Tested on Pixel 6 (gs101) with generic KASAN and UBSAN_BOUNDS enabled,
including UFS hibern8 enter/exit cycles.

Cheers
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- commit message typo in patch 3/3
- rebase onto next-20261208
- collect tags
- Link to v1: https://lore.kernel.org/r/20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org

---
André Draszik (3):
      phy: samsung: gs101-ufs: terminate pre_pwr_hs config
      phy: samsung-ufs: embed cfgs arrays in drvdata
      phy: samsung-ufs: use counted config tables

 drivers/phy/samsung/phy-exynos7-ufs.c        | 17 ++++------
 drivers/phy/samsung/phy-exynosautov9-ufs.c   | 14 +++-----
 drivers/phy/samsung/phy-exynosautov920-ufs.c | 25 +++++++--------
 drivers/phy/samsung/phy-fsd-ufs.c            | 23 ++++++-------
 drivers/phy/samsung/phy-gs101-ufs.c          | 26 ++++++---------
 drivers/phy/samsung/phy-samsung-ufs.c        | 48 ++++++++++++++--------------
 drivers/phy/samsung/phy-samsung-ufs.h        | 26 ++++++++++++---
 7 files changed, 87 insertions(+), 92 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261125-gs101-ufs-phy-oob-80303a651f4b

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

