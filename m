Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539622;
	b=X1LGrT9pAfe1pS7Yg09fARMAd+Pa554W5jf8pX458iAYVfdD00/inPlKynPqo+4bZq0I
	 FEZuwo9AQHPBNkGPShWK/7aNJ8JuLApsu1TBQuGAs+uFlGodK0xSHg/5Z6UVdxqE6/aff
	 GXfpG58hu5cxFOKQfO+lwDb8m7vey1M4MwVKH6HFUkdTKy/rYCoCbKujvmvDYVB8M69RW
	 T3CGuMu0q7C4nueagaKy4yOGocUprZ4Lcbfw/uib1GgrOJvTzpKhBaZ6ipTmhRhGOa0eR
	 aoBNzhv0C2+b4t+227qyqpNVWgjq5hzPBVPEm7fh3M60Klg1zyTXGdKwBUPYKXqVzmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539622;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MNO5yTEYJhmKSoEUrmicXBxCvgxgwsN74K8lFbRIvqw=;
	b=Es2eu62I3orS53h/56tK1jLAe0JSi2d45d5fsYJ/xO1lP/xyV07X2xbYgpfCtPx2Wrjk
	 haThqPPVTTWG1RHkm3GzovBCPZ2h1WQyA6BMc0hLAS71vvcUNQMGI7Vl/0SlaOkn4iIue
	 m8GOhSfTIdWOjUiI7ZA8sTf28cuCXB9kVAIBbYH6zPm3RAvg3tdXOORiQrBrZQDYc4h9Y
	 yZ2DSDSUTwxPK11nUz94L9wmw2kVP0psbq5iO6xAft+86YuWPHpJ6VjdFVNGi0huibtip
	 hTT3KauBuvBeup5gg+EL2gtrSxNeJjmH++gxE8XwCjeOTUfKHgnSUnaSEw3KnsJr71A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/ZymzML";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE23606A31D;
	Thu, 17 Dec 2026 20:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/ZymzML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 755901F000DA;
	Thu, 17 Dec 2026 20:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539621;
	bh=MNO5yTEYJhmKSoEUrmicXBxCvgxgwsN74K8lFbRIvqw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C/ZymzML5DIzdTyn3rQNx1l9TrTaDQhS50On1VqwDJwCn8NRN0r6+qIPRb46x6wDo
	 +stc0v5v/bm57m0TxFWVZKnHgLMqh9SAUAunp0j8OFPhWpL/POdjOEodN6WwH9hHZU
	 o7OK5RTyJ/LTH7Huc2Ev7wtVqFkaC2tcNvuI/NespXnKT2LI/iYAXJ9anqCC3uaDjj
	 l97+C32Nkx/rHU76uZIgNeNjaOGUkI6dzKR76ynZQEQkZwxu1kRJFr+y5it6r7rZpH
	 QyH8zaJmRIZIv2671vgUkPWxIs8jhtfInWyyv1FhtXwxugDUWaNaKWdS57JFUz7j/f
	 h5/iipFdzAXow==
Date: Thu, 17 Dec 2026 13:33:36 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Kees Cook <kees@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Ben Cressey <ben@cressey.dev>, llvm@lists.linux.dev,
	linux-hardening@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] compiler_types: Require Clang 22.1.0 for __counted_by
Message-ID: <20261217203336.GA4178260@ax162>
References: <20261217071545.2135165-1-kees@kernel.org>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217071545.2135165-1-kees@kernel.org>

On Wed, Dec 16, 2026 at 11:23:16PM -0800, Kees Cook wrote:
> The flex allocators, such as kzalloc_flex(), set the __counted_by()
> counter with __builtin_counted_by_ref(). That can crash Clang before
> version 22.1.0[1], so commit d39a1d7486d98 ("compiler_types: Disable
> __builtin_counted_by_ref for Clang") turned it off there, but
> __counted_by() itself is enabled from Clang 20.1.0 on. With Clang 20 and
> 21, the counter is still zero after the allocation, and a driver that
> fills its array before it sets the counter hits CONFIG_UBSAN_BOUNDS, or
> traps with CONFIG_UBSAN_TRAP=y. Ten clk drivers did that in v7.4-rc5[2].
> GCC and newer Clang versions do not report them, as the allocation has
> already set the counter there, so new instances are easy to miss.
> 
> Require Clang 22.1.0 for __counted_by() too, so that it is only enabled
> where the allocators can set the counter too. This means builds with
> Clang 20 and 21 lose __counted_by() coverage of CONFIG_UBSAN_BOUNDS
> and CONFIG_FORTIFY_SOURCE.
> 
> With that, __flex_counter() can depend on CC_HAS_COUNTED_BY, so drop
> CC_HAS_BROKEN_COUNTED_BY_REF. It cannot just use the builtin wherever
> there is one, because with -fstrict-flex-arrays=3, Clang 20 and 21
> reject it for zero-length arrays, such as the one that
> sound/soc/qcom/qdsp6/topology.c allocates.
> 
> Tested under QEMU: on ARCH=arm64 with Clang 20 and 21, 11 clk, PHY, and
> DMA drivers hit CONFIG_UBSAN_BOUNDS without this change, and none of
> them do with it. The overflow, fortify, memcpy, string, and fdtable
> KUnit tests pass with Clang 20, 21, and 22 on ARCH=arm64 and
> ARCH=x86_64, and with GCC 15 on ARCH=arm64.
> 
> Written with an LLM's help.
> 
> Fixes: d39a1d7486d98 ("compiler_types: Disable __builtin_counted_by_ref for Clang")
> Link: https://github.com/llvm/llvm-project/issues/182575 [1]
> Link: https://lore.kernel.org/all/20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev/ [2]
> Signed-off-by: Kees Cook <kees@kernel.org>

Yeah, I think this is the right call from a long term maintenance
perspective.

Reviewed-by: Nathan Chancellor <nathan@kernel.org>

I do think it is unfortunate that this means that only 2026 versions of
clang are supported now but it is what it is :)

> ---
> In linux-next, perf's copy of compiler_types.h names
> CC_HAS_BROKEN_COUNTED_BY_REF as well. It's never set there, so that can
> go with the next sync.
> 
> LKDTM's FAM_BOUNDS selftest now fails with Clang 20 and 21, as it already
> does with earlier versions.
> 
>  include/linux/compiler_types.h |  2 +-
>  scripts/Kconfig.toolchain      | 14 ++++----------
>  2 files changed, 5 insertions(+), 11 deletions(-)
> 
> diff --git a/include/linux/compiler_types.h b/include/linux/compiler_types.h
> index c5921f1390079..8b6bbbe712f29 100644
> --- a/include/linux/compiler_types.h
> +++ b/include/linux/compiler_types.h
> @@ -546,7 +546,7 @@ struct ftrace_likely_data {
>   * clang: https://clang.llvm.org/docs/LanguageExtensions.html#builtin-counted-by-ref
>   */
>  #if __has_builtin(__builtin_counted_by_ref) && \
> -    !defined(CONFIG_CC_HAS_BROKEN_COUNTED_BY_REF)
> +    defined(CONFIG_CC_HAS_COUNTED_BY)
>  /**
>   * __flex_counter() - Get pointer to counter member for the given
>   *                    flexible array, if it was annotated with __counted_by()
> diff --git a/scripts/Kconfig.toolchain b/scripts/Kconfig.toolchain
> index 1d68075f04691..791c95b9824ed 100644
> --- a/scripts/Kconfig.toolchain
> +++ b/scripts/Kconfig.toolchain
> @@ -238,11 +238,10 @@ config CC_OPT_WNO_CONSTANT_LOGICAL_OPERAND
>  
>  config CC_HAS_COUNTED_BY
>  	bool
> -	# clang needs to be at least 20.1.0 to avoid potential crashes
> -	# when building structures that contain __counted_by
> -	# https://github.com/ClangBuiltLinux/linux/issues/2114
> -	# https://github.com/llvm/llvm-project/commit/160fb1121cdf703c3ef5e61fb26c5659eb581489
> -	default y if CC_IS_CLANG && CLANG_VERSION >= 200100
> +	# clang needs to be at least 22.1.0 to avoid crashes when
> +	# __builtin_counted_by_ref() is used on an annotated array
> +	# https://github.com/llvm/llvm-project/issues/182575
> +	default y if CC_IS_CLANG && CLANG_VERSION >= 220100
>  	# supported since gcc 15.1.0
>  	# https://gcc.gnu.org/bugzilla/show_bug.cgi?id=108896
>  	default y if CC_IS_GCC && GCC_VERSION >= 150100
> @@ -254,11 +253,6 @@ config CC_HAS_COUNTED_BY_PTR
>  	# supported since gcc 16.0.0
>  	default y if CC_IS_GCC && GCC_VERSION >= 160000
>  
> -config CC_HAS_BROKEN_COUNTED_BY_REF
> -	bool
> -	# https://github.com/llvm/llvm-project/issues/182575
> -	default y if CC_IS_CLANG && CLANG_VERSION < 220100
> -
>  config CC_HAS_ALLOC_TOKEN
>  	def_bool $(cc-option,-falloc-token-max=123)
>  
> 
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2

-- 
Cheers,
Nathan
