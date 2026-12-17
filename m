Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490420;
	b=TQUC2SoQ10TJB2RsxFmgPfgqQw0up70FTE9WjxUJsEhtqvA4m6zfHhdhciVnCMBd8AUT
	 pi7BwxRz3WKZNqObKTYvkfpEEfewYOFgs+VXNfCwmH0cydArv1qTjFruFGgOPEJxA37ec
	 QJJq5VZ6uxD8afcWpbb+mzezdp54E6cnMM6kC60rulMAnQJpSjQ4HEKHBcH3yeOtgYuIQ
	 UI824iy4K0Z5cP0FFIGum16E91Ur0fSZXXXc5p2IHQGlmJzXkAqrM9N473/i/DF+XY3ph
	 z56rntHTSb/GZ6uZYavyj+67e6+m+6xOvb8EZHHLyMLrXt7HWu4Ei1UHT2a/LxKEzZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=pCiawEVKIO2daBtudN7PlvOGcaZ9XMT19eE/7P1ObNs=;
	b=sa6I6rbbXytLtTjX1CTHS8EwoQN7wtPGxrwM4wPh4BCLkGUgDsyDOuu4JsPx4BZZh0Yp
	 B/IV1nv3NnipVbEC9YqugZqX0FpUr9J4o3cdGKry3Q1rID0fP3ufkzpIa3tKZ9Jt1kHvX
	 2bz/7DQraGnwiPAzereKeFZ0PwgXyeHvhwLG8RL7fCwnt6sxnOA1eP/IpdY7obVZNtIdZ
	 nhl71JJ5P2tRTuraDHoCiS9wwaYME7W7fGnz3C19ybACtI+Hh7LFyTV68wAHXAlJR2wMc
	 B+i35lMYr+ZJ9RhN43+6aOafqD35Mc/7uAoNqw8SgsRpyuAtGrHXsBBZRf4HpH36SDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aP8kLpar;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE16606A326
	for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 06:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aP8kLpar
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38F81F00936;
	Thu, 17 Dec 2026 06:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490419;
	bh=pCiawEVKIO2daBtudN7PlvOGcaZ9XMT19eE/7P1ObNs=;
	h=From:To:Cc:Subject:Date;
	b=aP8kLpar6FOkKwPiCPBBrH3GA2kk8XUuLSaxKmY/6TgvZorN1PnYv4KbnhOWi8DjI
	 2zOAHDJUz6IlWrdYmqVZBVeQgT6EhNO8sr/sAGecpjO6qUnsZ1viTtMEgzwkbKUwYr
	 CBO+WBpE7in8ehqlqOD6bP9TmunkE8G+nnkpumj5adTJoSbU0Vf0oWxbpTqkkt8+ZL
	 g8w0/eNwV38Poem/owk9AsCj9vzkUSjTh+dW17bMUujm+44mla9dxTfCvMZ7/2ZSth
	 WuWC24yIb8XQFKd0lmLc3QhiExK27Kjch0y5vm9sYUuyhM2abLRQLeaGEU2777Q/j5
	 86p/1Y3U96w9w==
From: Kees Cook <kees@kernel.org>
To: Andrea Pinski <andrew.pinski@oss.qualcomm.com>
Cc: Kees Cook <kees@kernel.org>,
	gcc-patches@gcc.gnu.org,
	linux-hardening@vger.kernel.org,
	Jeff Law <jeffrey.law@oss.qualcomm.com>,
	Richard Biener <rguenther@suse.de>,
	Joseph Myers <josmyers@redhat.com>,
	Jakub Jelinek <jakub@redhat.com>,
	Martin Uecker <uecker@tugraz.at>,
	Peter Zijlstra <peterz@infradead.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jan Hubicka <hubicka@ucw.cz>,
	Uros Bizjak <ubizjak@gmail.com>,
	Richard Earnshaw <richard.earnshaw@arm.com>,
	Richard Sandiford <richard.sandiford@arm.com>,
	Marcus Shawcroft <marcus.shawcroft@arm.com>,
	Kyrylo Tkachov <kyrylo.tkachov@arm.com>,
	Kito Cheng <kito.cheng@gmail.com>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Andrew Waterman <andrew@sifive.com>,
	Jim Wilson <jim.wilson.gcc@gmail.com>,
	Juergen Christ <jchrist@linux.ibm.com>,
	Dan Li <ashimida.1990@gmail.com>,
	Sami Tolvanen <samitolvanen@google.com>,
	Ramon de C Valle <rcvalle@google.com>,
	Joao Moreira <joao@overdrivepizza.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Bill Wendling <morbo@google.com>,
	Osterlund Sebastian <sebastian.osterlund@intel.com>,
	Constable Scott D <scott.d.constable@intel.com>,
	Siddhesh Poyarekar <siddhesh@gotplt.org>,
	David Malcolm <dmalcolm@redhat.com>
Subject: [PATCH v18 0/7] Introduce Kernel Control Flow Integrity ABI [PR107048]
Date: Wed, 16 Dec 2026 22:53:30 -0800
Message-ID: <20261217065331.too.717-kees@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13793; i=kees@kernel.org; h=from:subject:message-id; bh=Wu89a7FkLyvsoIXJZHUko6qewUHeoDKPNscC1Ey2Oys=; b=owGbwMvMwCVmps19z/KJym7G02pJDNnKbe/2i588Xjjr0ZulZ6Z9mqWzNUS9SyAvuW6VXpX7M m2RSc7+HaUsDGJcDLJiiixBdu5xLh5v28Pd5yrCzGFlAhnCwMUpABP5LcLIsEQuQqLP6tq+zrrp 58+HHvq2nvv6Z9OOqREfVWQ0WuKN9zP8zz5j/uiCrrvIHm7TzgveOjve7WS8eDbHzyLmkOG+ngW e/AA=
X-Developer-Key: i=kees@kernel.org; a=openpgp; fpr=A5C3F68F229DD60F723E6E138972F4DFDC6DC026
Content-Transfer-Encoding: 8bit

Hi,

This series implements[1][2] the Linux Kernel Control Flow Integrity
ABI, which provides a function prototype based forward edge control flow
integrity protection by instrumenting every indirect call to check for
a hash value before the target function address. If the hash at the call
site and the hash at the target do not match, execution will trap.

Regarding the recent AI policy[3], I appear to be compliant, though the
use of the Assisted-by tag doesn't distinguish between the human code and
the AI-assisted work in a single patch. I used LLMs to help me research
the GCC codebase, debug crashes, minimize PoCs, generate test cases,
construct and run my multiple architecture build and test orchestration,
and perform code reviews. Based on the feedback from Cauldron[4], I've
included the tag on every patch that carries tests.

As before, I'd really like to be in a position where more people can
test with GCC snapshots, etc, and there can be some follow-up patches
if(when) people find issues.

Thanks!

-Kees

Changes since v17[5]:

 - Rebase to latest master.
 - 1/7: use qualifier_set (.has, .without) for type qualifiers, which
   trunk no longer represents as int.
 - 2/7: kcfi.h no longer includes other headers, and its prototypes
   drop parameter names (Jeff)
 - 2/7: explain in kcfi.cc why the check and call are emitted as one unit
   by each target (Jeff)
 - 4/7-7/7: hold the type ID as a HOST_WIDE_INT, not uint32_t (Jeff)
 - 3/7: test that a speculative direct call made by indirect call
   profiling keeps the KCFI check on its indirect fallback (Jeff)
 - 2/7: under LTO, reject translation units that weren't compiled as C
   (a C++ object linked with -fsanitize=kcfi crashed the compiler) (Jeff)
 - 2/7: align functions with a KCFI preamble to at least 4 bytes, as
   Clang does; RISC-V with C and Thumb at -Os could misalign the type ID
   load (Jeff)
 - 2/7, 7/7: new TARGET_KCFI_NOP_SIZE hook for the size the assembler
   emits; with C, RISC-V prefix NOPs are 2-byte c.nop, so call sites
   loaded the type ID from the wrong offset (Jeff)
 - 7/7: drop .option norelax/norvc around the check sequence: nothing in
   it can be relaxed, and the kernel decodes the compressed forms;
   matches Clang (Jeff)
 - 1/7: __builtin_linux_abi_kcfi_hash returns a 32-bit unsigned type
   whatever the size of int, as documented (Jeff's host-type review)
 - 2/7, 4/7: name the 4-byte type ID size instead of sizeof (uint32_t),
   and use int and unsigned int, not uint8_t and uint32_t, for the x86
   arity and register number (Jeff's host-type review)
 - 3/7: kcfi-cold-partition.c also covers a cold function with an
   explicit section (Jeff's cold-partition question)

[1] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=107048
[2] https://github.com/KSPP/linux/issues/369
[3] https://gcc.gnu.org/ai-policy.html
[4] https://outflux.net/slides/2026/cauldron/gcc-kcfi.pdf
[5] https://inbox.sourceware.org/gcc-patches/20261005154028.out.839-kees@kernel.org/

Kees Cook (7):
  kcfi: Introduce KCFI typeinfo mangling API
  kcfi: Add core Kernel Control Flow Integrity infrastructure
  kcfi: Add regression test suite
  x86: Add x86_64 Kernel Control Flow Integrity implementation
  aarch64: Add AArch64 Kernel Control Flow Integrity implementation
  arm: Add ARM 32-bit Kernel Control Flow Integrity implementation
  riscv: Add RISC-V Kernel Control Flow Integrity implementation

 gcc/kcfi.h                                    |   74 ++
 gcc/kcfi.cc                                   |  735 +++++++++++
 gcc/config/aarch64/aarch64-protos.h           |    3 +
 gcc/config/arm/arm-protos.h                   |    4 +
 gcc/config/i386/i386-protos.h                 |    2 +-
 gcc/config/i386/i386.h                        |    3 +-
 gcc/config/riscv/riscv-protos.h               |    3 +
 gcc/config/aarch64/aarch64.md                 |   66 +
 gcc/config/arm/arm.md                         |   62 +
 gcc/config/i386/i386.md                       |   63 +-
 gcc/config/riscv/riscv.md                     |   76 +-
 gcc/config/aarch64/aarch64.cc                 |  127 ++
 gcc/config/arm/arm.cc                         |  215 +++-
 gcc/config/i386/i386-expand.cc                |   28 +-
 gcc/config/i386/i386.cc                       |  208 +++-
 gcc/config/riscv/riscv.cc                     |  200 +++
 gcc/doc/extend.texi                           |  141 +++
 gcc/doc/invoke.texi                           |  143 +++
 gcc/doc/tm.texi                               |   44 +
 .../gcc.dg/kcfi-compat/kcfi-compat.exp        |   87 ++
 gcc/testsuite/gcc.dg/kcfi/kcfi.exp            |   51 +
 gcc/testsuite/lib/target-supports.exp         |   14 +
 .../gcc.dg/builtin-typeinfo-bitint.c          |   82 ++
 gcc/testsuite/gcc.dg/builtin-typeinfo-c23.c   |   72 ++
 .../gcc.dg/builtin-typeinfo-errors.c          |   28 +
 gcc/testsuite/gcc.dg/builtin-typeinfo-fixed.c |   58 +
 gcc/testsuite/gcc.dg/builtin-typeinfo.c       |  433 +++++++
 .../gcc.dg/kcfi-compat/kcfi-indirect-1.h      |   26 +
 .../gcc.dg/kcfi-compat/kcfi-indirect-1_main.c |   22 +
 .../gcc.dg/kcfi-compat/kcfi-indirect-1_x.c    |   43 +
 .../gcc.dg/kcfi-compat/kcfi-indirect-1_y.c    |   40 +
 .../gcc.dg/kcfi/kcfi-aarch64-branch-range.c   |   29 +
 .../gcc.dg/kcfi/kcfi-aarch64-ilp32.c          |    7 +
 .../kcfi/kcfi-aarch64-insn-length-sls.c       |   32 +
 .../gcc.dg/kcfi/kcfi-aarch64-insn-length.c    |   38 +
 gcc/testsuite/gcc.dg/kcfi/kcfi-adjacency.c    |  142 +++
 gcc/testsuite/gcc.dg/kcfi/kcfi-arm-fixed-ip.c |   15 +
 .../gcc.dg/kcfi/kcfi-arm-fixed-r12.c          |   15 +
 .../gcc.dg/kcfi/kcfi-arm-sibcall-r3.c         |   50 +
 .../kcfi/kcfi-arm-thumb-preamble-align.c      |   11 +
 gcc/testsuite/gcc.dg/kcfi/kcfi-asm-name.c     |   16 +
 gcc/testsuite/gcc.dg/kcfi/kcfi-basics.c       |  168 +++
 gcc/testsuite/gcc.dg/kcfi/kcfi-call-sharing.c |   95 ++
 .../gcc.dg/kcfi/kcfi-cold-partition.c         |  138 +++
 .../gcc.dg/kcfi/kcfi-complex-addressing.c     |  206 ++++
 .../gcc.dg/kcfi/kcfi-direct-call-shapes.c     |   36 +
 .../gcc.dg/kcfi/kcfi-ipa-robustness.c         |   54 +
 gcc/testsuite/gcc.dg/kcfi/kcfi-lto-offset.c   |   27 +
 .../gcc.dg/kcfi/kcfi-move-preservation.c      |  138 +++
 .../gcc.dg/kcfi/kcfi-no-sanitize-inline.c     |  100 ++
 gcc/testsuite/gcc.dg/kcfi/kcfi-no-sanitize.c  |   41 +
 .../gcc.dg/kcfi/kcfi-offset-validation.c      |   40 +
 .../gcc.dg/kcfi/kcfi-patchable-entry-only.c   |   64 +
 .../gcc.dg/kcfi/kcfi-patchable-incompatible.c |    7 +
 .../gcc.dg/kcfi/kcfi-patchable-large.c        |   60 +
 .../gcc.dg/kcfi/kcfi-patchable-medium.c       |   66 +
 .../gcc.dg/kcfi/kcfi-patchable-prefix-only.c  |   67 ++
 .../gcc.dg/kcfi/kcfi-qualified-params.c       |   58 +
 gcc/testsuite/gcc.dg/kcfi/kcfi-riscv-32bit.c  |    7 +
 .../gcc.dg/kcfi/kcfi-riscv-fixed-t1.c         |    7 +
 .../gcc.dg/kcfi/kcfi-riscv-fixed-t2.c         |    7 +
 .../gcc.dg/kcfi/kcfi-riscv-fixed-t3.c         |    7 +
 .../gcc.dg/kcfi/kcfi-riscv-patchable-norvc.c  |   23 +
 .../gcc.dg/kcfi/kcfi-riscv-preamble-align.c   |    8 +
 gcc/testsuite/gcc.dg/kcfi/kcfi-runtime.c      |  276 +++++
 gcc/testsuite/gcc.dg/kcfi/kcfi-tail-calls.c   |  144 +++
 .../gcc.dg/kcfi/kcfi-tail-merge-run.c         |   54 +
 gcc/testsuite/gcc.dg/kcfi/kcfi-tail-merge.c   |   36 +
 .../gcc.dg/kcfi/kcfi-trap-encoding.c          |   89 ++
 .../gcc.dg/kcfi/kcfi-trap-section-per-func.c  |   23 +
 gcc/testsuite/gcc.dg/kcfi/kcfi-trap-section.c |   29 +
 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-32bit.c    |    7 +
 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-arity.c    |   93 ++
 .../gcc.dg/kcfi/kcfi-x86-endbr-collision.c    |   55 +
 .../gcc.dg/kcfi/kcfi-x86-fixed-r10.c          |    7 +
 .../gcc.dg/kcfi/kcfi-x86-fixed-r11.c          |    7 +
 .../gcc.dg/kcfi/kcfi-x86-retpoline-r11.c      |   40 +
 gcc/testsuite/gcc.dg/pch/kcfi-1.c             |   50 +
 gcc/testsuite/gcc.dg/pch/kcfi-1.hs            |   20 +
 .../gcc.dg/tree-prof/kcfi-speculative-call.c  |   50 +
 gcc/Makefile.in                               |    3 +
 gcc/c-family/c-common.h                       |    1 +
 gcc/flag-types.h                              |    2 +
 gcc/gimple.h                                  |   22 +
 gcc/kcfi-typeinfo.h                           |   31 +
 gcc/selftest.h                                |    1 +
 gcc/c-family/c-attribs.cc                     |   17 +-
 gcc/c-family/c-common.cc                      |    2 +
 gcc/c/c-parser.cc                             |   73 ++
 gcc/common.opt                                |    8 +
 gcc/df-scan.cc                                |    7 +
 gcc/doc/tm.texi.in                            |   14 +
 gcc/final.cc                                  |   17 +
 gcc/kcfi-typeinfo.cc                          | 1072 +++++++++++++++++
 gcc/opts.cc                                   |    5 +-
 gcc/rtl.def                                   |    6 +
 gcc/rtlanal.cc                                |    5 +
 gcc/selftest-run-tests.cc                     |    1 +
 gcc/target.def                                |   53 +
 gcc/toplev.cc                                 |   12 +
 gcc/tree-inline.cc                            |   10 +
 gcc/tree-ssa-tail-merge.cc                    |    6 +
 gcc/varasm.cc                                 |   48 +-
 103 files changed, 7273 insertions(+), 55 deletions(-)
 create mode 100644 gcc/kcfi.h
 create mode 100644 gcc/kcfi.cc
 create mode 100644 gcc/testsuite/gcc.dg/kcfi-compat/kcfi-compat.exp
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi.exp
 create mode 100644 gcc/testsuite/gcc.dg/builtin-typeinfo-bitint.c
 create mode 100644 gcc/testsuite/gcc.dg/builtin-typeinfo-c23.c
 create mode 100644 gcc/testsuite/gcc.dg/builtin-typeinfo-errors.c
 create mode 100644 gcc/testsuite/gcc.dg/builtin-typeinfo-fixed.c
 create mode 100644 gcc/testsuite/gcc.dg/builtin-typeinfo.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi-compat/kcfi-indirect-1.h
 create mode 100644 gcc/testsuite/gcc.dg/kcfi-compat/kcfi-indirect-1_main.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi-compat/kcfi-indirect-1_x.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi-compat/kcfi-indirect-1_y.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-aarch64-branch-range.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-aarch64-ilp32.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-aarch64-insn-length-sls.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-aarch64-insn-length.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-adjacency.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-arm-fixed-ip.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-arm-fixed-r12.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-arm-sibcall-r3.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-arm-thumb-preamble-align.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-asm-name.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-basics.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-call-sharing.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-cold-partition.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-complex-addressing.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-direct-call-shapes.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-ipa-robustness.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-lto-offset.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-move-preservation.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-no-sanitize-inline.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-no-sanitize.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-offset-validation.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-patchable-entry-only.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-patchable-incompatible.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-patchable-large.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-patchable-medium.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-patchable-prefix-only.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-qualified-params.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-riscv-32bit.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-riscv-fixed-t1.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-riscv-fixed-t2.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-riscv-fixed-t3.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-riscv-patchable-norvc.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-riscv-preamble-align.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-runtime.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-tail-calls.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-tail-merge-run.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-tail-merge.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-trap-encoding.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-trap-section-per-func.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-trap-section.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-32bit.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-arity.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-endbr-collision.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-fixed-r10.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-fixed-r11.c
 create mode 100644 gcc/testsuite/gcc.dg/kcfi/kcfi-x86-retpoline-r11.c
 create mode 100644 gcc/testsuite/gcc.dg/pch/kcfi-1.c
 create mode 100644 gcc/testsuite/gcc.dg/pch/kcfi-1.hs
 create mode 100644 gcc/testsuite/gcc.dg/tree-prof/kcfi-speculative-call.c
 create mode 100644 gcc/kcfi-typeinfo.h
 create mode 100644 gcc/kcfi-typeinfo.cc

-- 
2.55.0

