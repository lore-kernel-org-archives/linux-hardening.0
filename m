Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060236;
	b=wlIncvB+toW/rgF8LIPN9oczlFFAPDn4M2NcoWFCa12JAWGzSZcL3ihxuqZZ2nx0DI7K
	 QpfJ6K0KY47/6X+DEvSxSrS/GA3WOAaQcsKoEjz1cGuJVJv5qpQ1xyDzfFFpOCmY8OejP
	 8VTRDg2qqr1GB/eSSpa6efX38gYi6GWVJWgzC6jn/fvfHSxWAxmsf8lj8yfoekxu+VNN5
	 hImKuS1C4I4vMXe5swhmOCFr1faBwdu8iJdWD4DUj9KiqvTYzgWBOhpTAICoLrrgetkc6
	 QjPgUyHpKdtepdqEjqKArX1Nk9WiePcADbmZPq5BrZIRjzhvGyW2IA2y4730kK+gOTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iT2cixt9ar/TW761L9/3hNMeLnMTXrMlgIbubYwzogk=;
	b=APSKEA0UadfiovZXSnTxl77IpOu5Wgv9NMTnVg+A7JP1DwR4lkVY9axyH/E/fj/fwWjN
	 rbrKc+0YsPc4NmACf0J41CoR2ogtEto0ygGl9DDz6er6QXCnDHIM7mGcx159Yu32QBrIq
	 UJzPOBhFEhRLYlZoR0tRreqGFYfIqs4d639oC7iu+408Ud8A1dqjLrd5udNd8dQSRPgBX
	 i2hmPJdKkgoELR1oxcOzTRH4T8Ph5/XdQHDPGTvagaPnWkIviV55DBnU1TUvSiaujipSq
	 tPlDGsyWmiHFm8O88A2VOz2jt6YsrTDTtyKg0LGrqO+N5vHzQ+27RF+yplPOGm0yZpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=bYzyKm1o;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C05606A333
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 21:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C05606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=bYzyKm1o
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1067701f8f.2
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 13:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798060233; x=1798665033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iT2cixt9ar/TW761L9/3hNMeLnMTXrMlgIbubYwzogk=;
        b=bYzyKm1olnOZO89DKf2ONooJTMH+hXLJPKSAnwA+kR02ya8qH02yJHLg6D//7olHXx
         u90EPc52DPbYKQ1915+dW6UH2owZ44CTNik7NPFeACYJQEXrEmudnplbiiksb5z5/J9S
         edgWACiggTkATpcuc3Y29T+MiIdngZRkbkWpUjXedBCt6ztfKc6qt0fmyxIILR21fPoT
         cmeOJR7DnNAtFi/qEZOYaBN8AFqorY1SpoaBxjMsi+oavDjK9MJFBtrxAhKyF3UnHjnm
         0ZlFJlEM8mSn3e5ktfBGgEtcrGJ63pP6CZ5EfJvomE0yCNV1Ex7JuDm8MWrwCHHTGOni
         +4tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060233; x=1798665033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iT2cixt9ar/TW761L9/3hNMeLnMTXrMlgIbubYwzogk=;
        b=CKdtvop0SmteteWchG/5/RBdTl0+ST+HEhzcxIOOu39498Dh+C5E7MbIQf1RjwJBGI
         2lSxjRnZhDv5qM+0rwDEAlMa5y2EvUWk3itpaURE4yKs0Mp959b9FKa+ge/IKIVN+kkg
         5Uj+xD2IoE2MOOg58ij0YopUpSyicKnZ7yBap1bmnqCgwei1hfTAgdOho55i3Y3IjNR+
         CPRmCHuNaP0g/LEqwUuefxvXk17EsbzUadJwLHPYuAhVExKT8iCjcQhoVMmclwudJrt+
         1yXGysuCmw1Vc9syDeah1Bx4JzNvWqLYOvOcVu3Yvqbjz0EZsu2S0Di4dia2snA+G7ta
         1++w==
X-Forwarded-Encrypted: i=1; AL+hErFM04zOMPY6Q6Yr2t3WMVWiG5G7Hcs92eRquHU5EO9oqXllid/esGoWbluPV+bglM/ArsEql4b+7lFsxffhMRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH50Hh66+7CGaw1xQOZ4+MJP8N5qT4+B+eyc/oTv9CxVqsGlucW
	OpthXY//Ya+bfWhS8fd6895wcuCtCiLxePhCN5NPMzcsZiBxLlSa6QpWA0eLsAT/pnA=
X-Gm-Gg: AZFdTZetTCbXUOsgA56ym4hjTbkKjN9TO8Et2ux9Z3zxISgMBh5rG9hi5wOKmI13/AQ
	Lh6ydax5LGRFKtsPZW/b8AvMXKzuk2IhPCeEN+vRiGyX3gERHRo1wXGqvbfI2MXR8SC2SrP690v
	OU+3WwwBKOb8XmZzxR6C7gsetCoFw5jA27bbOD7HuUE61L10fyhqYuZvflf9CyOZiX7g2+Lx6Cx
	Rm1raW09iOafTYnCqt9Wxt6fEDL6Fqu6qPG8c7MTxR2AOYLhW1FMiuV+8jM0OTpvfklTt7xw5WC
	GRcg8ShSdrJ8zor0p7BYyMPug6ZlLavpvQiYq/qD10gFGjpWMZqVmPE8MBj1g6g6Pn9UNUEgdlD
	2OweW4SYeD2HTKVJ5BnXTb52b9233GuB/CH6X0fidIiNzAetogqZ6KKaawNHFaEhsl9htk0L0+2
	cNLITswWztDVsSbSpLmZqr0n6dAP4uIAkXXq/T+WEYwD9JPmRBS32cuXTKvcUVMXlHbcU/jUGcG
	tchI9LqPfyp81QtfZzz+TGQ5jVRCL8XoTGcVpzftrQkXnCHs+FH7daN/3zQXr6iiYLfaVpSnwbS
	PFPGGMVndAMarhJJfR+e/eOgsJFC7l2fLGvlZQR0uc1/nt9zIAoFSS+q+IckGNUuen3rXmvwRI+
	GHA75v+8HfYsI8I20R6c=
X-Received: by 2002:adf:e00f:0:10b0:4ef:dba9:fb42 with SMTP id ffacd0b85a97d-4effe7bc629mr9589927f8f.34.1798060233632;
        Wed, 23 Dec 2026 13:10:33 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([82.79.79.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1601375f8f.5.2026.12.23.13.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:10:33 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: mkl@pengutronix.de,
	mailhol@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	kees@kernel.org,
	gustavoars@kernel.org,
	p.zabel@pengutronix.de,
	biju.das.au@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	tu.nguyen.xg@renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-can@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 0/4] can: rcar_canfd: Add runtime PM support
Date: Wed, 23 Dec 2026 23:10:24 +0200
Message-ID: <20261223211028.286504-1-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Hi,

This series implements runtime PM support for the rcar_canfd driver by
moving the control of the clocks, resets, and IP state into the runtime
PM callbacks.

Patch 1/4 is a prerequisite fix. Patches 2-3/4 are preparatory patches.

Please provide your feedback.

Series is built on top of [1].

Thank you,
Claudiu 

[1] https://lore.kernel.org/all/cover.1795703576.git.geert+renesas@glider.be/

Claudiu Beznea (4):
  can: rcar_canfd: Handle close after a failed resume
  can: rcar_canfd: Enable interrupts only while the controller is in use
  can: rcar_canfd: Keep resuming the remaining channels on failure
  can: rcar_canfd: Add runtime PM support

 drivers/net/can/rcar/rcar_canfd.c | 243 +++++++++++++++++++-----------
 1 file changed, 154 insertions(+), 89 deletions(-)

-- 
2.43.0

