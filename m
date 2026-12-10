Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861035;
	b=i/8EIw0pl7efVuQ9C97xhc63Cba1lrXq0pbLOeJKs0/9CDI8YL7J3LuiWY3w4o954YV6
	 TuodmwFMnSMOLkkiz9JUbo9ls6ddJBxAtz4oCHw6b8q10elRDDpuWHmnMSl7FtFQMPxhn
	 EW8gkhSVrK3U6BL2hq00GY3e7iC6O8IrMLhnHGw0CnSVgTD1K/N5CVEzcx4G7DRqrcNZk
	 YVtrcq3HALwsYMpJ4O4ihHuTYZdT2PfXCYBSv1u0XHAaXOXDkirdIRXsVXwlF1JZGv6+W
	 2Lf2MnCdsR8aeykoR0dRv68j30DbBX2w2D1s5BEHnnq79hsWchpjTN0N7aNZMplCztw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
	b=JnKzJz3TQXlKBxmDSylsF14kwxULkdRlLdpYntdcFUjf1iaXdC2g6QRBiVcErL6To7b1
	 3T7t05Y1Rj8IvcuuK5ZQ/sPakdjvHUMbM4rEZyxWsuvcCBxu6jrdpds4/vV2szwJdDzfY
	 u/8hs4WphJJwKFkmAikQC9bW4GhGn6BXNRxeqFyom/Mt7142oVgHuS3fBbMtQ9HvBJ2lc
	 ilsYIEkZK3guR8x8YA8dUaV8bTmmdeBZsCxCwgHHXv3LIPRZKQgsh0xPo+18bn1n0UPIh
	 7jPgCyJohM9pD9iV9PMGvTKpfndui7OoFwLL3FSIixjNll/88ydW676YTjqUmaF8O4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwB9EIXo;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F40606A33F
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 00:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F40606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwB9EIXo
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso31522b3a.3
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 16:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861034; x=1797465834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=nwB9EIXoEQ8h0Du5by2YkuymWkFCgt6RHK7Z0H2bATtHAej6Pp0g6MSSGqluKtBtiY
         Trfwzysij63Bgi7g5uUBlOQVcj9yk9des6tFKBLFakSFPty/uTvehyVuIvJKdjnIm2sA
         qJuJ+LY+O9BHfQs/oyahk8T0dLEa+wXnCrcJWGanyhZO+fLL/oI6HIodvtV16XzVo+l4
         7ZYfHpO18vbpNhBM16Ovdd5ShuQzPMoQKoM0mPV/qTMxMEiITprCfJ5NeUziIKAu+TvB
         E1p+nkzW4hXh6nMEE5nh1lIqSsjME49sueC7nw0MrzlmsCr4iHAHfzLNUbAqcVH9pZrg
         oHSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861034; x=1797465834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=yOW0bYLlGHZU98dyy6Ow2/LQUpidZHMFpoIywOOIImg/F8dsSkoRiApB0dotrP84Cx
         Uxd3GwfCgibT9qSYVCPxy5FZf0NKs+I8fzb2Am7lIHv57HmPy0YvIN+gddBJiqmuZUAj
         NExQY7d9SrKfB9JZhKKYcyddt6p8udmztI+PWGCSi1ELa0VTu5QUkqVcYMHU6UTwVo0z
         /xtk5sqy7C4H4EcA32X5q6X/YUSsCoNeWLkkhHLAO7PJJNnFJrp527RGv/lFULVsv3MI
         n5EC/WF0W2AMqUepPE6Rle/jN6kRc3JXvocZvhE+U3sLkjAd6oTWWveQJcZ/uIi3hKOx
         vsGg==
X-Forwarded-Encrypted: i=1; AL+hErGSJQVNWM+Fd0/fYqjlfZa48vxQMNZR00I5fulOsE5nAU8VqFespHUXox/Gz0FRufEvSbtXhyV8ItFWlhYJXuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQh1Vg9aAy4EYJTUtMQFWth/Rr3A3gKEuB8oxlAz6kLcKGbwz6
	uiiAgBxNB08TdQEcmqPjOA7WijR5ctVLmjvwNsgT8XIQjrVMVF2rXbvMCRf/BJRW
X-Gm-Gg: AZFdTZdB/MVSXIHDTUi7MS6ptVe0fyaB9cW8qbQZJIWQeElmvOvUFBzNf0iXDGvtIYy
	92WdOJ8fWKGZSXbqsOBPseEypnK2PPUiUwvqwjef6OyqA+Fe1anRQ9ctcfFrOUAVlhagIX0i51T
	i+7cPSl6PnyK3cPjFOz/g+TSBJ7pDybx5RA9RA6TQmfF/3T24GaUnPh2ArIfXFiXp5gia37P/WG
	w81gPbo/zeVyNUmgu3e4Ws2hXfgronwvL+8uczItxO6OJZQYKzThUFRKkEGSDgIDazBLIM8tJOA
	bV+XBPi5w+pT7BL3+EVV8j8xiQ1DR5VfzjDTqB1/nHrxihzFJMU974W7U1KHeCaGo7TucnJ5RYb
	i+oH0VkRUofVUtqsqHqy74pTjIozF6JrgcJmC7eV207Ac95VWEyzj0r59cySSJnX5LQ5N7YWNgH
	pyW6BnE9De6YSQmvpnyDDOk6PtsdA41ZzCuSe8piAaJ6HBaggPbclGF8OG1rMhS3LDOy2t16jyW
	wJqmpEPy2wzMOFRfFdAP4Yyk+qfPcOrV6iU8sc0sbnYblJunwp4jmw4aJSNEJK2HHc1GuKmcJMO
	SKFBuoTFKA4BJ2UNvyeyK9v5tlFRqxKwyS7QGzuuay6cAx1hycurswOGJ5kcuQ6omUFsSMg2lMp
	nbSRcq+SVWbGQR0Y=
X-Received: by 2002:a05:6a00:94d3:b0:8e3:ff18:ccb7 with SMTP id d2e1a72fcca58-8e5003a2f40mr5136314b3a.51.1796861033712;
        Wed, 09 Dec 2026 16:03:53 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm845569b3a.57.2026.12.09.16.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:03:53 -0800 (PST)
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
Subject: [PATCH v4 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Thu, 10 Dec 2026 08:03:41 +0800
Message-Id: <20261210000342.1841100-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210000342.1841100-1-shanchun1218@gmail.com>
References: <20261210000342.1841100-1-shanchun1218@gmail.com>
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

