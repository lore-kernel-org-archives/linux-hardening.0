Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898565;
	b=tbJ44mcTJ2M99sDFkAS8zyH9DXBR3NqyfqzwFGTc+IQcsukmWJ0TEVBhBzQoNRZxyb51
	 x1Kwi2usmvaUt2YEbmljKlA6sL4bErfQOa9RGNy1XI0P5h733WTccEX6liwsuo+jp9UJ9
	 6Zq82y+I8eWK6DEH/xoKy/c2OMD11Cpnj1mS0t4XoIJGwbJE9ql3fd1lR6B2reahPiRoR
	 KB8ko1OUaVpDRX3pUeJnObXqwti7t6o7cSKVh5mTvZJNTQiuu50Nkru2EnSHOd4HI7xqL
	 KImAvGj/pMptI5fM40cHIG4WuoUQ6XF3DorUuVR4cxhSVmC/bL+yBmVuhAFsllVqtSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vje/xzVZKNoh/lIK+d2jI6CCEwO44jMug783/d+iLHY=;
	b=Zcm01jB4SHQ8B8LmEJ4RhJKVvsyedmFVE35XAV7tGfwj7Sq/rg6ntOFfVjJTxiLviyys
	 7WYGF3K8IfZ9UG2aHtdPx5Lbm58Yj6JJQNqDy9ZhA2O3unauBYo4MccrwLU61vXdZlmBe
	 DE6f2Ey53znOy54/rfMBGlpnxEou3BKGEFYlVj8N13LsTe6XkK78tfvJ0yB2xyHjS+2wf
	 ep1wQYPUSySQyDItghkJq0G5QFF05IcJvF0qosa+QPomdS2razm3hRWqFw+lUoQRVRbAr
	 eL7nxRDj7wicRPRJY0mE5bJ3iSuzbkugicmwpkwAUZlxfoy3az84xyqMzSXs6CURvQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbwuFgv3;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D877F606A31F
	for <linux-hardening@vger.kernel.org>; Sat,  2 Jan 2027 14:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D877F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbwuFgv3
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa42d64daso15920963eec.0
        for <linux-hardening@vger.kernel.org>; Sat, 02 Jan 2027 06:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898563; x=1799503363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vje/xzVZKNoh/lIK+d2jI6CCEwO44jMug783/d+iLHY=;
        b=DbwuFgv3UJbpboTuyAvxyyO8Z31glQ9qL2QdiHt8LtAV9rRW5/S5N/9p7DOZWPuUno
         W1yPKj78EEtLhTIeuw/oKYNFyqfj0gTsjjv8k7ulmiqFffw5VZjc7FYmLRdNhzB5PQP+
         IA3DvyawH1QwYoXCsCyCInc0xsqPuLGhMrSNMEWzXYyntgxkVcKS2YHoaMeNsTmqGuQ4
         JOVbdn2Ef7SJX3k3F0Z2161Qul6q2ZmO2+td5iZYDtJhb6bRUebtPZ3D4trGNr81tbWq
         daU02YNzuhJVMZdMP7DkDbwXu2gQ+ztgyUkJ7pTdJUbW2AZMdxjhWJmv/Ua3wL+ZaL0y
         6lmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898563; x=1799503363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vje/xzVZKNoh/lIK+d2jI6CCEwO44jMug783/d+iLHY=;
        b=O/vm4HWulGJTjML3Y2Er/jky1Tq+GZsqIU2eDn4Y/29nqdyId+x+QzOvETeZaoXfNd
         MzyKoMmtt8cwJhrXpXpnJ+S1A4sQKQzSQIPWQ3cHTZX0b6yPJG2lAtUgDe9x9q52d0W5
         K+JG4CS0uN6rCc+x0H/cYbrQXAZNsuHKj1lVsCVT9fooA49KlBG7DKwD4PeUFkiKh9Y7
         03XPHm28itvnAqezO7sy4/bbznIvI46BdctbQq6YD5JT6xTTof4M70j/vOaFx89nfhDB
         QVh2MJVGFi4NvSb90PRvrMyNofjvM6T0mKnt69NkSyzdb6/EAnw4vfcWguwAC/EFTfQA
         yVTg==
X-Forwarded-Encrypted: i=1; AL+hErFgnuxvcvoqycytCM6E5KgpJ6zGMKMhP1VtqlnH7O5xAT4GqzjY/stux2wYHanC1xdktAENnp0sIYiekgQef3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ1a4E/ge8YH0eyhEnoYBW0kZkkjDmjbRso3B07zWjP6RZDLrX
	0t8w2pTrfLRt3NaJiGWRjdXpCw9veApECV1AKmNYsSSLgYqOjFeIIfzp
X-Gm-Gg: AZFdTZfHrl2CQ/lE4sSiD7LxWMTCrYbH1t0a4DsDbKQz5heOeFohMFHmi6qr6LNvcSP
	+OAigDf9CMWm3AF6GMSJpqyb8bQ//A1ri6+0Txh0d28hFG4mL5APaw3GH1HtZ95phlli0CXV7P4
	/IZYmXqqabdFHmwaBRFLDDgIXkV8sDUsZRIZgyDzCgHKgwIlpQP31a7SOp8RFux30ULz+NKjPAd
	5iDbiILGkhH+xEGc20ASnOdGRDYA5B60CWSVDGdTwbNHzSaizSRfk71/PuuSl26yUcoWjSs9FrK
	Mdy5c61g11tGdUhAs0QqxWbrb6qp9cQPJW9hM0+BVbKu0lQIGtF1JJdqlVzNGS1Jybgef3rkAPf
	262uWtCM7T5QFiF4CQHOnlAyXGy235ceGsngtx0vAVvDAfSwzDYBOmSzjITfdiUPqcNBosLFVpS
	7NJk+Sv4cc+nDZ9deNQQITQL+lvBzn+gTZx4SFBQEKazR1lAnAXxEUsKSBuui9tHV7/Z/MPMedD
	lKNNeWnZALfo5nB6qX6Ya+gLb7ZPOoRGhHMN3pEJdQ2aNZoX1yI4Tk+n3z90bkH9gVbVJQ8j69k
	HJCD/+6Dp+U8USh7rQ1e3jRrdsVspz/ZQiABpLVUbcE1tAzYMsQNm/2YI0nYvaxNrOWUi0op9ZB
	1AsNrR2PEHTgS0dnY
X-Received: by 2002:a05:7300:cb87:b0:38d:675e:4dab with SMTP id 5a478bee46e88-38d675e4e36mr22810691eec.27.1798898562771;
        Sat, 02 Jan 2027 06:02:42 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm93678492eec.23.2027.01.02.06.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:02:42 -0800 (PST)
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
Subject: [PATCH v5 4/4] leds: rgb: Add driver for SPI driven WorldSemi WS2812B LEDs
Date: Sat,  2 Jan 2027 19:32:13 +0530
Message-ID: <20270102140204.c890994975fe298c@lapis-mainline>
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

A WS2812B, also known as NeoPixel, reads one bit from each pulse on its
data line and tells a one from a zero by how long the line stays high.
Generate these pulses on the MOSI line of an SPI controller, with four
SPI bits for each data bit, 1100 for a one and 1000 for a zero, so that
the high and low times fit the current WS2812B datasheet at a clock of
3.0 to 3.2 MHz.

A part of a chain cannot be addressed on its own, so ws2812b_set()
encodes the three colour bytes of one LED into a buffer that holds the
whole chain and sends that buffer with spi_write(). The buffer starts and
ends with 1024 zero bits, which keep the line low for longer than the
280 us reset time, also when the controller leaves MOSI high while it is
idle. The chain reaches to the highest position that the devicetree
describes, and a position without an LED is sent as dark.

Register one multicolor LED for each part. Its subleds are in the order
red, green and blue, because led_mc_set_brightness(), which triggers use,
copies the colour values by position. Green comes first only in the
buffer.

This is based on the driver that Chuanhong Guo posted in 2022.

Link: https://lore.kernel.org/r/20221212045558.69602-4-gch981213@gmail.com
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 MAINTAINERS                     |   1 +
 drivers/leds/rgb/Kconfig        |  12 ++
 drivers/leds/rgb/Makefile       |   1 +
 drivers/leds/rgb/leds-ws2812b.c | 220 ++++++++++++++++++++++++++++++++
 4 files changed, 234 insertions(+)
 create mode 100644 drivers/leds/rgb/leds-ws2812b.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 7cf298e2522d..f57dcf6e37dd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -31042,6 +31042,7 @@ M:	Utsav Balar <utsavbalar1231@gmail.com>
 L:	linux-leds@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml
+F:	drivers/leds/rgb/leds-ws2812b.c
 
 WWAN DRIVERS
 M:	Loic Poulain <loic.poulain@oss.qualcomm.com>
diff --git a/drivers/leds/rgb/Kconfig b/drivers/leds/rgb/Kconfig
index 309282ea7401..06ff63a7245d 100644
--- a/drivers/leds/rgb/Kconfig
+++ b/drivers/leds/rgb/Kconfig
@@ -151,4 +151,16 @@ config LEDS_MT6370_RGB
 	  This driver can also be built as a module. If so, the module
 	  will be called "leds-mt6370-rgb".
 
+config LEDS_WS2812B
+	tristate "WorldSemi WS2812B (NeoPixel) RGB LEDs on SPI"
+	depends on SPI
+	help
+	  This option enables support for WorldSemi WS2812B RGB LEDs, also
+	  known as NeoPixel. The LEDs form a chain on one data line, which has
+	  to be connected to the MOSI line of an SPI controller. The controller
+	  has to send all bytes of a transfer without a pause.
+
+	  This driver can also be built as a module. If so, the module will be
+	  called leds-ws2812b.
+
 endif # LEDS_CLASS_MULTICOLOR
diff --git a/drivers/leds/rgb/Makefile b/drivers/leds/rgb/Makefile
index 0e35bf16d615..798df616705f 100644
--- a/drivers/leds/rgb/Makefile
+++ b/drivers/leds/rgb/Makefile
@@ -12,3 +12,4 @@ obj-$(CONFIG_LEDS_PWM_MULTICOLOR)	+= leds-pwm-multicolor.o
 obj-$(CONFIG_LEDS_QCOM_LPG)		+= leds-qcom-lpg.o
 obj-$(CONFIG_LEDS_S2M_RGB)		+= leds-s2m-rgb.o
 obj-$(CONFIG_LEDS_MT6370_RGB)		+= leds-mt6370-rgb.o
+obj-$(CONFIG_LEDS_WS2812B)		+= leds-ws2812b.o
diff --git a/drivers/leds/rgb/leds-ws2812b.c b/drivers/leds/rgb/leds-ws2812b.c
new file mode 100644
index 000000000000..c32c020d7483
--- /dev/null
+++ b/drivers/leds/rgb/leds-ws2812b.c
@@ -0,0 +1,220 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * WorldSemi WS2812B (NeoPixel) RGB LED driver using SPI
+ *
+ * Copyright 2022 Chuanhong Guo <gch981213@gmail.com>
+ * Copyright (c) 2026 Utsav Balar
+ *
+ * The parts are chained on one data line and take one bit from each pulse on
+ * it. A long pulse is a one and a short pulse is a zero. The MOSI line of an
+ * SPI controller makes these pulses with four SPI bits for each data bit:
+ *
+ *   data bit   SPI bits   data line, at 3.2 MHz
+ *
+ *                          __
+ *       0        1000     |  |______|    312 ns high, 937 ns low
+ *                          ____
+ *       1        1100     |    |____|    625 ns high, 625 ns low
+ *
+ * A part takes 24 bits, most significant bit first, and passes on what follows
+ * to the next one. The chain takes over the new colors once the line stays low
+ * for 280 us.
+ */
+
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/device-id/of.h>
+#include <linux/device-id/spi.h>
+#include <linux/led-class-multicolor.h>
+#include <linux/leds.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/property.h>
+#include <linux/regulator/consumer.h>
+#include <linux/spi/spi.h>
+
+#include <asm/byteorder.h>
+
+#include <dt-bindings/leds/common.h>
+
+#define WS2812B_NUM_COLORS	3
+#define WS2812B_MAX_LEDS	1024
+
+/*
+ * 1024 zero bits hold the line low for at least 300 us. They are sent before
+ * the colors too, because MOSI may idle high between two transfers.
+ */
+#define WS2812B_RESET_WORDS	32
+
+struct ws2812b_led {
+	struct led_classdev_mc mc_cdev;
+	struct mc_subled subled[WS2812B_NUM_COLORS];
+	/* The part's words in the SPI buffer, one for each color */
+	__be32 *wire;
+};
+
+struct ws2812b {
+	struct spi_device *spi;
+	/* Protects buf, which all LEDs share */
+	struct mutex lock;
+	__be32 *buf;
+	size_t buf_size;
+	unsigned int num_leds;
+	struct ws2812b_led leds[] __counted_by(num_leds);
+};
+
+/* Triggers set the colors by position, which they take to be red, green, blue. */
+static const unsigned int ws2812b_colors[WS2812B_NUM_COLORS] = {
+	LED_COLOR_ID_RED, LED_COLOR_ID_GREEN, LED_COLOR_ID_BLUE,
+};
+
+/* The word of each color on the wire, where green comes first */
+static const unsigned int ws2812b_words[WS2812B_NUM_COLORS] = { 1, 0, 2 };
+
+static __be32 ws2812b_encode(u8 value)
+{
+	u32 wire = 0;
+	int bit;
+
+	for (bit = 7; bit >= 0; bit--)
+		wire = wire << 4 | (value & BIT(bit) ? 0xc : 0x8);
+
+	return cpu_to_be32(wire);
+}
+
+/* A single part cannot be addressed, so send the colors of the whole chain. */
+static int ws2812b_set(struct led_classdev *cdev, enum led_brightness brightness)
+{
+	struct led_classdev_mc *mc_cdev = lcdev_to_mccdev(cdev);
+	struct ws2812b_led *led = container_of(mc_cdev, struct ws2812b_led, mc_cdev);
+	struct ws2812b *ddata = dev_get_drvdata(cdev->dev->parent);
+	unsigned int i;
+
+	guard(mutex)(&ddata->lock);
+
+	led_mc_calc_color_components(mc_cdev, brightness);
+	for (i = 0; i < WS2812B_NUM_COLORS; i++)
+		led->wire[ws2812b_words[i]] = ws2812b_encode(led->subled[i].brightness);
+
+	return spi_write(ddata->spi, ddata->buf, ddata->buf_size);
+}
+
+static int ws2812b_register_led(struct ws2812b *ddata, struct fwnode_handle *node)
+{
+	struct led_init_data init_data = { .fwnode = node };
+	struct device *dev = &ddata->spi->dev;
+	struct ws2812b_led *led;
+	unsigned int i;
+	u32 cascade;
+	int ret;
+
+	ret = fwnode_property_read_u32(node, "reg", &cascade);
+	if (ret)
+		return dev_err_probe(dev, ret, "%pfwP: no position in the chain\n", node);
+
+	if (cascade >= ddata->num_leds || ddata->leds[cascade].wire)
+		return dev_err_probe(dev, -EINVAL, "%pfwP: position %u is used twice or above %u\n",
+				     node, cascade, WS2812B_MAX_LEDS - 1);
+
+	led = &ddata->leds[cascade];
+	led->wire = &ddata->buf[WS2812B_RESET_WORDS + cascade * WS2812B_NUM_COLORS];
+
+	for (i = 0; i < WS2812B_NUM_COLORS; i++)
+		led->subled[i].color_index = ws2812b_colors[i];
+
+	led->mc_cdev.subled_info = led->subled;
+	led->mc_cdev.num_colors = WS2812B_NUM_COLORS;
+	led->mc_cdev.led_cdev.flags = LED_CORE_SUSPENDRESUME;
+	led->mc_cdev.led_cdev.brightness_set_blocking = ws2812b_set;
+
+	ret = devm_led_classdev_multicolor_register_ext(dev, &led->mc_cdev, &init_data);
+	if (ret)
+		return dev_err_probe(dev, ret, "%pfwP: failed to register the LED\n", node);
+
+	return 0;
+}
+
+static int ws2812b_probe(struct spi_device *spi)
+{
+	unsigned int num_leds = 0, num_words, i;
+	struct device *dev = &spi->dev;
+	struct ws2812b *ddata;
+	u32 cascade;
+	int ret;
+
+	/*
+	 * The chain reaches to the highest position that is described, also with
+	 * parts missing below it. ws2812b_register_led() reports bad positions.
+	 */
+	device_for_each_child_node_scoped(dev, node) {
+		if (!fwnode_property_read_u32(node, "reg", &cascade) && cascade < WS2812B_MAX_LEDS)
+			num_leds = max(num_leds, cascade + 1);
+	}
+
+	ddata = devm_kzalloc_flex(dev, *ddata, leds, num_leds);
+	if (!ddata)
+		return -ENOMEM;
+
+	ddata->num_leds = num_leds;
+	ddata->spi = spi;
+	dev_set_drvdata(dev, ddata);
+
+	/* devres memory is aligned for DMA */
+	num_words = num_leds * WS2812B_NUM_COLORS + 2 * WS2812B_RESET_WORDS;
+	ddata->buf = devm_kcalloc(dev, num_words, sizeof(*ddata->buf), GFP_KERNEL);
+	if (!ddata->buf)
+		return -ENOMEM;
+	ddata->buf_size = num_words * sizeof(*ddata->buf);
+
+	for (i = WS2812B_RESET_WORDS; i < num_words - WS2812B_RESET_WORDS; i++)
+		ddata->buf[i] = ws2812b_encode(0);
+
+	ret = devm_mutex_init(dev, &ddata->lock);
+	if (ret)
+		return ret;
+
+	ret = devm_regulator_get_enable(dev, "vdd");
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable the vdd supply\n");
+
+	/* The parts keep their colors for as long as they have power. */
+	ret = spi_write(spi, ddata->buf, ddata->buf_size);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to turn the chain off\n");
+
+	device_for_each_child_node_scoped(dev, node) {
+		ret = ws2812b_register_led(ddata, node);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static const struct of_device_id ws2812b_of_match[] = {
+	{ .compatible = "worldsemi,ws2812b" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ws2812b_of_match);
+
+static const struct spi_device_id ws2812b_spi_id[] = {
+	{ "ws2812b" },
+	{ "xl-3210rgbc-ws2812b" },
+	{ }
+};
+MODULE_DEVICE_TABLE(spi, ws2812b_spi_id);
+
+static struct spi_driver ws2812b_driver = {
+	.driver = {
+		.name = "ws2812b",
+		.of_match_table = ws2812b_of_match,
+	},
+	.probe = ws2812b_probe,
+	.id_table = ws2812b_spi_id,
+};
+module_spi_driver(ws2812b_driver);
+
+MODULE_AUTHOR("Utsav Balar <utsavbalar1231@gmail.com>");
+MODULE_DESCRIPTION("WorldSemi WS2812B LED driver using SPI");
+MODULE_LICENSE("GPL");
-- 
2.98.0

