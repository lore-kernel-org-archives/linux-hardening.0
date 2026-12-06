Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577871;
	b=2qe4apNa27veAT2wGh0eALoTM9saHLrQXfMtR5PHTV9f+SQ+w7xdgxD5GYXeJxDN1tY5
	 1qCgf+Ecvlq/ThMX+/CRt4GvI4Vsg/sIGfe+KhZMEeBCQzUCczf5L+Kj5oVpJZK89R4M6
	 ElbDzhg9S0UfQmkAC/vjPpRgbdoMukTxdgO0ighF5OHqcn4Fot75P3k8d8NWzYybavZ8l
	 ZIOkCHORNdiEY/j5CzwhbcL2rpOb8m63ALtkwrpvyPpJ2diIxrdIlunCMTyU++AJ4wKRj
	 BPNjg+1dnBZMuvWetb3f0C8J3gCZ5J7FzL2N/vrmPy0JEsPVrpt51tKKIxW2groAXWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lppKKX9xrUmLJR7c0+n8hcURx2N1OWO3rdm/eHuNdmI=;
	b=2lIiQ+AXF1XInqgVLiKe9T6Xph31o8xrWfD12jdHZmQQf//jDyAPXzu35jJ+T/TYNzsj
	 QgbWBLckTXvLRQctUShQwjNIE+mjuOBjPD8m4aAcn3f4QtqXHq1GYaVRR3KOn3LDCwXr4
	 u2LoVpHPtLrx3YC8UsU21G+kG4WMdVnO1lUCBXlCj2iPFZEGQSUhPb+bo2i6G8JGpHG06
	 nr+xOAS9w8+nDXI5Lqm7pDyDHS12u7HhRYZ6wyQsijc//nF92h1zm8B9kCqYsK11GB3Cv
	 zudFuA4uG7UE7OyTxOFveLeeQ+ICgMJPqxgmQRaIoKcF0+3fRVOaNvsxqUrbA/gacLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTAer6vx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DC7606A31F
	for <linux-hardening@vger.kernel.org>; Sun,  6 Dec 2026 17:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTAer6vx
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862b98b2e47so1143257a34.2
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 09:24:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577869; cv=none;
        d=google.com; s=arc-20260327;
        b=NZNHjP5RWG/MMahrFssf9ci+qTzimHGzJ3thvbymTlpHdw6ONdOz5MXRHszpyAj2IO
         XuJoLf6By3q+azjZdjVK7yjNsQdD6fHQb4NBvvmzmu1XcSu9aGk4rSk05JjrfzTItlxD
         zpJ+qK/NtPkKIGbnWTcqFoPHUbdt0vLx3ukj+KN8WVPBVxW+SzGEPnIDddcu86pvohPS
         RNiMipF09JM4oFuWMKzJbGtp7tZFAnxPLPg/3fvBPFQywWeRvDU6pqYe2GB0JFNjdhdV
         6HHZVJFkBVviRUvz7em65N5tLme/r5UysIbv/Ni3c8PCCEZ6RpzxwN7NolJyq9kLhmne
         bMKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lppKKX9xrUmLJR7c0+n8hcURx2N1OWO3rdm/eHuNdmI=;
        fh=JVK8fGHaJHDglImEZVacjCNjXM+hjBBvZSssXOfPnjM=;
        b=UCa4EbZ04X7FYQjJC+Jl7l9Zm+4/UIMRF6CH+1Fmb9ZOgZxGxAtXGvmZqqs9MFPxmv
         XzO2sJgKC8VshCfwdDjqpHZ+0vkVV/RZNqXWnGE9CvFaCDCDIbfzRN9qigPKi9KxsiHY
         Wm903BzWJvqDuO9mcRLHgo2D0qXsAYw/OZLre7u4Dd9f3jPRuuY+54Y95iFPZR6Uq/yy
         5DwoQVUXE/SSZlAw8XjOfIuxRctlJsHjTAPIysNCinNJJF36SnO4eFsTBjnUDjjjZzWt
         tUHLGQgEOuu3YRc0PaPw/9CyffBGRh2juxlMpZkKhEwQ/CvukaY8fq1gr5HQaZx++0Ro
         qJNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577869; x=1797182669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lppKKX9xrUmLJR7c0+n8hcURx2N1OWO3rdm/eHuNdmI=;
        b=RTAer6vxcTi9WrZZDD3I0Z2vcK8rcZx/t1mq+TkFXDLlmicjI/HvUJLloF6DODHYIW
         yrsIV4KYcfxXxxuRO6r0VHtcfE5YUtWSCLjdh+4NJua34VqEd9QobrWZOncA4gdpNcAq
         wAWZNQCcCsLP3+64Mfjtj7xDGh9Oe91AiutrINhQpjbJREvCT7JUB3wPIxUO5v3+VKOS
         SRUldMWsIZdbgXRf/kfdGA2vFEeFURNiqhQj38ag8AFEfs93FuUuoMuQc+3Yn6QC3x3d
         t393Hh7qVzizKdVoU9R65chiBukxhPI9dPUbKUWR67hdOtJ8gH5t9lH+OdYR7YEZkfg9
         tN5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577869; x=1797182669;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lppKKX9xrUmLJR7c0+n8hcURx2N1OWO3rdm/eHuNdmI=;
        b=0niTwekaS/jU10x+6hsy1X2rovNy0TO7l8sF7+hAwgbi4aJPEvjRU2dZ7jlZhANYlI
         IAl4hclHrQ5eRNL8zFLZH3DRouKzuVR7dTPWxgTqYDhwDeprL8qu3bbJ4r8D8mmoHkSl
         nqyNQdbR+zSj/DrRakuumOgwuBmIbCRfI8xi9VsnA48XzNPdKcWBxYcHJqaFzw/KxkEJ
         ENLgdT7rnC3nQ+N6fiS2FzuB5pRAS78g2FoCnTC8kKLsLZ0Qh7/W9g4GlVB0O6Sy+k2Y
         XYx63widlJh+7LmteGCYD9E2ZF57qcb1kuPtxebnaasaArMn8uTAJXdSX/l7z6qrioIw
         ++2Q==
X-Forwarded-Encrypted: i=1; AL+hErHZRAgZzy04YGvHuRTog8vsXg0W2QWA6DQv0mnII+y3Vj36zI0TufkD4hO5FhNzAsa98vllLzZ5nhWaL1bZksw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TV/9cke/ttZDaYGVY7FQo91DD0o1oTDpZcuarepkfn7YTXFxA
	KEvM5/60e8x/7ptjJMhHXMJWUR/8bSY1vzoPvWYmf3j8RGDp/BqvUOXAbFGO08vU9hVeD7OCxFy
	56kxoy2vudvgWHjzvVSOFTrEF89ytv+4=
X-Gm-Gg: AZFdTZcLjgdG6Np+E6Ec1LzTmGH/fiWp5uYdBiliUW29acp1HIa4sIKFwW9ZOGjl2yA
	ZZ7HaUssO4jSEIOJnnrombQ6o9KR3DWYnl0f2msCfJTbb6GnOCjFQwILPtw6USkGlsdcQrYuMaw
	gC0P7wYEV95iaWVFDUD7C9d8lovPjMeijDx1NOq8Wb4QpnwNHAjQwb3l/bd3M5aCS4EzEVQYhEk
	bpYSwl2PQqjFET+lbZRE8rXy5jGEVR7BfEVLqwE0VHf9k31C11VSCwfkfYRcGLRLp5P7VlkfeJI
	urNEM90lLWVWdbhORp2d4mwPRXCrZFMGo/SsKGBF7TkfwpdOCvlLosrnbunbOQyka9mNsmLOam+
	YDsSUH8IPPlfz/KymFT980EAKvm7202PQdIiwPKkwUrdZnIDUEd34NmCu0KWXZl2qloc4S+Gn
X-Received: by 2002:a05:6830:43a0:b0:862:bb04:b567 with SMTP id
 46e09a7af769-863f89f4518mr7294007a34.29.1796577869202; Sun, 06 Dec 2026
 09:24:29 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023235408.3063350-1-dianders@chromium.org> <20261023165211.v2.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
In-Reply-To: <20261023165211.v2.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Sun, 6 Dec 2026 12:24:17 -0500
X-Gm-Features: Aa3M54px8wmEiOjCemZkpyPrs4e6s5KeYR5YwGW6dp0rTt1aXN07kR8GAt5gy7g
Message-ID: <CABb+yY3KCJkdVZ6Q0bHFKXYCmW=7-HVQATBTqMv+FJcAvD4ynw@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox driver
To: Douglas Anderson <dianders@chromium.org>
Cc: Joonwon Kang <joonwonkang@google.com>, Subhash Jadavani <sjadavani@google.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Lucas Wei <lucaswei@google.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Brian Norris <briannorris@chromium.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	Kees Cook <kees@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Oct 23, 2026 at 6:54=E2=80=AFPM Douglas Anderson <dianders@chromium=
.org> wrote:
>
> Add a driver for the MailBox Array IP block present in Laguna SoCs
> (AKA "lga", AKA "Google Tensor G5"). The mailbox hardware and theory
> of operation is described in detail in the devicetree bindings.
>
> This driver uses two improvements to the mailbox core in order to
> function cleanly. Notably:
> * mailbox: Allow #mbox-cells =3D <0> without specifying a custom xlate
> * mailbox: Find a matching mailbox by fwnode rather than device
>
> The goog-mba hardware and conventions used to communicate to remote
> processors is described in detail in the bindings file. See the
> bindings patch ("dt-bindings: mailbox: goog-mba: Add goog-mba mailbox
> bindings").
>
> The most unique thing about this mailbox controller is that some
> instances of it are designed with a hardware queue, so multiple
> mailbox messages can be in flight at once. For RX, this works
> seamlessly. For TX, in order to fit into the Linux mailbox framework
> we expose a single mailbox as several channels (one per queue slot) so
> the mailbox client can effectively use the queue. A custom `fw_xlate`
> callback returns the next unclaimed channel when `#mbox-cells =3D <0>`.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
> ---
> This driver is a rewrite from the downstream driver used in Pixel
> phones, which jumped through some awkward hoops because of the way it
> got queuing to work.
>
> Changes in v2:
> - Expose a mailbox channel per TX queue slot instead of adding
>   `has_queue` to the mailbox core.
> - For queue mode, read `google,tx-payload-words` from DT instead of
>   detecting TX payload size on the first transfer.
> - Match "google,lga-mailbox-array" instead of "google,mailbox-array".
> - Move MAINTAINERS entries under GOOGLE TENSOR SoC SUPPORT.
> - Use guard(spinlock_irqsave) and scoped_guard(spinlock).
>
>  MAINTAINERS                              |   3 +
>  drivers/mailbox/Kconfig                  |   8 +
>  drivers/mailbox/Makefile                 |   2 +
>  drivers/mailbox/goog-mba-priv.h          | 130 +++++
>  drivers/mailbox/goog-mba-trace.h         | 183 +++++++
>  drivers/mailbox/goog-mba.c               | 621 +++++++++++++++++++++++
>  include/linux/mailbox/goog-mba-message.h |  38 ++
>  7 files changed, 985 insertions(+)
>  create mode 100644 drivers/mailbox/goog-mba-priv.h
>  create mode 100644 drivers/mailbox/goog-mba-trace.h
>  create mode 100644 drivers/mailbox/goog-mba.c
>  create mode 100644 include/linux/mailbox/goog-mba-message.h
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9388da2a2737..6c0eaff9ca4b 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -11219,17 +11219,20 @@ S:    Maintained
>  P:     Documentation/process/maintainer-soc-clean-dts.rst
>  C:     irc://irc.oftc.net/pixel6-kernel-dev
>  F:     Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
> +F:     Documentation/devicetree/bindings/mailbox/google,lga-mailbox-arra=
y.yaml
>  F:     Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
>  F:     Documentation/devicetree/bindings/soc/google/google,gs101-pmu-int=
r-gen.yaml
>  F:     Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
>  F:     arch/arm64/boot/dts/exynos/google/
>  F:     arch/arm64/boot/dts/google/
>  F:     drivers/clk/samsung/clk-gs101.c
> +F:     drivers/mailbox/goog-mba*
>  F:     drivers/phy/phy-google-usb.c
>  F:     drivers/soc/samsung/gs101-pmu.c
>  F:     drivers/phy/samsung/phy-gs101-ufs.c
>  F:     drivers/usb/dwc3/dwc3-google.c
>  F:     include/dt-bindings/clock/google,gs101*
> +F:     include/linux/mailbox/goog-mba-message.h
>  K:     [gG]oogle.?[tT]ensor
>
>  GPD FAN DRIVER
> diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
> index ab869769e278..c0ea73446a73 100644
> --- a/drivers/mailbox/Kconfig
> +++ b/drivers/mailbox/Kconfig
> @@ -409,4 +409,12 @@ config AXIADO_MAILBOX
>           Axiado SoCs.
>           If unsure, say N.
>
> +config GOOG_MBA_MBOX
> +       tristate "Google Tensor MBA Mailbox"
> +       help
> +         An implementation of the Google MailBox Array (MBA) driver pres=
ent in
> +         Google Tensor SoCs starting with Laguna (G5). It is used for
> +         inter-processor communication between the application processor=
 and
> +         co-processors.
>
Add `depends on ARCH_GOOGLE || COMPILE_TEST`, `depends on OF`, and
`depends on HAS_IOMEM` so this DT-only driver isn't exposed
unconditionally on all architectures / non-OF configs.


> +
>  endif
> diff --git a/drivers/mailbox/Makefile b/drivers/mailbox/Makefile
> index 45dc59bb3e7f..8c3baac92424 100644
> --- a/drivers/mailbox/Makefile
> +++ b/drivers/mailbox/Makefile
> @@ -86,3 +86,5 @@ obj-$(CONFIG_BCM74110_MAILBOX)        +=3D bcm74110-mai=
lbox.o
>  obj-$(CONFIG_RISCV_SBI_MPXY_MBOX)      +=3D riscv-sbi-mpxy-mbox.o
>
>  obj-$(CONFIG_AXIADO_MAILBOX)   +=3D axiado-mailbox.o
> +
> +obj-$(CONFIG_GOOG_MBA_MBOX)    +=3D goog-mba.o
> diff --git a/drivers/mailbox/goog-mba-priv.h b/drivers/mailbox/goog-mba-p=
riv.h
> new file mode 100644
> index 000000000000..79ddf32ef5ba
> --- /dev/null
> +++ b/drivers/mailbox/goog-mba-priv.h
> @@ -0,0 +1,130 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) 2025 Google LLC
> + */
> +
> +#ifndef _GOOG_MBA_PRIV_H_
> +#define _GOOG_MBA_PRIV_H_
> +
> +#include <linux/mailbox_controller.h>
> +#include <linux/mutex.h>
> +
> +struct goog_mbox_info {
> +       /** @mbox: Mailbox controller structure. */
> +       struct mbox_controller mbox;
> +
> +       /** @np: Device tree node */
> +       struct device_node *np;
> +
> +       /** @mba: Pointer to the mailbox array containing this mailbox. *=
/
> +       struct goog_mba_info *mba;
> +
> +       /** @iomem: IO memory associated with this mailbox. */
> +       void __iomem *iomem;
> +
> +       /** @irq: Linux IRQ associated with this mailbox. */
> +       int irq;
> +
> +       /** @startup_lock: Protects active_chans during startup/shutdown.=
 */
> +       struct mutex startup_lock;
> +
> +       /** @active_chans: Number of channels currently started up. */
> +       unsigned int active_chans;
> +
> +       /** @msg_buffer_words: Number of 32-bit words present in hardware=
. */
> +       unsigned int msg_buffer_words;
> +
> +       /** @rx_payload_words: Number of 32-bit words in a rx mailbox mes=
sage. */
> +       unsigned int rx_payload_words;
> +
> +       /**
> +        * @rx_buffer: Memory storage for payload when receiving
> +        *
> +        * When we get a message from the other side we copy it here befo=
re
> +        * acknowledging the message and passing it to the client. Buffer
> +        * is `payload_words * 4` bytes big.
> +        */
> +       u32 *rx_buffer;
> +
> +       /**
> +        * @queue_mode: If true, the other side uses the "queue mode" pro=
tocol.
> +        *
> +        * In the "queue mode" protocol, we can send more than one messag=
e at
> +        * once and we treat the message buffer like a circular queue, wi=
th
> +        * each entry being `payload_words` big.
> +        */
> +       bool queue_mode;
> +
> +
double blank line. checkpatch would catch such issues

> +       /* QUEUE MODE ONLY BELOW */
> +
> +       /** @tx_payload_words: For queue mode, number of 32-bit words in =
a tx mailbox message. */
> +       unsigned int tx_payload_words;
> +
> +       /**
> +        * @tx_idx: For queue mode, index into msg buffer to write the ne=
xt msg.
> +        *
> +        * Always between 0 and msg_buffer_words - 1. Increments by paylo=
ad_words
> +        * after each transmission and wraps to 0 if it's =3D=3D msg_buff=
er_words.
> +        */
> +       unsigned int tx_idx;
> +
> +       /**
> +        * @rx_idx: For queue mode, index into msg buffer to read the nex=
t msg.
> +        *
> +        * Always between 0 and msg_buffer_words - 1. Increments by rx_pa=
yload_words
> +        * after each reception and wraps to 0 if it's =3D=3D msg_buffer_=
words.
> +        */
> +       unsigned int rx_idx;
> +
> +       /**
> +        * @lock: For queue mode, protects TX queue state and hardware wr=
ites.
> +        */
> +       spinlock_t lock;
> +
> +       /**
> +        * @tx_fifo: Dynamically allocated circular FIFO of channels with
> +        *           outstanding TX messages (sized to @mbox.num_chans).
> +        */
> +       struct mbox_chan **tx_fifo;
> +
> +       /**
> +        * @tx_fifo_wr_idx: Write index into @tx_fifo for the next TX mes=
sage.
> +        */
> +       unsigned int tx_fifo_wr_idx;
> +
> +       /**
> +        * @tx_fifo_rd_idx: Read index into @tx_fifo for the next TX comp=
letion.
> +        */
> +       unsigned int tx_fifo_rd_idx;
> +
> +       /**
> +        * @outstanding_msgs: For queue mode, num msgs we've written but =
not acked
> +        *
> +        * After we start each transmission we grab the `lock` and increm=
ent
> +        * this by 1. In the interrupt handler when we see that some mess=
ages
> +        * were transferred we decrease this and send out the proper numb=
er
> +        * of acks.
> +        */
> +       unsigned int outstanding_msgs;
> +
> +       /**
> +        * @num_chans: Number of channels in @chans (1 for non-queue/RX q=
ueue
> +        *             mode, or msg_buffer_words / tx_payload_words for T=
X
> +        *             queue mode).
> +        */
> +       unsigned int num_chans;
> +
> +       /** @chans: Mailbox channels for this mailbox. */
> +       struct mbox_chan chans[] __counted_by(num_chans);
> +};
> +
> +struct goog_mba_info {
> +       /** @dev: Pointer to the `struct device` */
> +       struct device *dev;
> +
> +       /** @global_iomem: Pointer to global IO memory, or NULL */
> +       void __iomem *global_iomem;
> +};
> +
> +#endif /* _GOOG_MBA_PRIV_H_ */
> diff --git a/drivers/mailbox/goog-mba-trace.h b/drivers/mailbox/goog-mba-=
trace.h
> new file mode 100644
> index 000000000000..02be79757fcb
> --- /dev/null
> +++ b/drivers/mailbox/goog-mba-trace.h
> @@ -0,0 +1,183 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +#undef TRACE_SYSTEM
> +#define TRACE_SYSTEM goog_mba
> +
> +#if !defined(_GOOG_MBA_TRACE_H) || defined(TRACE_HEADER_MULTI_READ)
> +#define _GOOG_MBA_TRACE_H
> +
> +#include <linux/tracepoint.h>
> +
> +#include "goog-mba-priv.h"
> +
> +TRACE_EVENT(
> +       goog_mba_process_nq_txdone,
> +
> +       TP_PROTO(const struct goog_mbox_info *goog_mbox),
> +
> +       TP_ARGS(goog_mbox),
> +
> +       TP_STRUCT__entry(
> +               __string(dev_name, dev_name(goog_mbox->mba->dev))
> +               __string(name, goog_mbox->np->full_name)
> +       ),
> +
> +       TP_fast_assign(
> +               __assign_str(dev_name);
> +               __assign_str(name);
> +       ),
> +
> +       TP_printk("%s %s", __get_str(dev_name), __get_str(name))
> +);
> +
> +TRACE_EVENT(
> +       goog_mba_process_q_txdone,
> +
> +       TP_PROTO(const struct goog_mbox_info *goog_mbox, u32 reqs_complet=
ed, u32 outstanding_msgs),
> +
> +       TP_ARGS(goog_mbox, reqs_completed, outstanding_msgs),
> +
> +       TP_STRUCT__entry(
> +               __string(dev_name, dev_name(goog_mbox->mba->dev))
> +               __string(name, goog_mbox->np->full_name)
> +               __field(u32, outstanding_msgs)
> +               __field(u32, reqs_completed)
> +       ),
> +
> +       TP_fast_assign(
> +               __assign_str(dev_name);
> +               __assign_str(name);
> +               __entry->outstanding_msgs =3D outstanding_msgs;
> +               __entry->reqs_completed =3D reqs_completed;
> +       ),
> +
> +       TP_printk("%s %s: reqs_completed=3D%u outstanding_msgs=3D%u",
> +                 __get_str(dev_name), __get_str(name), __entry->reqs_com=
pleted,
> +                 __entry->outstanding_msgs)
> +);
> +
> +TRACE_EVENT(
> +       goog_mba_send_data_nq,
> +
> +       TP_PROTO(const struct goog_mbox_info *goog_mbox, const u32 *paylo=
ad,
> +                unsigned int payload_words),
> +
> +       TP_ARGS(goog_mbox, payload, payload_words),
> +
> +       TP_STRUCT__entry(
> +               __string(dev_name, dev_name(goog_mbox->mba->dev))
> +               __string(name, goog_mbox->np->full_name)
> +               __field(u32, payload_words)
> +               __dynamic_array(u32, payload, payload_words)
> +       ),
> +
> +       TP_fast_assign(
> +               __assign_str(dev_name);
> +               __assign_str(name);
> +               __entry->payload_words =3D payload_words;
> +               memcpy(__get_dynamic_array(payload), payload,
> +                      payload_words * sizeof(u32));
> +       ),
> +
> +       TP_printk("%s %s: data=3D%s",
> +                 __get_str(dev_name), __get_str(name),
> +                 __print_array(__get_dynamic_array(payload),
> +                               __entry->payload_words, sizeof(u32)))
> +);
> +
> +TRACE_EVENT(
> +       goog_mba_send_data_q,
> +
> +       TP_PROTO(const struct goog_mbox_info *goog_mbox, const u32 *paylo=
ad,
> +                unsigned int payload_words),
> +
> +       TP_ARGS(goog_mbox, payload, payload_words),
> +
> +       TP_STRUCT__entry(
> +               __string(dev_name, dev_name(goog_mbox->mba->dev))
> +               __string(name, goog_mbox->np->full_name)
> +               __field(u32, tx_idx)
> +               __field(u32, payload_words)
> +               __dynamic_array(u32, payload, payload_words)
> +       ),
> +
> +       TP_fast_assign(
> +               __assign_str(dev_name);
> +               __assign_str(name);
> +               __entry->tx_idx =3D goog_mbox->tx_idx;
> +               __entry->payload_words =3D payload_words;
> +               memcpy(__get_dynamic_array(payload), payload,
> +                      payload_words * sizeof(u32));
> +       ),
> +
> +       TP_printk("%s %s: tx_idx=3D%u data=3D%s",
> +                 __get_str(dev_name), __get_str(name), __entry->tx_idx,
> +                 __print_array(__get_dynamic_array(payload),
> +                               __entry->payload_words, sizeof(u32)))
> +);
> +
> +TRACE_EVENT(
> +       goog_mba_process_nq_rx,
> +
> +       TP_PROTO(const struct goog_mbox_info *goog_mbox),
> +
> +       TP_ARGS(goog_mbox),
> +
> +       TP_STRUCT__entry(
> +               __string(dev_name, dev_name(goog_mbox->mba->dev))
> +               __string(name, goog_mbox->np->full_name)
> +               __field(u32, rx_payload_words)
> +               __dynamic_array(u32, payload, goog_mbox->rx_payload_words=
)
> +       ),
> +
> +       TP_fast_assign(
> +               __assign_str(dev_name);
> +               __assign_str(name);
> +               __entry->rx_payload_words =3D goog_mbox->rx_payload_words=
;
> +               memcpy(__get_dynamic_array(payload), goog_mbox->rx_buffer=
,
> +                      goog_mbox->rx_payload_words * sizeof(u32));
> +       ),
> +
> +       TP_printk("%s %s: data=3D%s",
> +                 __get_str(dev_name), __get_str(name),
> +                 __print_array(__get_dynamic_array(payload),
> +                               __entry->rx_payload_words, sizeof(u32)))
> +);
> +
> +TRACE_EVENT(
> +       goog_mba_process_q_rx,
> +
> +       TP_PROTO(const struct goog_mbox_info *goog_mbox),
> +
> +       TP_ARGS(goog_mbox),
> +
> +       TP_STRUCT__entry(
> +               __string(dev_name, dev_name(goog_mbox->mba->dev))
> +               __string(name, goog_mbox->np->full_name)
> +               __field(u32, rx_idx)
> +               __field(u32, rx_payload_words)
> +               __dynamic_array(u32, payload, goog_mbox->rx_payload_words=
)
> +       ),
> +
> +       TP_fast_assign(
> +               __assign_str(dev_name);
> +               __assign_str(name);
> +               __entry->rx_idx =3D goog_mbox->rx_idx;
> +               __entry->rx_payload_words =3D goog_mbox->rx_payload_words=
;
> +               memcpy(__get_dynamic_array(payload), goog_mbox->rx_buffer=
,
> +                      goog_mbox->rx_payload_words * sizeof(u32));
> +       ),
> +
> +       TP_printk("%s %s: rx_idx=3D%u data=3D%s",
> +                 __get_str(dev_name), __get_str(name), __entry->rx_idx,
> +                 __print_array(__get_dynamic_array(payload),
> +                               __entry->rx_payload_words, sizeof(u32)))
> +);
> +
> +#endif /* _GOOG_MBA_TRACE_H */
> +
> +/* This part must be outside protection */
> +#undef TRACE_INCLUDE_PATH
> +#define TRACE_INCLUDE_PATH ../drivers/mailbox
>
Relative to include/trace/define_trace.h, the kernel root is ../../,
and not ../, right?


> +#undef TRACE_INCLUDE_FILE
> +#define TRACE_INCLUDE_FILE goog-mba-trace
> +#include <trace/define_trace.h>
> diff --git a/drivers/mailbox/goog-mba.c b/drivers/mailbox/goog-mba.c
> new file mode 100644
> index 000000000000..b7ed27912503
> --- /dev/null
> +++ b/drivers/mailbox/goog-mba.c
> @@ -0,0 +1,621 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Google MailBox Array (MBA) Driver
> + *
> + * Copyright (c) 2025 Google LLC
> + */
> +
> +#include <linux/cleanup.h>
> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/kernel.h>
> +#include <linux/mailbox_controller.h>
> +#include <linux/mailbox/goog-mba-message.h>
> +#include <linux/mfd/syscon.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/of_address.h>
> +#include <linux/of_irq.h>
> +#include <linux/platform_device.h>
> +#include <linux/regmap.h>
> +#include <linux/slab.h>
> +#include <linux/spinlock.h>
> +
Aren't <linux/mfd/syscon.h> and <linux/regmap.h> unused? You may need
to directly include <linux/bits.h>, <linux/device.h> etc

> +#include "goog-mba-priv.h"
> +
> +#define CREATE_TRACE_POINTS
> +#include "goog-mba-trace.h"
> +
> +#define CLIENT_IRQ_TRIG_OFFSET         0x0
> +#define SET_HOST_IRQ                   0x1
> +
> +#define CLIENT_IRQ_CONFIG_OFFSET       0x4
> +#define ENABLE_HOST_AUTO_ACK           BIT(8)
> +#define CLIENT_IRQ_MASK_MSG_INT                BIT(16)
> +#define CLIENT_IRQ_MASK_ACK_INT                BIT(24)
> +
> +#define CLIENT_IRQ_STATUS_OFFSET       0x8
> +#define CLIENT_IRQ_STATUS_MSG_INT      0x1
> +#define CLIENT_IRQ_STATUS_ACK_INT      0x100
> +
> +#define CLIENT_MBA_IP_VER              0x30
> +#define CLIENT_NUM_MSG_REG             0x34
> +#define CLIENT_OUTSTANDING_MSG         0x10
> +
> +#define GLOBAL_NUM_MSG_REG_OFFSET(x)   (0x10 + ((x) * 4))
> +#define GLOBAL_MBA_IP_VER_OFFSET       4
> +
> +#define CLIENT_CLIENT_DOORBELL_TRIG    0x20
> +#define CLIENT_DOORBELL_MASK_OFFSET    0x24
> +#define CLIENT_DOORBELL_STATUS_OFFSET  0x28
> +#define CLIENT_HOST_DOORBELL_OFFSET    0x38
> +#define CLIENT_CLIENT_DOORBELL_OFFSET  0x3c
> +
> +#define MSG_OFFSET(i)                  (0x100 + (i) * sizeof(u32))
> +
> +#define MBA_IP_MAJOR_VER_1             0x1
> +#define MBA_IP_MAJOR_VER_3             0x3
> +
> +#define MBA_IP_MAJOR_VER_SHIFT         24
> +#define MBA_IP_MAJOR_VER_MASK          0xff
> +#define MBA_IP_MINOR_VER_SHIFT         16
> +#define MBA_IP_MINOR_VER_MASK          0xff
> +#define MBA_IP_INCREMENTAL_VER_SHIFT   0
> +#define MBA_IP_INCREMENTAL_VER_MASK    0xffff
> +
Many of these macros are unused. Perhaps more platforms' support is upcomin=
g?


> +/**
> + * goog_mba_handle_tx_interrupt() - Handle interrupt that remote Acked o=
ur msg.
> + * @goog_mbox: The mailbox info.
> + */
> +static void goog_mba_handle_tx_interrupt(struct goog_mbox_info *goog_mbo=
x)
> +{
> +       unsigned int num_chans =3D goog_mbox->num_chans;
> +       unsigned int reqs_completed;
> +       u32 outstanding_msgs;
> +       int i;
  nit: `unsigned int i` to match `reqs_completed` (same in
goog_mba_handle_rx_interrupt).

> +
> +       /*
> +        * ACK interrupt needs to be cleared before reading CLIENT_OUTSTA=
NDING_MSG.
> +        * Then if a "race" happens and another message gets Acked after =
we clear
> +        * but before we read CLIENT_OUTSTANDING_MSG then the worst that =
will
> +        * happen is we'll get a followup interrupt that will show 0 reqs=
_completed.
> +        */
> +       writel(CLIENT_IRQ_STATUS_ACK_INT, goog_mbox->iomem + CLIENT_IRQ_S=
TATUS_OFFSET);
> +
> +       if (!goog_mbox->queue_mode) {
> +               trace_goog_mba_process_nq_txdone(goog_mbox);
> +               mbox_chan_txdone(&goog_mbox->chans[0], 0);
> +               return;
> +       }
> +
> +       scoped_guard(spinlock, &goog_mbox->lock) {
> +               outstanding_msgs =3D readl(goog_mbox->iomem + CLIENT_OUTS=
TANDING_MSG);
> +
> +               if (goog_mbox->outstanding_msgs >=3D outstanding_msgs) {
> +                       reqs_completed =3D goog_mbox->outstanding_msgs - =
outstanding_msgs;
> +               } else {
> +                       /*
> +                        * The hardware's track of outstanding messages s=
hould always
> +                        * be less than or equal to the number of message=
s we queued.
> +                        * If it thinks there are more messages outstandi=
ng than we
> +                        * queued, something is wrong. Assume nothing was=
 completed.
> +                        */
> +                       dev_warn_ratelimited(goog_mbox->mba->dev,
> +                                            "%pOFP: unexpected outstandi=
ng msgs: %u -> %u\n",
> +                                            goog_mbox->np, goog_mbox->ou=
tstanding_msgs,
> +                                            outstanding_msgs);
> +                       reqs_completed =3D 0;
> +               }
> +               goog_mbox->outstanding_msgs =3D outstanding_msgs;
> +       }
> +
> +       trace_goog_mba_process_q_txdone(goog_mbox, reqs_completed, outsta=
nding_msgs);
> +
> +       for (i =3D 0; i < reqs_completed; i++) {
> +               struct mbox_chan *chan;
> +
> +               scoped_guard(spinlock, &goog_mbox->lock) {
> +                       chan =3D goog_mbox->tx_fifo[goog_mbox->tx_fifo_rd=
_idx];
> +                       goog_mbox->tx_fifo_rd_idx =3D
> +                               (goog_mbox->tx_fifo_rd_idx + 1) % num_cha=
ns;
> +               }
> +
> +               mbox_chan_txdone(chan, 0);
> +       }
> +}
> +
> +/**
> + * goog_mba_handle_rx_interrupt() - Handle interrupt that remote send a =
msg.
> + * @goog_mbox: The mailbox info.
> + */
> +static void goog_mba_handle_rx_interrupt(struct goog_mbox_info *goog_mbo=
x)
> +{
> +       struct goog_mba_rx_msg msg =3D {
> +               .payload =3D goog_mbox->rx_buffer,
> +               .payload_words =3D goog_mbox->rx_payload_words,
>
hmm... the payload can be upto 256, right?  If so, it truncates 256 to
0 because goog_mba_rx_msg.payload_words is u8. Maybe have a second
look at all u8 defines.


> +       };
> +       int i;
> +
> +       for (i =3D 0; i < goog_mbox->rx_payload_words; i++)
> +               goog_mbox->rx_buffer[i] =3D readl(goog_mbox->iomem +
> +                                               MSG_OFFSET(goog_mbox->rx_=
idx + i));
> +
> +       if (goog_mbox->queue_mode) {
> +               goog_mbox->rx_idx =3D (goog_mbox->rx_idx + goog_mbox->rx_=
payload_words) %
> +                                   goog_mbox->msg_buffer_words;
>
with this, wouldn't trace_goog_mba_process_q_rx log the NEXT slot's index?

> +               trace_goog_mba_process_q_rx(goog_mbox);
> +       } else {
> +               trace_goog_mba_process_nq_rx(goog_mbox);
> +       }
> +
> +       /*
> +        * Ack the interrupt after we've read the message to local memory=
 but
> +        * before passing it to the client. This frees up space for the r=
emote
> +        * processor to send another message as the client is processing =
this one.
> +        */
> +       writel(CLIENT_IRQ_STATUS_MSG_INT, goog_mbox->iomem + CLIENT_IRQ_S=
TATUS_OFFSET);
> +
> +       mbox_chan_received_data(&goog_mbox->chans[0], &msg);
> +}
> +
> +/**
> + * goog_mba_isr() - Main interrupt routine
> + * @irq: The IRQ number.
> + * @data: Data passed when registering (the goog_mbox_info for this IRQ)=
.
> + *
> + * Return: IRQ_HANDLED if IRQ was handled; IRQ_NONE if no interrupt was =
found.
> + */
> +static irqreturn_t goog_mba_isr(int irq, void *data)
> +{
> +       struct goog_mbox_info *goog_mbox =3D data;
> +       u32 irq_status;
> +
> +       irq_status =3D readl(goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET)=
;
> +       if (!irq_status)
> +               return IRQ_NONE;
> +
> +       while (true) {
> +               if (irq_status & CLIENT_IRQ_STATUS_ACK_INT)
> +                       goog_mba_handle_tx_interrupt(goog_mbox);
> +
> +               if (irq_status & CLIENT_IRQ_STATUS_MSG_INT) {
> +                       goog_mba_handle_rx_interrupt(goog_mbox);
> +
> +                       /*
> +                        * In queue mode the RX interrupt will re-assert =
itself
> +                        * right after we clear it if there is more than =
one
> +                        * message waiting. As an optimization to avoid r=
eturning
> +                        * and immediately re-triggering our interrupt, r=
e-check.
> +                        *
> +                        * NOTE: we don't need to loop for the TX (Ack) c=
ase
> +                        * since TX interrupts aren't counted in the same=
 way.
> +                        */
> +                       if (goog_mbox->queue_mode)
> +                               irq_status =3D readl(goog_mbox->iomem + C=
LIENT_IRQ_STATUS_OFFSET);
> +                       else
> +                               break;
> +               } else {
> +                       break;
> +               }
> +       }
> +
> +       return IRQ_HANDLED;
> +}
> +
> +/**
> + * goog_mba_send_data() - Mailbox op for send_data.
> + * @chan: The Linux mbox_chan structure associated with the mailbox.
> + * @msg: The mailbox message, expected to be of type `struct goog_mba_tx=
_msg`.
> + *      If NULL, we'll assume a 0-byte doorbell-only message.
> + *
> + * Return: 0 if the data was sent; -EBUSY if the queue was full; other
> + *        negative error values for other problems.
> + */
> +static int goog_mba_send_data(struct mbox_chan *chan, void *msg)
> +{
> +       struct goog_mbox_info *goog_mbox =3D chan->con_priv;
> +       struct device *dev =3D goog_mbox->mba->dev;
> +       bool queue_mode =3D goog_mbox->queue_mode;
> +       unsigned int payload_words =3D 0;
> +       const u32 *payload =3D NULL;
> +       bool is_init =3D false;
> +       unsigned int tx_idx;
> +       unsigned int i;
> +
> +       if (msg) {
> +               struct goog_mba_tx_msg *mba_msg =3D msg;
> +
> +               payload_words =3D mba_msg->payload_words;
> +               payload =3D mba_msg->payload;
> +               is_init =3D mba_msg->init;
> +       }
> +
maybe also validate with  if (payload_words && !payload) return -EINVAL;  ?

> +       if (payload_words > goog_mbox->msg_buffer_words) {
> +               dev_err(dev, "%pOFP: Payload too big: %u > %u\n",
> +                       goog_mbox->np, payload_words, goog_mbox->msg_buff=
er_words);
> +               return -EINVAL;
> +       }
> +
> +       if (queue_mode && !goog_mbox->tx_payload_words) {
> +               dev_err(dev, "%pOFP: Can't TX on RX-only queued mailbox\n=
", goog_mbox->np);
> +               return -EINVAL;
> +       }
> +
> +       /*
> +        * In non-queue mode, allow the caller to send any amount of data=
.
> +        * In queue mode the amount needs to be pre-specified so we know
> +        * how many slots are available in our message buffer.
> +        */
> +       if (queue_mode && payload_words !=3D goog_mbox->tx_payload_words)=
 {
> +               dev_err(dev, "%pOFP: Payload size mismatch: %u vs %u\n",
> +                       goog_mbox->np, payload_words, goog_mbox->tx_paylo=
ad_words);
> +               return -EINVAL;
> +       }
> +
> +       /*
> +        * Serialize across all channels of this mailbox so two concurren=
t
> +        * sends on different channels cannot interleave their payload wr=
ites
> +        * and ring SET_HOST_IRQ before an earlier slot has finished bein=
g
> +        * written.
> +        */
> +       guard(spinlock_irqsave)(&goog_mbox->lock);
> +
> +       if (queue_mode) {
> +               if (goog_mbox->outstanding_msgs >=3D goog_mbox->num_chans=
)
> +                       return -EBUSY;
> +
> +               tx_idx =3D goog_mbox->tx_idx;
> +               trace_goog_mba_send_data_q(goog_mbox, payload, payload_wo=
rds);
> +       } else {
> +               tx_idx =3D 0;
> +               trace_goog_mba_send_data_nq(goog_mbox, payload, payload_w=
ords);
> +       }
> +
> +       for (i =3D 0; i < payload_words; i++)
> +               writel(payload[i], goog_mbox->iomem + MSG_OFFSET(tx_idx +=
 i));
> +
> +       /*
> +        * We need to be careful on how we deal with `outstanding_msgs`.
> +        * The hardware will give us an interrupt every time it transfers
> +        * a message, but if it transfers two messages before our interru=
pt
> +        * handler fires then we'll still only get one interrupt. We have
> +        * to look at the difference between the hardware's idea of
> +        * `outstanding_msgs` and ours to figure out how many messages we=
re
> +        * actually transferred.
> +        *
> +        * We also keep a local FIFO (`tx_fifo`) mapping each outstanding
> +        * message slot to the `struct mbox_chan` it was submitted on so =
the
> +        * interrupt handler can complete the corresponding channels in o=
rder.
> +        */
> +       if (queue_mode) {
> +               if (is_init)
> +                       goog_mbox->tx_idx =3D 0;
> +               else
> +                       goog_mbox->tx_idx =3D (goog_mbox->tx_idx + payloa=
d_words) %
> +                                           goog_mbox->msg_buffer_words;
> +
> +               goog_mbox->tx_fifo[goog_mbox->tx_fifo_wr_idx] =3D chan;
> +               goog_mbox->tx_fifo_wr_idx =3D (goog_mbox->tx_fifo_wr_idx =
+ 1) %
> +                                           goog_mbox->num_chans;
> +               goog_mbox->outstanding_msgs++;
> +       }
> +
> +       writel(SET_HOST_IRQ, goog_mbox->iomem + CLIENT_IRQ_TRIG_OFFSET);
> +
> +       return 0;
> +}
> +
> +/**
> + * goog_mba_startup() - Mailbox op for startup.
> + * @chan: The Linux mbox_chan structure associated with the mailbox.
> + *
> + * Return: 0 for OK; negative error code if problems.
> + */
> +static int goog_mba_startup(struct mbox_chan *chan)
> +{
> +       struct goog_mbox_info *goog_mbox =3D chan->con_priv;
> +
> +       guard(mutex)(&goog_mbox->startup_lock);
> +       if (goog_mbox->active_chans++ =3D=3D 0) {
> +               writel(ENABLE_HOST_AUTO_ACK | CLIENT_IRQ_MASK_MSG_INT | C=
LIENT_IRQ_MASK_ACK_INT,
> +                      goog_mbox->iomem + CLIENT_IRQ_CONFIG_OFFSET);
>
In queue mode, should we really unmask MSG_INT for TX-only mailboxes?
or ACK_INT for RX-only mailboxes?
I would use Gemini-Neon,  you perhaps Plutonium ;) , to enumerate
various configurations and have a close look at the state-machines.

> +               enable_irq(goog_mbox->irq);
> +       }
> +
> +       return 0;
> +}
> +
> +/**
> + * goog_mba_shutdown() - Mailbox op for shutdown.
> + * @chan: The Linux mbox_chan structure associated with the mailbox.
> + */
> +static void goog_mba_shutdown(struct mbox_chan *chan)
> +{
> +       struct goog_mbox_info *goog_mbox =3D chan->con_priv;
> +
> +       guard(mutex)(&goog_mbox->startup_lock);
> +       if (--goog_mbox->active_chans =3D=3D 0) {
> +               disable_irq(goog_mbox->irq);
> +               writel(0x0, goog_mbox->iomem + CLIENT_IRQ_CONFIG_OFFSET);
> +       }
> +}
> +
> +static const struct mbox_chan_ops goog_mba_chan_ops =3D {
> +       .send_data =3D goog_mba_send_data,
> +       .startup =3D goog_mba_startup,
> +       .shutdown =3D goog_mba_shutdown,
> +};
> +
> +/**
> + * goog_mba_fw_xlate() - Translate fwnode reference args to an unbound c=
hannel.
> + * @mbox: The mailbox controller.
> + * @sp: The fwnode reference arguments.
> + *
> + * Return: The next free mbox_chan, or an ERR_PTR() on failure.
> + */
> +static struct mbox_chan *goog_mba_fw_xlate(struct mbox_controller *mbox,
> +                                          const struct fwnode_reference_=
args *sp)
> +{
> +       int i;
> +
> +       if (sp->nargs)
> +               return ERR_PTR(-EINVAL);
> +
> +       /*
> +        * In TX queue mode, each hardware queue slot is exposed as a vir=
tual
> +        * channel while the DT binding uses #mbox-cells =3D <0>. Return =
the next
> +        * unclaimed channel so clients can request all queue slots.
> +        */
> +       for (i =3D 0; i < mbox->num_chans; i++) {
> +               if (!mbox->chans[i].cl)
> +                       return &mbox->chans[i];
> +       }
> +
> +       return ERR_PTR(-EBUSY);
> +}
> +
> +/**
> + * goog_mba_get_msg_buf_words() - Return # msg buffer words in HW for th=
is mailbox.
> + * @mba: The mailbox array info.
> + * @iomem: The IO memory for this mailbox.
> + * @np: The device tree node associated with this mailbox.
> + *
> + * Return: The number of 32-bit words in the hardware message buffer.
> + */
> +static unsigned int goog_mba_get_msg_buf_words(struct goog_mba_info *mba=
,
> +                                              void __iomem *iomem,
> +                                              struct device_node *np)
> +{
> +       struct resource res;
> +       unsigned int index;
> +
> +       /*
> +        * On newer IP there's no global space and the register moved to =
the
> +        * client address space.
> +        */
> +       if (!mba->global_iomem)
> +               return readl(iomem + CLIENT_NUM_MSG_REG);
> +
> +       /*
> +        * On older IP we need to find the index so we can look up the va=
lue
> +        * in the global memory. Our index is based on the physical addre=
ss
> +        * of the mbox since on older hardware mailboxes are 4K apart.
> +        */
> +       if (of_address_to_resource(np, 0, &res)) {
> +               dev_err(mba->dev, "%pOFP: Failed to find physical address=
\n", np);
> +               return 0;
> +       }
> +       index =3D (res.start & 0x1ffff) / 0x1000;
>
maybe avoid magic constants. Also should this requirement be somehow
specified in the DT binding?

> +
> +       return readl(mba->global_iomem + GLOBAL_NUM_MSG_REG_OFFSET(index)=
);
> +}
> +
> +/**
> + * of_node_put_void() - of_node_put() for passing to devm_add_action_or_=
reset().
> + * @data: Our struct device_node pointer.
> + */
> +static void of_node_put_void(void *data)
> +{
> +       of_node_put(data);
> +}
> +
> +/**
> + * goog_mba_mbox_init() - Initialize one single mailbox.
> + * @mba: The array containing this mailbox.
> + * @np: The device tree node associated with this mailbox.
> + *
> + * Return: 0 or a negative error code. If an error is returned, the erro=
r has
> + *        already been logged.
> + */
> +static int goog_mba_mbox_init(struct goog_mba_info *mba, struct device_n=
ode *np)
> +{
> +       struct device *dev =3D mba->dev;
> +       struct goog_mbox_info *goog_mbox;
> +       struct mbox_controller *mbox;
> +       unsigned int msg_buffer_words;
> +       unsigned int num_chans =3D 1;
> +       u32 tx_payload_words =3D 0;
> +       u32 rx_payload_words =3D 0;
> +       void __iomem *iomem;
> +       bool queue_mode;
> +       int i, ret;
> +
> +       iomem =3D devm_of_iomap(dev, np, 0, NULL);
> +       if (IS_ERR(iomem))
> +               return dev_err_probe(dev, PTR_ERR(iomem),
> +                                    "%pOFP: Failed to map memory\n", np)=
;
> +
> +       queue_mode =3D of_property_read_bool(np, "google,mba-queue-mode")=
;
> +       of_property_read_u32(np, "google,rx-payload-words", &rx_payload_w=
ords);
> +       of_property_read_u32(np, "google,tx-payload-words", &tx_payload_w=
ords);
> +
> +       msg_buffer_words =3D goog_mba_get_msg_buf_words(mba, iomem, np);
> +
> +       if (queue_mode && !msg_buffer_words)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "%pOFP: Queue mode requires non-zero=
 buffer\n", np);
> +
> +       if (tx_payload_words && !queue_mode)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "%pOFP: Don't specify TX payload (%u=
) unless queue-mode\n",
> +                                    np, tx_payload_words);
> +
> +       /*
> +        * HW can handle full duplex but there is no current scheme for d=
ividing
> +        * up the message buffer between TX and RX portions. Non-queue mo=
de
> +        * could work half-duplex, but that doesn't make sense in queue m=
ode.
> +        * Thus queue mode requires either RX or TX payload words, not bo=
th.
> +        */
> +       if (queue_mode && ((!rx_payload_words && !tx_payload_words) ||
> +                          (rx_payload_words && tx_payload_words)))
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "%pOFP: Queue mode requires either R=
X or TX payload words\n",
> +                                    np);
> +
> +       if (msg_buffer_words < rx_payload_words)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "%pOFP: Buffer (%u) < RX Payload (%u=
)\n",
> +                                    np, msg_buffer_words, rx_payload_wor=
ds);
> +       if (queue_mode && rx_payload_words && msg_buffer_words % rx_paylo=
ad_words !=3D 0)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "%pOFP: Queue buffer (%u) must be mu=
ltiple of RX payload (%u)\n",
> +                                    np, msg_buffer_words, rx_payload_wor=
ds);
> +
> +       if (tx_payload_words && msg_buffer_words % tx_payload_words !=3D =
0)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "%pOFP: Queue buffer (%u) must be mu=
ltiple of TX payload (%u)\n",
> +                                    np, msg_buffer_words, tx_payload_wor=
ds);
> +
> +       if (tx_payload_words)
> +               num_chans =3D msg_buffer_words / tx_payload_words;
> +
> +       goog_mbox =3D devm_kzalloc(dev, struct_size(goog_mbox, chans, num=
_chans), GFP_KERNEL);
> +       if (!goog_mbox)
> +               return -ENOMEM;
> +
> +       goog_mbox->num_chans =3D num_chans;
> +       goog_mbox->mba =3D mba;
> +       goog_mbox->iomem =3D iomem;
> +       goog_mbox->queue_mode =3D queue_mode;
> +       goog_mbox->rx_payload_words =3D rx_payload_words;
> +       goog_mbox->tx_payload_words =3D tx_payload_words;
> +       goog_mbox->msg_buffer_words =3D msg_buffer_words;
> +
> +       of_node_get(np);
> +       ret =3D devm_add_action_or_reset(dev, of_node_put_void, np);
> +       if (ret)
> +               return ret;
> +       goog_mbox->np =3D np;
> +
> +       /* Start with all interrupts disabled and cleared */
> +       writel(0x0, goog_mbox->iomem + CLIENT_IRQ_CONFIG_OFFSET);
> +       writel(CLIENT_IRQ_STATUS_MSG_INT | CLIENT_IRQ_STATUS_ACK_INT,
> +              goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET);
> +
> +       goog_mbox->irq =3D of_irq_get(np, 0);
> +       if (goog_mbox->irq <=3D 0) {
> +               if (goog_mbox->irq =3D=3D 0)
> +                       goog_mbox->irq =3D -EINVAL;
> +               return dev_err_probe(dev, goog_mbox->irq, "%pOFP: Failed =
to get IRQ\n", np);
> +       }
> +       ret =3D devm_request_irq(dev, goog_mbox->irq, goog_mba_isr,
> +                              IRQF_NO_SUSPEND | IRQF_NO_AUTOEN,
> +                              NULL, goog_mbox);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "%pOFP: Failed to request =
interrupt\n", np);
> +
I think it would be neater to move the irq-request after setting up
buffers and locks, and just before registering the controller.

> +       if (rx_payload_words) {
> +               goog_mbox->rx_buffer =3D devm_kcalloc(dev, rx_payload_wor=
ds,
> +                                                   sizeof(*goog_mbox->rx=
_buffer), GFP_KERNEL);
> +               if (!goog_mbox->rx_buffer)
> +                       return -ENOMEM;
> +       }
> +
> +       mbox =3D &goog_mbox->mbox;
> +       if (queue_mode && tx_payload_words) {
> +               goog_mbox->tx_fifo =3D devm_kcalloc(dev, num_chans, sizeo=
f(*goog_mbox->tx_fifo),
> +                                                 GFP_KERNEL);
> +               if (!goog_mbox->tx_fifo)
> +                       return -ENOMEM;
> +
> +               mbox->fw_xlate =3D goog_mba_fw_xlate;
> +       }
> +
> +       mbox->fwnode =3D of_fwnode_handle(np);
> +       mbox->dev =3D dev;
> +       mbox->ops =3D &goog_mba_chan_ops;
> +       mbox->chans =3D goog_mbox->chans;
> +       mbox->num_chans =3D num_chans;
> +       mbox->txdone_irq =3D true;
> +       spin_lock_init(&goog_mbox->lock);
> +       mutex_init(&goog_mbox->startup_lock);
> +
> +       for (i =3D 0; i < num_chans; i++)
> +               goog_mbox->chans[i].con_priv =3D goog_mbox;
> +
> +       ret =3D devm_mbox_controller_register(dev, mbox);
> +       if (ret)
> +               return dev_err_probe(dev, ret,
> +                                    "%pOFP: Failed to register mailbox c=
ontroller\n", np);
> +
> +       return 0;
> +}
> +
> +/**
> + * goog_mba_probe() - MBA probe routine.
> + * @pdev: Our platform device.
> + *
> + * Return: 0 or a negative error code.
> + */
> +static int goog_mba_probe(struct platform_device *pdev)
> +{
> +       struct device *dev =3D &pdev->dev;
> +       struct goog_mba_info *mba;
> +       int ret;
> +
> +       mba =3D devm_kzalloc(dev, sizeof(*mba), GFP_KERNEL);
> +       if (!mba)
> +               return -ENOMEM;
> +       mba->dev =3D dev;
> +
> +       /*
> +        * The first memory range is the memory range that the other side
> +        * of the mailbox uses. The second memory range is the shared/glo=
bal
> +        * range. Note that newer versions of the IP don't have the globa=
l
> +        * range, so mba->global_iomem is left NULL on newer IP.
> +        */
> +       if (platform_get_resource(pdev, IORESOURCE_MEM, 1)) {
> +               mba->global_iomem =3D devm_platform_ioremap_resource(pdev=
, 1);
>
Feels like we can avoid looking up IORESOURCE_MEM index 1 twice

> +               if (IS_ERR(mba->global_iomem))
> +                       return dev_err_probe(dev, PTR_ERR(mba->global_iom=
em),
> +                                            "Failed to iomap global regi=
on\n");
> +       }
> +
> +       for_each_available_child_of_node_scoped(dev->of_node, child_np) {
> +               ret =3D goog_mba_mbox_init(mba, child_np);
> +               if (ret)
> +                       return ret;
> +       }
> +
> +       return 0;
> +}
> +
> +static const struct of_device_id goog_mba_match[] =3D {
> +       { .compatible =3D "google,lga-mailbox-array" },
> +       { /* Sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(of, goog_mba_match);
> +
> +static struct platform_driver mba =3D {
>
How about `goog_mba_driver` instead of generic 'mba', for consistency ?

> +       .driver =3D {
> +               .name =3D "goog-mba",
> +               .of_match_table =3D goog_mba_match,
> +       },
> +       .probe =3D goog_mba_probe,
> +};
> +
> +module_platform_driver(mba);
> +
> +MODULE_DESCRIPTION("Google MailBox Array (MBA) Driver");
> +MODULE_AUTHOR("Douglas Anderson <dianders@chromium.org>");
> +MODULE_LICENSE("GPL");
> diff --git a/include/linux/mailbox/goog-mba-message.h b/include/linux/mai=
lbox/goog-mba-message.h
> new file mode 100644
> index 000000000000..5c3d47e3ded3
> --- /dev/null
> +++ b/include/linux/mailbox/goog-mba-message.h
> @@ -0,0 +1,38 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Google MailBox Array (MBA) Mailbox Message
> + *
> + * Copyright (c) 2025 Google LLC
> + */
> +
> +#ifndef _LINUX_MAILBOX_GOOG_MBA_MESSAGE_H_
> +#define _LINUX_MAILBOX_GOOG_MBA_MESSAGE_H_
> +
> +#include <linux/types.h>
> +
a top-level kernel-doc header for structures here?

> +struct goog_mba_tx_msg {
> +       /** @payload: The contents of the message to send. */
> +       const u32 *payload;
> +
> +       /** @payload_words: The number of 32-bit words in the payload. */
> +       u8 payload_words;
>
HW and DT bindings allow up to 256 words, but u8 can carry only upto
255. similarly in rx_msg.

Regards,
Jassi
