Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229398;
	b=3mGhCi1X4VFxlCeq9QLF/8f9aEcj5l13IRdKGQsiFww88iFC+SkxQYlO6KYdzbdeuSce
	 J+kWjcU/fUe24U8MTTe4oqADMFcb/6IKzI62TgNGKLihO+5DpfOj3vHixwQDu4k+bcoUf
	 Q7pj/THYEfRTElGfDGL4p6fRuE1778I2QQSS+PPcyuals75quOZ1xHMG+deJDUecucIlT
	 cOe+bYGtwXVvw/6NQoaWwN+WxYLWQvoEkjEU3NCKzGBwyhZnP/5LVzl909AftshNo+7Dn
	 cdQyvPGPvM3iT3zolOyBtBqhxu73GC5KrdXIMq7XW+AOfCMVAe0WR8iQWp6T5g/sklA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
	b=cSkQo/EjztXXycfzxuyNSvkGu4hr+iVwQD96Qa3LCGbynz+6VtOmnlS+emdnd/44eUad
	 zP/0xufVkxb7EON4507MUEYfa0+zJa1rbwa5/UQVV7LGxnVUuWhEUl0/NlG6bnHhgd7Lg
	 sO++PVhg/CVzW5WCcX7HraCMewpyUN6dDAMalZCtM0wNcr6a/s6AowDN3i/ZW9vVBZWPz
	 XtZWK/qJ9+6z5tSTz/VROJlOz2XAjIlbS6NO43A36RBQPvQCu3T0KyUUlKD6u31Z/9TZC
	 FHnwEYLl1HOco8z4umDoNM0e310PWp+FYCsSEbpIZStuA0dBhjXVTGUiksIB0O6ssng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfdF4b9k;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4DD606A68B
	for <linux-hardening@vger.kernel.org>; Mon, 14 Dec 2026 06:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4DD606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfdF4b9k
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04f61282dso14837015ad.1
        for <linux-hardening@vger.kernel.org>; Sun, 13 Dec 2026 22:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229397; x=1797834197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=qfdF4b9kfMNfcB1CdC3THUJW0xUd93IjQ86ZAmy/HXh2ynC43RNKb+bq6ikOFuIj3g
         iUdBhYrO8qlJbLXwJzqIB5OkWJnH/eblqDMpS1ZC02SO9jYBWLyTofa5CtiNhHKF/IIs
         NoIeqzwZv+zh/i/dgxuVlgPLx3tqfV4i3jQkvKO3vROykS0mH4nco6KeA9WauxfX0ao+
         a+ds9vU+eLPDG4cmR8SjA2T+CruL3dJyBd5IV2ZTvIX/5AO22BElPTKWI6GtyqqNNon7
         aCY1/o4RJ3tJ3BfkUJj8bk9GCwvKLMrGzhW1WbSQVXdehuWbIDWSbj9HtYGQMxlmjHCh
         Ch9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229397; x=1797834197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=YdzfgHpy5sL4jmM8DUNkhmCU9UtUlamOubafe8J3NdVl9zMes5KE+Rz7wGtbMjeWGf
         riwNv+t0bwyTdHgjupqmQHU306B8p0ifwQjJw9XddctJtkH/XCSGAgXT8Fh7G1vZLaKB
         UVisMl4QlBYSs/qN1Bwa6Op7mcvpdtEb0gj4pnUm9Dj3nZuFYfiu0FFRioN7e6zbl4e5
         I7+Y30S29+gtkfUUGk2cbww6ZuhM5gr4bGZwL55j9+B7zZ43SZ4cosgyLFNlm474E1xJ
         2jDQnTpvjv8fDdVVjdQIi3hoTLbS6bBwBg17Hf/2AtE31fyHujbLqAYAcRRm7iLNPv0f
         ouaQ==
X-Forwarded-Encrypted: i=1; AL+hErH24sqU5tJKuHthMmVaoBfJDYvaGl5fBo6vCSnuZYZoA+PvzuV/nxMb/+wX4wiCy4b+P817bfFiPUq7BpQ2GYo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZPRLP5YhDoYbi+SoDPRWCG0fN0iC/qYF7iRvgeo9lj5STSvHz
	j/zPySQIRvaysE2jnUSmWoFj0jOo5R/inkKxuUlL1+EkBfeKSL6eTMQe
X-Gm-Gg: AZFdTZd0M46RnQG16Yf4fZIbTlrQeT/ck7caXftVY3zFydf+X7NvbnSsU5pIvnvj6+X
	hYSCC+wIh3a1E1XXe6U6gBhODlTrixzjYQkayeswhVaYcio2zCtjcrpiDhZXfsGLMrpTQWCl3ow
	YP+gGlWV2RCFmAL3PbUnFAzRspz1M32THiG8URb6jzUFVJ1CQ28YU9SmItIFoOJfoaOCz+H8G5p
	zz6sRDWpRklktKCYS+n0PoZ3kstweCMO8gXmmDF58HBJwMVqyl9E05r11ovhd6cob6aU7AmpF6C
	fksk3i4lE/UvREnwqLackWb8li1QtDIS7JZsOThwVADPcYJrIluv1Kul1efJz5dpH+jhUp480iB
	gjxES3dLmdrOFvH2m5Hnagkp5YQeQV63kTHvatvMMW6YufrhqEMZ0wvqfnY0FZEKbo8HriB76H0
	nfmmorgiij/OqTOtWp8QRWW4XUwEw5xGo905CgpIukddQXWx5xVM/+M9/9LzEKQof8A3LOQRCEg
	FCYpoCr48jH900yXe9hqOCqTY1fpfEEjeF8eveY14BRu/5IGpWxRj53B8GaSA7ebwvEFIASYnf3
	QQpKNLExdV4LPnkfwmKRauHbdXK98EJof7QrsT6TUuQEbVUjauYnlTNG7swaLXR5uCgXynNBw98
	fd9k5B/2lhWdkoZw=
X-Received: by 2002:a17:902:ccc8:b0:2e9:5c55:c46a with SMTP id d9443c01a7336-2f4a91f3325mr39065315ad.7.1797229396655;
        Sun, 13 Dec 2026 22:23:16 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9586bsm32261725ad.56.2026.12.13.22.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:23:16 -0800 (PST)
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
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v5 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Mon, 14 Dec 2026 14:23:05 +0800
Message-Id: <20261214062306.1936887-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214062306.1936887-1-shanchun1218@gmail.com>
References: <20261214062306.1936887-1-shanchun1218@gmail.com>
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
index 000000000000..d05971662a5d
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
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&clk PDMA0_GATE>;
+            resets = <&sys MA35D1_RESET_PDMA0>;
+            #dma-cells = <2>;
+        };
+    };
+
+...
-- 
2.25.1

