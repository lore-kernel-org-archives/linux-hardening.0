Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654598;
	b=tt5Se1Ngvj7XoOznBVTUI6Q8oZ4MzcHVPaz49QwL2aCCuEA3gRcDf5VwNwxoq2jsrzr0
	 mMEFMdjShK5hLaOL2WMfbotF6kq2GxTn2ei2Poeq1GjI4qt9cZkhce/FegazOjStmCNXV
	 3GWLln39nZKZvrCK6hFSMqx1eneG86j2DBjtooAkf9aXW/uxNdLvhMlwhxLk3jSM/H2tK
	 v8W2+ScFEsSR8oEdPapqpPWNYPLjuZEusgVscXui2HaRzogZMTrAG51mE0QTDB44X9lmY
	 etafkULvusFHxHUkDXqEneRTDrZC6Aa8ioKyz6EoIsyq0T3V9+RHuEWtWXYt2WlBtcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654598;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=itYDZBFn+1IUPuf9r7MpA5EDPQcR5ybGjxo63e+iKtA=;
	b=sfRDn9goc+xd8/32ExmIOjzlH0RzqJIGibNA78W/eXDMzP0rQjsRJ3dmmlcG3SJ/UZDb
	 42/nZv5GFzezYbcN+yjnX2hPYsSchxcZswaBt1FU+4pNefNZviw0I+tuWiUmQjtBZ0FZG
	 GrxSsoB2v863cDLW7FKS9AhCqSWccWipoBcxhqGsGORGStl7ZxOtntRZZLL/WRxzrC4+l
	 uH64mrSfAxRw5Kod5EbRJaF7/wZsmM3INNFi/LirWtg4ztt8THDIFxj6yk1gkabWkmY+6
	 Bla+/PKjBcFOj4rRUy6QX5rDs0KLzhfVflfwVt8Ie/VbkQhN1f4oK0EjodE7mIGRqhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdVI4zEg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC3B606A33B
	for <linux-hardening@vger.kernel.org>; Mon,  7 Dec 2026 14:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdVI4zEg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 970A21F00A2E;
	Mon,  7 Dec 2026 14:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654598;
	bh=itYDZBFn+1IUPuf9r7MpA5EDPQcR5ybGjxo63e+iKtA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=GdVI4zEg8Y1y5f2msNlzKw1kXWLBJU4DpMm1e+jV/yTBzCZ0QTRPU3Z+vbO81X+dp
	 ZtD+GV9blp+KUeHN6QTwXtWiLTMrW/f11yap9X9JNRtOhhdUhvQrhLAuFVC9M1qbG2
	 E8tD8/amP+w3zlIrsHaWPLG1v5xe+dNYhTZKpO4cwwHZmiQS1A8eRhgWhbi9CzfgEK
	 El37idS/riFV1+R4H92NbWBwlFDf1rHW9HIYZosra59ps20W57OACyhVqDbe45zMAh
	 8LEWZVd8MAIaMo3LnXPc/IXTZ9B79g7JQm/m9S+YDtyn+4Krh4GNmy5Z9CTNWHmThV
	 BJwlwQMJXDPlw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id EC18A198003A;
	Mon,  7 Dec 2026 09:43:14 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 09:43:14 -0500
X-ME-Sender: <xms:_sUWayD5SdBl-g4OUP-cfVYRgqoPUtK8dvpctMYPYkx2W-2shO7ZVg>
    <xme:_sUWa3WmYGrQrKqxYsZ5yKi31If0Ea7efZj1e5ZXiEQ0Dxxn4FSyGQ3uOWEpxaeJU
    Nl87x_xHniMzL2lmLuPsqPajzTSJ3J4mK7-OfrZPFocTvVX77ECEE0>
X-ME-Proxy-Cause: dmFkZTFRLD8oEYJF1dagBVTbw8esHinsg31A9Abp7uE5Xx38eZH/ekzsiVtZpUfGDV8Nsl
    0yByYutJW1hiOMqUB6THAUojFqiuUCVuwlmBv0v4yppbQfvwc1s7VOtEixYeeyndsHxhYW
    1NHrV1eWR9JfRxzMv1gYoRXIGKhChbAPmtMVtgSPPG0hMLMshagxUFt/xgn0dSmjDkT7PW
    oHd/eNAkfnSdmfIXpZAiHzkgug1oFdiwbjHNCI85PVBbGszzZmSsTF0W/HwXjrxj4zUrJN
    IA/JZwTlIEVQFT0NUSFSZ/rrm/6D1f1RX1xeHTowrssIdUbM7NAo8ls9vF6ewYeb3368a1
    J8tNt2iDsexcSi4fLMX12odXHU6oH0RUqRdWMJQ2msXgfbEKUFD5bpCJOgcdgj+twhBRPA
    +4Vsur49E5q/e6F6PMkVKdZgHG0x3j8NOFz43LaSf+DGscwIsAybACJSYhjg7mfoDnlRfp
    WDinApbT5ACbn815IvklGR8kdgIMcFnzc6JlMcf0AZtATUGpqErZSI4bkXJpM0MJobMEmr
    AKvjpOFMPyb8YCy1lrkqhDzdOsUWid78HkLvA0+E/Y7w2bJ8HZgQqFN1UhdJHTxUL3T9JQ
    yLX3BU8eE6JmKEfu8LxfDWSvi6j7V13DSgFsXAZkpFt25uYKSPwsSTRYXL9A
X-ME-Proxy: <xmx:AsYWa3JD-oq9WMzjzaivkpCLM5UixMCysG_9Rz1cpc1elcKcU-BvUw>
    <xmx:AsYWa2k1iA0uSv8gvAQLCJlWjwyJ44jahiuhsdcq499TGjsHtaMYPw>
    <xmx:AsYWa-Y5uL1-AFedBnws9zXWhg0HgC3q5Mjc8U-8x3Sd4gzUQT4WQA>
    <xmx:AsYWa9h5H3gVF3IzMgOQTaq1scIJ2xOE_jC2EuEC2H0UmZjh_mNu8A>
    <xmx:AsYWa0w9STh7iHlL0Bs7VyKuxkL9z_XzxL0JsXzxTTnXCpj0G3ZhTPB->
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 9CFF3F80093; Mon,  7 Dec 2026 09:43:10 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 15:42:50 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Usama Arif" <usama.arif@linux.dev>, "Thomas Gleixner" <tglx@kernel.org>,
 "Ingo Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>,
 dave.hansen@linux.intel.com, x86@kernel.org, "Kees Cook" <kees@kernel.org>,
 "Peter Zijlstra" <peterz@infradead.org>
Cc: "H . Peter Anvin" <hpa@zytor.com>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 "Heiko Carstens" <hca@linux.ibm.com>,
 "Nathan Chancellor" <nathan@kernel.org>,
 "Nick Desaulniers" <ndesaulniers@google.com>,
 "Bill Wendling" <morbo@google.com>, "Justin Stitt" <justinstitt@google.com>,
 linux-hardening@vger.kernel.org, llvm@lists.linux.dev,
 linux-kernel@vger.kernel.org, riel@surriel.com, shakeel.butt@linux.dev,
 kernel-team@meta.com, rkeilty@meta.com,
 "Atish Patra" <atish.patra@linux.dev>, dgreid@meta.com
Message-Id: <e38f6408-b942-4e29-8e4d-2abf12fe2ba4@app.fastmail.com>
In-Reply-To: <20261123174703.133167-2-usama.arif@linux.dev>
References: <20261123174703.133167-1-usama.arif@linux.dev>
 <20261123174703.133167-2-usama.arif@linux.dev>
Subject: Re: [PATCH v2 1/2] x86/boot/startup: Disable kernel stack depth tracking
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Mon, 23 Nov 2026, at 18:46, Usama Arif wrote:
> Commit 57fbad15c2ee ("stackleak: Rename STACKLEAK to KSTACK_ERASE")
> renamed DISABLE_STACKLEAK_PLUGIN to DISABLE_KSTACK_ERASE everywhere
> except in arch/x86/boot/startup/Makefile. The old name now expands to
> nothing, so the startup code is built with stack depth tracking enabled.
>
> The startup code is linked with every symbol prefixed by __pi_, so that
> it cannot call into the rest of the kernel by accident. It has no alias
> for the tracking callback, and tracking stack depth there is of no use.
>
> At the default KSTACK_ERASE_TRACK_MIN_SIZE of 100 no startup function is
> large enough to be tracked, so this went unnoticed. With Clang,
> CONFIG_AMD_MEM_ENCRYPT=y and a minimum below about 90 bytes,
> pvalidate_4k_page(), snp_cpuid() and do_vc_no_ghcb() get a call to
> __sanitizer_cov_stack_depth() and vmlinux fails to link:
>
>   ld.lld: error: undefined symbol: __pi___sanitizer_cov_stack_depth
>
> Use DISABLE_KSTACK_ERASE, which disables tracking with either compiler.
>
> Fixes: 57fbad15c2ee ("stackleak: Rename STACKLEAK to KSTACK_ERASE")
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>
> ---
>  arch/x86/boot/startup/Makefile | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>

Acked-by: Ard Biesheuvel <ardb@kernel.org>

> diff --git a/arch/x86/boot/startup/Makefile b/arch/x86/boot/startup/Makefile
> index 5e499cfb29b5c0..0815105e7205c7 100644
> --- a/arch/x86/boot/startup/Makefile
> +++ b/arch/x86/boot/startup/Makefile
> @@ -3,7 +3,7 @@
>  KBUILD_AFLAGS		+= -D__DISABLE_EXPORTS
>  KBUILD_CFLAGS		+= -D__DISABLE_EXPORTS -mcmodel=small -fPIC \
>  			   -Os -DDISABLE_BRANCH_PROFILING \
> -			   $(DISABLE_STACKLEAK_PLUGIN) \
> +			   $(DISABLE_KSTACK_ERASE) \
>  			   $(DISABLE_LATENT_ENTROPY_PLUGIN) \
>  			   -fno-stack-protector -D__NO_FORTIFY \
>  			   -fno-jump-tables \
> -- 
> 2.53.1-Meta
