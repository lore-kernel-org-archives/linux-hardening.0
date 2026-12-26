Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278198;
	b=Dhs4Nhi9iWyeQY6jkPkRlYOkJmjdbPCj/t0lNfc/C32v9Aewkbn5y0qu1vM2AVicxGWV
	 44IIvyj7qBBbyibpdzpt+hKF2QW7FafvvhvlFjSosxDVnWlJcDcYs6l0TWAvORnT2G9kx
	 btj+w2lm0aiy/P53B2t2hifzcDYWLp7fY6mCmhi6T0e0F8RXqv6QxKB1IeuCzrDQM3QY1
	 nknMvlkTDaqCeE6XVssdeWURxg5veHXbdbIWPuR9sLT55rq1graMxDVTm6BTPtQwF1huK
	 ncS8iW82Br6J8zAaycMKv6kiFj0TMTJVzhUKdHtErrFTraR3WMt4q0SuwYMGX1yLqQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278198;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=mg80huHocl5PdVK5k8S8cRqYxXCrKK/F/lPk5c+axsQ=;
	b=wKc0S7Gn7/aXOz26KXlOyoBiibKQS5nalRMTYvlWrIvSGb9q0bP9N5C8F3wJhMY8zeV8
	 FLihJpxBqaIyWmQYe16dk2t8BdjO/i9k1jeBHXcEvRQHioNEUbiRNeTTRi7Vnt8fd4Fwy
	 hySE4uUzVQQ+VeitQTMeiWSd9Obdi3Aq4RxGLaoEfg1HLfy3Xlwcui2LOBGAynPdbMM9k
	 m1NGn4FT6bZ2zsjTMERRrH7c4GfPITajQ5M5c2JJEh356J3vahjGKkMX/xovJn2pTGNJq
	 IOR4nvRfOpFYLK60cUIH6GwX05UC6sE+gWxEwkk6CkxXz4bOadASCk3pLjBI5n7ObYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=mOSKlVF5;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA14606A31A
	for <linux-hardening@vger.kernel.org>; Sat, 26 Dec 2026 09:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=mOSKlVF5
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=mg80huHocl5PdVK5k8S8cRqYxXCrKK/F/lPk5c+axsQ=;
	b=mOSKlVF5dqjOX2Lz0FAKiUIBcMb3s4qLol1onm5tNdVgqTZKlWmJsFzwWUFcrfijbq/BJhs/Y
	Dw8vX/KZEAX3WowX0SxyF5Kd4s722YEMEC3Iexm5Cg8m5T8vllOHS6fWi20T3q4mNVC+zHFMbJM
	Hazh3QXEU+W8j1g/VB0MHVs=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jxHfs74c0z1prL2;
	Sat, 26 Dec 2026 17:41:25 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 43C9940538;
	Sat, 26 Dec 2026 17:43:04 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 17:43:03 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<kees@kernel.org>, <gustavoars@kernel.org>,
	<jonathan.cameron@oss.qualcomm.com>, <tan.shaopeng@jp.fujitsu.com>,
	<vladimir.murzin@arm.com>, <ardb@kernel.org>, <ruanjinjie@huawei.com>,
	<kmehltretter@gmail.com>, <aneesh.kumar@kernel.org>, <hppiscas@163.com>,
	<james.morse@arm.com>, <peterz@infradead.org>, <ada.coupriediaz@arm.com>,
	<kas@kernel.org>, <linusw@kernel.org>, <yeoreum.yun@arm.com>,
	<ryan.roberts@arm.com>, <linux-arm-kernel@lists.infradead.org>,
	<linux-hardening@vger.kernel.org>, <tglx@kernel.org>
Subject: [PATCH] arm64: entry: Randomize the kernel stack offset at syscall entry
Date: Sat, 26 Dec 2026 17:43:23 +0800
Message-ID: <20261226094323.2905807-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)

arm64 takes the offset in invoke_syscall(), after the ptrace
syscall-enter stop, seccomp and audit, so those paths run at a fixed
stack offset above pt_regs. Take it at the start of syscall entry
instead, via enter_from_user_mode_randomize_stack(), as x86, s390,
RISC-V and LoongArch do, and drop it from invoke_syscall(). arm64
has work between enter_from_user_mode() and the syscall work
handling (MTE, SME, Cortex-A76 erratum 1463225), so use the split
variant rather than the combined macro.

The offset is still taken once per syscall, now with DAIF masked,
before local_daif_restore(DAIF_PROCCTX). A syscall skipped by the
tracer consumes an offset too, bounded by KSTACK_OFFSET_MAX() (1008
bytes).

Move the -fno-stack-protector exemption from syscall.o to
entry-common.o, where the alloca() now lives: stack-protector-strong
canaries every function that uses alloca(), regardless of the
static key state, and entry-common.o takes no canaries today.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/arm64/kernel/Makefile       |  4 ++--
 arch/arm64/kernel/entry-common.c | 15 ++++++---------
 arch/arm64/kernel/syscall.c      |  3 ---
 3 files changed, 8 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/kernel/Makefile b/arch/arm64/kernel/Makefile
index 442f628bf9ce..cad6d3b334bf 100644
--- a/arch/arm64/kernel/Makefile
+++ b/arch/arm64/kernel/Makefile
@@ -10,8 +10,8 @@ CFLAGS_REMOVE_return_address.o = $(CC_FLAGS_FTRACE)
 
 # Remove stack protector to avoid triggering unneeded stack canary
 # checks due to randomize_kstack_offset.
-CFLAGS_REMOVE_syscall.o	 = -fstack-protector -fstack-protector-strong
-CFLAGS_syscall.o	+= -fno-stack-protector
+CFLAGS_REMOVE_entry-common.o = -fstack-protector -fstack-protector-strong
+CFLAGS_entry-common.o += -fno-stack-protector
 
 # When KASAN is enabled, a stack trace is recorded for every alloc/free, which
 # can significantly impact performance. Avoid instrumenting the stack trace
diff --git a/arch/arm64/kernel/entry-common.c b/arch/arm64/kernel/entry-common.c
index 4c480e9379e0..3d79dcf7a8f7 100644
--- a/arch/arm64/kernel/entry-common.c
+++ b/arch/arm64/kernel/entry-common.c
@@ -121,13 +121,6 @@ static void noinstr arm64_exit_to_kernel_mode(struct pt_regs *regs,
 	__arm64_exit_to_kernel_mode(regs, state);
 }
 
-static __always_inline void arm64_syscall_enter_from_user_mode(struct pt_regs *regs)
-{
-	enter_from_user_mode(regs);
-	mte_disable_tco_entry(current);
-	sme_enter_from_user_mode();
-}
-
 /*
  * Handle IRQ/context state management when entering from user mode.
  * Before this function is called it is not safe to call regular kernel code,
@@ -790,7 +783,9 @@ static void noinstr el0_brk64(struct pt_regs *regs, unsigned long esr)
 
 static void noinstr el0_svc(struct pt_regs *regs)
 {
-	arm64_syscall_enter_from_user_mode(regs);
+	enter_from_user_mode_randomize_stack(regs);
+	mte_disable_tco_entry(current);
+	sme_enter_from_user_mode();
 	cortex_a76_erratum_1463225_svc_handler();
 	fpsimd_syscall_enter();
 	local_daif_restore(DAIF_PROCCTX);
@@ -942,7 +937,9 @@ static void noinstr el0_cp15(struct pt_regs *regs, unsigned long esr)
 
 static void noinstr el0_svc_compat(struct pt_regs *regs)
 {
-	arm64_syscall_enter_from_user_mode(regs);
+	enter_from_user_mode_randomize_stack(regs);
+	mte_disable_tco_entry(current);
+	sme_enter_from_user_mode();
 	cortex_a76_erratum_1463225_svc_handler();
 	local_daif_restore(DAIF_PROCCTX);
 	do_el0_svc_compat(regs);
diff --git a/arch/arm64/kernel/syscall.c b/arch/arm64/kernel/syscall.c
index 2535cae9413d..5132a259106d 100644
--- a/arch/arm64/kernel/syscall.c
+++ b/arch/arm64/kernel/syscall.c
@@ -6,7 +6,6 @@
 #include <linux/errno.h>
 #include <linux/nospec.h>
 #include <linux/ptrace.h>
-#include <linux/randomize_kstack.h>
 #include <linux/syscalls.h>
 
 #include <asm/debug-monitors.h>
@@ -42,8 +41,6 @@ static void invoke_syscall(struct pt_regs *regs, unsigned int scno,
 {
 	long ret;
 
-	add_random_kstack_offset();
-
 	if (likely(scno < sc_nr)) {
 		syscall_fn_t syscall_fn;
 		syscall_fn = syscall_table[array_index_nospec(scno, sc_nr)];
-- 
2.34.1

