Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413143;
	b=E6FD2UFpli2VZeb7m7aGVoKHBO/MvblorbRMrr250dZnwQqghqOumbIuJ9Ettxkwadr7
	 FbAp63eY7CriaOWThQi8PBL2VD+vKek+A4A3UjUJKXt6IYvapaH9ATk6/R9RgUpJUY1Hu
	 +pjGLAH/dCGsngUYBQg/Fq7MyC+8iDs3ckuHYCqGQv3JGkTirN7g/SCB3axwMemjCgz0E
	 UosHRC8+X24mDrPPwQG0MuBPKKVb9G0sellLubgZCwWANUcgEINXpq/TiAZi2xv2guQgm
	 aG9a3nsFMRlDJ4wE6jyI/NhH+Hkn4WlCCFeTOhM9leRQopaYBls0pINTYrq2WDQ4/kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UrNpBmfONNhXcMAx0C7yOAlZ1FIhvM+giHax68+f7CY=;
	b=F0Cr/A19Tzw9W8P5N4TjgHQtimIU6HPa6XQ9+qPD/iTZKL536S9zTEZDSHlqubf9CHkR
	 oFrelJhLwSR80iCk+OTu3Ee0ypZuCQP9UzsnHaEsUiO4A2ng0C5NRIJTd7ejLy5eWhHx3
	 +sg1yKB4x97mkNOS1K3X+towUNHnbLbtB49g/sANETmxwKRwYv8kKvNVArTEUUA6Tn3t2
	 VxU12yeIA7UxCwKAVSK54wJXAv7ja5/Tkd92CUVUnJPfMrG/nB3kgO3HVXtCp4Rkqg8QH
	 lOHXQmI43bdh1/LKM4dJPE3CttnnT9uUO8EG7FOoK7sG1ltdb0TgN4IcQwk/s8YKRhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NABwvjba;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F5B606A32F
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 19:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F5B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NABwvjba
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8615bdcc5cfso1796108a34.3
        for <linux-hardening@vger.kernel.org>; Fri, 04 Dec 2026 11:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796413141; x=1797017941; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UrNpBmfONNhXcMAx0C7yOAlZ1FIhvM+giHax68+f7CY=;
        b=NABwvjbaEl1r9Ixt26BQaq6w3iLuooc4DowY9xCgVez4qV5PtF4mA3vUQ01Upg4AuW
         96XtUY2atIEzKLh1K+MzWfUihUOeXhAU/f4i/FOjfN/LnoQgAgYv/K1kfSQAxSm/Tzmx
         JLiEJlif5rxytOpIzCzEjj0/JdFv5gh2a7KdxLg5xHy3oP5YTl8hwUih5lhVWDyZ/1/1
         wfl6oYZ0boi55hcQIdd00Yuo3ZdZCkZsEBvWB2XlAatIBRMVat5S3Qzqd9ZFO1jQG8CX
         84dS25BtpucxY69zSEbmatkjDHQSgntPRv9bE60eoqxm7KRmMo5fVQauc5TRlXKdzats
         WV0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413141; x=1797017941;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrNpBmfONNhXcMAx0C7yOAlZ1FIhvM+giHax68+f7CY=;
        b=TDpunhrH3Lr57symYJ7UERGEPlcx1lBNofQe1ZW/h2cJ72pWOlS+ruuolav6sSeKW4
         fOcuI2nzBZDyHU23HQZ9qKjGi4K9EIuVlJGLdKYI3RGOUzuKbrEIZR7jEZ/g2hEOG4jr
         bm4pHcG8Ihp2DeK+e3wAnBulk7Zb8U/zUXRhysqx8HJkO4Hsqefz7ACay3rNBpLcdD3I
         +u5c2AMjkIJ2cu6gieQwmhiI886XcupiSpK0YchKogHwMz+bTTnSijlqGO4xGsBbTR7a
         kRacnEEv4vlsMX54mJDXBOqAq1xfzm3g7ZoGoc5oREPszDDrM+/HVisJfQaAHZjqpmcP
         mdOg==
X-Forwarded-Encrypted: i=1; AL+hErGtRkElGHXksriaITwZgPtKH3XYiB4JQB6X1UrJtYC68ywcn1nY3I8FFPwvRHh55S4E40pfPUpZLjXiHNRGw6s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ga6DyiNYAewtK76fGDCCDb1iU1atpifSnBiBtsq8MM77rXMDR
	ACrPRmPk2TYbGU6p68L1FB1RVz5d0QKvO38pqpm/BmhHGaD76Zfi/m67jAFfVWgQ4mN6Sp/uadx
	LpB9jtDlvv1DbUmgljNcNSYRLLg==
X-Received: from iocrb20-n2.prod.google.com ([2002:a05:6602:a594:20b0:9cb:4cd1:ccdf])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:339b:10b0:71b:c1a8:c924 with SMTP id 006d021491bc7-71bf2072031mr2175134eaf.19.1796413140797;
 Fri, 04 Dec 2026 11:39:00 -0800 (PST)
Date: Fri, 4 Dec 2026 11:39:00 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-10-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-10-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMWxg9wmKA5DvQs@google.com>
Subject: Re: [PATCH 10/11] clk: bm1880: Assign .num before accessing .hws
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

On Thu, Dec 03, 2026 at 04:15:48PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but bm1880_clk_probe() fills
> it before it sets num. The count is still zero with Clang 20 and 21,
> where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which
> use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
> reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
> during probe.
> 
> Set num before the loop that fills hws[].
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/clk-bm1880.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
> index dc13d90bdd919..e2511991eeea2 100644
> --- a/drivers/clk/clk-bm1880.c
> +++ b/drivers/clk/clk-bm1880.c
> @@ -893,12 +893,11 @@ static int bm1880_clk_probe(struct platform_device *pdev)
>  
>  	clk_data->pll_base = pll_base;
>  	clk_data->sys_base = sys_base;
> +	clk_data->hw_data.num = num_clks;
>  
>  	for (i = 0; i < num_clks; i++)
>  		clk_data->hw_data.hws[i] = ERR_PTR(-ENOENT);
>  
> -	clk_data->hw_data.num = num_clks;
> -
>  	bm1880_clk_register_plls(bm1880_pll_clks,
>  				 ARRAY_SIZE(bm1880_pll_clks),
>  				 clk_data);
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
