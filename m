Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903901;
	b=uTXBAt3roQeizAvgijcN0sAW0h1YjWe1dU/BsROLYJfkMW/QTmmeOWy+25OFPM8ibIvT
	 vMzo/5QVxtvgx3eqD63SUvWKpZ+tTxf2KAKDN/4f0pKNuRkJHzb6pADaziZTE1CVdMMNs
	 U+BNWHO/GaIQjqRumjvvxxStofimJlfJGmuZNKpbohy+QZMJKce3z+vq8miM6bNMMRUvL
	 mBLPo0VqT2snuPAcvpOysEJHQe7XSV1SKN0Ck4h6xEGCZ8F1qB9/9XZVDNbQ8wxUXVSPM
	 rov3Q2wA0cvZvgVxLc4QlNTtBG+PQsjHP2PxDGWI9oVVle0TQ126XnljluU3iVIaczw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903901;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R2yXUsaVm5pO/zIpHAMRSlGh6YqceCbREMqFXPUhIcE=;
	b=uaA1gZDs6BMLfYZqCCYFQO0/SMsIshes9/od5GN3o2HPEsrbVssMA3sSelXJdrK6ioyQ
	 eMR8XkhmrNYR0eaZsudWcbVMbGHpiFriUHyWWbudILXDjB9c4QRChzXfX7kgEFexqIWaK
	 O83t3XHjzkWRVAUQpGoqvBleIa3ReEhTIF3Nht38zzctOHXyByp0pRFzLkJfgFtag+njK
	 IiU+Cgh9gtWeKUCIUTf0KM09ijyms5l4dzRIfEvckLH+49Tv0s6AoJFT//x0yf7+0rnCc
	 Ed4gzd6Wk2wIXIPap/muvVq8PY2cSPa8ERhOtOSPWtjp1LS31hFtZv538FS7KwO5X1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lUJLjFKQ;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C133606A33F;
	Thu, 10 Dec 2026 11:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C133606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lUJLjFKQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796903899;
	bh=MjyiUvvKC4GB0cFDPKrPUEeZiyuBIDKZQCI3J/5Cpj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lUJLjFKQVP9zWhHqoTdtgUAliznGluaeJ5LBYR6yifhUkBrapQNQSnd7G2cGw91rh
	 jAPAzzL1NNRbUI454suum4y3vQUVvw38KPgOBJ8GBwTn/WnitnR8IfjhEBnXVwWc4u
	 cjTn857ziHvLxzYnZtgwgnZtUiywKAsRiUNsGy1F4wzTdZZ9V4qPqQcHBSBgXtDJu3
	 o7tj/GFLie4CjEJRAj35jlP28sEV9vAWOGOsQeEAgwdBm498svTybceyu7z5xODW6v
	 oHq4uikrdqivztXNI+ytq1Ravi0VmDhWAmYMkgpF/ksaRV9BMA51kt7D4Sc6BziN/N
	 Bi+o/woZYjKqw==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4021117E05BD;
	Thu, 10 Dec 2026 12:58:19 +0100 (CET)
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
Subject: [PATCH 1/2] dt-bindings: interrupt-controller: Add MediaTek VDisp IRQ Crossbar
Date: Thu, 10 Dec 2026 12:57:49 +0100
Message-ID: <20261210115750.120555-2-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210115750.120555-1-angelogioacchino.delregno@collabora.com>
References: <20261210115750.120555-1-angelogioacchino.delregno@collabora.com>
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

