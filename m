Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262999;
	b=gGyJZLxB0VPvd2e9vCCYdZ4e4fuAbwbnnpXNNVC8qKvIKPbO4SGxwzES6xtNVoZWt6RZ
	 hSkDiBKGLTIAIUFPsdgc/6ApKYWQ/8AkpYIIkaKcdu9MCpsbkUrBK4EYx+9HOFxHCSFpY
	 Wz6OwaAWu0Eht6k0ptjsH1D/kSDhHuIPXmn8u6yIsLx635DfvM+M1M7mzBT6UrgekjeZC
	 3xOptY6aL4ZRh6ZRyahttooR6RxPeUkxHehpxOG2zKb6pIlSdvYGTu6pz3weHCf772kVV
	 JdfpuVfvbn59K8X68kKtxZ6zhoqmSurm5bcfg2abFT6DomYkACTjW9r+xNsP9kQM9jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262999;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M6sPa76falif2rBniksiPGmxPNPpZP87BZDMYrTjgFg=;
	b=DhjisoQK9RkvQQl5SdnDq6EDcD5VoaD9wejIx+Vvyj63KDrcuZA6RwhjGpSkM2AV4RjR
	 q20AuahZ68c2xmeNVVqKLX2vcYk9m21qIorIcJ0MbMzBpxnbebTVAWkxia08B+gaSXfT9
	 xWYICOuU9faCPMlVp0G+fI8cpA/Rm2v6u3QA7lpgaJ6eFrpVU9InHCPNj5EL4QAqTcM+8
	 8lPtGcLuiH6d+865Bwg7H3sDoSO+b5SH7xH8KwbjJtcnuPx4MfKq8B4eCkPcLOJOVr/If
	 TxYVtjSMT2O476uBYWbCElDh0l6yysC9qeh7MGz97AWzk63TA1dnTU3oT+K46acyr6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Z/Fg3W5A";
	arc=none smtp.remote-ip=95.215.58.86
Received: from mta1.migadu.com (out-86.mta1.migadu.com [95.215.58.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60C7606A329
	for <linux-hardening@vger.kernel.org>; Mon, 14 Dec 2026 15:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60C7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z/Fg3W5A
X-Envelope-To: linux-hardening@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9Us3Rl+YAiIMSCTC8lQmoWDT8QFgoZlVSPx3v5ZJyQw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797262995; v=1; x=1797867795;
 b=Z/Fg3W5AXYyD95bILN2LDmOvKBSTpttTDKZqidy+Nf+WrdQ9iWJ+KFnZTibg9+HqK4IBFXoG
 iVJqwRY15qYDHHX5rHUdkH74XUTEJXDxOp+pqee+GG4E7QduP4TNAiDgn+65g1/sHkyqMwIsnLc
 Elbv3s18juwiZYd8Na/wi4oc=
X-Envelope-To: linux-hardening@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 8c6ecd2fefbc4d8e;
	Mon, 14 Dec 2026 15:43:15 +0000
X-Mizu-Trace-ID: 8c6ecd2fefbc4d8e
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: David Laight <david.laight.linux@gmail.com>
Cc: Usama Arif <usama.arif@linux.dev>,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	kees@kernel.org,
	peterz@infradead.org,
	hpa@zytor.com,
	gustavoars@kernel.org,
	ardb@kernel.org,
	hca@linux.ibm.com,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	linux-hardening@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH v2 2/2] x86/kstack_erase: Use memset64() for large stack fills
Date: Mon, 14 Dec 2026 07:43:06 -0800
Message-ID: <20261214154307.1884525-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207193524.6bdda201@pumpkin>
References: 
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 7 Dec 2026 19:35:24 +0000 David Laight <david.laight.linux@gmail.com> wrote:

> On Mon, 23 Nov 2026 09:46:39 -0800
> Usama Arif <usama.arif@linux.dev> wrote:
> 
> > With KSTACK_ERASE, every return to user space poisons the part of the
> > task stack that was used since the previous return. The generic
> > __stackleak_poison() does that one word per loop iteration, so a syscall
> > that went 1-2 KiB deep pays for 128-256 separate stores. On Meta hosts
> > running many small VMs, stackleak_erase() accounts for about 1.5% of
> > non-idle host kernel cycles.
> > 
> > Override __stackleak_poison() on x86-64, as s390 already does, through
> > the hook added by commit 491a78663e03 ("stackleak: allow to specify arch
> > specific stackleak poison function"). Fill spans larger than 512 bytes
> > with memset64(), which is a single REP STOSQ, and keep the word loop for
> > shorter ones, where the startup cost of REP STOSQ does not pay off. REP
> > STOSQ starts to win at about 320 bytes on Cooper Lake and 430 bytes on
> > Zen 5c, so on both no span gets slower.
> 
> I've done a whole load more benchmarking since I last commented on this code.
> In all my tests 'rep stosq' beat the code loop (even one that writes twice
> as fast as yours) for all lengths on all the cpu I tested provided that the
> loop count is different from the previous value.

Hi David,

Thanks, I tried both suggestions in the kernel, in KVM guests on Zen 5c
and Cooper Lake and on a bare-metal Cooper Lake host, averaging each
kernel over 8 code placements.

memset64() for every length makes the short syscalls slower: getppid()
by 7.4% and epoll_wait() with a zero timeout by 3.7% on Zen 5c, and by
2.0% and 1.8% on Cooper Lake (2.9% and 1.7% on bare metal). The deep
ones (futex, Unix socket, procfs) do not change. In this mix about 60%
of returns poison only 64-128 bytes, and in the getppid() and
epoll_wait() loops three in four erases have the same length as the one
before, so the loop's exit is mostly predicted and 8-16 stores are
cheaper than starting REP STOSQ.

Rounding erase_low down to 64 bytes is safe, as the words below it are
already poison (apart from STACK_END_MAGIC on a new task's first erase,
which needs a CMOV). But it makes the fill longer, and on Zen 5c it
pushes those 64-128 byte spans past the 128-byte step in your numbers:
getppid() got 20% slower than v2 (5.5% on bare-metal Cooper Lake).
Aligning only the REP STOSQ above 512 bytes gained nothing measurable.

So the numbers show that the current revision is best.


> Basically the branch misprediction cost ends up being larger than the
> setup cost for 'rep stosq'.
> 
> A quick summary.
> Ivy bridge (if anyone really cares):
> 	Abs max 16 bytes/clock.
> 	stosb:	0 to 3 bytes all cost ~10 clocks,
> 		4 to 80 bytes ~90 + 1/byte.
> 		then ~160 + 1/16 bytes for lengths (n + 0x40 + 0x10) extra
> 		bytes cost a clock each.
> 	stosq:	0 to 96 bytes all cost ~40 clocks.
> 		104 to 608 ~32 + 1/8 bytes.
> 		Larger, odd multiples of 32 are best at ~56 + 1/16 bytes
> 		+ ~6 clocks for each extra 8 bytes.
> 
> Haswell (erms):
> 	Abs max 32 bytes/clock, achieved for aligned buffers.
> 	Misaligned writes 20 bytes/clock for all alignments and both stos[bq].
> 	stosb is ~20 clocks faster than stosq for all lengths.
> 	(I've no idea why, I failed to note the actual cost.)
> 
> Kaby Lake (7th gen):
> 	32 bytes/clock for aligned buffers, 20 otherwise.
> 	stosq is the same as stosb.
> 	Lengths upto 128 bytes all cost ~40 clocks.
> 
> zen5:
> 	Max 64 bytes/clock (kernel code loop can do 16).
> 	stosq is 10 clocks slower than stosb for length 0.
> 	0 to 127 bytes, fixed cost ~24 clocks (lengths < 8 might be cheaper).
> 	>= 128 ~55 + 1/64 bytes, less 5 if the address and length are
> 	both multiples of 64, plus 5 if the transfer doesn't end on a 64 byte
> 	boundary (regardless of the start address alignment).
> 
> The quick summary is that 'rep stosq' wins for the first (and often
> second) memset() of a new length.
> For long lengths it is much faster if the destination is aligned.
> This isn't really a FSRM (or FSRS) feature - since they refer to short
> lengths and 'rep stosb' wins on Haswell.
> 
> (If anyone wants the test program I can send them a copy.)
> 

Yes please, could you send it.

Thanks,
Usama 

> For fast stack clearing you really do want do align the base address.
> Either by using the same 'magic value' for the stack limit or rounding up
> and ignoring that fact the the lowest word might not be cleared.
> (You might manage to use a CMOV to avoid the stack limit, but you don't
> really want a branch the might get mispredicted - costs 40 clocks....)
> 
> David
> 
> > 
> > stackleak_erase() is noinstr, so make memset64() __always_inline. With
> > KMSAN, x86 does not provide memset64() and the out-of-line lib/string.c
> > version would be called, so KMSAN kernels keep the generic loop.
> > 
> > In a Zen 5c KVM guest, stackleak_erase() got 32% cheaper per return to
> > user space (68 ns to 47 ns, scan included) over a futex, epoll, procfs
> > and Unix socket syscall mix. Same-vCPU futex wake/wait and Unix socket
> > sendmsg()/recvmsg() ping-pong round trips got about 6% faster.
> > 
> > Signed-off-by: Usama Arif <usama.arif@linux.dev>
> > ---
> >  arch/x86/include/asm/processor.h | 21 +++++++++++++++++++++
> >  arch/x86/include/asm/string_64.h |  2 +-
> >  2 files changed, 22 insertions(+), 1 deletion(-)
> > 
> > diff --git a/arch/x86/include/asm/processor.h b/arch/x86/include/asm/processor.h
> > index 77488ff5eb8c7c..3d205ae8566114 100644
> > --- a/arch/x86/include/asm/processor.h
> > +++ b/arch/x86/include/asm/processor.h
> > @@ -28,6 +28,7 @@ struct vm86;
> >  #include <asm/vmxfeatures.h>
> >  #include <asm/vdso/processor.h>
> >  #include <asm/shstk.h>
> > +#include <asm/string.h>
> >  
> >  #include <linux/personality.h>
> >  #include <linux/cache.h>
> > @@ -580,6 +581,26 @@ static __always_inline bool on_thread_stack(void)
> >  			       current_stack_pointer) < THREAD_SIZE;
> >  }
> >  
> > +#if defined(CONFIG_X86_64) && !defined(CONFIG_KMSAN)
> > +#define __stackleak_poison __stackleak_poison
> > +static __always_inline void __stackleak_poison(unsigned long erase_low,
> > +					       unsigned long erase_high,
> > +					       unsigned long poison)
> > +{
> > +	/* Short spans do not amortize the startup cost of REP STOSQ. */
> > +	if (erase_high <= erase_low + 512) {
> > +		while (erase_low < erase_high) {
> > +			*(unsigned long *)erase_low = poison;
> > +			erase_low += sizeof(unsigned long);
> > +		}
> > +		return;
> > +	}
> > +
> > +	memset64((u64 *)erase_low, poison,
> > +		 (erase_high - erase_low) / sizeof(u64));
> > +}
> > +#endif
> > +
> >  #ifdef CONFIG_PARAVIRT_XXL
> >  #include <asm/paravirt.h>
> >  #else
> > diff --git a/arch/x86/include/asm/string_64.h b/arch/x86/include/asm/string_64.h
> > index 2dae70c2b01465..73cc91254b1381 100644
> > --- a/arch/x86/include/asm/string_64.h
> > +++ b/arch/x86/include/asm/string_64.h
> > @@ -54,7 +54,7 @@ static inline void *memset32(uint32_t *s, uint32_t v, size_t n)
> >  }
> >  
> >  #define __HAVE_ARCH_MEMSET64
> > -static inline void *memset64(uint64_t *s, uint64_t v, size_t n)
> > +static __always_inline void *memset64(uint64_t *s, uint64_t v, size_t n)
> >  {
> >  	const auto s0 = s;
> >  	asm volatile (
> 
> 
