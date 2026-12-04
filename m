Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343454;
	b=u53x9TG6pKZAn+yEG5Gwm9S1K9i8tBpFDzSm14HRlTDJ98aMrkTT1fmsp1gOAVsSwHOb
	 zNYJlBOvQ7ga5A/UkAzZaF8Zg39eDfEZdFn1G+kvzVjCD45iKroX40GLNeas38rOgXvdX
	 vcZrKaVWT/DkIPda0s/SlBQecwpsUKcbgtSsi8kBaSRaHG++B6TJ8psVI5Q6OSckP28Cz
	 psg016ka5uK0cPiqnaNxQdNcuaMsVPSR4A3iCTBivarYCLlXiSsGKkgfz9rurXtXsW40a
	 HeU2VV35dhcgbFrtjHbvMJMt1WVztL1HSTQXQy2GYvkbcs7IfKdvmrgUG4Xsdd8oyRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343454;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=WFDFCXSBUfzAcrmB9IwTLlqBBTqofzrYmEenVg5yHWA=;
	b=spMIeN96ciCGc3aBUyOPbWNLnCtOefQGZheWeZ6Wh3j0VLB885kpYWGpS4WCaIdvW4Yi
	 /3zYb/6JgAyARW5TNIuonF04mI4NUrwj+gTORACLN9EX0KDJCtpyc+6C1fBW3GXVLa2em
	 0KJRlby8aaA3hVb8kCosDC17BGqYDoeDBHx8yRRd2m9GFwGZZh74ATZqTRb7dmYIFFJKL
	 +9UKXpl/P4BR+sx/mVn2+2Ht5AMlZT8GKfvkVzfP/kxB+maUVYLmxtM+Qotk5XgRjEwhr
	 g07X2IdqKcQwBu3RwrTycMgHucmGbxoxJuC6JLQEs2Ce76qauFMRAdhXghwCH+UjbBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=tDoVe+HE;
	arc=none smtp.remote-ip=91.218.175.227
Received: from mta0.migadu.com (out-227.mta0.migadu.com [91.218.175.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2402606A32C
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 00:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2402606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=tDoVe+HE
X-Envelope-To: linux-hardening@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yFAPeB+5AFkm0K4xbtFSnTSjDK5EnnzKR0ke9yqXooY=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343451; v=1; x=1796948251;
 b=tDoVe+HEYbvGJY2AZweySbz7DPTLQrNvSO+uvrdLKAJ/4fHAT6BCB1MWjQQi6HKsatyhS7o7
 d43ciGlfJVHMu+daRDjIYws48cVP+3+zrmULjSfGZAzsOMtBr2wcfAcw1VQ5wLMsNpOn6TpVZiY
 upjowFDjBwJFMeBoeHPMkVfdT2oWcgLDimDxdoQfs1Y277bCSeT4MXfRn4cVANiW0KLyYQJKrK8
 eeBQ4f2D5AOuYQBtHa+Cwy4r7ugcmNqi45Qxw6NM/pXK9N807FRiyOtekFz+Vu+3aHwqBHSwSYn
 PNKXFDD/DGm+qFvIIjhPkRs8cMBeH4G2cGiGUZX4YffiQ==
X-Envelope-To: linux-hardening@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b10ec1d39e9f9b4c;
	Fri, 04 Dec 2026 00:17:31 +0000
X-Mizu-Trace-ID: b10ec1d39e9f9b4c
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 06/11] clk: clocking-wizard: Assign .num before accessing
 .hws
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
Date: Thu, 03 Dec 2026 16:15:44 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-6-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but
clk_wzrd_register_output_clocks() fills it before clk_wzrd_probe() sets
num. The count is still zero with Clang 20 and 21, where
devm_kzalloc_flex() does not set it, and on v6.13 to v7.3, which use
devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
the accesses and CONFIG_UBSAN_TRAP makes the first one trap during
probe. Nodes with xlnx,static-config do not reach this code.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: bb487924b161 ("clk: clocking-wizard: use newer clk_hw API")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/xilinx/clk-xlnx-clock-wizard.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
index 9f8830b40122a..d1e9b11da2011 100644
--- a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
+++ b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
@@ -1302,6 +1302,7 @@ static int clk_wzrd_probe(struct platform_device *pdev)
 				     nr_outputs);
 	if (!clk_wzrd)
 		return -ENOMEM;
+	clk_wzrd->clk_data.num = nr_outputs;
 	platform_set_drvdata(pdev, clk_wzrd);
 
 	clk_wzrd->base = devm_platform_ioremap_resource(pdev, 0);
@@ -1337,7 +1338,6 @@ static int clk_wzrd_probe(struct platform_device *pdev)
 		if (ret)
 			return ret;
 
-		clk_wzrd->clk_data.num = nr_outputs;
 		ret = devm_of_clk_add_hw_provider(&pdev->dev, of_clk_hw_onecell_get,
 						  &clk_wzrd->clk_data);
 		if (ret) {

-- 
2.56.0

