Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492196;
	b=3ZPAw6dpjM1eRsevGgeqPh8Ed2ZzaHp3oBEonKeKLnQj1/89HG76iaPBX/3IAzRDoaSv
	 zZVTxhu+DIY6NgITagOe0s/gJaEymleYcKb9keMwDOxdmY+Y2HVTygtRTdbon1B0R80EW
	 MHaxxnan3QMYauZE24EJZG70R95+o6SFGA3FB/nrsfQ+nNBIzITyOhNR1qsQN1Ea36CyW
	 Agr3XdO9bKuUJl9/38pj8ky+CQ91MLoswwcjEu3AI9brqIsboOJhUt0a8FYHCIbYo2Axw
	 Wj74bDfzwgcD6PrUoIyMKfb8jChsaU5yzqzcde1rK4e6is7gxEj0FSu8FTwnEJmP0OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492196;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=9z5vJI3rNusspAkxSuQG6XLe0+HFw3H3xhpaHZAl4L0=;
	b=Uwqu1eyNpbp+xV0doJT5a831ThjzrzaaChRadNYzby7ywEvb3Z5SO50bfG79OUhqT/3E
	 GodxIDAScWabCZnaTIVgjt0C19Ie/XNr+uLK1Isz1agoF4AfEHMsSI06MjDxNfkQuXLVw
	 0rG/dpDTD18Shox8R+l6s92MRYZErOTplT8cFazDX7rr26edbZN+ZzCwZJ3Et3NbgkkMX
	 yvYG6VOPIkPq1qFEiSci0hW8iklJ9Dd1W7nEjf2/nBnxp4RreWWTjmZGsCwqkwsP9c7p1
	 AIVGw/ief4XlYR7oixg7A52qL3T0giqD/4wsKmUZW2Bv0YyGI3T+rid7BfVSdLTsRZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLafRrkv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED1A606A331;
	Thu, 17 Dec 2026 07:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLafRrkv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42E21F00936;
	Thu, 17 Dec 2026 07:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492196;
	bh=9z5vJI3rNusspAkxSuQG6XLe0+HFw3H3xhpaHZAl4L0=;
	h=Date:From:To:Cc:Subject;
	b=MLafRrkv0G5VILzOLyeP7j/agOQBNb/3rs7zPVL7xveX7tOgubOrVR3oWiIaINkfB
	 03TQzidh5ZS3dGBOnUpqMmgo3NUezCV55OTBqLfO04bF7F8ZVZdnQ78fxMNWJe59mY
	 0zbD/7qb2cLQTyz6hxEK0jsb8rLmsafFtYQ6sMVSShmvKEVTy6+jhoPjvldYIV2HFC
	 msc+1bWMetP5v/6wtD2QkQnu3dQnOmoRvqIOrhp3qqFkDLxdYt5p8RE/qtcrsLM/wL
	 TLPhYy/aPd1R0DhCHPLKU2QrGh34Jq1vccpP/gpsQypp3riFzHaPe/7pztraRlIpZe
	 BKJnaOqak511w==
Date: Wed, 16 Dec 2026 23:23:16 -0800
From: Kees Cook <kees@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Ben Cressey <ben@cressey.dev>, llvm@lists.linux.dev,
	linux-hardening@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
Subject: [PATCH] compiler_types: Require Clang 22.1.0 for __counted_by
Message-ID: <20261217071545.2135165-1-kees@kernel.org>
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

The flex allocators, such as kzalloc_flex(), set the __counted_by()
counter with __builtin_counted_by_ref(). That can crash Clang before
version 22.1.0[1], so commit d39a1d7486d98 ("compiler_types: Disable
__builtin_counted_by_ref for Clang") turned it off there, but
__counted_by() itself is enabled from Clang 20.1.0 on. With Clang 20 and
21, the counter is still zero after the allocation, and a driver that
fills its array before it sets the counter hits CONFIG_UBSAN_BOUNDS, or
traps with CONFIG_UBSAN_TRAP=y. Ten clk drivers did that in v7.4-rc5[2].
GCC and newer Clang versions do not report them, as the allocation has
already set the counter there, so new instances are easy to miss.

Require Clang 22.1.0 for __counted_by() too, so that it is only enabled
where the allocators can set the counter too. This means builds with
Clang 20 and 21 lose __counted_by() coverage of CONFIG_UBSAN_BOUNDS
and CONFIG_FORTIFY_SOURCE.

With that, __flex_counter() can depend on CC_HAS_COUNTED_BY, so drop
CC_HAS_BROKEN_COUNTED_BY_REF. It cannot just use the builtin wherever
there is one, because with -fstrict-flex-arrays=3, Clang 20 and 21
reject it for zero-length arrays, such as the one that
sound/soc/qcom/qdsp6/topology.c allocates.

Tested under QEMU: on ARCH=arm64 with Clang 20 and 21, 11 clk, PHY, and
DMA drivers hit CONFIG_UBSAN_BOUNDS without this change, and none of
them do with it. The overflow, fortify, memcpy, string, and fdtable
KUnit tests pass with Clang 20, 21, and 22 on ARCH=arm64 and
ARCH=x86_64, and with GCC 15 on ARCH=arm64.

Written with an LLM's help.

Fixes: d39a1d7486d98 ("compiler_types: Disable __builtin_counted_by_ref for Clang")
Link: https://github.com/llvm/llvm-project/issues/182575 [1]
Link: https://lore.kernel.org/all/20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev/ [2]
Signed-off-by: Kees Cook <kees@kernel.org>
---
In linux-next, perf's copy of compiler_types.h names
CC_HAS_BROKEN_COUNTED_BY_REF as well. It's never set there, so that can
go with the next sync.

LKDTM's FAM_BOUNDS selftest now fails with Clang 20 and 21, as it already
does with earlier versions.

 include/linux/compiler_types.h |  2 +-
 scripts/Kconfig.toolchain      | 14 ++++----------
 2 files changed, 5 insertions(+), 11 deletions(-)

diff --git a/include/linux/compiler_types.h b/include/linux/compiler_types.h
index c5921f1390079..8b6bbbe712f29 100644
--- a/include/linux/compiler_types.h
+++ b/include/linux/compiler_types.h
@@ -546,7 +546,7 @@ struct ftrace_likely_data {
  * clang: https://clang.llvm.org/docs/LanguageExtensions.html#builtin-counted-by-ref
  */
 #if __has_builtin(__builtin_counted_by_ref) && \
-    !defined(CONFIG_CC_HAS_BROKEN_COUNTED_BY_REF)
+    defined(CONFIG_CC_HAS_COUNTED_BY)
 /**
  * __flex_counter() - Get pointer to counter member for the given
  *                    flexible array, if it was annotated with __counted_by()
diff --git a/scripts/Kconfig.toolchain b/scripts/Kconfig.toolchain
index 1d68075f04691..791c95b9824ed 100644
--- a/scripts/Kconfig.toolchain
+++ b/scripts/Kconfig.toolchain
@@ -238,11 +238,10 @@ config CC_OPT_WNO_CONSTANT_LOGICAL_OPERAND
 
 config CC_HAS_COUNTED_BY
 	bool
-	# clang needs to be at least 20.1.0 to avoid potential crashes
-	# when building structures that contain __counted_by
-	# https://github.com/ClangBuiltLinux/linux/issues/2114
-	# https://github.com/llvm/llvm-project/commit/160fb1121cdf703c3ef5e61fb26c5659eb581489
-	default y if CC_IS_CLANG && CLANG_VERSION >= 200100
+	# clang needs to be at least 22.1.0 to avoid crashes when
+	# __builtin_counted_by_ref() is used on an annotated array
+	# https://github.com/llvm/llvm-project/issues/182575
+	default y if CC_IS_CLANG && CLANG_VERSION >= 220100
 	# supported since gcc 15.1.0
 	# https://gcc.gnu.org/bugzilla/show_bug.cgi?id=108896
 	default y if CC_IS_GCC && GCC_VERSION >= 150100
@@ -254,11 +253,6 @@ config CC_HAS_COUNTED_BY_PTR
 	# supported since gcc 16.0.0
 	default y if CC_IS_GCC && GCC_VERSION >= 160000
 
-config CC_HAS_BROKEN_COUNTED_BY_REF
-	bool
-	# https://github.com/llvm/llvm-project/issues/182575
-	default y if CC_IS_CLANG && CLANG_VERSION < 220100
-
 config CC_HAS_ALLOC_TOKEN
 	def_bool $(cc-option,-falloc-token-max=123)
 

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
