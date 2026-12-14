Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249549;
	b=YJqdlP7nRexPmDRwE3Q1mKBYnS8DMH8nP4lRMwl7jW/DBX6TvehR1NJhayUPP3GZSM3p
	 KgHRXMKkvlkXHwZ6fKciCYqfXDoqeglDSEvuBExm+fl0m0GhOTPHntq+oUtvR8y6L+y0r
	 HDFc2vuXm9nCGqAlhlO6XVPJQy+pYBpwy2XWwaTIIhl2dYctAo+izpMulzV/b0/fQ6CCa
	 dUYsf2NPT1bgvrDjYbL34xyBYuq9CsdLJw1LWKN+xpvkZBJ+FLURYfV0WeYkzD92ifM1s
	 3TrRwB5vyEmZ7RTqO7P6aDDCP9t3LkwrcJKXu+623QnVUEz4vpOdv0epI8zRu21yuAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249549;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kwZxBVgFeCKmPriMQDJvercigdr//X6gjSyi0UlVJnU=;
	b=CDXUBj/g5tuodGPtezQelX9QQoUt/88L45niFT1eO723gVnXYFhtii0uVWDsHCVtSIwr
	 245+D3EtEqYTWp145gXKkNQ3iB22YQ9shP5AEiMkf53J48BtUfhrWua8h8KmdFvTpf6jO
	 6diq6jcPfIK53Iiry6VdE6atKaqf6cb8uRvWe7IQ1DBHs+5DvJoUlZYh8LRkDYJBjQPSG
	 andYY1NsMINwJsvePmxdps09FM/Mn1jIwvgxU5TiQn5q9Bp8m/IV3YkzQvM4BLEEB/0Eh
	 jkqq2ouAkENNEH4Ao00gO1ex4nJN8biRq3AmjWPu8A3yyAkZguhvsNOpGPDgBYFCvtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oKhJWqJX;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F22A606A327;
	Mon, 14 Dec 2026 11:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F22A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oKhJWqJX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797249547;
	bh=mFA+F7G7zaSrzurFR52P5paM2RVtqlVgqtVgmGTfzJM=;
	h=From:To:Cc:Subject:Date:From;
	b=oKhJWqJXQn510SXJhLom61S9YlofwJzDHZRs1ABiCHXspDSuEbkgTyRiWbaVQfGw9
	 lWqMkwZSggvauoj9D+bXmcdQBTZbdMfVuCyqeQhkLQDaQn2jefaULRZRVuydaL75fp
	 CsPQGBxYROf0dolWC96+HtvPncn6/Db+vhoNAtcG93Nxd9Vp87nQiRFZ6dpkipkdPF
	 uS8K6+bC2CWt7867trg97TkqaGENGOHByPRZqB5uW+c5TxLdYRzmOIh00bWcMUrVQk
	 g9C7Ze5dl/CirsuZRSV4v0G1Ff1Bx/rSq40+PWjrndyOxTvcrAwMm3tz/T6sVnuxYE
	 ab/3C5HWI+VLA==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A954C17E034E;
	Mon, 14 Dec 2026 12:59:06 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: tglx@kernel.org
Cc: radu@rendec.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	kernel@collabora.com
Subject: [PATCH v2 0/2] Introduce MediaTek VDisp Interrupt Crossbar driver
Date: Mon, 14 Dec 2026 12:59:00 +0100
Message-ID: <20261214115902.1974147-1-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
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

Changes in v2:
 - Fixed structure members code style (tabs)
 - Clarified description of return value of irq_mtk_vdisp_find_free_slot()
 - Remvoed spinlocks from domain_alloc, domain_free
 - Added check for nr_irqs != 1 in domain_alloc, domain_free
 - Rewritten irq_mtk_vdisp_resume function
 - Migrated to devm_irq_domain_instantiate()
   - Now uses irq_domain_info's .init(), .exit() functions to register
     and unregister syscore ops
   - Moved interrupt selection registers zeroing and crossbar start
     at domain init time
   - Added disablement of crossbar at domain exit time
 - Migrated to be a module_platform_driver
 - Removed static irq_mtk_disp pointer as not needed anymore (and should
   never been there in the first place anyway)


This adds support for the Interrupt Crossbar IP found in the multimedia
portion of newer MediaTek SoCs, like the MT8196 Kompanio Ultra 910,
MT6991 Dimensity 9400, MT8894 Genio Pro 5100 (as having exactly the
same crossbar IP), and MT6993 Dimensity 9500 (which should have the
same IP, but can't verify as I don't have this hardware, so this is
effectively left out of the advertised support, but still saying it
here for anyone potentially interested in that).

This crossbar is mainly used for routing interrupts from the Display
Controller, but also supports some IRQs for the Media Data Path 3 IP
and potentially others (especially on future SoCs).

The vdisp interrupt crossbar driver (and binding, as in, was used in
a real and practically final devicetree) was tested on the MT8196/8894
SoC, on an Acer Chromebook Plus Spin 514, and also on a MediaTek Genio
Pro 5100 board.

AngeloGioacchino Del Regno (2):
  dt-bindings: interrupt-controller: Add MediaTek VDisp IRQ Crossbar
  irqchip: Add support for the MediaTek VDisp Interrupt Crossbar

 .../mediatek,mt8196-vdisp-irq.yaml            |  55 +++
 drivers/irqchip/Kconfig                       |  15 +
 drivers/irqchip/Makefile                      |   1 +
 drivers/irqchip/irq-mtk-vdisp.c               | 398 ++++++++++++++++++
 4 files changed, 469 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml
 create mode 100644 drivers/irqchip/irq-mtk-vdisp.c

-- 
2.56.1

