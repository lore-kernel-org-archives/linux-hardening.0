Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612865;
	b=wKaD0txe/NK97JXTZrZ1tWeJJ6rLL7uBU14p32HdEKJQEamY0c4+l6A8vqVRPYZnUkwt
	 YAciCEPY0VeMTTdIM195rB+xKPV6XUY2+/7zH5eh7/Cqa0XL+qAzaILKnRVDgKqLxNswC
	 Yw7b/yAd7PqIdvgVmnZUCwFc2mqJpXnJTsTDijooY+li4MfGim5KBpYwVU4S7dRZys+BC
	 SAq1ts/jAyvN7WxAESPFQrUP6RrOXNuMltObHCeAEPeDWYQyUH2TcOFvkZToKm9k194d3
	 clzD37J1bugtNXQcTnrNKb4O3WEBoXdXJItdsVey+eKIX0NEvVbNpBErK5A7w/ejpGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612865;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=v3qYhvEpfgjE3c12l4yPdy3U2u46IlHtfLOe1Ujqx7c=;
	b=Tnw9OsykHVvrzHb6Pz8a722ddFRCOtsiEKjctLB1XJcmlhv1bgMF7SogGv9sstecvUOb
	 /0X/VoSm5PKkkNhED/JkHgzPXqq+3vFR63e+/fXQdu5qZa/nl2LUYZtSVHxoul53rb12S
	 ozdCWvKgSdcUuJQhurf0BwJYgcKDWgYUJ8RjJiDy8OxIcLFRKFZKeFxNzd603YFaBIddw
	 pvQ5aZuPiqi2GqTXBapR+6HmxcPdve4rB4lowCcRB83Q+TFZmUVab6C/rMFzLom7zRzAB
	 huMpWQAn7V0WVUtiONGcOWjFVzXECAfhnGo+HJXqK1Ewk16cSb3PpvPlV4WdllG40TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vinarskis.com;
	spf=pass smtp.mailfrom=vinarskis.com;
	dkim=pass header.d=vinarskis.com header.i=@vinarskis.com header.a=rsa-sha256 header.s=protonmail3 header.b=kmWB+Egr;
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1198D606A31F;
	Mon,  7 Dec 2026 03:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1198D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vinarskis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vinarskis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vinarskis.com header.i=@vinarskis.com header.a=rsa-sha256 header.s=protonmail3 header.b=kmWB+Egr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vinarskis.com;
	s=protonmail3; t=1796612860; x=1796872060;
	bh=v3qYhvEpfgjE3c12l4yPdy3U2u46IlHtfLOe1Ujqx7c=;
	h=From:Subject:Date:Message-Id:To:Cc:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=kmWB+EgrYSAsM7i41RulPu0r6q0e402o9DzQ6x4onbt/rWZPvwDC++uv0ilr2LDOe
	 JX2lrhEJnHsdL8phwBJuRnXUWouW1ayAn7U3UV4adgYJVHub4fdDIQK+Sfn/70K+XN
	 qLcdOYQ2Pv9j2F173sTxcbVzqFfnMI3wPgzc2mAH/g+c0n27SU4v9I8aJShYUxNpCH
	 tDtHr6SpnfQZI/TE2GQR+mIA8bFCsuR6AZEqEJNiFEpyGuzYErB6YcWcud0e63kARA
	 kmyamLingT7OcBT/X8v2soz6t88lZKsDohvJ+o+IHpwgf548TTxsi/bu7MyIaZZyDs
	 UrH31x7c2fn3A==
X-Pm-Submission-Id: 4jjRq43SfJz1DDLh
From: Aleksandrs Vinarskis <alex@vinarskis.com>
Subject: [PATCH v9 0/3] Introduce EC driver for Snapdragon X1E based Dell
 XPS 13 9345
Date: Mon, 07 Dec 2026 12:07:09 +0900
Message-Id: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XSzWrDMAwH8FcpPs/D37F72nuMHWxZXs3atIuz0
 FH67nMS2MIw9Cgb/fQX6EYKDhkL2e9uZMApl3zua+GedgQOvn9HmmOtiWDCMCk5jXg80uulUCe
 VpggUdVIu8oDJcFLbLgOmfF3I17daH3IZz8P3MmHi8+uKKdbAJk4Z9clr8BCVC/gy5d4P5SOXZ
 zifyAxOYouoBiIqAq7rQIL3lqcWIv8Q20wiK+KSCjFor6OPLURtEddAVEWslczEEKDzvoXoX4Q
 z3kqiKyJ84ELbYBXwFmIeIWZBjPHSqIQdayHdBhGmgXTzOsICSsaDla6F2EeInZNoDgJCCmDgP
 3Jfj2jAz696juN6SST4grT+n/K43/V4HekyQjBVO+4/E3GloMgCAAA=
X-Change-ID: 20260331-dell-xps-9345-ec-e5f49d1bef61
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7348; i=alex@vinarskis.com;
 h=from:subject:message-id; bh=nF9eNmo8/JW/Yt4iQg6Qr5l2DNMjWEiReqj7XD1EsXw=;
 b=owGbwMvMwCX2dl3hIv4AZgHG02pJDNliSu8jj5wuu3hxtZ9SZckSs/S6Dn3PnPyG+gKjCrYKw
 69vrH91lLIwiHExyIopsnT/+ZrWtWjuWobrGt9g5rAygQxh4OIUgIkUizP8U9VrX8zR/jbxrYf8
 PqE9GetvOPxg2Pik/G7/p7ntGpvOz2f4K9p/2G7CWn5Vl71vLr7sLU85uM4gVWifuqG39Y+NN9f
 t5gcA
X-Developer-Key: i=alex@vinarskis.com; a=openpgp;
 fpr=8E21FAE2D2967BB123303E8C684FD4BA28133815

This series adds Embedded Controller (EC) driver for Dell XPS 13 9345.
While EC appears to control most of device's peripherals, particular
driver addresses power and thermal managment issues. Key operational
principle involves initial thermistor constants configuration followed
by a periodic reporting of these onboard thermistor values from across
the motherboard to the EC. The latter then handles fan ramp-up/
ramp-down internally. Suspend/Resume must be likewise propagated to EC
for power management.

The driver was developed primarily by analyzing ACPI DSDT's _DSM and
i2c dumps of communication between SoC and EC during various stages of
operation (bootup, suspend, resume).

With EC driver in place, the following issues are addressed:
1. Fans were not properly cooling the laptop, would kick in late and
   spin lazily, resulting in heavy throttling. With EC driver fans
   start sooner and hit high RPM under heavy load.
2. Fans were not stopping once SoC temperature dropped, they would keep
   slowly spinning irrespective of suspend and/or closed lid until the
   next powercycle. With EC driver shortly after SoC temperature drops,
   thermistors temperature drops, and fans ramp-down.
3. Keyboard and touch row backlight were not turning off during
   suspend - only lid close would power off the touch row. With EC
   driver behavior matches that of Windows, suspending device with lid
   open powers off the peripherals.

As thermistor readout depends on pmic's ADCs, this series introduces
EC driver and its schema, adds missing ADC to hamoa-pmics, and finally
adds thermistor and EC nodes to x1e80100-dell-xps13-9345.dts.

Additional findings:
- Max fan speed depends on Dell's power mode settings, configurable in
  BIOS or using Windows app (relies on ACPI-WMI). It appears best
  cooling performance is achieved under 'Ultra Performance' profile.
- When the said power mode is changed using Windows app, EC IRQ is
  triggered. Windows performs what appears to be thermistor contants
  readout, though its not obvious what it is used for.
- Given similarities between Dell XPS 13 series (codename 'tributo')
  and Snapdragon-based Latitude, Inspiron ('thena'), including matching
  EC address and response to suspend/resume command the EC driver can
  be likely used for both, though in-depth testing on 'thena' is
  required.

This series depends on QCOM SPMI PMIC5 Gen3 ADC [1], which was added to
`linux-next` for v7.1, but must be picked if this series to be backported.

[1] https://lore.kernel.org/all/20260209105438.596339-1-jishnu.prakash@oss.qualcomm.com/

Signed-off-by: Aleksandrs Vinarskis <alex@vinarskis.com>
---
Changes in v9:
- Rebase on latest linux-next
- Link to v8: https://lore.kernel.org/r/20261026-dell-xps-9345-ec-v8-0-251c2cbfbc6c@vinarskis.com

Changes in v8:
- Fixed missing semicolon, broken title. Apologies for the noise :(
  Relevant changelog in v7 below.
- Link to v7: https://lore.kernel.org/r/20261026-dell-xps-9345-ec-v7-0-828ce301b839@vinarskis.com

Changes in v7:
- Rebase on latest linux-next
- Fixed 1st, 2nd channels from AMUX3_GPIO, AMUX4_GPIO to AMUX1_GPIO,
  AMUX2_GPIO as per Michael Burch, Liviu Nicoara.
- Fixed sys_therm0..sys_therm6 to sys_therm1..sys_therm7. Initial
  convention was picked based on schematics. It is now changed to match
  most of the existing device-trees.
- Fixed dt-bindings schema to not use arch specific imports as per
  Rob Herring, sashiko.
- Adjusted thermistor label as per additional findings from reverse
  engineering investigation.
- Link to v6: https://lore.kernel.org/r/20261011-dell-xps-9345-ec-v6-0-2a66a364fe70@vinarskis.com

Changes in v6:
- Fix dts mistake due to rebase
- Link to v5: https://lore.kernel.org/r/20261011-dell-xps-9345-ec-v5-0-2ab1258b84c1@vinarskis.com

Changes in v5:
- Rebase on latest linux-next
- Re-schedule work if suspend fails as per Ilpo
- Fix comments as per Ilpo
- Link to v4: https://lore.kernel.org/r/20260809-dell-xps-9345-ec-v4-0-88306dbbc7aa@vinarskis.com

Changes in v4:
- Change to .data struct provided via compatible, which contains expected
  thermistor arrangement and magic init sequence to make it easier to
  support new systems as per Bryan
- Change milicelsius spelling, add newline, return as per Bryan
- Link to v3: https://lore.kernel.org/r/20260801-dell-xps-9345-ec-v3-0-9f4bdb5a5dad@vinarskis.com

Changes in v3:
- Rebase on latest linux-next
- Add Neil, Stephan to CC, as they worked on ADC for PMK8550
- Drop VADC for pmk8550 as it was already merged upstream
- Rename PMK8550 registers to use newly upstreamed headers for ADC5_GEN3
  in both dt-bindings, device-tree patches
- Rename ADC labels to have meaningful for user names as per Bryan
- Drop Dmitry's RB from last patch since it was almost completely changed
  now
- Link to v2: https://lore.kernel.org/r/20260404-dell-xps-9345-ec-v2-0-c977c3caa81f@vinarskis.com

Changes in v2:
- Update cover letter to indicate dependency on QCOM ADC series, only
  relevant for backporting
- Update description of dell_xps_ec_suspend: entering suspend does not
  necessarily ramp down the fans, if thermistors still report high temps
- Add die_temp/xo_therm to pmk8550 as per Konrad Dybcio
- Add missing header imports as per Ilpo Järvinen
- Add explanation for EC reset pin being reserved
- Fix device-tree: minor issues as per Konrad Dybcio
- Fix device-tree: alingment issues as per Konrad Dybcio
- Fix driver: alingment issues as per Bjorn Andersson
- Fix driver: handle temp value as 16bit register as per Ilpo Järvinen
- Fix bindigs: description and example as per Krzysztof Kozlowski 
- Link to v1: https://lore.kernel.org/r/20260401-dell-xps-9345-ec-v1-0-afa5cacd49be@vinarskis.com

To: Aleksandrs Vinarskis <alex@vinarskis.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Hans de Goede <hansg@kernel.org>
To: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
To: Kees Cook <kees@kernel.org>
To: "Gustavo A. R. Silva" <gustavoars@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org
Cc: linux-hardening@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org

---
Aleksandrs Vinarskis (3):
      dt-bindings: platform: introduce EC for Dell XPS 13 9345
      platform: arm64: dell-xps-ec: new driver
      arm64: dts: qcom: x1e80100-dell-xps13-9345: introduce EC

 .../embedded-controller/dell,xps13-9345-ec.yaml    |  90 ++++++
 MAINTAINERS                                        |   6 +
 .../boot/dts/qcom/x1e80100-dell-xps13-9345.dts     |  42 ++-
 drivers/platform/arm64/Kconfig                     |  12 +
 drivers/platform/arm64/Makefile                    |   1 +
 drivers/platform/arm64/dell-xps-ec.c               | 308 +++++++++++++++++++++
 6 files changed, 457 insertions(+), 2 deletions(-)
---
base-commit: 43e43ba26bd6085bf63c91fb6ea07fb4195b43ce
change-id: 20260331-dell-xps-9345-ec-e5f49d1bef61

Best regards,
--  
Aleksandrs Vinarskis <alex@vinarskis.com>

