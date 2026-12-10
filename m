Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923216;
	b=VRHinegHMzhRL6jcFatv8hvRU57dp4pDIet6XYvXr0ny+i7tfJpXb1Tt4GaXrmJ7WgJ0
	 J4LnXqMGbfno8QXi5+blVYhtQmFEYXFWHgkB6EDVWK+yPopwT82yGBPh9Dcwds0+9manw
	 91yeaIFCk2TCro7XGvS05+tYD7dP4pIPGECgS3qlzloFUpN8x+6NQVM71mcLtUfO49oZ3
	 rGrVfae/ycxdm+RIqZay0dlaxWQQktPO52MrYfBZ477WBCBQoJMJE98vEs2X5IWmINqpC
	 JE0uz8oXzefjXrH5OypSaHQ2puBjMMhMQLxWlGSRQP1R9xaiLvaNWP9bTGH5S665hPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+MPdgBdnnCqeiEX9z71//t7Fr+jSewma+RgSWTHjBnM=;
	b=o3n53VIWkLdh5LHYJcNXNUujroG8aWxYGNUrVBG0KVDZuv5hR6BSGLs3O8Q3u1p78CcZ
	 lO+NpCHRW/2fwdI4cz6vpgkP3akkSbg6AYmcVsFYG31Oca5BsXjD5gHMEmh8h1eaQ9vW9
	 obKNR+3TCL3aK5yNlwCRl/xboADHHWhi4fw0NKCuUJSdd0/+N0tYb+wwS8xnAzrghH1e6
	 +R1cHo4vwI5Xcycjgh3TGxBCRc7troYP8yFYf/5W1a+bsjrKFtYkzsewxTmLE4EONir9z
	 Wzz39Dl7Nv6V3SeImIjlOkwI6CjZ3pwXxjfyHhHAfWAW7XwFCx0x6xD8ZoMO3uyi8Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GvxTOjN7;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1878606A325
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 17:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1878606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GvxTOjN7
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e47347279so1503369f8f.1
        for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 09:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796923214; x=1797528014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+MPdgBdnnCqeiEX9z71//t7Fr+jSewma+RgSWTHjBnM=;
        b=GvxTOjN7xFK0wd6fORd7qqtO+L7DVf9GaE+bbvS4AsrfJbRgCtnOFzItD+OFpxpQb8
         ifcbDxH0wEJLrbyq6Mtpcq+gvIS7BtcixdfTpLAmhDKhCpguhRl5BYbvy1cd9fUa+MF4
         HwnzAc2TEzfx/AIZ+FXDIDxnE/kxy8R9nmD//OR84KbeZpwltEVMdB+Lnc0F9W3Jbs1V
         ICYrT7pAoqoThHHQTt6Vm7V6L0uFKFY/SLwQttAlg+FzY4zGpKF+5yJjcxjJXCqQJfhr
         Y8vUvyshpS6Ynpo7zdyOBZ20QxNhWYqwQjpF87zhK70RFH//ky4M0ly3TsPzKZOAm5IQ
         651w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923214; x=1797528014;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+MPdgBdnnCqeiEX9z71//t7Fr+jSewma+RgSWTHjBnM=;
        b=GptGoOOoN3pRMb8C4LEqaxYr8xja7XNcn3yTTDhpfPgD9vqcwrRGag0I2R3OmSglxF
         cSkKn4wMOICaMyPDE958KPbm8KJl1JuX5/LZ0AKdTDkkKldRPhogXzkUOh1n7K/QQsDG
         1bxTuX7o2Go+y0vChGPKy50nfDc7CRtJCijjkgV8DyWISFdTotbLIHmDqkTOh+GdN9Aa
         FXx4htpEVZk6QW4+BajXZlAoUY5w3KwfmZQOQdfiPSiW64DvlgDDp13hz47F3BjhNX8X
         gqZxAvsxYU1+fFpy9ERJBX3v16IMSpGX8SEsdULArS3L1EkXPodvoTKm4d4Na7dhY11p
         Dqag==
X-Forwarded-Encrypted: i=1; AL+hErE8L44NQC73VGlu2s+M9ZsyIzyjSXZaCsMnv/ZhPuQHhEb2WqE0/I8LKWgVjtcOyn/pLnhJgn834zLAnGYWq+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFth1UkznvaCSQXrhenik2j7/8LleY0VtpQOVP17qkLemE4a4mg
	/IFmRcCYT1wMW3DZ5r6xJ4Ul6CZa5B1jJJ5j1cY7PjUpc2SteCYCTcLw0VCtLZju50A=
X-Gm-Gg: AZFdTZdXKDWiky/RvFELjcnspViJRmI0RwrUdGJ9SC5AhVw7YjUcVl6/ZqjjdiZlrHg
	jQf2JZBXJNvb0RO2SFdQlL9XKU9kNLORF8QoFiW3d9y9tOuY2Frp7xOm129GuD1Cuu5no3/0sBU
	toT6dJ/pCHJITGOdQgYMzmsP3ZEP/AACWl6OFpQXQz3gME2lKrLaSBIqJFzEI+vqfSQRePFNDu2
	57q7SGlxYiFSgLq3cCqRFhMKJpQ3zCDfOsqbZzOukOR9I/Tj48NgnHVsE98tZlb0zGoAvdH4bcs
	W4xq0j3FGxIQ3552XhmLCgM/VcnnS3JvHDtBUM4MOZqEWz5UFidhbtrHj+lVhOvh+TjINIS7SXF
	dzCjI5iXrGKnkHe1/J9ZTzzP9OrJiBzWo/CoGm3diLdM2PRVYEr0QH8LPE3fd5g3cfGS+e+Z+Dh
	RZsbj0YmNN6kbrpJH82C4VGTDer0V+4rXnFrehYCeEgPnj/OnLW7huvCr2dpNMXSF5dh0uSuwWr
	ryq71VSfKuI6/cLxlW8FgxwGD97OPWg6Opggfjv40KKqA2mCD3O0+ZPapQ/zIT8M+GNSTBZLVS9
	uSwXReeXQ0FYSk/6lev0uDsJJBkNFPadxi9qQLE=
X-Received: by 2002:a05:6000:29c8:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4e03fc98d29mr9123624f8f.6.1796923213528;
        Thu, 10 Dec 2026 09:20:13 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm15348908f8f.54.2026.12.10.09.20.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 09:20:13 -0800 (PST)
Message-ID: <ebf9f2e6-31f0-4386-8ef0-dac028d82266@linaro.org>
Date: Thu, 10 Dec 2026 19:20:09 +0200
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox
 driver
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Lucas Wei <lucaswei@google.com>, Joonwon Kang <joonwonkang@google.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Subhash Jadavani <sjadavani@google.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Brian Norris <briannorris@chromium.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 Juan Yescas <jyescas@google.com>
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261207141749.v3.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi, Douglas,

There are some things sashiko found for v3 that you may want to check.

I'm fine with Jassi's idea of exposing each TX queue slot as a channel
and don't question the overall design. The comments below are mostly
nits and robustness details.

On 12/8/26 12:17 AM, Douglas Anderson wrote:
> Add a driver for the MailBox Array IP block present in Laguna SoCs
> (AKA "lga", AKA "Google Tensor G5"). The mailbox hardware and theory
> of operation is described in detail in the devicetree bindings.
> 
> This driver uses two improvements to the mailbox core in order to
> function cleanly. Notably:
> * mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
> * mailbox: Find a matching mailbox by fwnode rather than device
> 
> The goog-mba hardware and conventions used to communicate to remote
> processors is described in detail in the bindings file. See the
> bindings patch ("dt-bindings: mailbox: goog-mba: Add goog-mba mailbox
> bindings").

this paragraph is redundant with the first

cut

> diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
> index ab869769e278..2b3fa6bd512a 100644
> --- a/drivers/mailbox/Kconfig
> +++ b/drivers/mailbox/Kconfig
> @@ -409,4 +409,15 @@ config AXIADO_MAILBOX
>  	  Axiado SoCs.
>  	  If unsure, say N.
>  
> +config GOOG_MBA_MBOX

nit: I guess "goog" instead of "google" is okay, as it's also the
Alphabet's stock ticker. But "goog" is inconsistent with the rest of
already upstreamed google drivers.

MBA already contains mailbox in it, shall we drop MBOX?

cut

> diff --git a/drivers/mailbox/goog-mba-priv.h b/drivers/mailbox/goog-mba-priv.h

This header seems to exist only so the tracepoints can dereference
struct goog_mbox_info. If the events took plain values instead (name,
channel, index, payload, length; see my trace comments below), the trace
header wouldn't need the driver's types and the structs, e.g. the layout
sketched here, could live in goog-mba.c, dropping this header. A
per-mailbox name string (devm_kasprintf("%pOFP")) would serve both the
tracepoints and the IRQ name.

> new file mode 100644
> index 000000000000..f0fc3d36fb8e
> --- /dev/null
> +++ b/drivers/mailbox/goog-mba-priv.h
> @@ -0,0 +1,171 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) 2025 Google LLC

(c) is redundant. 2026?

> + */
> +
> +#ifndef _GOOG_MBA_PRIV_H_
> +#define _GOOG_MBA_PRIV_H_
> +
> +#include <linux/mailbox_controller.h>
> +#include <linux/mutex.h>
> +#include <linux/spinlock_types.h>
> +#include <linux/types.h>
> +
> +struct device;
> +struct device_node;
> +struct goog_mba_info;

nit: <linux/mailbox_controller.h> already brings in device.h and of.h, so
the first two aren't needed, and defining struct goog_mba_info before
struct goog_mbox_info would drop the third.

> +
> +#define GOOG_MBA_MAX_MSG_WORDS		256
> +
> +/**
> + * struct goog_mbox_info - Per-mailbox state for a single mailbox in an MBA
> + */
> +struct goog_mbox_info {
> +	/** @mbox: Mailbox controller structure. */
> +	struct mbox_controller mbox;

nit:  the in-line member docs make the struct hard to follow.
A kernel-doc block above the struct would be easier to read.

I'd group members by who writes them and under which lock.
The structure below is where the comments on the driver further
down lead; it may make more sense after reading those.

struct goog_mba_mode_desc;	/* private to goog-mba.c */

enum goog_mba_mode {
    GOOG_MBA_MODE_SIMPLE,
    GOOG_MBA_MODE_RX_QUEUE,
    GOOG_MBA_MODE_TX_QUEUE,
};

struct goog_mba_conv {
    enum goog_mba_mode mode;
    unsigned int msg_buffer_words;
    unsigned int rx_payload_words;
    unsigned int tx_payload_words;
};

struct goog_mba_txq {
    struct mbox_chan **fifo;
    struct mbox_chan **done;
    unsigned int wr_idx;
    unsigned int rd_idx;
    unsigned int slot_idx;
    unsigned int outstanding;
    bool init_in_flight;
};

struct goog_mba_info {
    struct device *dev;
    void __iomem *global_iomem;
    resource_size_t global_size;
};

struct goog_mbox_info {
    struct mbox_controller mbox;
    struct goog_mba_info *mba;
    struct device_node *np;
    void __iomem *iomem;
    int irq;
    struct goog_mba_conv conv;
    const struct goog_mba_mode_desc *desc;

    struct mutex startup_lock;
    unsigned int active_chans;

    spinlock_t lock;
    DECLARE_BITMAP(active_chan_mask, GOOG_MBA_MAX_MSG_WORDS);
    struct goog_mba_txq txq;

    unsigned int rx_idx;
    u32 *rx_buffer;

    unsigned int num_chans;
    struct mbox_chan chans[] __counted_by(num_chans);
};

drivers/mailbox/goog-mba.c (private)

struct goog_mba_mode_desc {
    const struct mbox_chan_ops *ops;
    irq_handler_t isr;
    int (*setup)(struct goog_mbox_info *goog_mbox);
    u32 irq_config;
    u32 irq_status_mask;
};

static const struct goog_mba_mode_desc goog_mba_modes[] = {
    [GOOG_MBA_MODE_SIMPLE]   = { /* simple ops, simple ISR (RX before ACK), ... */ },
    [GOOG_MBA_MODE_RX_QUEUE] = { /* rxq ops (rejecting send_data), rxq ISR, ... */ },
    [GOOG_MBA_MODE_TX_QUEUE] = { /* txq ops, txq ISR, txq setup (fifo, fw_xlate), ... */ },
};
cut

> +#endif /* _GOOG_MBA_PRIV_H_ */
> diff --git a/drivers/mailbox/goog-mba-trace.h b/drivers/mailbox/goog-mba-trace.h
> new file mode 100644
> index 000000000000..c1a496920cfb
> --- /dev/null
> +++ b/drivers/mailbox/goog-mba-trace.h
> @@ -0,0 +1,187 @@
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
> +	goog_mba_process_nq_txdone,

the q/nq pairs differ only by an index. We can have one event per 
operation (send/rx/txdone) with an idx field.

> +
> +	TP_PROTO(const struct goog_mbox_info *goog_mbox),
> +
> +	TP_ARGS(goog_mbox),
> +
> +	TP_STRUCT__entry(
> +		__string(dev_name, dev_name(goog_mbox->mba->dev))
> +		__string(name, goog_mbox->np->full_name)

of_node_full_name()?

> +	),
> +
> +	TP_fast_assign(
> +		__assign_str(dev_name);
> +		__assign_str(name);
> +	),
> +
> +	TP_printk("%s %s", __get_str(dev_name), __get_str(name))
> +);
> +

Would it help to record the channel index and the init flag on send,
and which tx fifo entries a txdone completed?

cut

> +/* This part must be outside protection */
> +#undef TRACE_INCLUDE_PATH
> +#define TRACE_INCLUDE_PATH ../../drivers/mailbox

the usual convention is #define TRACE_INCLUDE_PATH .
plus, in the Makefile:
CFLAGS_goog-mba.o := -I$(src)

> +#undef TRACE_INCLUDE_FILE
> +#define TRACE_INCLUDE_FILE goog-mba-trace
> +#include <trace/define_trace.h>
> diff --git a/drivers/mailbox/goog-mba.c b/drivers/mailbox/goog-mba.c
> new file mode 100644
> index 000000000000..7fef0d4d3117
> --- /dev/null
> +++ b/drivers/mailbox/goog-mba.c

cut

> +#define CLIENT_IRQ_TRIG_OFFSET		0x0

would it worth getting the definitions a driver prefix?

maybe drop _OFFSET from reg names, or use it consitently 
(CLIENT_OUTSTANDING_MSG lacks it)

cut

> +#define CLIENT_IRQ_MASK_MSG_INT		BIT(16)
> +#define CLIENT_IRQ_MASK_ACK_INT		BIT(24)
these are set in irq_config to enable the interrupts, so they read
as enabled rather than masks. Is that the hardware naming?
otherwise *_EN?

cut

> +
> +/**
> + * goog_mba_handle_tx_interrupt() - Handle interrupt that remote Acked our msg.
> + * @goog_mbox: The mailbox info.
> + */
> +static void goog_mba_handle_tx_interrupt(struct goog_mbox_info *goog_mbox)
> +{
> +	unsigned int num_chans = goog_mbox->num_chans;
> +	unsigned int reqs_completed;
> +	u32 outstanding_msgs;
> +	unsigned int i;
> +
> +	/*
> +	 * ACK interrupt needs to be cleared before reading CLIENT_OUTSTANDING_MSG.
> +	 * Then if a "race" happens and another message gets Acked after we clear
> +	 * but before we read CLIENT_OUTSTANDING_MSG then the worst that will
> +	 * happen is we'll get a followup interrupt that will show 0 reqs_completed.
> +	 */
> +	writel(CLIENT_IRQ_STATUS_ACK_INT, goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET);
> +
> +	if (!goog_mbox->queue_mode) {
> +		trace_goog_mba_process_nq_txdone(goog_mbox);
> +		mbox_chan_txdone(&goog_mbox->chans[0], 0);
> +		return;
> +	}
> +
> +	scoped_guard(spinlock_irqsave, &goog_mbox->lock) {
> +		outstanding_msgs = readl(goog_mbox->iomem + CLIENT_OUTSTANDING_MSG);
> +
> +		if (goog_mbox->outstanding_msgs >= outstanding_msgs) {
> +			reqs_completed = goog_mbox->outstanding_msgs - outstanding_msgs;

The hardware only reports a count, so completing the oldest tx_fifo
entries relies on the remote consuming slots in order. Could this be
stated here and the expected client usage documented?

> +			goog_mbox->outstanding_msgs = outstanding_msgs;
> +			if (!outstanding_msgs)
> +				goog_mbox->init_in_flight = false;
> +
> +			for (i = 0; i < reqs_completed; i++) {
> +				goog_mbox->tx_done_chans[i] =
> +					goog_mbox->tx_fifo[goog_mbox->tx_fifo_rd_idx];
> +				goog_mbox->tx_fifo[goog_mbox->tx_fifo_rd_idx] = NULL;
> +				goog_mbox->tx_fifo_rd_idx =
> +					(goog_mbox->tx_fifo_rd_idx + 1) % num_chans;
> +			}
> +		} else {
> +			/*
> +			 * The hardware's track of outstanding messages should always
> +			 * be less than or equal to the number of messages we queued.
> +			 * If it thinks there are more messages outstanding than we
> +			 * queued, something is wrong. Assume nothing was completed
> +			 * and keep our software count in sync with tx_fifo.
> +			 */
> +			dev_warn_ratelimited(goog_mbox->mba->dev,
> +					     "%pOFP: unexpected outstanding msgs: %u -> %u\n",
> +					     goog_mbox->np, goog_mbox->outstanding_msgs,
> +					     outstanding_msgs);
> +			reqs_completed = 0;
> +		}
> +	}
> +
> +	trace_goog_mba_process_q_txdone(goog_mbox, reqs_completed, outstanding_msgs);
> +
> +	for (i = 0; i < reqs_completed; i++) {
> +		if (goog_mbox->tx_done_chans[i])
> +			mbox_chan_txdone(goog_mbox->tx_done_chans[i], 0);
> +	}
> +}
> +
> +/**
> + * goog_mba_handle_rx_interrupt() - Handle interrupt that remote sent a msg.
> + * @goog_mbox: The mailbox info.
> + */
> +static void goog_mba_handle_rx_interrupt(struct goog_mbox_info *goog_mbox)
> +{
> +	struct goog_mba_rx_msg msg = {
> +		.payload = goog_mbox->rx_buffer,
> +		.payload_words = goog_mbox->rx_payload_words,
> +	};
> +	unsigned int i;
> +
> +	for (i = 0; i < goog_mbox->rx_payload_words; i++)
> +		goog_mbox->rx_buffer[i] = readl(goog_mbox->iomem +
> +						MSG_OFFSET(goog_mbox->rx_idx + i));

__ioread32_copy()? Relaxed reads are still ordered before the ack
writel() to the same device, and it saves a barrier per word.

> +
> +	if (goog_mbox->queue_mode)
> +		trace_goog_mba_process_q_rx(goog_mbox);
> +	else
> +		trace_goog_mba_process_nq_rx(goog_mbox);
> +
> +	/*
> +	 * Ack the interrupt after we've read the message to local memory but
> +	 * before passing it to the client. This frees up space for the remote
> +	 * processor to send another message as the client is processing this one.
> +	 */
> +	writel(CLIENT_IRQ_STATUS_MSG_INT, goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET);
> +
> +	mbox_chan_received_data(&goog_mbox->chans[0], &msg);
> +
> +	if (goog_mbox->queue_mode) {
> +		if (msg.reset_queue)
> +			goog_mbox->rx_idx = 0;
> +		else
> +			goog_mbox->rx_idx = (goog_mbox->rx_idx + goog_mbox->rx_payload_words) %
> +					    goog_mbox->msg_buffer_words;
> +	}
> +}
> +
> +/**
> + * goog_mba_isr() - Main interrupt routine
> + * @irq: The IRQ number.
> + * @data: Data passed when registering (the goog_mbox_info for this IRQ).
> + *
> + * Return: IRQ_HANDLED if IRQ was handled; IRQ_NONE if no interrupt was found.
> + */
> +static irqreturn_t goog_mba_isr(int irq, void *data)
> +{
> +	struct goog_mbox_info *goog_mbox = data;
> +	unsigned int rx_budget = 1;
> +	u32 irq_status;
> +
> +	irq_status = readl(goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET) &
> +		     goog_mbox->irq_status_mask;
> +	if (!irq_status)
> +		return IRQ_NONE;
> +
> +	if (goog_mbox->queue_mode && goog_mbox->rx_payload_words)
> +		rx_budget = goog_mbox->msg_buffer_words / goog_mbox->rx_payload_words;
> +
> +	while (true) {
> +		if (irq_status & CLIENT_IRQ_STATUS_ACK_INT)
> +			goog_mba_handle_tx_interrupt(goog_mbox);
> +
> +		if (irq_status & CLIENT_IRQ_STATUS_MSG_INT) {
> +			goog_mba_handle_rx_interrupt(goog_mbox);

per mode ISRs (see my goog_mba_chan_ops comment) would make this simpler

> +
> +			/*
> +			 * In queue mode the RX interrupt will re-assert itself
> +			 * right after we clear it if there is more than one
> +			 * message waiting. Drain up to one full hardware queue
> +			 * worth of messages per IRQ invocation to avoid
> +			 * immediately re-triggering while still bounding time
> +			 * spent in the ISR.
> +			 *
> +			 * NOTE: we don't need to loop for the TX (Ack) case
> +			 * since TX interrupts aren't counted in the same way.
> +			 */
> +			if (goog_mbox->queue_mode && --rx_budget)
> +				irq_status = readl(goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET) &
> +					     goog_mbox->irq_status_mask;
> +			else
> +				break;
> +		} else {
> +			break;
> +		}
> +	}
> +
> +	return IRQ_HANDLED;
> +}
> +
> +/**
> + * goog_mba_send_data() - Mailbox op for send_data.
> + * @chan: The Linux mbox_chan structure associated with the mailbox.
> + * @msg: The mailbox message, expected to be of type `struct goog_mba_tx_msg`.
> + *	 If NULL, we'll assume a 0-byte doorbell-only message.
> + *
> + * Return: 0 if the data was sent; -EBUSY if the queue was full or an init
> + *	   message conflicts with in-flight transfers; other negative error
> + *	   values for other problems.
> + */
> +static int goog_mba_send_data(struct mbox_chan *chan, void *msg)
> +{
> +	struct goog_mbox_info *goog_mbox = chan->con_priv;
> +	unsigned int chan_idx = chan - goog_mbox->chans;
> +	struct device *dev = goog_mbox->mba->dev;
> +	bool queue_mode = goog_mbox->queue_mode;
> +	unsigned int payload_words = 0;
> +	const u32 *payload = NULL;
> +	bool is_init = false;
> +	unsigned int tx_idx;
> +	unsigned int i;
> +
> +	if (msg) {
> +		struct goog_mba_tx_msg *mba_msg = msg;
> +
> +		payload_words = mba_msg->payload_words;
> +		payload = mba_msg->payload;
> +		is_init = mba_msg->init;
> +	}
> +
> +	if (payload_words && !payload) {
> +		dev_err(dev, "%pOFP: Missing payload for %u words\n",

the dev_err()s in send_data() can be replaced with dev_err_ratelimited()
since the mbox core keeps a rejected message at the head of the queue and
retries it in every later send/tx_tick.

> +			goog_mbox->np, payload_words);
> +		return -EINVAL;
> +	}
> +
> +	if (is_init && !queue_mode) {
> +		dev_err(dev, "%pOFP: Init flag is only valid in queue mode\n",
> +			goog_mbox->np);
> +		return -EINVAL;
> +	}
> +
> +	if (queue_mode && !goog_mbox->tx_payload_words) {
> +		dev_err(dev, "%pOFP: Can't TX on RX-only queued mailbox\n", goog_mbox->np);
> +		return -EINVAL;
> +	}
> +
> +	if (payload_words > goog_mbox->msg_buffer_words) {
> +		dev_err(dev, "%pOFP: Payload too big: %u > %u\n",
> +			goog_mbox->np, payload_words, goog_mbox->msg_buffer_words);
> +		return -EINVAL;
> +	}
> +
> +	/*
> +	 * In non-queue mode, allow the caller to send any amount of data.
> +	 * In queue mode the amount needs to be pre-specified so we know
> +	 * how many slots are available in our message buffer.
> +	 */
> +	if (queue_mode && payload_words != goog_mbox->tx_payload_words) {
> +		dev_err(dev, "%pOFP: Payload size mismatch: %u vs %u\n",
> +			goog_mbox->np, payload_words, goog_mbox->tx_payload_words);
> +		return -EINVAL;
> +	}
> +
> +	/*
> +	 * Serialize across all channels of this mailbox so two concurrent
> +	 * sends on different channels cannot interleave their payload writes
> +	 * and ring SET_HOST_IRQ before an earlier slot has finished being
> +	 * written.
> +	 */
> +	guard(spinlock_irqsave)(&goog_mbox->lock);
> +
> +	if (!test_bit(chan_idx, goog_mbox->active_chan_mask))
> +		return -ESHUTDOWN;
> +
> +	if (queue_mode) {
> +		if (goog_mbox->init_in_flight) {
> +			dev_err(dev, "%pOFP: Cannot send while init msg is in flight\n",
> +				goog_mbox->np);

this and the next error are client programming errors. WARN_ON_ONCE()
would point at the offending caller

> +			return -EBUSY;
> +		}
> +		if (is_init && goog_mbox->outstanding_msgs) {
> +			dev_err(dev, "%pOFP: Cannot send init with %u msgs in flight\n",
> +				goog_mbox->np, goog_mbox->outstanding_msgs);
> +			return -EBUSY;
> +		}
> +		if (goog_mbox->outstanding_msgs >= goog_mbox->num_chans)
> +			return -EBUSY;
> +
> +		if (is_init)
> +			goog_mbox->tx_idx = 0;
> +
> +		tx_idx = goog_mbox->tx_idx;
> +		trace_goog_mba_send_data_q(goog_mbox, payload, payload_words);
> +	} else {
> +		tx_idx = 0;
> +		trace_goog_mba_send_data_nq(goog_mbox, payload, payload_words);
> +	}
> +
> +	for (i = 0; i < payload_words; i++)
> +		writel(payload[i], goog_mbox->iomem + MSG_OFFSET(tx_idx + i));

__iowrite32_copy()? writel() puts a barrier before every word under
the spinlock with irqs off. The doorbell writel() below still orders
the relaxed copies before the trigger.

> +
> +	/*
> +	 * We need to be careful on how we deal with `outstanding_msgs`.
> +	 * The hardware will give us an interrupt every time it transfers
> +	 * a message, but if it transfers two messages before our interrupt
> +	 * handler fires then we'll still only get one interrupt. We have
> +	 * to look at the difference between the hardware's idea of
> +	 * `outstanding_msgs` and ours to figure out how many messages were
> +	 * actually transferred.
> +	 *
> +	 * We also keep a local FIFO (`tx_fifo`) mapping each outstanding
> +	 * message slot to the `struct mbox_chan` it was submitted on so the
> +	 * interrupt handler can complete the corresponding channels in order.
> +	 */
> +	if (queue_mode) {
> +		if (is_init)
> +			goog_mbox->init_in_flight = true;
> +		else
> +			goog_mbox->tx_idx = (goog_mbox->tx_idx + payload_words) %
> +					    goog_mbox->msg_buffer_words;
> +
> +		goog_mbox->tx_fifo[goog_mbox->tx_fifo_wr_idx] = chan;
> +		goog_mbox->tx_fifo_wr_idx = (goog_mbox->tx_fifo_wr_idx + 1) %
> +					    goog_mbox->num_chans;
> +		goog_mbox->outstanding_msgs++;
> +	}
> +
> +	writel(SET_HOST_IRQ, goog_mbox->iomem + CLIENT_IRQ_TRIG_OFFSET);
> +
> +	return 0;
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
> +	struct goog_mbox_info *goog_mbox = chan->con_priv;
> +	unsigned int chan_idx = chan - goog_mbox->chans;
> +
> +	guard(mutex)(&goog_mbox->startup_lock);
> +
> +	if (goog_mbox->active_chans == 0) {
> +		/*
> +		 * Because the Linux IRQ is still disabled and no channels are
> +		 * active, queue state can be verified and reset locklessly.
> +		 */
> +		if (goog_mbox->queue_mode) {
> +			if (goog_mbox->tx_payload_words) {
> +				u32 outstanding = readl(goog_mbox->iomem +
> +							CLIENT_OUTSTANDING_MSG);
> +
> +				if (outstanding) {
> +					dev_err(goog_mbox->mba->dev,
> +						"%pOFP: %u TX msgs still outstanding on startup\n",
> +						goog_mbox->np, outstanding);
> +					return -EBUSY;
> +				}
> +
> +				memset(goog_mbox->tx_fifo, 0,
> +				       goog_mbox->num_chans * sizeof(*goog_mbox->tx_fifo));
> +				goog_mbox->tx_idx = 0;
> +				goog_mbox->tx_fifo_rd_idx = 0;
> +				goog_mbox->tx_fifo_wr_idx = 0;
> +				goog_mbox->outstanding_msgs = 0;
> +				goog_mbox->init_in_flight = false;
> +			} else {
> +				/*
> +				 * Start a new RX session at slot 0 so a
> +				 * rebinding client sees the remote's reset/init
> +				 * message (written at slot 0) instead of
> +				 * reading a stale prior slot.
> +				 */
> +				goog_mbox->rx_idx = 0;

This assumes the remote restarts its RX ring together with our channel
startup. With the CPM client, the RX channel is started before the init
message goes out on the TX mailbox and as far as I can tell the remote
resets its rings on that init. Anything it sends in between would be
read at the wrong slot. Should the RX reset be tied to the protocol
rather than the channel startup?

> +			}
> +		}
> +
> +		/*
> +		 * Clear any stale ACK interrupt from a previous session
> +		 * without touching MSG_INT (so pending RX messages are not
> +		 * lost), then enable HW IRQ generation.
> +		 */
> +		if (goog_mbox->irq_status_mask & CLIENT_IRQ_STATUS_ACK_INT)
> +			writel(CLIENT_IRQ_STATUS_ACK_INT,
> +			       goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET);
> +		writel(goog_mbox->irq_config,
> +		       goog_mbox->iomem + CLIENT_IRQ_CONFIG_OFFSET);

is the block always-on? if an MBA instance can lose state in system
suspend its interrupt enable is never restored.

> +	}
> +
> +	scoped_guard(spinlock_irqsave, &goog_mbox->lock)
> +		__set_bit(chan_idx, goog_mbox->active_chan_mask);
> +
> +	if (goog_mbox->active_chans++ == 0)
> +		enable_irq(goog_mbox->irq);
> +
> +	return 0;
> +}
> +
> +/**
> + * goog_mba_shutdown() - Mailbox op for shutdown.
> + * @chan: The Linux mbox_chan structure associated with the mailbox.
> + */
> +static void goog_mba_shutdown(struct mbox_chan *chan)
> +{
> +	struct goog_mbox_info *goog_mbox = chan->con_priv;
> +	bool is_tx_queue = goog_mbox->queue_mode && goog_mbox->tx_payload_words;
> +	unsigned int chan_idx = chan - goog_mbox->chans;
> +
> +	guard(mutex)(&goog_mbox->startup_lock);
> +
> +	scoped_guard(spinlock_irqsave, &goog_mbox->lock) {
> +		__clear_bit(chan_idx, goog_mbox->active_chan_mask);
> +
> +		if (is_tx_queue) {
> +			unsigned int i;
> +
> +			for (i = 0; i < goog_mbox->outstanding_msgs; i++) {
> +				unsigned int idx = (goog_mbox->tx_fifo_rd_idx + i) %
> +						   goog_mbox->num_chans;
> +
> +				if (goog_mbox->tx_fifo[idx] == chan)
> +					goog_mbox->tx_fifo[idx] = NULL;
> +			}
> +		}
> +	}
> +
> +	if (--goog_mbox->active_chans == 0) {
> +		disable_irq(goog_mbox->irq);
> +		writel(0x0, goog_mbox->iomem + CLIENT_IRQ_CONFIG_OFFSET);
> +
> +		if (is_tx_queue) {
> +			u32 outstanding;
> +			int ret;
> +
> +			/*
> +			 * Wait for in-flight TX messages to be consumed by the
> +			 * host so a subsequent startup sees an empty hardware
> +			 * queue.
> +			 */
> +			ret = readl_poll_timeout(goog_mbox->iomem + CLIENT_OUTSTANDING_MSG,
> +						 outstanding, !outstanding,
> +						 TX_SHUTDOWN_POLL_US,
> +						 TX_SHUTDOWN_TIMEOUT_US);
> +			if (ret)
> +				dev_warn(goog_mbox->mba->dev,
> +					 "%pOFP: %u TX msgs still outstanding on shutdown\n",
> +					 goog_mbox->np, outstanding);
> +		}
> +	} else if (is_tx_queue) {
> +		synchronize_irq(goog_mbox->irq);
> +	}
> +}
> +
> +static const struct mbox_chan_ops goog_mba_chan_ops = {
> +	.send_data = goog_mba_send_data,
> +	.startup = goog_mba_startup,
> +	.shutdown = goog_mba_shutdown,
> +};

see my goog_mba_mbox_init() comment below. send_data(), startup(),
shutdown() and the ISR all branch on the mode. Per-mode ops and ISRs
chosen at init would drop those branches and the runtime
"init only in queue mode" / "can't TX on RX-only queue" checks.

> +
> +/**
> + * goog_mba_fw_xlate() - Translate fwnode reference args to an unbound channel.
> + * @mbox: The mailbox controller.
> + * @sp: The fwnode reference arguments.
> + *
> + * Return: The next free mbox_chan, or an ERR_PTR() on failure.
> + */
> +static struct mbox_chan *goog_mba_fw_xlate(struct mbox_controller *mbox,
> +					   const struct fwnode_reference_args *sp)
> +{
> +	int i;
> +
> +	if (sp->nargs)
> +		return ERR_PTR(-EINVAL);
> +
> +	/*
> +	 * In TX queue mode, each hardware queue slot is exposed as a virtual
> +	 * channel while the DT binding uses #mbox-cells = <0>. Return the next
> +	 * unclaimed channel so clients can request all queue slots.
> +	 */
> +	for (i = 0; i < mbox->num_chans; i++) {
> +		if (!mbox->chans[i].cl)
> +			return &mbox->chans[i];
> +	}
> +
> +	return ERR_PTR(-EBUSY);
> +}
> +
> +/**
> + * goog_mba_get_msg_buf_words() - Return # msg buffer words in HW for this mailbox.
> + * @mba: The mailbox array info.
> + * @np: The device tree node associated with this mailbox.
> + * @words: Output parameter for the number of 32-bit words in the hardware
> + *	   message buffer.
> + *
> + * Return: 0 on success, or a negative error code (already logged).
> + */
> +static int goog_mba_get_msg_buf_words(struct goog_mba_info *mba,
> +				      struct device_node *np,
> +				      unsigned int *words)
> +{
> +	struct device *dev = mba->dev;
> +	unsigned int index;
> +	u32 reg_offset;
> +
> +	/*
> +	 * Each mailbox's untranslated reg offset within the client region
> +	 * mapped by `ranges` is spaced by CLIENT_REG_STRIDE (4 KiB), giving
> +	 * its index in the global registers.
> +	 */
> +	if (of_n_addr_cells(np) != 1 ||
> +	    of_property_read_u32_index(np, "reg", 0, &reg_offset))

of_property_read_reg()?

> +		return dev_err_probe(dev, -EINVAL,
> +				     "%pOFP: Failed to read reg offset\n", np);
> +
> +	if (reg_offset % CLIENT_REG_STRIDE)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "%pOFP: Unaligned reg offset: %#x\n",
> +				     np, reg_offset);
> +
> +	index = reg_offset / CLIENT_REG_STRIDE;
> +	if (mba->global_size < GLOBAL_NUM_MSG_REG_BASE ||
> +	    index >= (mba->global_size - GLOBAL_NUM_MSG_REG_BASE) / sizeof(u32))
> +		return dev_err_probe(dev, -EINVAL,
> +				     "%pOFP: Mailbox index %u out of global register range\n",
> +				     np, index);
> +
> +	*words = readl(mba->global_iomem + GLOBAL_NUM_MSG_REG_OFFSET(index));
> +	if (*words > GOOG_MBA_MAX_MSG_WORDS)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "%pOFP: Hardware reported invalid buffer size: %u\n",
> +				     np, *words);
> +
> +	return 0;
> +}
> +
> +/**
> + * of_node_put_void() - of_node_put() for passing to devm_add_action_or_reset().
> + * @data: Our struct device_node pointer.
> + */
> +static void of_node_put_void(void *data)
> +{
> +	of_node_put(data);
> +}
> +
> +/**
> + * goog_mba_mbox_init() - Initialize one single mailbox.
> + * @mba: The array containing this mailbox.
> + * @np: The device tree node associated with this mailbox.
> + *
> + * Return: 0 or a negative error code. Errors other than -ENOMEM have already
> + *	   been logged.
> + */
> +static int goog_mba_mbox_init(struct goog_mba_info *mba, struct device_node *np)
> +{
> +	struct device *dev = mba->dev;
> +	struct goog_mbox_info *goog_mbox;
> +	struct mbox_controller *mbox;
> +	unsigned int msg_buffer_words;
> +	unsigned int num_chans = 1;
> +	u32 tx_payload_words = 0;
> +	u32 rx_payload_words = 0;
> +	resource_size_t iomem_size;
> +	void __iomem *iomem;
> +	unsigned int i;
> +	bool queue_mode;
> +	int ret;
> +
> +	iomem = devm_of_iomap(dev, np, 0, &iomem_size);
> +	if (IS_ERR(iomem))
> +		return dev_err_probe(dev, PTR_ERR(iomem),
> +				     "%pOFP: Failed to map memory\n", np);
> +
> +	queue_mode = of_property_read_bool(np, "google,mba-queue-mode");
> +	of_property_read_u32(np, "google,rx-payload-words", &rx_payload_words);
> +	of_property_read_u32(np, "google,tx-payload-words", &tx_payload_words);
> +
> +	ret = goog_mba_get_msg_buf_words(mba, np, &msg_buffer_words);
> +	if (ret)
> +		return ret;
> +
> +	if (iomem_size < MSG_OFFSET(msg_buffer_words))
> +		return dev_err_probe(dev, -EINVAL,
> +				     "%pOFP: Register window too small: %llu < %zu\n",
> +				     np, (unsigned long long)iomem_size,
> +				     MSG_OFFSET(msg_buffer_words));
> +
> +	if (queue_mode && !msg_buffer_words)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "%pOFP: Queue mode requires non-zero buffer\n", np);
> +
> +	if (tx_payload_words && !queue_mode)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "%pOFP: Don't specify TX payload (%u) unless queue-mode\n",
> +				     np, tx_payload_words);
> +
> +	/*
> +	 * HW can handle full duplex but there is no current scheme for dividing
> +	 * up the message buffer between TX and RX portions. Non-queue mode
> +	 * could work half-duplex, but that doesn't make sense in queue mode.
> +	 * Thus queue mode requires either RX or TX payload words, not both.
> +	 */
> +	if (queue_mode && ((!rx_payload_words && !tx_payload_words) ||
> +			   (rx_payload_words && tx_payload_words)))
> +		return dev_err_probe(dev, -EINVAL,
> +				     "%pOFP: Queue mode requires either RX or TX payload words\n",
> +				     np);
> +
> +	if (msg_buffer_words < rx_payload_words)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "%pOFP: Buffer (%u) < RX Payload (%u)\n",
> +				     np, msg_buffer_words, rx_payload_words);
> +	if (queue_mode && rx_payload_words && msg_buffer_words % rx_payload_words != 0)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "%pOFP: Queue buffer (%u) must be multiple of RX payload (%u)\n",
> +				     np, msg_buffer_words, rx_payload_words);
> +
> +	if (tx_payload_words && msg_buffer_words % tx_payload_words != 0)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "%pOFP: Queue buffer (%u) must be multiple of TX payload (%u)\n",
> +				     np, msg_buffer_words, tx_payload_words);
> +
> +	if (tx_payload_words)
> +		num_chans = msg_buffer_words / tx_payload_words;
> +
> +	goog_mbox = devm_kzalloc(dev, struct_size(goog_mbox, chans, num_chans), GFP_KERNEL);
> +	if (!goog_mbox)
> +		return -ENOMEM;
> +
> +	goog_mbox->num_chans = num_chans;
> +	goog_mbox->mba = mba;
> +	goog_mbox->iomem = iomem;
> +	goog_mbox->queue_mode = queue_mode;
> +	goog_mbox->rx_payload_words = rx_payload_words;
> +	goog_mbox->tx_payload_words = tx_payload_words;
> +	goog_mbox->msg_buffer_words = msg_buffer_words;
> +
> +	if (queue_mode && tx_payload_words) {
> +		goog_mbox->irq_config = ENABLE_HOST_AUTO_ACK | CLIENT_IRQ_MASK_ACK_INT;
> +		goog_mbox->irq_status_mask = CLIENT_IRQ_STATUS_ACK_INT;
> +	} else if (queue_mode && rx_payload_words) {
> +		goog_mbox->irq_config = CLIENT_IRQ_MASK_MSG_INT;
> +		goog_mbox->irq_status_mask = CLIENT_IRQ_STATUS_MSG_INT;
> +	} else {
> +		goog_mbox->irq_config = ENABLE_HOST_AUTO_ACK |
> +					CLIENT_IRQ_MASK_MSG_INT |
> +					CLIENT_IRQ_MASK_ACK_INT;
> +		goog_mbox->irq_status_mask = CLIENT_IRQ_STATUS_MSG_INT |
> +					     CLIENT_IRQ_STATUS_ACK_INT;

were all 3 modes tested with this driver?

> +	}
> +
> +	of_node_get(np);
> +	ret = devm_add_action_or_reset(dev, of_node_put_void, np);

we shall introduce a devm_of_node_get(), I can look into this.

Until then goog_mba_of_node_put()? The unprefixed name looks like an
OF core helper

> +	if (ret)
> +		return ret;
> +	goog_mbox->np = np;
> +
> +	if (rx_payload_words) {
> +		goog_mbox->rx_buffer = devm_kcalloc(dev, rx_payload_words,
> +						    sizeof(*goog_mbox->rx_buffer), GFP_KERNEL);
> +		if (!goog_mbox->rx_buffer)
> +			return -ENOMEM;
> +	}
> +
> +	mbox = &goog_mbox->mbox;
> +	if (queue_mode && tx_payload_words) {

TX and RX queue setup are mutually exclusive, as in the irq_config
block above. We can have a mode enum and a single switch covering
the IRQ config and TX queue alocations.

> +		goog_mbox->tx_fifo = devm_kcalloc(dev, num_chans, sizeof(*goog_mbox->tx_fifo),
> +						  GFP_KERNEL);
> +		if (!goog_mbox->tx_fifo)
> +			return -ENOMEM;
> +
> +		goog_mbox->tx_done_chans = devm_kcalloc(dev, num_chans,
> +							sizeof(*goog_mbox->tx_done_chans),
> +							GFP_KERNEL);
> +		if (!goog_mbox->tx_done_chans)
> +			return -ENOMEM;
> +
> +		mbox->fw_xlate = goog_mba_fw_xlate;
> +	}
> +
> +	mbox->fwnode = of_fwnode_handle(np);
> +	mbox->dev = dev;
> +	mbox->ops = &goog_mba_chan_ops;
> +	mbox->chans = goog_mbox->chans;
> +	mbox->num_chans = num_chans;
> +	mbox->txdone_irq = true;
> +	spin_lock_init(&goog_mbox->lock);
> +	ret = devm_mutex_init(dev, &goog_mbox->startup_lock);
> +	if (ret)
> +		return ret;
> +
> +	for (i = 0; i < num_chans; i++)
> +		goog_mbox->chans[i].con_priv = goog_mbox;
> +
> +	/* Start with all interrupts disabled and cleared */
> +	writel(0x0, goog_mbox->iomem + CLIENT_IRQ_CONFIG_OFFSET);
> +	writel(CLIENT_IRQ_STATUS_MSG_INT | CLIENT_IRQ_STATUS_ACK_INT,
> +	       goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET);
> +
> +	goog_mbox->irq = of_irq_get(np, 0);
> +	if (goog_mbox->irq <= 0) {
> +		if (goog_mbox->irq == 0)
> +			goog_mbox->irq = -EINVAL;
> +		return dev_err_probe(dev, goog_mbox->irq, "%pOFP: Failed to get IRQ\n", np);
> +	}
> +	ret = devm_request_irq(dev, goog_mbox->irq, goog_mba_isr,
> +			       IRQF_NO_SUSPEND | IRQF_NO_AUTOEN,
> +			       NULL, goog_mbox);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "%pOFP: Failed to request interrupt\n", np);

devm_request_irq() already reports failures with dev_err_probe(), so
this can just return ret. Also, with a NULL devname every mailbox
shows up under the same name in /proc/interrupts. A per-child name
would tell them apart.

> +
> +	ret = devm_mbox_controller_register(dev, mbox);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "%pOFP: Failed to register mailbox controller\n", np);
> +
> +	return 0;
> +}

This is ~165 lines mixing parsing, validation, mode specific setup and
common registration. With the v4 properties, splitting it by phase might
read better. Something along the lines:

struct goog_mba_conv {
	enum goog_mba_mode mode;
	unsigned int msg_buffer_words;
	unsigned int rx_payload_words;
	unsigned int tx_payload_words;
};

static unsigned int goog_mba_num_chans(const struct goog_mba_conv *conv)
{
	/* One channel per hardware slot in TX queue mode, else one channel. */
	if (conv->mode == GOOG_MBA_MODE_TX_QUEUE)
		return conv->msg_buffer_words / conv->tx_payload_words;
	return 1;
}

static int goog_mba_mbox_init(struct goog_mba_info *mba, struct device_node *np)
{
	struct goog_mba_conv conv;
	unsigned int num_chans;
	...
	iomem = devm_of_iomap(dev, np, 0, &iomem_size);
	...
	ret = goog_mba_parse_conv(mba, np, iomem_size, &conv);  /* fills all of conv */
	if (ret)
		return ret;

	num_chans = goog_mba_num_chans(&conv);
	goog_mbox = devm_kzalloc(dev, struct_size(goog_mbox, chans, num_chans), GFP_KERNEL);
	if (!goog_mbox)
		return -ENOMEM;

	goog_mbox->num_chans = num_chans;
	goog_mbox->conv = conv;
	...
	ret = goog_mba_setup_mode(goog_mbox);  /* switch (conv.mode): irq_config, rx_buffer, txq.fifo/done, fw_xlate */
	...
	/* common: controller, locks, HW reset, IRQ, register */
}

If you do restructure for v4, the mode could also select the ops, ISR and
IRQ config (see my goog_mba_chan_ops comment).
With a per-mode table holding those plus a setup hook for the
mode-specific allocations, goog_mba_mbox_init() wouldn't need the switch
I suggested at all: parse the mode, pick &modes[mode], call its setup,
then do the common registration.

> +
> +/**
> + * goog_mba_probe() - MBA probe routine.
> + * @pdev: Our platform device.
> + *
> + * Return: 0 or a negative error code.
> + */
> +static int goog_mba_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct goog_mba_info *mba;
> +	struct resource *global_res;
> +	int ret;
> +
> +	mba = devm_kzalloc(dev, sizeof(*mba), GFP_KERNEL);
> +	if (!mba)
> +		return -ENOMEM;
> +	mba->dev = dev;
> +
> +	/*
> +	 * The first memory range is the memory range that the other side
> +	 * of the mailbox uses. The second memory range is the shared/global
> +	 * range.
> +	 */
> +	mba->global_iomem = devm_platform_get_and_ioremap_resource(pdev, 1, &global_res);
> +	if (IS_ERR(mba->global_iomem))
> +		return dev_err_probe(dev, PTR_ERR(mba->global_iomem),
> +				     "Failed to iomap global region\n");

devm_platform_get_and_ioremap_resource() already reports every failure
with dev_err_probe(), so this can just return PTR_ERR().

> +	mba->global_size = resource_size(global_res);
> +
> +	for_each_available_child_of_node_scoped(dev->of_node, child_np) {
> +		ret = goog_mba_mbox_init(mba, child_np);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static const struct of_device_id goog_mba_match[] = {
> +	{ .compatible = "google,lga-mailbox-array" },
> +	{ /* Sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(of, goog_mba_match);
> +
> +static struct platform_driver goog_mba_driver = {
> +	.driver = {
> +		.name = "goog-mba",
> +		.of_match_table = goog_mba_match,
> +	},
> +	.probe = goog_mba_probe,
> +};
> +
> +module_platform_driver(goog_mba_driver);
> +
> +MODULE_DESCRIPTION("Google MailBox Array (MBA) Driver");
> +MODULE_AUTHOR("Douglas Anderson <dianders@chromium.org>");
> +MODULE_LICENSE("GPL");
> diff --git a/include/linux/mailbox/goog-mba-message.h b/include/linux/mailbox/goog-mba-message.h
> new file mode 100644
> index 000000000000..2a8438280ae0
> --- /dev/null
> +++ b/include/linux/mailbox/goog-mba-message.h
> @@ -0,0 +1,65 @@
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
> +/**
> + * struct goog_mba_tx_msg - Transmit message passed to mbox_send_message()
> + *
> + * Passed as the @mssg pointer to mbox_send_message() for a goog-mba mailbox.
> + * Clients sending a 0-word doorbell-only message may pass NULL instead.
> + */
> +struct goog_mba_tx_msg {

could the lifetime be documented here? A short overview of how each mode
is used would also fit at the top of this header, since it's what client
drivers use.

> +	/** @payload: The contents of the message to send. */
> +	const u32 *payload;
> +
> +	/** @payload_words: The number of 32-bit words in the payload. */
> +	u16 payload_words;
> +
> +	/**
> +	 * @init: Send as a queue initialization message.
> +	 *
> +	 * Tell the mailbox driver that this is a special "initialize"
> +	 * message for a queue-based mailbox. The driver writes the message
> +	 * at the start of the queue (index 0) and leaves the queue index at
> +	 * 0 afterward so the next regular message also starts at index 0.
> +	 * Callers must ensure no other TX messages are in flight when sending
> +	 * an init message and must wait for its TX completion before sending
> +	 * regular messages.
> +	 */

worth saying what happens if ordering is violated

> +	bool init;
> +};
> +
> +/**
> + * struct goog_mba_rx_msg - Receive message passed to client rx_callback()
> + *
> + * Passed as the @mssg pointer to the client's rx_callback() when a message
> + * is received on a goog-mba mailbox.

maybe worth mentioning it is valid only during rx_callback, which runs in atomic
context

> + */
> +struct goog_mba_rx_msg {
> +	/** @payload: The contents of the message received. */
> +	const u32 *payload;
> +
> +	/** @payload_words: The number of 32-bit words in the payload. */
> +	u16 payload_words;
> +
> +	/**
> +	 * @reset_queue: Reset the RX queue index to 0 after this message.
> +	 *
> +	 * Initialized to false by the mailbox driver before invoking
> +	 * rx_callback(). For a queue-based mailbox, the client may set this
> +	 * to true if the received message indicates that the remote side
> +	 * reset its queue without advancing its queue index, telling the
> +	 * driver to reset its RX index to 0 instead of advancing it.
> +	 */
> +	bool reset_queue;

is this used somewhere?

Cheers,
ta
