Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294809;
	b=pUaIBlyO55RxHdFgggu2sQDWu2HVgjFcj8JX1/CK2qLrfQ9FA26KQawyyjOnerLlfrp2
	 pGKvwXIQnIqIBf81qJWMr2GcPIGIUnYMNinhWWObHhfh8kNI/q5qmI2Z6YbhUY5I4cd4L
	 4c7DPHfONVnUGaNX6N5Hn7nFVe/TtXupqbieWBRnHQDLQ2RjQZVxu9zV6KbhCLYWLivw+
	 Pb/iBt3d1/NHMWFLmg+oxiNjRJm0O3zVPc2jCfrX50UAZp9sUacSCUwYgyKbFV4MkTTnP
	 B+8dPYFWjT4MPc1sfgZjRw02kFSphXju1f2BLImkn8ArF+TCcT21eXD+5KvsdmrsW+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294809;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=FXFIt1ZcNiolGFAfGp2fXz1N2/eeEFstnTi03NpC18A=;
	b=hsGjT226Myn4ol3qY6ugIteUaQSMIgSkBpQWWM9gaZ1XtWx+Wwg1WZCLzRm8W1KcHc6b
	 yMXystdM/5Qoyq30/8gjK3v2WEFoYkVHpMCJ/fUyXlzabZqSJBPzkhXJfnleiCai6096R
	 cee9G8NP3myw5w1ey3ksyh8+bUlNO6ZUqQ0cCEeoPckwly3TwuoDrNwe0S4eiSmQGNy6E
	 sg9FfbzRYNcfPiYm+jQ0SDqA+PmncQL7ZB5tFlp/Useiw/bKB85CyBoZySHfD622xJpvM
	 jfSZwnzdVb28zFmxZ7UFwgJFe2mBR4X4Pvjzszhj4Tt1HCUSkR8zOY17z0Tn0vmuOig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UybTi4ef;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350EF606A339;
	Thu,  3 Dec 2026 10:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 350EF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UybTi4ef
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E3DBCC0133F;
	Thu,  3 Dec 2026 10:46:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 665A660767;
	Thu,  3 Dec 2026 10:46:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CC87211EA04BD;
	Thu, 03 Dec 2026 11:46:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796294801; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=FXFIt1ZcNiolGFAfGp2fXz1N2/eeEFstnTi03NpC18A=;
	b=UybTi4eflF4xsfECjYh6vCkjYLQITA5rta8x3XuKmefafr+0DD8i3a5/1hP5waYHwFfSXB
	zh7uzunl54rxPvCZPlhu5/GvAMJ0nK0nr56uWH5rqLB8DEbhXHiB19T8b/f7JnOx+E13jx
	KwWYuOyQS+zAwP1GD/yLI6eQIbP+gJVQUE1/9w88M6IGhkmE5cNJbV6N9l6pGpl4H0qH9b
	LUpbIkJU2J0EtIGjjYyoWZCEOfVUl/fA+xi/y8MdkamEfi18CXqWNGJI80bI74Q+GkRgus
	qM+dK7QcFIgUlLQ/NV2+tS+6OtPaNb/iPe8yR2voeFPEnHvVS0Npmn/rzFbPDA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Srinivas Kandagatla <srini@kernel.org>,
  Tze Yee Ng <tze.yee.ng@altera.com>,  Richard Cochran
 <richardcochran@gmail.com>,  Jonathan Lemon <jonathan.lemon@gmail.com>,
  Vadim Fedorenko <vadim.fedorenko@linux.dev>,  Yuqiang Sun
 <izaiahsun@gmail.com>,  Amit Kumar Mahapatra
 <amit.kumar-mahapatra@amd.com>,  Luca Ceresoli
 <luca.ceresoli@bootlin.com>,  Bernhard Frauendienst
 <kernel@nospam.obeliks.de>,  "Gustavo A. R. Silva"
 <gustavoars@kernel.org>,  Kees Cook <kees@kernel.org>,
  linux-hardening@vger.kernel.org,  Arseniy Krasnov
 <AVKrasnov@sberdevices.ru>,  Boris Brezillon <bbrezillon@kernel.org>,
  Brian Norris <computersforpeace@gmail.com>,  Jernej Skrabec
 <jernej.skrabec@gmail.com>,  linux-arm-kernel@lists.infradead.org,
  linux-sunxi@lists.linux.dev,  Samuel Holland <samuel@sholland.org>,
  Chen-Yu Tsai <wens@kernel.org>,  David Woodhouse <dwmw2@infradead.org>,
  Thomas Gleixner <tglx@kernel.org>,  Vitaly Wool <vitalywool@gmail.com>,
  David Woodhouse <David.Woodhouse@intel.com>,  Russell King
 <rmk+kernel@arm.linux.org.uk>,  Mike Rapoport <rppt@kernel.org>,
  Alexandre Torgue <alexandre.torgue@foss.st.com>,  Christophe Kerello
 <christophe.kerello@st.com>,  Maxime Coquelin <mcoquelin.stm32@gmail.com>,
  Jason Roberts <jason.e.roberts@intel.com>,  Boris Brezillon
 <boris.brezillon@collabora.com>,  Michal Simek <michal.simek@amd.com>,
  Mason Yang <masonccyang@mxic.com.tw>,  Ramuthevar Vadivel Murugan
 <vadivel.muruganx.ramuthevar@linux.intel.com>,  Lucas Stach
 <dev@lynxeye.de>,  Dmitry Osipenko <digetx@gmail.com>,  Jonathan Hunter
 <jonathanh@nvidia.com>,  linux-tegra@vger.kernel.org,  Stefan Agner
 <stefan@agner.ch>,  Thierry Reding <thierry.reding@kernel.org>,
  AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
  Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
  linux-mediatek@lists.infradead.org,  Matthias Brugger
 <matthias.bgg@gmail.com>,  Heiko Stuebner <heiko@sntech.de>,
  linux-rockchip@lists.infradead.org,  Yifeng Zhao
 <yifeng.zhao@rock-chips.com>,  Alexandre Belloni
 <alexandre.belloni@bootlin.com>,  Claudiu Beznea
 <claudiu.beznea@tuxon.dev>,  Nicolas Ferre <nicolas.ferre@microchip.com>,
  Keguang Zhang <keguang.zhang@gmail.com>,  linux-mips@vger.kernel.org,
  Shan-Chun Hung <schung@nuvoton.com>,  Jacky Huang <ychuang3@nuvoton.com>,
  Fabio Estevam <festevam@gmail.com>,  Frank Li <Frank.Li@nxp.com>,
  imx@lists.linux.dev,  Pengutronix Kernel Team <kernel@pengutronix.de>,
  Sascha Hauer <s.hauer@pengutronix.de>,  Han Xu <han.xu@nxp.com>,
  linux-renesas-soc@vger.kernel.org,  Wolfram Sang
 <wsa+renesas@sang-engineering.com>,  Jerome Brunet <jbrunet@baylibre.com>,
  Kevin Hilman <khilman@baylibre.com>,  Liang Yang
 <liang.yang@amlogic.com>,  linux-amlogic@lists.infradead.org,  Martin
 Blumenstingl <martin.blumenstingl@googlemail.com>,  Neil Armstrong
 <neil.armstrong@linaro.org>,  linux-arm-msm@vger.kernel.org,  Manivannan
 Sadhasivam <mani@kernel.org>,  Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,  Kamal Dasu
 <kamal.dasu@broadcom.com>,  Piotr Wojtaszczyk
 <piotr.wojtaszczyk@timesys.com>,  Vladimir Zapolskiy <vz@mleia.com>,
  Harvey Hunt <harveyhuntnexus@gmail.com>,  Paul Cercueil
 <paul@crapouillou.net>,  Maxim Levitsky <maximlevitsky@gmail.com>
Subject: Re: [PATCH v5 00/58] mtd: rawnand: retain chip and controller state
 across removal
In-Reply-To: <CADvTj4opS_oL0AZjL=eBArgpbqtyH-MQxxSC1KdTxDm88OXpKw@mail.gmail.com>
	(James Hilliard's message of "Sat, 21 Nov 2026 13:41:14 -0700")
References: <20261115-submit-rawnand-retained-handle-lifetime-v1-v5-0-cbc49c5c5e74@gmail.com>
	<87v75tc7i5.fsf@bootlin.com>
	<CADvTj4opS_oL0AZjL=eBArgpbqtyH-MQxxSC1KdTxDm88OXpKw@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 03 Dec 2026 11:46:07 +0100
Message-ID: <878q26k5g0.fsf@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Hi,

>> Maybe the problem is MTD refcounting? Maybe the problem is the devm_
>> orderging? I don't know, I haven't looked in depth at all the
>> patches. But the current approach is clearly not acceptable.
>
> The issue is what the MTD reference owns. The change in [1] defers MTD
> core cleanup until the last reference is dropped. In raw NAND, though,
> the mtd_info is embedded in the nand_chip. An MTD reference doesn't
> keep the driver's allocation containing that chip alive. Reordering
> devres cleanup can't protect a close that happens after detach.
>
> One way to keep the fix in the core would be to give consumers an MTD
> object whose storage is separate from the chip. At unregister, the core
> could disconnect that object from the driver and drain operations that
> already have access to it, much like NVMEM does for provider operations
> [2]. The driver could then free its private state. Reads and writes on
> the old file would return -ENODEV, and close would drop the reference
> without calling the driver. The main change for raw NAND is that it
> could no longer recover the chip from the consumer's mtd_info by
> assuming one is embedded in the other.

We already have helpers (nand_to_mtd, mtd_to_nand) doing that, so the
transition could be rather smooth. But storing the framework device in
the driver data is very common practice, so there must be another way to
handle the problem.

> The other way to free the chip at removal is to keep the current layout
> and have every consumer drop its MTD pointer at unregister.

There is already an mtd_unregister* call, so that would be pretty self
contained.

> That could
> work for mtdchar, but it would also have to cover in-kernel consumers
> such as UBI. Fixing the close path alone wouldn't be enough.
>
> A shared allocation helper or a per-provider reference, as proposed for
> SPI NOR [3], would keep the allocation until the last put. That's not a
> permanent leak, but an idle file could still pin driver-private memory
> indefinitely.

What's the problem? Isn't that normal behavior? If there is an user,
there is an user. I don't get why that's a problem.

> Waiting for the last put during removal would instead let
> the same file block removal indefinitely.
>
> Would it make sense to pursue the core-owned MTD object, so an open
> file can survive removal without keeping any driver-private memory
> alive?

You can try, but I will definitely discard v1's idea.

Thanks,
Miqu=C3=A8l
