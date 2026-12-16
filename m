Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403868;
	b=V3qE1VBc7uiDRxQ3o0sJZzReqsQ2H8LsUivhH/lWEZuNypbs1m2Qkh5C5tjlkukHntSg
	 R1+FU16ZNdo7me6k+lOvfCInohfOmtrrV/aUviIyhgAVH7wDiXj2oVH/gpH3RCEdclpvN
	 rKWz1T4lPZFHzhsWqqs58CMn87fVbzsuVvST5oqqCy9X2IynYHQsx+5OLrN3zFJMjuGSf
	 ql7VDNjfhj5bBv+tfjmGT5AFxXKiEygePRjL09Iiqmy5QP3Wn3dsIS4nxFdIoR5XcU4Rn
	 YYRh+faw1RqDS3qlkFAePQl5KIw0KaJci2gXVgzlxJ3MZXGSPvtw4wTqLi0r36W24TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D5+kTKUNah+JCbWWTimymGKZf2P66lUDGWYIm6WzcFw=;
	b=05Me1fMMCxKjpEyUOW6RMjvXmieiHeP2vxdk6MiQsrnnrynYrT7bCi/Qm5jTnCjgw+eb
	 lmQSnA+VcR5W650UhEq+H7zGYQ85BKXe5Y9+jPkuFSOjEg9Ux6HMNmI9C2p/5PxTsUSrq
	 iY1+OmOmsZ22GB/AApbZZFFyl+w6zhQKYgR35A2qQxC9Ul87YsYkwiKXdN/HNfwQfzRaM
	 qbNp90iUGChPjF9wQ7/ow8LV6LNCceSDQmIS+sSXJZ0x/wUQA0vgKqGBQSotBHz6pQl8U
	 2MJdtEuZGe+edPx3rXJ0zzc8BbnJ6HN80Q2ktRW8WmFj5ub0yVeMMjQgffVBbCQFhGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OnVc7qPG;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBBD606A32F
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 06:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBBD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OnVc7qPG
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso810675a91.3
        for <linux-hardening@vger.kernel.org>; Tue, 15 Dec 2026 22:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403867; x=1798008667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D5+kTKUNah+JCbWWTimymGKZf2P66lUDGWYIm6WzcFw=;
        b=OnVc7qPGopz9lzVZSEhFzc5UGmBD+MRzwANUV1v9iQNSDKdQUBBS4nEWkotdtusfPy
         wvoYM47tzvc1B/32yz+Rcmwt2EzmvkXvc8gGr/S+c68zycJzphRXm/tZpdontYd1tA02
         I7cUMZDpFRfnEx7OjQoq0Ikvdddf8ATzBqtgs4VrAEe49tiFY64nYlppXc7VWIF0BHlr
         3vnSHWw9uIympmJHLwq+W1XDKYruYZI6gmJuYVsyLeexgbpaL5vWG7POCq3TUU4bL6aD
         zLajpnwYeDZ5EhpPx7GPRwC+WhRI+wz5ZD3p16r36ijYrtKWLyOYtA6tTia3JI2Awwgm
         YwvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403867; x=1798008667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D5+kTKUNah+JCbWWTimymGKZf2P66lUDGWYIm6WzcFw=;
        b=mTAQ+7z/CIF+PZcBp/0Gj/Vag2Jzqxm2GT56wQzm7ajDD4vODBm3bwHvUOJ6hxuKxB
         mDHRcg4A2ExR5iqTDEeIm1CIY+GYqwxuBPFofCMiMYcZYqs5SWDb65iAN+pQ89hCDk5F
         DOftLRSRPq2GaFYihBGlsXXxxv+C2yZZISdrawqiriF4ufGyzQRijTmson7pzypK2vf5
         UmLVoNronie/VM/hxj8cPc4pZUS/sveJ4KTp5mXoSo1yQby3ys3btuRjQuu8Q4c/Czrr
         bE0ffa50paZFs+UbcMD5/DQ3RBn1/ZFPVqYAABMhLgYlgFRb///e++l8t3Jp6FsjSlyf
         96zA==
X-Forwarded-Encrypted: i=1; AL+hErHw8m6b3khXovEop2BzykmWtB25+L5TjTspx5V27c8EQWjSLJR4IfpFzpTxQRezID36ZaE5Ag93Ykbb1oPcKVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFANwtWFyelIjiMoAgzCYXW3oqR1rm4xcwJDIksJC0yT7h2naYK
	X7At8NGWpgcVO4ObamSyQg9yPf08FUt+US90UWbvrmc55GBSDZvieIZ/
X-Gm-Gg: AZFdTZcmuLDmg/aNljx2PS1hxzmgvFnJzpQoZC09uV3LRpbLZzn8OeagIeIffwy/0uU
	RGB66OIz7gfIwnSyROrEd/WE4doFSbkRQa89llnaPgYU7fwUAXxWXQUxLip0UgvJSnfbeeJspzz
	/Q/hvgZolaOCe6vJZ/wJ4WgotIFSsp0QurdIsSHBBUk1TzwlnsDtWkJ0SVWdj3qQas3hQbG8rSg
	AWQPPqGG33tGgZyogRCworPPNEhemx34XK8C9TQSboHF+vqTqJFcbjNm98GGMyW9jlN0qCHGpyi
	ce+z9eikoaoCAdEZLYarpJiJkFLpCbVEeXr2tnBa5UIaWTmTAlWE5z9hVAzmJqBCRn0ebF9cYD3
	F68Haw+AOX0H6w7bG44NnT9DtOcYvahhkvT22DOyzvygMd92AMB/G8pMm9zyn93gijt5bM+msNM
	lNwcFKzAPF+G4VY2FsW+ceNl8vv1mpqKOhx2pATRv3V6KyjBfZLWUYkG2Qwluko/7piQRJ7WoIz
	/GN+qDMqEnukQz7vR2jhX8dIAXtfSDZyVq5OvxgYKRArfd+BZm1tEIV8Sj6PfFmK6PXHTv7299y
	2mNmV0jfaLnUXDJdOq6YhXao90OFB7uQJ4JEh64OMGqzPm7GMBgvYqo0cw5IKnJrl6wEhwddAZh
	4CvnwrfqHYyZq1vc1iNs/IAgXxMkDi9f4NcinimBon6jfg4WefIWAsaufQQ==
X-Received: by 2002:a17:90b:390e:b0:3b8:7384:e2c9 with SMTP id 98e67ed59e1d1-3b9461864a5mr1713316a91.54.1797403866487;
        Tue, 15 Dec 2026 22:51:06 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm33339885ad.45.2026.12.15.22.51.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:51:06 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Markus.Elfring@web.de
Cc: Shan-Chun Hung <shanchun1218@gmail.com>
Subject: [PATCH v6 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Wed, 16 Dec 2026 14:50:49 +0800
Message-Id: <20261216065049.2006988-3-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216065049.2006988-1-shanchun1218@gmail.com>
References: <20261216065049.2006988-1-shanchun1218@gmail.com>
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

Add a driver for the PDMA controller found in the Nuvoton MA35D1 SoC.
It supports up to 10 channels with memory-to-memory, slave scatter-gather
and cyclic transfers.

Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
---
 drivers/dma/Kconfig       |  12 +
 drivers/dma/Makefile      |   1 +
 drivers/dma/ma35d1-pdma.c | 659 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 672 insertions(+)
 create mode 100644 drivers/dma/ma35d1-pdma.c

diff --git a/drivers/dma/Kconfig b/drivers/dma/Kconfig
index 01f96a8257e5..3d4d09e459f1 100644
--- a/drivers/dma/Kconfig
+++ b/drivers/dma/Kconfig
@@ -404,6 +404,18 @@ config LPC32XX_DMAMUX
 	  Support for PL080 multiplexed DMA request lines on
 	  LPC32XX platrofm.
 
+config MA35D1_PDMA
+	tristate "Nuvoton MA35D1 PDMA Engine"
+	depends on ARCH_MA35 || COMPILE_TEST
+	select DMA_ENGINE
+	select DMA_VIRTUAL_CHANNELS
+	help
+	  Support the Nuvoton MA35D1 PDMA engine. This engine is integrated
+	  into Nuvoton MA35D1 chips. This DMA controller can transfer data
+	  from memory to memory, memory to peripheral and peripheral to memory.
+	  If you have a board based on such a SoC and wish to use DMA, say Y
+	  or M here.
+
 config MCF_EDMA
 	tristate "Freescale eDMA engine support, ColdFire mcf5441x SoCs"
 	depends on M5441x || (COMPILE_TEST && FSL_EDMA=n)
diff --git a/drivers/dma/Makefile b/drivers/dma/Makefile
index f62d12b08e15..dd99f7d12d4d 100644
--- a/drivers/dma/Makefile
+++ b/drivers/dma/Makefile
@@ -52,6 +52,7 @@ obj-y += idxd/
 obj-$(CONFIG_K3_DMA) += k3dma.o
 obj-$(CONFIG_LPC18XX_DMAMUX) += lpc18xx-dmamux.o
 obj-$(CONFIG_LPC32XX_DMAMUX) += lpc32xx-dmamux.o
+obj-$(CONFIG_MA35D1_PDMA) += ma35d1-pdma.o
 obj-$(CONFIG_MILBEAUT_HDMAC) += milbeaut-hdmac.o
 obj-$(CONFIG_MILBEAUT_XDMAC) += milbeaut-xdmac.o
 obj-$(CONFIG_MMP_PDMA) += mmp_pdma.o
diff --git a/drivers/dma/ma35d1-pdma.c b/drivers/dma/ma35d1-pdma.c
new file mode 100644
index 000000000000..ffe6b55a9f2e
--- /dev/null
+++ b/drivers/dma/ma35d1-pdma.c
@@ -0,0 +1,659 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Nuvoton MA35D1 PDMA controller driver
+ *
+ * Copyright (C) 2026 Nuvoton Technology Corp.
+ *
+ * Author: Shan-Chun Hung <shanchun1218@gmail.com>
+ */
+
+#include <linux/bitfield.h>
+#include <linux/clk.h>
+#include <linux/device.h>
+#include <linux/dma-mapping.h>
+#include <linux/dmaengine.h>
+#include <linux/dmapool.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/list.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_dma.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/types.h>
+
+#include "virt-dma.h"
+
+enum ma35d1_pdma_chan_reg {
+	PDMA_DSCT_CTL	= 0x000,
+	PDMA_DSCT_SA	= 0x004,
+	PDMA_DSCT_DA	= 0x008,
+	PDMA_DSCT_NEXT	= 0x00c,
+};
+
+enum ma35d1_pdma_global_reg {
+	PDMA_CHCTL	= 0x400,
+	PDMA_SWREQ	= 0x408,
+	PDMA_INTEN	= 0x418,
+	PDMA_ABTSTS	= 0x420,
+	PDMA_TDSTS	= 0x424,
+	PDMA_CHRST	= 0x460,
+	PDMA_REQSEL	= 0x480,
+};
+
+/* Bitfields in PDMA registers */
+#define PDMA_OP_BASIC		BIT(0)
+#define PDMA_OP_SCATTER		BIT(1)
+#define PDMA_OP_MSK		GENMASK(1, 0)
+#define PDMA_TXTYPE		BIT(2)
+#define PDMA_TBINTDIS		BIT(7)
+#define PDMA_SAFIX		GENMASK(9, 8)
+#define PDMA_DAFIX		GENMASK(11, 10)
+
+#define PDMA_MAX_CHANS		10
+#define PDMA_MAX_CHAN_BEATS	(U16_MAX + 1)
+
+#define PDMA_WIDTH(w)		FIELD_PREP(GENMASK(13, 12), (w) >> 1)
+#define PDMA_TXCNT(cnt)		FIELD_PREP(GENMASK(31, 16), (cnt) - 1)
+#define PDMA_CH_OFFSET(ch)	((ch) * 0x10)
+
+#define PDMA_SLAVE_BUSWIDTHS	(BIT(DMA_SLAVE_BUSWIDTH_1_BYTE)  | \
+				 BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) | \
+				 BIT(DMA_SLAVE_BUSWIDTH_4_BYTES))
+
+struct ma35d1_sg {
+	u32 ctl;
+	u32 src;
+	u32 dst;
+	u32 next;
+};
+
+struct ma35d1_sg_node {
+	struct ma35d1_sg *hw;
+	dma_addr_t dma;
+};
+
+struct ma35d1_desc {
+	struct ma35d1_chan *ch;
+	bool cyclic;
+	struct virt_dma_desc vd;
+	u32 sg_len;
+	struct ma35d1_sg_node sg[] __counted_by(sg_len);
+};
+
+struct ma35d1_chan {
+	struct device *dev;
+	struct ma35d1_pdmadev *pdmadev;
+	struct virt_dma_chan vc;
+	void __iomem *base;
+	int id;
+	struct ma35d1_desc *desc;
+	struct dma_slave_config cfg;
+	/* second #dma-cells argument from devicetree */
+	u32 request;
+};
+
+struct ma35d1_pdmadev {
+	struct dma_device ddev;
+	/* protects read-modify-write of shared controller registers */
+	spinlock_t reg_lock;
+	/* serializes a whole IRQ pass against terminate_all */
+	spinlock_t irq_lock;
+	int irq;
+	struct dma_pool *pool;
+	struct ma35d1_chan channels[PDMA_MAX_CHANS];
+};
+
+static inline struct ma35d1_chan *to_ma35d1_pdma_chan(struct dma_chan *c)
+{
+	return container_of(c, struct ma35d1_chan, vc.chan);
+}
+
+static inline struct ma35d1_desc *to_ma35d1_pdma_desc(struct virt_dma_desc *vd)
+{
+	return container_of(vd, struct ma35d1_desc, vd);
+}
+
+static inline void ma35d1_pdma_reg_set(struct ma35d1_chan *ch, u32 offset, u32 mask)
+{
+	writel(readl(ch->base + offset) | mask, ch->base + offset);
+}
+
+static inline void ma35d1_pdma_reg_clear(struct ma35d1_chan *ch, u32 offset, u32 mask)
+{
+	writel(readl(ch->base + offset) & ~mask, ch->base + offset);
+}
+
+static void ma35d1_pdma_desc_free(struct virt_dma_desc *vd)
+{
+	struct ma35d1_desc *d = to_ma35d1_pdma_desc(vd);
+
+	for (u32 i = 0; i < d->sg_len; i++) {
+		if (d->sg[i].hw)
+			dma_pool_free(d->ch->pdmadev->pool, d->sg[i].hw, d->sg[i].dma);
+	}
+	kfree(d);
+}
+
+static int ma35d1_terminate_all(struct dma_chan *chan)
+{
+	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
+	LIST_HEAD(head);
+
+	guard(spinlock_irqsave)(&ch->pdmadev->irq_lock);
+	guard(spinlock_irqsave)(&ch->vc.lock);
+
+	scoped_guard(spinlock_irqsave, &ch->pdmadev->reg_lock) {
+		ma35d1_pdma_reg_clear(ch, PDMA_CHCTL, BIT(ch->id));
+		ma35d1_pdma_reg_clear(ch, PDMA_INTEN, BIT(ch->id));
+	}
+
+	writel(BIT(ch->id), ch->base + PDMA_TDSTS);
+	writel(BIT(ch->id), ch->base + PDMA_ABTSTS);
+
+	if (ch->desc) {
+		vchan_terminate_vdesc(&ch->desc->vd);
+		ch->desc = NULL;
+	}
+
+	vchan_get_all_descriptors(&ch->vc, &head);
+	list_splice_tail(&head, &ch->vc.desc_terminated);
+
+	return 0;
+}
+
+static void ma35d1_synchronize(struct dma_chan *chan)
+{
+	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
+
+	synchronize_irq(ch->pdmadev->irq);
+	vchan_synchronize(&ch->vc);
+}
+
+static void ma35d1_pdma_setup_channel(struct ma35d1_chan *ch)
+{
+	u32 offset, shift;
+
+	guard(spinlock_irqsave)(&ch->pdmadev->reg_lock);
+
+	if ((readl(ch->base + PDMA_CH_OFFSET(ch->id)) & GENMASK(1, 0)) != 0) {
+		u32 reg = readl(ch->base + PDMA_CHCTL);
+
+		writel(0, ch->base + PDMA_CH_OFFSET(ch->id));
+
+		/* Setting the channel bit in PDMA_CHCTL below clears the reset bit. */
+		ma35d1_pdma_reg_set(ch, PDMA_CHRST, BIT(ch->id));
+		writel(reg | BIT(ch->id), ch->base + PDMA_CHCTL);
+	} else {
+		writel(0, ch->base + PDMA_CH_OFFSET(ch->id));
+		ma35d1_pdma_reg_set(ch, PDMA_CHCTL, BIT(ch->id));
+	}
+
+	writel(BIT(ch->id), ch->base + PDMA_TDSTS);
+	writel(BIT(ch->id), ch->base + PDMA_ABTSTS);
+	ma35d1_pdma_reg_set(ch, PDMA_INTEN, BIT(ch->id));
+
+	offset = PDMA_REQSEL + (ch->id & ~GENMASK(1, 0));
+	shift = (ch->id & GENMASK(1, 0)) * 8;
+	ma35d1_pdma_reg_clear(ch, offset, GENMASK(7, 0) << shift);
+	ma35d1_pdma_reg_set(ch, offset, ch->request << shift);
+}
+
+static int ma35d1_slave_config(struct dma_chan *chan, struct dma_slave_config *cfg)
+{
+	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
+
+	/* A width may be left unset when only one direction is used. */
+	if ((cfg->src_addr_width && !(BIT(cfg->src_addr_width) & PDMA_SLAVE_BUSWIDTHS)) ||
+	    (cfg->dst_addr_width && !(BIT(cfg->dst_addr_width) & PDMA_SLAVE_BUSWIDTHS))) {
+		dev_err(ch->dev, "invalid DMA width\n");
+		return -EINVAL;
+	}
+
+	memcpy(&ch->cfg, cfg, sizeof(*cfg));
+
+	return 0;
+}
+
+static struct ma35d1_desc *ma35d1_desc_alloc(struct ma35d1_chan *ch, u32 sg_len)
+{
+	struct ma35d1_desc *d;
+
+	d = kzalloc_flex(*d, sg, sg_len, GFP_NOWAIT);
+	if (!d)
+		return NULL;
+
+	d->ch = ch;
+	d->sg_len = sg_len;
+
+	for (int i = 0; i < sg_len; i++) {
+		d->sg[i].hw = dma_pool_zalloc(ch->pdmadev->pool, GFP_NOWAIT, &d->sg[i].dma);
+		if (!d->sg[i].hw) {
+			ma35d1_pdma_desc_free(&d->vd);
+			return NULL;
+		}
+
+		if (i)
+			d->sg[i - 1].hw->next = d->sg[i].dma;
+	}
+
+	/* Cyclic transfers loop back to the first entry; others ignore it. */
+	d->sg[sg_len - 1].hw->next = d->sg[0].dma;
+
+	return d;
+}
+
+static struct dma_async_tx_descriptor *
+ma35d1_prep_dma_memcpy(struct dma_chan *chan, dma_addr_t dst, dma_addr_t src,
+		       size_t len, unsigned long tx_flags)
+{
+	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
+	u32 sg_len, width = 1;
+	struct ma35d1_desc *d;
+	size_t max_chunk;
+
+	if (ch->request != 0) {
+		dev_err(ch->dev, "%s: channel is bound to a peripheral request\n", __func__);
+		return NULL;
+	}
+
+	/* Use 32-bit transfers when possible for higher throughput. */
+	if (IS_ALIGNED(src, 4) && IS_ALIGNED(dst, 4) && IS_ALIGNED(len, 4))
+		width = 4;
+
+	max_chunk = (size_t)PDMA_MAX_CHAN_BEATS * width;
+
+	sg_len = DIV_ROUND_UP_ULL(len, max_chunk);
+	d = ma35d1_desc_alloc(ch, sg_len);
+	if (!d)
+		return NULL;
+
+	for (int i = 0; i < sg_len; i++) {
+		struct ma35d1_sg *hw = d->sg[i].hw;
+		size_t tlen = min(len, max_chunk);
+
+		hw->src = src;
+		hw->dst = dst;
+		hw->ctl = PDMA_WIDTH(width) | PDMA_TXCNT(tlen / width) | PDMA_TBINTDIS |
+			  PDMA_OP_SCATTER;
+		src += tlen;
+		dst += tlen;
+		len -= tlen;
+	}
+	d->sg[sg_len - 1].hw->ctl &= ~(PDMA_OP_MSK | PDMA_TBINTDIS);
+	d->sg[sg_len - 1].hw->ctl |= PDMA_OP_BASIC;
+
+	return vchan_tx_prep(&ch->vc, &d->vd, tx_flags);
+}
+
+static struct dma_async_tx_descriptor *
+ma35d1_prep_slave_sg(struct dma_chan *chan, struct scatterlist *sgl,
+		     u32 sg_len, enum dma_transfer_direction dir,
+		     unsigned long tx_flags, void *context)
+{
+	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
+	struct scatterlist *sgent;
+	struct ma35d1_desc *d;
+	int i, width;
+
+	if (dir == DMA_MEM_TO_DEV)
+		width = ch->cfg.dst_addr_width;
+	else
+		width = ch->cfg.src_addr_width;
+
+	if (!width) {
+		dev_err(ch->dev, "DMA width is not configured\n");
+		return NULL;
+	}
+
+	for_each_sg(sgl, sgent, sg_len, i) {
+		unsigned int len = sg_dma_len(sgent);
+
+		if (!len || len % width || len / width > PDMA_MAX_CHAN_BEATS) {
+			dev_err(ch->dev, "invalid SG segment length %u\n", len);
+			return NULL;
+		}
+
+		if (!IS_ALIGNED(sg_dma_address(sgent), width)) {
+			dev_err(ch->dev, "SG address not aligned to DMA width\n");
+			return NULL;
+		}
+	}
+
+	d = ma35d1_desc_alloc(ch, sg_len);
+	if (!d)
+		return NULL;
+
+	for_each_sg(sgl, sgent, sg_len, i) {
+		struct ma35d1_sg *hw = d->sg[i].hw;
+
+		if (dir == DMA_MEM_TO_DEV) {
+			hw->ctl = PDMA_WIDTH(width) | PDMA_DAFIX;
+			hw->src = sg_dma_address(sgent);
+			hw->dst = ch->cfg.dst_addr;
+		} else {
+			hw->ctl = PDMA_WIDTH(width) | PDMA_SAFIX;
+			hw->src = ch->cfg.src_addr;
+			hw->dst = sg_dma_address(sgent);
+		}
+		hw->ctl |= PDMA_TXCNT(sg_dma_len(sgent) / width) | PDMA_TBINTDIS |
+			   PDMA_TXTYPE | PDMA_OP_SCATTER;
+	}
+
+	d->sg[sg_len - 1].hw->ctl &= ~(PDMA_OP_MSK | PDMA_TBINTDIS);
+	d->sg[sg_len - 1].hw->ctl |= PDMA_OP_BASIC;
+
+	return vchan_tx_prep(&ch->vc, &d->vd, tx_flags);
+}
+
+static struct dma_async_tx_descriptor *
+ma35d1_prep_dma_cyclic(struct dma_chan *chan, dma_addr_t dma_addr, size_t buf_len,
+		       size_t period_len, enum dma_transfer_direction dir,
+		       unsigned long flags)
+{
+	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
+	struct ma35d1_desc *d;
+	int sg_len, width;
+
+	if (dir == DMA_MEM_TO_DEV)
+		width = ch->cfg.dst_addr_width;
+	else
+		width = ch->cfg.src_addr_width;
+
+	if (!width) {
+		dev_err(ch->dev, "DMA width is not configured\n");
+		return NULL;
+	}
+
+	if (!IS_ALIGNED(dma_addr, width)) {
+		dev_err(ch->dev, "Buffer address not aligned to DMA width\n");
+		return NULL;
+	}
+
+	sg_len = buf_len / period_len;
+	d = ma35d1_desc_alloc(ch, sg_len);
+	if (!d)
+		return NULL;
+
+	d->cyclic = true;
+
+	/* Split the buffer into period size chunks. */
+	for (size_t offset = 0, i = 0; offset < buf_len; offset += period_len, i++) {
+		struct ma35d1_sg *hw = d->sg[i].hw;
+
+		if (dir == DMA_MEM_TO_DEV) {
+			hw->ctl = PDMA_WIDTH(width) | PDMA_TXCNT(period_len / width) |
+				  PDMA_DAFIX;
+			hw->src = dma_addr + offset;
+			hw->dst = ch->cfg.dst_addr;
+		} else {
+			hw->ctl = PDMA_WIDTH(width) | PDMA_TXCNT(period_len / width) |
+				  PDMA_SAFIX;
+			hw->src = ch->cfg.src_addr;
+			hw->dst = dma_addr + offset;
+		}
+		hw->ctl |= PDMA_TXTYPE | PDMA_OP_SCATTER;
+	}
+
+	return vchan_tx_prep(&ch->vc, &d->vd, flags);
+}
+
+static struct dma_chan *ma35d1_of_xlate(struct of_phandle_args *dma_spec, struct of_dma *of)
+{
+	struct ma35d1_pdmadev *pdmadev = of->of_dma_data;
+	unsigned int chan_id, reqsel;
+	struct dma_chan *chan;
+
+	if (dma_spec->args_count != 2)
+		return NULL;
+
+	chan_id = dma_spec->args[0];
+	reqsel = dma_spec->args[1];
+	if (chan_id >= PDMA_MAX_CHANS || reqsel > GENMASK(7, 0))
+		return NULL;
+
+	chan = dma_get_slave_channel(&pdmadev->channels[chan_id].vc.chan);
+	if (chan)
+		pdmadev->channels[chan_id].request = reqsel;
+
+	return chan;
+}
+
+static void ma35d1_free_chan_resources(struct dma_chan *chan)
+{
+	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
+
+	ma35d1_terminate_all(chan);
+	ma35d1_synchronize(chan);
+	vchan_free_chan_resources(&ch->vc);
+	ch->request = 0;
+	memset(&ch->cfg, 0, sizeof(ch->cfg));
+}
+
+static void ma35d1_pdma_start(struct ma35d1_chan *ch)
+{
+	struct ma35d1_desc *d = ch->desc;
+
+	if (d->sg_len == 1 && !d->cyclic) {
+		writel(d->sg[0].hw->src, ch->base + PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_SA);
+		writel(d->sg[0].hw->dst, ch->base + PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_DA);
+		writel(d->sg[0].hw->ctl, ch->base + PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_CTL);
+	} else {
+		writel(d->sg[0].dma, ch->base + PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_NEXT);
+		ma35d1_pdma_reg_clear(ch, PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_CTL, PDMA_OP_MSK);
+		ma35d1_pdma_reg_set(ch, PDMA_CH_OFFSET(ch->id) + PDMA_DSCT_CTL, PDMA_OP_SCATTER);
+	}
+
+	/* Memory-to-memory has no peripheral request, so trigger it by software. */
+	if (ch->request == 0)
+		writel(BIT(ch->id), ch->base + PDMA_SWREQ);
+}
+
+static void ma35d1_pdma_start_desc(struct dma_chan *chan)
+{
+	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
+	struct virt_dma_desc *vd;
+
+	vd = vchan_next_desc(&ch->vc);
+	if (!vd) {
+		ch->desc = NULL;
+		return;
+	}
+
+	list_del(&vd->node);
+	ch->desc = to_ma35d1_pdma_desc(vd);
+	ma35d1_pdma_setup_channel(ch);
+	ma35d1_pdma_start(ch);
+}
+
+static void ma35d1_issue_pending(struct dma_chan *chan)
+{
+	struct ma35d1_chan *ch = to_ma35d1_pdma_chan(chan);
+
+	guard(spinlock_irqsave)(&ch->pdmadev->irq_lock);
+	guard(spinlock_irqsave)(&ch->vc.lock);
+
+	if (vchan_issue_pending(&ch->vc) && !ch->desc)
+		ma35d1_pdma_start_desc(chan);
+}
+
+static void ma35d1_pdma_complete(struct ma35d1_chan *ch)
+{
+	if (!ch->desc)
+		return;
+
+	vchan_cookie_complete(&ch->desc->vd);
+	ma35d1_pdma_start_desc(&ch->vc.chan);
+}
+
+static irqreturn_t ma35d1_pdma_interrupt(int irq, void *devid)
+{
+	struct ma35d1_pdmadev *pdmadev = devid;
+	unsigned long pending, done, abort;
+	int i;
+
+	guard(spinlock_irqsave)(&pdmadev->irq_lock);
+
+	done = readl(pdmadev->channels[0].base + PDMA_TDSTS);
+	abort = readl(pdmadev->channels[0].base + PDMA_ABTSTS);
+	writel(done, pdmadev->channels[0].base + PDMA_TDSTS);
+	writel(abort, pdmadev->channels[0].base + PDMA_ABTSTS);
+
+	pending = done | abort;
+	if (!pending)
+		return IRQ_NONE;
+
+	for_each_set_bit(i, &pending, PDMA_MAX_CHANS) {
+		struct ma35d1_chan *ch = &pdmadev->channels[i];
+
+		guard(spinlock_irqsave)(&ch->vc.lock);
+
+		if (!ch->desc)
+			continue;
+
+		if (test_bit(i, &abort) && ch->desc->cyclic) {
+			scoped_guard(spinlock, &pdmadev->reg_lock) {
+				ma35d1_pdma_reg_clear(ch, PDMA_CHCTL, BIT(i));
+				ma35d1_pdma_reg_clear(ch, PDMA_INTEN, BIT(i));
+			}
+			vchan_terminate_vdesc(&ch->desc->vd);
+			ch->desc = NULL;
+		} else if (test_bit(i, &abort)) {
+			ch->desc->vd.tx_result.result = DMA_TRANS_ABORTED;
+			ma35d1_pdma_complete(ch);
+		} else if (ch->desc->cyclic) {
+			vchan_cyclic_callback(&ch->desc->vd);
+		} else {
+			ma35d1_pdma_complete(ch);
+		}
+	}
+
+	return IRQ_HANDLED;
+}
+
+static void ma35d1_pdma_shutdown(void *data)
+{
+	struct ma35d1_pdmadev *pdmadev = data;
+	void __iomem *base = pdmadev->channels[0].base;
+
+	writel(0, base + PDMA_CHCTL);
+	writel(0, base + PDMA_INTEN);
+
+	for (int i = 0; i < PDMA_MAX_CHANS; i++)
+		tasklet_kill(&pdmadev->channels[i].vc.task);
+}
+
+static int ma35d1_pdma_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct device_node *node = dev->of_node;
+	struct ma35d1_pdmadev *pdmadev;
+	struct reset_control *rst;
+	void __iomem *reg_base;
+	struct clk *pdma_clk;
+	int ret;
+
+	pdma_clk = devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(pdma_clk))
+		return dev_err_probe(dev, PTR_ERR(pdma_clk), "Failed to get clk\n");
+
+	rst = devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst), "Failed to get reset\n");
+
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(32));
+	if (ret)
+		return ret;
+
+	pdmadev = devm_kzalloc_obj(dev, *pdmadev);
+	if (!pdmadev)
+		return -ENOMEM;
+
+	pdmadev->irq = platform_get_irq(pdev, 0);
+	if (pdmadev->irq < 0)
+		return pdmadev->irq;
+
+	reg_base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(reg_base))
+		return dev_err_probe(dev, PTR_ERR(reg_base),
+				     "Failed to map pdma global registers\n");
+
+	dma_cap_zero(pdmadev->ddev.cap_mask);
+	dma_cap_set(DMA_SLAVE, pdmadev->ddev.cap_mask);
+	dma_cap_set(DMA_PRIVATE, pdmadev->ddev.cap_mask);
+	dma_cap_set(DMA_MEMCPY, pdmadev->ddev.cap_mask);
+	dma_cap_set(DMA_CYCLIC, pdmadev->ddev.cap_mask);
+
+	pdmadev->ddev.dev = dev;
+	pdmadev->ddev.copy_align = DMAENGINE_ALIGN_1_BYTE;
+	pdmadev->ddev.src_addr_widths = PDMA_SLAVE_BUSWIDTHS;
+	pdmadev->ddev.dst_addr_widths = PDMA_SLAVE_BUSWIDTHS;
+	pdmadev->ddev.directions = BIT(DMA_MEM_TO_DEV) | BIT(DMA_DEV_TO_MEM) | BIT(DMA_MEM_TO_MEM);
+	pdmadev->ddev.device_prep_dma_memcpy = ma35d1_prep_dma_memcpy;
+	pdmadev->ddev.device_prep_slave_sg = ma35d1_prep_slave_sg;
+	pdmadev->ddev.device_prep_dma_cyclic = ma35d1_prep_dma_cyclic;
+	pdmadev->ddev.device_free_chan_resources = ma35d1_free_chan_resources;
+	pdmadev->ddev.device_issue_pending = ma35d1_issue_pending;
+	pdmadev->ddev.device_tx_status = dma_cookie_status;
+	pdmadev->ddev.device_config = ma35d1_slave_config;
+	pdmadev->ddev.device_terminate_all = ma35d1_terminate_all;
+	pdmadev->ddev.device_synchronize = ma35d1_synchronize;
+
+	spin_lock_init(&pdmadev->reg_lock);
+	spin_lock_init(&pdmadev->irq_lock);
+	INIT_LIST_HEAD(&pdmadev->ddev.channels);
+	for (int i = 0; i < PDMA_MAX_CHANS; i++) {
+		struct ma35d1_chan *ch = &pdmadev->channels[i];
+
+		ch->dev = dev;
+		ch->pdmadev = pdmadev;
+		ch->id = i;
+		ch->base = reg_base;
+		ch->vc.desc_free = ma35d1_pdma_desc_free;
+		vchan_init(&ch->vc, &pdmadev->ddev);
+	}
+
+	pdmadev->pool = dmam_pool_create(dev_name(dev), dev, sizeof(struct ma35d1_sg), 4, 0);
+	if (!pdmadev->pool)
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(dev, ma35d1_pdma_shutdown, pdmadev);
+	if (ret)
+		return ret;
+
+	ret = dmaenginem_async_device_register(&pdmadev->ddev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to register DMA device\n");
+
+	ret = devm_request_irq(dev, pdmadev->irq, ma35d1_pdma_interrupt, 0, pdev->name, pdmadev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to request IRQ\n");
+
+	ret = devm_of_dma_controller_register(dev, node, ma35d1_of_xlate, pdmadev);
+	if (ret)
+		return dev_err_probe(dev, ret, "of_dma_controller_register failed\n");
+
+	return 0;
+}
+
+static const struct of_device_id ma35d1_pdma_match[] = {
+	{ .compatible = "nuvoton,ma35d1-pdma" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, ma35d1_pdma_match);
+
+static struct platform_driver ma35d1_pdma_driver = {
+	.probe = ma35d1_pdma_probe,
+	.driver = {
+		.name = "ma35d1-pdma",
+		.of_match_table = ma35d1_pdma_match,
+	},
+};
+module_platform_driver(ma35d1_pdma_driver);
+
+MODULE_DESCRIPTION("PDMA controller driver for Nuvoton MA35D1");
+MODULE_AUTHOR("Shan-Chun Hung <shanchun1218@gmail.com>");
+MODULE_LICENSE("GPL");
-- 
2.25.1

