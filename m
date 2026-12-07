Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681969;
	b=NtJUM3YU2NS2EcyTWa8CYtjf7sPA3zDaMeTIUgQmmrCEVDbjwGZkRQQk5DAKa63Va9Al
	 1OIpCpanm7bMpQ6eT+LiTL2NcDg5HLafwGMUJFLCll7hfvJv0/82xzkzHjv+MUx4W81hA
	 OflLAqdo9tiNlYWmVsyx203usyLdNrDePLzXrn6KK3BEVvr0K5bvuSwdITRtvGqMP9unu
	 HG1d/Tq9yYEx/GY0eCM2SzYfRQyi+geGwcmGoFblj/qMpsE5qwBrHzuK0pLdFHeEQ8E2z
	 ypIaQ1ugI1BNnHAqqpOvg913t5PGx2IkonD8iTNeybkb2bux+stYUs1HK9yBZ5zXucQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QveBbS92LU68mQa6yhZ7rSP9oEn8QN77VaCiFRguxUE=;
	b=lyYuxZ3/1SwCh6fLjlgv0MbtO9yOL613/Al2KpSAXNJgSTJqEXDrYipr8NJSbpfB4RAI
	 uXf/9FpakkDghNaKszq+0CCUo+LpItXdgl/HyMfnOGXj3CSlPIlP4IyBAYdyPybGvtXWo
	 U2Wefx6H2GfSYgYWfwR2V3ND+064i/qIdbiQAghu5Z3DrZY3sF1s7ibgEvlQTdirw2auk
	 PkiKALqajzZSepRtDptkAg67nQaIWI+SZQe0NIoIFY+Q2ic2MYuBdFhSObO2KR2Ej/jL+
	 PeMp+iofoqFRen1Pgh3lLBY/xsZiPRwj3Xf0btCNH/LvIexlvalf2rRPT+Y3klk7HrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kSq5cJ+f;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAE0606A31D
	for <linux-hardening@vger.kernel.org>; Mon,  7 Dec 2026 22:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFAE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kSq5cJ+f
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso375540eec.1
        for <linux-hardening@vger.kernel.org>; Mon, 07 Dec 2026 14:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796681968; x=1797286768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QveBbS92LU68mQa6yhZ7rSP9oEn8QN77VaCiFRguxUE=;
        b=kSq5cJ+fLdzUVYWjyawzUQVVnn+nXjRyT8I8qnrjBO3guyJAovBKvF0UbBgDAUTEsX
         OObI5cogu4wXbwa3MYXkc3nfPRT5qqYHOiibECj7IDE14FTovAMcbdyYGuVphvMb0cYA
         UJGYtW/drEW1SYT2OWfUTDEsN4AFv5fmEuXiA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681968; x=1797286768;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QveBbS92LU68mQa6yhZ7rSP9oEn8QN77VaCiFRguxUE=;
        b=Qfx8HlSn+UFNZ5MweBRyYhFnlDwybS/6F8+iUIzjXZ2d/AJLlVPfYi0k8+1Z93FOma
         4RD5iS7l8je3eF5KOc0cF630UUcNvD0XA3Amu42cxag1zJRAh42yOhusHW8i3+uwJOHS
         ixa8lKPu8kYTpgcXPZa7lIiCeino34BKrsT96d4Nf9B4z/+h5KJJCUehnjgUtr+g4Lcn
         cHRLLPKVfkOw8Xep7TlNkyHf3C70xuqSbS08VFb79fWurxX994MK9HzNdePq5E6gFteu
         NEFZwo02ccaSNmWo6+JR5RlVlymX1UDsot2onPHImfuoPeSVF4TBeGpL0S+BaFjylkrb
         YkOQ==
X-Forwarded-Encrypted: i=1; AL+hErHIbCPY+fz0CdbcuvGCyi/dih6tMNate5mNihjLWeoreijhhlRg2MHCZAkMIaps5mfF2pE25dRIPfeWkl9+rbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuttGStiX4+PIh7tZHcfaujl13ClwAx5KcNufTmcdGbfmkm9I6
	LSTeiwjLCOT3t4e/xnnY27v9tLXiSMIndNwBnMzZVilFD51rpWQMYp+BmWRqsIE28g==
X-Gm-Gg: AZFdTZdopen4u6Ol5uEpF3KKFZq6YfTUSX9lNHMjsyGnudkS5Rf8YHU3UWj+Q+0gD3O
	HHW9Q66fVipfChg/eloR/q4iwR5A4TL+R0jU+aVyaP6RteOVoCnkUlxMk/vWGU+QAC3H7ZLu+wD
	PzbXODBv1sN2CshEiYVBizPg04f7pzMJJb98UbeTJjaktwtuz5B2qx1aySmAjZ7mKVpemS9ntP+
	hhw/X/vdbaFvueFzzDmRFWT1h2P2ov9a6vYWLtgQWfBIR6PTHgja/U6t+xCMqPPNoMn3r/+GlUg
	QnnBr4JoIjiaaUmZn8WXKsZeDnE2cqztwqkfTtNsXSLODt32D694FzBHIGOjwAhbWrgzvLuiMeG
	QGEsN/d8chvfzJUPt3+vxnYnvAoIjn/6EBzK1HzfcYhBNANWxQ404J8/7abWrLeti9s71qgpDc8
	EAVF5w1xq49DvDs/Ykv5n3MBPMfUi/CoGsYDotxxL5tJf4n8T4q5/nK+uSL70WRxYzps41PzZLH
	BfYukGWecdWKuQRDeJGZjyLdvkxR7PhE1dTM1H5R3/iXKhf2TPW1WfQudyc6l89/S6y/S8TA6Pn
	G/hDTRS1HdV46BuGdGmmLYw+CsQWK3Z1MMTEx+j5g2LEjiPHIhgOarlGl5d2gD2B3t/9CXBQkqw
	5B39St9WhYGPytlI=
X-Received: by 2002:a05:7300:d20b:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389abe1baf3mr788847eec.13.1796681967740;
        Mon, 07 Dec 2026 14:19:27 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:f608:afbc:4202:95da])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm49736897eec.3.2026.12.07.14.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:19:26 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the goog-mba driver
Date: Mon,  7 Dec 2026 14:17:55 -0800
Message-ID: <20261207221902.1761867-1-dianders@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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


The goal of this series is to land support for the goog-mba (MailBox
Array) IP block that's present in Pixel 10 phones.

As can be seen in the device-tree bindings for the goog-mba IP block,
the mailbox IP block in Pixel 10 phones is fairly sophisticated.
Notably:
* It has hardware features that support queuing, meaning that more
  than one mailbox message can be pending at a time.
* The "channels" in a given mailbox array aren't homogeneous. Each
  "channel" in the mailbox array can have a different amount of memory
  for messages. Really, the "channels" in a mailbox are considered to
  be full single-channel mailboxes and a grouping of mailboxes is
  considered a "mailbox array" (hence the IP block being named "mba").

In order to cleanly support `goog-mba`, improvements are made to the
mailbox core to allow `#mbox-cells = <0>` without a custom xlate and
to allow mailbox drivers that have more than one sub-node (`fwnode`).
For TX queue mode, as suggested in v1 review, `goog-mba` exposes each
hardware queue slot as a virtual mailbox channel rather than adding
queueing support to the mailbox core.

This is a fairly big rewrite from the downstream MBA driver shipping
on Pixel 10 phones, which jumped through some awkward hoops because of
the way it got queuing to work. It has been tested on a Pixel 10 Pro
XL (Mustang) together with work-in-progress Laguna CPM, pinctrl, PCIe,
and RTC drivers.

Links to previous versions:
v1: https://lore.kernel.org/r/20260714222338.2965707-1-dianders@chromium.org/
v2: https://lore.kernel.org/r/20261023235408.3063350-1-dianders@chromium.org/

Changes in v3:
- Update #mbox-cells = <0> patch desc (Jassi)
- Add comment to fw_mbox_index_xlate (Jassi)
- Use core.yaml# instead of base.yaml# for $schema (Sashiko).
- Use 4-space indentation in the example DTS (Sashiko).
- Require both Host and Global reg entries for google,lga-mailbox-array
  and drop "(if they exist)" / "(not present on newer IP blocks)"
  wording (Krzysztof).
- Document the 0x1000-byte stride between mailbox sub-nodes and how
  each offset maps to its index in the global registers (Jassi).
- Expand the example to show a mailbox array with sparse slots and
  mixed queued, non-queued, and doorbell-only mailboxes (Krzysztof).
- Enforce that google,mba-queue-mode requires exactly one of non-zero
  google,rx-payload-words or google,tx-payload-words, and set minimum: 1
  for google,tx-payload-words.
- Move the binding's MAINTAINERS entry into this patch.
- Fix typos in queued RX/TX descriptions ("fixed-size" and
  "fixed-sized payload" -> "fixed-size payload").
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
- Rename binding file to google,lga-mailbox-array.yaml.
- Drop generic "google,mailbox-array" fallback compatible.
- Add "google,tx-payload-words" property for queue-mode TX message size.
- Remove unused labels in DT example.
- Drop "dt-bindings: mailbox: Don't require #mbox-cells to be 1"
  (handled by deleting old mailbox.txt and updating dt-schema).
- Drop "mailbox: Simplify circular queue math with mod arithmetic" and
  "mailbox: Add support for mailbox controllers that can queue".
- Expose a mailbox channel per TX queue slot instead of adding
  `has_queue` to the mailbox core.
- For queue mode, read `google,tx-payload-words` from DT instead of
  detecting TX payload size on the first transfer.
- Match "google,lga-mailbox-array" instead of "google,mailbox-array".
- Move MAINTAINERS entries under GOOGLE TENSOR SoC SUPPORT.
- Use guard(spinlock_irqsave) and scoped_guard(spinlock).

Douglas Anderson (4):
  mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
  mailbox: Find a matching mailbox by fwnode rather than device
  dt-bindings: mailbox: goog-mba: Add goog-mba mailbox bindings
  mailbox: goog-mba: Introduce the goog-mba mailbox driver

 .../mailbox/google,lga-mailbox-array.yaml     | 269 ++++++
 MAINTAINERS                                   |   3 +
 drivers/mailbox/Kconfig                       |  11 +
 drivers/mailbox/Makefile                      |   2 +
 drivers/mailbox/goog-mba-priv.h               | 171 ++++
 drivers/mailbox/goog-mba-trace.h              | 187 ++++
 drivers/mailbox/goog-mba.c                    | 796 ++++++++++++++++++
 drivers/mailbox/mailbox.c                     |  20 +-
 include/linux/mailbox/goog-mba-message.h      |  65 ++
 include/linux/mailbox_controller.h            |   4 +
 10 files changed, 1526 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 create mode 100644 drivers/mailbox/goog-mba-priv.h
 create mode 100644 drivers/mailbox/goog-mba-trace.h
 create mode 100644 drivers/mailbox/goog-mba.c
 create mode 100644 include/linux/mailbox/goog-mba-message.h

-- 
2.56.1.987.g2ec0ab4260-goog

