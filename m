Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612874;
	b=MPbjmckrTGBt7aMcTmXd7qttoDpQsxzaV4xkMEj7KQuCkuTGDNl76nZFXF3LxJF4hkIR
	 sknDXZurI8/dVrrp+jswbq84ZPjB2SXa47dUmfWgSYqe5sZ7PftqPdYLcouYwo/rlJNgM
	 mzMoWkWw02nsqJkVdS546TcVSBBftiswyqRqX/7aBi374I1lLe0VLOU1yGAM6QbEzU/lo
	 9TQIeztKME3T8wMBoSPIg1q4PjfeS12JL+QGEYBmnouMXTxKZ7iHrQvG7Zys05fLyB0+h
	 TSWpvS+5pHG6Yxs7qSt8k3M2NE6L8C6yYe3TNKU/TOfeNgVRjePQxOMEAA9dx/EtsbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612874;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Z3QOCosec8pmKhcm9mDExruulVkRlg4C0ecDm+6oEAc=;
	b=Ze894mwVDciZnVzvGQyp1HcTXfChwB31Rv/UkKgMu+wbxlVON3gYeUhAEvzupL7w0DLI
	 AcKOEYDLd+aZqqzo4i0CdWSXVN6d4jRRRpe/6fhY5sn4mMKZRpnt/ZuOB4aXrGupv9EVu
	 aDCZ3Vwp0RJIYEC9/f3Rzh4kwemprxESUmX9dgYkYYca0bPnu5UHlv5SqrHhMWnFMLvKz
	 BxryQPv5O5KgHj8p5RQnah4DDoeBEs284cyAcJmamL+uriVzM14kgyBdor6beJxgU8LRM
	 Qj3gIKosq10oLAlktvqrMF/nfHynCVJJz7Ro2GAUGEM53BijNAUvPrMvx4QJx+vRD7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vinarskis.com;
	spf=pass smtp.mailfrom=vinarskis.com;
	dkim=pass header.d=vinarskis.com header.i=@vinarskis.com header.a=rsa-sha256 header.s=protonmail3 header.b=Dl1bRKrE;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD627606A322;
	Mon,  7 Dec 2026 03:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD627606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vinarskis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vinarskis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vinarskis.com header.i=@vinarskis.com header.a=rsa-sha256 header.s=protonmail3 header.b=Dl1bRKrE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vinarskis.com;
	s=protonmail3; t=1796612871; x=1796872071;
	bh=Z3QOCosec8pmKhcm9mDExruulVkRlg4C0ecDm+6oEAc=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Dl1bRKrEZc3EMjpQ0MGFn0v1no5z1lV+8RRlMhONa4DJ4o0b19TCIrS2mYmPqPdbB
	 M6Iwqj16YPYXBk537XyFohZShsYkYaPQcRla1gl3SkdykB7MTxMvpY8AZdBQto4650
	 8KpBhyx1uQU5mm9gxLI2xGU0dTjzGWoswSb/6cV3c09HrFPz46u84vpwxmFgpk7z0i
	 4qen/xaBDx8BPZW/Z8cOwdYIzwVI+8ZmVPayJEXf4QtmGELr7HLRikBVCf2DtMpJ4v
	 ZhntJaW62dTsMrTfsD7QmWkKO2QWWigb82J09lrTQ6nEM3tCVVc+BhPVWX86XJpSeK
	 ra0IkwKaP4yAg==
X-Pm-Submission-Id: 4jjRqH5hpgz1DDXX
From: Aleksandrs Vinarskis <alex@vinarskis.com>
Date: Mon, 07 Dec 2026 12:07:10 +0900
Subject: [PATCH v9 1/3] dt-bindings: platform: introduce EC for Dell XPS 13
 9345
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-dell-xps-9345-ec-v9-1-682283292169@vinarskis.com>
References: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
In-Reply-To: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: Liviu Nicoara <lnicoara@thinkoid.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 platform-driver-x86@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>, 
 Tobias Heider <tobias.heider@canonical.com>, Val Packett <val@packett.cool>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>, 
 linux-hardening@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4342; i=alex@vinarskis.com;
 h=from:subject:message-id; bh=Us7TdEqeumsmtwXLj1Y3kglQmKDk8STKT9Y7t7MxTAM=;
 b=owGbwMvMwCX2dl3hIv4AZgHG02pJDNliSu+bn16c4Dut7MLx+iSOOe0b/vgHsAUvVtll8jWDw
 +LGPu45HaUsDGJcDLJiiizdf76mdS2au5bhusY3mDmsTCBDGLg4BWAiyhaMDDc1dgovf3Hu7DmB
 vY/s1FiTXSLu3WfY/PxvS2/msncnyg4xMszgtT1zwW1zFINy5ROxkv2VDD1/F55SnGSWkTr/yuz
 r1lwA
X-Developer-Key: i=alex@vinarskis.com; a=openpgp;
 fpr=8E21FAE2D2967BB123303E8C684FD4BA28133815

Add bindings for Embedded Controller (EC) in Dell XPS 13 9345 (platform
codename 'tributo'). It may be partially or fully compatible with EC
found in Snapdragon-based Dell Latitude, Inspiron ('thena').

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aleksandrs Vinarskis <alex@vinarskis.com>
---
 .../embedded-controller/dell,xps13-9345-ec.yaml    | 90 ++++++++++++++++++++++
 MAINTAINERS                                        |  5 ++
 2 files changed, 95 insertions(+)

diff --git a/Documentation/devicetree/bindings/embedded-controller/dell,xps13-9345-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/dell,xps13-9345-ec.yaml
new file mode 100644
index 000000000000..33d59ad52f96
--- /dev/null
+++ b/Documentation/devicetree/bindings/embedded-controller/dell,xps13-9345-ec.yaml
@@ -0,0 +1,90 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/embedded-controller/dell,xps13-9345-ec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Dell XPS 13 9345 Embedded Controller
+
+maintainers:
+  - Aleksandrs Vinarskis <alex@vinarskis.com>
+
+description:
+  The Dell XPS 13 9345 has an Embedded Controller (EC) which handles thermal
+  and power management. It is communicating with SoC over multiple i2c busses.
+  Among other things, it handles fan speed control, thermal shutdown, peripheral
+  power supply including trackpad, touch-row, display. For these functions, it
+  requires frequently updated thermal readings from onboard thermistors.
+
+properties:
+  compatible:
+    const: dell,xps13-9345-ec
+
+  reg:
+    const: 0x3b
+
+  interrupts:
+    maxItems: 1
+
+  io-channels:
+    description:
+      ADC channels connected to the 7 onboard thermistors on PMK8550.
+      EC requires frequent thermal readings of these channels to perform
+      automated fan speed control.
+    items:
+      - description: ADC channel for sys_therm1
+      - description: ADC channel for sys_therm2
+      - description: ADC channel for sys_therm3
+      - description: ADC channel for sys_therm4
+      - description: ADC channel for sys_therm5
+      - description: ADC channel for sys_therm6
+      - description: ADC channel for sys_therm7
+
+  io-channel-names:
+    items:
+      - const: sys_therm1
+      - const: sys_therm2
+      - const: sys_therm3
+      - const: sys_therm4
+      - const: sys_therm5
+      - const: sys_therm6
+      - const: sys_therm7
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - io-channels
+  - io-channel-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        embedded-controller@3b {
+            compatible = "dell,xps13-9345-ec";
+            reg = <0x3b>;
+            interrupts-extended = <&tlmm 66 IRQ_TYPE_LEVEL_LOW>;
+
+            io-channels = <&pmk8550_vadc 0x14a>,
+                          <&pmk8550_vadc 0x14b>,
+                          <&pmk8550_vadc 0x144>,
+                          <&pmk8550_vadc 0x145>,
+                          <&pmk8550_vadc 0x146>,
+                          <&pmk8550_vadc 0x147>,
+                          <&pmk8550_vadc 0x148>;
+            io-channel-names = "sys_therm1",
+                               "sys_therm2",
+                               "sys_therm3",
+                               "sys_therm4",
+                               "sys_therm5",
+                               "sys_therm6",
+                               "sys_therm7";
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index bb36b126e531..6a059754e895 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7624,6 +7624,11 @@ S:	Maintained
 F:	Documentation/ABI/testing/sysfs-class-firmware-attributes
 F:	drivers/platform/x86/dell/dell-wmi-sysman/
 
+DELL XPS EMBEDDED CONTROLLER DRIVER
+M:	Aleksandrs Vinarskis <alex@vinarskis.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/embedded-controller/dell,xps13-9345-ec.yaml
+
 DELTA AHE-50DC FAN CONTROL MODULE DRIVER
 M:	Zev Weiss <zev@bewilderbeest.net>
 L:	linux-hwmon@vger.kernel.org

-- 
2.55.0

