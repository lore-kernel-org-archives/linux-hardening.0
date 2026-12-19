Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656195;
	b=jGA2Fna0utfHiL/nNsRNYIdkrtfaF9fqakIBZGr5hJqtJ0XEGoF0Czk3oiAsUjGqqlWp
	 tHfTHxxcZ+xg0SLW8nTDmXTXyYPU0jvY9yam1K1k7LLTnDftZsyCKZCO/14dK9BwRVLbj
	 npUI3DB4pHuBbf2gURiUd3J0AHFIIlbx7lGSDFJwaW5Xl4LJRkPt+4b7v5x5grlZzrdRN
	 5LY5oMH0A7lIYy9fjGei6Af2nSZ4cxAppw2h9jqbKLOCp71WesIsiDK5sYrRdvxwkhfBz
	 Vuwekh5GMoMw4QFntmHL3MIYg9YsGS8zLJogN6KT4Hm2ZhCSpF9r6awiAs6JbcUQYsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656195;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=KE+F+mZm0upYL2IEQ4TbRuOYAS24qnHCwsQOxiVjGuE=;
	b=LwpM61oeeqwPbxEzxSXFzf7Jl4ahPHeIvdud96LXkBdBXzdbbadye4ZF0M2wvvukmt9v
	 Js+6H+PT7hexU/jqjmEC3Ei7PsE5fOkSvCGeaFYei5KwLGuQ3irLHrAOekRzUqYK+HW/X
	 M0qMYTZ80OLcQ7YMNaF4HTe2oKQJ/JPIV0+jXpklMLTCmcQVJT+Msb2QrHfaxZ30wPP+E
	 1/Tll1poxc6IAN+iqkIqZgbLAlFlLDh9ubo+W30AKrfvb+gmgJCp+RcejYxFcEeY4dwcB
	 +U/+UKQO63XjeoSBZv+yN9hWPR0S5CggFHpc95prtY9LXJWYpmkL17kFrX6YBJk+jvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLF3oZk6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D93606A32D;
	Sat, 19 Dec 2026 04:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLF3oZk6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 978341F000D9;
	Sat, 19 Dec 2026 04:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656194;
	bh=KE+F+mZm0upYL2IEQ4TbRuOYAS24qnHCwsQOxiVjGuE=;
	h=Date:From:To:Cc:Subject;
	b=QLF3oZk6PqH8RWAnXJ5vYUr72r5Kf2eToGdo+J74ygmruyCoT2GVO9lzDQpJbwqQl
	 gBNjWVeQ4DAPpkrTe2uztXC11RLGOGN3evCrEbVqgC1F0ClzA8SuXiXcoudW89jpfq
	 67QhMMWiUYstiPzClc8UWiRp9/nX1tBl8275KSza3WZtaXxV4E7YezZuabxfCsmyAv
	 gxa5tcbwCcUvxr+/L8DghDFdG4WCDTNOqD6obgj9o9Ycu6gswrokiK+SA+An8dHM0R
	 DwLzeIrdHPDGdeP/XqgwYL/FPLqHsrNxUwMhZRbD2bVMvM1iCeN1O7XfY6QkolCYGQ
	 8Qf0k57q9yp1Q==
Date: Fri, 18 Dec 2026 20:56:34 -0800
From: Kees Cook <kees@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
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
Subject: [PATCH v2] ubsan: Allow individual sanitizers to trap
Message-ID: <20261219013417.3965790-1-kees@kernel.org>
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

Enabling sanitizers for a given workload tends to be a progressive
effort across each kind of misbehavior, and have different coverage
properties. In particular, I'd like to have bounds checks trap without
losing the warnings about shifts, but the only choices are to trap on
shifts too, or not to enforce neither.

Add UBSAN_BOUNDS_TRAP, UBSAN_SHIFT_TRAP, UBSAN_DIV_ZERO_TRAP,
UBSAN_BOOL_TRAP, and UBSAN_ENUM_TRAP, which each make one sanitizer trap
while the others keep warning:

	# CONFIG_UBSAN_TRAP is not set
	CONFIG_UBSAN_BOUNDS=y
	CONFIG_UBSAN_BOUNDS_TRAP=y
	CONFIG_UBSAN_SHIFT=y

UBSAN_TRAP=y still means that everything traps, and hides the new
options, as WERROR hides DRM_WERROR. Like UBSAN_TRAP, they are
unavailable with COMPILE_TEST, so allmodconfig is built as before. They
need -fsanitize-trap=, which means Clang, or GCC 13 or later.

The other sanitizers get no such option: UBSAN_UNREACHABLE already
panics, UBSAN_ALIGNMENT is deliberately kept from trapping, and
UBSAN_INTEGER_WRAP is still marked BROKEN.

Have the new options and UBSAN_TRAP select a hidden UBSAN_ANY_TRAP,
which enables the decoding of Clang's traps on x86 and arm64. Enable the
trap-only UBSAN_LOCAL_BOUNDS with UBSAN_BOUNDS_TRAP too, teach LKDTM
about that option, and keep debug.config from trapping.

Tested in QEMU on x86_64 and arm64, with Clang 23 and GCC 16, using
lib/test_ubsan.c, LKDTM's ARRAY_BOUNDS, FAM_BOUNDS, and PTR_BOUNDS, and
a module that trips one sanitizer at a time. Each option makes only its
own sanitizer trap. (Only Clang emitted an enum check, and
UBSAN_DIV_ZERO needs GCC.) With UBSAN_TRAP=y, vmlinux is unchanged apart
from LKDTM.

Written with an LLM's help.

Suggested-by: Nathan Chancellor <nathan@kernel.org>
Link: https://lore.kernel.org/all/20261219000602.GB1622007@ax162/
Signed-off-by: Kees Cook <kees@kernel.org>
---
v2:
- Give each sanitizer an option to trap, instead of one to warn despite
  UBSAN_TRAP (Nathan Chancellor)
- Say who wants this (me), and why :)
v1: https://lore.kernel.org/all/20261217110524.2799846-1-kees@kernel.org/

 arch/arm64/kernel/debug-monitors.c |  2 +-
 arch/arm64/kernel/traps.c          |  2 +-
 arch/x86/kernel/traps.c            |  2 +-
 drivers/misc/lkdtm/bugs.c          | 24 ++++++-----
 include/linux/ubsan.h              |  2 +-
 kernel/configs/debug.config        |  4 ++
 lib/Kconfig.ubsan                  | 67 +++++++++++++++++++++++++++++-
 lib/ubsan.c                        |  2 +-
 scripts/Makefile.ubsan             |  7 ++++
 9 files changed, 95 insertions(+), 17 deletions(-)

diff --git a/arch/arm64/kernel/debug-monitors.c b/arch/arm64/kernel/debug-monitors.c
index e271fbac5f827..e6fe7ee6645ed 100644
--- a/arch/arm64/kernel/debug-monitors.c
+++ b/arch/arm64/kernel/debug-monitors.c
@@ -219,7 +219,7 @@ static int call_el1_break_hook(struct pt_regs *regs, unsigned long esr)
 		(esr_brk_comment(esr) & ~KASAN_BRK_MASK) == KASAN_BRK_IMM)
 		return kasan_brk_handler(regs, esr);
 
-	if (IS_ENABLED(CONFIG_UBSAN_TRAP) && esr_is_ubsan_brk(esr))
+	if (IS_ENABLED(CONFIG_UBSAN_ANY_TRAP) && esr_is_ubsan_brk(esr))
 		return ubsan_brk_handler(regs, esr);
 
 	if (IS_ENABLED(CONFIG_KGDB)) {
diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
index d6391ab20db38..05519f75606ee 100644
--- a/arch/arm64/kernel/traps.c
+++ b/arch/arm64/kernel/traps.c
@@ -1096,7 +1096,7 @@ int kasan_brk_handler(struct pt_regs *regs, unsigned long esr)
 }
 #endif
 
-#ifdef CONFIG_UBSAN_TRAP
+#ifdef CONFIG_UBSAN_ANY_TRAP
 int ubsan_brk_handler(struct pt_regs *regs, unsigned long esr)
 {
 	die(report_ubsan_failure(esr & UBSAN_BRK_MASK), regs, esr);
diff --git a/arch/x86/kernel/traps.c b/arch/x86/kernel/traps.c
index 30aa8369957e9..c25e04b71bcba 100644
--- a/arch/x86/kernel/traps.c
+++ b/arch/x86/kernel/traps.c
@@ -448,7 +448,7 @@ noinstr bool handle_bug(struct pt_regs *regs)
 		break;
 
 	case BUG_UD1_UBSAN:
-		if (IS_ENABLED(CONFIG_UBSAN_TRAP)) {
+		if (IS_ENABLED(CONFIG_UBSAN_ANY_TRAP)) {
 			pr_crit("%s at %pS\n",
 				report_ubsan_failure(ud_imm),
 				(void *)regs->ip);
diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
index 7c799fef89a89..fc0d162dda1f8 100644
--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -414,6 +414,17 @@ static void lkdtm_OVERFLOW_UNSIGNED(void)
 	ignored = value;
 }
 
+static void pr_expected_bounds_config(void)
+{
+	if (!IS_ENABLED(CONFIG_UBSAN_BOUNDS))
+		pr_expected_config(CONFIG_UBSAN_BOUNDS);
+	else if (IS_ENABLED(CONFIG_UBSAN_TRAP) ||
+		 !IS_ENABLED(CONFIG_CC_HAS_SANITIZE_TRAP))
+		pr_expected_config(CONFIG_UBSAN_TRAP);
+	else
+		pr_expected_config(CONFIG_UBSAN_BOUNDS_TRAP);
+}
+
 /* Intentionally using unannotated flex array definition. */
 struct array_bounds_flex_array {
 	int one;
@@ -460,10 +471,7 @@ static void lkdtm_ARRAY_BOUNDS(void)
 	kfree(not_checked);
 	kfree(checked);
 	pr_err("FAIL: survived array bounds overflow!\n");
-	if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
-		pr_expected_config(CONFIG_UBSAN_TRAP);
-	else
-		pr_expected_config(CONFIG_UBSAN_BOUNDS);
+	pr_expected_bounds_config();
 }
 
 struct lkdtm_cb_fam {
@@ -502,10 +510,8 @@ static void lkdtm_FAM_BOUNDS(void)
 	if (!IS_ENABLED(CONFIG_CC_HAS_COUNTED_BY))
 		pr_warn("This is expected since this %s was built with a compiler that does not support __counted_by\n",
 			lkdtm_kernel_info);
-	else if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
-		pr_expected_config(CONFIG_UBSAN_TRAP);
 	else
-		pr_expected_config(CONFIG_UBSAN_BOUNDS);
+		pr_expected_bounds_config();
 }
 
 struct lkdtm_extra {
@@ -577,10 +583,8 @@ static void lkdtm_PTR_BOUNDS(void)
 	if (!IS_ENABLED(CONFIG_CC_HAS_COUNTED_BY_PTR))
 		pr_warn("This is expected since this %s was built with a compiler that does not support __counted_by_ptr\n",
 			lkdtm_kernel_info);
-	else if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
-		pr_expected_config(CONFIG_UBSAN_TRAP);
 	else
-		pr_expected_config(CONFIG_UBSAN_BOUNDS);
+		pr_expected_bounds_config();
 }
 
 static void lkdtm_CORRUPT_LIST_ADD(void)
diff --git a/include/linux/ubsan.h b/include/linux/ubsan.h
index 3ab8d38aedb8d..e0c787b226930 100644
--- a/include/linux/ubsan.h
+++ b/include/linux/ubsan.h
@@ -2,7 +2,7 @@
 #ifndef _LINUX_UBSAN_H
 #define _LINUX_UBSAN_H
 
-#if defined(CONFIG_UBSAN_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
+#if defined(CONFIG_UBSAN_ANY_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
 const char *report_ubsan_failure(u32 check_type);
 #else
 static inline const char *report_ubsan_failure(u32 check_type)
diff --git a/kernel/configs/debug.config b/kernel/configs/debug.config
index ac878669c1936..7ec68d2cfefed 100644
--- a/kernel/configs/debug.config
+++ b/kernel/configs/debug.config
@@ -27,7 +27,11 @@ CONFIG_SECTION_MISMATCH_WARN_ONLY=y
 # Generic Kernel Debugging Instruments
 #
 # CONFIG_UBSAN_ALIGNMENT is not set
+# CONFIG_UBSAN_BOOL_TRAP is not set
+# CONFIG_UBSAN_BOUNDS_TRAP is not set
 # CONFIG_UBSAN_DIV_ZERO is not set
+# CONFIG_UBSAN_ENUM_TRAP is not set
+# CONFIG_UBSAN_SHIFT_TRAP is not set
 # CONFIG_UBSAN_TRAP is not set
 CONFIG_DEBUG_FS=y
 CONFIG_DEBUG_FS_ALLOW_ALL=y
diff --git a/lib/Kconfig.ubsan b/lib/Kconfig.ubsan
index 1ecaae7064d2a..d20084927943e 100644
--- a/lib/Kconfig.ubsan
+++ b/lib/Kconfig.ubsan
@@ -13,9 +13,16 @@ menuconfig UBSAN
 
 if UBSAN
 
+config UBSAN_ANY_TRAP
+	bool
+	help
+	  Selected by UBSAN_TRAP and by the options that make a single
+	  Sanitizer trap, to build the code that reports which one failed.
+
 config UBSAN_TRAP
 	bool "Abort on Sanitizer warnings (smaller kernel but less verbose)"
 	depends on !COMPILE_TEST
+	select UBSAN_ANY_TRAP
 	help
 	  Building kernels with Sanitizer features enabled tends to grow
 	  the kernel size by around 5%, due to adding all the debugging
@@ -35,6 +42,16 @@ config UBSAN_TRAP
 	  out the details of a UBSAN violation. It makes the kernel log
 	  output less useful for bug reports.
 
+	  This option makes every enabled Sanitizer trap. To have only some
+	  of them trap, say N here and enable their own options, such as
+	  UBSAN_BOUNDS_TRAP. Those need Clang, or GCC 13 or later.
+
+config CC_HAS_SANITIZE_TRAP
+	def_bool $(cc-option,-fsanitize-trap=undefined)
+	help
+	  The -fsanitize-trap= option chooses which Sanitizers trap. GCC
+	  before version 13 can only make all of them trap, or none.
+
 config CC_HAS_UBSAN_BOUNDS_STRICT
 	def_bool $(cc-option,-fsanitize=bounds-strict)
 	help
@@ -78,13 +95,14 @@ config UBSAN_ARRAY_BOUNDS
 	  the correct options in Makefile.ubsan.
 
 config UBSAN_LOCAL_BOUNDS
-	def_bool UBSAN_ARRAY_BOUNDS && UBSAN_TRAP
+	def_bool UBSAN_ARRAY_BOUNDS && (UBSAN_TRAP || UBSAN_BOUNDS_TRAP)
 	help
 	  This option enables Clang's -fsanitize=local-bounds which traps
 	  when an access through a pointer that is derived from an object
 	  of a statically-known size, where an added offset (which may not
 	  be known statically) is out-of-bounds. Since this option is
-	  trap-only, it depends on CONFIG_UBSAN_TRAP.
+	  trap-only, it depends on CONFIG_UBSAN_TRAP or
+	  CONFIG_UBSAN_BOUNDS_TRAP.
 
 config UBSAN_SHIFT
 	bool "Perform checking for bit-shift overflows"
@@ -160,6 +178,51 @@ config UBSAN_ALIGNMENT
 	  Enabling this option on architectures that support unaligned
 	  accesses may produce a lot of false positives.
 
+if CC_HAS_SANITIZE_TRAP && !UBSAN_TRAP && !COMPILE_TEST
+
+config UBSAN_BOUNDS_TRAP
+	bool "Abort on out of bounds array indexes"
+	depends on UBSAN_BOUNDS
+	select UBSAN_ANY_TRAP
+	help
+	  Trap on an out of bounds array index, instead of warning and then
+	  performing the access. With Clang, this also enables
+	  UBSAN_LOCAL_BOUNDS. See UBSAN_TRAP for the trade-offs.
+
+config UBSAN_SHIFT_TRAP
+	bool "Abort on bit-shift overflows"
+	depends on UBSAN_SHIFT
+	select UBSAN_ANY_TRAP
+	help
+	  Trap on a bit-shift overflow, instead of warning. See UBSAN_TRAP
+	  for the trade-offs.
+
+config UBSAN_DIV_ZERO_TRAP
+	bool "Abort on integer divide-by-zero"
+	depends on UBSAN_DIV_ZERO
+	select UBSAN_ANY_TRAP
+	help
+	  Trap on an integer division by zero, instead of warning. See
+	  UBSAN_TRAP for the trade-offs.
+
+config UBSAN_BOOL_TRAP
+	bool "Abort on non-boolean values used as boolean"
+	depends on UBSAN_BOOL
+	select UBSAN_ANY_TRAP
+	help
+	  Trap on loading a boolean that is neither 0 nor 1, instead of
+	  warning. See UBSAN_TRAP for the trade-offs.
+
+config UBSAN_ENUM_TRAP
+	bool "Abort on out of bounds enum values"
+	depends on UBSAN_ENUM
+	select UBSAN_ANY_TRAP
+	help
+	  Trap on loading a value outside the range of its enum, instead of
+	  warning. See UBSAN_TRAP for the trade-offs.
+
+endif	# if CC_HAS_SANITIZE_TRAP && !UBSAN_TRAP && !COMPILE_TEST
+
 config TEST_UBSAN
 	tristate "Module for testing for undefined behavior detection"
 	depends on m
diff --git a/lib/ubsan.c b/lib/ubsan.c
index 456e3dd8f4ea8..05bbc0ad795dc 100644
--- a/lib/ubsan.c
+++ b/lib/ubsan.c
@@ -19,7 +19,7 @@
 
 #include "ubsan.h"
 
-#if defined(CONFIG_UBSAN_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
+#if defined(CONFIG_UBSAN_ANY_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
 /*
  * Only include matches for UBSAN checks that are actually compiled in.
  * The mappings of struct SanitizerKind (the -fsanitize=xxx args) to
diff --git a/scripts/Makefile.ubsan b/scripts/Makefile.ubsan
index 734a102e6b561..de8cdd69920ac 100644
--- a/scripts/Makefile.ubsan
+++ b/scripts/Makefile.ubsan
@@ -15,6 +15,13 @@ ubsan-cflags-$(CONFIG_UBSAN_BOOL)		+= -fsanitize=bool
 ubsan-cflags-$(CONFIG_UBSAN_ENUM)		+= -fsanitize=enum
 ubsan-cflags-$(CONFIG_UBSAN_TRAP)		+= $(CFLAGS_UBSAN_TRAP)
 
+# Without UBSAN_TRAP, each sanitizer can be made to trap on its own.
+ubsan-cflags-$(CONFIG_UBSAN_BOUNDS_TRAP)	+= -fsanitize-trap=bounds
+ubsan-cflags-$(CONFIG_UBSAN_SHIFT_TRAP)		+= -fsanitize-trap=shift
+ubsan-cflags-$(CONFIG_UBSAN_DIV_ZERO_TRAP)	+= -fsanitize-trap=integer-divide-by-zero
+ubsan-cflags-$(CONFIG_UBSAN_BOOL_TRAP)		+= -fsanitize-trap=bool
+ubsan-cflags-$(CONFIG_UBSAN_ENUM_TRAP)		+= -fsanitize-trap=enum
+
 export CFLAGS_UBSAN := $(ubsan-cflags-y)
 
 ubsan-integer-wrap-cflags-$(CONFIG_UBSAN_INTEGER_WRAP)     +=	\

base-commit: f9a8dc781b306222ea9e46d9128d067befdded7b
