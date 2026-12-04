Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411838;
	b=vavfzQMgXjvvguJYbRF813fyGYyzt2g6O/0CRB+XCNr+Wj6qZ0Ik7NHSDBPHIr7T4HIu
	 dfPPpYiaptdm0AhGMKal5bjMqe0p36R5LYuqLBSCAcxMRqOoIrPYqTtWHIF6o+t0GvzOO
	 GH/d9KrdmGt/OXkkpB3G3nVWsLAjDhUPJwkk2zYer9vH5C02TyZkaOoZS7Haj1FK4xPKA
	 OAJF2GWdhIEPMCSuSQPFIYc45U028qf1EZUU/0qzbhcN/q+q/8s6SIs4AyNj8w4hI1Pwz
	 2AY4rZ/fRszZoXNUkaQ4DcQkAiEeaNX8vzs8GNg/qg1VwQcaJ/jP/9mmhuFunoaF0Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=;
	b=13i2mcEUZeJR3JaxK0Hib7vc5v5RAzzLWSrZQwZCmwrqiLZ2d9AAR1WRQ1UT6UrEGkFA
	 XuvCfVzp59ioTrnNG8OXzcAoNEAUvaC0a8NVnifpXT2uy8spCwRD7OJS1PSSCXTpObaMn
	 sLWUFNMDfDnzDKOcMUcFaI5LLcYGzLE/RfpflhHgw2bdncpfII4lezvoKc10TJ/efzozU
	 qH/HwJC0SZF8vdd5K//usColsWZ+gRviPBj3SnqSqcMsjf36yoM9gygwYpLEj/q8t4yY8
	 sqeJ/2dQu7IivINWs5vfqimn3nIYp/nWfCe7s5TpFchaVf9GbxFcga8QxjmGtny6szQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F0RSePxP;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0C2606A32C
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 19:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0C2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F0RSePxP
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-47d75bcf3ebso1136779fac.0
        for <linux-hardening@vger.kernel.org>; Fri, 04 Dec 2026 11:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796411837; x=1797016637; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=;
        b=F0RSePxPSfLvNoN3h9e1AQDACOuw9WTESrroEAJzJ54nX0r9SLJAiPGykSS4Lkv1QZ
         Keoc2Cob3AqhFU9SrcGi+tJW9ZAEduAmClK6lPiynUzuBU4/x9qCXYiaRMqKNQOuJY/m
         zuUrqFsgjShWhSo7VpwHjPOATDwL5KNGmBUnMlCOO9cvCYB3pvBcgNwzpApOEk8vP/d6
         r2GRkVY0ZL5FIrGpB6l8m51S3EMf2kNA8zFOmLDrMsG8v2ff/Ax1cmaTn2Ghz/5NL4qp
         +WOc/nSbofeMqDMXAXjEVKZnXLDi4dm3PJHrzKJjboNbff1WWHsfMfI3uwRDRPkqOIh2
         XXNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411837; x=1797016637;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=;
        b=a9uLpTYGIax71uCx68B36ERJ+pJahqoIEqXEplZDt7ui+0Z4WgnhwQT4ZaF2mIw7Bw
         swS4k5o14+ctWDmLB1aJiocidjBj3L9h+vQwxRkDWoYv6PCtwRVIGUhBOqguIjGtwavC
         i3sNPC7xEFz1RX3sN8p1/M+Ssg99xrTLtlsD8LdGka54m9ny8aJrM/W0PAxnLK54pPdG
         FKP1GJ/BoTf+jJfqOFNp1HMpa0XADJoKlkMe/sXxVq4A8OybVhiIRtNH1mJxGdXGEuKY
         xNKoStMS5qEbUDBalk9BsH609c2SmZnA7DCxTEr/ZsJAjlCI3FzQ+jJc+n2X3hMd4CFo
         brkg==
X-Forwarded-Encrypted: i=1; AL+hErGeLi/mIJUw7wZJ3+nx4wjuHP1+aCd9WMRgzlcKOq28RiatIVTdRZzfsu1BC25m+ZquSJ/7xY9k7r6oFvVsBb0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/j2YY/uI/BqIB6GI/CQJaGegZWqWlUxa+ne5DmpjwVBFO+OUP+
	ZGE/oWRSThAIgXRW49p9CIizAkAT553ZzyalfUamsWQSGpFDi0WvSxQBK5y8Bter1JrxM5JGeFY
	5MdU9ijvIiMaLpsKo7049Qm35xQ==
X-Received: from jabdy34.prod.google.com ([2002:a05:6638:1d62:b0:61c:b9e6:7e1d])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1c85:b0:71b:8a74:fc20 with SMTP id 006d021491bc7-71bf2063655mr2902120eaf.39.1796411836320;
 Fri, 04 Dec 2026 11:17:16 -0800 (PST)
Date: Fri, 4 Dec 2026 11:17:15 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMRndsHnLlBs-le@google.com>
Subject: Re: [PATCH 01/11] clk: anlogic: Assign .num before accessing .hws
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
	Changhuang Liang <changhuang.liang@starfivetech.com>
Content-Type: text/plain; charset="us-ascii"

Hi,

On Thu, Dec 03, 2026 at 04:15:39PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but dr1_cru_clk_register()
> fills it before it sets num. With Clang 20 and 21, devm_kzalloc_flex()
> leaves num at zero. CONFIG_UBSAN_BOUNDS then reports the accesses and
> CONFIG_UBSAN_TRAP makes the first one trap during probe.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: c4e2f5e69ba4 ("clk: anlogic: add cru support for Anlogic DR1V90 SoC")
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/anlogic/cru_dr1.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/anlogic/cru_dr1.c b/drivers/clk/anlogic/cru_dr1.c
> index 478a52d5fa36c..b4ab385455e8b 100644
> --- a/drivers/clk/anlogic/cru_dr1.c
> +++ b/drivers/clk/anlogic/cru_dr1.c
> @@ -187,6 +187,8 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
>  	if (!priv)
>  		return -ENOMEM;
>  
> +	priv->num = nr_clks;
> +
>  	for (i = 0; i < nr_clks; i++) {
>  		const struct cru_clk *clk = &clks[i];
>  
> @@ -200,8 +202,6 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
>  		priv->hws[i] = clk->hw;
>  	}
>  
> -	priv->num = nr_clks;
> -
>  	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, priv);
>  	if (ret)
>  		dev_err(dev, "failed to add clock hardware provider\n");
> 
> -- 
> 2.56.0
> 


Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
