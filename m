Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343419;
	b=G286PD+e3zo5h4r4qrbR1tGHItOPchy1chXq8EF+FyTcWIZY4jZMGDBoNydhAqspVebV
	 etUG8LnvEvDqvTpxpCgGo277izeOLSq1PkjJNtJPGP7LVoNyrBYXhZwgX2kx+3upm2LNF
	 RFMPIxA9KyG4lngj9gDEGM+8JeGMknL3CQt0B7lvBeSiHlIAJswW/m7yhMuNlbqDKwgil
	 mrtl2ifNxijD2gqAmNEWKAj1Mf0fWztci6i30ut6OatorqlaUE4TD+2n1ESA2OnKDhHwI
	 KyhNMU4fh8dkJT6ZSEpyNyALVa+oiCA+jtfY6NFF6PwJ5oY1GuW2OxKrqS0EN/xDPgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343419;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=dMYXBwkdvlkbho+CCKxYMUD7CZmtgSmzrUaiOMZpkiE=;
	b=dfULWNHgYSwLH6/bBKY6hwKLGU2Jt1ShInGFGX69u+EdZTBnaR81AzbHA5TbavuQSzMm
	 giHpyvmk7Tjfm2eWXhx93miFhremyRKdHm+o7D5Qt8lVbFjR/VWNTPBPfYVMV6hAWogsR
	 bwmBn6nBDvBHSScvh+g1XXW52OsVMx/rq1FIo45nixg7d3vqn0wcTTouUaa7cWvs20Cy3
	 sovV3E9xF2hx4hE+LGnwf4M8OZvmGjkn0V+n5dPWBE+rHaEE1LnwmfkAv2nZ5UnciYr9T
	 0V2qZKWQJ1gVRQaAZk2dU9A6DHv253Hu99yL8v2TBkdstt+44PZCzLQUc1VwKMSf3Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=G9xTRM7u;
	arc=none smtp.remote-ip=91.218.175.181
Received: from mta0.migadu.com (out-181.mta0.migadu.com [91.218.175.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6963606A330
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 00:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6963606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=G9xTRM7u
X-Envelope-To: linux-hardening@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=n8fAEwU/+V0+M4oOQiC6AP5vWDMrNoYiY/0fH+eOEuY=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343416; v=1; x=1796948216;
 b=G9xTRM7uTDUn/AISk2qpP1cgSaoSPjqnnC99hB8hi8F6xQHwaLLbFdpBTeRRCHcpo0W0bZwe
 QADVyo5VGc+JPwQAoycRL8CZq8dK3E610qakPK8nlv1I8Fti5bWMQBNxoBJsPqyFMg4LVxT7WPu
 kl46MbPSLhOHM7tAn1/YsxaNYV5FCKI1GJgwDwAKGxN4lUy9ir0Z6+n2wxh0NTINLiIOLjdgLMw
 B4O7awbUgmbBiFQESFSCUx+Njjl9VD1QFh+Ixj+spnhW9bwCn7CLfE2V6W+KE3aLfomfz2YSBm7
 yo+rKKszRDjP1gkalce6D2QGOh0p6tbkxph87tuYh9fsQ==
X-Envelope-To: linux-hardening@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1b67959b15b3f755;
	Fri, 04 Dec 2026 00:16:56 +0000
X-Mizu-Trace-ID: 1b67959b15b3f755
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 01/11] clk: anlogic: Assign .num before accessing .hws
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>
X-Mailer: b4 0.15.2
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Date: Thu, 03 Dec 2026 16:15:39 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but dr1_cru_clk_register()
fills it before it sets num. With Clang 20 and 21, devm_kzalloc_flex()
leaves num at zero. CONFIG_UBSAN_BOUNDS then reports the accesses and
CONFIG_UBSAN_TRAP makes the first one trap during probe.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: c4e2f5e69ba4 ("clk: anlogic: add cru support for Anlogic DR1V90 SoC")
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/anlogic/cru_dr1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/anlogic/cru_dr1.c b/drivers/clk/anlogic/cru_dr1.c
index 478a52d5fa36c..b4ab385455e8b 100644
--- a/drivers/clk/anlogic/cru_dr1.c
+++ b/drivers/clk/anlogic/cru_dr1.c
@@ -187,6 +187,8 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
 	if (!priv)
 		return -ENOMEM;
 
+	priv->num = nr_clks;
+
 	for (i = 0; i < nr_clks; i++) {
 		const struct cru_clk *clk = &clks[i];
 
@@ -200,8 +202,6 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
 		priv->hws[i] = clk->hw;
 	}
 
-	priv->num = nr_clks;
-
 	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, priv);
 	if (ret)
 		dev_err(dev, "failed to add clock hardware provider\n");

-- 
2.56.0

