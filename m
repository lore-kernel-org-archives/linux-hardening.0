Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413095;
	b=G2U6uCZiYc1NOEkYTuUG9nDrIGK1hnVvrZNa02KEyUUMXr/J7lQTugfE4efO3B4sk7Yo
	 m6B9CVJ+vBICS/JhtNMXHiBdkIcZB4wnSaCOdyDHGCcfbeDWmS5xN8lY5YgEfT2l7VE8J
	 t1WaPi8+FAqKPqYpbiSbk/EpJlSr5SuktgXcVOuO2NEqXTHJMRBeQIiCLAGjJNIQ0K3OH
	 c/nujdjMPcC6+2R2uGYKVsNfDxujUokpV2e5wa9MEph61rEE9Wg70YEZV0ljYumfmS/fy
	 UVMTz6evFlzvP0pSNI2SWLWf1sOSlZ1HNDyvhQ3aGVmxmyfNPaiHqmSoGMWagF0bD6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OOX0KKXnEd5i6gOeEnOeIrpGhn1IrMdmC2gcu8tKbcE=;
	b=u3F/YxuQvuNuXoA2bIMZLLmZqv6kMgAIa+ly3kmLosUyswoLgxvRzesc+i5ahYKv8ggP
	 1cDojgOu9AHOGhbhXX+Ty+q3jJFkBA+IFGjRB3NpR2KhaInhYngVBR3FvE53PaQFvwObI
	 7JBQgPOLL2xDSSl/tZVYe0DG0DkzLgKf9IGzoXvs7fEFd+SfVQnODTDwLsf5aieMsBVk2
	 CEbDJR0yzqjYBYtOZmLKcPvGn/lejbEo7OXSgR3ax/Sp0CKt4C2MTEr6KtacEqazzI40M
	 XqTUqaxuiiRl+Qyx7+7r7Rz+gVkB1oBvOmgN4C4tJ1J9W3dtgvryqZRwhv3kg+92g1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOJpOOdz;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222D5606A322
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 19:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 222D5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOJpOOdz
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-451d80641efso1284294fac.2
        for <linux-hardening@vger.kernel.org>; Fri, 04 Dec 2026 11:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796413094; x=1797017894; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOX0KKXnEd5i6gOeEnOeIrpGhn1IrMdmC2gcu8tKbcE=;
        b=NOJpOOdzhVNi4N1WCdul8NU+Ysif96RcsWX3QUahfULI4gX9L81CVx/xGXuU4pZeld
         2JEzRdqpqcQAXqTWw1u4ImmKibXEkImWqtnaj2VJJpAMNk6ThWzMxtfb0pYEDU+mQ8O+
         5SXrq7xkAarXz9R0AC3G+K1iJR5oOdJ2InY7WEMw7oKd4iW5beQzsMJ5nOiCI4qdZNRW
         ZdaXaQPBTrcsx6+LZbzbS2KMqKh1SRIEFqrpJlccQbh67F0xmOY8rtIcu2nxImHetf5V
         VRvv+kwu9U+irRWPciFG063sLaAAbeenm5Z77wYqPN0mDTPR+JhabXSNeiOBSn1np5/8
         dRKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413094; x=1797017894;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOX0KKXnEd5i6gOeEnOeIrpGhn1IrMdmC2gcu8tKbcE=;
        b=Yzy1RosBgsk8q236vhmiiSwWK8IKcfkOyeAoKg0WUmptLe7QH48yrBhLgQnTOXCEAM
         qnIAGrNa6rZ+kxSjvZV0uH2vtNZ8qbYRA6qBwMGngMJjxQwVSbW2i7xWgW7TSEE/Th9D
         NQDyqrxhdbn3UBi2wU52V1ld4Tm67lKcEFog4RqwDh188BGWrEQsY+4xps86RqBiDxgh
         npqIzG+HZCdgb8eEG1iEn7U5wqcGxu+zhlN1PM3B6b/u3nibXx14F8bfYI0MRw3oopAT
         KWOu5NXPWCkZpuHzkR0KsE5cUuNTuQ2R4m2wb2VfNfrbQHF6EP7ZXxKtp/EF0lytrGio
         UNLg==
X-Forwarded-Encrypted: i=1; AL+hErEgjTkaZHNVSMeer4icDpF8j9sj745PXluL03W/cSTR+XI5XJDkIqMx8MLwzd1pjiKl/G89+a2U4i2amxqtDCY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9So2k3iQOS7TxIC/QD9VtergHHiwEbc6wO21h5bEx1psJST/Yp
	LnGrX+DyOGGsR0U421i/6V3PojK7b/zaI8coEg2Yf5UhhJDqo3siYZ/XO/CxMRCRba5/ACCeJp/
	+C18WSzQx0GiEIPeGU37yBHIgfw==
X-Received: from iojj9.prod.google.com ([2002:a05:6602:8209:b0:9ea:3f2b:3781])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c74b:b0:71a:ee17:febc with SMTP id 006d021491bc7-71bf20a00b1mr2060632eaf.76.1796413093818;
 Fri, 04 Dec 2026 11:38:13 -0800 (PST)
Date: Fri, 4 Dec 2026 11:38:13 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-9-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-9-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMWnAbOaOtzf1YE@google.com>
Subject: Re: [PATCH 09/11] clk: bm1880: Size .hws by the highest clock id
From: Justin Stitt <justinstitt@google.com>
To: Ben Cressey <ben@cressey.dev>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Michal Simek <michal.simek@amd.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
	Samuel Holland <samuel.holland@sifive.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
	Kees Cook <kees@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
	linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
	Changhuang Liang <changhuang.liang@starfivetech.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

Hi,

On Thu, Dec 03, 2026 at 04:15:47PM -0800, Ben Cressey wrote:
> bm1880_clk_probe() sizes hws[] by the sum of the five clock tables, but
> the array is indexed by clock id. The sum is 68 while the ids in the
> tables run from 1 to 68. BM1880_CLK_AXI6 is stored one element past the
> end of hws[], which CONFIG_UBSAN_BOUNDS can report, and
> of_clk_hw_onecell_get() rejects its index.
> 
> Size hws[] by the highest clock id plus one. Keep that count in the
> driver rather than use BM1880_NR_CLKS from the binding header, as in
> commit 26ec588063d9 ("clk: nuvoton: ma35d1: Keep the clock count in the
> driver").
> 
> Found by an LLM-assisted review of __counted_by users.
> 
> Fixes: 1ab4601da55b ("clk: Add common clock driver for BM1880 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/clk-bm1880.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
> index da8ff672ee0f9..dc13d90bdd919 100644
> --- a/drivers/clk/clk-bm1880.c
> +++ b/drivers/clk/clk-bm1880.c
> @@ -53,6 +53,8 @@
>  #define BM1880_CLK_DIV27	0xac
>  #define BM1880_CLK_DIV28	0xb0
>  
> +#define BM1880_CLK_COUNT	(BM1880_CLK_AXI6 + 1)
> +
>  #define to_bm1880_pll_clk(_hw) container_of(_hw, struct bm1880_pll_hw_clock, hw)
>  #define to_bm1880_div_clk(_hw) container_of(_hw, struct bm1880_div_hw_clock, hw)
>  
> @@ -883,11 +885,7 @@ static int bm1880_clk_probe(struct platform_device *pdev)
>  	if (IS_ERR(sys_base))
>  		return PTR_ERR(sys_base);
>  
> -	num_clks = ARRAY_SIZE(bm1880_pll_clks) +
> -		   ARRAY_SIZE(bm1880_div_clks) +
> -		   ARRAY_SIZE(bm1880_mux_clks) +
> -		   ARRAY_SIZE(bm1880_composite_clks) +
> -		   ARRAY_SIZE(bm1880_gate_clks);
> +	num_clks = BM1880_CLK_COUNT;
>  
>  	clk_data = devm_kzalloc_flex(dev, *clk_data, hw_data.hws, num_clks);
>  	if (!clk_data)
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
