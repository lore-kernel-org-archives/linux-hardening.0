Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861031;
	b=tpN8olz1+CJ+Rb/4EaxwgZw/gi6jd7LjIvnxQqp6k27bA08w30i3Ct6pDQJssMjaosYu
	 IE8vUldGp1IfVX9Rr62QtNwzuwTkXalg+Vpk32WMmydSUYFXuhwC52Yix+rCTc7UZ2+DX
	 9C+geNPPoWfgycbHtySGecXtk1j8rk04ClFqvZupCnVh8xSnaxnBKVNK5tlFzOfcxirCS
	 Nx7ULQBjWV2fK/tBSePG4ydnJQ+LvWeQ+8o+XkpkIEOAcYai2P4/FyINH4mscQY5CUpdT
	 gUI0sf102L8eykjvbTqOiNOgj9r8E2tObr0qZB9Mkcggj6EwJqKvCxo6nkKa+nOGRbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
	b=Je2Q6yKsOnJEYyt0ZVENwROhEmoCQQz+nE3rr6QxiGFdlgoFrhjz1kgcX9Ezp7TX5n4z
	 ggsipAoAJkGzXoeiwmAhUEc51sS/OW8KMO51oQ6Fv63ciJwOEcYTVenV/OMGleLM+aDdE
	 rO/uYvgkjH1cySuGsxBxp0ewssoFGiJB2PGkCpbXlNdGMZfrXw8t77/zZDqS35htZQSHb
	 InylsID0Zk60hm5tTSPbTic6ryuXLlpdTcRA9R7CFybnXPaUjhCgPzVsP8R72I2W622M+
	 PSyDwvC/2OzcQuisNN9VlZr8MgxKvo58K0uyWy6QBmIIYPbDSt4osUTRPIPzEXgX9Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhttKJxz;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E15606A33C
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 00:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E15606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhttKJxz
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1037953b3a.0
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 16:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861030; x=1797465830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
        b=jhttKJxzW9mRH4iBMc/xp3ZIfezody00sJOFelWyojyEEuYwEroRX1G9TzB/xEbKW0
         znXaxS/vqAlzW7sQmMrp/oDODOnkwX6cNNXF4pYJLjLb1dN/nYaPuJEvRhPrElSxsQ7+
         5+stZz5Lohp2svtg8zLiTQKxd5Kz+LjOlBUS2gvTTX+4D6q2SLDPsYqIqQ4x8kmiihjO
         2Fjjtvh+DyJcinnCstGrh0YzoJ7LkksJTDWdgvmGkAOEXqukX8IpOC3WZjE7cDvA4A/N
         0fJ+RZVi2oJZ/2gZqyVrRQzWVNRsn20CraIFEdPn9HjUm+k+AEOtUmzC9HmrtusM/Wuf
         EIww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861030; x=1797465830;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
        b=PzAb/4bG7cS39X/7DTWwisOWqBegzIY7+ZKwzNRY11xsXwj0ee5d3514EI+QcaW9Kt
         XKa5av3X4c4CJ0TUmwUm2oxfuwq91Yz9BBv2fEK4PMrvMx1MbApxeLAGnX4XbA2m+XUh
         yLcjDbw5b5wVSvBm0RtHnS68NWvFSxOldd+lX47xRR6RB7yGlwSfSOEefvVUS0+ATz0m
         LZ48RyOwrut1l7Ok1OlQlUQ5LTZxMNx1q1S7Z571gexUSniOR2bEL7J/K0qz+uoNvdpd
         xtpNZGt/QXqjCaITdljPFPfjnSIszeIYKKo0tHMxBwwMKjtzQLqfKNYEW6n5CAcFSXio
         XELA==
X-Forwarded-Encrypted: i=1; AL+hErHkhJYLoy9C6+xaZ6PPFoiDUJQRLoGZflfQdJrjDmnhAtlYjAMCPvkxOUABmfqVa9dGzZm7xhAQujb7ATwkCvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk+SYZbIR9AdAgJW/HTnkl9PRf16xOhiasRTiNppuQsPcFOjcP
	C/ZW/3m1aam8a/EAsIC1F9QoiARIzD33J1NQC4Ysl5zStFXLoia4r1ux
X-Gm-Gg: AZFdTZfM9yPACB4uXwoA3j2ABZc7R1kLMCqnAVw9DI+NbCSoRW5QrZZhwtTCNcDJIVv
	2jV28MJnR/9hqpv2V6ienP3ogHIMnnVy9J5bUSUSieQ1mu8FtLDx/2Uh2ltdGtN/tVaijzXcE18
	/MiNKR1MtlYjw73fkP5F4XiI2nSDmI0swcdDYDR7OkIRF8ZCmuWRKdmukfrWBH1vyeab91hi0UQ
	oIFVBAioAR2NRs/mt1O1Htae5eJ1ivVjWw6a/hhsffIVHcm/zA1y27PxSYiAnnE377EUwso/qiO
	z4UhxUbvVyFBw4NCY10FQJEn0lBKyBUXbrpwHcZKk5ed9sLwQ1WLNPwS0+rSsincu/mu/zfu0vP
	aUn95FJjMk3SznqFfL0ElajzpEsyyitZ7rD1opT4JMqylPXLcf62SI0UWWrs4KFGC0qbqDGgCuk
	+Rih8nERUNKPQD43XcNLPiY+lA2jb+VSDvNfz+3jaCZNGsGEEsPUt49+NAfoLZVnGzVWCOe07pu
	/xM9FjekdSRaAdk8LVnukmzGOvZataTnME43nBuuKdmStBtHo2zebOg+e4DRyh1V8ONLkp1m+fy
	nAjWu4G3I4t0GreiqBbGyfWyngPyOT6mGSycvNqKrVEHSba0I1ID89M3ZV+QouXv15oz3sO5RlT
	g73Rkv9DYyjhQBa0=
X-Received: by 2002:a05:6a00:94d3:b0:89a:19ae:10e9 with SMTP id d2e1a72fcca58-8e5000a73a9mr4422483b3a.38.1796861029755;
        Wed, 09 Dec 2026 16:03:49 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm845569b3a.57.2026.12.09.16.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:03:49 -0800 (PST)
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
Subject: [PATCH v4 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Thu, 10 Dec 2026 08:03:40 +0800
Message-Id: <20261210000342.1841100-1-shanchun1218@gmail.com>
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

Tested on the MA35D1 SOM board with Linux v7.4-rc3:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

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
 drivers/dma/ma35d1-pdma.c                     | 685 ++++++++++++++++++
 4 files changed, 769 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1

