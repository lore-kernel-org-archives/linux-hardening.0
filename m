Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588710;
	b=F0CF9oESCgOf8TzWadtaT2V5eiXdyaHT3/gVuPSz1jCSzl6QyyoTzCUnPXI5n9lcNxXP
	 /u7VKqn/ODCFhVTuDpV1Gjc3jxTwZ1uEh6PsKEm0zoOVXPRiL6upZoWXGDchqzSIfavzw
	 Kn7n7kyq/x995BkAZyg8A9HNtXrvBlkbrNHyqhJ83ZTuFy4mcm3544+i8gqESdqXTMzFT
	 Lm6/8EZz+EIBXa5yyZJqUbz5ZCve0n7/24p8LH/oIWmyQ8yIsW5Q0qMTyooYBdKIDmUgf
	 Y83bsCVlufZ/ZhUOXVuo1AXkPzgN/EZT+3gGEWcxfuRyPjFGKYbPzZeyeBN3G3LgZgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:X-Mailer;
	bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
	b=BNbRA2DidPqugpDQl2Yjd8Qr+j0rrPEFYuaBCzPqGZc/aMJHD6H99hvlM/KKjewf+QON
	 FWN2lUp+HueMPrPe/vQVP4a856y9/mQKzhThYC7xFHnsKGZLxooalk3cljJMm8KoW4bRS
	 WnolUxJwsFqwlwgu8893lCVVXyYD0aM2u2gY2ODbc4Zzko/KIWHe2uCjgyPA+hTZ3FCkY
	 7XZ7+DpNLsV0FSPKlH0GwLtVQAKkesvb5R06NNvV1vsC04dY/Seeh63hscz2+VohNsQqH
	 jIAFoHJNjQwjUz48877OJG0dKFA93d7wyKvjII7V48bQrJymL5pPoxQ9WO5JkJYhS+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aHxls7a4;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7F6606A692
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 10:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F7F6606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aHxls7a4
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1923747a12.0
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 02:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588705; x=1798193505; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=aHxls7a4zuSIVHz9xS5bjXfcPDArdXG9KxgertEvk8ZfBAjww1SDifl4FY1R6+TgN/
         SC/Cu7sfqvfhA0jWDFt8S15Zz/JuGF0/FzvoEhQ7TIAw8uVH9XunOdandF/8kL3hLS3F
         2e348dagj1qI3qRDEhDjwbuljNlKYUdwS0BRVSMnSq+CjUK5c12MNwXaqFJdN0HT/bSK
         QDtzJjsMfGHNIwmiprfIilTe++gU37g0Qp51NAL0v5Tdthdq7XJXMvz9AgyaDzZ9gnjd
         I906uZKQd0WAUzxdlOOFQSJbdgwdW7aor1hC1b15D2MQmQoXaYgH8VKP2jhNMPoneYfa
         2ZkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588705; x=1798193505;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=Tl1Qn/ristjC/B16owTdvpu8HLrTSvxhNHNsS9lquF5hBvjtUSfSQohbozcMsvX7Ft
         731FLjEuVU7s6cVoTqJCJB4uRzx3o0/EoSDINO1iDVFtAr7t8XA6/UWgdJ54TP/gnpku
         hldc4m5ucwuTO1Cm7jFZgn0Naa+Q7X1Uu8Ikvf08p6YEFK0+eLe5nEr8Kq6Kf37rZqG4
         wU8yEkYvFmoqbJKJI+hRzjOkP59YkZXxFMZp77mV/Qt67xNAm7kfvFIHHWZDgi10uXqO
         vYaYOfqM2IevlLp9vE9dSq4/e5T4EW7rZTLFl9GVLivTHWeR32RD6xwdhumKzmBhvj55
         3BPQ==
X-Forwarded-Encrypted: i=1; AL+hErF+/4sIlvpEtYT3Bl4bSSGhMlwM0SRUZUbKxRGW3orS/WDXytxgkhOLmUjjtixnYouS3b2tbTG4Pbpl/rjzZY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFI74nwTrYJWnURh2iMlLfzdPD/XIN2Or0zfnxkg2pV4noBfqb5
	+lRFAkXG2FhhM4B8juVm1C1+vH9NrR9Xu/gFBDoUaJrZ9l0kkBL+LHy7i4ue51T26jPgPoVkLm8
	jlU+FyUQ=
X-Gm-Gg: AZFdTZco+db36nxwFm4WYVOCvLFf22vifC59BZzl+InLxSyt/elGGcAZSxFRG4eiRet
	L5uJKyzSHFsQ39RpAsR5yn57DAqi7WVj+nNK9cZDLzv9OmhyZOn2oSGZTCNNzEWbg5MnnKPOdPt
	fKsq/0sH2/BHU7wm/5rrH19kJln/6d1jlQinlLAWlzoDqoGYv29LW7XtSxwPU+N/1FKnUy5iBnS
	m0e65ogGmKr7ZNE/rBvVkz4HC5Uk5Cj4tuUBf/IRAfklXVTF+JHIUoK85mxZLf8xCj4aTVSe1Je
	sb/RraSH7B0dNYvP94SaGdi33fXaSSSJASNXXy9PTLZcNH7d62xJ2mSQVON23R9VBuH76JQ3Kjl
	iUS7beK96Cn/mIBL30oxRaSNCt0GIj6AIv53/0CIhdrbGTtGa8u1bG37rNJ2E3gTg8xvy6aSIKl
	OHZET14k0c2E7TZ7Rs/XbxKFD/iTRIIGdIxITLorFcx2Nh1auUghWUYHJ8GCeWAYZUB4+pg32+p
	t9zcg9g4e/PNL21eK6oRg3DUBoOFDSCFua3xA6kfCzlPvgysg21DsPZiEB70HGOT2KMbh0Bnb1A
	U0ejVeJuSdgee7wxSiXlSmzY89U2y2XRJJTVF+Vs6z9vSTyGbIwF1wGIZ8IrkaLtO588BKKXPvC
	4kWmiqBygGW7nST3ASlm3/oXMn+OloU+vUR2BUIc=
X-Received: by 2002:a05:6402:c4c8:20b0:6b8:7803:30ad with SMTP id 4fb4d7f45d1cf-6cb35d3f3efmr2072459a12.16.1797588705220;
        Fri, 18 Dec 2026 02:11:45 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3882837a12.21.2026.12.18.02.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:44 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH RESEND v2 0/3] phy: samsung-ufs: fix gs101 OOB read and use
 counted config tables
Date: Fri, 18 Dec 2026 10:11:37 +0000
Message-Id: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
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

