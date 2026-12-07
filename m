Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681981;
	b=D23o1MP6aQKyomQqIKg4q8nx6XzGv8BE/keuAwZRJXQs6Q5cNUXi0o57RRZ05kT9QfWf
	 yjNjLl4Ge4Hu01E4zF2wdFiTjHqTgaa8K/RKtnJqGPpAsF2bszHMQgsIsXpw96PvoPIDL
	 TfNwwbIA/HQGDRk44//nDrPpzlau/j8jjEYXa+hVCCIjYuEUdrAhyJEr8E016xYxPcw7D
	 9A1l7wNEwqXk7gqoHDJIprqAMHC9fuL/l16ZfLVSKYB88MaQrtVXDwWvLa1vT0vQEEFvS
	 /PjWAOKyPxAEcOy2YhTvLYEnDvQlLQM42FT4CR83B+2tO1oHufTE/RJA42aEqv/8haw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pPXUaAmUIPbGbtTmrkK9nwOZ+ui1uHc+J367sH2df6I=;
	b=SscNDCgrRBp9iiO6qEPRRETuUj2MdTIsgoH4KrPCWqmU8U6BF1+uqUapih6yGYz9z/3B
	 AI3PRS+BgooBWmJm2O0wZbp/nzA8tQuiLnSmpC4Nq/t5SMQ0ocpZ4VfBiJd1sOgYIOzyD
	 KTCDXtdXDZ03vAsHOjWGINml7PdavjjkyMxiNZvddfuxydRGmvHIiCuy6+aZGPpzzcG0z
	 k4IAJKCp6yRIp77mA7mUgyEv87fPe2YiBla3++J/sLR0fQ6i8gJ+mQ47q1Siohawh7Dyq
	 DBPQxI8196IPtVUuyEvcn6POW78vhwxrjmOnfdJs4IoX76Tz7wkmJbq+hzS+fZSWNMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TrbKnUtA;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072FF606A33C
	for <linux-hardening@vger.kernel.org>; Mon,  7 Dec 2026 22:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 072FF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TrbKnUtA
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so6996368eec.1
        for <linux-hardening@vger.kernel.org>; Mon, 07 Dec 2026 14:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796681978; x=1797286778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pPXUaAmUIPbGbtTmrkK9nwOZ+ui1uHc+J367sH2df6I=;
        b=TrbKnUtAwJYYfMrVI7r8SCZ8NB6exRhyUUtVKh0O975/p+gqbvUt4/YoDsvWP0KtMS
         RHr4NekosPUofPbmhUIxjyd5onkMxSuVEaVNFRCWyLADuoxj+Fly1ArJIjtQC3CwdLga
         pole0sk2EhFPoF44wUXQePLS8qPclFmpbXicM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681978; x=1797286778;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pPXUaAmUIPbGbtTmrkK9nwOZ+ui1uHc+J367sH2df6I=;
        b=yuxlL5B4/ktYG9FkLqYdk5kxeyjmMJ64kYBzY8PhQUOL3t+/YDZokIkKu7mmdAyhwa
         KFhpVTGZEwsFC3/R9izF+Ygn+C94PSLB/GkIDokTR3rPJX8kNnlwxOSMic1aCUxYJvI2
         1ADneZVkC6TLLehX5owJD3qx/tOrqidbWi8NF70y5iIHeuHFZpy+ybF97MREjuUHLcJx
         TPph8X/huUPmORwfzoRrlHfQUxFFXuJZfdw1AUHBBylNpDCw8lAsCvIKFQ4K7zci11ID
         J18YyIzzbzT5gNuCdSWHkVCBFIx+siUWtUfIJ6gabHKHLe5Cr9PBb147U1vxJDLuqyoI
         9VRA==
X-Forwarded-Encrypted: i=1; AL+hErG0/mccmyFxPUYOfivz/w065Wwmz6/TD+GEGTiVG1f0QcQbG4XbFTfkAnChX9fcOGuOwQqKyqIglPdSQyGG+ds=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8tJ+MgtXHzt69r6uGRuFGV6wUF9G9zIuOYX7aQiSIClfkymmu
	wJ5TJLE33De9qshBTMsHgKb7ZKJQC5aL3ZW9zhGLWMlXmOMT6Tw7iz7KzwORa+y0hQ==
X-Gm-Gg: AZFdTZdKMdpUNQwN+RGY/iS8xDYGEs58+iEZrOwCkmMo9L2DRaudBVEMAosqSmISDSc
	DHUzuF5N4EJYzd19A3ALFFOcdjLCJtTeN0TWv53EmYLjDoMEiCS/kry10JyccpPIRXpMz0jS4Vu
	fBrS8UIZjORHlQhBYvxj2r7vL+Q9M8ozFe+8nTQJlw5Kd8ZcE94JJEkt8evS5Ir7hDiD5BFQpWd
	zFqCh6RflFPYxyL7oUGbj4tKDhG8DraZ7dvwG1oGY8U96tOGd9ZzD+olbvhUZcBj9GK1BZHIN+I
	J5OiOog6zTf1PqIIeVCmTlTQ+/Nr+pUAGqhqppTa9tl7AsnmIiW2BL7RPUE4xbL2L9c8oOwVx26
	A3WIgTSGpThYzeCzGxvyjooE0r5I0kLD1iy1iukCgmsxsndlPRfM0UI7GSqHjSN/S03KU68Jvl6
	DF07YzRzLW7OqViJZJtn0JjjF42V6ULVvcMm0/jnbXSHFtNAFjBcahUzaX0Ss7FUvJd5AQRGBsM
	H0DtTcYjbbm5kjYKFvR5v5EEsUBrTgynxZWhD28ReLMbMRvwMBxcpl9tSjb4tMgJmzP/0CGcvp6
	IchxURrSKXRHLFMPiToj1xdZDtHbiU386Pz3G7V7h5wgeOcEfiJfWYIjJC6YM4P/hBLFcB5Vj3y
	K5scZxs+g5bDSaA==
X-Received: by 2002:a05:693c:65ca:b0:36c:b138:651e with SMTP id 5a478bee46e88-3875212d2a9mr11701258eec.22.1796681977608;
        Mon, 07 Dec 2026 14:19:37 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:f608:afbc:4202:95da])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm49736897eec.3.2026.12.07.14.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:19:36 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Lucas Wei <lucaswei@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Joonwon Kang <joonwonkang@google.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Subhash Jadavani <sjadavani@google.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Brian Norris <briannorris@chromium.org>,
	Douglas Anderson <dianders@chromium.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v3 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox driver
Date: Mon,  7 Dec 2026 14:17:59 -0800
Message-ID: <20261207141749.v3.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207221902.1761867-1-dianders@chromium.org>
References: <20261207221902.1761867-1-dianders@chromium.org>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a driver for the MailBox Array IP block present in Laguna SoCs
(AKA "lga", AKA "Google Tensor G5"). The mailbox hardware and theory
of operation is described in detail in the devicetree bindings.

This driver uses two improvements to the mailbox core in order to
function cleanly. Notably:
* mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
* mailbox: Find a matching mailbox by fwnode rather than device

The goog-mba hardware and conventions used to communicate to remote
processors is described in detail in the bindings file. See the
bindings patch ("dt-bindings: mailbox: goog-mba: Add goog-mba mailbox
bindings").

The most unique thing about this mailbox controller is that some
instances of it are designed with a hardware queue, so multiple
mailbox messages can be in flight at once. For RX, this works
seamlessly. For TX, in order to fit into the Linux mailbox framework
we expose a single mailbox as several channels (one per queue slot) so
the mailbox client can effectively use the queue. A custom `fw_xlate`
callback returns the next unclaimed channel when `#mbox-cells = <0>`.

Signed-off-by: Douglas Anderson <dianders@chromium.org>
---
This driver is a rewrite from the downstream driver used in Pixel
phones, which jumped through some awkward hoops because of the way it
got queuing to work.

Changes in v3:
- Add ARCH_GOOGLE || COMPILE_TEST, OF, and HAS_IOMEM dependencies in
  Kconfig (Jassi).
- Change payload_words from u8 to u16 in goog_mba_{tx,rx}_msg so 256
  words does not truncate to 0 (Jassi), and cap hardware-reported
  buffer size at 256 words.
- Add top-level kernel-doc headers for structs in goog-mba-message.h
  (Jassi) and goog-mba-priv.h, and fix stale/minor member and section
  comments in goog-mba-priv.h.
- Fix TRACE_INCLUDE_PATH to ../../drivers/mailbox and trace RX before
  advancing rx_idx (Jassi).
- Guard memcpy() in payload tracepoints so zero-payload transfers do
  not call memcpy(..., NULL, 0).
- Remove unused headers/macros, add direct includes, drop double blank
  line, use unsigned loop counters, and rename platform_driver to
  goog_mba_driver (Jassi).
- Use BIT() for SET_HOST_IRQ and CLIENT_IRQ_STATUS_* definitions and
  devm_mutex_init() for startup_lock.
- Validate payload pointer when payload_words > 0 (Jassi).
- Reject init flag outside queue mode and check RX-only queued TX
  before payload size in goog_mba_send_data().
- Write TX queue init messages at index 0 (resetting tx_idx before
  writing rather than only afterward) and reject overlapping init or
  regular TX sends while an init or prior TX message is in flight.
- Add a reset_queue output flag to struct goog_mba_rx_msg so queue-mode
  clients can reset rx_idx to 0 on a remote reset message.
- Only enable ACK_INT (and ENABLE_HOST_AUTO_ACK) on TX-only queued
  mailboxes and MSG_INT on RX-only queued mailboxes (Jassi).
- Mask CLIENT_IRQ_STATUS reads to enabled direction bits and bound the
  queued RX drain loop to one hardware queue per IRQ in goog_mba_isr().
- Use spinlock_irqsave in goog_mba_handle_tx_interrupt() (safe under
  threadirqs), pop completed tx_fifo entries into a staging array under
  the same lock acquisition that updates outstanding_msgs, and keep
  software outstanding_msgs unchanged if hardware reports a larger
  count.
- Track active channels in a bitmap to reject late sends during
  shutdown, clear freed channels from tx_fifo, synchronize_irq() if
  other channels remain active, and clear CLIENT_IRQ_CONFIG then poll
  CLIENT_OUTSTANDING_MSG == 0 when the last channel shuts down.
- On startup (0 -> 1 active channels), fail with -EBUSY if hardware
  still reports outstanding TX messages, reset tx_fifo/tx_idx/rx_idx
  locklessly while the IRQ is disabled, clear stale ACK_INT without
  touching MSG_INT, and write CLIENT_IRQ_CONFIG.
- Derive global register index from the untranslated child reg offset
  divided by CLIENT_REG_STRIDE instead of masking the physical address
  with magic constants (Jassi), fixing non-128 KiB aligned MBA
  instances and checking #address-cells, alignment, child register
  window size, and global region bounds.
- Drop optional-global CLIENT_NUM_MSG_REG fallback to match the updated
  DT binding (Krzysztof) and map the global resource once (Jassi).
- Move IRQ setup/request after buffer/lock initialization and right
  before registering the mailbox controller (Jassi).
- Move the DT binding's MAINTAINERS entry into the bindings patch.

Changes in v2:
- Expose a mailbox channel per TX queue slot instead of adding
  `has_queue` to the mailbox core.
- For queue mode, read `google,tx-payload-words` from DT instead of
  detecting TX payload size on the first transfer.
- Match "google,lga-mailbox-array" instead of "google,mailbox-array".
- Move MAINTAINERS entries under GOOGLE TENSOR SoC SUPPORT.
- Use guard(spinlock_irqsave) and scoped_guard(spinlock).

 MAINTAINERS                              |   2 +
 drivers/mailbox/Kconfig                  |  11 +
 drivers/mailbox/Makefile                 |   2 +
 drivers/mailbox/goog-mba-priv.h          | 171 +++++
 drivers/mailbox/goog-mba-trace.h         | 187 ++++++
 drivers/mailbox/goog-mba.c               | 796 +++++++++++++++++++++++
 include/linux/mailbox/goog-mba-message.h |  65 ++
 7 files changed, 1234 insertions(+)
 create mode 100644 drivers/mailbox/goog-mba-priv.h
 create mode 100644 drivers/mailbox/goog-mba-trace.h
 create mode 100644 drivers/mailbox/goog-mba.c
 create mode 100644 include/linux/mailbox/goog-mba-message.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 5e4c23db76b5..5d5410d495c0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11432,11 +11432,13 @@ F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/
 F:	arch/arm64/boot/dts/google/
 F:	drivers/clk/samsung/clk-gs101.c
+F:	drivers/mailbox/goog-mba*
 F:	drivers/phy/phy-google-usb.c
 F:	drivers/soc/samsung/gs101-pmu.c
 F:	drivers/phy/samsung/phy-gs101-ufs.c
 F:	drivers/usb/dwc3/dwc3-google.c
 F:	include/dt-bindings/clock/google,gs101*
+F:	include/linux/mailbox/goog-mba-message.h
 K:	[gG]oogle.?[tT]ensor
 
 GPD FAN DRIVER
diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
index ab869769e278..2b3fa6bd512a 100644
--- a/drivers/mailbox/Kconfig
+++ b/drivers/mailbox/Kconfig
@@ -409,4 +409,15 @@ config AXIADO_MAILBOX
 	  Axiado SoCs.
 	  If unsure, say N.
 
+config GOOG_MBA_MBOX
+	tristate "Google Tensor MBA Mailbox"
+	depends on ARCH_GOOGLE || COMPILE_TEST
+	depends on OF
+	depends on HAS_IOMEM
+	help
+	  An implementation of the Google MailBox Array (MBA) driver present in
+	  Google Tensor SoCs starting with Laguna (G5). It is used for
+	  inter-processor communication between the application processor and
+	  co-processors.
+
 endif
diff --git a/drivers/mailbox/Makefile b/drivers/mailbox/Makefile
index 45dc59bb3e7f..8c3baac92424 100644
--- a/drivers/mailbox/Makefile
+++ b/drivers/mailbox/Makefile
@@ -86,3 +86,5 @@ obj-$(CONFIG_BCM74110_MAILBOX)	+= bcm74110-mailbox.o
 obj-$(CONFIG_RISCV_SBI_MPXY_MBOX)	+= riscv-sbi-mpxy-mbox.o
 
 obj-$(CONFIG_AXIADO_MAILBOX)	+= axiado-mailbox.o
+
+obj-$(CONFIG_GOOG_MBA_MBOX)	+= goog-mba.o
diff --git a/drivers/mailbox/goog-mba-priv.h b/drivers/mailbox/goog-mba-priv.h
new file mode 100644
index 000000000000..f0fc3d36fb8e
--- /dev/null
+++ b/drivers/mailbox/goog-mba-priv.h
@@ -0,0 +1,171 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2025 Google LLC
+ */
+
+#ifndef _GOOG_MBA_PRIV_H_
+#define _GOOG_MBA_PRIV_H_
+
+#include <linux/mailbox_controller.h>
+#include <linux/mutex.h>
+#include <linux/spinlock_types.h>
+#include <linux/types.h>
+
+struct device;
+struct device_node;
+struct goog_mba_info;
+
+#define GOOG_MBA_MAX_MSG_WORDS		256
+
+/**
+ * struct goog_mbox_info - Per-mailbox state for a single mailbox in an MBA
+ */
+struct goog_mbox_info {
+	/** @mbox: Mailbox controller structure. */
+	struct mbox_controller mbox;
+
+	/** @np: Device tree node. */
+	struct device_node *np;
+
+	/** @mba: Pointer to the mailbox array containing this mailbox. */
+	struct goog_mba_info *mba;
+
+	/** @iomem: IO memory associated with this mailbox. */
+	void __iomem *iomem;
+
+	/** @irq: Linux IRQ associated with this mailbox. */
+	int irq;
+
+	/** @irq_config: Value written to CLIENT_IRQ_CONFIG on startup. */
+	u32 irq_config;
+
+	/** @irq_status_mask: CLIENT_IRQ_STATUS bits handled by this mailbox. */
+	u32 irq_status_mask;
+
+	/** @startup_lock: Protects active_chans during startup/shutdown. */
+	struct mutex startup_lock;
+
+	/** @active_chans: Number of channels currently started up. */
+	unsigned int active_chans;
+
+	/** @lock: Protects TX submission, active_chan_mask, and queue state. */
+	spinlock_t lock;
+
+	/**
+	 * @active_chan_mask: Bitmap of channels currently started up, indexed
+	 *		      by offset in @chans.
+	 */
+	DECLARE_BITMAP(active_chan_mask, GOOG_MBA_MAX_MSG_WORDS);
+
+	/** @msg_buffer_words: Number of 32-bit words present in hardware. */
+	unsigned int msg_buffer_words;
+
+	/** @rx_payload_words: Number of 32-bit words in an rx mailbox message. */
+	unsigned int rx_payload_words;
+
+	/**
+	 * @rx_buffer: Memory storage for payload when receiving.
+	 *
+	 * When we get a message from the other side we copy it here before
+	 * acknowledging the message and passing it to the client. Buffer
+	 * is `rx_payload_words * 4` bytes big.
+	 */
+	u32 *rx_buffer;
+
+	/**
+	 * @queue_mode: If true, the other side uses the "queue mode" protocol.
+	 *
+	 * In the "queue mode" protocol, we can send more than one message at
+	 * once and we treat the message buffer like a circular queue, with
+	 * each entry being `tx_payload_words` or `rx_payload_words` big.
+	 */
+	bool queue_mode;
+
+	/* QUEUE MODE ONLY BELOW */
+
+	/** @tx_payload_words: For queue mode, number of 32-bit words in a tx mailbox message. */
+	unsigned int tx_payload_words;
+
+	/**
+	 * @tx_idx: For queue mode, index into msg buffer to write the next msg.
+	 *
+	 * Always between 0 and msg_buffer_words - 1. Increments by
+	 * tx_payload_words after each transmission and wraps to 0 if it's ==
+	 * msg_buffer_words.
+	 */
+	unsigned int tx_idx;
+
+	/**
+	 * @rx_idx: For queue mode, index into msg buffer to read the next msg.
+	 *
+	 * Always between 0 and msg_buffer_words - 1. Increments by
+	 * rx_payload_words after each reception and wraps to 0 if it's ==
+	 * msg_buffer_words.
+	 */
+	unsigned int rx_idx;
+
+	/**
+	 * @tx_fifo: Dynamically allocated circular FIFO of channels with
+	 *	     outstanding TX messages (sized to @num_chans).
+	 */
+	struct mbox_chan **tx_fifo;
+
+	/**
+	 * @tx_done_chans: Staging array for completed channels popped from
+	 *		   @tx_fifo in the TX ISR (sized to @num_chans).
+	 */
+	struct mbox_chan **tx_done_chans;
+
+	/**
+	 * @tx_fifo_wr_idx: Write index into @tx_fifo for the next TX message.
+	 */
+	unsigned int tx_fifo_wr_idx;
+
+	/**
+	 * @tx_fifo_rd_idx: Read index into @tx_fifo for the next TX completion.
+	 */
+	unsigned int tx_fifo_rd_idx;
+
+	/**
+	 * @outstanding_msgs: For queue mode, num msgs we've written but not acked.
+	 *
+	 * Incremented under @lock when each transmission is queued in
+	 * goog_mba_send_data(). In the TX interrupt handler, when hardware
+	 * reports fewer outstanding messages, this is decreased and the
+	 * corresponding channels are completed.
+	 */
+	unsigned int outstanding_msgs;
+
+	/**
+	 * @init_in_flight: True while a TX queue init message is in flight.
+	 */
+	bool init_in_flight;
+
+	/* CHANNELS (BOTH MODES) */
+
+	/**
+	 * @num_chans: Number of channels in @chans (1 for non-queue/RX queue
+	 *	       mode, or msg_buffer_words / tx_payload_words for TX
+	 *	       queue mode).
+	 */
+	unsigned int num_chans;
+
+	/** @chans: Mailbox channels for this mailbox. */
+	struct mbox_chan chans[] __counted_by(num_chans);
+};
+
+/**
+ * struct goog_mba_info - Per-device state for a Google MailBox Array (MBA)
+ */
+struct goog_mba_info {
+	/** @dev: Pointer to the `struct device`. */
+	struct device *dev;
+
+	/** @global_iomem: Pointer to global IO memory. */
+	void __iomem *global_iomem;
+
+	/** @global_size: Size in bytes of the global IO memory region. */
+	resource_size_t global_size;
+};
+
+#endif /* _GOOG_MBA_PRIV_H_ */
diff --git a/drivers/mailbox/goog-mba-trace.h b/drivers/mailbox/goog-mba-trace.h
new file mode 100644
index 000000000000..c1a496920cfb
--- /dev/null
+++ b/drivers/mailbox/goog-mba-trace.h
@@ -0,0 +1,187 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM goog_mba
+
+#if !defined(_GOOG_MBA_TRACE_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _GOOG_MBA_TRACE_H
+
+#include <linux/tracepoint.h>
+
+#include "goog-mba-priv.h"
+
+TRACE_EVENT(
+	goog_mba_process_nq_txdone,
+
+	TP_PROTO(const struct goog_mbox_info *goog_mbox),
+
+	TP_ARGS(goog_mbox),
+
+	TP_STRUCT__entry(
+		__string(dev_name, dev_name(goog_mbox->mba->dev))
+		__string(name, goog_mbox->np->full_name)
+	),
+
+	TP_fast_assign(
+		__assign_str(dev_name);
+		__assign_str(name);
+	),
+
+	TP_printk("%s %s", __get_str(dev_name), __get_str(name))
+);
+
+TRACE_EVENT(
+	goog_mba_process_q_txdone,
+
+	TP_PROTO(const struct goog_mbox_info *goog_mbox, u32 reqs_completed, u32 outstanding_msgs),
+
+	TP_ARGS(goog_mbox, reqs_completed, outstanding_msgs),
+
+	TP_STRUCT__entry(
+		__string(dev_name, dev_name(goog_mbox->mba->dev))
+		__string(name, goog_mbox->np->full_name)
+		__field(u32, outstanding_msgs)
+		__field(u32, reqs_completed)
+	),
+
+	TP_fast_assign(
+		__assign_str(dev_name);
+		__assign_str(name);
+		__entry->outstanding_msgs = outstanding_msgs;
+		__entry->reqs_completed = reqs_completed;
+	),
+
+	TP_printk("%s %s: reqs_completed=%u outstanding_msgs=%u",
+		  __get_str(dev_name), __get_str(name), __entry->reqs_completed,
+		  __entry->outstanding_msgs)
+);
+
+TRACE_EVENT(
+	goog_mba_send_data_nq,
+
+	TP_PROTO(const struct goog_mbox_info *goog_mbox, const u32 *payload,
+		 unsigned int payload_words),
+
+	TP_ARGS(goog_mbox, payload, payload_words),
+
+	TP_STRUCT__entry(
+		__string(dev_name, dev_name(goog_mbox->mba->dev))
+		__string(name, goog_mbox->np->full_name)
+		__field(u32, payload_words)
+		__dynamic_array(u32, payload, payload_words)
+	),
+
+	TP_fast_assign(
+		__assign_str(dev_name);
+		__assign_str(name);
+		__entry->payload_words = payload_words;
+		if (payload_words)
+			memcpy(__get_dynamic_array(payload), payload,
+			       payload_words * sizeof(u32));
+	),
+
+	TP_printk("%s %s: data=%s",
+		  __get_str(dev_name), __get_str(name),
+		  __print_array(__get_dynamic_array(payload),
+				__entry->payload_words, sizeof(u32)))
+);
+
+TRACE_EVENT(
+	goog_mba_send_data_q,
+
+	TP_PROTO(const struct goog_mbox_info *goog_mbox, const u32 *payload,
+		 unsigned int payload_words),
+
+	TP_ARGS(goog_mbox, payload, payload_words),
+
+	TP_STRUCT__entry(
+		__string(dev_name, dev_name(goog_mbox->mba->dev))
+		__string(name, goog_mbox->np->full_name)
+		__field(u32, tx_idx)
+		__field(u32, payload_words)
+		__dynamic_array(u32, payload, payload_words)
+	),
+
+	TP_fast_assign(
+		__assign_str(dev_name);
+		__assign_str(name);
+		__entry->tx_idx = goog_mbox->tx_idx;
+		__entry->payload_words = payload_words;
+		if (payload_words)
+			memcpy(__get_dynamic_array(payload), payload,
+			       payload_words * sizeof(u32));
+	),
+
+	TP_printk("%s %s: tx_idx=%u data=%s",
+		  __get_str(dev_name), __get_str(name), __entry->tx_idx,
+		  __print_array(__get_dynamic_array(payload),
+				__entry->payload_words, sizeof(u32)))
+);
+
+TRACE_EVENT(
+	goog_mba_process_nq_rx,
+
+	TP_PROTO(const struct goog_mbox_info *goog_mbox),
+
+	TP_ARGS(goog_mbox),
+
+	TP_STRUCT__entry(
+		__string(dev_name, dev_name(goog_mbox->mba->dev))
+		__string(name, goog_mbox->np->full_name)
+		__field(u32, rx_payload_words)
+		__dynamic_array(u32, payload, goog_mbox->rx_payload_words)
+	),
+
+	TP_fast_assign(
+		__assign_str(dev_name);
+		__assign_str(name);
+		__entry->rx_payload_words = goog_mbox->rx_payload_words;
+		if (goog_mbox->rx_payload_words)
+			memcpy(__get_dynamic_array(payload), goog_mbox->rx_buffer,
+			       goog_mbox->rx_payload_words * sizeof(u32));
+	),
+
+	TP_printk("%s %s: data=%s",
+		  __get_str(dev_name), __get_str(name),
+		  __print_array(__get_dynamic_array(payload),
+				__entry->rx_payload_words, sizeof(u32)))
+);
+
+TRACE_EVENT(
+	goog_mba_process_q_rx,
+
+	TP_PROTO(const struct goog_mbox_info *goog_mbox),
+
+	TP_ARGS(goog_mbox),
+
+	TP_STRUCT__entry(
+		__string(dev_name, dev_name(goog_mbox->mba->dev))
+		__string(name, goog_mbox->np->full_name)
+		__field(u32, rx_idx)
+		__field(u32, rx_payload_words)
+		__dynamic_array(u32, payload, goog_mbox->rx_payload_words)
+	),
+
+	TP_fast_assign(
+		__assign_str(dev_name);
+		__assign_str(name);
+		__entry->rx_idx = goog_mbox->rx_idx;
+		__entry->rx_payload_words = goog_mbox->rx_payload_words;
+		if (goog_mbox->rx_payload_words)
+			memcpy(__get_dynamic_array(payload), goog_mbox->rx_buffer,
+			       goog_mbox->rx_payload_words * sizeof(u32));
+	),
+
+	TP_printk("%s %s: rx_idx=%u data=%s",
+		  __get_str(dev_name), __get_str(name), __entry->rx_idx,
+		  __print_array(__get_dynamic_array(payload),
+				__entry->rx_payload_words, sizeof(u32)))
+);
+
+#endif /* _GOOG_MBA_TRACE_H */
+
+/* This part must be outside protection */
+#undef TRACE_INCLUDE_PATH
+#define TRACE_INCLUDE_PATH ../../drivers/mailbox
+#undef TRACE_INCLUDE_FILE
+#define TRACE_INCLUDE_FILE goog-mba-trace
+#include <trace/define_trace.h>
diff --git a/drivers/mailbox/goog-mba.c b/drivers/mailbox/goog-mba.c
new file mode 100644
index 000000000000..7fef0d4d3117
--- /dev/null
+++ b/drivers/mailbox/goog-mba.c
@@ -0,0 +1,796 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Google MailBox Array (MBA) Driver
+ *
+ * Copyright (c) 2025 Google LLC
+ */
+
+#include <linux/bitops.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/ioport.h>
+#include <linux/mailbox_controller.h>
+#include <linux/mailbox/goog-mba-message.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/of_irq.h>
+#include <linux/overflow.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/spinlock.h>
+#include <linux/string.h>
+#include <linux/time64.h>
+#include <linux/types.h>
+
+#include "goog-mba-priv.h"
+
+#define CREATE_TRACE_POINTS
+#include "goog-mba-trace.h"
+
+#define CLIENT_IRQ_TRIG_OFFSET		0x0
+#define SET_HOST_IRQ			BIT(0)
+
+#define CLIENT_IRQ_CONFIG_OFFSET	0x4
+#define ENABLE_HOST_AUTO_ACK		BIT(8)
+#define CLIENT_IRQ_MASK_MSG_INT		BIT(16)
+#define CLIENT_IRQ_MASK_ACK_INT		BIT(24)
+
+#define CLIENT_IRQ_STATUS_OFFSET	0x8
+#define CLIENT_IRQ_STATUS_MSG_INT	BIT(0)
+#define CLIENT_IRQ_STATUS_ACK_INT	BIT(8)
+
+#define CLIENT_OUTSTANDING_MSG		0x10
+
+#define GLOBAL_NUM_MSG_REG_BASE		0x10
+#define GLOBAL_NUM_MSG_REG_OFFSET(x)	(GLOBAL_NUM_MSG_REG_BASE + ((x) * sizeof(u32)))
+
+#define CLIENT_REG_STRIDE		0x1000
+
+#define MSG_OFFSET(i)			(0x100 + (i) * sizeof(u32))
+
+#define TX_SHUTDOWN_POLL_US		10
+#define TX_SHUTDOWN_TIMEOUT_US		(100 * USEC_PER_MSEC)
+
+/**
+ * goog_mba_handle_tx_interrupt() - Handle interrupt that remote Acked our msg.
+ * @goog_mbox: The mailbox info.
+ */
+static void goog_mba_handle_tx_interrupt(struct goog_mbox_info *goog_mbox)
+{
+	unsigned int num_chans = goog_mbox->num_chans;
+	unsigned int reqs_completed;
+	u32 outstanding_msgs;
+	unsigned int i;
+
+	/*
+	 * ACK interrupt needs to be cleared before reading CLIENT_OUTSTANDING_MSG.
+	 * Then if a "race" happens and another message gets Acked after we clear
+	 * but before we read CLIENT_OUTSTANDING_MSG then the worst that will
+	 * happen is we'll get a followup interrupt that will show 0 reqs_completed.
+	 */
+	writel(CLIENT_IRQ_STATUS_ACK_INT, goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET);
+
+	if (!goog_mbox->queue_mode) {
+		trace_goog_mba_process_nq_txdone(goog_mbox);
+		mbox_chan_txdone(&goog_mbox->chans[0], 0);
+		return;
+	}
+
+	scoped_guard(spinlock_irqsave, &goog_mbox->lock) {
+		outstanding_msgs = readl(goog_mbox->iomem + CLIENT_OUTSTANDING_MSG);
+
+		if (goog_mbox->outstanding_msgs >= outstanding_msgs) {
+			reqs_completed = goog_mbox->outstanding_msgs - outstanding_msgs;
+			goog_mbox->outstanding_msgs = outstanding_msgs;
+			if (!outstanding_msgs)
+				goog_mbox->init_in_flight = false;
+
+			for (i = 0; i < reqs_completed; i++) {
+				goog_mbox->tx_done_chans[i] =
+					goog_mbox->tx_fifo[goog_mbox->tx_fifo_rd_idx];
+				goog_mbox->tx_fifo[goog_mbox->tx_fifo_rd_idx] = NULL;
+				goog_mbox->tx_fifo_rd_idx =
+					(goog_mbox->tx_fifo_rd_idx + 1) % num_chans;
+			}
+		} else {
+			/*
+			 * The hardware's track of outstanding messages should always
+			 * be less than or equal to the number of messages we queued.
+			 * If it thinks there are more messages outstanding than we
+			 * queued, something is wrong. Assume nothing was completed
+			 * and keep our software count in sync with tx_fifo.
+			 */
+			dev_warn_ratelimited(goog_mbox->mba->dev,
+					     "%pOFP: unexpected outstanding msgs: %u -> %u\n",
+					     goog_mbox->np, goog_mbox->outstanding_msgs,
+					     outstanding_msgs);
+			reqs_completed = 0;
+		}
+	}
+
+	trace_goog_mba_process_q_txdone(goog_mbox, reqs_completed, outstanding_msgs);
+
+	for (i = 0; i < reqs_completed; i++) {
+		if (goog_mbox->tx_done_chans[i])
+			mbox_chan_txdone(goog_mbox->tx_done_chans[i], 0);
+	}
+}
+
+/**
+ * goog_mba_handle_rx_interrupt() - Handle interrupt that remote sent a msg.
+ * @goog_mbox: The mailbox info.
+ */
+static void goog_mba_handle_rx_interrupt(struct goog_mbox_info *goog_mbox)
+{
+	struct goog_mba_rx_msg msg = {
+		.payload = goog_mbox->rx_buffer,
+		.payload_words = goog_mbox->rx_payload_words,
+	};
+	unsigned int i;
+
+	for (i = 0; i < goog_mbox->rx_payload_words; i++)
+		goog_mbox->rx_buffer[i] = readl(goog_mbox->iomem +
+						MSG_OFFSET(goog_mbox->rx_idx + i));
+
+	if (goog_mbox->queue_mode)
+		trace_goog_mba_process_q_rx(goog_mbox);
+	else
+		trace_goog_mba_process_nq_rx(goog_mbox);
+
+	/*
+	 * Ack the interrupt after we've read the message to local memory but
+	 * before passing it to the client. This frees up space for the remote
+	 * processor to send another message as the client is processing this one.
+	 */
+	writel(CLIENT_IRQ_STATUS_MSG_INT, goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET);
+
+	mbox_chan_received_data(&goog_mbox->chans[0], &msg);
+
+	if (goog_mbox->queue_mode) {
+		if (msg.reset_queue)
+			goog_mbox->rx_idx = 0;
+		else
+			goog_mbox->rx_idx = (goog_mbox->rx_idx + goog_mbox->rx_payload_words) %
+					    goog_mbox->msg_buffer_words;
+	}
+}
+
+/**
+ * goog_mba_isr() - Main interrupt routine
+ * @irq: The IRQ number.
+ * @data: Data passed when registering (the goog_mbox_info for this IRQ).
+ *
+ * Return: IRQ_HANDLED if IRQ was handled; IRQ_NONE if no interrupt was found.
+ */
+static irqreturn_t goog_mba_isr(int irq, void *data)
+{
+	struct goog_mbox_info *goog_mbox = data;
+	unsigned int rx_budget = 1;
+	u32 irq_status;
+
+	irq_status = readl(goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET) &
+		     goog_mbox->irq_status_mask;
+	if (!irq_status)
+		return IRQ_NONE;
+
+	if (goog_mbox->queue_mode && goog_mbox->rx_payload_words)
+		rx_budget = goog_mbox->msg_buffer_words / goog_mbox->rx_payload_words;
+
+	while (true) {
+		if (irq_status & CLIENT_IRQ_STATUS_ACK_INT)
+			goog_mba_handle_tx_interrupt(goog_mbox);
+
+		if (irq_status & CLIENT_IRQ_STATUS_MSG_INT) {
+			goog_mba_handle_rx_interrupt(goog_mbox);
+
+			/*
+			 * In queue mode the RX interrupt will re-assert itself
+			 * right after we clear it if there is more than one
+			 * message waiting. Drain up to one full hardware queue
+			 * worth of messages per IRQ invocation to avoid
+			 * immediately re-triggering while still bounding time
+			 * spent in the ISR.
+			 *
+			 * NOTE: we don't need to loop for the TX (Ack) case
+			 * since TX interrupts aren't counted in the same way.
+			 */
+			if (goog_mbox->queue_mode && --rx_budget)
+				irq_status = readl(goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET) &
+					     goog_mbox->irq_status_mask;
+			else
+				break;
+		} else {
+			break;
+		}
+	}
+
+	return IRQ_HANDLED;
+}
+
+/**
+ * goog_mba_send_data() - Mailbox op for send_data.
+ * @chan: The Linux mbox_chan structure associated with the mailbox.
+ * @msg: The mailbox message, expected to be of type `struct goog_mba_tx_msg`.
+ *	 If NULL, we'll assume a 0-byte doorbell-only message.
+ *
+ * Return: 0 if the data was sent; -EBUSY if the queue was full or an init
+ *	   message conflicts with in-flight transfers; other negative error
+ *	   values for other problems.
+ */
+static int goog_mba_send_data(struct mbox_chan *chan, void *msg)
+{
+	struct goog_mbox_info *goog_mbox = chan->con_priv;
+	unsigned int chan_idx = chan - goog_mbox->chans;
+	struct device *dev = goog_mbox->mba->dev;
+	bool queue_mode = goog_mbox->queue_mode;
+	unsigned int payload_words = 0;
+	const u32 *payload = NULL;
+	bool is_init = false;
+	unsigned int tx_idx;
+	unsigned int i;
+
+	if (msg) {
+		struct goog_mba_tx_msg *mba_msg = msg;
+
+		payload_words = mba_msg->payload_words;
+		payload = mba_msg->payload;
+		is_init = mba_msg->init;
+	}
+
+	if (payload_words && !payload) {
+		dev_err(dev, "%pOFP: Missing payload for %u words\n",
+			goog_mbox->np, payload_words);
+		return -EINVAL;
+	}
+
+	if (is_init && !queue_mode) {
+		dev_err(dev, "%pOFP: Init flag is only valid in queue mode\n",
+			goog_mbox->np);
+		return -EINVAL;
+	}
+
+	if (queue_mode && !goog_mbox->tx_payload_words) {
+		dev_err(dev, "%pOFP: Can't TX on RX-only queued mailbox\n", goog_mbox->np);
+		return -EINVAL;
+	}
+
+	if (payload_words > goog_mbox->msg_buffer_words) {
+		dev_err(dev, "%pOFP: Payload too big: %u > %u\n",
+			goog_mbox->np, payload_words, goog_mbox->msg_buffer_words);
+		return -EINVAL;
+	}
+
+	/*
+	 * In non-queue mode, allow the caller to send any amount of data.
+	 * In queue mode the amount needs to be pre-specified so we know
+	 * how many slots are available in our message buffer.
+	 */
+	if (queue_mode && payload_words != goog_mbox->tx_payload_words) {
+		dev_err(dev, "%pOFP: Payload size mismatch: %u vs %u\n",
+			goog_mbox->np, payload_words, goog_mbox->tx_payload_words);
+		return -EINVAL;
+	}
+
+	/*
+	 * Serialize across all channels of this mailbox so two concurrent
+	 * sends on different channels cannot interleave their payload writes
+	 * and ring SET_HOST_IRQ before an earlier slot has finished being
+	 * written.
+	 */
+	guard(spinlock_irqsave)(&goog_mbox->lock);
+
+	if (!test_bit(chan_idx, goog_mbox->active_chan_mask))
+		return -ESHUTDOWN;
+
+	if (queue_mode) {
+		if (goog_mbox->init_in_flight) {
+			dev_err(dev, "%pOFP: Cannot send while init msg is in flight\n",
+				goog_mbox->np);
+			return -EBUSY;
+		}
+		if (is_init && goog_mbox->outstanding_msgs) {
+			dev_err(dev, "%pOFP: Cannot send init with %u msgs in flight\n",
+				goog_mbox->np, goog_mbox->outstanding_msgs);
+			return -EBUSY;
+		}
+		if (goog_mbox->outstanding_msgs >= goog_mbox->num_chans)
+			return -EBUSY;
+
+		if (is_init)
+			goog_mbox->tx_idx = 0;
+
+		tx_idx = goog_mbox->tx_idx;
+		trace_goog_mba_send_data_q(goog_mbox, payload, payload_words);
+	} else {
+		tx_idx = 0;
+		trace_goog_mba_send_data_nq(goog_mbox, payload, payload_words);
+	}
+
+	for (i = 0; i < payload_words; i++)
+		writel(payload[i], goog_mbox->iomem + MSG_OFFSET(tx_idx + i));
+
+	/*
+	 * We need to be careful on how we deal with `outstanding_msgs`.
+	 * The hardware will give us an interrupt every time it transfers
+	 * a message, but if it transfers two messages before our interrupt
+	 * handler fires then we'll still only get one interrupt. We have
+	 * to look at the difference between the hardware's idea of
+	 * `outstanding_msgs` and ours to figure out how many messages were
+	 * actually transferred.
+	 *
+	 * We also keep a local FIFO (`tx_fifo`) mapping each outstanding
+	 * message slot to the `struct mbox_chan` it was submitted on so the
+	 * interrupt handler can complete the corresponding channels in order.
+	 */
+	if (queue_mode) {
+		if (is_init)
+			goog_mbox->init_in_flight = true;
+		else
+			goog_mbox->tx_idx = (goog_mbox->tx_idx + payload_words) %
+					    goog_mbox->msg_buffer_words;
+
+		goog_mbox->tx_fifo[goog_mbox->tx_fifo_wr_idx] = chan;
+		goog_mbox->tx_fifo_wr_idx = (goog_mbox->tx_fifo_wr_idx + 1) %
+					    goog_mbox->num_chans;
+		goog_mbox->outstanding_msgs++;
+	}
+
+	writel(SET_HOST_IRQ, goog_mbox->iomem + CLIENT_IRQ_TRIG_OFFSET);
+
+	return 0;
+}
+
+/**
+ * goog_mba_startup() - Mailbox op for startup.
+ * @chan: The Linux mbox_chan structure associated with the mailbox.
+ *
+ * Return: 0 for OK; negative error code if problems.
+ */
+static int goog_mba_startup(struct mbox_chan *chan)
+{
+	struct goog_mbox_info *goog_mbox = chan->con_priv;
+	unsigned int chan_idx = chan - goog_mbox->chans;
+
+	guard(mutex)(&goog_mbox->startup_lock);
+
+	if (goog_mbox->active_chans == 0) {
+		/*
+		 * Because the Linux IRQ is still disabled and no channels are
+		 * active, queue state can be verified and reset locklessly.
+		 */
+		if (goog_mbox->queue_mode) {
+			if (goog_mbox->tx_payload_words) {
+				u32 outstanding = readl(goog_mbox->iomem +
+							CLIENT_OUTSTANDING_MSG);
+
+				if (outstanding) {
+					dev_err(goog_mbox->mba->dev,
+						"%pOFP: %u TX msgs still outstanding on startup\n",
+						goog_mbox->np, outstanding);
+					return -EBUSY;
+				}
+
+				memset(goog_mbox->tx_fifo, 0,
+				       goog_mbox->num_chans * sizeof(*goog_mbox->tx_fifo));
+				goog_mbox->tx_idx = 0;
+				goog_mbox->tx_fifo_rd_idx = 0;
+				goog_mbox->tx_fifo_wr_idx = 0;
+				goog_mbox->outstanding_msgs = 0;
+				goog_mbox->init_in_flight = false;
+			} else {
+				/*
+				 * Start a new RX session at slot 0 so a
+				 * rebinding client sees the remote's reset/init
+				 * message (written at slot 0) instead of
+				 * reading a stale prior slot.
+				 */
+				goog_mbox->rx_idx = 0;
+			}
+		}
+
+		/*
+		 * Clear any stale ACK interrupt from a previous session
+		 * without touching MSG_INT (so pending RX messages are not
+		 * lost), then enable HW IRQ generation.
+		 */
+		if (goog_mbox->irq_status_mask & CLIENT_IRQ_STATUS_ACK_INT)
+			writel(CLIENT_IRQ_STATUS_ACK_INT,
+			       goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET);
+		writel(goog_mbox->irq_config,
+		       goog_mbox->iomem + CLIENT_IRQ_CONFIG_OFFSET);
+	}
+
+	scoped_guard(spinlock_irqsave, &goog_mbox->lock)
+		__set_bit(chan_idx, goog_mbox->active_chan_mask);
+
+	if (goog_mbox->active_chans++ == 0)
+		enable_irq(goog_mbox->irq);
+
+	return 0;
+}
+
+/**
+ * goog_mba_shutdown() - Mailbox op for shutdown.
+ * @chan: The Linux mbox_chan structure associated with the mailbox.
+ */
+static void goog_mba_shutdown(struct mbox_chan *chan)
+{
+	struct goog_mbox_info *goog_mbox = chan->con_priv;
+	bool is_tx_queue = goog_mbox->queue_mode && goog_mbox->tx_payload_words;
+	unsigned int chan_idx = chan - goog_mbox->chans;
+
+	guard(mutex)(&goog_mbox->startup_lock);
+
+	scoped_guard(spinlock_irqsave, &goog_mbox->lock) {
+		__clear_bit(chan_idx, goog_mbox->active_chan_mask);
+
+		if (is_tx_queue) {
+			unsigned int i;
+
+			for (i = 0; i < goog_mbox->outstanding_msgs; i++) {
+				unsigned int idx = (goog_mbox->tx_fifo_rd_idx + i) %
+						   goog_mbox->num_chans;
+
+				if (goog_mbox->tx_fifo[idx] == chan)
+					goog_mbox->tx_fifo[idx] = NULL;
+			}
+		}
+	}
+
+	if (--goog_mbox->active_chans == 0) {
+		disable_irq(goog_mbox->irq);
+		writel(0x0, goog_mbox->iomem + CLIENT_IRQ_CONFIG_OFFSET);
+
+		if (is_tx_queue) {
+			u32 outstanding;
+			int ret;
+
+			/*
+			 * Wait for in-flight TX messages to be consumed by the
+			 * host so a subsequent startup sees an empty hardware
+			 * queue.
+			 */
+			ret = readl_poll_timeout(goog_mbox->iomem + CLIENT_OUTSTANDING_MSG,
+						 outstanding, !outstanding,
+						 TX_SHUTDOWN_POLL_US,
+						 TX_SHUTDOWN_TIMEOUT_US);
+			if (ret)
+				dev_warn(goog_mbox->mba->dev,
+					 "%pOFP: %u TX msgs still outstanding on shutdown\n",
+					 goog_mbox->np, outstanding);
+		}
+	} else if (is_tx_queue) {
+		synchronize_irq(goog_mbox->irq);
+	}
+}
+
+static const struct mbox_chan_ops goog_mba_chan_ops = {
+	.send_data = goog_mba_send_data,
+	.startup = goog_mba_startup,
+	.shutdown = goog_mba_shutdown,
+};
+
+/**
+ * goog_mba_fw_xlate() - Translate fwnode reference args to an unbound channel.
+ * @mbox: The mailbox controller.
+ * @sp: The fwnode reference arguments.
+ *
+ * Return: The next free mbox_chan, or an ERR_PTR() on failure.
+ */
+static struct mbox_chan *goog_mba_fw_xlate(struct mbox_controller *mbox,
+					   const struct fwnode_reference_args *sp)
+{
+	int i;
+
+	if (sp->nargs)
+		return ERR_PTR(-EINVAL);
+
+	/*
+	 * In TX queue mode, each hardware queue slot is exposed as a virtual
+	 * channel while the DT binding uses #mbox-cells = <0>. Return the next
+	 * unclaimed channel so clients can request all queue slots.
+	 */
+	for (i = 0; i < mbox->num_chans; i++) {
+		if (!mbox->chans[i].cl)
+			return &mbox->chans[i];
+	}
+
+	return ERR_PTR(-EBUSY);
+}
+
+/**
+ * goog_mba_get_msg_buf_words() - Return # msg buffer words in HW for this mailbox.
+ * @mba: The mailbox array info.
+ * @np: The device tree node associated with this mailbox.
+ * @words: Output parameter for the number of 32-bit words in the hardware
+ *	   message buffer.
+ *
+ * Return: 0 on success, or a negative error code (already logged).
+ */
+static int goog_mba_get_msg_buf_words(struct goog_mba_info *mba,
+				      struct device_node *np,
+				      unsigned int *words)
+{
+	struct device *dev = mba->dev;
+	unsigned int index;
+	u32 reg_offset;
+
+	/*
+	 * Each mailbox's untranslated reg offset within the client region
+	 * mapped by `ranges` is spaced by CLIENT_REG_STRIDE (4 KiB), giving
+	 * its index in the global registers.
+	 */
+	if (of_n_addr_cells(np) != 1 ||
+	    of_property_read_u32_index(np, "reg", 0, &reg_offset))
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Failed to read reg offset\n", np);
+
+	if (reg_offset % CLIENT_REG_STRIDE)
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Unaligned reg offset: %#x\n",
+				     np, reg_offset);
+
+	index = reg_offset / CLIENT_REG_STRIDE;
+	if (mba->global_size < GLOBAL_NUM_MSG_REG_BASE ||
+	    index >= (mba->global_size - GLOBAL_NUM_MSG_REG_BASE) / sizeof(u32))
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Mailbox index %u out of global register range\n",
+				     np, index);
+
+	*words = readl(mba->global_iomem + GLOBAL_NUM_MSG_REG_OFFSET(index));
+	if (*words > GOOG_MBA_MAX_MSG_WORDS)
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Hardware reported invalid buffer size: %u\n",
+				     np, *words);
+
+	return 0;
+}
+
+/**
+ * of_node_put_void() - of_node_put() for passing to devm_add_action_or_reset().
+ * @data: Our struct device_node pointer.
+ */
+static void of_node_put_void(void *data)
+{
+	of_node_put(data);
+}
+
+/**
+ * goog_mba_mbox_init() - Initialize one single mailbox.
+ * @mba: The array containing this mailbox.
+ * @np: The device tree node associated with this mailbox.
+ *
+ * Return: 0 or a negative error code. Errors other than -ENOMEM have already
+ *	   been logged.
+ */
+static int goog_mba_mbox_init(struct goog_mba_info *mba, struct device_node *np)
+{
+	struct device *dev = mba->dev;
+	struct goog_mbox_info *goog_mbox;
+	struct mbox_controller *mbox;
+	unsigned int msg_buffer_words;
+	unsigned int num_chans = 1;
+	u32 tx_payload_words = 0;
+	u32 rx_payload_words = 0;
+	resource_size_t iomem_size;
+	void __iomem *iomem;
+	unsigned int i;
+	bool queue_mode;
+	int ret;
+
+	iomem = devm_of_iomap(dev, np, 0, &iomem_size);
+	if (IS_ERR(iomem))
+		return dev_err_probe(dev, PTR_ERR(iomem),
+				     "%pOFP: Failed to map memory\n", np);
+
+	queue_mode = of_property_read_bool(np, "google,mba-queue-mode");
+	of_property_read_u32(np, "google,rx-payload-words", &rx_payload_words);
+	of_property_read_u32(np, "google,tx-payload-words", &tx_payload_words);
+
+	ret = goog_mba_get_msg_buf_words(mba, np, &msg_buffer_words);
+	if (ret)
+		return ret;
+
+	if (iomem_size < MSG_OFFSET(msg_buffer_words))
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Register window too small: %llu < %zu\n",
+				     np, (unsigned long long)iomem_size,
+				     MSG_OFFSET(msg_buffer_words));
+
+	if (queue_mode && !msg_buffer_words)
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Queue mode requires non-zero buffer\n", np);
+
+	if (tx_payload_words && !queue_mode)
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Don't specify TX payload (%u) unless queue-mode\n",
+				     np, tx_payload_words);
+
+	/*
+	 * HW can handle full duplex but there is no current scheme for dividing
+	 * up the message buffer between TX and RX portions. Non-queue mode
+	 * could work half-duplex, but that doesn't make sense in queue mode.
+	 * Thus queue mode requires either RX or TX payload words, not both.
+	 */
+	if (queue_mode && ((!rx_payload_words && !tx_payload_words) ||
+			   (rx_payload_words && tx_payload_words)))
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Queue mode requires either RX or TX payload words\n",
+				     np);
+
+	if (msg_buffer_words < rx_payload_words)
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Buffer (%u) < RX Payload (%u)\n",
+				     np, msg_buffer_words, rx_payload_words);
+	if (queue_mode && rx_payload_words && msg_buffer_words % rx_payload_words != 0)
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Queue buffer (%u) must be multiple of RX payload (%u)\n",
+				     np, msg_buffer_words, rx_payload_words);
+
+	if (tx_payload_words && msg_buffer_words % tx_payload_words != 0)
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Queue buffer (%u) must be multiple of TX payload (%u)\n",
+				     np, msg_buffer_words, tx_payload_words);
+
+	if (tx_payload_words)
+		num_chans = msg_buffer_words / tx_payload_words;
+
+	goog_mbox = devm_kzalloc(dev, struct_size(goog_mbox, chans, num_chans), GFP_KERNEL);
+	if (!goog_mbox)
+		return -ENOMEM;
+
+	goog_mbox->num_chans = num_chans;
+	goog_mbox->mba = mba;
+	goog_mbox->iomem = iomem;
+	goog_mbox->queue_mode = queue_mode;
+	goog_mbox->rx_payload_words = rx_payload_words;
+	goog_mbox->tx_payload_words = tx_payload_words;
+	goog_mbox->msg_buffer_words = msg_buffer_words;
+
+	if (queue_mode && tx_payload_words) {
+		goog_mbox->irq_config = ENABLE_HOST_AUTO_ACK | CLIENT_IRQ_MASK_ACK_INT;
+		goog_mbox->irq_status_mask = CLIENT_IRQ_STATUS_ACK_INT;
+	} else if (queue_mode && rx_payload_words) {
+		goog_mbox->irq_config = CLIENT_IRQ_MASK_MSG_INT;
+		goog_mbox->irq_status_mask = CLIENT_IRQ_STATUS_MSG_INT;
+	} else {
+		goog_mbox->irq_config = ENABLE_HOST_AUTO_ACK |
+					CLIENT_IRQ_MASK_MSG_INT |
+					CLIENT_IRQ_MASK_ACK_INT;
+		goog_mbox->irq_status_mask = CLIENT_IRQ_STATUS_MSG_INT |
+					     CLIENT_IRQ_STATUS_ACK_INT;
+	}
+
+	of_node_get(np);
+	ret = devm_add_action_or_reset(dev, of_node_put_void, np);
+	if (ret)
+		return ret;
+	goog_mbox->np = np;
+
+	if (rx_payload_words) {
+		goog_mbox->rx_buffer = devm_kcalloc(dev, rx_payload_words,
+						    sizeof(*goog_mbox->rx_buffer), GFP_KERNEL);
+		if (!goog_mbox->rx_buffer)
+			return -ENOMEM;
+	}
+
+	mbox = &goog_mbox->mbox;
+	if (queue_mode && tx_payload_words) {
+		goog_mbox->tx_fifo = devm_kcalloc(dev, num_chans, sizeof(*goog_mbox->tx_fifo),
+						  GFP_KERNEL);
+		if (!goog_mbox->tx_fifo)
+			return -ENOMEM;
+
+		goog_mbox->tx_done_chans = devm_kcalloc(dev, num_chans,
+							sizeof(*goog_mbox->tx_done_chans),
+							GFP_KERNEL);
+		if (!goog_mbox->tx_done_chans)
+			return -ENOMEM;
+
+		mbox->fw_xlate = goog_mba_fw_xlate;
+	}
+
+	mbox->fwnode = of_fwnode_handle(np);
+	mbox->dev = dev;
+	mbox->ops = &goog_mba_chan_ops;
+	mbox->chans = goog_mbox->chans;
+	mbox->num_chans = num_chans;
+	mbox->txdone_irq = true;
+	spin_lock_init(&goog_mbox->lock);
+	ret = devm_mutex_init(dev, &goog_mbox->startup_lock);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < num_chans; i++)
+		goog_mbox->chans[i].con_priv = goog_mbox;
+
+	/* Start with all interrupts disabled and cleared */
+	writel(0x0, goog_mbox->iomem + CLIENT_IRQ_CONFIG_OFFSET);
+	writel(CLIENT_IRQ_STATUS_MSG_INT | CLIENT_IRQ_STATUS_ACK_INT,
+	       goog_mbox->iomem + CLIENT_IRQ_STATUS_OFFSET);
+
+	goog_mbox->irq = of_irq_get(np, 0);
+	if (goog_mbox->irq <= 0) {
+		if (goog_mbox->irq == 0)
+			goog_mbox->irq = -EINVAL;
+		return dev_err_probe(dev, goog_mbox->irq, "%pOFP: Failed to get IRQ\n", np);
+	}
+	ret = devm_request_irq(dev, goog_mbox->irq, goog_mba_isr,
+			       IRQF_NO_SUSPEND | IRQF_NO_AUTOEN,
+			       NULL, goog_mbox);
+	if (ret)
+		return dev_err_probe(dev, ret, "%pOFP: Failed to request interrupt\n", np);
+
+	ret = devm_mbox_controller_register(dev, mbox);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "%pOFP: Failed to register mailbox controller\n", np);
+
+	return 0;
+}
+
+/**
+ * goog_mba_probe() - MBA probe routine.
+ * @pdev: Our platform device.
+ *
+ * Return: 0 or a negative error code.
+ */
+static int goog_mba_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct goog_mba_info *mba;
+	struct resource *global_res;
+	int ret;
+
+	mba = devm_kzalloc(dev, sizeof(*mba), GFP_KERNEL);
+	if (!mba)
+		return -ENOMEM;
+	mba->dev = dev;
+
+	/*
+	 * The first memory range is the memory range that the other side
+	 * of the mailbox uses. The second memory range is the shared/global
+	 * range.
+	 */
+	mba->global_iomem = devm_platform_get_and_ioremap_resource(pdev, 1, &global_res);
+	if (IS_ERR(mba->global_iomem))
+		return dev_err_probe(dev, PTR_ERR(mba->global_iomem),
+				     "Failed to iomap global region\n");
+	mba->global_size = resource_size(global_res);
+
+	for_each_available_child_of_node_scoped(dev->of_node, child_np) {
+		ret = goog_mba_mbox_init(mba, child_np);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static const struct of_device_id goog_mba_match[] = {
+	{ .compatible = "google,lga-mailbox-array" },
+	{ /* Sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, goog_mba_match);
+
+static struct platform_driver goog_mba_driver = {
+	.driver = {
+		.name = "goog-mba",
+		.of_match_table = goog_mba_match,
+	},
+	.probe = goog_mba_probe,
+};
+
+module_platform_driver(goog_mba_driver);
+
+MODULE_DESCRIPTION("Google MailBox Array (MBA) Driver");
+MODULE_AUTHOR("Douglas Anderson <dianders@chromium.org>");
+MODULE_LICENSE("GPL");
diff --git a/include/linux/mailbox/goog-mba-message.h b/include/linux/mailbox/goog-mba-message.h
new file mode 100644
index 000000000000..2a8438280ae0
--- /dev/null
+++ b/include/linux/mailbox/goog-mba-message.h
@@ -0,0 +1,65 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Google MailBox Array (MBA) Mailbox Message
+ *
+ * Copyright (c) 2025 Google LLC
+ */
+
+#ifndef _LINUX_MAILBOX_GOOG_MBA_MESSAGE_H_
+#define _LINUX_MAILBOX_GOOG_MBA_MESSAGE_H_
+
+#include <linux/types.h>
+
+/**
+ * struct goog_mba_tx_msg - Transmit message passed to mbox_send_message()
+ *
+ * Passed as the @mssg pointer to mbox_send_message() for a goog-mba mailbox.
+ * Clients sending a 0-word doorbell-only message may pass NULL instead.
+ */
+struct goog_mba_tx_msg {
+	/** @payload: The contents of the message to send. */
+	const u32 *payload;
+
+	/** @payload_words: The number of 32-bit words in the payload. */
+	u16 payload_words;
+
+	/**
+	 * @init: Send as a queue initialization message.
+	 *
+	 * Tell the mailbox driver that this is a special "initialize"
+	 * message for a queue-based mailbox. The driver writes the message
+	 * at the start of the queue (index 0) and leaves the queue index at
+	 * 0 afterward so the next regular message also starts at index 0.
+	 * Callers must ensure no other TX messages are in flight when sending
+	 * an init message and must wait for its TX completion before sending
+	 * regular messages.
+	 */
+	bool init;
+};
+
+/**
+ * struct goog_mba_rx_msg - Receive message passed to client rx_callback()
+ *
+ * Passed as the @mssg pointer to the client's rx_callback() when a message
+ * is received on a goog-mba mailbox.
+ */
+struct goog_mba_rx_msg {
+	/** @payload: The contents of the message received. */
+	const u32 *payload;
+
+	/** @payload_words: The number of 32-bit words in the payload. */
+	u16 payload_words;
+
+	/**
+	 * @reset_queue: Reset the RX queue index to 0 after this message.
+	 *
+	 * Initialized to false by the mailbox driver before invoking
+	 * rx_callback(). For a queue-based mailbox, the client may set this
+	 * to true if the received message indicates that the remote side
+	 * reset its queue without advancing its queue index, telling the
+	 * driver to reset its RX index to 0 instead of advancing it.
+	 */
+	bool reset_queue;
+};
+
+#endif /* _LINUX_MAILBOX_GOOG_MBA_MESSAGE_H_ */
-- 
2.56.1.987.g2ec0ab4260-goog

