Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060243;
	b=UBYSKlfP/m+8l0d7zL65TszFj5ykuYMjTI+sVJohkYViUcoB8VRCi1ol9Iwgq473uWar
	 oPECdE8rt+qfv90tR9o8+dzTATb9Qpx7ET/vJZncnNTwcxeCOZfun+uKk8hh6244oWESM
	 OBYyaGuK+A1hAmBF0pbCX2/U4INo3Il6DcCXDVRIQT43vUKQ46PpnHeTR5IKx0BuEw9XT
	 uG4A2I7Zl9FKte1pIrhUEB3YwolRc8OE6izFqFHfKbySjGv1xTpQizz84oJ6Vjmg4ZqTo
	 b7wMNyejRrkxmgo0b9BQv8TsiYlTmHka7Rx9/dcfvVRFkbmCl84X8KMGE3mDtq0vb2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ouf8T+UsZNS/QhjhZeVXubi9nPJShlZyP004AD0etws=;
	b=y4xAR2M18CXtd6Udi8XtexbKo9AAhKE5V46i+UdTHWI1S0vT6PaOWy/ybg/LbWYtc0wZ
	 Wm8kUNFNNJyfTV21T93w8OBo3gjtJna1q8Rxg+cRurDdgmKjD7D6r1fZGGFxdrGbPd10b
	 uJiCW8TofZDWNWVfg8Nlgwv3CsR05EnumE3BnGSXli8YIh9ueO1UqcuxbaAtGS2AMXyL2
	 zIGj+v19mVFmyoWSlL3bWsOHHPWfh97DVuofdX7Rad6Y6MYB1hi1wHvz6bsMLfpqIXRpa
	 oURSpynulegZq+iRPmNFhSYZJdr5FZUnTGLP4xJkikTg7WgLX3e0m0M3piaBc1IoTCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=N9+t+xJq;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DA6606A31A
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 21:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=N9+t+xJq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so16249575e9.1
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 13:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798060242; x=1798665042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouf8T+UsZNS/QhjhZeVXubi9nPJShlZyP004AD0etws=;
        b=N9+t+xJqXtVB2Jb1lQ/WOtnfBmBLXIjnX792yyM9ASA5RbNA0FiIjjwV2ALQiLWszh
         hORNYgbxeYVM+H+iMuJX+33oUZ/AJkMibp+obkdWrVK2UKsC3QfHVHR496jXqc4AqOiC
         loudM4EAPo0Zmzre+HLfy28DgHGV8RQnkIusHMcLPLH6cHVn9G7sHhEn9eiiphL/qU4O
         dePL+VCuBlrJvydSijZe1XCEeb9kDtKkLX8NXLSLI28lgaAg7rhhcclBBKO8a2hWG3Hy
         xsqOhqy1bC7r0FNuqMMzO68V0MMzx+So3W5TnAtYB+DDIyrYKoCRWKdSraTWgf3Trmw/
         RRQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060242; x=1798665042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouf8T+UsZNS/QhjhZeVXubi9nPJShlZyP004AD0etws=;
        b=nSJBTNezWBh1AsJO+2iZ5gwNOyqfw6Fj56pYoJmg+Mr2pW45g8ByIxNAueSMG6ckTm
         NXfgsuzbMUkbvmVIoKudmYXGUkwjXuKGF3ASqcBZL3a/NPWv2iYpHBv9LYuZXtZyWC2T
         cVndmrjH7tkmLeSuZ2MGkvRU+yZP/6izgYScRLVXIybpeZ+WwbzV7YEBsGUQdTeOSicL
         UJS3X2dawFYYPKBufdo4h6AZzSE8ou//aTeZ2iVSZVAoZJ4Sx0u3E6cQCCqSSiVr9IND
         LdhO24zvN2+Ie3KK+BjK2iwCrCYxwJK7oEaaBtSlTWUNxboNgG8g/bPqFz4OAi1AfnLC
         EldQ==
X-Forwarded-Encrypted: i=1; AL+hErHU/AGSNcdu78cJNOAPHwRmyVITsX2F+mhHSd6DoJloPYTnzVPNwv9u6bVWsAF1o3gaTjOplDqG39ewMhRRvKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5xe3I5iBHCDjAa6tQS3c5wBSRPX+gAynbJdR65OVrkw9HTM6s
	+v8kUquutmBIofQLrdWY0eM5CRHLGYw9/n6HPSzmPCZIm5EeBaMHlDrlYwUBx5X7zfw=
X-Gm-Gg: AZFdTZeYIB5LEBL7++yzdhGshUFkvLtz2lIF7JoSoo9zl1/HeJ1WLymX10qDF4uU+xN
	LI5OgOAeNTCW4qMoxhy5VheTlgwZM5UKWzxgWSfy25bNYz9eRRqd2jTK5uy/rzeUdTeLKG6mO3S
	KSRJjC4ddPvt4jT8wHTHnIgbmzrsTyzO4ecJU70wyNmgekPxARkvJD17lIvBeh7pZtfMsZvwkha
	oZ2kWmfdp5RNAqdOD4AhF03pCAZDnjyhKcpY1Vi28Z02oJ3alqG95ZRhXDUYuDMhcENTBhoi/lN
	TxFjIztmi7V+oyOGt0IKVj7gpzjDZqQy/74TZJwNXPEBOQnoAxjWP7jKPCyZftpS4xQQR3/IpsP
	o09tFNZNoBZK/ttGEa0I8kaBiQS/dqIwTtEQqzeLFJBb9KuyHxJcsRzL5gDCRKx98eHVBkaJFYq
	uUuTghkcttOqV2bFLgrevPutq5WSUdtWeyXNpId/l5yVW70gJE08keyLee81zGFfqDOCz7Vcwho
	cLRTadNohYs7OWzbE6Mb7RHytUPt35JCiYl2NHK0rvL6dUNwiFbUtQhIkWwD5eIEumE0mGSsb75
	EV/A+61zTjZJloijscglifHFudYkPMzxzMS4Lv8Uyhc4Fx4KUGTLOJ7n/9lWpNmmfka41JJ4G+o
	uopJWus9bpUY7pbjL76w=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr119024655e9.1.1798060241987;
        Wed, 23 Dec 2026 13:10:41 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([82.79.79.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1601375f8f.5.2026.12.23.13.10.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:10:41 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: mkl@pengutronix.de,
	mailhol@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	kees@kernel.org,
	gustavoars@kernel.org,
	p.zabel@pengutronix.de,
	biju.das.au@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	tu.nguyen.xg@renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-can@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 3/4] can: rcar_canfd: Keep resuming the remaining channels on failure
Date: Wed, 23 Dec 2026 23:10:27 +0200
Message-ID: <20261223211028.286504-4-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223211028.286504-1-claudiu.beznea@kernel.org>
References: <20261223211028.286504-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

rcar_canfd_resume() returns as soon as rcar_canfd_open() fails for one
channel. The channels that follow it are then neither reopened nor
re-attached, even though their hardware could have been brought back
up, and they stay detached in CAN_STATE_SLEEPING until the interface is
brought down and up again.

Continue with the remaining channels when one of them fails to reopen,
so that each channel is resumed independently. The failing channel is
left detached, as before, and the error is still reported to the PM
core.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/net/can/rcar/rcar_canfd.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/rcar/rcar_canfd.c b/drivers/net/can/rcar/rcar_canfd.c
index d1e5222486d4..0b7e6ec00937 100644
--- a/drivers/net/can/rcar/rcar_canfd.c
+++ b/drivers/net/can/rcar/rcar_canfd.c
@@ -2457,7 +2457,7 @@ static int rcar_canfd_suspend(struct device *dev)
 static int rcar_canfd_resume(struct device *dev)
 {
 	struct rcar_canfd_global *gpriv = dev_get_drvdata(dev);
-	int err;
+	int err, errors = 0;
 	u32 ch;
 
 	err = rcar_canfd_global_init(gpriv);
@@ -2477,13 +2477,14 @@ static int rcar_canfd_resume(struct device *dev)
 		if (err) {
 			netdev_err(ndev, "rcar_canfd_open() failed %pe\n",
 				   ERR_PTR(err));
-			return err;
+			errors = err;
+			continue;
 		}
 
 		netif_device_attach(ndev);
 	}
 
-	return 0;
+	return errors;
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(rcar_canfd_pm_ops, rcar_canfd_suspend,
-- 
2.43.0

