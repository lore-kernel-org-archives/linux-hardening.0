Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903900;
	b=fpEjAQ9YpFWxaLcZWXHZpVZgejvUyK7PmyTBer8lCazQ0OocPbU0jGLPes21WmNzQwNQ
	 +3ZuuimbSvDJcn2ZGF66bPQPMgyEHLVqq9GWYvRPfvBj3g3UunLXz8I9udOwJBuzR+mif
	 dXlubuUeuIMzhf1DiZTrLAlh/zLHAKtyeboNftOy3vrLwyfC3Yjl+V24a0WOZWh/C1OaV
	 hEnfd0UBIo4+zZM//3kSEXebGd5W9fb6QPrBsfSYNGPCnq3ZWbNLlwdFZUtgSkgnwdvSd
	 2v9c2GV+GcIFzj+lqW9sHpboB060ItznU/qHQYeNSTSTOUAircL3iT0VpYZWIgKnIRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903900;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=e5dMWSs1qs3Vry0J63XjSdNQU7L13qiWShIOS7CL5MA=;
	b=xn9E92HFMss4QdtkruGJjNOAppilIM8KvBxieefK6pPilua9UGk22vNBjh3fINfPZ/nk
	 SvpXSpgHMcDb5oKwlIk5s6CUH+1gTlF3Czt1RecvVR7fmscSAh7D48E6dRTXF3Jzcp3Z6
	 zIAZiPo8P2NjsaOxgvDKwS5kOk+mcR82IMj8AKeMKfKYsSbkgUD+Fg0E4vXCMiZwqbvWp
	 ofqeuJqbkRZarCbCSqREHqJJqVBY66bJt8NhIuedN55E4G4SrUXDZJ0Gr/RNzp8BYDJtU
	 WQefc27A8eihfmJJM1yrFAFKMfTkmWgv9oVt2rEFSTLEG5nK5kximKwUk/B6y2wmdDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kMvlXzfZ;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4B9606A685;
	Thu, 10 Dec 2026 11:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D4B9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kMvlXzfZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796903898;
	bh=OJX5Irfzp2/Flu4adPy1JK97TDSocdEyaYGAN6Jm6wg=;
	h=From:To:Cc:Subject:Date:From;
	b=kMvlXzfZa5/hPuOJwIqOaZYj6sOI+Tc40193WzcgvdN0dRiXFrNsVFOGg3Xl9EnTu
	 YT/CZsBphprNum74/LglJ7hOezVQqogeOvf5853MEGbAoEskJ42Z2KFo1KHFBQn/LM
	 j7m1X4waG2sXGNiGrkCY0A436xlux3Dq4R8LZJOhklpR2HMWp18ZE4cUCoVYCWffj1
	 glbAZznFCmf/edqNR5LydVEk2IxRx41or6TmdndUj9sit4+EHHvWFwp2/xaKIUXvvP
	 iWQXWXWu8Hku5S3HAZsq1KcAQvNW+bKK/qhRgKWXBZO0vzRYhyWeJDPS1rbcTe0rPG
	 Al/AsHfejpN4w==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A005E17E02F2;
	Thu, 10 Dec 2026 12:58:17 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: tglx@kernel.org
Cc: radu@rendec.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	kernel@collabora.com
Subject: [PATCH 0/2] Introduce MediaTek VDisp Interrupt Crossbar driver
Date: Thu, 10 Dec 2026 12:57:48 +0100
Message-ID: <20261210115750.120555-1-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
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

This adds support for the Interrupt Crossbar IP found in the multimedia
portion of newer MediaTek SoCs, like the MT8196 Kompanio Ultra 910,
MT6991 Dimensity 9400, MT8894 Genio Pro 5100 (as having exactly the
same crossbar IP), and MT6993 Dimensity 9500 (which should have the
same IP, but can't verify as I don't have this hardware, so this is
effectively left out of the advertised support, but still saying it
here for anyone potentially interested in that).

This crossbar is mainly used for routing interrupts from the Display
Controller, but also supports some IRQs for the Media Data Path 3 IP
and potentially others (especially on future SoCs).

The vdisp interrupt crossbar driver (and binding, as in, was used in
a real and practically final devicetree) was tested on the MT8196/8894
SoC, on an Acer Chromebook Plus Spin 514, and also on a MediaTek Genio
Pro 5100 board.

AngeloGioacchino Del Regno (2):
  dt-bindings: interrupt-controller: Add MediaTek VDisp IRQ Crossbar
  irqchip: Add support for the MediaTek VDisp Interrupt Crossbar

 .../mediatek,mt8196-vdisp-irq.yaml            |  55 +++
 drivers/irqchip/Kconfig                       |  15 +
 drivers/irqchip/Makefile                      |   1 +
 drivers/irqchip/irq-mtk-vdisp.c               | 402 ++++++++++++++++++
 4 files changed, 473 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml
 create mode 100644 drivers/irqchip/irq-mtk-vdisp.c

-- 
2.56.1

