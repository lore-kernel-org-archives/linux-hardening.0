Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898559;
	b=imbR6TP1uzbf7P81PQ9S0N6Gmq4ghoLWXCwoROpkypfpaDAJTlfEhMi5vZfO7ksm44DL
	 emxdsV0EJXi3jI1GLO3pjDeqn8vVxU9GqWnvqfXNIdkDxyr1ul4uGyducHNO6nc9eQec4
	 UXdKaPyOzu0xAgjTvi2/NjVx3k9jV2bYcVNI8Vqz5Q1Wg90T1U/PVo6QA8cftRwi9YnI9
	 egfBRe5oJOQ+SE0tWoWr8MzJbhEiN4QUPXGNE5q22i7QKkyeyAgo7qpUNbt8XPYUK4GMa
	 5bDqWfO4C3eyaPolBtLR4Cu/prewhE1L22F/gQt2Ns/73hC56SVVYRHO6ZGyfW3tvig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9xdayb0W33+IfVit5aqXpybr6JqQN4b/2Zn3fy2HydI=;
	b=4CDc0PE+kMhD6jzUohj6CVdlaw91czyBJIhHeFx3IXKV8lWL0VNdkSFR1x9PgMCGXGTI
	 zUHlQJxgD/1BY0tv3fLB3FgRS2k1S4ftreOFosvZ1bgco6MP7aCfPgEpOLGagxGA1dEQp
	 BHHIMqBwGMU9/ChtAbj/j9ThJJvOOhV+UnMEA8UaB8jgTfBSsbTfjI2PHmu/fbgiuUrdo
	 xwIVBnGwiBbuESKJ8mlW2MOKfalGZDi5pjDpwv7BTLClCiWYZ6P0+PZABVAXlouUWDmnU
	 YJ/S3hHrRLzQJTlLDmcbPlDiSTgJ9XrVXnkOyHyoxc0SWWft3q7t5FbHsJUiHlf2tqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCrq4LHQ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA88606A68A
	for <linux-hardening@vger.kernel.org>; Sat,  2 Jan 2027 14:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA88606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCrq4LHQ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38abd922fc3so15087790eec.0
        for <linux-hardening@vger.kernel.org>; Sat, 02 Jan 2027 06:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898558; x=1799503358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9xdayb0W33+IfVit5aqXpybr6JqQN4b/2Zn3fy2HydI=;
        b=MCrq4LHQljAqfZxxNDSzIlVtNvuAFiL5C1I29l6XrbnNvhcQ/pAXahae3yZHUuJhvo
         DTH0uQyjQrE4JoUqDtTWrBBk1Q62N3xeMSu7f8X41oWeCd5Ef4KbYBKcKF+wTSvOticm
         9Rkw62H4jkYB0al1TBm7nkqGQzTR4bzRtTrenZVX0MCtQgSA2v2+CE0yxlInyO37I8zf
         ueS4DnnB4TLdRxBFihseTn9T790HIuV46Wkj7n6v4dBY9BLHLMxAraHqWH63NY+SZNjH
         qEoW/o0LuHtLwkSgnxYBTPA3fIsfdkHLxkPz0o4R9rUdQwJ3R64ucyHwsWCfMaihxoas
         0kbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898558; x=1799503358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9xdayb0W33+IfVit5aqXpybr6JqQN4b/2Zn3fy2HydI=;
        b=BCNfXtLeWt27v26Edv3F8aDYstWdZ+e/lSWbul0Xsn5tulc7O7ZaTaVQROQJO4Uf9S
         pxCxOSbFxAjoHa7Dxi3NSoc0hbT3q7F4e0R1fSuypHR3vVpWQyALWfNSZZ2tdsCe6R20
         ioQZ1YVJLPERj1Fn17f+Wr0BDlKRys/6wf8jvkGUtapowH60a/wqqH5Jre0KlPyQAtaQ
         8jg45On6OZb1HUf/38f4VfGtv+TIwD9720hoSiLBmTcnhY0F288O6SODsUGRBOfxzsqn
         weJSKFX8ESa/PyAEg3698xYdxUA69P6BTK2XBwSP3jRKzMG6Ec7ZurhEYI80koZW4hWD
         TWsg==
X-Forwarded-Encrypted: i=1; AL+hErF43ufgPJ7C6RW8SY8u91pUcRSGDV70e743oYLcO6F+96c9nj8Rlr0A78uvU/QYJ0znCyeGkRx788KjbvNWd44=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdt6LsBOzDMT46PtyoHsdOoOeG8aVZmgcNjvwPKOt/1gB0TRNc
	zyGyQuTu7MGw+tGq6ZB8FMH/cdhPiXPP65FpWb4Q044i3h46OtwUgpNQ
X-Gm-Gg: AZFdTZcOi8NTJ7qqCv1/To4ulDQsqod4eZ6NRo2bAwvSRcx0zNDotHTsxFmbusMsNeD
	9FucpJFXQaUqQOHYsXxL7DN1f3jeN1FwlOyssyEQD1X9FqOVoPgrBnxEfsJeDZky4VJNkV2SdIg
	zHi3k2xPba1nPrRtm8f4MV/JMwQhP1jmVOsf2D30up29qqdqw1AN7ed0u4jeJw875If8ZIvQ/eV
	7eCM73JZNXMH9MabATdnlwTxXFU3wo7Q9l0pvxEwo9nMDMeEPVICT7N5JVB9cwkxAsWd/MQT8I4
	8Pviy1gPlt6NZ8xi49ePFp07KMTUlsWcxz5AUIgikzyA/DuwWP5g4YBUub/EFVXcjde6FSfCuas
	BWLqAzc7He22CCH1djffYhGMamW9W6lcd3IRZ30YjRxs01yKK+cxFQZe5qA0o0GjX+cc7N8yZev
	idlCQ+28Godp3W3QwqdAji0t0ujNmg14N7Yb7xFPDoPmBfZzKeStjzEmeVt5XIXdqOKbyly7stS
	ApvX80nGx7j8u1KJldRL0NWcdFpwnVDRZtM7rWjYEpy95rl4jfCIXfwejUo8bTIdcdqa1p3de1g
	5sf1kduvhio0TwrzOLzfVU76SPh8opiHVqLbeKVpqroZBjZBVUGo6yS1geECGHyyW9zY6xTSa3b
	7I8//fO6FP+nO0vbI
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr50055606eec.10.1798898557519;
        Sat, 02 Jan 2027 06:02:37 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm93678492eec.23.2027.01.02.06.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:02:37 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Chuanhong Guo <gch981213@gmail.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Nam Tran <trannamatk@gmail.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 3/4] dt-bindings: leds: Add worldsemi,ws2812b
Date: Sat,  2 Jan 2027 19:32:12 +0530
Message-ID: <20270102140204.0a79062ee9e3c00b@lapis-mainline>
In-Reply-To: <20270102140204.027e74fabc082e1e@lapis-mainline>
References: <20270102140204.027e74fabc082e1e@lapis-mainline>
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

The WorldSemi WS2812B, also known as NeoPixel, is an RGB LED with a
built-in controller. Parts are chained on a single data line, and a host
can produce the pulses that this line needs on the MOSI output of an SPI
controller, so describe a chain as an SPI peripheral with one multi-led
node for each part, where reg is the position of the part in the chain.

The order of the colours belongs to the part and follows from the
compatible. The limits of spi-max-frequency keep a data bit of four clock
cycles inside the high and low times that the current WS2812B datasheet
gives.

The Xinglight XL-3210RGBC-WS2812B takes the same bytes at the same clock
and has its own compatible with worldsemi,ws2812b as fallback. Its
datasheet asks for a one of at least 900 ns, but the parts of a PamirAI
Lapis One (RK3576) were measured to decide between a zero and a one at
about 450 ns, so a one of 625 ns is read correctly.

This is based on the binding that Chuanhong Guo posted in 2022.

Link: https://www.world-semi.com/web/userfiles/productfile/WS2812B_V5WDatasheet_V6.1_EN.pdf
Link: https://www.xinglight.cn/uploadfile/202508/4726637b4f95172.pdf
Link: https://lore.kernel.org/r/20221212045558.69602-3-gch981213@gmail.com
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 .../bindings/leds/worldsemi,ws2812b.yaml      | 111 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 2 files changed, 117 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml

diff --git a/Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml b/Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml
new file mode 100644
index 000000000000..dcab64e4e051
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml
@@ -0,0 +1,111 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/worldsemi,ws2812b.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: WorldSemi WS2812B (NeoPixel) RGB LEDs on an SPI MOSI line
+
+maintainers:
+  - Utsav Balar <utsavbalar1231@gmail.com>
+
+description:
+  The WorldSemi WS2812B, also known as NeoPixel, is an RGB LED with an
+  integrated controller. The parts are chained on one data line. Each part takes
+  the first 24 bits it receives, eight each for green, red and blue, and passes
+  the rest on to the next one. The data input of the chain is connected to the
+  MOSI line of an SPI controller, directly or through a level shifter that the
+  chip select enables. The SPI clock line is not used, a data bit is sent as
+  four clock cycles, and the controller has to send all bytes of a transfer
+  without a pause.
+
+properties:
+  compatible:
+    oneOf:
+      - const: worldsemi,ws2812b
+      - items:
+          - const: xinglight,xl-3210rgbc-ws2812b
+          - const: worldsemi,ws2812b
+
+  reg:
+    maxItems: 1
+
+  spi-max-frequency:
+    minimum: 3000000
+    maximum: 3200000
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+  vdd-supply: true
+
+patternProperties:
+  "^multi-led@[0-9a-f]+$":
+    type: object
+    $ref: leds-class-multicolor.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        maximum: 1023
+        description:
+          Position of the part in the chain. The part connected to the SPI
+          controller is at position 0.
+
+      color:
+        const: 9  # LED_COLOR_ID_RGB
+
+      max-brightness:
+        maximum: 255
+
+    required:
+      - reg
+      - color
+      - function
+
+required:
+  - compatible
+  - reg
+  - spi-max-frequency
+  - "#address-cells"
+  - "#size-cells"
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/leds/common.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@0 {
+            compatible = "worldsemi,ws2812b";
+            reg = <0>;
+            spi-max-frequency = <3200000>;
+            vdd-supply = <&vdd_led>;
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            multi-led@0 {
+                reg = <0>;
+                color = <LED_COLOR_ID_RGB>;
+                function = LED_FUNCTION_STATUS;
+                function-enumerator = <0>;
+            };
+
+            multi-led@1 {
+                reg = <1>;
+                color = <LED_COLOR_ID_RGB>;
+                function = LED_FUNCTION_STATUS;
+                function-enumerator = <1>;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 0b3fecac6f3d..7cf298e2522d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -31037,6 +31037,12 @@ F:	include/linux/workqueue.h
 F:	kernel/workqueue.c
 F:	kernel/workqueue_internal.h
 
+WORLDSEMI WS2812B LED DRIVER
+M:	Utsav Balar <utsavbalar1231@gmail.com>
+L:	linux-leds@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml
+
 WWAN DRIVERS
 M:	Loic Poulain <loic.poulain@oss.qualcomm.com>
 M:	Sergey Ryazanov <ryazanov.s.a@gmail.com>
-- 
2.98.0

