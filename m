Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011277;
	b=xWleWJzFc/0GEptamGM5hlBy+qO4/+2YpWw2CHy0W+yzw5JugbgevxpmeKf16dBGnIRr
	 l0BtisTtNvhZpVpo9ix9nQIoWd0tcj1eONk/fXFb7rTkpTLa3xN8XnGZR0SHUhYp5YOtf
	 P/dUbXdX7A1rlZWxjI+W94dXp3RZo9hSCn0VXCtuNEOu9uWnqrIMMWX/at5VJqJnr21zS
	 lPtbGLezlyB9kAUEAhQyGZZpXdMpgWZSmbZlxuv/LvVaZJ8qz3jSZYOm4Wsbn1mIzX4qy
	 b/i/AQC/sTkZR6B//H6XzgV4zzCilJV0thY0jECmhnUvhzcPmawdBVpV6/hRf+RQ0KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
	b=I2QcrHYKjYHtDfb4V9IpljcT1UJa5vj2T4/FSWFsrmXFMaxZjwNo+X01cegB3efoteiv
	 cQFriMYJks3mUpXs6HhvYQxrp8nN+wBo0SiUNIpX8TV3r0llWZRP+GzGgnjm6El3sj3JJ
	 nDy1sx3q4CP31/ZdB4mjeVrkBxtsBRHbZdxz0Dpf0HMSAKTXAg3Zg4jZOnJ+MzhI53pec
	 sn3yxLRCjxr50NVA0bMQGuxclDgmxSVTauNYI289qHWPmXN8FHYJ6V99wFa1vbX3L0Rwr
	 KcVkzWNkiUj/opRUJUjAaH/V9eKBqew8chKc4sOYPB5hqRhhEvhYVrr9UNW28bvlHmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYheuPpu;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2C3606A33E
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 07:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2C3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYheuPpu
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1098609b3a.3
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 23:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011276; x=1798616076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=fYheuPpuxQCEoBYl3qSJv0Kj7uif84BaaHc3hM64rij/J5nxtVZhCP2rqHLhxjQqEc
         ROl4g00Cvkyjsc3vSBoIU5RPZk/n7YULFXYieqakT8q6bo5SJDNGp/6m3ynsz3cAOXn9
         1XZWdF7ie2Cv4ElFNy+uBLHmdKXiV+Hn1wp9jb1SRb10IotqYnNGMR/cCkIXIDz1wmWs
         Q+H2InYSlmSIDucA3JIL532Sr8+eviaDMLLCunJe1paYZ9zf8pebbzkF7TxMAI6JVp/2
         z4H51SbB6xm9E/lotgVmNw6f4Mt2XJRNQv8rzAnr5t1HWrs42Wrpa4DWU05L+QrhAeKN
         nNSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011276; x=1798616076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=XxGfAGVvP4DueBLDNAHQyL67FOKv1t8a6XqWv/Row6KyGfRo/KWDzvfnsZRr1lrUbA
         /ZO4DJOVGk6apKaHatsT4+Q5gplCMjwHTn0gI8sOBq5Qx5k0t+2ZpDn6XEcIsQur1iXE
         bbQRHzZhnStDo9Nc0Lybuhtu1qaf57ZzoeXlZgT9QpKS+OdGTf7QHsMCe3//bNUr65G6
         svGS3sxtC7+qv7mjYCtOGKH/G7HNfna8lf04clgAEmbyhAYBriNlKmp56rnIOQ+UI/1J
         MLwqdUqiLdFMPGH/RWQBcySxWv/6IX/UaB5m5olUUMv3QD7L+KL6GWIsdO+vOm8vcuzf
         azyg==
X-Forwarded-Encrypted: i=1; AL+hErHDfHzgoinHjMIH0bVyt/PIeeE0SU7gW2bWNjZMeHzw94Mtk8RxgAKtD0nbX1mzVdgT8ezUVnYLO3TuXWOI7Rw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ4Cfcz9y9hzC4j2HO/kcC3ckdzoorHR/KY7WI2dmGQJYHQlQN
	iyWqkLyL/M3nR9ODE4TihW+xljIBFCr6J8A0O60vkfyP9spNggzmwhTHXx/zKMU8
X-Gm-Gg: AZFdTZeffID5OtVkONRrR4t5TBlQMkf2aP6wu0n9dppAAxYFoWaVMYMfOiQcXOn++o+
	9uxVdKYYo1t79mY7fuRQw0lOxksPwKHgT/P09oGNbr175ACiWhbdbtIKT5jjuaAx0NclDUFSWnO
	pBBoDC4F6VlAiPSwipJHEUr+G8V/msEC3riEa09K8g8eGx+LfkcP20NtCoiK+uI2dpbJYbcYEJ8
	Fk/k54ve5jhBP2QNOrMQnIuNyH4EA336akD2nKBnQ+BKgP2XMnTPMv5UR0lQ50I8CwY4p+aMsTg
	rtkR/ZoXZKCEf6oiItlp6fuuy17Zv4RcN0JQgyCd/Vf1E6VgedJwP0fx/UzEVF82Xpy7nJm0iym
	UUq4vdeD37z/gveHrGqWHZ6tw8gkf+6Awj18j/zVRKsxDURIeZS3/lRkvmjTchLNFaVLMt4aHaD
	83RVS2h/BOqs9dYWWJ5uBN2kZ3aT8THnA05E8b3vu7Dh0Jnvyx/PfNT+8fK+PKg+VSwPgF+IkkX
	LX4ecp7xGALCp0h+76lZCNyAX5sg+jz9X1kmx08mKxShEHjeYjMPA2hWGZBfHQYrziv9NOfoRMv
	WsHoGB1WKgp0qpYxcs8Go6gafszzeACZ40+xES8NeouxK91qH4tFmgGy8deZjkvSUaglqSXmYvB
	R47Go8IdjFi8b54eDGiTCgZYC5N0ZJkEka8uXZ4Ga9Z3C+Ny2/GjSElKNww==
X-Received: by 2002:a05:6a00:1882:b0:8f2:3854:ccd7 with SMTP id d2e1a72fcca58-8f274dc0437mr4223632b3a.54.1798011276336;
        Tue, 22 Dec 2026 23:34:36 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm10174763b3a.9.2026.12.22.23.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:34:35 -0800 (PST)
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
Subject: [PATCH v7 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Wed, 23 Dec 2026 15:34:26 +0800
Message-Id: <20261223073427.4053504-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223073427.4053504-1-shanchun1218@gmail.com>
References: <20261223073427.4053504-1-shanchun1218@gmail.com>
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

