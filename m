Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403861;
	b=rjyBafFQ49fy0Je5Wv1dvGce5+Qu4EVNhaFG/8y3IoTDTay+shYNMWgVngyG4dyVejSL
	 kNURAobRzW8n9U6AL5lE9n8H2DIxSWRRpgBt4qrqdkI2WcR5YiON1c27zaBkCmbPzof3y
	 ZbZoMkvkoi5D8oAbQTIAPhCFjq3wpEgw/z8HDDxFEtjOfzWxVh0F4CzWvQoQ0mo0HGo8t
	 9LIfbiK8t7myW/+9sc7D9dlLYPVnj/eLHjk30C+UBUPV/krwZpcdrNIuLAyr3BCmtboby
	 1uNevez7hOzvYeyj4GqrZI3ZM/TtUJ1PhYIU1Bd6UoQV+TZImoNzbQI55mcBZwzno7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ACcvkhBFOHyfUTvZmcpDbKTXGB4jolTAKfcFf58NT0U=;
	b=PCx/O3aUz4F/9KeCjoJH3vw9g2QaPzDLyRJSI2OVBBnOlo+jFRqUbyC9qx5LgDLe67+n
	 V2hVjq7ueL1caAlkySQkS53cJeDIRkobgxPAtTO9v0X82RrMVJnuPSQtapXZc0LD/4iJU
	 N0I4ocy8TpWY9SZPSPlmSmLS/zK2+FK1g+76H140XMgpu1bAZ3Nf1LcCaKgdnm8hN9nFy
	 GOMI1zaPiw9Gz83ygLQM3NDpJy+jd+9x5tnPVoHqLnXUzkZIRjZT9v96KI6LJc6FIS6JV
	 9mUmyyTEly0ZPwdRithtH6tSaIDBo5rjgfsssFC+ShEeGNZ/c2KS9F5wi4k4fptSZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvlM5FmX;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F89606A321
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 06:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F89606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvlM5FmX
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f020d0169eso10263145ad.0
        for <linux-hardening@vger.kernel.org>; Tue, 15 Dec 2026 22:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403861; x=1798008661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ACcvkhBFOHyfUTvZmcpDbKTXGB4jolTAKfcFf58NT0U=;
        b=SvlM5FmXV3ho9fHh5at0LUArsqCvSRZJnXW6Z8W8uGsc3ruNBptkA56qm7Vd3SOIoc
         PzmXfr3MV4e+12IK4YF8t814XAorUvJ1oFJU73h/RtJnSyj3L4FDMCmqX939WlvbWfjw
         AWSz439D2/AaN4W6Hha+Fj4V3qt9/0rI7EO07NXuGGCXlBSPHOTdIn5vxsjhLaHHOOyc
         uWa41YGYpZCs1qB+rLFQp8F0UabrUorRrbrArRpT/REBKcL/l+c3SiQ24Se3N+C9gtCk
         pH8zwIdVLe4tDfoWZKGdAvub479w+BukKeVXAe8lTDF1qh36k0N80DUwWVgA/kHcndTX
         XA8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403861; x=1798008661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ACcvkhBFOHyfUTvZmcpDbKTXGB4jolTAKfcFf58NT0U=;
        b=zAfiXEeraFf2WRRoBpgqiqw/CVubqKaF9eaETsEmPC5K8QcC1wfvukVKItLIGQ54u7
         ts/an5lwPyW+14Syp9sB/Wuxq4Z76+NzDnqHyJoHxqP3Lct8qKqx/YHDOec4ptzKZXe1
         XWANHYcHOsRZez3kablgQNcFFiM06L8lVaCu5cLSxpZmSN8EcwGbPdyTUZcCzkZ64SQg
         ylO0NpXSEBpCx1GECwae2zpS4enIF1gvEX8XskOy+HZ+aQkFBF9xFJuONa3jbQDVABXP
         hYMKt+jzWHf4ET1d3qsWw1KYFdkLFJjg4U+tlw/zBzajRcHegNN1YC0hBSmeJrwXyqDq
         2tVQ==
X-Forwarded-Encrypted: i=1; AL+hErF/DnDoa6tuQ6phSf9iiJg1djGbd1/F/2ynvA+JgzWarM9/pnN9amrkGZPzmdKTeWflf2Fy3hFB7XX0aeU7KqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwne1j3zl2SE7X3nhayrlst/fgO3P1mgqwazF4h2FedYTGJxaR
	S9nAu44M7ECePV+ePi2GuD15bcxSuujT9+opA6clJgUpZH3+1SnUWnio
X-Gm-Gg: AZFdTZcHbo35JPDBIllSmW3J/Oxs+jpGfZne47PymbWOARR8oL6sg5Dkx3d6hkxH2md
	kgh+V5KqJ+iESM/Wd2+ATTX6gtu/D1cF6b3FmI/l4k84X0NKpbVv7ZGRbYy/nGV6cPok3p9aHy1
	QcXfAEhUrKp+wqSNBic5fP60wo+y2PwdGAM47wfMbcturqf105LsThJ+W/Tmzq29ttglLmIXzPn
	BYUZsMuTFse47Y4GmlKn2oH6m87slWD5rmMlUqMCjnJ1RGXOG4z/YTAd69m2SBYly5w+XYwcDZc
	KMbbrZyRD/82QNwTrN3tOGg5vIC8/PT9AqrcGlomYGE9uemV/GrBbNQH7leDDufStrhSVBulyHD
	gpgTU6hKTnl0Fc28sGW1vfMGukNy6qz9dkvVSaapgLov4CJ3IwtLG0sQrZh9QWLEQl6J6bnY0CE
	6ZhIeknyuTCNAyqnMPopTqLNIzpBglFK2d3V0CAeGdn0fD5zR3q86MgEfT8GZBEiZJtkjQrP3uf
	ASeYKRmJQDfiON7/TRNtySnJnI15/9waDYdAEs6C0BDZGIXbLPbm4lpNgCpPtYvkzcs6vCJsnkq
	onG7W40ogql6htmhV2i17jO8Uv+NDoMqIASUoLzs8xtpWWHcR864TywJstosH+SddgdEiIBjvn0
	xDjIJFmDi76H+JiGCLXzO8t3LXhuUsGdJ7nle
X-Received: by 2002:a17:903:184b:b0:2f0:a8b5:4330 with SMTP id d9443c01a7336-2f5212d3cbcmr12787825ad.18.1797403860469;
        Tue, 15 Dec 2026 22:51:00 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm33339885ad.45.2026.12.15.22.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:51:00 -0800 (PST)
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
	linux-hardening@vger.kernel.org,
	Markus.Elfring@web.de
Cc: Shan-Chun Hung <shanchun1218@gmail.com>
Subject: [PATCH v6 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Wed, 16 Dec 2026 14:50:47 +0800
Message-Id: <20261216065049.2006988-1-shanchun1218@gmail.com>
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

Tested on the MA35D1 SOM board with Linux v7.4-rc7:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

Changes in v6:
 - Address comments from Frank Li:
   - Allocate one dma_pool entry per hardware SG entry, linked by the
     next pointer, instead of a fixed-size block per descriptor.
 - Address comments from Markus Elfring:
   - Use guard() in the interrupt handler.
   - Use enums for the global register offsets.
 - binding: put clocks before interrupts in the example.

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
   - Disable the hardware and kill the tasklets after unregistering the
     DMA device.
   - Disable the channel when a cyclic transfer is aborted.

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
 drivers/dma/ma35d1-pdma.c                     | 659 ++++++++++++++++++
 4 files changed, 743 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1

