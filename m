Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291621;
	b=JieHTmcItIzw1qh/Ys17YiQ3jypbhuz8nOqFmDTGLfF4WvdsJ8yY0FQTDRSUb5USJf3d
	 wXhYc95wL0AtjCsJU5zHwGYcse+J9w2HyeNY0RtY/00jioRK8Cca2ud/EpJjwSQi3vAeX
	 ykzIGCDWDIBSeIkFPHH8vuXlVUEVasjvYCES6UWuZcZbAH7Igdt3q+6KitA3fVvSqv5JF
	 P9F1bpk/AuCbWAvJAJFYjNxxTn2Ter60LwmCWJwIg7fXANFJsaF3PkJ1h9wZ+Wn4LygcA
	 0BxZngyiAtyZmOZ4MptghQ3eBMh4pnX+bUh4GVgFSmXBjMcnYoGvRQYDEkqRc8WQ74A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291621;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jQJ1ov5M7q3JhkAeUMeBhcwIUf5879j7JCnrKiJUCqE=;
	b=0+8O2LZbOAlP1SvgI9tiWNOy6hQUZEkN2kdMTVqBnUq63SVPvqXOqC1rFlS9UTmNBENJ
	 PUxVMkfbVW5X8bVsUIXnDM+8VHke5HzEbhrq+u8T9j6JYGUvgzhegtW7HikcsJ7d0Vl2M
	 QB/eX6ENE0Sy+zv0oyg+3zFPZziSm8oLmP7IYxQYAmFCZCsOWTqCrjWupAJGTj8BW7euP
	 EUzCm9vV6V+jwmUGbwn4iINN+z4/SyCU/0x31wR9POyPyOph3pexQdazm+JluG8/clZdz
	 5xlWLSTtWbb/aH5mD/BiNVUts4bWDYBQK3pASvM6ANRc/wqpnxRd8ixzMxWe3dflUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vinarskis.com;
	spf=pass smtp.mailfrom=vinarskis.com;
	dkim=pass header.d=vinarskis.com header.i=@vinarskis.com header.a=rsa-sha256 header.s=protonmail3 header.b=rYQyhTe3;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789A2606A321;
	Sat, 26 Dec 2026 13:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 789A2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vinarskis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vinarskis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vinarskis.com header.i=@vinarskis.com header.a=rsa-sha256 header.s=protonmail3 header.b=rYQyhTe3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vinarskis.com;
	s=protonmail3; t=1798291616; x=1798550816;
	bh=jQJ1ov5M7q3JhkAeUMeBhcwIUf5879j7JCnrKiJUCqE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=rYQyhTe3KxJsXit+1WFiSepIdIWVAGnDB/YwLetkUqMBePCb40QKwtyxiNvIJsArQ
	 1WYI1NDpj1ryCSQyNYvSyq+VGfgrgXaYTUJC5PPQBJrlwHhazb6tHwZ4JFx5/ElsiX
	 UlNHPa3nSa44ja7gbLJxYXoeqHI1DvpQ7WuIXfgdN38G2/XYIsrqw6hklD8Nz19TZh
	 hRWE1wfsK5lJwfds2mDa9FkIm+xULcHVtIu4h35J3TbyC8j5e4ReCcSVQdR80GXciV
	 +jAdH4DMsXwbjyLSCArxAMmfg5my+CzSgnmGqfxubGdbabM/JaFdzOtZA2khsGDq30
	 N8kzIEuaxl2pw==
Date: Sat, 26 Dec 2026 13:26:48 +0000
To: Liviu Nicoara <lnicoara@thinkoid.org>
From: Aleksandrs Vinarskis <alex@vinarskis.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Kees Cook <kees@kernel.org>, "Gustavo A . R . Silva" <gustavoars@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Abel Vesa <abel.vesa@oss.qualcomm.com>, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Tobias Heider <tobias.heider@canonical.com>, Val Packett <val@packett.cool>, Neil Armstrong <neil.armstrong@linaro.org>, Stephan Gerhold <stephan.gerhold@linaro.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, linux-hardening@vger.kernel.org
Subject: Re: [PATCH v9 0/3] Introduce EC driver for Snapdragon X1E based Dell XPS 13 9345
Message-ID: <WNpYZMFw3WRGYisArRMKhtU1casAToXY4mj_J0dQ2VOJu9J6Bjh83YKUhUEVkOEpBLED9duvtugqe4edj_Yl_Lg0VEr5-4D5vnOdyRlW8AI=@vinarskis.com>
In-Reply-To: <20261226012702.13779-1-lnicoara@thinkoid.org>
References: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com> <20261226012702.13779-1-lnicoara@thinkoid.org>
Feedback-ID: 158356072:user:proton
X-Pm-Message-ID: a44b7ff33f1ec5c707ebfbdce94c0ec477b7de47
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable





On Saturday, December 26th, 2026 at 02:27, Liviu Nicoara <lnicoara@thinkoid=
.org> wrote:

> On Mon, 07 Dec 2026 12:07:09 +0900, Aleksandrs Vinarskis wrote:
> > This series adds Embedded Controller (EC) driver for Dell XPS 13 9345.
>=20
> Thanks for doing the teardown and settling the thermistor map.
>=20
> I tested v9 on my XPS 13 9345 (BIOS 2.15.0) on v7.4-rc5 with the merged
> board thermal zones (1738fe52e5fd) carried alongside; 1/3 and 2/3
> applied verbatim and 3/3 applied after re-contexting the pinctrl hunk
> against a local camera carry.
>=20
> 1. Probe, IIO labels, and thermal zones: clean.
>=20
>    dell_xps_ec probes and binds to i2c5 (0x3b) with no dmesg warnings
>    or missing-thermistor messages, and b94000.i2c polls steadily
>    (~90-100 IRQ/s). All seven in_temp*_label entries match your
>    teardown table and read within 0.025 C of sys-therm1..7:
>=20
>      in_temp330  lpddr5_therm             40.241 C  (sys-therm1: 40.266)
>      in_temp331  sys_therm2               35.114 C  (sys-therm2: 35.108)
>      in_temp324  vph_pwr_therm            41.534 C  (sys-therm3: 41.541)
>      in_temp325  usb_charger_right_therm  35.084 C  (sys-therm4: 35.090)
>      in_temp326  ssd_conn_therm           36.309 C  (sys-therm5: 36.303)
>      in_temp327  vreg_rtmr0_1p8_therm     32.295 C  (sys-therm6: 32.283)
>      in_temp328  keyboard_therm           40.228 C  (sys-therm7: 40.228)
>=20
> 2. Lid-close interrupt on TLMM 66 (IRQ_TYPE_LEVEL_LOW + IRQF_ONESHOT):
>    not an infinite storm, but a tight burst on every lid transition.

Hey,

>=20
>    With handle-lid-switch inhibited and /proc/interrupts sampled every
>    second across a 14 s lid-closed hold:
>=20
>    - lid closed:  0 -> 856 in < 1 s, then flat at 856 while closed;
>    - lid opened:  856 -> 1330 (+474) in < 1 s, then flat.
>=20
>    By comparison, gpio-keys on TLMM 92 counted 2 interrupts total (one
>    close, one open). A later lid-closed suspend/resume cycle counted
>    1,169 on the EC line. So the EC deasserts EC_INT_N on its own after
>    a short active-low pulse, which keeps it from locking up the system,
>    but returning IRQ_HANDLED from the stub handler without clearing the
>    EC event causes Linux to re-enter the threaded handler several
>    hundred times per transition. Either acknowledging the event in the
>    handler, switching the trigger type, or deferring the IRQ request
>    until event handling is implemented would avoid that.

Will check. I am not aware of the way to clear interrupt, as Windows
does not appear to do that. Fwiw may as well just not register
interrupt handler, but I need to validate it.

>=20
> 3. Suspend/resume and key-wake behavior:
>=20
>    The 0xb9 suspend/resume command works well: the capacitive touch row
>    goes dark in deep suspend and comes back cleanly on resume (0.31 s
>    suspend, 0.71 s resume). Over a 29-minute lid-closed deep-sleep run
>    on battery (with USB host wakeups disabled and local RPMh clock
>    fixes), adding dell-xps-ec cut total drain by ~0.18 W (0.78 W down
>    to 0.60 W, 290 mWh over 1747 s asleep).
>=20
>    The key-wake shutdown from v6 is unchanged on v9: waking from
>    lid-open deep suspend with spacebar delivers no event on the i2c-hid
>    keyboard, while pm8941-pwrkey emits a short KEY_POWER press/release
>    that triggers logind's default HandlePowerKey=3Dpoweroff when no
>    desktop holds the power-key inhibitor. Holding
>    "elogind-inhibit --what=3Dhandle-power-key" blocks the shutdown and
>    resumes cleanly; lid-open wake via SW_LID is unaffected.


It was unchanged because on my setup (GNOME) waking with spacebar
works fine, and the earlier reports did not make it clear what the
actual problem was. It was also tested on Thena platform by multiple
community members without such issue.

I looked into how `pm8941_pwrkey` events behave, and seems you are
right - after notifying EC of suspend, it appears to cause a
'power button' press on resume, which was not there previously.
I _assume_ difference in behavior is because GNOME handles
power button event differently and emitted key event on resume
does not actually have effect of power button press.

When sending wakeup sequence to EC, it attempts to wake up
the system (by sending "KPDPWR"? just a guess). The actual
power press even is definitely simulated, as it happens too fast:

```
Event: time 1798280557.276880, type 1 (EV_KEY), code 116 (KEY_POWER), value=
 1
Event: time 1798280557.276880, -------------- SYN_REPORT ------------
Event: time 1798280557.276886, type 1 (EV_KEY), code 116 (KEY_POWER), value=
 0
Event: time 1798280557.276886, -------------- SYN_REPORT ------------
```

Its a bit tricky; Cannot stop EC from attempting to wake the
system, nor can change anything in EC driver to ignore it. I
will look into pm8941-pwrkey driver (commit be8fc023ef64 looks
like it may have something to do with it) and will append the
series with patch there if applicable. If not, IMO it's not a
bug in the EC driver, but rather how the EC is designed to work,
now need to find a way around it.

Alex

>=20
> Holding off on Tested-by for now because of (2) and (3), but happy to
> retest v10 once those are settled.
>=20
> Best,
> Liviu
> 
