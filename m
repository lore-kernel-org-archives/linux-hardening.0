Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343481;
	b=l8Pwaxlyr8jRgCM8Pxoy3DOK5aLrgYwj7feWHI6nBfj0xduc6QmF68AWcagAu5IvCzDt
	 i4xtDui+91U593/m3qGPxU1DjAMMO82t6e3eTAUrfcFPxRO5W1ex7+odT6uxYwWXho0Js
	 PxRilNh287aWbYqOvcA5msNKCSL0vTNPZ1Bco1+7uppZ7m4MLRTVdv73QXqPK5V/9DLlU
	 d03Qh5t98wn7W5FpPAwS+EZ6/ywbtuR335AR9SmD/3tWibP6IODmE+WECs0X7CB9Hs6mU
	 NAfqdN3f3IJb2i9ZnpZwM0KhV0gtVAxl98nWH9peTMtK1ZbJBsRk85wvaqWMc0xDlvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343481;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=O2K/A8mvQTc62hkuCTON0P5FcW0uRfySVvnM6wyXdqM=;
	b=yxxyxrNOVJtkcJ0L4ATK0YDbY74GipNGkFtcAlrLNLcOAH5Obf+QvWsZ4gxG09JP72rE
	 uKD4wUfZBPmceSs8Qa4TnTIjnnVAhsmKO18pH5AvHtUZSFc7eeDA7qr4aekywg6AYubk4
	 /lI0zPl7M7gJxapk2kHGdZCy5Ple4HpCsHkeGB10203E0oyyRZp4qhcr0dX3OGpxoLYuE
	 5doLHnU4b3CQ7INdFYPbG9iM4e5Fo8/Wk2ARh5kaaGI2V6n650sBXHgiwT66Eya0cyrm4
	 led1WPURlJMIkOQoQS03DmRAFz0OmrROuI+OCaanEvFcuBGkxvSRFyXVUTR5VOeV/Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=IR+OcPVz;
	arc=none smtp.remote-ip=95.215.58.49
Received: from mta1.migadu.com (out-49.mta1.migadu.com [95.215.58.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35753606A32D
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 00:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35753606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=IR+OcPVz
X-Envelope-To: linux-hardening@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yWPjGqK6by/9xduL1Bx+Br/dtCg1VI+8REo/r3pYBOE=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343479; v=1; x=1796948279;
 b=IR+OcPVz+YN10ht5hS7cHutFULu+BW8E4IxPZfvQamJZjF7YuA/AVuaZ3+oB35faXwjQFnaQ
 D1LN3IppRBKmUD6C/wtXnbr/5KRgX3H20G1u49NchSLnQpvwpvdtEVhrpruhKq/embJLzOPhRVa
 t7UkgD9oJXtuq2tnVSiJKDxfGxDglbEA/hBF68sIPA/hcFFbCiI+NUs2TQ2YjjJRfIb4mIXj5zh
 z7/YJnk1VfoSm8lE6PVGaFwDBHUjC8juLXr5CpDxEf9o7i1nv46qGSrmb2CnC3AYCa1XQfigjL/
 uxaul0htDXWjhvcJOu2BrMnreDlfu1PQQbRGuyfKPNjXg==
X-Envelope-To: linux-hardening@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c609a6034af4ef88;
	Fri, 04 Dec 2026 00:17:59 +0000
X-Mizu-Trace-ID: c609a6034af4ef88
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 10/11] clk: bm1880: Assign .num before accessing .hws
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
Date: Thu, 03 Dec 2026 16:15:48 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-10-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but bm1880_clk_probe() fills
it before it sets num. The count is still zero with Clang 20 and 21,
where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which
use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
during probe.

Set num before the loop that fills hws[].

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/clk-bm1880.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
index dc13d90bdd919..e2511991eeea2 100644
--- a/drivers/clk/clk-bm1880.c
+++ b/drivers/clk/clk-bm1880.c
@@ -893,12 +893,11 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 
 	clk_data->pll_base = pll_base;
 	clk_data->sys_base = sys_base;
+	clk_data->hw_data.num = num_clks;
 
 	for (i = 0; i < num_clks; i++)
 		clk_data->hw_data.hws[i] = ERR_PTR(-ENOENT);
 
-	clk_data->hw_data.num = num_clks;
-
 	bm1880_clk_register_plls(bm1880_pll_clks,
 				 ARRAY_SIZE(bm1880_pll_clks),
 				 clk_data);

-- 
2.56.0

