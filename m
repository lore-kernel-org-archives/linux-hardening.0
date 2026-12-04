Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343428;
	b=hB7ZmG57e4Bwtnw3AxcMS9aSYsMNQwNcHnINB87m29lNXUzXepv6s9F235+kVi1eYEM6
	 HjwDHiwPyoqxAHiUTMIPlGAijUSbHDUvd4DxbVZGg9N/2doUOzVwDaP8pFJ6hWLXhQChz
	 CAaBhePX7HUBXamNK7uVE9OuxWtkhSDSnfKtRkzaTL6Ez5hEfYUuJbB9DLMlqgjrcsNcJ
	 y0xuxlDqUyFFNsVqdYbXKt212GYdmPcMOChFATFZdVF9b4Ci9izJcc7lNfzzS4Tw2XiWb
	 I1S0KVTS7y9o4EwKuQjyOuV1ptLHXnm0tepyQ99ZLlpjBv5JP/DiYLXs6iRO69zRdFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343428;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=tHRKOwOYsNQTodhHdU8UOgOy/6aeoksZ6sM9W4PEnEE=;
	b=AjVJ5AemiUltdagi4y5dKQ9KuFKuv9cyHGXf0DGCWNsMwcCaeORstsluoVIoe+Q74dAZ
	 fTSYOUwLql+qq11HBa4xutsGlnYSQW6paIt06rHbjB6/Gp70Oiaf7hmXtyvW4k4f6B+2t
	 J5xsFEmjEvUY+0CGh9fJIrV6ntHez1YjgtrcfE2Zu4QlSabc7KaAQPoijFhNGm9FfPWVU
	 MFmWiYBRpTXMEGyOee9d/EVlKAK5kpJz3W1NRvCRIGOlhzGqA3Ihgy+e+VRafU0/QLdQv
	 npyqmHRXAbi5IHZdpL7g627WAfXgbKS+Z1tW46ap0VsN5Zpzc+e5oXlIpMMKqk91J2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=L7ZF4xvi;
	arc=none smtp.remote-ip=91.218.175.192
Received: from mta0.migadu.com (out-192.mta0.migadu.com [91.218.175.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5D5606A32C
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 00:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB5D5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=L7ZF4xvi
X-Envelope-To: linux-hardening@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+LWgtAsHgkf1wIETvdYxKLDuhZnxQ3jvTyeHXLPzqxg=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343426; v=1; x=1796948226;
 b=L7ZF4xviz8eg6R5DMOnlozduzqFR8LYSsp5fKGEdhVyUZ3xG9yzFR8K0j12K/4kHIau8/N5o
 M2lXFXL+PvxCEA7jZd0PjVTJk0XmrtBUE2V3CQuSmJzvMmpw1IvvMEK7llBZIXtZFhuP4hCuIQu
 FRoxjHrI4eDqRrm+0w9hiK/pq0BMCSOVBLep7g+UL99R5r7qU+2vxTRLucDhTAmqfDaK+6KNAOg
 hH/bQibJJHwiaFdKdESvK4EQPVfHTP6rhSDVLlC+rOaos8nPPNTrZGbexzx+I2QDdTXr/gCYScE
 Ds+w4enM4HHw6alW8ddq4XJURoQoaz4XyntRNfnOnUC+w==
X-Envelope-To: linux-hardening@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 12716af458b5f7c5;
	Fri, 04 Dec 2026 00:17:05 +0000
X-Mizu-Trace-ID: 12716af458b5f7c5
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 02/11] clk: lmk04832: Assign .num before accessing .hws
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
Date: Thu, 03 Dec 2026 16:15:40 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-2-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but
lmk04832_register_clkout() fills it before lmk04832_probe() sets num.
The count is still zero with Clang 20 and 21, where devm_kzalloc_flex()
does not set it, and on v6.6 to v7.3, which use devm_kzalloc(). With
__counted_by enabled, CONFIG_UBSAN_BOUNDS reports the accesses and
CONFIG_UBSAN_TRAP makes the first one trap during probe.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/clk-lmk04832.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk-lmk04832.c b/drivers/clk/clk-lmk04832.c
index e6e771e8eb145..ad66cf097b9ba 100644
--- a/drivers/clk/clk-lmk04832.c
+++ b/drivers/clk/clk-lmk04832.c
@@ -1435,6 +1435,8 @@ static int lmk04832_probe(struct spi_device *spi)
 		return ret;
 	}
 
+	lmk->clk_data->num = info->num_channels;
+
 	device_property_read_u32(lmk->dev, "ti,vco-hz", &lmk->vco_rate);
 
 	lmk->sysref_ddly = 8;
@@ -1530,7 +1532,6 @@ static int lmk04832_probe(struct spi_device *spi)
 		}
 	}
 
-	lmk->clk_data->num = info->num_channels;
 	ret = devm_of_clk_add_hw_provider(lmk->dev, of_clk_hw_onecell_get,
 					  lmk->clk_data);
 	if (ret) {

-- 
2.56.0

