Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249549;
	b=alZkvwHqmM3rbdx+YO0ZLdlayqce38M3SDTabM8eiT+SlQKCxPOk656gC0Clzh/QWSx5
	 HF/fwHaQRxqJQCgYvNKK3Z/Ju7DXjF55CXNIetgVvXCH7nu+Q7EWDkdHetsCuVRISWl5C
	 Kz4QeBRIFkAUEqmsMC5cQnfegQeQQWrGotx0kpxG1YNvR+eTS+zdZY1e8ofcpdjR0dPPf
	 S4LoZkrwY0hwW9xpPBuhI4901uN2aUvBKGFmYbWn9Thwch9H03bLFWE4cA+tuMmpT6mTD
	 oUrtzODSNDuKZmSBoiHPDesSLlFpD2OQ9VfwhYqFjO1ZSQrqM147w6Yic50ah/wNW8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249549;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R2yXUsaVm5pO/zIpHAMRSlGh6YqceCbREMqFXPUhIcE=;
	b=ytHB24O54XSvH0jgElI0eqaneEIecJ+V4nmCLfejguunRRYeagwi172WMajiMz/tD7em
	 cHKJcbyZc5SxtoJgnuAsdVECmLe3CU+ZXKEtzYXama5Chjoh18gbOyzdTFKhlolR1rk2l
	 MfJCW0fKkMhcrXILxXbge0VW6SskVnIKsdAIUn3oNYCtr+KBlHd4bZwNJ9hJQQ/6HZqnj
	 7bxHxhyxbKV9TT8d1+rusaYxr5gQSaIMOf4OVEeOsvcuPGxJ7wVpUZ9ZRS56HNQWrWkp7
	 8IeeiQgkqEe6VTJZubeB3B6Nco8PmVIkVYyXpsQICMN3WFYnkq9GNQE6zDTRqCCWBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OUgmbWeX;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63883606A32C;
	Mon, 14 Dec 2026 11:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63883606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OUgmbWeX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797249547;
	bh=MjyiUvvKC4GB0cFDPKrPUEeZiyuBIDKZQCI3J/5Cpj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OUgmbWeXYqb+NAqRFavgQTcean5VOv9hG2kxg9xF06OPaRZ2KBW9WTdWqgyFlBYV/
	 rYu5tUHhG6JIWTrhV5mSRY8A20NTlGCMPZr94ZcfHpwSSBluCG9ByCchXgldGAMeoR
	 poUKgBr3+rgsB7Z0cw/k/hT/QnLhXP2gcFHZ75zxYZqj/VCBhu7QI8/h+SyWX7S1gy
	 KTAjGzn0+WpHlfhoDkFTbPuE8q6fS0hOXCoVwM4fYEGQPHFCAjsealkUnn9mPK6+VI
	 tXJapCzLGbSPVSKhR6K+oJpPvIM97/8oGCYuExeZrDcQuVn8D0XSBixIKjIMLSCFm+
	 DPCBdtTIUaxLA==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5FC6217E03FB;
	Mon, 14 Dec 2026 12:59:07 +0100 (CET)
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
Subject: [PATCH v2 1/2] dt-bindings: interrupt-controller: Add MediaTek VDisp IRQ Crossbar
Date: Mon, 14 Dec 2026 12:59:01 +0100
Message-ID: <20261214115902.1974147-2-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214115902.1974147-1-angelogioacchino.delregno@collabora.com>
References: <20261214115902.1974147-1-angelogioacchino.delregno@collabora.com>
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

Document the MediaTek VDisp Interrupt Crossbar found in MediaTek's
MT8196 SoC (and others).

This is used to mux a selection of hardware interrupts from the
multimedia hardware block to the main interrupt controller of the
SoC (usually GICv3).

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
---
 .../mediatek,mt8196-vdisp-irq.yaml            | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml

diff --git a/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml
new file mode 100644
index 000000000000..c41f8ed5efb6
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek VDisp Interrupt Crossbar
+
+maintainers:
+  - AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
+
+description:
+  Some MediaTek SoCs have a large number of hardware interrupts in various of
+  the internal subsystems. One of those is the Multimedia Subsystem, which has
+  more interrupts than the available lines in the main interrupt controller.
+  Luckily though, not exactly all of the Multimedia-related interrupts would
+  be needed for correct operation, as such a requirement is dependent on the
+  SoC, board and actual software implementation, and that's why this Crossbar
+  does exist in the first place.
+  The VDisp Interrupt Crossbar, located in the Multimedia block of the SoC, is
+  therefore in charge of muxing a selection of hardware interrupts to the main
+  interrupt controller.
+
+allOf:
+  - $ref: /schemas/interrupt-controller.yaml#
+
+properties:
+  compatible:
+    const: mediatek,mt8196-vdisp-irq
+
+  reg:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  '#interrupt-cells':
+    const: 2
+
+required:
+  - compatible
+  - reg
+  - interrupt-controller
+  - '#interrupt-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    interrupt-controller@3e800000 {
+        compatible = "mediatek,mt8196-vdisp-irq";
+        reg = <0x3e800000 0x100>;
+        interrupt-parent = <&gic>;
+        interrupt-controller;
+        #interrupt-cells = <2>;
+    };
-- 
2.56.1

