Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952264;
	b=A7FPi2MzckxrP0d8UBduwL7eMR9UODXHdIS2ysUBG4uPXsi1TqKJ6098NNyWfrDHJXnC
	 mC6VVS+nnr4SLbn7oVIZpCyR5RKa20vkDAU5aaINSkPgwM20fY9mV9GJi8qXjZhCPwCmW
	 3nHD/VPXCOUWFy09kf2O3cvicER+uHQGjiYowXO7a8lFoQtVTGwWv2hiiQgK3DoyByZdH
	 YYcikb+RxB5w25FRp7BKzpVSPFD2KslAwHoJWqHG/dEuRkSyJ2o59vMk0zB2rZyCRCBKj
	 li+3qCZluHBEuT852STf98rxT1j7btKDnxST0ExCJmGrNne2gPvUOSd2fAd5U3X+fRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ddxZsXCeqw+0jgWQucJqtSUk4G/D5iTjYdy3ouKrvMI=;
	b=SYChz3B6EVFdO5RT0ghSiQv028U9Ln6q6BdKOaCSzzNI1x2f5N5/eulzm1XfdpqiLVWb
	 0/FkGYZvvQMHqiK9+mLCJ+xvWxfbV9q8Vgsc6SlYHyxPy5hDzwQUJGunbuKmWLpu0B0Cn
	 yE9kJmVw70IN24x7MmAVvwg68od8c3PCEjJrdrS00x2s7bhgUtsR47g05HenzyI48xVvS
	 ktfI9VH/5lvSJ0GmWzbywcO8471B62eQDew+lo9v2ylb95WAH7UvDGK/WZ4wHehYRi7nc
	 3+uoo3Mwwk2g/zZYGWvPDKWpAUAs7d5neW3O3hEAaCHG1KyezA5Nz4dRqaWEs3xWyog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qXtszEpA;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F76E60A3834
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 11:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F76E60A3834
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qXtszEpA
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49412eb1474so6273342f8f.3
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 03:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952253; x=1796557053; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddxZsXCeqw+0jgWQucJqtSUk4G/D5iTjYdy3ouKrvMI=;
        b=qXtszEpAttGFNfablC9IInPaVOiphwY8L5TeOX0NB+s5mo5MmCQmpR/BMU19a0QiSB
         OvoQFdKDAAQ1BfacI5DhkdyE94iZg4VpxCo3DFEoZX4FFfvVdNTp41sSm0FZBRzLuatX
         /Rq9sPsrUdSptRd0dynE0frwt2XACWGCKS2YvmRuj6HjbU20P+c0HoIO7INlRn2fvP3B
         k4h7tqripw8SxoesHIdyKW8+5mEvbQodxn5X1X1W4mECoeQXYZZhT2JRyjlgjEllVrRC
         CkOYTsVWKjTK/S9hpv76i2/57fHW9QBm7PQ+vBwKsHaKXoOHCx0tzplRYsRRkFURbXlO
         +xFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952253; x=1796557053;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddxZsXCeqw+0jgWQucJqtSUk4G/D5iTjYdy3ouKrvMI=;
        b=YpBz7VE4lRyenAXOUML5FLqRK8eZ32PVykyyogqotEWJufr2WCe5pV48akUI5WTUrN
         ojbl85wNLP+PtRWbJ/5FT2CIC3+5g4bPE3fTeU9ztjlUhW1ufyS7LHTWU8Kys7GBctu9
         VEgJiPdl4FkLoM2GZTLQg+vApMVLKkQitPkZFpTqd/sZucrWrNs2GVvsfj1tn2HguX9A
         WidI2AgKTzK/QXPCSYSei7yRVDXh/LeVxCYP1rqEChzvl1Wzq6ogv94+2HTnb7m1LXh/
         SkYzJMkDLi+wfZPrQimb4BUPuVKqcVVOEiZeFJb8MKFcn5eA1tLFoVHXvayB4exFa/lC
         zFxA==
X-Forwarded-Encrypted: i=1; AL+hErGSU8TNrAw0HBBVBriKmWpoGY8qkaMLuRVN3XP45WRrPomhlG49F9LRBUTTdK6iBEnBK8amGZH4cQY5S/kD8u4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vRkhy/HKb9Y8I5w0Q5/IeVS9FQZ2EL9gTv3vbHVr6ZNQbF8NC
	fi4wNpcqxeeoHna1r4zA0dlws+M2wkl+sjawutfUOoNGLlJPVB1WJztJ9ZuESkTvC2s=
X-Gm-Gg: AZFdTZdYinT4lRM4j5jzEQeZmmUbu8IXAvAm0Hjad+aiTgBb7NO1qkMRYRfJdzwxGPo
	/PTUXCFVJemYk0l5PJYyn2BmuIOJ7b4B5brl1RQG4Dc1mdct+cyRCdsRdR/wghqccEeKl3Vpao1
	JyCNlePLf79nCyOPExrnJZzEjjMigoRE/RsG8narhCl6AbTxrpqYoL5PWlvlq/JjDrp5Jkrk1Ft
	4+zb/V/rbhdGQ83WgWB9RysDIH7FkSclNp2UTewUPeLlc92G7DEGsDW3EuX7wOsUQ+t4Xy/IqzY
	RoCdssgLFAx/SeZN5gUR4Pn4rLuTdjMK3aabBd6FPfmtW5FG9y/s/yj/UPB34R4tDvk7Yl6xM/F
	EN+fm/JGSIE8nEI03+A6gH0Vtd8lwDTzS++aX3MnWsjQ6nLZR42ZbzSUKk4Qa8xDgT/c7wmKmm3
	7xWhABXjieZVYTflkcZzpCXDKUi6mAWWbiTOd7yut22Ed2UQIu4OTrf3896/zaNP9HVSeplwHm8
	EYd+L/X9oET7KdJIucQy5oy/sum6eTTth1Jo3cslORbKJUePg6Ev9Qno/OKPKC2QqszOnoD33YZ
	vocXsdZoX17/bSul8Ib8CddXu27PJzqkb2xLx97xBuybtcxUiR0HrGeha9ak5BC2FiIgwyjq2cn
	996R9iWxaCKwwyYt5cnz57Fts1PvUwCAy+h/yLGGlj8g/gZN/n71TOANWm8HPRQ/8DfypXGA=
X-Received: by 2002:a05:6000:4a0e:b0:48b:451:4f19 with SMTP id ffacd0b85a97d-4abb7971c1dmr56505853f8f.51.1795952252982;
        Sun, 29 Nov 2026 03:37:32 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:32 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:46 +0100
Subject: [PATCH v4 13/14] arm64: dts: ti: k3-j722s: Add the AUX L2 SRAM and
 DRU regions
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
Message-Id: <20261129-thames-v4-13-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

The DRM accel Thames driver maps each core's auxiliary L2 SRAM and the
DRU's channel registers into the Contexts it creates, so the DSP nodes
carry these two regions besides the L2 SRAM, and the bus gains ranges
for them. The auxiliary L2 is 256 KiB of SRAM in a 512 KiB aperture; a
read past it faults, so the reg entry covers the SRAM only.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
---
 arch/arm64/boot/dts/ti/k3-j722s-main.dtsi | 16 ++++++++++++----
 arch/arm64/boot/dts/ti/k3-j722s.dtsi      |  4 ++++
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi b/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi
index 5a5b9a1bfd9e..b6c951a1dd74 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi
@@ -385,10 +385,16 @@ main_r5fss0_core0: r5f@78400000 {
 		};
 	};
 
+	/*
+	 * The auxiliary L2 is 256 KiB of SRAM in a 512 KiB aperture; a read
+	 * past it faults.
+	 */
 	c7x_0: dsp@7e000000 {
 		compatible = "ti,am62a-c7xv-dsp";
-		reg = <0x00 0x7e000000 0x00 0x00200000>;
-		reg-names = "l2sram";
+		reg = <0x00 0x7e000000 0x00 0x00200000>,
+		      <0x00 0x7f000000 0x00 0x00040000>,
+		      <0x00 0x7c460000 0x00 0x00020000>;
+		reg-names = "l2sram", "l2aux", "dru";
 		resets = <&k3_reset 208 1>;
 		firmware-name = "j722s-c71_0-fw";
 		ti,sci = <&dmsc>;
@@ -399,8 +405,10 @@ c7x_0: dsp@7e000000 {
 
 	c7x_1: dsp@7e200000 {
 		compatible = "ti,am62a-c7xv-dsp";
-		reg = <0x00 0x7e200000 0x00 0x00200000>;
-		reg-names = "l2sram";
+		reg = <0x00 0x7e200000 0x00 0x00200000>,
+		      <0x00 0x7f800000 0x00 0x00040000>,
+		      <0x00 0x7d460000 0x00 0x00020000>;
+		reg-names = "l2sram", "l2aux", "dru";
 		resets = <&k3_reset 268 1>;
 		firmware-name = "j722s-c71_1-fw";
 		ti,sci = <&dmsc>;
diff --git a/arch/arm64/boot/dts/ti/k3-j722s.dtsi b/arch/arm64/boot/dts/ti/k3-j722s.dtsi
index ca10c6904b69..6c0d2ee94290 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s.dtsi
@@ -185,6 +185,10 @@ cbass_main: bus@f0000 {
 			 <0x00 0x78500000 0x00 0x78500000 0x00 0x00008000>, /* MAIN R5FSS0 BTCM */
 			 <0x00 0x7e000000 0x00 0x7e000000 0x00 0x00200000>, /* C7X_0 L2SRAM */
 			 <0x00 0x7e200000 0x00 0x7e200000 0x00 0x00200000>, /* C7X_1 L2SRAM */
+			 <0x00 0x7f000000 0x00 0x7f000000 0x00 0x00080000>, /* C7X_0 L2 aux */
+			 <0x00 0x7f800000 0x00 0x7f800000 0x00 0x00080000>, /* C7X_1 L2 aux */
+			 <0x00 0x7c460000 0x00 0x7c460000 0x00 0x00020000>, /* C7X_0 DRU */
+			 <0x00 0x7d460000 0x00 0x7d460000 0x00 0x00020000>, /* C7X_1 DRU */
 			 <0x01 0x00000000 0x01 0x00000000 0x00 0x00310000>, /* A53 PERIPHBASE */
 			 <0x05 0x00000000 0x05 0x00000000 0x01 0x00000000>, /* FSS0 DAT3 */
 			 <0x06 0x00000000 0x06 0x00000000 0x01 0x00000000>, /* PCIe0 DAT1 */

-- 
2.54.0

