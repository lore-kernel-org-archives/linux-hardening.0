Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060241;
	b=BTjYMXLowIWsSztnRomp1XJG8ltR881MyPjkQ9Wagpym2QrqUdPWwjzE2xnoHf4THrmM
	 yY+lugyMReJ4be+cdOBk/agL0SikNye4jfWvr7HkblH5hFKi6PsGX44pJv979IZ2ST144
	 CX0nRh1SeYssjuHVW3fbGEv0/5/7Rs96xxIKGFZlwTCm0bKS4hUJ5ZBv3a0+Cm8x5OIqi
	 AivwPAe1oT4ftt2yqbocgLKf9iffRdlwJNPlnrE7LvVUKzYhFZ4CdY9B8f/HEuGerUatL
	 /B9e2O7wIElAk9v3me8C8cTLXitu6Opf2HFomP66siVlt4aCmvYde0miccNu0gE+FdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Em3Psu3vzOyo1HApQFMbudomwwcXKdK1SFJJQx9sbi0=;
	b=35BTwBASgaRJnp/v1QDJ91mugE51inF9KIVxlf/pBvHVnusDRduuIaV+5GogeM0opCd7
	 2ri9MkaBm/zAFgSXlUKZB7toUV25xSqshoHlaMGnmxsvfWEbdniMwyGpmg34wBc/y8Bpz
	 3HdW2p6Yx/aw7TyQYNxuFXvJTNm8/be8SzlN3iqjFEqRNzrE1FdpynNGQusuAxqCVdH2e
	 IOJpkTjgiASU3pAiIwHVQdxQxMpkoX5EXFSLfewf+g5zNk+q0P0dhVNXSonpoO5JtoTfk
	 gHpOZ83twFIoVfJAh7ik8yNNo4Gt3446Dc2nIrP3h0B262yAy1OqT+it4fbXLJWtGoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=egw6wc75;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0305606A31F
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 21:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0305606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=egw6wc75
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f06b3122d6so1612204f8f.1
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 13:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798060239; x=1798665039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Em3Psu3vzOyo1HApQFMbudomwwcXKdK1SFJJQx9sbi0=;
        b=egw6wc75jZ3h0qZtLWCTmoq/HGTUD3IieFTQIegWMaESd6z+bUxgLCjT/sJPOIss0t
         dIuF75+8O3v+CuDwiqyEW+U9SFfSp0GHRdf7LAoXVt2YKlN7TRd3FMVunEIvqkN0WJyA
         3ThrQoDedZM+NMeZU5W9yXMaGU8XHbWSQRnSX01dnPzjq3f74wrux3GIM8MSkKNBlmsi
         MfPEkKqQOicdWjZYZ8Ywi0gUtCVdYtOQ0p+kxa9kZcxPuUjVX8iqIB0lUVYKhdAC+B4K
         XMyE9kGRCYyp6tokobb3YsOJZzJkhFNaNN3XB3mnhFVPBVQ+0ceq5l063N0eYXbVDV6L
         6+PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060239; x=1798665039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Em3Psu3vzOyo1HApQFMbudomwwcXKdK1SFJJQx9sbi0=;
        b=1y6nTm5jiIMJEvwbIYfv3mkJtRvTefATaj0Uz8fLI19UJCNRMh2FUHjlYVDNCKvQPl
         iVoogtr4y7vumGcqpn+cZN/9mpqMnjxViJsdZajmoEveV5pqooRccenJviP0TormwAYb
         x0JyLcFmcx/Ev8yw21w9lzJresk+Ec4VUhDXruLiPVyt3KrRinb7s/eF2B3ZmPt1e0eZ
         rRDHspPY1qNWrBrFYG90fx7lRhR6pKinjO7LWGX4Cf9q5UmPyoQpta4qqA7kJN5YNkLV
         HVOdnu7CiQjc8T//vyhKo0loi0yx+YEIrnC7tkU5m/eJZolUIz89HLfMZDoXTuKiZiOH
         Bh/w==
X-Forwarded-Encrypted: i=1; AL+hErHu6zi6Ybi8E3+OyZd3jEHBkxpLjd3qWx5KF7glS1v19cpESt05y+Av/Nf4wqEU6FaspLTt2jewfQSuATKsTws=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKgEY4f0rPvnlgdE7bC1FA0w0IbDoXP5xLuMmG8FxYK9Ax2Tvt
	qkaGUsWIfk0FrSDml2xWCvOjw7Y6xrZEMgSryvUUZDg+dgt/a6DwtmI3OYwlD+XZ5jA=
X-Gm-Gg: AZFdTZdLyFEOeyH4ZuJTCMPckN+ZuJwxcLnlrslYJLeriyhYq2D1BKqgOWyr/BL0+hK
	4dmrIlhvBNpBl5jdMhrL85PkDUYOrg1lyQ26ub9Yua5okHveY3nswXAGu92JUp5LKtp3glKpksM
	gxFuaSjJQrYMrVjSOjlbHNneKI+FbMdD2JvT4NWnHs1MmT34EeHBr2YoFMA5sfAn3gFTXHWv11r
	quRi4VHD6jlQIs/yKOXqfn1jR9r+IvWypGQOxPHyocArbWCWa4q93B1fOl6HZAoorRWeE7CmWwj
	qfCgeCp+va7v9Vk71maHyPSB4+7ugb6ds04DXsGKDpGVRKiLxSXsdKvhic4hFObNhnhsqbTPAIT
	Z1YP42RdTadajvNwyZgKgYRawJ29vZ5uR5q92gcVl+Dyd/Uhx0G3xovGmabpyMXwTLGrP0qVU6s
	oKg5LLArRvjYxexOqscjC2aMIiSsd5RZya3F6+LI3vp9nHrrHUKdIH9h1eiWRh/3NENsPgrntku
	nq7pfXM36KUEGmAjwmLLl4g+1r7rQ1cY7trJQPUq1sbqFAgZHvtu46icsSmcbupIE5OVIyERIeO
	BZbymZq1IWmtleStCieIE2ttcn9yYBSihqXkoYl34Dqhvfw8z4SlNYCfqWDAuh9nlYtHJaWKysQ
	/rv5ro6cb9qtCNgxcalobQj+9Kedg/Lxu/SUoRPnG
X-Received: by 2002:a05:6000:290a:b0:4f1:3f54:2c5 with SMTP id ffacd0b85a97d-4f13f54033emr7015169f8f.42.1798060239196;
        Wed, 23 Dec 2026 13:10:39 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([82.79.79.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1601375f8f.5.2026.12.23.13.10.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:10:37 -0800 (PST)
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
Subject: [PATCH 2/4] can: rcar_canfd: Enable interrupts only while the controller is in use
Date: Wed, 23 Dec 2026 23:10:26 +0200
Message-ID: <20261223211028.286504-3-claudiu.beznea@kernel.org>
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

The channel and global interrupts are requested in probe with
devm_request_irq(), so they are enabled for the whole lifetime of the
driver. This causes two problems.

First, the global interrupt handlers access resources that are allocated in
the channel probe (e.g. the per-channel net devices and private data in
gpriv->ch[]). The global interrupts are requested before the channels are
probed, so there is a window in probe where the handlers can run while
these resources are not yet allocated.

The request_threaded_irq() documentation (which devm_request_irq() is based
on) states that from the point the request is made the handler may be
invoked, and that the driver must initialise its hardware and resources
before setting up the interrupt handler. This is not the case here.

Second, upcoming runtime PM support will power down the controller (clocks,
resets, global deinit) while IRQs are requested and enabled. An interrupt
firing in the runtime suspending/resumming state would make the handlers
access registers of an IP in a transient state.

To fix this and to prepare for runtime PM, request all the interrupts with
IRQF_NO_AUTOEN and keep track of them in flexible arrays in struct
rcar_canfd_global and struct rcar_canfd_channel, filled in at probe time:
- the per-channel error and Tx interrupts (on SoCs with multi_channel_irqs)
  are enabled in .ndo_open() and disabled in .ndo_stop() and on the
  .ndo_open() error path;
- the global interrupts are enabled at the end of probe, after the
  controller and all the channels were initialized, and disabled in remove
  before the channels are torn down.

The interrupts are still requested with devm_request_irq(), so there is no
change in the resource management.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/net/can/rcar/rcar_canfd.c | 60 +++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 15 deletions(-)

diff --git a/drivers/net/can/rcar/rcar_canfd.c b/drivers/net/can/rcar/rcar_canfd.c
index 9878b8e26831..d1e5222486d4 100644
--- a/drivers/net/can/rcar/rcar_canfd.c
+++ b/drivers/net/can/rcar/rcar_canfd.c
@@ -461,6 +461,8 @@ struct rcar_canfd_channel {
 	u32 tx_tail;				/* Incremented on xmit done */
 	u32 channel;				/* Channel number */
 	spinlock_t tx_lock;			/* To protect tx path */
+	int num_irqs;
+	int irqs[] __counted_by(num_irqs);
 };
 
 /* Global priv data */
@@ -478,6 +480,8 @@ struct rcar_canfd_global {
 	struct reset_control *rstc1;
 	struct reset_control *rstc2;
 	const struct rcar_canfd_hw_info *info;
+	int num_irqs;
+	int irqs[] __counted_by(num_irqs);
 };
 
 /* CAN FD mode nominal rate constants */
@@ -1620,10 +1624,13 @@ static int rcar_canfd_open(struct net_device *ndev)
 		goto out_phy;
 	}
 
+	for (int i = 0; i < priv->num_irqs; i++)
+		enable_irq(priv->irqs[i]);
+
 	err = open_candev(ndev);
 	if (err) {
 		netdev_err(ndev, "open_candev() failed: %pe\n", ERR_PTR(err));
-		goto out_can_clock;
+		goto out_irqs;
 	}
 
 	napi_enable(&priv->napi);
@@ -1635,7 +1642,9 @@ static int rcar_canfd_open(struct net_device *ndev)
 out_close:
 	napi_disable(&priv->napi);
 	close_candev(ndev);
-out_can_clock:
+out_irqs:
+	for (int i = 0; i < priv->num_irqs; i++)
+		disable_irq(priv->irqs[i]);
 	clk_disable_unprepare(gpriv->can_clk);
 out_phy:
 	phy_power_off(priv->transceiver);
@@ -1690,6 +1699,8 @@ static int rcar_canfd_close(struct net_device *ndev)
 	rcar_canfd_stop(ndev);
 	napi_disable(&priv->napi);
 	close_candev(ndev);
+	for (int i = 0; i < priv->num_irqs; i++)
+		disable_irq(priv->irqs[i]);
 	clk_disable_unprepare(gpriv->can_clk);
 	phy_power_off(priv->transceiver);
 	return 0;
@@ -1948,13 +1959,16 @@ static int rcar_canfd_channel_probe(struct rcar_canfd_global *gpriv, u32 ch,
 				    u32 fcan_freq, struct phy *transceiver)
 {
 	const struct rcar_canfd_hw_info *info = gpriv->info;
+	unsigned int num_irqs_per_ch = info->multi_channel_irqs ? 2 : 0, irq = 0;
 	struct platform_device *pdev = gpriv->pdev;
 	struct device *dev = &pdev->dev;
 	struct rcar_canfd_channel *priv;
 	struct net_device *ndev;
 	int err = -ENODEV;
+	size_t size;
 
-	ndev = alloc_candev(sizeof(*priv), RCANFD_FIFO_DEPTH);
+	size = struct_size_t(struct rcar_canfd_channel, irqs, num_irqs_per_ch);
+	ndev = alloc_candev(size, RCANFD_FIFO_DEPTH);
 	if (!ndev)
 		return -ENOMEM;
 
@@ -1968,6 +1982,7 @@ static int rcar_canfd_channel_probe(struct rcar_canfd_global *gpriv, u32 ch,
 	priv->transceiver = transceiver;
 	priv->channel = ch;
 	priv->gpriv = gpriv;
+	priv->num_irqs = num_irqs_per_ch;
 	if (transceiver)
 		priv->can.bitrate_max = transceiver->attrs.max_link_rate;
 	priv->can.clock.freq = fcan_freq;
@@ -2000,13 +2015,15 @@ static int rcar_canfd_channel_probe(struct rcar_canfd_global *gpriv, u32 ch,
 			goto fail;
 		}
 		err = devm_request_irq(dev, err_irq,
-				       rcar_canfd_channel_err_interrupt, 0,
-				       irq_name, priv);
+				       rcar_canfd_channel_err_interrupt,
+				       IRQF_NO_AUTOEN, irq_name, priv);
 		if (err) {
 			dev_err(dev, "devm_request_irq CH Err %d failed: %pe\n",
 				err_irq, ERR_PTR(err));
 			goto fail;
 		}
+		priv->irqs[irq++] = err_irq;
+
 		irq_name = devm_kasprintf(dev, GFP_KERNEL, "canfd.ch%d_trx",
 					  ch);
 		if (!irq_name) {
@@ -2014,13 +2031,14 @@ static int rcar_canfd_channel_probe(struct rcar_canfd_global *gpriv, u32 ch,
 			goto fail;
 		}
 		err = devm_request_irq(dev, tx_irq,
-				       rcar_canfd_channel_tx_interrupt, 0,
-				       irq_name, priv);
+				       rcar_canfd_channel_tx_interrupt,
+				       IRQF_NO_AUTOEN, irq_name, priv);
 		if (err) {
 			dev_err(dev, "devm_request_irq Tx %d failed: %pe\n",
 				tx_irq, ERR_PTR(err));
 			goto fail;
 		}
+		priv->irqs[irq++] = tx_irq;
 	}
 
 	if (gpriv->fdmode) {
@@ -2184,6 +2202,7 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 {
 	struct phy *transceivers[RCANFD_NUM_CHANNELS] = { NULL, };
 	const struct rcar_canfd_hw_info *info;
+	int num_global_irqs = 2, irq = 0;
 	struct device *dev = &pdev->dev;
 	void __iomem *addr;
 	struct rcar_canfd_global *gpriv;
@@ -2242,7 +2261,7 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 	}
 
 	/* Global controller context */
-	gpriv = devm_kzalloc_obj(dev, *gpriv);
+	gpriv = devm_kzalloc_flex(dev, *gpriv, irqs, num_global_irqs);
 	if (!gpriv)
 		return -ENOMEM;
 
@@ -2250,6 +2269,7 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 	gpriv->channels_mask = channels_mask;
 	gpriv->fdmode = fdmode;
 	gpriv->info = info;
+	gpriv->num_irqs = num_global_irqs;
 
 	if (of_property_read_bool(dev->of_node, "renesas,fd-only"))
 		gpriv->fd_only_mode = true; /* FD-Only mode for CAN-FD */
@@ -2313,40 +2333,44 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 	/* Request IRQ that's common for both channels */
 	if (info->shared_global_irqs) {
 		err = devm_request_irq(dev, ch_irq,
-				       rcar_canfd_channel_interrupt, 0,
-				       "canfd.ch_int", gpriv);
+				       rcar_canfd_channel_interrupt,
+				       IRQF_NO_AUTOEN, "canfd.ch_int", gpriv);
 		if (err) {
 			dev_err(dev, "devm_request_irq %d failed: %pe\n",
 				ch_irq, ERR_PTR(err));
 			goto fail_dev;
 		}
+		gpriv->irqs[irq++] = ch_irq;
 
 		err = devm_request_irq(dev, g_irq, rcar_canfd_global_interrupt,
-				       0, "canfd.g_int", gpriv);
+				       IRQF_NO_AUTOEN, "canfd.g_int", gpriv);
 		if (err) {
 			dev_err(dev, "devm_request_irq %d failed: %pe\n",
 				g_irq, ERR_PTR(err));
 			goto fail_dev;
 		}
+		gpriv->irqs[irq++] = g_irq;
 	} else {
 		err = devm_request_irq(dev, g_recc_irq,
-				       rcar_canfd_global_receive_fifo_interrupt, 0,
-				       "canfd.g_recc", gpriv);
+				       rcar_canfd_global_receive_fifo_interrupt,
+				       IRQF_NO_AUTOEN, "canfd.g_recc", gpriv);
 
 		if (err) {
 			dev_err(dev, "devm_request_irq %d failed: %pe\n",
 				g_recc_irq, ERR_PTR(err));
 			goto fail_dev;
 		}
+		gpriv->irqs[irq++] = g_recc_irq;
 
 		err = devm_request_irq(dev, g_err_irq,
-				       rcar_canfd_global_err_interrupt, 0,
-				       "canfd.g_err", gpriv);
+				       rcar_canfd_global_err_interrupt,
+				       IRQF_NO_AUTOEN, "canfd.g_err", gpriv);
 		if (err) {
 			dev_err(dev, "devm_request_irq %d failed: %pe\n",
 				g_err_irq, ERR_PTR(err));
 			goto fail_dev;
 		}
+		gpriv->irqs[irq++] = g_err_irq;
 	}
 
 	err = devm_pm_runtime_enable(dev);
@@ -2364,6 +2388,9 @@ static int rcar_canfd_probe(struct platform_device *pdev)
 			goto fail_channel;
 	}
 
+	for (int i = 0; i < gpriv->num_irqs; i++)
+		enable_irq(gpriv->irqs[i]);
+
 	platform_set_drvdata(pdev, gpriv);
 	dev_info(dev, "global operational state (%s clk, %s mode)\n",
 		 gpriv->extclk ? "can_clk" : (info->fcan_pclk ? "fck" : "canfd"),
@@ -2384,6 +2411,9 @@ static void rcar_canfd_remove(struct platform_device *pdev)
 	struct rcar_canfd_global *gpriv = platform_get_drvdata(pdev);
 	u32 ch;
 
+	for (int i = 0; i < gpriv->num_irqs; i++)
+		disable_irq(gpriv->irqs[i]);
+
 	for_each_set_bit(ch, &gpriv->channels_mask, gpriv->info->max_channels) {
 		rcar_canfd_disable_channel_interrupts(gpriv->ch[ch]);
 		rcar_canfd_channel_remove(gpriv, ch);
-- 
2.43.0

