Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672129;
	b=YgNDJ55qhhzq9G2T87EzpPq7wJLM/ACAPOMJs0kIiRZa+VibKOGlY8pf3/VMO53BKbcG
	 pKB/iy8hIRlM5thfz7vKJRhluE7xIKdb/ZFFZtOnva7yFygOtU+vJpL9ymaV99LZQ3MoH
	 AOV/7P3EL4IKGyQoVUjBsx7Ji+W8GtfP6TsMZW1M5gwnesP+IsJ62urBJO02I5LCuYGxZ
	 Xc0h9yMHqZ0k77M6EY3m0oareIFT/ZDD02qV+19M5YY3j0dkYaYGDm94Lr2UqtljgBtUQ
	 r2dLbGtTDrvIKrsNLBxgXvN29SKOuAsKoTsS9QAD7TLh28dyNh2VEgmb3FyAXHLC2rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bbWJ28CDur/2mpak0wqvty2Z0ksCjEcsq1zc0S6RbEA=;
	b=JXpuWMwAtv5bOJVxLjL0WEEoYiWVxgXRlpYzwLwPPzkVFMYV25Pa7uzx52jAKEykiwLl
	 Mu0pdffL74q2cBj3eESKwaMPM01PHxHMXmSyi9ISMfKHYfoGhF34u/jyZDL9YFvi8JYEy
	 BmY53N3mQ/ugrtA3iJrOcOff97VAW0s77O94xfzI+QH3aJKBahVjjLo2wI42Ed68JGa5R
	 rmj+Ul9wl4GkpWzQnzONfDDlw4L+Aed8ivsap6iYlArW2RWApgUOBQKtqoOOTKgjo214j
	 xCWF+rTwT2/fZh7SSzTOr8lukEzyhsMHtfIHG+p7OGjNZ+BROdN6oHGlCS/XQJLY1IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VWO9v3LJ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097E4606A32D
	for <linux-hardening@vger.kernel.org>; Mon,  7 Dec 2026 19:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097E4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VWO9v3LJ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso24964465e9.2
        for <linux-hardening@vger.kernel.org>; Mon, 07 Dec 2026 11:35:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672126; x=1797276926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bbWJ28CDur/2mpak0wqvty2Z0ksCjEcsq1zc0S6RbEA=;
        b=VWO9v3LJT2a/NOS03H5Ir7lwQUaCWX02fTuI3hfe6aj6rphRTayvcrjJ9cnXoLYbjP
         abVripozKxpby8mkrk/kkbgCO58kcRxtOhbyPlDYuvjEjSbwXQdz0+oq+LgTV2LL9TGH
         N0JIWAtIczOkIDPSDowHGciQu0c9ReAs9zjGe8kAU0+3Yr6NvTRXB9DQ/byqWSDyJhZr
         J5IWglvTsbiPZfHWFTNbnzFncM+JqtsbC+NuqJjic3ButUL8KT/r0pU0sQmhDDSQzheg
         40A328NCD2Iy4UKaQ3fwQ+BmPButM9EVi3041S3E0huCMbsA6qlzvcAyia47MjQw0I4t
         Y0Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672126; x=1797276926;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bbWJ28CDur/2mpak0wqvty2Z0ksCjEcsq1zc0S6RbEA=;
        b=uu71Fy0ATNjf/bMdE8X9zmN6oEjktG5opybjVRVrC/1cIoduxYm3RwYpVM+7XYqtjI
         0rTZGFntAT+GrLXOtqDhYrEYcw6r5FL07pbSpqOPQeIobnSGaVZ/HvqaoZLElMNrZDlq
         /eVVhLB6bRMjie+dFNoA5eZOFI4gmfIv8KCgYGSldFz4R4860VspoEQ6JmyfBPlgmUWw
         G8tuLBPqwfxRZJfurKzHk82qcFZ8Ccga57+QUEZYxaJCyMVr06P5Wt2wN6xNib8Mq/Kt
         kfBzg31Jiopz/ooYSuyhcuGaMlm1QJAH+Cy2B0rv11cUS3ZQ/KhGO4ZngBygGlluRpOk
         5FgQ==
X-Forwarded-Encrypted: i=1; AL+hErFre5B/4k5hCffNJ+7bQKLcduhPIasYssIdwWqJ4N12s6Y1RRxyobzFtpWFFCDb12cBOXFtPKiZ+UAFGWNAEcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8P5hlQtXHi2ErX/1SeQL0TALmwyYVS8F6BrmW3asU7FVq0x+/l
	rkPKy+/brMyYr4TmwLMG7n3H5MN9V4MSrFujwbrCEqc/lP/TjMDUnLbG
X-Gm-Gg: AZFdTZcw8eHbycYwYcrmobz3HXF0RKMPCGI9Skw+LT744L9sFNYjp+G/iFPXvBAewvL
	/XfQdrxIXBA2AzyvWhOJZESXqm+C5WmEQ4bF8ELF5BmLAP+ZAhQUq9vPiVVQ7Jamk4ylZBn26d/
	0veryiz7UEQqze2AoVipo8f86RdJ9CsSRr4eGh/q+xWkQAgi7NKPAsZbVPRtoNIZ6N8icVJVqRH
	YeSydTYNUthgTa02ThVnEeS7WIZkK82ZywcpC/NwLzELsEzgbTlundzuUMbRhV2Ci6Pl8/WU/f6
	2nBfvcfF7gdmVRTwd1gADWcU42OCPA1rc/ob2++YeTZ2tVcAVanI/XSAELRikFR5SU4zQD2MjUo
	MaJumWVcww1mD3mPpnuZuDPYCHYd5+nZcsnivVDTt+fhKM4HQNTZKvyvkt80qvQFqSzvRrHx4gN
	wl3ln6iXWnoutUhbz4ItP6tZ2R/Wa5JRoVriCaxd4zJ36WJRo8Avy0w4coQSlv7VHK3yVkHTevt
	SAo+QAe91jMZb199KAsH+P8pFXSen7peBQr/5uYXnIvo/NAc0TJRoshMZaudHPfyi80qxW0T/Pp
	pz27kLKcpfJFXPTjdaVYqiKYnwVTBM3J+Wnu6bcESOC39J1g/mP0JZVFOFdxgQdj
X-Received: by 2002:a05:600c:c8c:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bbeb8cafb8mr222538965e9.25.1796672126155;
        Mon, 07 Dec 2026 11:35:26 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07464e5asm3578555e9.5.2026.12.07.11.35.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:35:25 -0800 (PST)
Date: Mon, 7 Dec 2026 19:35:24 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, kees@kernel.org,
 peterz@infradead.org, hpa@zytor.com, gustavoars@kernel.org,
 ardb@kernel.org, hca@linux.ibm.com, nathan@kernel.org,
 ndesaulniers@google.com, morbo@google.com, justinstitt@google.com,
 linux-hardening@vger.kernel.org, llvm@lists.linux.dev,
 linux-kernel@vger.kernel.org, riel@surriel.com, shakeel.butt@linux.dev,
 kernel-team@meta.com, rkeilty@meta.com, atish.patra@linux.dev,
 dgreid@meta.com
Subject: Re: [PATCH v2 2/2] x86/kstack_erase: Use memset64() for large stack
 fills
Message-ID: <20261207193524.6bdda201@pumpkin>
In-Reply-To: <20261123174703.133167-3-usama.arif@linux.dev>
References: <20261123174703.133167-1-usama.arif@linux.dev>
	<20261123174703.133167-3-usama.arif@linux.dev>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 23 Nov 2026 09:46:39 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> With KSTACK_ERASE, every return to user space poisons the part of the
> task stack that was used since the previous return. The generic
> __stackleak_poison() does that one word per loop iteration, so a syscall
> that went 1-2 KiB deep pays for 128-256 separate stores. On Meta hosts
> running many small VMs, stackleak_erase() accounts for about 1.5% of
> non-idle host kernel cycles.
> 
> Override __stackleak_poison() on x86-64, as s390 already does, through
> the hook added by commit 491a78663e03 ("stackleak: allow to specify arch
> specific stackleak poison function"). Fill spans larger than 512 bytes
> with memset64(), which is a single REP STOSQ, and keep the word loop for
> shorter ones, where the startup cost of REP STOSQ does not pay off. REP
> STOSQ starts to win at about 320 bytes on Cooper Lake and 430 bytes on
> Zen 5c, so on both no span gets slower.

I've done a whole load more benchmarking since I last commented on this code.
In all my tests 'rep stosq' beat the code loop (even one that writes twice
as fast as yours) for all lengths on all the cpu I tested provided that the
loop count is different from the previous value.
Basically the branch misprediction cost ends up being larger than the
setup cost for 'rep stosq'.

A quick summary.
Ivy bridge (if anyone really cares):
	Abs max 16 bytes/clock.
	stosb:	0 to 3 bytes all cost ~10 clocks,
		4 to 80 bytes ~90 + 1/byte.
		then ~160 + 1/16 bytes for lengths (n + 0x40 + 0x10) extra
		bytes cost a clock each.
	stosq:	0 to 96 bytes all cost ~40 clocks.
		104 to 608 ~32 + 1/8 bytes.
		Larger, odd multiples of 32 are best at ~56 + 1/16 bytes
		+ ~6 clocks for each extra 8 bytes.

Haswell (erms):
	Abs max 32 bytes/clock, achieved for aligned buffers.
	Misaligned writes 20 bytes/clock for all alignments and both stos[bq].
	stosb is ~20 clocks faster than stosq for all lengths.
	(I've no idea why, I failed to note the actual cost.)

Kaby Lake (7th gen):
	32 bytes/clock for aligned buffers, 20 otherwise.
	stosq is the same as stosb.
	Lengths upto 128 bytes all cost ~40 clocks.

zen5:
	Max 64 bytes/clock (kernel code loop can do 16).
	stosq is 10 clocks slower than stosb for length 0.
	0 to 127 bytes, fixed cost ~24 clocks (lengths < 8 might be cheaper).
	>= 128 ~55 + 1/64 bytes, less 5 if the address and length are
	both multiples of 64, plus 5 if the transfer doesn't end on a 64 byte
	boundary (regardless of the start address alignment).

The quick summary is that 'rep stosq' wins for the first (and often
second) memset() of a new length.
For long lengths it is much faster if the destination is aligned.
This isn't really a FSRM (or FSRS) feature - since they refer to short
lengths and 'rep stosb' wins on Haswell.

(If anyone wants the test program I can send them a copy.)

For fast stack clearing you really do want do align the base address.
Either by using the same 'magic value' for the stack limit or rounding up
and ignoring that fact the the lowest word might not be cleared.
(You might manage to use a CMOV to avoid the stack limit, but you don't
really want a branch the might get mispredicted - costs 40 clocks....)

David

> 
> stackleak_erase() is noinstr, so make memset64() __always_inline. With
> KMSAN, x86 does not provide memset64() and the out-of-line lib/string.c
> version would be called, so KMSAN kernels keep the generic loop.
> 
> In a Zen 5c KVM guest, stackleak_erase() got 32% cheaper per return to
> user space (68 ns to 47 ns, scan included) over a futex, epoll, procfs
> and Unix socket syscall mix. Same-vCPU futex wake/wait and Unix socket
> sendmsg()/recvmsg() ping-pong round trips got about 6% faster.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  arch/x86/include/asm/processor.h | 21 +++++++++++++++++++++
>  arch/x86/include/asm/string_64.h |  2 +-
>  2 files changed, 22 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/include/asm/processor.h b/arch/x86/include/asm/processor.h
> index 77488ff5eb8c7c..3d205ae8566114 100644
> --- a/arch/x86/include/asm/processor.h
> +++ b/arch/x86/include/asm/processor.h
> @@ -28,6 +28,7 @@ struct vm86;
>  #include <asm/vmxfeatures.h>
>  #include <asm/vdso/processor.h>
>  #include <asm/shstk.h>
> +#include <asm/string.h>
>  
>  #include <linux/personality.h>
>  #include <linux/cache.h>
> @@ -580,6 +581,26 @@ static __always_inline bool on_thread_stack(void)
>  			       current_stack_pointer) < THREAD_SIZE;
>  }
>  
> +#if defined(CONFIG_X86_64) && !defined(CONFIG_KMSAN)
> +#define __stackleak_poison __stackleak_poison
> +static __always_inline void __stackleak_poison(unsigned long erase_low,
> +					       unsigned long erase_high,
> +					       unsigned long poison)
> +{
> +	/* Short spans do not amortize the startup cost of REP STOSQ. */
> +	if (erase_high <= erase_low + 512) {
> +		while (erase_low < erase_high) {
> +			*(unsigned long *)erase_low = poison;
> +			erase_low += sizeof(unsigned long);
> +		}
> +		return;
> +	}
> +
> +	memset64((u64 *)erase_low, poison,
> +		 (erase_high - erase_low) / sizeof(u64));
> +}
> +#endif
> +
>  #ifdef CONFIG_PARAVIRT_XXL
>  #include <asm/paravirt.h>
>  #else
> diff --git a/arch/x86/include/asm/string_64.h b/arch/x86/include/asm/string_64.h
> index 2dae70c2b01465..73cc91254b1381 100644
> --- a/arch/x86/include/asm/string_64.h
> +++ b/arch/x86/include/asm/string_64.h
> @@ -54,7 +54,7 @@ static inline void *memset32(uint32_t *s, uint32_t v, size_t n)
>  }
>  
>  #define __HAVE_ARCH_MEMSET64
> -static inline void *memset64(uint64_t *s, uint64_t v, size_t n)
> +static __always_inline void *memset64(uint64_t *s, uint64_t v, size_t n)
>  {
>  	const auto s0 = s;
>  	asm volatile (

