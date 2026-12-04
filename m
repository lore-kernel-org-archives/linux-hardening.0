Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343488;
	b=1I2OBjeUQstAvFhcyDoYyN09tJtMz1NGuxL18lKmHsGYXFZWn0XwKTZmUqRrzwLzdPaA
	 gyAEv4pPuH/9BspOQ+NaBdNIq3TOetxjFNZ/YacxMG+QNbiVbqRjbr6Inn3Ax3WfPRuh4
	 WSfpyCqMDhjgVdzRi+mveTXVYwdUH3vj9eOn/b/vu+lV5mH95AoCjnwoxw/Xgg3WOmg0e
	 IWAN0W0wPkx7VKq+ViaiM/BHI6ExD6a6q0r2tseK96jOBF6gcGteR2j9ssBC9uiMAwSoP
	 8WBc1yh7YZztPhs4SRO01Q6MWZfgP0OVsy+7D/XnYk1FfhS7/2Wix64nDkxuxQOcXKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343488;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=IN5oX0cDWCH3S7V5E3zkoJXEGmhbTbd+IaJ1IZew/AY=;
	b=SDDWsY0TFt8p6isFIsGFb+7wNWtTMMJq1Oag714HhhenZpZc35ZRNqCa9drwpSwTJ/IG
	 2sCJ7HpSHDzYZZOYburxjzbHc7TEAj4BGXdCDtcnsVOatGd6w+5NHIx2Y6+Gvf0wJDpbr
	 I8pekFWAuwa26PZeZYaUnxBtNPOaZbJHEiOO7HcBvhoqasgy+dM+DjuMOnpzlx6Y2gdJI
	 6m8f9wWUPNwq0HPsm+oFWYp+rYUbgfnQaQRJ4FGonx7nJ9myNq9PcDrFUSZlZHMXIe6PW
	 bOeysTiAlgJw8Pl+wsSu35bQNNNb0JNPbdqRw+cW+hNulwcK6ScB2YsxlgI1Ib+w+kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=lVXjk2qt;
	arc=none smtp.remote-ip=95.215.58.60
Received: from mta1.migadu.com (out-60.mta1.migadu.com [95.215.58.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDE0606A322
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 00:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CDE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=lVXjk2qt
X-Envelope-To: linux-hardening@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4nnbaKxQaTLgvYoCPNe6XbdCFGSlfEhNBKtagRMP1ls=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343485; v=1; x=1796948285;
 b=lVXjk2qtw4oIW/0hmhzMXcL1EDW7hUIuf3IrQ7xlj/uEjns24LTszFqquHsXEQWhWDSrzuXB
 iDFsssnyVsBtFF5UkgAohWfESMSc0x5cTADj6Rw6J17JepdKNqZ/YrB58KOwBCkNB9GP2H9dzq9
 aGep8UyEPX0vazY0feHUnS165hzpdDdEKA3HGrqzUysHQKVz7sAq/pEloaXjMnal9yHlLpoeCul
 vY/sEEfJ/JeX4qKO7cxxvACo8zKrSBGDZ88aFrghrVWH++NPn778ua7HSQ0JcOIQ2oiU2FltxZu
 hZG2wLWRRvRF0Wcz4u3DHQFqwAvMJCJtwS+BEGguBh//w==
X-Envelope-To: linux-hardening@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b78d2cd71d4e1bf4;
	Fri, 04 Dec 2026 00:18:05 +0000
X-Mizu-Trace-ID: b78d2cd71d4e1bf4
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 11/11] clk: zynqmp: Assign .num before accessing .hws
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
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org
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
Date: Thu, 03 Dec 2026 16:15:49 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-11-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but zynqmp_register_clocks()
fills it before zynqmp_clk_setup() sets num. The count is still zero
with Clang 20 and 21, where kzalloc_flex() does not set it, and on v6.6
to v6.19, which use kzalloc(). With __counted_by enabled,
CONFIG_UBSAN_BOUNDS reports the accesses and CONFIG_UBSAN_TRAP makes the
first one trap during probe.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/zynqmp/clkc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/zynqmp/clkc.c b/drivers/clk/zynqmp/clkc.c
index d62f1901d0ab5..88d1281c284b8 100644
--- a/drivers/clk/zynqmp/clkc.c
+++ b/drivers/clk/zynqmp/clkc.c
@@ -762,6 +762,7 @@ static int zynqmp_clk_setup(struct device_node *np)
 	zynqmp_data = kzalloc_flex(*zynqmp_data, hws, clock_max_idx);
 	if (!zynqmp_data)
 		return -ENOMEM;
+	zynqmp_data->num = clock_max_idx;
 
 	clock = kzalloc_objs(*clock, clock_max_idx);
 	if (!clock) {
@@ -772,7 +773,6 @@ static int zynqmp_clk_setup(struct device_node *np)
 	zynqmp_get_clock_info();
 	zynqmp_register_clocks(np);
 
-	zynqmp_data->num = clock_max_idx;
 	return of_clk_add_hw_provider(np, of_clk_hw_onecell_get, zynqmp_data);
 }
 

-- 
2.56.0

