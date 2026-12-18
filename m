Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585899;
	b=DkMMGXEDEtgFivIr9y67XikScBKrHnBXrAFol1Uiaic8B9tfB8cEsqZs+gNjutrR/q7d
	 e6Uhp/buAYkiYUnzMTlPKeoePI/mLx1Tnprvq0ndvO4nMPkkPAbHIczot3eoL/3xlPCFW
	 ekJKPwu01HjUOFiYHhBD2KKxtAnT+qqXROafm6BRVD31Crys8xdTeMechJnA9eGQdkBLB
	 Gvg1McBAQrcO62NA9jf+4ORmFSepXSKm5qvTrcX2y25x4+srqQlzDSbDR5BDbyvKtwTJL
	 vLOsbXU9uVxgefICTgt60UR+k0PsmlN0oFv2AV/ObAZtPUamp8EClEss4My+8D/2LAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585899;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2amtAQYFCFZvU0VWAtsxSO66aGXPFPRI7JELtn3Ny9k=;
	b=J03+5ESYJ8qwWGQu7HUzxuCO13ThQGF+w6VAj+Yxg1RYYTDh/Rz/WC7DXMKz/TX4yEPM
	 g7RhJNwJ+2ejGh7jIzw4xIaNaeZuXLFSuD2CShFlRpZMtr+BPMaigj9GXCCIqPGqO6+cu
	 sGW9ZjWhK9CXvK9nzd4EyRg0adlTg5wfYEZ4jOlZfBV2OaAR69XHrIVxtD5tIXEZ+2RjT
	 TTefYnBr6kCTJX5sEvZ2oeaGEcwuGtKSDD/9lqWZsKEBXwpyvMkrKAKzQLruymNEKPF14
	 hYJfWID8OrO8QK1FdNeoE948JWWaiS2yMxg4si+wqsFcphmPOqF4jAlajj+cgLiU4Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=moTMsgkh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4AB51606A334;
	Fri, 18 Dec 2026 09:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=moTMsgkh
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 666451F000DC;
	Fri, 18 Dec 2026 09:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585898;
	bh=2amtAQYFCFZvU0VWAtsxSO66aGXPFPRI7JELtn3Ny9k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=moTMsgkhd8bJVcxr9MAQp9aso8hBv8hhNlpw/MXpDTdxUbFwfh2809l8mxEq+M01j
	 W5YfH/gV5zUDAOATLGddllqpKN9BIKwP3eVQcJIWZK0Kkeq08Chc11vphgl1Z4U9TQ
	 HarXvyC+Vjyqj10+L83pz1Bbs8Ee9WQUUemyFKtKdmEdGrvWEszPHbx3S0r8Xba/aq
	 Cy7uORrjjcqcuuYlOmaCTCGcMW9amNokCUa4uRfzbiPkczyi9GI07+gf1EGLME2/il
	 DTiQ2N1hlgc8aQUR34DyzvylP9swfA1A/OqvFbVRj7myGBL9P6aEN9dDL3pAJf1+oN
	 l4CTe8BnABu1A==
Date: Fri, 18 Dec 2026 10:20:14 +0100
From: Nicolas Schier <nsc@kernel.org>
To: Kees Cook <kees@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Ben Cressey <ben@cressey.dev>, llvm@lists.linux.dev,
	linux-hardening@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] compiler_types: Require Clang 22.1.0 for __counted_by
Message-ID: <ayT6zsWGOJGoVPhi@levanger>
Mail-Followup-To: Nicolas Schier <nsc@kernel.org>,
	Kees Cook <kees@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Ben Cressey <ben@cressey.dev>, llvm@lists.linux.dev,
	linux-hardening@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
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

Reviewed-by: Nicolas Schier <n.schier@fritz.com>


-- 
Nicolas
