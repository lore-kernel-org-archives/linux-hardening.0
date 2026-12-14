Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277240;
	b=Np3rZcaWI5tVTrh2UZIYUtCHylWVmdSCkx1TpGZkR1WLX4n9YYRoQTz3kMavdtQYiTtS
	 riWwTYKgW5yDg2WP/7UgY/96etOIrcvtuE/1mTMXyjYziUmvDJgfItibwws0FLx/DRPL2
	 5KMxOKkeyLaZ/3tCIfyvcV02ZHHcYZPk1mV31P/JMENaygXB+LkC8Ral54lL+3ORsYjcW
	 wI7WSmD8FuhXVnjF5EjPiXXtV7RlMAoSy7dohuyqadMZkPPV1+lASNaFbbGLIA7ldKS/H
	 52ceQ0vxrQbfo6vzgfBeSsqqQsOv0rgsbzNogwfMqWKPT0JfQGLNl69Pykg+dPtrDUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NyRyNTOq0TtTjHL4+MeUqa7LlVs42YAVRg8sJjqS920=;
	b=jojL8xqSKhEcRCRL4b81Jo4HUdTLtkfXVgWctJ+N3m6IvzvBkU9RDQ6NSxZ3i3z3MwiI
	 CPYlkra7dTkJ6hrPvXWmk9wrFq2mXDeqVNbm5rgLK8xWiLuwO2mAp7fZfRCNVMSgLpmo2
	 4xM/wa7vCJtirc9LCKaXUHeci0FSdoXqD3lSnsrIsZA6dwWxt3ZT0vzhhcTrCzjMZ6DYC
	 tez1a+fwtM8z4JTjUmUz8FgNnYB5ju4OA9q3XFuD21PfAtA7N9dkJ67knF8PVjq8mEF+b
	 83UDFHYSdPAFtaNMlP9bg5wMPTycmmGZOc5DabTm85GKGaZ5QSSjdabNGqUTYN2ZLFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nwiZhHSB;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E06606A31D
	for <linux-hardening@vger.kernel.org>; Mon, 14 Dec 2026 19:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nwiZhHSB
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf36e63so5803923eec.0
        for <linux-hardening@vger.kernel.org>; Mon, 14 Dec 2026 11:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797277239; x=1797882039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NyRyNTOq0TtTjHL4+MeUqa7LlVs42YAVRg8sJjqS920=;
        b=nwiZhHSBTtvUoi6WAgZrcsQxrqMAXGIBun9MHNgyNJUtQYvFNedxYrGxwSARUMP6ld
         K465QVOiPMEekop6eWY7N3gMaBGEzFuAx7doIs55QI9KVEMtnEEvLLtfU2bmbXm6BI2r
         R6iPNKH0BdI1CxdUgoWI1ulR2RPzBDaDrgNMg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277239; x=1797882039;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NyRyNTOq0TtTjHL4+MeUqa7LlVs42YAVRg8sJjqS920=;
        b=guQxrYn7Wp01eXetYrHJDdMwAiopc40pi/wD3VVh2m+tCFi+MZsHaw9R+CtmgduP/s
         YN1BWzczH6TKUAARNz3zce7FErjtB0h2e/wUAP7tB8kQ+nTTanYPnCRmDwRvZ1gJFxzL
         SoPeE7IcFKgq+5Hf48GQZ5pPIwsP+ocRE54mAek/MTdZZrCyhBTInHbFC02EeWE1WQF3
         EcDNwhG+AHLtSQXjRJyAG0fwKfDY6Oe0Q1OIZa5Y5s4TDRij0/h/L3EMjdgcil4C3Fn7
         MDkxEhYyEgDm62efWmhQe6zIxwSjasKGhiX2KIe8tKsJHQl0gVECF3/IL5qBhg8q4fQZ
         WdIA==
X-Forwarded-Encrypted: i=1; AL+hErFV+cl0g+wBzTBneDse4zYbNSte+i0qpVpgcwxVCX/aS10Ly+7rm9OMUJaT/5fLUQDasyUKDEV2xogLHRPJiCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOjaB0QdHxp5C0Nu3WJJo6hGaU9OZfdIComNYTU052XLooy8LQ
	pETrP7sb7vqepD7/m5DA6M9YZH1Y4ReCofowAlpxZqLrHkA0YR/iUlkVXJIot407Ug==
X-Gm-Gg: AZFdTZeeH/wESGu9b1O7nC2NOZD8w7QRmzxdezsk4FT5RJjhcAwHc2xGld0DUxttY6E
	QsmE5BLS1yeKCI0cYBAPkRfq64dsZNZNWTWwLzc7mlPW+HeKLLeXxFzSeIZVWmfUtJmd+Ivkm+A
	OsnXfDqk+3yEofqcpnXHNOUWH5tiCz48zTMp42wV9kB0cu/9ra4a0XQXBrplSKh6eMuHJW0cROJ
	Nle3Uz5jEOfAXC06QrrLO62L8kn1B04mh8Ciq543MhM7ma0N/r7FZTdUNPYOq2/YGcs7D9TmBI3
	dTi9zhcQOWhiUoJQ74sNARrUDEn5TCqOirtfTAscw4uvx/FW+4oY2atrA9sKr8C/jlsY/gJOsbl
	Hfzt8M9OMUOxDnwwEKm3a0jRToYkCGtFsA+IiVDIhIUh6Tsau3/0W/QU2UE7N0hwGOqZmMLdKIM
	gRXqj3d/9FdPeEnq7mIpMmiGx7Df9NN8oteubyumvBqOS/t6nGeFA62LHT20wJtev2PuD5Bbxc7
	Xfgf/JeMPo38HPui9tMmBsmulAM9Y7kAJmx9ijgCuzmwBkvc0x9uxTuGY4anQEjAfp8+Mv5DlvP
	PA8RUg5Ga4Bab4zwEYxaCMnuN0qIrvC9k+Z65cVtbezn4xmM4UXvOHXdGEyvAe5qx6Ne0NzS3FU
	Ahf3yn0DWR3OMP3AHPNqXdKkl6JWm3VxalA==
X-Received: by 2002:a05:7300:231c:b0:387:435c:c225 with SMTP id 5a478bee46e88-389fc953683mr7832767eec.24.1797277238189;
        Mon, 14 Dec 2026 11:40:38 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:1f6:a1f6:67ea:f7c0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm27395024eec.23.2026.12.14.11.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:40:36 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: =?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Brian Norris <briannorris@chromium.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Lucas Wei <lucaswei@google.com>,
	Joonwon Kang <joonwonkang@google.com>,
	Subhash Jadavani <sjadavani@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v5 2/2] mailbox: goog-mba: Introduce the goog-mba mailbox driver
Date: Mon, 14 Dec 2026 11:39:04 -0800
Message-ID: <20261214113855.v5.2.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214193959.1899277-1-dianders@chromium.org>
References: <20261214193959.1899277-1-dianders@chromium.org>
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

The most unique thing about this mailbox controller is that some
instances of it are designed with a hardware queue, so multiple
mailbox messages can be in flight at once. For RX, this works
seamlessly. For TX, in order to fit into the Linux mailbox framework
we expose a single mailbox as several channels (one per queue slot) so
the mailbox client can effectively use the queue. A custom `fw_xlate`
callback returns the next unclaimed channel when `#mbox-cells = <0>`.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Douglas Anderson <dianders@chromium.org>
---
This driver is a rewrite from the downstream driver used in Pixel
phones, which jumped through some awkward hoops because of the way it
got queuing to work.

Changes in v5:
- Return -EOPNOTSUPP instead of -EINVAL from goog_mba_rxq_send_data()
  (Tudor).
- Preserve MSG_INT in goog_mba_mbox_init(), clearing only ACK_INT so
  pre-probe RX messages are not lost (Sashiko, Tudor).
- Document mailbox core behavior for refused messages in
  goog-mba-message.h (Tudor).
- Collect Tudor's Reviewed-by tag.

Changes in v4:
- Drop redundant third paragraph from commit message (Tudor).
- Drop #include <linux/mod_devicetable.h> (Uwe).
- Rename Kconfig option from GOOG_MBA_MBOX to GOOGLE_MBA (Tudor).
- Update copyright headers to 2025-2026 without "(c)" (Tudor).
- Remove goog-mba-priv.h and move private structs into goog-mba.c with
  top-of-struct kernel-doc blocks grouped by lock/ownership (Tudor).
- Unify tracepoints into three plain-value events (goog_mba_send_data,
  goog_mba_rx, goog_mba_txdone) recording channel index, init flag, and
  completed TX FIFO channels, and switch to TRACE_INCLUDE_PATH . with
  CFLAGS_goog-mba.o := -I$(src) (Tudor).
- Prefix register/constant macros with GOOG_MBA_, drop _OFFSET, and
  rename CLIENT_IRQ_MASK_* to GOOG_MBA_CLIENT_IRQ_EN_* (Tudor).
- Split ops, ISRs, and setup hooks per operating mode (simple, RX queue,
  TX queue) via a mode descriptor table, and split goog_mba_mbox_init()
  into parsing and setup phases (Tudor).
- In goog_mba_simple_isr(), copy unread RX payloads out of shared memory
  and ack MSG_INT before calling mbox_chan_txdone(), while still
  delivering tx_done() before rx_callback() for half-duplex clients.
- Match v4 bindings: map global reg at index 0, use
  of_property_read_reg() for child offsets, and parse the mutually
  exclusive google,tx-queue-payload-words,
  google,rx-queue-payload-words, and google,rx-payload-words properties
  (Tudor).
- Use __ioread32_copy() and __iowrite32_copy() for payloads (Tudor).
- Switch send_data() validation errors to dev_err_ratelimited() and use
  dev_WARN_ONCE() for init ordering violations (Tudor).
- Use a per-mailbox name for /proc/interrupts and tracepoints, use
  %pfwP with mbox.fwnode in runtime logs, and drop goog_mbox->np and
  of_node_put_void() (Tudor).
- Drop redundant dev_err_probe() around devm_request_irq() and
  devm_platform_get_and_ioremap_resource() (Tudor).
- Add mode usage overview, lifetime/context notes, in-order TX
  completion notes, and init-violation behavior to goog-mba-message.h
  and TX ISR comments (Tudor).
- Convert goog-mba-message.h struct member docs from inline to
  top-of-struct kernel-doc blocks for consistency.
- Read back CLIENT_OUTSTANDING_MSG before releasing goog_mbox->lock in
  goog_mba_txq_send_data() to order posted doorbell writes against a
  concurrent TX ISR on another CPU.
- Format register window size mismatch in hex and keep TRACE_EVENT()
  names on the opening line.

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

 MAINTAINERS                              |    2 +
 drivers/mailbox/Kconfig                  |   11 +
 drivers/mailbox/Makefile                 |    3 +
 drivers/mailbox/goog-mba-trace.h         |  115 +++
 drivers/mailbox/goog-mba.c               | 1193 ++++++++++++++++++++++
 include/linux/mailbox/goog-mba-message.h |  104 ++
 6 files changed, 1428 insertions(+)
 create mode 100644 drivers/mailbox/goog-mba-trace.h
 create mode 100644 drivers/mailbox/goog-mba.c
 create mode 100644 include/linux/mailbox/goog-mba-message.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 45aad063b3a5..c6eddb847241 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11431,11 +11431,13 @@ F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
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
index cd51b05b9ff3..fb37c24ea029 100644
--- a/drivers/mailbox/Kconfig
+++ b/drivers/mailbox/Kconfig
@@ -442,4 +442,15 @@ config ZHIHE_A210_MBOX
 	  doorbells carry no data, so clients pass their messages through
 	  shared memory. Say Y to use the SCMI firmware on the E902.
 
+config GOOGLE_MBA
+	tristate "Google Tensor MailBox Array (MBA)"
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
index e6c69e331003..5364f0218f5f 100644
--- a/drivers/mailbox/Makefile
+++ b/drivers/mailbox/Makefile
@@ -91,3 +91,6 @@ obj-$(CONFIG_RISCV_SBI_MPXY_MBOX)	+= riscv-sbi-mpxy-mbox.o
 obj-$(CONFIG_AXIADO_MAILBOX)	+= axiado-mailbox.o
 
 obj-$(CONFIG_ZHIHE_A210_MBOX) += mailbox-a210.o
+
+obj-$(CONFIG_GOOGLE_MBA)	+= goog-mba.o
+CFLAGS_goog-mba.o		:= -I$(src)
diff --git a/drivers/mailbox/goog-mba-trace.h b/drivers/mailbox/goog-mba-trace.h
new file mode 100644
index 000000000000..5f95e974ab39
--- /dev/null
+++ b/drivers/mailbox/goog-mba-trace.h
@@ -0,0 +1,115 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright 2025-2026 Google LLC
+ */
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM goog_mba
+
+#if !defined(_GOOG_MBA_TRACE_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _GOOG_MBA_TRACE_H
+
+#include <linux/string.h>
+#include <linux/tracepoint.h>
+#include <linux/types.h>
+
+TRACE_EVENT(goog_mba_txdone,
+
+	TP_PROTO(const char *name, unsigned int reqs_completed,
+		 unsigned int outstanding_msgs, const u16 *chans),
+
+	TP_ARGS(name, reqs_completed, outstanding_msgs, chans),
+
+	TP_STRUCT__entry(
+		__field(unsigned int, reqs_completed)
+		__field(unsigned int, outstanding_msgs)
+		__dynamic_array(u16, chans, reqs_completed)
+		__string(name, name)
+	),
+
+	TP_fast_assign(
+		__entry->reqs_completed = reqs_completed;
+		__entry->outstanding_msgs = outstanding_msgs;
+		if (reqs_completed)
+			memcpy(__get_dynamic_array(chans), chans,
+			       reqs_completed * sizeof(u16));
+		__assign_str(name);
+	),
+
+	TP_printk("%s: reqs_completed=%u outstanding_msgs=%u chans=%s",
+		  __get_str(name), __entry->reqs_completed,
+		  __entry->outstanding_msgs,
+		  __print_array(__get_dynamic_array(chans),
+				__entry->reqs_completed, sizeof(u16)))
+);
+
+TRACE_EVENT(goog_mba_send_data,
+
+	TP_PROTO(const char *name, unsigned int chan_idx, unsigned int tx_idx,
+		 bool is_init, const u32 *payload, unsigned int payload_words),
+
+	TP_ARGS(name, chan_idx, tx_idx, is_init, payload, payload_words),
+
+	TP_STRUCT__entry(
+		__field(unsigned int, chan_idx)
+		__field(unsigned int, tx_idx)
+		__field(unsigned int, payload_words)
+		__field(bool, is_init)
+		__dynamic_array(u32, payload, payload_words)
+		__string(name, name)
+	),
+
+	TP_fast_assign(
+		__entry->chan_idx = chan_idx;
+		__entry->tx_idx = tx_idx;
+		__entry->payload_words = payload_words;
+		__entry->is_init = is_init;
+		if (payload_words)
+			memcpy(__get_dynamic_array(payload), payload,
+			       payload_words * sizeof(u32));
+		__assign_str(name);
+	),
+
+	TP_printk("%s: chan=%u tx_idx=%u init=%u data=%s",
+		  __get_str(name), __entry->chan_idx, __entry->tx_idx,
+		  __entry->is_init,
+		  __print_array(__get_dynamic_array(payload),
+				__entry->payload_words, sizeof(u32)))
+);
+
+TRACE_EVENT(goog_mba_rx,
+
+	TP_PROTO(const char *name, unsigned int rx_idx, const u32 *payload,
+		 unsigned int payload_words),
+
+	TP_ARGS(name, rx_idx, payload, payload_words),
+
+	TP_STRUCT__entry(
+		__field(unsigned int, rx_idx)
+		__field(unsigned int, payload_words)
+		__dynamic_array(u32, payload, payload_words)
+		__string(name, name)
+	),
+
+	TP_fast_assign(
+		__entry->rx_idx = rx_idx;
+		__entry->payload_words = payload_words;
+		if (payload_words)
+			memcpy(__get_dynamic_array(payload), payload,
+			       payload_words * sizeof(u32));
+		__assign_str(name);
+	),
+
+	TP_printk("%s: rx_idx=%u data=%s",
+		  __get_str(name), __entry->rx_idx,
+		  __print_array(__get_dynamic_array(payload),
+				__entry->payload_words, sizeof(u32)))
+);
+
+#endif /* _GOOG_MBA_TRACE_H */
+
+/* This part must be outside protection */
+#undef TRACE_INCLUDE_PATH
+#define TRACE_INCLUDE_PATH .
+#undef TRACE_INCLUDE_FILE
+#define TRACE_INCLUDE_FILE goog-mba-trace
+#include <trace/define_trace.h>
diff --git a/drivers/mailbox/goog-mba.c b/drivers/mailbox/goog-mba.c
new file mode 100644
index 000000000000..9be252cc21df
--- /dev/null
+++ b/drivers/mailbox/goog-mba.c
@@ -0,0 +1,1193 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Google MailBox Array (MBA) Driver
+ *
+ * Copyright 2025-2026 Google LLC
+ */
+
+#include <linux/align.h>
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
+#include <linux/limits.h>
+#include <linux/mailbox_controller.h>
+#include <linux/mailbox/goog-mba-message.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/of_irq.h>
+#include <linux/overflow.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/spinlock.h>
+#include <linux/string.h>
+#include <linux/time64.h>
+#include <linux/types.h>
+
+#define CREATE_TRACE_POINTS
+#include "goog-mba-trace.h"
+
+#define GOOG_MBA_CLIENT_IRQ_TRIG		0x0
+#define GOOG_MBA_SET_HOST_IRQ			BIT(0)
+
+#define GOOG_MBA_CLIENT_IRQ_CONFIG		0x4
+#define GOOG_MBA_ENABLE_HOST_AUTO_ACK		BIT(8)
+/* Hardware docs refer to these as "mask" bits, with 1 = interrupt enabled. */
+#define GOOG_MBA_CLIENT_IRQ_EN_MSG_INT		BIT(16)
+#define GOOG_MBA_CLIENT_IRQ_EN_ACK_INT		BIT(24)
+
+#define GOOG_MBA_CLIENT_IRQ_STATUS		0x8
+#define GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT	BIT(0)
+#define GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT	BIT(8)
+
+#define GOOG_MBA_CLIENT_OUTSTANDING_MSG		0x10
+
+#define GOOG_MBA_GLOBAL_NUM_MSG_REG_BASE	0x10
+#define GOOG_MBA_GLOBAL_NUM_MSG_REG(x)		\
+	(GOOG_MBA_GLOBAL_NUM_MSG_REG_BASE + ((x) * sizeof(u32)))
+
+#define GOOG_MBA_CLIENT_REG_STRIDE		0x1000
+
+#define GOOG_MBA_MSG_REG(i)			(0x100 + (i) * sizeof(u32))
+
+#define GOOG_MBA_MAX_MSG_WORDS			256
+#define GOOG_MBA_CHAN_NONE			U16_MAX
+
+#define GOOG_MBA_TX_SHUTDOWN_POLL_US		10
+#define GOOG_MBA_TX_SHUTDOWN_TIMEOUT_US		(100 * USEC_PER_MSEC)
+
+enum goog_mba_mode {
+	GOOG_MBA_MODE_SIMPLE,
+	GOOG_MBA_MODE_RX_QUEUE,
+	GOOG_MBA_MODE_TX_QUEUE,
+};
+
+/**
+ * struct goog_mba_conv - Parsed hardware and protocol convention for a mailbox
+ * @mode: Operating mode selected from DT properties.
+ * @msg_buffer_words: Number of 32-bit words present in hardware.
+ * @rx_payload_words: Number of 32-bit words in each RX message (0 for
+ *		      doorbell-only or TX-only).
+ * @tx_payload_words: Number of 32-bit words in each TX queue message (0 for
+ *		      non-TX-queue modes).
+ */
+struct goog_mba_conv {
+	enum goog_mba_mode mode;
+	unsigned int msg_buffer_words;
+	unsigned int rx_payload_words;
+	unsigned int tx_payload_words;
+};
+
+/**
+ * struct goog_mba_txq - TX queue state (TX queue mode only)
+ * @fifo: Circular FIFO of channel indices with outstanding TX messages
+ *	  (sized to num_chans; GOOG_MBA_CHAN_NONE marks a shut-down channel).
+ * @done: Staging array for completed channel indices popped from @fifo in the
+ *	  TX ISR (sized to num_chans; owned exclusively by the TX ISR).
+ * @wr_idx: Write index into @fifo for the next TX message.
+ * @rd_idx: Read index into @fifo for the next TX completion.
+ * @slot_idx: Word index into the hardware message buffer for the next TX
+ *	      message (0 to msg_buffer_words - 1).
+ * @outstanding: Number of TX messages written by software and not yet acked.
+ * @init_in_flight: True while a TX queue init message is in flight.
+ */
+struct goog_mba_txq {
+	u16 *fifo;
+	u16 *done;
+	unsigned int wr_idx;
+	unsigned int rd_idx;
+	unsigned int slot_idx;
+	unsigned int outstanding;
+	bool init_in_flight;
+};
+
+/**
+ * struct goog_mba_info - Per-device state for a Google MailBox Array (MBA)
+ * @dev: Pointer to the platform device.
+ * @global_iomem: Mapped global register region.
+ * @global_size: Size in bytes of the global register region.
+ */
+struct goog_mba_info {
+	struct device *dev;
+	void __iomem *global_iomem;
+	resource_size_t global_size;
+};
+
+struct goog_mba_mode_desc;
+
+/**
+ * struct goog_mbox_info - Per-mailbox state for a single mailbox in an MBA
+ * @mbox: Mailbox controller structure.
+ * @mba: Pointer to the mailbox array containing this mailbox.
+ * @name: Per-mailbox identifier ("<dev>:<of_node>") for IRQ and traces.
+ * @iomem: Mapped client register region for this mailbox.
+ * @irq: Linux IRQ number for this mailbox.
+ * @conv: Immutable hardware and DT convention parameters.
+ * @desc: Mode descriptor (ops, ISR, setup hook, IRQ configuration).
+ * @startup_lock: Serializes startup/shutdown transitions (TX queue mode).
+ * @active_chans: Number of active channels (protected by @startup_lock).
+ * @lock: Serializes TX submission, @active_chan_mask, and @txq state.
+ * @active_chan_mask: Bitmap of started channels, indexed by offset in @chans
+ *		      (protected by @lock; TX queue mode).
+ * @txq: TX circular queue state (protected by @lock; TX queue mode).
+ * @rx_idx: Word index into the hardware message buffer for the next RX message
+ *	    (RX queue mode; accessed in ISR or while IRQ is disabled).
+ * @rx_buffer: Local buffer for copying RX payloads before acking hardware
+ *	       (sized to @conv.rx_payload_words words).
+ * @num_chans: Number of channels in @chans (1 for simple/RX queue mode, or
+ *	       msg_buffer_words / tx_payload_words for TX queue mode).
+ * @chans: Mailbox channels for this mailbox.
+ */
+struct goog_mbox_info {
+	/* Owned by mailbox core after registration */
+	struct mbox_controller mbox;
+
+	/* Immutable after init */
+	struct goog_mba_info *mba;
+	const char *name;
+	void __iomem *iomem;
+	int irq;
+	struct goog_mba_conv conv;
+	const struct goog_mba_mode_desc *desc;
+
+	/* Protected by startup_lock (TX queue mode) */
+	struct mutex startup_lock;
+	unsigned int active_chans;
+
+	/* Protected by lock (TX queue mode) */
+	spinlock_t lock;
+	DECLARE_BITMAP(active_chan_mask, GOOG_MBA_MAX_MSG_WORDS);
+	struct goog_mba_txq txq;
+
+	/* Owned by RX ISR (or startup while IRQ is disabled) */
+	unsigned int rx_idx;
+	u32 *rx_buffer;
+
+	/* Immutable count; chans[] owned by mailbox core; must be last */
+	unsigned int num_chans;
+	struct mbox_chan chans[] __counted_by(num_chans);
+};
+
+/**
+ * struct goog_mba_mode_desc - Per-mode callbacks and IRQ settings
+ * @ops: Mailbox channel operations for this mode.
+ * @isr: Interrupt handler for this mode.
+ * @setup: Mode-specific allocation and controller setup hook.
+ * @irq_config: Value written to CLIENT_IRQ_CONFIG on startup.
+ * @irq_status_mask: CLIENT_IRQ_STATUS bits handled in this mode.
+ */
+struct goog_mba_mode_desc {
+	const struct mbox_chan_ops *ops;
+	irq_handler_t isr;
+	int (*setup)(struct goog_mbox_info *goog_mbox);
+	u32 irq_config;
+	u32 irq_status_mask;
+};
+
+/**
+ * goog_mba_single_chan_shutdown() - Mailbox shutdown op for single-channel modes.
+ * @chan: The Linux mbox_chan structure associated with the mailbox.
+ */
+static void goog_mba_single_chan_shutdown(struct mbox_chan *chan)
+{
+	struct goog_mbox_info *goog_mbox = chan->con_priv;
+
+	disable_irq(goog_mbox->irq);
+	writel(0x0, goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
+}
+
+/**
+ * goog_mba_rx_buf_setup() - Allocate local RX buffer if RX payloads are used.
+ * @goog_mbox: The mailbox info.
+ *
+ * Return: 0 on success, or -ENOMEM on allocation failure.
+ */
+static int goog_mba_rx_buf_setup(struct goog_mbox_info *goog_mbox)
+{
+	unsigned int rx_words = goog_mbox->conv.rx_payload_words;
+
+	if (!rx_words)
+		return 0;
+
+	goog_mbox->rx_buffer = devm_kcalloc(goog_mbox->mba->dev, rx_words,
+					    sizeof(*goog_mbox->rx_buffer),
+					    GFP_KERNEL);
+	if (!goog_mbox->rx_buffer)
+		return -ENOMEM;
+
+	return 0;
+}
+
+/* Simple (non-queued) mode */
+
+/**
+ * goog_mba_simple_isr() - Interrupt routine for simple (non-queued) mode.
+ * @irq: The IRQ number.
+ * @data: Data passed when registering (the goog_mbox_info for this IRQ).
+ *
+ * Return: IRQ_HANDLED if an interrupt was handled; IRQ_NONE otherwise.
+ */
+static irqreturn_t goog_mba_simple_isr(int irq, void *data)
+{
+	struct goog_mbox_info *goog_mbox = data;
+	unsigned int rx_words = goog_mbox->conv.rx_payload_words;
+	struct goog_mba_rx_msg msg = {
+		.payload = goog_mbox->rx_buffer,
+		.payload_words = rx_words,
+	};
+	u32 irq_status;
+
+	irq_status = readl(goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS) &
+		     goog_mbox->desc->irq_status_mask;
+	if (!irq_status)
+		return IRQ_NONE;
+
+	/*
+	 * Copy any unread RX payload out of shared memory and ack MSG_INT
+	 * before calling mbox_chan_txdone(), so a client that submits a new TX
+	 * from tx_done() cannot overwrite unread RX data. Still deliver TX
+	 * completion before rx_callback() so half-duplex request/response
+	 * clients see tx_done() before the remote's response arrives on the
+	 * same channel.
+	 */
+	if (irq_status & GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT) {
+		if (rx_words)
+			__ioread32_copy(goog_mbox->rx_buffer,
+					goog_mbox->iomem + GOOG_MBA_MSG_REG(0),
+					rx_words);
+		writel(GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT,
+		       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
+	}
+
+	if (irq_status & GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT) {
+		static const u16 chan0;
+
+		writel(GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
+		       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
+		trace_goog_mba_txdone(goog_mbox->name, 1, 0, &chan0);
+		mbox_chan_txdone(&goog_mbox->chans[0], 0);
+	}
+
+	if (irq_status & GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT) {
+		trace_goog_mba_rx(goog_mbox->name, 0, goog_mbox->rx_buffer,
+				  rx_words);
+		mbox_chan_received_data(&goog_mbox->chans[0], &msg);
+	}
+
+	return IRQ_HANDLED;
+}
+
+/**
+ * goog_mba_simple_send_data() - Mailbox send_data op for simple mode.
+ * @chan: The Linux mbox_chan structure associated with the mailbox.
+ * @msg: The mailbox message, expected to be of type struct goog_mba_tx_msg.
+ *	 If NULL, a 0-word doorbell-only message is sent.
+ *
+ * Return: 0 if the data was sent, or a negative error code on failure.
+ */
+static int goog_mba_simple_send_data(struct mbox_chan *chan, void *msg)
+{
+	struct goog_mbox_info *goog_mbox = chan->con_priv;
+	struct device *dev = goog_mbox->mba->dev;
+	unsigned int payload_words = 0;
+	const u32 *payload = NULL;
+
+	if (msg) {
+		const struct goog_mba_tx_msg *mba_msg = msg;
+
+		if (mba_msg->init) {
+			dev_err_ratelimited(dev, "%pfwP: Init flag is only valid in TX queue mode\n",
+					    goog_mbox->mbox.fwnode);
+			return -EINVAL;
+		}
+		payload_words = mba_msg->payload_words;
+		payload = mba_msg->payload;
+	}
+
+	if (payload_words && !payload) {
+		dev_err_ratelimited(dev, "%pfwP: Missing payload for %u words\n",
+				    goog_mbox->mbox.fwnode, payload_words);
+		return -EINVAL;
+	}
+
+	if (payload_words > goog_mbox->conv.msg_buffer_words) {
+		dev_err_ratelimited(dev, "%pfwP: Payload too big: %u > %u\n",
+				    goog_mbox->mbox.fwnode, payload_words,
+				    goog_mbox->conv.msg_buffer_words);
+		return -EINVAL;
+	}
+
+	trace_goog_mba_send_data(goog_mbox->name, 0, 0, false, payload, payload_words);
+
+	if (payload_words)
+		__iowrite32_copy(goog_mbox->iomem + GOOG_MBA_MSG_REG(0),
+				 payload, payload_words);
+
+	writel(GOOG_MBA_SET_HOST_IRQ, goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_TRIG);
+
+	return 0;
+}
+
+/**
+ * goog_mba_simple_startup() - Mailbox startup op for simple mode.
+ * @chan: The Linux mbox_chan structure associated with the mailbox.
+ *
+ * Return: 0 on success.
+ */
+static int goog_mba_simple_startup(struct mbox_chan *chan)
+{
+	struct goog_mbox_info *goog_mbox = chan->con_priv;
+
+	/*
+	 * Clear any stale ACK interrupt from a previous session without
+	 * touching MSG_INT (so pending RX messages are not lost), then
+	 * enable HW IRQ generation.
+	 */
+	writel(GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
+	       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
+	writel(goog_mbox->desc->irq_config,
+	       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
+	enable_irq(goog_mbox->irq);
+
+	return 0;
+}
+
+static const struct mbox_chan_ops goog_mba_simple_ops = {
+	.send_data = goog_mba_simple_send_data,
+	.startup = goog_mba_simple_startup,
+	.shutdown = goog_mba_single_chan_shutdown,
+};
+
+/* RX queue mode */
+
+/**
+ * goog_mba_rxq_isr() - Interrupt routine for RX queue mode.
+ * @irq: The IRQ number.
+ * @data: Data passed when registering (the goog_mbox_info for this IRQ).
+ *
+ * Return: IRQ_HANDLED if an interrupt was handled; IRQ_NONE otherwise.
+ */
+static irqreturn_t goog_mba_rxq_isr(int irq, void *data)
+{
+	struct goog_mbox_info *goog_mbox = data;
+	unsigned int rx_words = goog_mbox->conv.rx_payload_words;
+	unsigned int rx_budget = goog_mbox->conv.msg_buffer_words / rx_words;
+	u32 irq_status;
+
+	irq_status = readl(goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS) &
+		     goog_mbox->desc->irq_status_mask;
+	if (!irq_status)
+		return IRQ_NONE;
+
+	/*
+	 * In queue mode the RX interrupt re-asserts right after being cleared
+	 * if more messages are queued. Drain up to one full hardware queue
+	 * worth of messages per IRQ invocation to avoid immediately
+	 * re-triggering while still bounding time spent in the ISR.
+	 */
+	do {
+		struct goog_mba_rx_msg msg = {
+			.payload = goog_mbox->rx_buffer,
+			.payload_words = rx_words,
+		};
+
+		__ioread32_copy(goog_mbox->rx_buffer,
+				goog_mbox->iomem + GOOG_MBA_MSG_REG(goog_mbox->rx_idx),
+				rx_words);
+
+		trace_goog_mba_rx(goog_mbox->name, goog_mbox->rx_idx,
+				  goog_mbox->rx_buffer, rx_words);
+
+		/*
+		 * Ack the interrupt after copying the message to local memory
+		 * but before passing it to the client. This frees up a slot
+		 * for the remote processor while the client processes this one.
+		 */
+		writel(GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT,
+		       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
+
+		mbox_chan_received_data(&goog_mbox->chans[0], &msg);
+
+		if (msg.reset_queue)
+			goog_mbox->rx_idx = 0;
+		else
+			goog_mbox->rx_idx = (goog_mbox->rx_idx + rx_words) %
+					    goog_mbox->conv.msg_buffer_words;
+
+		if (!--rx_budget)
+			break;
+
+		irq_status = readl(goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS) &
+			     goog_mbox->desc->irq_status_mask;
+	} while (irq_status);
+
+	return IRQ_HANDLED;
+}
+
+/**
+ * goog_mba_rxq_send_data() - Mailbox send_data op for RX queue mode.
+ * @chan: The Linux mbox_chan structure associated with the mailbox.
+ * @msg: Unused; TX is not supported on RX-only queued mailboxes.
+ *
+ * Return: Always -EOPNOTSUPP.
+ */
+static int goog_mba_rxq_send_data(struct mbox_chan *chan, void *msg)
+{
+	struct goog_mbox_info *goog_mbox = chan->con_priv;
+
+	dev_err_ratelimited(goog_mbox->mba->dev,
+			    "%pfwP: Cannot TX on RX-only queued mailbox\n",
+			    goog_mbox->mbox.fwnode);
+	return -EOPNOTSUPP;
+}
+
+/**
+ * goog_mba_rxq_startup() - Mailbox startup op for RX queue mode.
+ * @chan: The Linux mbox_chan structure associated with the mailbox.
+ *
+ * Return: 0 on success.
+ */
+static int goog_mba_rxq_startup(struct mbox_chan *chan)
+{
+	struct goog_mbox_info *goog_mbox = chan->con_priv;
+
+	/*
+	 * Start a new RX session at slot 0 so a rebinding client sees the
+	 * remote's reset/init message (written at slot 0) instead of reading a
+	 * stale prior slot. Do not clear MSG_INT so pending RX messages are
+	 * not lost.
+	 */
+	goog_mbox->rx_idx = 0;
+	writel(goog_mbox->desc->irq_config,
+	       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
+	enable_irq(goog_mbox->irq);
+
+	return 0;
+}
+
+static const struct mbox_chan_ops goog_mba_rxq_ops = {
+	.send_data = goog_mba_rxq_send_data,
+	.startup = goog_mba_rxq_startup,
+	.shutdown = goog_mba_single_chan_shutdown,
+};
+
+/* TX queue mode */
+
+/**
+ * goog_mba_txq_isr() - Interrupt routine for TX queue mode.
+ * @irq: The IRQ number.
+ * @data: Data passed when registering (the goog_mbox_info for this IRQ).
+ *
+ * Return: IRQ_HANDLED if an interrupt was handled; IRQ_NONE otherwise.
+ */
+static irqreturn_t goog_mba_txq_isr(int irq, void *data)
+{
+	struct goog_mbox_info *goog_mbox = data;
+	struct goog_mba_txq *txq = &goog_mbox->txq;
+	unsigned int num_chans = goog_mbox->num_chans;
+	unsigned int reqs_completed;
+	u32 outstanding_msgs;
+	u32 irq_status;
+	unsigned int i;
+
+	irq_status = readl(goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS) &
+		     goog_mbox->desc->irq_status_mask;
+	if (!irq_status)
+		return IRQ_NONE;
+
+	/*
+	 * ACK interrupt needs to be cleared before reading
+	 * CLIENT_OUTSTANDING_MSG. If another message is acked after clearing
+	 * and before reading CLIENT_OUTSTANDING_MSG, at worst a follow-up
+	 * interrupt will observe 0 reqs_completed.
+	 */
+	writel(GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
+	       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
+
+	scoped_guard(spinlock_irqsave, &goog_mbox->lock) {
+		outstanding_msgs = readl(goog_mbox->iomem +
+					 GOOG_MBA_CLIENT_OUTSTANDING_MSG);
+
+		if (txq->outstanding >= outstanding_msgs) {
+			/*
+			 * Hardware only reports the count of unacknowledged
+			 * messages, not which slots completed, so this relies
+			 * on the remote consuming and acking slots in FIFO
+			 * order.
+			 */
+			reqs_completed = txq->outstanding - outstanding_msgs;
+			txq->outstanding = outstanding_msgs;
+			if (!outstanding_msgs)
+				txq->init_in_flight = false;
+
+			for (i = 0; i < reqs_completed; i++) {
+				txq->done[i] = txq->fifo[txq->rd_idx];
+				txq->fifo[txq->rd_idx] = GOOG_MBA_CHAN_NONE;
+				txq->rd_idx = (txq->rd_idx + 1) % num_chans;
+			}
+		} else {
+			/*
+			 * The hardware's track of outstanding messages should
+			 * always be <= the number of messages we queued. If it
+			 * reports more, something is wrong; assume nothing
+			 * completed and keep our software count in sync with
+			 * txq->fifo.
+			 */
+			dev_warn_ratelimited(goog_mbox->mba->dev,
+					     "%pfwP: unexpected outstanding msgs: %u -> %u\n",
+					     goog_mbox->mbox.fwnode,
+					     txq->outstanding,
+					     outstanding_msgs);
+			reqs_completed = 0;
+		}
+	}
+
+	trace_goog_mba_txdone(goog_mbox->name, reqs_completed,
+			      outstanding_msgs, txq->done);
+
+	for (i = 0; i < reqs_completed; i++) {
+		if (txq->done[i] != GOOG_MBA_CHAN_NONE)
+			mbox_chan_txdone(&goog_mbox->chans[txq->done[i]], 0);
+	}
+
+	return IRQ_HANDLED;
+}
+
+/**
+ * goog_mba_txq_send_data() - Mailbox send_data op for TX queue mode.
+ * @chan: The Linux mbox_chan structure associated with the mailbox.
+ * @msg: The mailbox message, expected to be of type struct goog_mba_tx_msg.
+ *
+ * Return: 0 if the data was sent; -EBUSY if the queue is full or an init
+ *	   message conflicts with in-flight transfers; -ESHUTDOWN if the
+ *	   channel is not active; -EINVAL for invalid message parameters.
+ */
+static int goog_mba_txq_send_data(struct mbox_chan *chan, void *msg)
+{
+	struct goog_mbox_info *goog_mbox = chan->con_priv;
+	struct goog_mba_txq *txq = &goog_mbox->txq;
+	unsigned int chan_idx = chan - goog_mbox->chans;
+	struct device *dev = goog_mbox->mba->dev;
+	unsigned int payload_words = 0;
+	const u32 *payload = NULL;
+	bool is_init = false;
+	unsigned int tx_idx;
+
+	if (msg) {
+		const struct goog_mba_tx_msg *mba_msg = msg;
+
+		payload_words = mba_msg->payload_words;
+		payload = mba_msg->payload;
+		is_init = mba_msg->init;
+	}
+
+	if (payload_words != goog_mbox->conv.tx_payload_words) {
+		dev_err_ratelimited(dev, "%pfwP: Payload size mismatch: %u vs %u\n",
+				    goog_mbox->mbox.fwnode, payload_words,
+				    goog_mbox->conv.tx_payload_words);
+		return -EINVAL;
+	}
+
+	if (!payload) {
+		dev_err_ratelimited(dev, "%pfwP: Missing payload for %u words\n",
+				    goog_mbox->mbox.fwnode, payload_words);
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
+	if (dev_WARN_ONCE(dev, txq->init_in_flight,
+			  "%pfwP: Cannot send while init msg is in flight\n",
+			  goog_mbox->mbox.fwnode))
+		return -EBUSY;
+
+	if (dev_WARN_ONCE(dev, is_init && txq->outstanding,
+			  "%pfwP: Cannot send init with %u msgs in flight\n",
+			  goog_mbox->mbox.fwnode, txq->outstanding))
+		return -EBUSY;
+
+	if (txq->outstanding >= goog_mbox->num_chans) {
+		dev_err_ratelimited(dev, "%pfwP: TX queue full (%u outstanding)\n",
+				    goog_mbox->mbox.fwnode, txq->outstanding);
+		return -EBUSY;
+	}
+
+	if (is_init)
+		txq->slot_idx = 0;
+
+	tx_idx = txq->slot_idx;
+	trace_goog_mba_send_data(goog_mbox->name, chan_idx, tx_idx, is_init,
+				 payload, payload_words);
+
+	__iowrite32_copy(goog_mbox->iomem + GOOG_MBA_MSG_REG(tx_idx),
+			 payload, payload_words);
+
+	/*
+	 * The hardware triggers an ACK interrupt whenever the host consumes a
+	 * message, but if multiple messages are consumed before the ISR runs
+	 * we only see one interrupt. Track our own outstanding count and a
+	 * FIFO of submitted channel indices so the ISR can compare against
+	 * CLIENT_OUTSTANDING_MSG and complete the corresponding channels in
+	 * order.
+	 */
+	if (is_init)
+		txq->init_in_flight = true;
+	else
+		txq->slot_idx = (txq->slot_idx + payload_words) %
+				goog_mbox->conv.msg_buffer_words;
+
+	txq->fifo[txq->wr_idx] = chan_idx;
+	txq->wr_idx = (txq->wr_idx + 1) % goog_mbox->num_chans;
+	txq->outstanding++;
+
+	writel(GOOG_MBA_SET_HOST_IRQ, goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_TRIG);
+
+	/*
+	 * Read back from the peripheral before dropping @lock so the posted
+	 * doorbell write has reached the MBA and incremented
+	 * CLIENT_OUTSTANDING_MSG before a concurrent TX ISR on another CPU
+	 * can acquire @lock and read CLIENT_OUTSTANDING_MSG.
+	 */
+	readl(goog_mbox->iomem + GOOG_MBA_CLIENT_OUTSTANDING_MSG);
+
+	return 0;
+}
+
+/**
+ * goog_mba_txq_startup() - Mailbox startup op for TX queue mode.
+ * @chan: The Linux mbox_chan structure associated with the mailbox.
+ *
+ * Return: 0 on success; -EBUSY if hardware still has outstanding TX messages.
+ */
+static int goog_mba_txq_startup(struct mbox_chan *chan)
+{
+	struct goog_mbox_info *goog_mbox = chan->con_priv;
+	struct goog_mba_txq *txq = &goog_mbox->txq;
+	unsigned int chan_idx = chan - goog_mbox->chans;
+
+	guard(mutex)(&goog_mbox->startup_lock);
+
+	if (goog_mbox->active_chans == 0) {
+		u32 outstanding = readl(goog_mbox->iomem +
+					GOOG_MBA_CLIENT_OUTSTANDING_MSG);
+
+		/*
+		 * Because the Linux IRQ is still disabled and no channels are
+		 * active, queue state can be verified and reset locklessly.
+		 */
+		if (outstanding) {
+			dev_err(goog_mbox->mba->dev,
+				"%pfwP: %u TX msgs still outstanding on startup\n",
+				goog_mbox->mbox.fwnode, outstanding);
+			return -EBUSY;
+		}
+
+		memset16(txq->fifo, GOOG_MBA_CHAN_NONE, goog_mbox->num_chans);
+		txq->slot_idx = 0;
+		txq->rd_idx = 0;
+		txq->wr_idx = 0;
+		txq->outstanding = 0;
+		txq->init_in_flight = false;
+
+		/*
+		 * Clear any stale ACK interrupt from a previous session, then
+		 * enable HW IRQ generation.
+		 */
+		writel(GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
+		       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
+		writel(goog_mbox->desc->irq_config,
+		       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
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
+ * goog_mba_txq_shutdown() - Mailbox shutdown op for TX queue mode.
+ * @chan: The Linux mbox_chan structure associated with the mailbox.
+ */
+static void goog_mba_txq_shutdown(struct mbox_chan *chan)
+{
+	struct goog_mbox_info *goog_mbox = chan->con_priv;
+	struct goog_mba_txq *txq = &goog_mbox->txq;
+	unsigned int chan_idx = chan - goog_mbox->chans;
+
+	guard(mutex)(&goog_mbox->startup_lock);
+
+	scoped_guard(spinlock_irqsave, &goog_mbox->lock) {
+		unsigned int i;
+
+		__clear_bit(chan_idx, goog_mbox->active_chan_mask);
+
+		for (i = 0; i < txq->outstanding; i++) {
+			unsigned int idx = (txq->rd_idx + i) % goog_mbox->num_chans;
+
+			if (txq->fifo[idx] == chan_idx)
+				txq->fifo[idx] = GOOG_MBA_CHAN_NONE;
+		}
+	}
+
+	if (--goog_mbox->active_chans == 0) {
+		u32 outstanding;
+		int ret;
+
+		disable_irq(goog_mbox->irq);
+		writel(0x0, goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
+
+		/*
+		 * Wait for in-flight TX messages to be consumed by the host so
+		 * a subsequent startup sees an empty hardware queue.
+		 * CLIENT_OUTSTANDING_MSG still decrements with
+		 * CLIENT_IRQ_CONFIG cleared, while clearing
+		 * ENABLE_HOST_AUTO_ACK avoids latching stale ACK interrupts.
+		 */
+		ret = readl_poll_timeout(goog_mbox->iomem +
+					 GOOG_MBA_CLIENT_OUTSTANDING_MSG,
+					 outstanding, !outstanding,
+					 GOOG_MBA_TX_SHUTDOWN_POLL_US,
+					 GOOG_MBA_TX_SHUTDOWN_TIMEOUT_US);
+		if (ret)
+			dev_warn(goog_mbox->mba->dev,
+				 "%pfwP: %u TX msgs still outstanding on shutdown\n",
+				 goog_mbox->mbox.fwnode, outstanding);
+	} else {
+		synchronize_irq(goog_mbox->irq);
+	}
+}
+
+static const struct mbox_chan_ops goog_mba_txq_ops = {
+	.send_data = goog_mba_txq_send_data,
+	.startup = goog_mba_txq_startup,
+	.shutdown = goog_mba_txq_shutdown,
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
+ * goog_mba_txq_setup() - Allocate and initialize TX queue mode state.
+ * @goog_mbox: The mailbox info.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+static int goog_mba_txq_setup(struct goog_mbox_info *goog_mbox)
+{
+	struct goog_mba_txq *txq = &goog_mbox->txq;
+	struct device *dev = goog_mbox->mba->dev;
+	int ret;
+
+	txq->fifo = devm_kcalloc(dev, goog_mbox->num_chans, sizeof(*txq->fifo),
+				 GFP_KERNEL);
+	if (!txq->fifo)
+		return -ENOMEM;
+
+	txq->done = devm_kcalloc(dev, goog_mbox->num_chans, sizeof(*txq->done),
+				 GFP_KERNEL);
+	if (!txq->done)
+		return -ENOMEM;
+
+	spin_lock_init(&goog_mbox->lock);
+	ret = devm_mutex_init(dev, &goog_mbox->startup_lock);
+	if (ret)
+		return ret;
+
+	goog_mbox->mbox.fw_xlate = goog_mba_fw_xlate;
+
+	return 0;
+}
+
+static const struct goog_mba_mode_desc goog_mba_modes[] = {
+	[GOOG_MBA_MODE_SIMPLE] = {
+		.ops = &goog_mba_simple_ops,
+		.isr = goog_mba_simple_isr,
+		.setup = goog_mba_rx_buf_setup,
+		.irq_config = GOOG_MBA_ENABLE_HOST_AUTO_ACK |
+			      GOOG_MBA_CLIENT_IRQ_EN_MSG_INT |
+			      GOOG_MBA_CLIENT_IRQ_EN_ACK_INT,
+		.irq_status_mask = GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT |
+				   GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
+	},
+	[GOOG_MBA_MODE_RX_QUEUE] = {
+		.ops = &goog_mba_rxq_ops,
+		.isr = goog_mba_rxq_isr,
+		.setup = goog_mba_rx_buf_setup,
+		.irq_config = GOOG_MBA_CLIENT_IRQ_EN_MSG_INT,
+		.irq_status_mask = GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT,
+	},
+	[GOOG_MBA_MODE_TX_QUEUE] = {
+		.ops = &goog_mba_txq_ops,
+		.isr = goog_mba_txq_isr,
+		.setup = goog_mba_txq_setup,
+		.irq_config = GOOG_MBA_ENABLE_HOST_AUTO_ACK |
+			      GOOG_MBA_CLIENT_IRQ_EN_ACK_INT,
+		.irq_status_mask = GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
+	},
+};
+
+/* Probe and initialization */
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
+	u64 reg_offset;
+	u64 index;
+	int ret;
+
+	/*
+	 * Each mailbox's untranslated reg offset within the client region
+	 * mapped by `ranges` is spaced by GOOG_MBA_CLIENT_REG_STRIDE (4 KiB),
+	 * giving its index in the global registers.
+	 */
+	ret = of_property_read_reg(np, 0, &reg_offset, NULL);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "%pOFP: Failed to read reg offset\n", np);
+
+	if (!IS_ALIGNED(reg_offset, GOOG_MBA_CLIENT_REG_STRIDE))
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Unaligned reg offset: %#llx\n",
+				     np, reg_offset);
+
+	index = reg_offset / GOOG_MBA_CLIENT_REG_STRIDE;
+	if (mba->global_size < GOOG_MBA_GLOBAL_NUM_MSG_REG_BASE ||
+	    index >= (mba->global_size - GOOG_MBA_GLOBAL_NUM_MSG_REG_BASE) / sizeof(u32))
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Mailbox index %llu out of global register range\n",
+				     np, index);
+
+	*words = readl(mba->global_iomem + GOOG_MBA_GLOBAL_NUM_MSG_REG(index));
+	if (*words > GOOG_MBA_MAX_MSG_WORDS)
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Hardware reported invalid buffer size: %u\n",
+				     np, *words);
+
+	return 0;
+}
+
+/**
+ * goog_mba_read_opt_u32() - Read an optional u32 DT property.
+ * @dev: Device for error reporting.
+ * @np: Device tree node to read from.
+ * @propname: Name of the property to read.
+ * @present: Output set to true if the property is present, false if absent.
+ * @val: Output set to the property value if present, or 0 if absent.
+ *
+ * Return: 0 on success (including when the property is absent), or a negative
+ *	   error code (already logged) if the property is malformed.
+ */
+static int goog_mba_read_opt_u32(struct device *dev, struct device_node *np,
+				 const char *propname, bool *present, u32 *val)
+{
+	int ret;
+
+	ret = of_property_read_u32(np, propname, val);
+	if (ret == -EINVAL) {
+		*present = false;
+		*val = 0;
+		return 0;
+	}
+	if (ret)
+		return dev_err_probe(dev, ret, "%pOFP: Failed to read %s\n",
+				     np, propname);
+
+	*present = true;
+	return 0;
+}
+
+/**
+ * goog_mba_parse_conv() - Parse hardware and DT convention for a mailbox.
+ * @mba: The mailbox array info.
+ * @np: The device tree node associated with this mailbox.
+ * @iomem_size: Size in bytes of the mapped client register window.
+ * @conv: Output structure populated with the validated mode and sizes.
+ *
+ * Return: 0 on success, or a negative error code (already logged).
+ */
+static int goog_mba_parse_conv(struct goog_mba_info *mba,
+			       struct device_node *np,
+			       resource_size_t iomem_size,
+			       struct goog_mba_conv *conv)
+{
+	struct device *dev = mba->dev;
+	unsigned int msg_buffer_words;
+	u32 txq_words, rxq_words, rx_words;
+	bool has_txq, has_rxq, has_rx;
+	int ret;
+
+	ret = goog_mba_get_msg_buf_words(mba, np, &msg_buffer_words);
+	if (ret)
+		return ret;
+
+	if (iomem_size < GOOG_MBA_MSG_REG(msg_buffer_words))
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Register window too small: %#llx < %#zx\n",
+				     np, (unsigned long long)iomem_size,
+				     GOOG_MBA_MSG_REG(msg_buffer_words));
+
+	ret = goog_mba_read_opt_u32(dev, np, "google,tx-queue-payload-words",
+				    &has_txq, &txq_words);
+	if (ret)
+		return ret;
+
+	ret = goog_mba_read_opt_u32(dev, np, "google,rx-queue-payload-words",
+				    &has_rxq, &rxq_words);
+	if (ret)
+		return ret;
+
+	ret = goog_mba_read_opt_u32(dev, np, "google,rx-payload-words",
+				    &has_rx, &rx_words);
+	if (ret)
+		return ret;
+
+	/*
+	 * HW can handle full duplex, but there is no current scheme for
+	 * dividing up the message buffer between TX and RX queues. The three
+	 * payload-word properties select mutually exclusive operating modes.
+	 */
+	if (has_txq + has_rxq + has_rx > 1)
+		return dev_err_probe(dev, -EINVAL,
+				     "%pOFP: Multiple conflicting payload properties specified\n",
+				     np);
+
+	*conv = (struct goog_mba_conv) {
+		.msg_buffer_words = msg_buffer_words,
+	};
+
+	if (has_txq) {
+		if (!txq_words || !msg_buffer_words || msg_buffer_words % txq_words)
+			return dev_err_probe(dev, -EINVAL,
+					     "%pOFP: Invalid TX queue payload (%u) for buffer (%u)\n",
+					     np, txq_words, msg_buffer_words);
+		conv->mode = GOOG_MBA_MODE_TX_QUEUE;
+		conv->tx_payload_words = txq_words;
+	} else if (has_rxq) {
+		if (!rxq_words || !msg_buffer_words || msg_buffer_words % rxq_words)
+			return dev_err_probe(dev, -EINVAL,
+					     "%pOFP: Invalid RX queue payload (%u) for buffer (%u)\n",
+					     np, rxq_words, msg_buffer_words);
+		conv->mode = GOOG_MBA_MODE_RX_QUEUE;
+		conv->rx_payload_words = rxq_words;
+	} else {
+		if (rx_words > msg_buffer_words)
+			return dev_err_probe(dev, -EINVAL,
+					     "%pOFP: Buffer (%u) < RX payload (%u)\n",
+					     np, msg_buffer_words, rx_words);
+		conv->mode = GOOG_MBA_MODE_SIMPLE;
+		conv->rx_payload_words = rx_words;
+	}
+
+	return 0;
+}
+
+/**
+ * goog_mba_num_chans() - Compute the number of mailbox channels to expose.
+ * @conv: Parsed hardware and protocol convention for the mailbox.
+ *
+ * Return: Number of channels (one per hardware slot in TX queue mode, else 1).
+ */
+static unsigned int goog_mba_num_chans(const struct goog_mba_conv *conv)
+{
+	/* One channel per hardware slot in TX queue mode, else one channel. */
+	if (conv->mode == GOOG_MBA_MODE_TX_QUEUE)
+		return conv->msg_buffer_words / conv->tx_payload_words;
+	return 1;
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
+	struct goog_mba_conv conv;
+	resource_size_t iomem_size;
+	unsigned int num_chans;
+	void __iomem *iomem;
+	unsigned int i;
+	int ret;
+
+	iomem = devm_of_iomap(dev, np, 0, &iomem_size);
+	if (IS_ERR(iomem))
+		return dev_err_probe(dev, PTR_ERR(iomem),
+				     "%pOFP: Failed to map memory\n", np);
+
+	ret = goog_mba_parse_conv(mba, np, iomem_size, &conv);
+	if (ret)
+		return ret;
+
+	num_chans = goog_mba_num_chans(&conv);
+	goog_mbox = devm_kzalloc(dev, struct_size(goog_mbox, chans, num_chans), GFP_KERNEL);
+	if (!goog_mbox)
+		return -ENOMEM;
+
+	goog_mbox->num_chans = num_chans;
+	goog_mbox->mba = mba;
+	goog_mbox->iomem = iomem;
+	goog_mbox->conv = conv;
+	goog_mbox->desc = &goog_mba_modes[conv.mode];
+
+	goog_mbox->name = devm_kasprintf(dev, GFP_KERNEL, "%s:%pOFP", dev_name(dev), np);
+	if (!goog_mbox->name)
+		return -ENOMEM;
+
+	ret = goog_mbox->desc->setup(goog_mbox);
+	if (ret)
+		return ret;
+
+	mbox = &goog_mbox->mbox;
+	mbox->fwnode = of_fwnode_handle(np);
+	mbox->dev = dev;
+	mbox->ops = goog_mbox->desc->ops;
+	mbox->chans = goog_mbox->chans;
+	mbox->num_chans = num_chans;
+	mbox->txdone_irq = true;
+
+	for (i = 0; i < num_chans; i++)
+		goog_mbox->chans[i].con_priv = goog_mbox;
+
+	/*
+	 * Start with all interrupts disabled and any stale ACK interrupt
+	 * cleared. Do not clear MSG_INT so RX messages posted by the remote
+	 * before probe are not lost.
+	 */
+	writel(0x0, goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
+	writel(GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
+	       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
+
+	goog_mbox->irq = of_irq_get(np, 0);
+	if (goog_mbox->irq <= 0) {
+		if (goog_mbox->irq == 0)
+			goog_mbox->irq = -EINVAL;
+		return dev_err_probe(dev, goog_mbox->irq, "%pOFP: Failed to get IRQ\n", np);
+	}
+	ret = devm_request_irq(dev, goog_mbox->irq, goog_mbox->desc->isr,
+			       IRQF_NO_SUSPEND | IRQF_NO_AUTOEN,
+			       goog_mbox->name, goog_mbox);
+	if (ret)
+		return ret;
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
+	mba->global_iomem = devm_platform_get_and_ioremap_resource(pdev, 0, &global_res);
+	if (IS_ERR(mba->global_iomem))
+		return PTR_ERR(mba->global_iomem);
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
index 000000000000..f3863b940cc1
--- /dev/null
+++ b/include/linux/mailbox/goog-mba-message.h
@@ -0,0 +1,104 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Google MailBox Array (MBA) Mailbox Message
+ *
+ * Copyright 2025-2026 Google LLC
+ *
+ * A goog-mba controller exposes individual mailboxes from a Google MailBox
+ * Array (MBA) IP block. Each mailbox sub-node in Device Tree uses
+ * #mbox-cells = <0> and operates in one of three modes depending on its DT
+ * properties:
+ *
+ * 1. Non-queued ("simple") mode (default, optionally with
+ *    google,rx-payload-words):
+ *    Exposes a single mailbox channel supporting variable-size TX payloads up
+ *    to the hardware buffer size (or NULL / 0-word payloads for doorbell-only
+ *    signals), fixed-size RX payloads (0 words for doorbell-only), or
+ *    half-duplex TX/RX. Only one TX message can be in flight at a time.
+ *
+ * 2. Queued RX mode (google,rx-queue-payload-words):
+ *    Exposes a single receive-only channel backed by a hardware circular queue
+ *    of fixed-size slots. TX is not supported (send_data() returns
+ *    -EOPNOTSUPP; see "Refused messages" below). Incoming messages are
+ *    delivered via rx_callback().
+ *
+ * 3. Queued TX mode (google,tx-queue-payload-words):
+ *    Exposes one virtual channel per hardware queue slot while still using
+ *    #mbox-cells = <0>. Clients request channels repeatedly with
+ *    mbox_request_channel() until -EBUSY to claim the full queue depth and
+ *    keep multiple TX messages in flight concurrently. Every TX message must
+ *    have payload_words equal to google,tx-queue-payload-words. Because the
+ *    hardware only reports the count of unacknowledged messages, the remote
+ *    processor must consume and acknowledge queued TX messages in FIFO order;
+ *    the controller completes the oldest virtual channels in submission order.
+ *    A special initialization handshake message (init = true) may be sent to
+ *    reset the queue index to 0 when no other TX messages are in flight.
+ *
+ * Refused messages: a message the driver cannot accept (TX on an RX queue,
+ * init misuse, wrong payload size, or missing payload) is a client bug. The
+ * refusal is not reported through mbox_send_message() or tx_done(): the
+ * mailbox core keeps the message queued on the channel (timing out with
+ * -ETIME on blocking sends) and may still transmit it on a later retry.
+ */
+
+#ifndef _LINUX_MAILBOX_GOOG_MBA_MESSAGE_H_
+#define _LINUX_MAILBOX_GOOG_MBA_MESSAGE_H_
+
+#include <linux/types.h>
+
+/**
+ * struct goog_mba_tx_msg - Transmit message passed to mbox_send_message()
+ * @payload: The contents of the message to send.
+ * @payload_words: The number of 32-bit words in the payload.
+ * @init: Send as a queue initialization message. For a TX queue mailbox, the
+ *	  driver writes the message at the start of the queue (index 0) and
+ *	  leaves the queue index at 0 afterward so the next regular message
+ *	  also starts at index 0. Callers must ensure no other TX messages are
+ *	  in flight when sending an init message and must wait for its TX
+ *	  completion before sending regular messages; violating either ordering
+ *	  requirement triggers a one-time kernel warning and returns -EBUSY
+ *	  from send_data(). Setting @init on a non-queued mailbox is rejected
+ *	  by send_data() with -EINVAL. See "Refused messages" in the file
+ *	  overview.
+ *
+ * Passed as the @mssg pointer to mbox_send_message() for a goog-mba mailbox.
+ * Clients sending a 0-word doorbell-only message on a non-queued mailbox may
+ * pass NULL instead.
+ *
+ * Lifetime: Both this struct and its @payload buffer must remain valid until
+ * the mailbox core completes the transmission (i.e. until tx_done() is called
+ * or a blocking mbox_send_message() returns), because the mailbox core may
+ * queue the pointer and defer invoking send_data().
+ */
+struct goog_mba_tx_msg {
+	const u32 *payload;
+	u16 payload_words;
+	bool init;
+};
+
+/**
+ * struct goog_mba_rx_msg - Receive message passed to client rx_callback()
+ * @payload: The contents of the message received (NULL when @payload_words is
+ *	     0).
+ * @payload_words: The number of 32-bit words in the payload.
+ * @reset_queue: Reset the RX queue index to 0 after this message. Initialized
+ *		 to false by the mailbox driver before invoking rx_callback().
+ *		 For an RX queue mailbox, the client may set this to true if
+ *		 the received message indicates that the remote side reset its
+ *		 queue without advancing its queue index, telling the driver to
+ *		 reset its RX index to 0 instead of advancing it.
+ *
+ * Passed as the @mssg pointer to the client's rx_callback() when a message
+ * is received on a goog-mba mailbox.
+ *
+ * Lifetime and context: Both this struct and its @payload buffer are only
+ * valid for the duration of rx_callback(), which runs in atomic (hard-IRQ)
+ * context. Clients that need the message data after returning must copy it.
+ */
+struct goog_mba_rx_msg {
+	const u32 *payload;
+	u16 payload_words;
+	bool reset_queue;
+};
+
+#endif /* _LINUX_MAILBOX_GOOG_MBA_MESSAGE_H_ */
-- 
2.56.1.987.g2ec0ab4260-goog

