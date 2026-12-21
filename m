Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877797;
	b=n8ccbvd6J6lHhE5eu32MtFT+wvoqcevfFWReKzHk17OTR9pvyrfYyhpDVgbnfty0y7qy
	 T3anXpcA4ptP+USGKUFRKTbPV1fECLfH83cHQspGi37/vbP3N1KK7UYmaHo5cv+08EVtL
	 Ks/b3xoH26fshjsPLEjKLREdS9l7KIjHuKKq7pEWQZk4KJwkA+kStEHet1BJhm9ZfJf5r
	 dUiJzFlyu11VK7ZZ/v2JBCcN+aGgHQt/Ed4dnI6dWqsDK0K4pFJJ2mNnyARo/I4BiE+iG
	 yKDVAnJmUsvHJBKBEwxYI9u9+EFHoUslsVB2XGINy5VFlIRkeofouuF2UvCGeu/wY+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877797;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VL62tjtkbK0AtgbnGg5TrdLT3BYG/jAQYWLq6NnqUbM=;
	b=MiovLAo2b0y8xIMqFYEjPVl9G8TuRPQ6miC6LspiY+rjCHWkgGw9koFEEvEswGybtEIQ
	 I1SJznIo8petQhK2NoYi8etgolc7C85HEbA0x3kZnLgZw7rLjaQyXYIDKayKw+dAcGUdg
	 Q4ZlVtALDlGqENWY1EChw9LMXBuoagIDDdq5AO1naP4rvkPHqO6ZBA+SHsSzgeZbhy0Rt
	 QCqL1VQgs2wIT3BbXOgPTdYs+cNxumZHK/z6GdLSWhkOIEOeTJ9eKlsKcn30LPUwAJ3n3
	 gJpxwmUDBlShKmqlZYnhEMp0R8QPdgDzL8/FNloUx16ONAlW9qb+51rj0VdzTzDP4ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFoVCAwe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC60606B9B3;
	Mon, 21 Dec 2026 18:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFoVCAwe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93B431F000D9;
	Mon, 21 Dec 2026 18:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877797;
	bh=VL62tjtkbK0AtgbnGg5TrdLT3BYG/jAQYWLq6NnqUbM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XFoVCAwe8zXiK9vT26X1dprpoT7RMvjHwpSKkOfpMOFff4XRHVRu7GKd7dN83jE04
	 /Vi4qG0kmHKLjhK9OboZiJhlVgvTi074L5f14F+5epc1FOUTdLTINnj+uo73GFmWW2
	 yhvtBLteaaTJOZei2Mpmn4qkXaHxvCaSrW7BjYDyRjh97mqkYU2Sr0YyntC3Sjftb9
	 lovpCbmn5mUwioxB5X7to1OWVVOATA5etxQvB2SRIItzdT6cN0CWA6VOfOOfHKDPG/
	 veX3z9ShPg3+jiYGRiZBLfxyFxTnjQBGG8x3KcVt/7m7vLtpj7+U5aDV6Grs5QlGP4
	 gjuuLEYcKFf+g==
Date: Mon, 21 Dec 2026 11:29:49 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Kees Cook <kees@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nicolas Schier <nsc@kernel.org>, Marco Elver <elver@google.com>,
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev,
	linux-hardening@vger.kernel.org,
	Mark Rutland <mark.rutland@arm.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH v2] ubsan: Allow individual sanitizers to trap
Message-ID: <20261221182949.GA2836682@ax162>
References: <20261219013417.3965790-1-kees@kernel.org>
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
In-Reply-To: <20261219013417.3965790-1-kees@kernel.org>

On Fri, Dec 18, 2026 at 08:56:34PM -0800, Kees Cook wrote:
> Enabling sanitizers for a given workload tends to be a progressive
> effort across each kind of misbehavior, and have different coverage
> properties. In particular, I'd like to have bounds checks trap without
> losing the warnings about shifts, but the only choices are to trap on
> shifts too, or not to enforce neither.

Thanks, this is a much more succinct summary of the problem.

> Add UBSAN_BOUNDS_TRAP, UBSAN_SHIFT_TRAP, UBSAN_DIV_ZERO_TRAP,
> UBSAN_BOOL_TRAP, and UBSAN_ENUM_TRAP, which each make one sanitizer trap
> while the others keep warning:
> 
> 	# CONFIG_UBSAN_TRAP is not set
> 	CONFIG_UBSAN_BOUNDS=y
> 	CONFIG_UBSAN_BOUNDS_TRAP=y
> 	CONFIG_UBSAN_SHIFT=y
> 
> UBSAN_TRAP=y still means that everything traps, and hides the new
> options, as WERROR hides DRM_WERROR. Like UBSAN_TRAP, they are
> unavailable with COMPILE_TEST, so allmodconfig is built as before. They
> need -fsanitize-trap=, which means Clang, or GCC 13 or later.
> 
> The other sanitizers get no such option: UBSAN_UNREACHABLE already
> panics, UBSAN_ALIGNMENT is deliberately kept from trapping, and
> UBSAN_INTEGER_WRAP is still marked BROKEN.
> 
> Have the new options and UBSAN_TRAP select a hidden UBSAN_ANY_TRAP,

This is definitely bike shedding but the ANY in the hidden symbol name
reads a little weird to me. Maybe UBSAN_CAN_TRAP or UBSAN_MAY_TRAP would
be a little clearer on first glance?

> which enables the decoding of Clang's traps on x86 and arm64. Enable the
> trap-only UBSAN_LOCAL_BOUNDS with UBSAN_BOUNDS_TRAP too, teach LKDTM
> about that option, and keep debug.config from trapping.
> 
> Tested in QEMU on x86_64 and arm64, with Clang 23 and GCC 16, using
> lib/test_ubsan.c, LKDTM's ARRAY_BOUNDS, FAM_BOUNDS, and PTR_BOUNDS, and
> a module that trips one sanitizer at a time. Each option makes only its
> own sanitizer trap. (Only Clang emitted an enum check, and
> UBSAN_DIV_ZERO needs GCC.) With UBSAN_TRAP=y, vmlinux is unchanged apart
> from LKDTM.
> 
> Written with an LLM's help.
> 
> Suggested-by: Nathan Chancellor <nathan@kernel.org>
> Link: https://lore.kernel.org/all/20261219000602.GB1622007@ax162/
> Signed-off-by: Kees Cook <kees@kernel.org>

Thanks, this feels much more idiomatic to me. From a high level
and Kbuild perspective:

Reviewed-by: Nathan Chancellor <nathan@kernel.org>

I assume with timing that this will be 7.6 material?

-- 
heers,
Nathan
