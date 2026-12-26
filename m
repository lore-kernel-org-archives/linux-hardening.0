Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248427;
	b=mcobrAmUn2YBP4iRrigvFHHeKxDu/qQXmXQbfcbvBK7oPfzuwnntCwb5EHRM3puII/Dr
	 ygrhh4UR1iRQvcliTX/dI6F74fecf+7w2CfQrxIXzMBP3lKaxK9SMF87DINOabjBpKnH9
	 FMPlzC1FOj0LfZ5LHChB5JrcuxhdyShKfiouABu4JHWYqh6HPTW2ohIejdsrfcFkWy3+E
	 iL2w2OHZQTapaSdF4SgazMYzgj3x6J+HVHwAlX06nFePn9SpC2eUKhh5HSpxrLuFP8T9A
	 NwjTRFQz9gx9BzVpyPLUKnwTAatSxRve4aosM8K039eLpybY1dYasvoy0Tun+Ub/cpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c24ouE+M4pJ96XvH92gm4ur6WHRLeG5ExowyMqLAatQ=;
	b=Ez3rOggeUWS/cv+jj0UldLvNe51CpdlEBYRMikp8yisKaqnm5sEKb3qWL5QPuEX/GSb2
	 Zz5CVwgJmJugHS7w/4t7Wgj4op7f+E7zu/1moKHvD8N9DiVQl8Vm0R5STXgBfzbFb0Zla
	 SOXZ+fnVIa2FFoS+rtappKwMdrnwdPZqrrLO6qc3ggbna6a6HONFQwQIpwwCputUM5Wy+
	 BLZ/DGUBrcSy7wq2WgnFczXm7oz056RQHhA5OlSgXLYIjkFs83gFZDwahLGfJwFS8+2LF
	 uCDfEQdtWaGZ03EXqIo4qyo8N/B3+1VP6bj8XzvTaXxkpbCT7tMa83b/ij8eHsCNQBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ILsbzXtj;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B3F606A322
	for <linux-hardening@vger.kernel.org>; Sat, 26 Dec 2026 01:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B3F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ILsbzXtj
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92106d5371dso51402166d6.1
        for <linux-hardening@vger.kernel.org>; Fri, 25 Dec 2026 17:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798248426; x=1798853226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c24ouE+M4pJ96XvH92gm4ur6WHRLeG5ExowyMqLAatQ=;
        b=ILsbzXtjasNOZ2SIO1irWUvNGjhisA81jgISjXuCMm87T/eHk85gx25M2gOTNQ/9r0
         OoxS4h0khIDgCT9Bt8JOjpb9rQmrwj/cocuBBRz0ou5155mebXgBMOx7hPqbaJn0fzcT
         joXqRpgM8fPbD8NRsZmXcJ80JQM8DLih8EEGkpFKrHOTrMwX40hVKC726WOGVA5NPPkS
         voeS6hjwBgZ3LVRbSUR38LEmNwaslVDlnZqknl/0iBG5lAJWi0RNmBBuA+vAbtclgI7d
         zE40VfcNqiv61Znv7yseFGrldosN8U69bG9/fsvfEqxk3I85f1lK5o7u/tTbaQH8mLmY
         fN9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248426; x=1798853226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c24ouE+M4pJ96XvH92gm4ur6WHRLeG5ExowyMqLAatQ=;
        b=abHK+qUxPrEK4AhiIHhBTfMWzYn1JQfmP62HqVoCYS3AULAZM4ZzsZIIHsJ7XX9oh5
         JVztgqO19T54dZetWutVRqdorU+R6p6c1cUA04i8YTuVlwyTLkzQSQvQ4SAg5OyIEx5/
         LaYYHwYXlpkUu18U5K+TxW0GP8HrA9Y3Lcwm3xyA7y5wikUIlNJVyRmIQgW40yMlJDa+
         br08C/S0x7gZbpSYg/R7XA/45CHAlP7heE0uEfHJtgpDHL9mw9RX4jj3LZpBP7WfhzjU
         07NqkhEFBCgCvkjcbmrpIwO7YkWvUHA00v/pe2M/6sq+TjCjQenUthADIk7XWNBpRAmK
         5/qg==
X-Forwarded-Encrypted: i=1; AL+hErF6NKZObx5edpOLrIyTfsRsmWB5bJ8V9J44KrrwHS8vp2Y/j4RtGb451Jeyx1qPSqPytbJyjctuEaHa3Cfk+bE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOT6xIO2I0wSQPOfaXvKonhy/KiH3tIdfDhmMHYrCSEa3WYbeN
	F2KDcuy5Z31M9uq5pfpMddD0U4RFgVQ83R4krzYqLgAFvhnnzXzEZQdAXURmldt6V5A=
X-Gm-Gg: AZFdTZetp0Nqi4WzUpRaKbO4PzAXps217sp7N6yA3FUmccOZcUZltXHuaoludHWw4Qi
	ZmLnhGIxomrKloMK0+4m13ryQxPItYuTarqXpdFFGI3NnvrKhvRg2eJmZdU3o1j0gWwhmcZTENI
	1YJzl+lfNp8xYPp1SjolYkwjD4Qa4DzXiG5AZHOsIzTLHmUljpI8taewuqNfYLvDT3vWoK/JioT
	VBRYEvrNLYffEezXQd3Bz11LFE9RogbsNSxYNawUaVrpu6Dzs+n6ar+MdVbcKnXuTcRaJgn1z1x
	NgRjq+gl+7OkN1+32ETzmLeHJ8VEf+i6ccBxmOKQPDE4CqMSylj4ui6SKmS1M199cTgjIsWbgUw
	uJpGpX1eH3FOrx0+66MLJ6BB+or33x/Q5aGZOU8kVyY9MQtwRUUlC+Gw6igIhOz55/3rw2jF8IO
	/Kn0x5T48cQYXtv7TStcKr8hK9N+yuCmBzoSsfhOptEeI9N2d5wSg64UUjT1Chw1916bcoGTOBC
	WSihMmlwNotz0HqV4Zl1Kmfh9BLtgJOhM5vBO1HxXMqzRQqS93AV8ohJBSEopNr76iuE9aeVkF3
	YmcSYUV02YQYGRC0WAqc/+E+rCU=
X-Received: by 2002:ad4:5de1:0:b0:924:729e:afba with SMTP id 6a1803df08f44-9249fdc7b36mr221170586d6.10.1798248426152;
        Fri, 25 Dec 2026 17:27:06 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92490207a86sm139087596d6.37.2026.12.25.17.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:27:05 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Aleksandrs Vinarskis <alex@vinarskis.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Tobias Heider <tobias.heider@canonical.com>,
	Val Packett <val@packett.cool>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v9 0/3] Introduce EC driver for Snapdragon X1E based Dell XPS 13 9345
Date: Fri, 25 Dec 2026 20:27:02 -0500
Message-ID: <20261226012702.13779-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
References: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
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

On Mon, 07 Dec 2026 12:07:09 +0900, Aleksandrs Vinarskis wrote:
> This series adds Embedded Controller (EC) driver for Dell XPS 13 9345.

Thanks for doing the teardown and settling the thermistor map.

I tested v9 on my XPS 13 9345 (BIOS 2.15.0) on v7.4-rc5 with the merged
board thermal zones (1738fe52e5fd) carried alongside; 1/3 and 2/3
applied verbatim and 3/3 applied after re-contexting the pinctrl hunk
against a local camera carry.

1. Probe, IIO labels, and thermal zones: clean.

   dell_xps_ec probes and binds to i2c5 (0x3b) with no dmesg warnings
   or missing-thermistor messages, and b94000.i2c polls steadily
   (~90-100 IRQ/s). All seven in_temp*_label entries match your
   teardown table and read within 0.025 C of sys-therm1..7:

     in_temp330  lpddr5_therm             40.241 C  (sys-therm1: 40.266)
     in_temp331  sys_therm2               35.114 C  (sys-therm2: 35.108)
     in_temp324  vph_pwr_therm            41.534 C  (sys-therm3: 41.541)
     in_temp325  usb_charger_right_therm  35.084 C  (sys-therm4: 35.090)
     in_temp326  ssd_conn_therm           36.309 C  (sys-therm5: 36.303)
     in_temp327  vreg_rtmr0_1p8_therm     32.295 C  (sys-therm6: 32.283)
     in_temp328  keyboard_therm           40.228 C  (sys-therm7: 40.228)

2. Lid-close interrupt on TLMM 66 (IRQ_TYPE_LEVEL_LOW + IRQF_ONESHOT):
   not an infinite storm, but a tight burst on every lid transition.

   With handle-lid-switch inhibited and /proc/interrupts sampled every
   second across a 14 s lid-closed hold:

   - lid closed:  0 -> 856 in < 1 s, then flat at 856 while closed;
   - lid opened:  856 -> 1330 (+474) in < 1 s, then flat.

   By comparison, gpio-keys on TLMM 92 counted 2 interrupts total (one
   close, one open). A later lid-closed suspend/resume cycle counted
   1,169 on the EC line. So the EC deasserts EC_INT_N on its own after
   a short active-low pulse, which keeps it from locking up the system,
   but returning IRQ_HANDLED from the stub handler without clearing the
   EC event causes Linux to re-enter the threaded handler several
   hundred times per transition. Either acknowledging the event in the
   handler, switching the trigger type, or deferring the IRQ request
   until event handling is implemented would avoid that.

3. Suspend/resume and key-wake behavior:

   The 0xb9 suspend/resume command works well: the capacitive touch row
   goes dark in deep suspend and comes back cleanly on resume (0.31 s
   suspend, 0.71 s resume). Over a 29-minute lid-closed deep-sleep run
   on battery (with USB host wakeups disabled and local RPMh clock
   fixes), adding dell-xps-ec cut total drain by ~0.18 W (0.78 W down
   to 0.60 W, 290 mWh over 1747 s asleep).

   The key-wake shutdown from v6 is unchanged on v9: waking from
   lid-open deep suspend with spacebar delivers no event on the i2c-hid
   keyboard, while pm8941-pwrkey emits a short KEY_POWER press/release
   that triggers logind's default HandlePowerKey=poweroff when no
   desktop holds the power-key inhibitor. Holding
   "elogind-inhibit --what=handle-power-key" blocks the shutdown and
   resumes cleanly; lid-open wake via SW_LID is unaffected.

Holding off on Tested-by for now because of (2) and (3), but happy to
retest v10 once those are settled.

Best,
Liviu
