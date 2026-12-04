Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343444;
	b=Z0CHzQp6+LkpgbmYzrmPE+tVzvQiZojI7tTfotyFKqzrpS32RFueNhryzRvhX8YQBdW2
	 swhpOW6re9am61P80aXsdwX4E4pNyy4GN38N6BgYOp3jJYmXWvbpZNWHjfT4Z1s8hVihM
	 y44clDu5+1LaUTai7ji8lHhcUfZAEF1/bx4FlqnlvYrRYHmVDEmEIRQa+FnNcTuShJsFc
	 qZ+qpVeSC9GLp9OxYONJj3pMY2ZcWfq7y9WLGm+n/frtdD3yMKQnhz4YzNDQDKRqk++ZO
	 f3yyFmB4ZFJHG+uMXpNzgYVzd+yPN+ktPSbPF0DJN8AdFasqrJdhj7Ng0AAzora1yKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343444;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=yrk2fAAu5bl2Q2FRYXDXfNpKzmtjAQL0BUnHwUF9Bek=;
	b=JDut51lDf2rlJ5p+EycrgQnUZd5fmlw9Ol+Sn7CM7eY3YcBRzPlF/ZPb2YI20A5uXil3
	 Bvt/gynUBVAcqI8CrgBPfhbws7xz4c8DC1ilM39J7LgC43CjuQb8eIrF4DKtD+RfRnKUI
	 iGP+hDrJUpHlAugVWJ3EImFEdpwd+P1lIjFPgvRqmlf+xzRWgfOjNQH3it3jYn/vcwNRE
	 HH2Cworoe/Zat0WBpaqH+6241R6tdqwNpKDxEnyLf8MKxM6+CZdPdZSVT6UVyQ9GgjFSb
	 +FSDQIOgrcjDHFRUgCTWHbzX44D08eGERyBcXNhYs8iEnZwCcq5h/VuL4fgtIFmYKTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=hgjnjv33;
	arc=none smtp.remote-ip=95.215.58.1
Received: from mta1.migadu.com (out-1.mta1.migadu.com [95.215.58.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1391C606A330
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 00:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1391C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=hgjnjv33
X-Envelope-To: linux-hardening@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vAH3y8zfNw2qit5p/ficje5O3vU4kELNr1k4m7VLlN0=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343442; v=1; x=1796948242;
 b=hgjnjv33GTRCeIMz9bupyJB39obpv6Fyi4pbf2t77LdGp9X0rnNohi2ylDMGEnoeR/fCBy/k
 Zoafj4HDP2RSmjq7NRbcbq/gNjk/WeMA6mR+JQTjLsHzgwKVYzjIaCs3JRvhxiEomgvCDtNh/pc
 hFnZPBp4pewk/wjud3D9DA6kzrsktSjpuaSiDhn41lnuhGAOxXHDmsCi7P5bZb2S6OSQvp+7XiB
 dnjdMOvyMXlcnrf9ELs/OaF4foXWoyDQoFk7QjbS06TlnCJbmS9HR6wIWuBa1tgitN8H2BLnxJe
 KMu2W1QwNX63zT1IsuHunUyujF+dCu49F44H3cJwa3VBA==
X-Envelope-To: linux-hardening@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7af5b2ab0d37a0d6;
	Fri, 04 Dec 2026 00:17:21 +0000
X-Mizu-Trace-ID: 7af5b2ab0d37a0d6
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 05/11] clk: visconti: Assign .num before accessing .hws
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
Date: Thu, 03 Dec 2026 16:15:43 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-5-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but visconti_init_clk() fills
it before it sets num. The count is still zero with Clang 20 and 21,
where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which
use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
during probe.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/visconti/clkc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/visconti/clkc.c b/drivers/clk/visconti/clkc.c
index a75163b69751e..f8bb93d7027bc 100644
--- a/drivers/clk/visconti/clkc.c
+++ b/drivers/clk/visconti/clkc.c
@@ -195,9 +195,9 @@ struct visconti_clk_provider *visconti_init_clk(struct device *dev,
 	if (!ctx)
 		return ERR_PTR(-ENOMEM);
 
+	ctx->clk_data.num = nr_clks;
 	for (i = 0; i < nr_clks; ++i)
 		ctx->clk_data.hws[i] = ERR_PTR(-ENOENT);
-	ctx->clk_data.num = nr_clks;
 
 	ctx->dev = dev;
 	ctx->regmap = regmap;

-- 
2.56.0

