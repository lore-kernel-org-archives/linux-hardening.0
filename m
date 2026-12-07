Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624298;
	b=mv5OndAG90gZqx6vzq4wb3inDfBmk9RGKlbqntMgp/czkAG3MhkQut+wVROzdJC4H2+t
	 Z+rjxKdvW/WqT3JCreCTcUar3nQsQkeosNRsUuabXRnmgjUKINqc0EePTzy2pQl/BP/gC
	 rB6Qmc/qcPUi1fChkFiy2vtZO222M3jkA3T1tDqA4BrL9BhB8dzcftKxU3Co1oif3lwN8
	 PP6NdQWgR0lHknGASqotIMPWVYXbLOjYDy2aRUvzdiZ0DkyV6EC2lFHHpf0FLcAGKcnHU
	 P0zYBGGEJ8ilcdXacXliuEwqQAByyoZjMQBfusF1q30088QQxn3jry/+3QMssbLtlPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624298;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=9nhFD4QXa+M4gRRKcD+YSIIM79dXNzhpAYnOTju0csU=;
	b=snvAefbax1+V4HKNkO3hI7YpjPiOJMqgRFvEoQKF0l1sO8Acedwe1J4hnhmrta857cmZ
	 AhIk7jlkm0u53A+ijuyXcFpp4DC58HVJXPq9Oa6+XuCEUccaCny+FSNaxt9eTOx2NjqwB
	 /JCEN777blk3TpBnEEl2km1M9bSwHZ5/lJxSEaDsOkw40BhbiOENZvpnO8oROohGqmy71
	 8usbinOFq1IXoEi764WYwZsxrzBR7KSvsUpp6DXVhEPvHO4D9+Wnol86WAUiPHMkhokmj
	 TZ8fW1LXJaiFrHDwwLwpqGZFnrg4a6j5Mq3oACh5+skVB3x8YPKFagrKZR9Wt5D4B+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vinarskis.com;
	spf=pass smtp.mailfrom=vinarskis.com;
	dkim=pass header.d=vinarskis.com header.i=@vinarskis.com header.a=rsa-sha256 header.s=protonmail3 header.b="Crf/GQT2";
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A663C606A31D;
	Mon,  7 Dec 2026 06:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A663C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vinarskis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vinarskis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vinarskis.com header.i=@vinarskis.com header.a=rsa-sha256 header.s=protonmail3 header.b=Crf/GQT2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vinarskis.com;
	s=protonmail3; t=1796624293; x=1796883493;
	bh=9nhFD4QXa+M4gRRKcD+YSIIM79dXNzhpAYnOTju0csU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Crf/GQT2ZrklZ2UBpyo1NJbAAzTQI7SevIUGKtIXKkXtZ+87wE6TEjaH1EkpeZGek
	 TZiPOs847wPldp/6H6h3SO+BD7pv8Bf4oqNppwhC/2xLNX3PtU5IOWYJ9zRz9iZhA4
	 VMf2fYAM1rcNGF/AiHAM9DIazyU3qLCZM8s4FVBQ3UMenFr08R8ALcVNDwEzpSd14c
	 PPsf6a+rgcQetdNSfxi/A7MuX3Awz/bBhYzp93ErP7cxKtKSefLiTAWT/4eRcDJ498
	 57Svi8HLVyEDJOPXu2mEfLfhY4Iga67zXzm4vKMBg2Kxl1UMHt/mk9vWKFYSv1nQif
	 Br1GRARcR9v/w==
Date: Mon, 07 Dec 2026 06:18:06 +0000
To: Val Packett <val@packett.cool>
From: Aleksandrs Vinarskis <alex@vinarskis.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Liviu Nicoara <lnicoara@thinkoid.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>, Tobias Heider <tobias.heider@canonical.com>, Neil Armstrong <neil.armstrong@linaro.org>, Stephan Gerhold <stephan.gerhold@linaro.org>, linux-hardening@vger.kernel.org
Subject: Re: [PATCH v9 2/3] platform: arm64: dell-xps-ec: new driver
Message-ID: <W9KFiGGq1eJSGWqs8N8b_ywMrqqcwJ54000E1y6MPdAc2cbTNSoEjWStsGQV_TkkzsVG5rTFzIjo2hgisNlhpQRN3vRiUKyqTXDWiUWOSmI=@vinarskis.com>
In-Reply-To: <3b52c9ed-422d-44e1-a064-3d0946474fcb@packett.cool>
References: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com> <20261207-dell-xps-9345-ec-v9-2-682283292169@vinarskis.com> <3b52c9ed-422d-44e1-a064-3d0946474fcb@packett.cool>
Feedback-ID: 158356072:user:proton
X-Pm-Message-ID: 590cf110cc771c6975ba27bdca9b428be2b35eaa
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


On Monday, December 7th, 2026 at 14:44, Val Packett <val@packett.cool> wrot=
e:

>=20
> On 12/7/26 12:07 AM, Aleksandrs Vinarskis wrote:
> > Introduce EC driver for Dell XPS 13 9345 (codename 'tributo') which may
> > partially of fully compatible with Snapdragon-based Dell Latitude,
> > Inspiron ('thena'). Primary function of this driver is unblock EC's
> > thermal management, specifically to provide it with necessary
> > information to control device fans, peripherals power.
> >
> > [..]
> > - Given similarities between 'tributo' and 'thena' platforms, including
> >    EC i2c address, driver can be potentially extended to support both.
> > [..]
>=20
> It **works as-is** on thena and doesn't seem to require any extension,
> I've told you that already!

Hey,

Yes, I am aware that the driver part works. However, it still
requires a device-tree side thermistor mapping, which I need time
to verify (see v7,v8 regarding wrongful assumptions on my side due
to misread schematics). Given that this series is hanging for
months already, I will not be extending it any further at this
point, as that would trigger more review rounds yet again. I
have a separate patch for thena that I would be able to
re-verify in person later this week, and will be happy to submit
it as a follow up series once this one lands.

>=20
> It would be nice if you renamed it to something more generic like
> dell-snapdragon-ec.

The naming was discussed in earlier series revisions; was decided
to keep _driver_ name as is, thena will be added as respective
compatible.

Regards,
Alex

>=20
>=20
> ~val
>=20
> 
