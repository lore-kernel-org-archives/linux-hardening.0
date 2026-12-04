Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343463;
	b=cuCAGaeAruOb9FjeTNeg0fcsq0dACLOk8TBn+lPE23L1M2LZD6S3u+UsurczK3TswOCb
	 2HYBd5NWvXzaTXUPz/wWLEHDznB1UbNnvrRFh0kuW1hjgaB9Sz308SgfkZbwKSrDHo+TL
	 2Gr21ZOivXyMShkXcJdOm6fHVjYH8aW7009U1elpXmpVcZ6CxNIG8PYKOmKPpX7mMrsIw
	 s8pdSEgaM8ZRcGxZXjQmbihOMxScgkY9azoif3mkA4eZ7mwY48ty2lZa7kcBVD9/8sMaH
	 tnNT3ZHvBI/EeHfb5ZHh4LCvnxU/yJPZilodr0antxrAvM+2rwmnPQSNwAeJ2WRNpAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343463;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=au+n+/YsqqjXM9RH5oxhe/9z0bvoIcND9LmxWsKfd38=;
	b=AhRy/Vhad0CoZnP3dBfOdssnTgGsjmws9xJGjY8plRXGfZOuSld2p3vrwedy55HUhl4K
	 OlmmaKan5zODwzd0jJJrqoszOzKEi3wAU2+51BDsmoj/UNvedra+KH9LS8ncx131LFD41
	 JDehE4EACfA6xaRcIKH6zNGDwhYToad0vSDsGPcNwU+xud0fhUdrsKbySnIcrOh5iUbZc
	 er6HKkoZhvuhhsfQrXrUmXkagbZ+yTDpkuK/MF5rDO7vw0VgRYdIalEx4Hr9LevMffb9p
	 1pZ3/c940gJTZl4mk6Jv93lWF5zeJFG/oZH+qT+aXbpo71l3FF11ikrmNbCmOT7BEYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=qmeAdf1I;
	arc=none smtp.remote-ip=95.215.58.18
Received: from mta1.migadu.com (out-18.mta1.migadu.com [95.215.58.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D7E606A322
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 00:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D7E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=qmeAdf1I
X-Envelope-To: linux-hardening@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zyuby3buE3YpVUuVZzkZac0YYLmQp9ovXqqhH857DLI=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343460; v=1; x=1796948260;
 b=qmeAdf1Ix8ZhnqPYK1UFru2xRChQCoz1Qq0HZwKBbyjhgkaAp/UU7z6XAik4lGRooqBFaMTB
 cO4TYiOW08SSyd5npG1emDiV01cuvbjxiKwHxZmOpeYfg92/pStEZH47PCg2JcOwhVMuARPeHaq
 HklfdS0CVXpIHLPVvwjNWqy4VUMPtplZmpypwkYmCJ592zKWZMyfLH+lSIdQkkwJzz+QqzX8lFC
 1Fc2Mq9M/5u5R/ADqmGMpX+qZlzPTnvoNQjOZW4DxW4BfDOJ8ivEtI4P4eqtA2V1qn0IMaLUOiQ
 KijXPClsBwolE1gaabyatrOKe/Xo0cHnfXmkK0rwyWTOA==
X-Envelope-To: linux-hardening@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a02a8daa7a84db39;
	Fri, 04 Dec 2026 00:17:40 +0000
X-Mizu-Trace-ID: a02a8daa7a84db39
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 07/11] clk: clps711x: Assign .num before accessing .hws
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
Date: Thu, 03 Dec 2026 16:15:45 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-7-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but clps711x_clk_init_dt()
fills it before it sets num. The count is still zero with Clang 20 and
21, where kzalloc_flex() does not set it, and on v6.6 to v6.19, which
use kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
the accesses and CONFIG_UBSAN_TRAP makes the first one trap during boot.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/clk-clps711x.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/clk-clps711x.c b/drivers/clk/clk-clps711x.c
index 27a57a9b3cb34..e2185b3daac99 100644
--- a/drivers/clk/clk-clps711x.c
+++ b/drivers/clk/clk-clps711x.c
@@ -57,6 +57,7 @@ static void __init clps711x_clk_init_dt(struct device_node *np)
 				    CLPS711X_CLK_MAX);
 	BUG_ON(!clps711x_clk);
 
+	clps711x_clk->clk_data.num = CLPS711X_CLK_MAX;
 	spin_lock_init(&clps711x_clk->lock);
 
 	/* Read PLL multiplier value and sanity check */
@@ -139,7 +140,6 @@ static void __init clps711x_clk_init_dt(struct device_node *np)
 			pr_err("clk %i: register failed with %ld\n",
 			       tmp, PTR_ERR(clps711x_clk->clk_data.hws[tmp]));
 
-	clps711x_clk->clk_data.num = CLPS711X_CLK_MAX;
 	of_clk_add_hw_provider(np, of_clk_hw_onecell_get,
 			       &clps711x_clk->clk_data);
 }

-- 
2.56.0

