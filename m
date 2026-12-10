Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.220.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917633;
	b=C1FGvsMYfJ1+/bw3GlV7LLNcA/tk/bYjZ7/cpemMKro6kahDPFOsNzeu4x8BiU+4p+PT
	 WCbbTNTQBd4rcsTgavNoP/XCWi/qaXA+r/bZuaOLBS5NcOYrS3wwR+osgtmNmyUrM2Rwo
	 5SivtCjlUzlJiCqpdxdSnJaVBDnUyo0nkYC4KDxm8egqoh1LjGTyxxahf4fv14JMZUlvW
	 ew3q4zP32orFsdMlWQkVU+jCbyqVJcSNuxeA2LEVYO68B9NwGlb67Uh/OwA7ynD9VVkEv
	 XOoXXnnHtNdw1PG/6wvbQLpJcnH34hBojHhL2JleUbsgEelV2+yYo1TL1I3NmNi+JEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917633;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Lyrical-Interest:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qO5Q0NOD+Uh+RvendsaLyNBvRe1qZDU1hwp1/jdvRWU=;
	b=fPjRKflgaI/PdKCh0BNag2VtAxtlF77freG/MkoTwP0Pf4PqDj/PqAC/z93AcNiPxJfa
	 rhVbQCl2YTDPEz96KItUiwkwHckYhY0arta/g4uZloIaytKGP3U7wfeTuLZ+2TSfyDOmo
	 8smnpbxohBcXoguL8N3CmndtpLOEcyXXJEFqEQPjMyYX4L/qC4dCAgwHpIyLzN0o01ZHU
	 J5+bZQdnwCKuDM5S53N/crYjCvGf4lfN/tAVhnUKo5dAQJ2qISySpqhgjvrlijLp058e0
	 rGlTQa8+QWmlIerWVnV1oT1xy3elSVbeussAXCd7NSjq6+sMDuhHrdATexj6kR22C5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gotplt.org;
	spf=pass smtp.mailfrom=gotplt.org;
	dkim=pass header.d=gotplt.org header.i=@gotplt.org header.a=rsa-sha256 header.s=dreamhost header.b=dDoID9qu;
	arc=none smtp.remote-ip=23.83.220.43
Received: from crane.yew.relay.mailchannels.net (crane.yew.relay.mailchannels.net [23.83.220.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6D660A2617
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 15:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A6D660A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gotplt.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gotplt.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gotplt.org header.i=@gotplt.org header.a=rsa-sha256 header.s=dreamhost header.b=dDoID9qu
X-Sender-Id: dreamhost|x-authsender|siddhesh@gotplt.org
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id B48A58C2B17;
	Thu, 10 Dec 2026 15:47:04 +0000 (UTC)
Received: from pdx1-sub0-mail-a231.dreamhost.com (100-100-32-66.trex-nlb.outbound.svc.cluster.local [100.100.32.66])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id F3DDB8C3810;
	Thu, 10 Dec 2026 15:46:58 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|siddhesh@gotplt.org
X-MC-Relay: Good
X-MailChannels-SenderId: dreamhost|x-authsender|siddhesh@gotplt.org
X-MailChannels-Auth-Id: dreamhost
X-Lyrical-Interest: 0dad3e1472005fa5_1796917624514_4029466011
X-MC-Loop-Signature: 1796917624514:1371330104
X-MC-Ingress-Time: 1796917624514
Received: from pdx1-sub0-mail-a231.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.100.32.66 (trex/8.0.2);
	Thu, 10 Dec 2026 15:47:04 +0000
Received: from [192.168.8.195] (unknown [38.74.41.78])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: siddhesh@gotplt.org)
	by pdx1-sub0-mail-a231.dreamhost.com (Postfix) with ESMTPSA id 4jlcWz4kfTz105D;
	Thu, 10 Dec 2026 07:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gotplt.org;
	s=dreamhost; t=1796917618;
	bh=qO5Q0NOD+Uh+RvendsaLyNBvRe1qZDU1hwp1/jdvRWU=;
	h=Date:Subject:To:Cc:From:Content-Type:Content-Transfer-Encoding;
	b=dDoID9quFevWfqZs+m4OYHCJEjOUQNyh87ZbTB2l7IB7bSTh+dG9VHFuqM0ffNIdR
	 uYi70ZynsUtQb1iE2Vox9SVdjm+j9fXcQhalwy+YW3dMpcNdJfaliSC7VfpX4YlnqE
	 X8pYlvoYT6DX9Qk5WYIW3a/gHQ2kIitQE72wRnoTfT7bs4uO3sOVV0nuXYBwANcaOg
	 q58i9iROXTfgPqCJmOwPw+ilp0AawwlV406Ypw+3kSMDloU95Gw4T7UzM+qVQ9Qg7f
	 J+UGBCGIDAIePJgLz0GsX7DUhIbNFaI9mvhHGZYaTzoF2E48+Wq0bPkXfEUnqeytiv
	 Ev0hS2GTd7Cmw==
Message-ID: <2e6749af-430d-4429-a0f8-38b860f85c6d@gotplt.org>
Date: Thu, 10 Dec 2026 10:46:44 -0500
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v17 0/7] Introduce Kernel Control Flow Integrity ABI
 [PR107048]
To: Kees Cook <kees@kernel.org>,
 Andrea Pinski <andrew.pinski@oss.qualcomm.com>
Cc: Richard Biener <rguenther@suse.de>, Jeffrey Law
 <jefflaw@qti.qualcomm.com>, Joseph Myers <josmyers@redhat.com>,
 Jakub Jelinek <jakub@redhat.com>, Martin Uecker <uecker@tugraz.at>,
 Peter Zijlstra <peterz@infradead.org>, Ard Biesheuvel <ardb@kernel.org>,
 Jan Hubicka <hubicka@ucw.cz>, Uros Bizjak <ubizjak@gmail.com>,
 Richard Earnshaw <richard.earnshaw@arm.com>,
 Richard Sandiford <richard.sandiford@arm.com>,
 Marcus Shawcroft <marcus.shawcroft@arm.com>,
 Kyrylo Tkachov <kyrylo.tkachov@arm.com>, Kito Cheng <kito.cheng@gmail.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Andrew Waterman <andrew@sifive.com>,
 Jim Wilson <jim.wilson.gcc@gmail.com>, Juergen Christ
 <jchrist@linux.ibm.com>, Dan Li <ashimida.1990@gmail.com>,
 Sami Tolvanen <samitolvanen@google.com>,
 Ramon de C Valle <rcvalle@google.com>, Joao Moreira
 <joao@overdrivepizza.com>, Nathan Chancellor <nathan@kernel.org>,
 Bill Wendling <morbo@google.com>,
 Osterlund Sebastian <sebastian.osterlund@intel.com>,
 Constable Scott D <scott.d.constable@intel.com>, gcc-patches@gcc.gnu.org,
 linux-hardening@vger.kernel.org
References: <20261005154028.out.839-kees@kernel.org>
Content-Language: en-US
From: Siddhesh Poyarekar <siddhesh@gotplt.org>
Autocrypt: addr=siddhesh@gotplt.org; keydata=
 xsBNBFMAZNMBCACeatEKl6YY9iEVxzS64bPbvJsA1mLE2XFWmKXyYzm58dFqPMa0OQQTKCxj
 FCOrc+LD2KtmypttcahKnk5Lk1lNU/lV2hCuR7jJ37sL+/TFQuMMgsLPED6XU4/AYK3VUJvg
 GYLBnMVfpAGYLB5rnPvhFNx0r2KItO/CfiSEyD4g1Wu26SUAXGOp5hbSyBRGhju+8YJlhHBB
 jn3vZfw7IpwAWDVjK0crqMhGDXoZwK+ADUFY5NERAkT3Lb7d11F6+W4558WQZCYIWa3rZ62d
 986OE7+7xKmJUcLLWvlv5spgUmvotZ4DMzaKba+waY5ygXdGIpm5seVIEUCTaBIe6QVLABEB
 AAHNKFNpZGRoZXNoIFBveWFyZWthciA8c2lkZGhlc2hAZ290cGx0Lm9yZz7CwHgEEwECACIF
 Ale0y0wCGwMGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAAoJEHnEPfvxzyGHUggIAJtLMvzH
 jRQi/Dg6oSMUMPtH7oEmgnk482dC4MGNl/bCtUV7VVIAtEN5TGvHxk1EKBNqj49Q+mZjef82
 iluW1RbXRY6+72yZ380yUC41SY+2hVOurJ//h3nvE+YHfO7QjV97yhIegc1kdwArVtgNNApL
 xj5Nc2epT824uaSznVhwyAS2OIHFLmiMYuIW338uXVEug1XKBHwJ9MppVblk4zapc9fRGvRG
 72ivbTGXNgcza+Kkx1IdA0XB2dEQaAE1XR0FOshKtpeSDRERwZ17+rRT8EjmkRsR7qm1uvPS
 NW7wMTtlj8ox/XuSyG0Coy1NRgqe5bi53ha1kBoKlLaxvyXOwE0EUwBk0wEIAKELSISlJ9rz
 3tSBPNkpyqwIPn4//ZBuENJQfIWIWYM9r72sBRHZgiilsN7K7g6Ea7vLUVgv5+WInE4PWFQa
 qUSbMubTjshnaIAIeSU0rslwRRqu2B9HmS8marB+UYdQ+MsPVEInrB8uroFf8Jh7h+2Oqs2M
 KUMsayoFyQkVtwh3HI/AMTkmK6iun3AikOK+J9WLQx2Qqf+fLjY5/ZIjbowbd8GK3B4h4kUP
 beUI5TNg6xcKVyxVPMy8HazfaDwlUHfh07K0UFWtaFuw9v3tlaieOTLH0D0cBXyYTAqgs7C6
 6cytxw+Qr6/+uHa8MMREDQwTEEwwick3h0h+vIhCsV0AEQEAAcLAXwQYAQIACQIbDAUCVOqz
 3wAKCRB5xD378c8hh/UzB/0Q13oL/aS8km9sXOa8M1roQ69NUpqpMEOGBWO5naK8wZ2QKh4D
 05DfNa7yT5FgPLI+a4kdOgWbW2fiE/wMYOMivjoFveOdlzPpsew6n2q5/cvopspriCGJWozT
 kwv1dv9gfTKB7dDJt+ICdabp7aohvNi5xeZgM4GxCiO1rfr0Jn7NAR3L5tpQsVD4eDTa9jg0
 qq/EiF+uLQH82D6bsxtS/Xre7b/sTKK3jE6sthui64w7F3X5M1qwk8XCsqCNA1Z2c+zWkLGH
 4ZeB/Rrxapu0H0/TAhBBtbDo665GaRb3NSKzG4rJSjXSEQc4rna/Y7/s3c9uB0yjdyXX08mn HzVO
In-Reply-To: <20261005154028.out.839-kees@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Kees,

Do you have an updated patchset that you can post? It would be good to 
have kCFI support in gcc 17.

Thanks,
Sid

On 2026-10-05 11:40, Kees Cook wrote:
> Hi,
> 
> This series implements[1][2] the Linux Kernel Control Flow Integrity
> ABI, which provides a function prototype based forward edge control flow
> integrity protection by instrumenting every indirect call to check for
> a hash value before the target function address. If the hash at the call
> site and the hash at the target do not match, execution will trap.
> 
> Regarding the recent AI policy[3], I appear to be compliant, though the
> use of the Assisted-by tag doesn't distinguish between the human code and
> the AI-assisted work in a single patch. I used LLMs to help me research
> the GCC codebase, debug crashes, minimize PoCs, generate test cases,
> construct and run my multiple architecture build and test orchestration,
> and perform code reviews. Based on the feedback from Cauldron[4], I've
> included the tag on every patch that carries tests.
> 
> As before, I'd really like to be in a position where more people can
> test with GCC snapshots, etc, and there can be some follow-up patches
> if(when) people find issues. It sounded like Andrea and Jeff were going
> to hopefully get this landed in the next month? *cross fingers*
> 
> Thanks!
> 
> -Kees
> 
> Changes since v16[5]:
> 
>   - Rebase to latest master.
>   - Use the target's long double mangling (from targetm.mangle_type)
>     in the typeinfo selftest and gcc.dg test instead of hard-coding "e".
>     (Reported by Juergen Christ; fix suggested by Andrea Pinski and Jakub
>     Jelinek.)
>   - RISC-V: use the pointer mode (:P) for the KCFI call patterns' address
>     operands, which silences genrecog's "missing mode" warnings without
>     hard-coding DImode. (Follow-up to Jeff Law's v2 and v12 feedback.)
>   - ARM: fix a scan-assembler-not in kcfi-call-sharing.c that could never
>     match, and make it also catch a single call using the wrong type ID.
>   - Require the lto effective target in kcfi-lto-offset.c, so it is
>     UNSUPPORTED rather than failing when GCC is built without LTO.
>   - AArch64: drop an unused kcfi_emit_trap_with_section prototype.
>   - AArch64: give the KCFI call patterns their real length (28 bytes, up
>     to 36 for sibcalls with SLS hardening). They were counted as 4 bytes,
>     so a conditional branch over many KCFI calls could be out of range.
>   - Use a volatile function pointer in kcfi-trap-encoding.c so its call
>     stays indirect (and KCFI-checked) when the testsuite is run at -O2.
>   - Don't mangle top-level qualifiers on pointer parameters ("int *const
>     p", "int *restrict p") or on anonymous-typedef parameters into the
>     type-id: they are not part of the function type, and Clang drops them.
>     Such functions trapped when called through compatible pointer types
>     like "void (*)(int *)". This changes their type-ids to match Clang.
>   - Add mangling tests for bool and for restrict below the top level
>     (with the qualifier order), with expected strings checked against
>     Clang.
>   - Fix tail merging combining indirect calls that get different KCFI
>     checks: calls through members of a union share one pointer value.
> 
> [1] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=107048
> [2] https://github.com/KSPP/linux/issues/369
> [3] https://gcc.gnu.org/ai-policy.html
> [4] https://outflux.net/slides/2026/cauldron/gcc-kcfi.pdf
> [5] https://inbox.sourceware.org/gcc-patches/20260902164928.stay.466-kees@kernel.org/
> 
> Kees Cook (7):
>    kcfi: Introduce KCFI typeinfo mangling API
>    kcfi: Add core Kernel Control Flow Integrity infrastructure
>    kcfi: Add regression test suite
>    x86: Add x86_64 Kernel Control Flow Integrity implementation
>    aarch64: Add AArch64 Kernel Control Flow Integrity implementation
>    arm: Add ARM 32-bit Kernel Control Flow Integrity implementation
>    riscv: Add RISC-V Kernel Control Flow Integrity implementation
> 
>   gcc/kcfi.h                                    |   71 ++
>   gcc/kcfi.cc                                   |  650 ++++++++++
>   gcc/config/aarch64/aarch64-protos.h           |    3 +
>   gcc/config/arm/arm-protos.h                   |    4 +
>   gcc/config/i386/i386-protos.h                 |    2 +-
>   gcc/config/i386/i386.h                        |    3 +-
>   gcc/config/riscv/riscv-protos.h               |    3 +
>   gcc/config/aarch64/aarch64.md                 |   66 +
>   gcc/config/arm/arm.md                         |   62 +
>   gcc/config/i386/i386.md                       |   63 +-
>   gcc/config/riscv/riscv.md                     |   76 +-
>   gcc/config/aarch64/aarch64.cc                 |  127 ++
>   gcc/config/arm/arm.cc                         |  217 +++-
>   gcc/config/i386/i386-expand.cc                |   28 +-
>   gcc/config/i386/i386.cc                       |  210 +++-
>   gcc/config/riscv/riscv.cc                     |  199 +++
>   gcc/doc/extend.texi                           |  141 +++
>   gcc/doc/invoke.texi                           |  141 +++
>   gcc/doc/tm.texi                               |   32 +
>   .../gcc.dg/kcfi-compat/kcfi-compat.exp        |   87 ++
>   gcc/testsuite/gcc.dg/kcfi/kcfi.exp            |   51 +
>   gcc/testsuite/lib/target-supports.exp         |   14 +
>   .../gcc.dg/builtin-typeinfo-bitint.c          |   82 ++
>   gcc/testsuite/gcc.dg/builtin-typeinfo-c23.c   |   72 ++
>   .../gcc.dg/builtin-typeinfo-errors.c          |   28 +
>   gcc/testsuite/gcc.dg/builtin-typeinfo-fixed.c |   58 +
>   gcc/testsuite/gcc.dg/builtin-typeinfo.c       |  429 +++++++
>   .../gcc.dg/kcfi-compat/kcfi-indirect-1.h      |   26 +
>   .../gcc.dg/kcfi-compat/kcfi-indirect-1_main.c |   22 +
>   .../gcc.dg/kcfi-compat/kcfi-indirect-1_x.c    |   43 +
>   .../gcc.dg/kcfi-compat/kcfi-indirect-1_y.c    |   40 +
>   .../gcc.dg/kcfi/kcfi-aarch64-branch-range.c   |   29 +
>   .../gcc.dg/kcfi/kcfi-aarch64-ilp32.c          |    7 +
>   .../kcfi/kcfi-aarch64-insn-length-sls.c       |   32 +
>   .../gcc.dg/kcfi/kcfi-aarch64-insn-length.c    |   38 +
>   gcc/testsuite/gcc.dg/kcfi/kcfi-adjacency.c    |  142 +++
>   gcc/testsuite/gcc.dg/kcfi/kcfi-arm-fixed-ip.c |   15 +
>   .../gcc.dg/kcfi/kcfi-arm-fixed-r12.c          |   15 +
>   .../gcc.dg/kcfi/kcfi-arm-sibcall-r3.c         |   50 +
>   gcc/testsuite/gcc.dg/kcfi/kcfi-asm-name.c     |   16 +
>   gcc/testsuite/gcc.dg/kcfi/kcfi-basics.c       |  168 +++
>   gcc/testsuite/gcc.dg/kcfi/kcfi-call-sharing.c |   95 ++
>   .../gcc.dg/kcfi/kcfi-cold-partition.c         |  126 ++
>   .../gcc.dg/kcfi/kcfi-complex-addressing.c     |  206 ++++
>   .../gcc.dg/kcfi/kcfi-direct-call-shapes.c     |   36 +
>   .../gcc.dg/kcfi/kcfi-ipa-robustness.c         |   54 +
>   gcc/testsuite/gcc.dg/kcfi/kcfi-lto-offset.c   |   27 +
>   .../gcc.dg/kcfi/kcfi-move-preservation.c      |  138 +++
>   .../gcc.dg/kcfi/kcfi-no-sanitize-inline.c     |  100 ++
>   gcc/testsuite/gcc.dg/kcfi/kcfi-no-sanitize.c  |   41 +
>   .../gcc.dg/kcfi/kcfi-offset-validation.c      |   40 +
>   .../gcc.dg/kcfi/kcfi-patchable-entry-only.c   |   64 +
>   .../gcc.dg/kcfi/kcfi-patchable-incompatible.c |    7 +
>   .../gcc.dg/kcfi/kcfi-patchable-large.c        |   57 +
>   .../gcc.dg/kcfi/kcfi-patchable-medium.c       |   63 +
>   .../gcc.dg/kcfi/kcfi-patchable-prefix-only.c  |   64 +
>   .../gcc.dg/kcfi/kcfi-qualified-params.c       |   58 +
>   gcc/testsuite/gcc.dg/kcfi/kcfi-riscv-32bit.c  |    7 +
>   .../gcc.dg/kcfi/kcfi-riscv-fixed-t1.c         |    7 +
>   .../gcc.dg/kcfi/kcfi-riscv-fixed-t2.c         |    7 +
>   .../gcc.dg/kcfi/kcfi-riscv-fixed-t3.c         |    7 +
>   gcc/testsuite/gcc.dg/kcfi/kcfi-runtime.c      |  276 +++++
>   gcc/testsuite/gcc.dg/kcfi/kcfi-tail-calls.c   |  144 +++
>   .../gcc.dg/kcfi/kcfi-tail-merge-run.c         |   54 +
>   gcc/testsuite/gcc.dg/kcfi/kcfi-tail-merge.c   |   36 +
>   .../gcc.dg/kcfi/kcfi-trap-encoding.c          |   89 ++
>   .../gcc.dg/kcfi/kcfi-trap-section-per-func.c  |   23 +
>   gcc/testsuite/gcc.dg/kcfi/kcfi-trap-section.c |   29 +
>   gcc/testsuite/gcc.dg/kcfi/kcfi-x86-32bit.c    |    7 +
>   gcc/testsuite/gcc.dg/kcfi/kcfi-x86-arity.c    |   93 ++
>   .../gcc.dg/kcfi/kcfi-x86-endbr-collision.c    |   55 +
>   .../gcc.dg/kcfi/kcfi-x86-fixed-r10.c          |    7 +
>   .../gcc.dg/kcfi/kcfi-x86-fixed-r11.c          |    7 +
>   .../gcc.dg/kcfi/kcfi-x86-retpoline-r11.c      |   40 +
>   gcc/testsuite/gcc.dg/pch/kcfi-1.c             |   50 +
>   gcc/testsuite/gcc.dg/pch/kcfi-1.hs            |   20 +
>   gcc/Makefile.in                               |    3 +
>   gcc/c-family/c-common.h                       |    1 +
>   gcc/flag-types.h                              |    2 +
>   gcc/gimple.h                                  |   22 +
>   gcc/kcfi-typeinfo.h                           |   31 +
>   gcc/selftest.h                                |    1 +
>   gcc/c-family/c-attribs.cc                     |   17 +-
>   gcc/c-family/c-common.cc                      |    2 +
>   gcc/c/c-parser.cc                             |   72 ++
>   gcc/common.opt                                |    8 +
>   gcc/df-scan.cc                                |    7 +
>   gcc/doc/tm.texi.in                            |   12 +
>   gcc/final.cc                                  |   17 +
>   gcc/kcfi-typeinfo.cc                          | 1071 +++++++++++++++++
>   gcc/opts.cc                                   |    5 +-
>   gcc/rtl.def                                   |    6 +
>   gcc/rtlanal.cc                                |    5 +
>   gcc/selftest-run-tests.cc                     |    1 +
>   gcc/target.def                                |   39 +
>   gcc/toplev.cc                                 |   12 +
>   gcc/tree-inline.cc                            |   10 +
>   gcc/tree-ssa-tail-merge.cc                    |    6 +
>   gcc/varasm.cc                                 |   44 +-
>   99 files changed, 7034 insertions(+), 56 deletions(-)
>   create mode 100644 gcc/kcfi.h
>   create mode 100644 gcc/kcfi.cc
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi-compat/kcfi-compat.exp
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi.exp
>   create mode 100644 gcc/testsuite/gcc.dg/builtin-typeinfo-bitint.c
>   create mode 100644 gcc/testsuite/gcc.dg/builtin-typeinfo-c23.c
>   create mode 100644 gcc/testsuite/gcc.dg/builtin-typeinfo-errors.c
>   create mode 100644 gcc/testsuite/gcc.dg/builtin-typeinfo-fixed.c
>   create mode 100644 gcc/testsuite/gcc.dg/builtin-typeinfo.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi-compat/kcfi-indirect-1.h
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi-compat/kcfi-indirect-1_main.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi-compat/kcfi-indirect-1_x.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi-compat/kcfi-indirect-1_y.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-aarch64-branch-range.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-aarch64-ilp32.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-aarch64-insn-length-sls.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-aarch64-insn-length.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-adjacency.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-arm-fixed-ip.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-arm-fixed-r12.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-arm-sibcall-r3.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-asm-name.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-basics.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-call-sharing.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-cold-partition.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-complex-addressing.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-direct-call-shapes.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-ipa-robustness.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-lto-offset.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-move-preservation.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-no-sanitize-inline.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-no-sanitize.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-offset-validation.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-patchable-entry-only.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-patchable-incompatible.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-patchable-large.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-patchable-medium.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-patchable-prefix-only.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-qualified-params.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-riscv-32bit.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-riscv-fixed-t1.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-riscv-fixed-t2.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-riscv-fixed-t3.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-runtime.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-tail-calls.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-tail-merge-run.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-tail-merge.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-trap-encoding.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-trap-section-per-func.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-trap-section.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-32bit.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-arity.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-endbr-collision.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-fixed-r10.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-fixed-r11.c
>   create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-retpoline-r11.c
>   create mode 100644 gcc/testsuite/gcc.dg/pch/kcfi-1.c
>   create mode 100644 gcc/testsuite/gcc.dg/pch/kcfi-1.hs
>   create mode 100644 gcc/kcfi-typeinfo.h
>   create mode 100644 gcc/kcfi-typeinfo.cc
> 

