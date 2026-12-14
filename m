Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229394;
	b=RU/NRaKTSkpZGrO2gxzEdklVBU47WFq0f4QbJJAoH6v48YgmPGEUCBGiysbIZvUXGKgt
	 kQj4aMR8cXo/2sMBIZwvmm1lE0FaYJNaGS980jKf0/SpaCutFdMaFf0gMLJBbctqoBtxB
	 DmDJbP6phydz+9exOPIVhk8eacUrmUcbdQ8nmFHuzLrGWqSE/2jZoNTFUEYmLQre3Tuc1
	 ysXU0cgRDM3pOtNecqlwj9kgR6GrtKlQ/PuwE+lscOzyXBT797QyGuzFszjIUJKzJiZgy
	 T8+7eLwMCi8A8L/ESzLHkdemE+4LnuqMi2j+SRUkMnsJ+m3yIMuUaKPMeNt/vISmY6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j7Buuq5ip2mUhRxesbuLlyBAAtbv+1p9SRxHRw17ckQ=;
	b=CYWzYoinkEIH8/9r8mWu1goUgkKUHpfbAL1Yy2urk+LB1KWMxPd0GnIJsin+hlAPYyW0
	 aGpjF44dPcRxK/I7+XQduomlt8O1oECXOzz+Ts/Do93WZhSpqSIPooGa1vY6q2xO6MHOQ
	 MTGfhPrX/KXkjiGnltf9pO9Q6VYcfB4MroJ52hb8qv+Qzo+2rdKPbZrpC5Nm6Wu8yfLiV
	 vj+w2+zHcTY96WESO9A+eR7xCxxVSPABqA5V2zgnUvnW6T7yV+/DstZMbIawGpaZUHfH2
	 5FTyqL5D8JyT0MORvyLjH1RfldMdBAsxJVPlfJfhPRzTNk4Mm5KlsS1MUpZz5Of2rHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdLZV+eL;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7706606A32C
	for <linux-hardening@vger.kernel.org>; Mon, 14 Dec 2026 06:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7706606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdLZV+eL
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f066274caeso18718595ad.2
        for <linux-hardening@vger.kernel.org>; Sun, 13 Dec 2026 22:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229393; x=1797834193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7Buuq5ip2mUhRxesbuLlyBAAtbv+1p9SRxHRw17ckQ=;
        b=IdLZV+eLxRM06EDPUwNuHqQR8Y822W6bJMGRfIAJdou7s5TBk97FFg5o9mG8pAhiIk
         EaGEoy4dp6BvWypQ7lQXcehX2kReu4zdE1uQOz78J6Ifewc68ZzRtysCPPCdOIm/aMSa
         DrnndcISDLics2ayxIIKQvhmhDVXhgb5ic4hZEzDNRKzGZWwSQcdE3MMBZGPSwpdQBNL
         SfbnVp7/b8jYEdXcXicWCNig+PpaEOOPGmgwoGJ4cVhVuAzI9i0ynN7MwdhtB4BCYxRH
         y4g2448K+fr5RnUyH7SAosrGiO6hwgu4pAwn25R9REKOpERaHh+doN1FbLnF+eKAiVhG
         swoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229393; x=1797834193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7Buuq5ip2mUhRxesbuLlyBAAtbv+1p9SRxHRw17ckQ=;
        b=AigBW7bCTyn+5PWLOcDjJ2NKFqnRqgAX8uM0ZP5g/WT/ABUduomLOmeD3bbxIeINv1
         rduEE/zP1FBIOVKw7RasBKO+ZjXlLHO7B+zMg3dPyYfNhcmoEYwdXkmef9PZ6OB01YB4
         hKeYgaJ7Oyi/8f8cX9s0jt20/6HdmWnz7GZ/n+f/3DZkvB+e2c/IHeK5lvpQZdvQxMwS
         01T7uQ/ZXXGpLHbEYa6jhLAvVppfKidgm2aTpG+UJUZwsgNN8CX7vtujwLDq+XVUqR6C
         ewl+Z6g1i/bAk4UguJmsaDNAewHPurgAXfzEkePakqvTuiUFmOYMbu6cGUtdKuCyscQS
         +miA==
X-Forwarded-Encrypted: i=1; AL+hErFtmS3/LNjoKQnOmlH4HQUbSfartpF1tPHLFkOmPHEvdesw6OqYH493TzEutkGjLihlgU4blF9Hh8DMmvKw9X0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpgSaKx0t4MFF77Jiw9DcisGKY5m1lPD4nm2spTjpJgvvvSrtK
	8hx5O/8lXZFrJnlxHsmzzyINbeYiDmDyWS3yfHyXUrbwffcY/PvxuSk7
X-Gm-Gg: AZFdTZedUjy4R12lfvYJDl9f3U/CF5OddpxIbRL/kJo6dmB5a8gFiY/TFBlW6XM5LIs
	eYeyQfMVz2iCTQS0gPbyodJh+UJtdkgkC86/YDbGpwP7GlUa8FCZYLtmAz7XtIeFc8zrn1Qy82F
	dtjJHnSfh/flNarMzaLQPzyyUOD1TqoXEWmhM+6B79EonCNR5e5VqIhdWMm9W3YpAOrQ/F6knuv
	fDAd9RAd7/QS4i9NLtiIAcp4GMYLnBspNDVYtsQiCl19NupNZS4jVcREH8IQVjsJh4r7ql32Ptv
	mlDHcF4kW7Nvcno+BrXC/Z2qHSF2KVhMfumXmpUSgvuqjP/mN5tzbZn36CQIBRXeLn+QjLaZz7c
	5RWUFrHeziXC2cjr2PdMKTkv/BthaOTrZ+ExfS1HbkaQhrAAvC0fvXXvBOSyujBPW6Qa9NEMQf3
	Pgw5jGyMtXzxwSjvfhts9e0CJ912QVV0q9jc0oy7hSMeRCe5sKiACTagyF7lFd3DM/hLMxt78/3
	bF2+58zF0gxluREs/3KH1IjpLOJn+S+KAxLas0WRWIHOzrM9Y2Pc3walvB6MR6gqLNQu5WidF2W
	ajVnL85XlXXK3N7YchCzeCnnTCDx8poceOtViTGGXnJJJ6gNdjlYq0KIKzDej8TFqcGwETVA1Y1
	s9xMirqm7VfascLMCqTXKpm+CLuqzr1OO3rik
X-Received: by 2002:a17:902:ebcb:b0:2e9:5175:2eb with SMTP id d9443c01a7336-2f4a920d7cfmr43475495ad.1.1797229393054;
        Sun, 13 Dec 2026 22:23:13 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9586bsm32261725ad.56.2026.12.13.22.23.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:23:12 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>
Subject: [PATCH v5 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Mon, 14 Dec 2026 14:23:04 +0800
Message-Id: <20261214062306.1936887-1-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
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

This series adds the PDMA controller driver and DT binding for the
Nuvoton MA35D1 SoC.

The driver supports memory-to-memory, slave scatter-gather and cyclic
transfers.

Tested on the MA35D1 SOM board with Linux v7.4-rc6:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

Changes in v5:
 - Address comments from Frank Li and Markus Elfring:
   - Validate bus widths in device_config().
   - Use a dma_pool for the hardware descriptors.
   - Drop the length checks expected to be done by the dmaengine core.
   - Use guard(), reduce the scope of locals, and use an enum for the
     descriptor register offsets.
 - Address issues identified by Sashiko AI review:
   - Take irq_lock in issue_pending().
   - Clear PDMA_INTEN and synchronize the IRQ in terminate_all().
   - Disable the channel when a cyclic transfer is aborted.
 - binding: put clocks before interrupts in the example.

Changes in v4:
 - Address issues identified by Sashiko AI review:
   - Call vchan_synchronize() in free_chan_resources() before freeing
     descriptors.
   - Add irq_lock to serialize the interrupt handler against
     terminate_all(), avoiding a stale status completing a new
     descriptor. Rename the register lock to reg_lock.
   - Use devm actions for hardware disable and tasklet_kill in probe.

Changes in v3:
 - Use dma_alloc_coherent() for the hardware SG table instead of
   kzalloc() + dma_map_single(); defer descriptor free in terminate_all().
 - Rename ma35d1_desc_submit() to ma35d1_desc_prep_done(); prep() only
   prepares the descriptor.
 - Rewrite the IRQ handler: read and ack TDSTS/ABTSTS once, then iterate
   the set bits.
 - Address issue identified by Sashiko AI review:
   - Terminate the descriptor with vchan_terminate_vdesc() when a cyclic
     transfer is aborted, avoiding a use-after-free in vchan_complete().
 - Request the IRQ after the DMA device is registered.
 - Use devm_of_dma_controller_register() and
   dmaenginem_async_device_register(), and drop remove(); a devm action
   stops the hardware and kills the tasklets.

Changes in v2:
 - Address issues identified by Sashiko AI review:
   - Program registers on descriptor start instead of prep.
   - Fix interrupt completion handling and return IRQ_NONE when idle.
   - Set PDMA_TBINTDIS on intermediate memcpy chunks.
   - Validate scatter-gather lengths and bus width alignment.
   - Fix channel request assignment in of_xlate().
   - Safe controller teardown order in remove().
   - Drop peripheral timeout support to simplify driver.
 - binding: describe the hardware in the description, and drop
   dma-channels and the dt-bindings header.
 - Use a fixed number of 10 channels and trim the includes.

Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>

Shan-Chun Hung (2):
  dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
  dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver

 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     |  71 ++
 drivers/dma/Kconfig                           |  12 +
 drivers/dma/Makefile                          |   1 +
 drivers/dma/ma35d1-pdma.c                     | 663 ++++++++++++++++++
 4 files changed, 747 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1

