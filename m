Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612891;
	b=l4e7WOM7WJi//X290Yn0hmPkapZYCHI2aLKH+9f2YOdjPYSQujv32xfc1G9+hEAsmPcb
	 +XhNjyUHEMhnHBk9dbu46S6r7l0XBdpP+/hxrQpjqcfIGP9VV9PtTV1j1rulZm4fXc/R7
	 g+AyyCkPfDB/VTHBhJ/L8iIf/tRBLEQpp4M6d1NcXBpc4mKbkj+FX3FJgMj05R8qfCg69
	 KSNN2ia7314+Zb+3wEc7XvRYeZkjBZgW/hnWw9b7rpwyowvogRSjsT+v9Vf3V2rq71aGD
	 DVuDfNLKJQEwP5y3WqTly8QW3EgpvW13RuFFn9lZ8yiVw0ybUH+0ZUGF7+N5z8DEkIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612891;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=enPvymRBTnWsSIbJ12vTBZ0qwhajtDE7XVjeMibzNa4=;
	b=xMLtXcmusFz1UOnaLeCT++Hr4Hxlp7WtgnLNY0LYFWQtsmVPI5YmLKHC/TrX+FyOpYyI
	 KYpYLtNgT+fd5Cyl/4jc+LulSTxky0f5NemA/t0zIcfpsFr8A5OodbQuk+IjXVz6IUEQK
	 ue/gU8dvVvFQHHoTBReWXXxSn5kscFBtgps+rGCZHg0IM2n1bkBzjji81oKuiE+cvQved
	 BG/lWzd+N0YTQayBDJrLEInmgIDzfZ+7ibcwO9T1ofpQfGWCovykIwJWnnpLPDesXEnqq
	 973lwYuLj1X3hG0qmNavxmF9Bpsg5kE/rWWk/L1b8si5YeR4Me9htN//HB5Ht1tl/7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vinarskis.com;
	spf=pass smtp.mailfrom=vinarskis.com;
	dkim=pass header.d=vinarskis.com header.i=@vinarskis.com header.a=rsa-sha256 header.s=protonmail3 header.b=NREBgOPz;
	arc=none smtp.remote-ip=109.224.244.108
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch [109.224.244.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E0E606A324;
	Mon,  7 Dec 2026 03:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E0E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vinarskis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vinarskis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vinarskis.com header.i=@vinarskis.com header.a=rsa-sha256 header.s=protonmail3 header.b=NREBgOPz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vinarskis.com;
	s=protonmail3; t=1796612888; x=1796872088;
	bh=enPvymRBTnWsSIbJ12vTBZ0qwhajtDE7XVjeMibzNa4=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=NREBgOPzRRvCbuOiXYbfHmLALpecCSOwfcoFj20b0UY/9nccdKZ8RT5PwZyGdCmUo
	 3B8GV5VBlsI4tk2eGWH+LciJxDrlt0ulFpWk98/hxnGNwwidJoZb6F9GO3PbVH2Qgb
	 6PLb2Z6cAPLxMgSuWM6G8AeruW/7vmqlaB8QG7Zd3yCvw+TK4TVBSoeVW9lY2yh4Rx
	 w3RFzna4+KvtqAWmxIAKLXLSK2P2Ewoi/8S/HPuYPZGzR6I2Wy9ANO53MBvZiYjxsU
	 nObHyU18SKajsgCfktKcN7KY0P7obvgcdNi70g4/BHTIASYF0fIn1N/VPrXNIvJA92
	 kGspLc3Qz4YyQ==
X-Pm-Submission-Id: 4jjRqf6jvpz1DDqv
From: Aleksandrs Vinarskis <alex@vinarskis.com>
Date: Mon, 07 Dec 2026 12:07:12 +0900
Subject: [PATCH v9 3/3] arm64: dts: qcom: x1e80100-dell-xps13-9345:
 introduce EC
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
Message-Id: <20261207-dell-xps-9345-ec-v9-3-682283292169@vinarskis.com>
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
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2765; i=alex@vinarskis.com;
 h=from:subject:message-id; bh=oGFiSkFB57Oto7BZ7EHVTHmTilmieAaHO6aVoQbIgfs=;
 b=owGbwMvMwCX2dl3hIv4AZgHG02pJDNliSu+/ZNht0ZrF9Iy94PiKyTMajDbOfO8j2PvgTcm3S
 zw7+z1/dZSyMIhxMciKKbJ0//ma1rVo7lqG6xrfYOawMoEMYeDiFICJXJZlZNicdDRz0wWWEP6d
 N1Z/mWfYG9p95EN06sLXJxjajxkbs65gZHhpEqNrK//HVllh07pgFb4PMQbFMyvfdVl4/D3pHVj
 MyA8A
X-Developer-Key: i=alex@vinarskis.com; a=openpgp;
 fpr=8E21FAE2D2967BB123303E8C684FD4BA28133815

Describe embedded controller, its interrupt and required thermal zones.
Add user-friendly labels for know thermal zones.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Aleksandrs Vinarskis <alex@vinarskis.com>
---
 .../boot/dts/qcom/x1e80100-dell-xps13-9345.dts     | 42 ++++++++++++++++++++--
 1 file changed, 40 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
index bb7d91ed08ba..e69a433e9f8b 100644
--- a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
+++ b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
@@ -898,8 +898,32 @@ retimer_ss0_con_sbu_out: endpoint {
 
 &i2c5 {
 	clock-frequency = <100000>;
-	status = "disabled";
-	/* EC @0x3b */
+	status = "okay";
+
+	embedded-controller@3b {
+		compatible = "dell,xps13-9345-ec";
+		reg = <0x3b>;
+
+		interrupts-extended = <&tlmm 66 IRQ_TYPE_LEVEL_LOW>;
+
+		pinctrl-0 = <&ec_int_n_default>;
+		pinctrl-names = "default";
+
+		io-channels = <&pmk8550_vadc ADC5_GEN3_AMUX1_GPIO_100K_PU(1)>,
+			      <&pmk8550_vadc ADC5_GEN3_AMUX2_GPIO_100K_PU(1)>,
+			      <&pmk8550_vadc ADC5_GEN3_AMUX1_THM_100K_PU(1)>,
+			      <&pmk8550_vadc ADC5_GEN3_AMUX2_THM_100K_PU(1)>,
+			      <&pmk8550_vadc ADC5_GEN3_AMUX3_THM_100K_PU(1)>,
+			      <&pmk8550_vadc ADC5_GEN3_AMUX4_THM_100K_PU(1)>,
+			      <&pmk8550_vadc ADC5_GEN3_AMUX5_THM_100K_PU(1)>;
+		io-channel-names = "sys_therm1",
+				   "sys_therm2",
+				   "sys_therm3",
+				   "sys_therm4",
+				   "sys_therm5",
+				   "sys_therm6",
+				   "sys_therm7";
+	};
 };
 
 &i2c7 {
@@ -1166,30 +1190,38 @@ rtmr0_1p8_reg_en: rtmr0-1p8-reg-en-state {
 
 &pmk8550_vadc {
 	channel@144 {
+		label = "vph_pwr_therm";
 		qcom,adc-tm;
 	};
 
 	channel@145 {
+		label = "usb_charger_right_therm";
 		qcom,adc-tm;
 	};
 
 	channel@146 {
+		label = "ssd_conn_therm";
 		qcom,adc-tm;
 	};
 
 	channel@147 {
+		label = "vreg_rtmr0_1p8_therm";
 		qcom,adc-tm;
 	};
 
 	channel@148 {
+		label = "keyboard_therm";
 		qcom,adc-tm;
 	};
 
 	channel@14a {
+		label = "lpddr5_therm";
 		qcom,adc-tm;
 	};
 
+	/* Between Left USB charging controller and SSD connector */
 	channel@14b {
+		label = "sys_therm2";
 		qcom,adc-tm;
 	};
 };
@@ -1272,6 +1304,12 @@ cam_indicator_en: cam-indicator-en-state {
 		bias-disable;
 	};
 
+	ec_int_n_default: ec-int-n-state {
+		pins = "gpio66";
+		function = "gpio";
+		bias-disable;
+	};
+
 	edp_bl_en: edp-bl-en-state {
 		pins = "gpio74";
 		function = "gpio";

-- 
2.55.0

