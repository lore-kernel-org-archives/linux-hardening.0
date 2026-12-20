Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787654;
	b=0g1smu3w0eUL4W9naa6clapp8uAhZQQKz6ocIrqL2daC9GV3xlyCeGFscf/3T5htRJ14
	 Ax981PbWgqpZahMs+9cMrnfYJg2qBfZZn9jn16zORSAHGuoJhvwEBXwk4ykPe0/uts2bN
	 9VvtEa2mBDtHO5fJaHziTwOgt7Z62gWpeFOvFwTLz5Ser4J547TbHxdbxY9nTmzRNU0de
	 a1r4+lhhYf6Ixfm8huuHY51n1Xvln2m7fOLCQO6GY80zr6OToWEa4PCcT9tC7GNOnzsFG
	 8GtwHzON0D/njklKU8KrlWxY8rhv8XQ8hF2tZD47Q0YKMaS4ocZ8YpUpw8qoeT9cARA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Tk0PvN6n+RJ3HYbmxD3WLqZaoqst0Q+UmF8nc8xOGrU=;
	b=Tko0LsyWLMieFEijNCOq3f6y9lEo6lReyeegyAgcwiAlLD81UrUQ/isjFdFio8AbBESq
	 mMr9BUOCR/8NzySAMShpsJWncPya1DbIyV0W54pSLcz9iT8nREGsignZf3/0z5/xVtPUT
	 oYpoqEpznzV6Z28DWU/yLc179uraLaElwv1YhkXzvOaVHjb6naolYiWjES1LzscW8aJAT
	 rivSRdG8J6F7k7mmFkpU3xfnBCRRkQ2pOCVMqUy0pMFPS3ueH1N6/CtLHHTB4EBBPOhiq
	 Mgl+1XEwKHN6YPiKNTicVz9DToy1RJRrkVQL1Qe/ztkJjzFXD+U9k9AxkcXxxCcdmqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gq96lVSi;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABC5606A68A
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 17:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ABC5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gq96lVSi
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso18577725e9.0
        for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 09:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787653; x=1798392453; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Tk0PvN6n+RJ3HYbmxD3WLqZaoqst0Q+UmF8nc8xOGrU=;
        b=gq96lVSisKaJVmzpAxIa5JiwJsV1qspa5FpP5Z9H++Wq69YWdLWuCkFEK22PBgP/Km
         oc0KiyX0Gf/Mj83dV6eOx6oUFixKvm9YqKHdr5JPM2w2ySqDNuSHy/fzm25vrjdJuLAk
         cjKR2PVex8cJ0Dr+HAaI3Y3YgAo8leiX+CGh8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787653; x=1798392453;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tk0PvN6n+RJ3HYbmxD3WLqZaoqst0Q+UmF8nc8xOGrU=;
        b=XQqLco5PgJcT1HM3ukDijaBjbZWyGW7RHStJoG70FjzpMYltcsGpp70mmDXNd7dVpt
         3NKr53J9k41eETrdiiV6vBtTIhw1/TtFHaMxya4ppL1BO7CTqOvp53PxG0fFsOQL9qO2
         A3vtFJgOBkWSh8EJmghvWOiNGZ5dHjIKgb9qcrwIG6tfOh1XuZuo2W5yLfd0i9QdR3PH
         Yv03260+OcXP2m3k8UH0tNYNij9xMMRjWQ+OYRa2T71mRm/8Yhk5hmaxuKwGOTaKyq3b
         tStwT5YwIN1m47YRIhk2PDb/ZEr8y6enrfqqcb4rPJj4xlJIRdM2MoummCXlGtG1h1/C
         pVrw==
X-Forwarded-Encrypted: i=1; AL+hErFaImtA43+HBkeYyjzUbQAexbU/S9BtJofU5IWURZiB0bzH+sErWtdV5bEU4MBT9R+PGDTH8CI/v/3CLlHbLAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uENAqN2memvqwynCtUoLq5OrJTEibv9LJiae2Nv20a8qPLIjIVo
	KjhPrXGFY2Oj7GtQBbdjCwUFyyRMCIQFXg2aqhBvli8CS4TegcU1tILLVqZ7nOZM9V8=
X-Gm-Gg: AZFdTZdcsbcdRhkeWgCCwnX2WqVJafva/kUp/8MkwCg87VkXpvPo37bOcxGf2LIElZQ
	6JtmYJYU83EeJPdb1PZFomT9IX5au5agzCat05iQWZwQWkiYHKCASK/+gfbuV5a3ecLVKDosYW9
	/IQ1OU0OAM7LLVGmNmy2Z81WvWLp0v4G/PQ4Tj+9DVpoPAxm3eEmI9Ky9Di7xph3h3ZAuSvjLgR
	b7clc0ER4rpjyqWfo7cHPAnBEaI3aDRzhnm9+A+HGpupxAphTMj44C/U4AK9OLoAjltN03ESYza
	acmJSFqJnmW/sGLrK/ewwpS6TmlJ2wrRHp5jKqUKCbJ2d1PoOgCnwkP3Ofq8E2kGPOwtYOeWenZ
	fMNh2vzR3Ws8v//XOSea+qFQqNtcTR2+VdWEipJjmdTyy03GdBJsq7sLwBmtYTn0wvWVF5CIZ7i
	CG7Le5ILF/zdvtX4SGAn38dqIKcX2Jw1iEqFTFrFuA4jvMErxM9TRnJi/jQ0maLzwteIMfkSoMh
	DYCoWIRGdCA02VaR+FNjWs085zt66g1Z6bTEjTH1wpSwAG2CufalnhyhFHLqRp+zcgO+Lq7fNcT
	DgbOxFFwIj/mY1oHunEiU0NKN9GvIwtipGvp1YUvijGFPFEPWJDfFCo/V7D7pOhss29MFwYkKsJ
	ficT0WmJhGkCI0jFMDUcM5cfgV5q2HaItG/RD4uF6z1niKwd/zmVz2lIrALQtBsuomQPLWD0E31
	w0/fD2D4+oCObBjEieC29t7UsJcx4wFMp5PqLJQhyiVXdiLARMI/EogxPLFYjHWaO6GUe1yXMgh
	3Hc8RADwZmVKaGRxuiyT5UlSQEKNHUKxb7pdwEsrggs2wmg7oDVgu4xj6IC8M6n
X-Received: by 2002:a05:600c:4183:b0:4bc:231a:e655 with SMTP id 5b1f17b1804b1-4bdade3dcbcmr74216125e9.5.1797787652933;
        Sun, 20 Dec 2026 09:27:32 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm11260094f8f.50.2026.12.20.09.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:31 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:29 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 4/5] mm/mseal: remove VM_SEALED_SYSMAP
Message-ID: <76c2bd69b470104eacb7bf3191a3b154dc77803b.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

__install_special_mapping() now seals system mappings itself, so
passing VM_SEALED_SYSMAP to _install_special_mapping() no longer does
anything. Let's remove it from the callers, and remove its definition.

No functional change.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Acked-by: Will Deacon <will@kernel.org> # arm64
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/arm64/kernel/vdso.c     | 9 +++------
 arch/loongarch/kernel/vdso.c | 3 +--
 arch/riscv/kernel/vdso.c     | 2 +-
 arch/s390/kernel/vdso.c      | 2 +-
 arch/x86/entry/vdso/vma.c    | 5 ++---
 include/linux/mm.h           | 6 ------
 kernel/events/uprobes.c      | 2 +-
 lib/vdso/datastore.c         | 2 +-
 8 files changed, 10 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/kernel/vdso.c b/arch/arm64/kernel/vdso.c
index 50596dab23f9..542adc47cd02 100644
--- a/arch/arm64/kernel/vdso.c
+++ b/arch/arm64/kernel/vdso.c
@@ -127,8 +127,7 @@ static int __setup_additional_pages(enum vdso_abi abi,
 	mm->context.vdso = (void *)vdso_base;
 	ret = _install_special_mapping(mm, vdso_base, vdso_text_len,
 				       VM_READ|VM_EXEC|gp_flags|
-				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC|
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       vdso_info[abi].cm);
 	if (IS_ERR(ret))
 		goto up_fail;
@@ -254,8 +253,7 @@ static int aarch32_kuser_helpers_setup(struct mm_struct *mm)
 	 */
 	ret = _install_special_mapping(mm, AARCH32_VECTORS_BASE, PAGE_SIZE,
 				       VM_READ | VM_EXEC |
-				       VM_MAYREAD | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD | VM_MAYEXEC,
 				       &aarch32_vdso_maps[AA32_MAP_VECTORS]);
 
 	return PTR_ERR_OR_ZERO(ret);
@@ -278,8 +276,7 @@ static int aarch32_sigreturn_setup(struct mm_struct *mm)
 	 */
 	ret = _install_special_mapping(mm, addr, PAGE_SIZE,
 				       VM_READ | VM_EXEC | VM_MAYREAD |
-				       VM_MAYWRITE | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYWRITE | VM_MAYEXEC,
 				       &aarch32_vdso_maps[AA32_MAP_SIGPAGE]);
 	if (IS_ERR(ret))
 		goto out;
diff --git a/arch/loongarch/kernel/vdso.c b/arch/loongarch/kernel/vdso.c
index 1edc8fb720de..c9ffc124bfb1 100644
--- a/arch/loongarch/kernel/vdso.c
+++ b/arch/loongarch/kernel/vdso.c
@@ -109,8 +109,7 @@ int arch_setup_additional_pages(struct linux_binprm *bprm, int uses_interp)
 	vdso_addr = data_addr + VVAR_SIZE;
 	vma = _install_special_mapping(mm, vdso_addr, info->size,
 				       VM_READ | VM_EXEC |
-				       VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC,
 				       &info->code_mapping);
 	if (IS_ERR(vma)) {
 		ret = PTR_ERR(vma);
diff --git a/arch/riscv/kernel/vdso.c b/arch/riscv/kernel/vdso.c
index 5666cec180ac..4213de6afb9a 100644
--- a/arch/riscv/kernel/vdso.c
+++ b/arch/riscv/kernel/vdso.c
@@ -140,7 +140,7 @@ static int __setup_additional_pages(struct mm_struct *mm,
 
 	ret =
 	   _install_special_mapping(mm, vdso_base, vdso_text_len,
-		(VM_READ | VM_EXEC | VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC | VM_SEALED_SYSMAP),
+		(VM_READ | VM_EXEC | VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC),
 		vdso_info->cm);
 
 	if (IS_ERR(ret))
diff --git a/arch/s390/kernel/vdso.c b/arch/s390/kernel/vdso.c
index a905f989f910..a9dd3876e7fd 100644
--- a/arch/s390/kernel/vdso.c
+++ b/arch/s390/kernel/vdso.c
@@ -65,7 +65,7 @@ static int map_vdso(unsigned long addr, unsigned long vdso_mapping_len)
 	vdso_text_start = vvar_start + VDSO_NR_PAGES * PAGE_SIZE;
 	/* VM_MAYWRITE for COW so gdb can set breakpoints */
 	vma = _install_special_mapping(mm, vdso_text_start, vdso_text_len,
-				       VM_READ|VM_EXEC|VM_SEALED_SYSMAP|
+				       VM_READ|VM_EXEC|
 				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       &vdso_mapping);
 	if (IS_ERR(vma)) {
diff --git a/arch/x86/entry/vdso/vma.c b/arch/x86/entry/vdso/vma.c
index 4bd3b22beea9..e49d4e4d7b67 100644
--- a/arch/x86/entry/vdso/vma.c
+++ b/arch/x86/entry/vdso/vma.c
@@ -178,8 +178,7 @@ static int map_vdso(const struct vdso_image *image, unsigned long addr)
 				       text_start,
 				       image->size,
 				       VM_READ|VM_EXEC|
-				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC|
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       &vdso_mapping);
 
 	if (IS_ERR(vma)) {
@@ -198,7 +197,7 @@ static int map_vdso(const struct vdso_image *image, unsigned long addr)
 				       VDSO_VCLOCK_PAGES_START(addr),
 				       VDSO_NR_VCLOCK_PAGES * PAGE_SIZE,
 				       VM_READ|VM_MAYREAD|VM_IO|VM_DONTDUMP|
-				       VM_PFNMAP|VM_SEALED_SYSMAP,
+				       VM_PFNMAP,
 				       &vvar_vclock_mapping);
 
 	if (IS_ERR(vma)) {
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 94fe03e968d6..f55316b14974 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -569,12 +569,6 @@ enum {
 /* Temporary until VMA flags conversion complete. */
 #define VM_STACK_FLAGS vma_flags_to_legacy(VMA_STACK_FLAGS)
 
-#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
-#define VM_SEALED_SYSMAP	VM_SEALED
-#else
-#define VM_SEALED_SYSMAP	VM_NONE
-#endif
-
 /* VMA basic access permission flags */
 #define VM_ACCESS_FLAGS (VM_READ | VM_WRITE | VM_EXEC)
 #define VMA_ACCESS_FLAGS mk_vma_flags(VMA_READ_BIT, VMA_WRITE_BIT, VMA_EXEC_BIT)
diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 6015289fd92c..e1d08f68f646 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -1729,7 +1729,7 @@ static int xol_add_vma(struct mm_struct *mm, struct xol_area *area)
 
 	vma = _install_special_mapping(mm, area->vaddr, PAGE_SIZE,
 				VM_EXEC|VM_MAYEXEC|VM_DONTCOPY|
-				VM_MIXEDMAP|VM_SEALED_SYSMAP,
+				VM_MIXEDMAP,
 				&xol_mapping);
 	if (IS_ERR(vma)) {
 		ret = PTR_ERR(vma);
diff --git a/lib/vdso/datastore.c b/lib/vdso/datastore.c
index 1426bf4e0c12..e8933ff44aa4 100644
--- a/lib/vdso/datastore.c
+++ b/lib/vdso/datastore.c
@@ -124,6 +124,6 @@ struct vm_area_struct *vdso_install_vvar_mapping(struct mm_struct *mm, unsigned
 {
 	return _install_special_mapping(mm, addr, VDSO_NR_PAGES * PAGE_SIZE,
 					VM_READ | VM_MAYREAD | VM_DONTDUMP |
-					VM_MIXEDMAP | VM_SEALED_SYSMAP,
+					VM_MIXEDMAP,
 					&vdso_vvar_mapping);
 }
-- 
2.56.1

