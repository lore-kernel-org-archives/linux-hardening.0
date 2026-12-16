Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403865;
	b=VMInWymtTf2mulRpdtH1IKsBojCNrp3HoySRrTxZR3i7r95Ge4FMaxSW9G5omSJXiQz+
	 LKSEYWrrfOiRQtHwzbtBl4FpJkvzWxBoIKl16v1aF0z4uDmz5IT6PRXDuz0o0x2tAhvvg
	 TaQrG2WJ47UfMl6juFMX6xSHrrjOUyZl0wx/+iyQaVV5FjjiuIXWc8fsbhGDKC/y6rD90
	 0dmsyYdWjBEMLD3vX9SZvd/4ON2nfE7atT1nrRxLv6Cy05jlL5ln2BhsMa83WnCkoJT2/
	 Fp+8iroXAO1sFRyuXjkNrWuXhWAzRcHfSp4GM231zC087MNFTvcrC/q6U/OCejGmzAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
	b=DuFuK7eqhtzZzdmHbSS4E6ufEbChH9qh+L5YGHBeMZIuW2aNbB5afjoAEmJnnQVPzUSt
	 zrVVLUXnIZcbMClDOi4SCKdHLgegAUWeUBQuuLY+nLHjjrbKL6WP8KZqc3GvuJiVb0xnt
	 eAUGUNv/LuyGw4R2WCf2+NHS2xAdxD5RK4cGwzOkBCr/9XSMdeIdLrOPOFf6B5TiO0zOU
	 3N54v0Vxrs9NeSAEUR/m0i0404a+CfZ3YEyJzlVwklkpLl1g50MPlgtJYqVPb95qtw5a9
	 8tkVO+Wgk743YLV7+lR018Ycw4txAD8nKsTFaGyIvBY103WnrX0HYk8Ip4VA4aVs3fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3ZrZZHK;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A6D606A327
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 06:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A6D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3ZrZZHK
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so707310a91.3
        for <linux-hardening@vger.kernel.org>; Tue, 15 Dec 2026 22:51:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403865; x=1798008665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=u3ZrZZHKFn+X2YjWTq5LJZHRGkhb7imZFdkGSwD+fCbsyjNaSY0gXdhJElOKd2uoA5
         VaRE4N2/hccXDFnKXprwD7jA1HUspvdcZgd9HN4IcWYFi7SxBFk4+HEfoaAUePKZc1RR
         lMY1ljo21Nsjp7Svnunqve6etPVj3wcXvjyx9T/7r2Fe8Q+GXj1o2cEvztQm+B7oxLDu
         sPJ0rO9Rz6yCZAL8Uu5W81OSvdBDJ10i6DNyMq8rHf5grmB+V8kSxnpue5kikncc9mvJ
         k6ofJxYHY4zU1m2/90qicX2SVVYmtzwMlnjCJTj60t6POXOkGYFqX7noYUVMwkQ/0ZwE
         /bVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403865; x=1798008665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=CWk3I+AcdBunJpB2gJOgwot/LYoLS/kpivnL7HgSr9z9P9YFXaaeOf2PVjpRWLN8Su
         u6ivl850o6gDUjmzAak1kUBH6Xnf1QVL/n+0ofrdQ+OmRYTcCPu+o/CKJroDTnTmTW3E
         A+zeFYm3j43gXgF1TElFqorx6SUY8PZ9DGeoW7N/gkRhWnjmH4YiRE7UqKSVSJQPbvjK
         A3F+Th17hC2hvl0lmUEAIu9Eko/h8UuhdTFe/l/Bv0ToR5xOLjq2ZtRZhYWxJCeb+V7W
         E6A15QhYlNPWtUxUCefojFoaZliIKNM8rsB5GPC2vbMSi/N/Q0DDLVba/r3MUP5G0Qqp
         KZTw==
X-Forwarded-Encrypted: i=1; AL+hErFdMGmdki2FtyRvxfMxMa2DOcseavIFU8kLZ8GUFygRkfJ/td9y6CrQSlnijr7CVdGZERvbU98Ry8G+Ysnt5Dw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6UTp7C9tOB/l4rzIFIUQcX1AP3K8x59wez3kViyUT26cFNASO
	6s/9WH2nd3zjQxW/oS0d/M+Qyl+4oQnoUM3kgMOIQqB66lb/NKubFa7e
X-Gm-Gg: AZFdTZcvN7IExoHGmlhY6kSzm8IvGBKASe4RbYiufU5aaSwBO/6KVi86gaA4CZrBAdm
	KGURK97aPPN8zuXVr0LOiiVPUzM1YwoNbF8FknoE4spaUPNWd9k6UdrM1t9XGA6qP7rc6xLmE5C
	K4EoANtCP70m9ZL2/CEANHAgQ4eiR0EU/MTL8g98haZgH729erbR64phKSHj5zpyOAKkExO0pXx
	XIU+epp26cLvDPA3IWysHaNIdky7EK4nKf2L0oM3XHTgSJwdx1WyQyT+8LsYqUOm0s9nnDU0zRu
	tPa5dbAZ6EloZ2dpc3dYh9nfxC6MPgLkyjpfjDPQlYMRqseK4XJt8XXauGjR2wTT1aUJPE16rq6
	nAFgDwjTC8bufpmzKzZLC0EmMIgjiyppS7M5STeyvukvud1W15rK7CxUIdgnvHmWGuPyeMIgckO
	aK3F+5tcduZs9uq8pDEMA1y9oTTfA2wAQxY2Z2wfT3+fGs5s+ti0NPwxYQ9ng7jdlT9SIz/L4ib
	dkojDPzXE6/soi6/k//TIaHLbeB1GBv/cPGMGs7qhwcMHu+YhXlXHPtW/+os2m9m31A6U+8BRjL
	DPgOmBFuyV4ejZEp/aY6pFOxWrrECMxSops81KHqZfKRiVAZlaSLdC2HOhNpWzGCBe/fvDhD6pp
	UrHxDSqkxUJoA5QH5k6f3kQRT3a4bCcN4d6vn
X-Received: by 2002:a17:90a:d342:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b946078850mr1161764a91.24.1797403863506;
        Tue, 15 Dec 2026 22:51:03 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm33339885ad.45.2026.12.15.22.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:51:03 -0800 (PST)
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
Cc: Shan-Chun Hung <shanchun1218@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v6 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Wed, 16 Dec 2026 14:50:48 +0800
Message-Id: <20261216065049.2006988-2-shanchun1218@gmail.com>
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

Add binding for Nuvoton MA35D1 PDMA controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
---
 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml

diff --git a/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
new file mode 100644
index 000000000000..eff843a0dea4
--- /dev/null
+++ b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/dma/nuvoton,ma35d1-pdma.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 PDMA controller
+
+description:
+  The MA35D1 SoC has four Peripheral DMA (PDMA) controllers. Each controller
+  has 10 channels and performs memory-to-memory, memory-to-peripheral and
+  peripheral-to-memory transfers.
+
+maintainers:
+  - Shan-Chun Hung <shanchun1218@gmail.com>
+
+allOf:
+  - $ref: dma-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-pdma
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  "#dma-cells":
+    const: 2
+    description:
+      The first cell is the PDMA channel number. The second cell is the
+      peripheral request source number, as listed in the reference manual.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - "#dma-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        dma-controller@40080000 {
+            compatible = "nuvoton,ma35d1-pdma";
+            reg = <0x0 0x40080000 0x0 0x2000>;
+            clocks = <&clk PDMA0_GATE>;
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            resets = <&sys MA35D1_RESET_PDMA0>;
+            #dma-cells = <2>;
+        };
+    };
+
+...
-- 
2.25.1

