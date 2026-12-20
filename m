Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787651;
	b=UruIWat+cVceSCcux2W1tGF5DDrj3YTCme25J9G5LCB7JlTNx174RXEAnMtcghFWbRhy
	 I8QIEEjJgNY11YY7UIFcwU1Kq3d9e6CmUGT/yaHvz1Vdo2i8Dla87z9eG77pfuNHvStVW
	 qMTQUGhc1uYCdU3N4OWuucro+8YEhKs3r2mtCyGL5EDSqPBY2GolzgIP7G48gv1/JvUGt
	 mCKjdG40R3uOlzE2x7cYzSATcVmd/g7fs8ENtYFKCKe2IOF1Xp8TEbjAzozvzQCQfg9Z8
	 KiRoITwbPbnOGBW2afUZ6TNki+YgTb++IJOfaQLclnoavp6UrPiwRyz4xF5q+2nP/Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=t06hrNrwqPJj1fd4gswuPpZDS1mIe8Rkn9i+ayZXp9s=;
	b=e7IMldfTKwCeiQZNaCBUexkcshM3PdGCMtATirPKKoAWWXg3Ee4Lut1nnzSmEPRlkjWW
	 PYshF/ZIYOB8hNkxPKBEfVMxsJFh83+sE3hz7b9aUgsTv4jH1vWvjq2IgWYpK+H7AZRJb
	 6QCOhdMJdqsuUyBCoTpWJm95dKgBuCyieEcubcHj0+CU7ufmi8cuEpiptYQE7ruiT02nH
	 gUsIpECzBBZSEttqEBca+JsIom7bHEPSJb6AsSs9I1mh5RJpyhY229E+XjCFrScTKJ6cM
	 asUjMFj200mAm5pKv8cMfqVI4ORLfZtNVi0LNvnVRMCqkJM9OxgjIU5nsXfg+ZniyRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Or+m4reF;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C40606A6A3
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 17:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C40606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Or+m4reF
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so2881445e9.2
        for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 09:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787649; x=1798392449; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=t06hrNrwqPJj1fd4gswuPpZDS1mIe8Rkn9i+ayZXp9s=;
        b=Or+m4reFJMMaDEUntG+t0918/T/lvXAXngEq20eWTqhtgI4hdIkuTG9ARCrF0UgErR
         9JZ9jNpIWBbsmRpXRdxItiA5NoIBuoo4iVFyxsWaD0S8y7vi2OWfHsANqjNFNPFi0gM0
         f56hsQ28prnqPHwWowkIls4lIkWVqgWpT1fq0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787649; x=1798392449;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t06hrNrwqPJj1fd4gswuPpZDS1mIe8Rkn9i+ayZXp9s=;
        b=n418ipK9wuTuF0gxRM/KMvcGVLcBMW/Vhj1/w8KLi/dGl9SPf/fcCdsAgmGOuTjQ81
         rUM1ZWEVN0u8g8ol1g7tHf8oAOfL/a9SSoi6Fb/zFFlgzinqs0IkovqVt7rC3U8G44FW
         vMYs8qRyto+9sVA75THll8rF31P9gv8/uh0HLnA6W4XkUZvqu4QQhNdl8kZ9+iHtpbzx
         tokJqW5ZkfP65LmE0sA/ekzGh44gHSV3L4Gt+4Xgi25GU+Btd9wRrlPhMS3geDmgLzlO
         T2qZH2ifMxogn3Z+vLSRb4t1T7dz3FI9fuGIBxj6qwvJrK4SnzGKlltQMi0M5weTI9gX
         O2qQ==
X-Forwarded-Encrypted: i=1; AL+hErFsmJufTJFwn3i6JoCSfPkxsGWQ479YFB1Ca6CBp2jE7vQwDKJx3caWzAMjxVgx0wJMiBqfY538yti4lzESNto=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+r14fb+E8tibaoQwiHbzPdaSXDWmgc6MJIyAtGJoau+C8QAPk
	TdMuCh4eEGYOESk+WkyLwWEKe4ti9D+C1g4oqDipmRJ9mMmu8aCgQWPiCPzNWg/Mo4U=
X-Gm-Gg: AZFdTZfwO6lsAmH8I/IUtTpQNuJvEQQKSHVHBAw9D3e7/1Dt95QYcnjV769BDizNW/m
	C8gE96d3TUpCNFETwSydl9u2A7pHAhixrPjjTmg4RaG79QP5nuVs8lvMqOxmYraGhI7HqFX/qgn
	feaoOFxmBUJ4cBrGScoLWRefwNunNaNTofFE2tSF7rJOqftDrWzrwOL+h386xJxe+9Fe6bnwJLN
	ln8d0VX50WmuUlLGWtKq3PJa2IJttC7xU/Ism8Lb3nSJTPfgv976/QkLbb8MeemrvD09N057811
	yeSO0PKJeMGxEsPwOpr3NB6Dtbk9pyDnhtjJl6dmZk6Kt/WGUfEzt0qM3Nd426OJLm014Cd35Uf
	xAl6XWL6VMxvpyVA0zUtrALUKDxrI9/3Okko5EEvDB6FrAb6gWnXvzcHlqjUFReSgLFaxRuwWsM
	kkX3PtBTP0C5QpeW+pUAIZ9JGHO8Lq3ZlW1kjMJxdr2oiLvH6Qu03p8o/dhSrAasyX/gTAA6QP9
	6ELDs1ASNy20wnfH6eNpYlBmI0Tlw/Hfs6cktPFUhT/xSP+u9nDhqysavmDseTll7KWruS/bjKV
	AkzbcKJByZFHIqw/PcTE20TgvMFHb1M+IRuddgsYyAB7gsMoNoBWcHDOdWajBajT3QdwZI1iCZA
	MellpIdhHYg8PPIGYtG9Bkvk65VkA+WM6QErBvjD60uEtAand1qahuIh39WZlt1LX6Dbo+0zXf5
	JMsnfHo8jFdSgQopxqfuaHQQ7uHsk6h+DFl+6ge/rfNbiQRYS5zwVk4RbmiYRXmErLwqo94eUBm
	tXJvX38tP1zDT3hp43SzVSVt47g+6r9RTXFFhRargHML8LtCttQ6E+fw3siuBixRg==
X-Received: by 2002:a05:600c:3b20:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdc1d2f0d9mr17012615e9.32.1797787649365;
        Sun, 20 Dec 2026 09:27:29 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm131810395e9.0.2026.12.20.09.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:28 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:26 -0800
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
Subject: [PATCH v5 3/5] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <212de1ec48fba19e9e4ecad374fd2fdbe263ec7d.1797787473.git.chris@chrisdown.name>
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

VM_SEALED_SYSMAP isn't really a VMA flag, it's an alias for VM_SEALED or
VM_NONE depending on CONFIG_MSEAL_SYSTEM_MAPPINGS. Every caller of
_install_special_mapping() on an architecture which supports sealing
system mappings has to remember to pass it, and it uses the legacy
vm_flags_t API.

Let's instead have __install_special_mapping() seal the mapping itself
when mseal_system_mappings() says so. The callers still pass
VM_SEALED_SYSMAP, which no longer changes anything, so the next patch
removes it.

The only special mapping on these architectures which didn't already
pass VM_SEALED_SYSMAP is the x86 uprobe trampoline. It can't be sealed
when it's installed, because __arch_uprobe_optimize() unmaps a
trampoline which it has just created if optimising the probe then fails.
Let's add no_seal to struct vm_special_mapping for it, so that it stays
unsealed as it is today.

Since architectures no longer have a flag to pass, update the help text
of ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS as well.

No functional change.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 1 +
 include/linux/mm_types.h  | 2 ++
 init/Kconfig              | 6 ++++--
 mm/mmap.c                 | 2 +-
 mm/vma.c                  | 4 +++-
 mm/vma.h                  | 7 ++++++-
 6 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..24e44ef707b6 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -623,6 +623,7 @@ static struct vm_special_mapping tramp_mapping = {
 	.name   = "[uprobes-trampoline]",
 	.mremap = tramp_mremap,
 	.pages  = tramp_mapping_pages,
+	.no_seal = true,
 };
 
 
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index cd742c4dc5f3..9276865caa86 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1792,6 +1792,8 @@ struct vm_special_mapping {
 
 	void (*close)(const struct vm_special_mapping *sm,
 		      struct vm_area_struct *vma);
+
+	bool no_seal;
 };
 
 enum tlb_flush_reason {
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..c5ea7077099d 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1956,14 +1956,16 @@ config ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	  A 64-bit kernel is required for the memory sealing feature.
 	  No specific hardware features from the CPU are needed.
 
-	  To enable this feature, the architecture needs to update their
-	  special mappings calls to include the sealing flag and confirm
+	  To enable this feature, the architecture needs to confirm
 	  that it doesn't unmap/remap system mappings during the life
 	  time of the process. The existence of this flag for an architecture
 	  implies that it does not require the remapping of the system
 	  mappings during process lifetime, so sealing these mappings is safe
 	  from a kernel perspective.
 
+	  All of the architecture's special mappings are sealed, apart from
+	  those which set no_seal in their struct vm_special_mapping.
+
 	  After the architecture enables this, a distribution can set
 	  CONFIG_MSEAL_SYSTEM_MAPPINGS to manage access to the feature.
 
diff --git a/mm/mmap.c b/mm/mmap.c
index 43e2a1ede9b8..a5bbc4b443be 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1491,7 +1491,7 @@ struct vm_area_struct *_install_special_mapping(
 	vm_flags_t vm_flags, const struct vm_special_mapping *spec)
 {
 	return __install_special_mapping(mm, addr, len, vm_flags, (void *)spec,
-					&special_mapping_vmops);
+					&special_mapping_vmops, spec->no_seal);
 }
 
 #ifdef CONFIG_SYSCTL
diff --git a/mm/vma.c b/mm/vma.c
index da7f3b077007..d433b73252fa 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -3706,7 +3706,7 @@ struct vm_area_struct *__install_special_mapping(
 	struct mm_struct *mm,
 	unsigned long addr, unsigned long len,
 	vm_flags_t vm_flags, void *priv,
-	const struct vm_operations_struct *ops)
+	const struct vm_operations_struct *ops, bool no_seal)
 {
 	vma_flags_t vma_flags = legacy_to_vma_flags(vm_flags);
 	struct vm_area_struct *vma;
@@ -3718,6 +3718,8 @@ struct vm_area_struct *__install_special_mapping(
 
 	vma_flags_set_mask(&vma_flags, mm->def_vma_flags);
 	vma_flags_set(&vma_flags, VMA_DONTEXPAND_BIT);
+	if (mseal_system_mappings() && !no_seal)
+		vma_flags_set(&vma_flags, VMA_SEALED_BIT);
 	if (pgtable_supports_soft_dirty())
 		vma_flags_set(&vma_flags, VMA_SOFTDIRTY_BIT);
 	vma_flags_clear_mask(&vma_flags, VMA_LOCKED_MASK);
diff --git a/mm/vma.h b/mm/vma.h
index 0dacecb7ba27..8ed50a9813a7 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -799,6 +799,11 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
 }
 #endif
 
+static inline bool mseal_system_mappings(void)
+{
+	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
+}
+
 #if defined(CONFIG_STACK_GROWSUP)
 int expand_upwards(struct vm_area_struct *vma, unsigned long address);
 #endif
@@ -895,6 +900,6 @@ static inline int mmap_hook_validate(unsigned long orig_start,
 struct vm_area_struct *__install_special_mapping(struct mm_struct *mm,
 		unsigned long addr, unsigned long len,
 		vm_flags_t vm_flags, void *priv,
-		const struct vm_operations_struct *ops);
+		const struct vm_operations_struct *ops, bool no_seal);
 
 #endif	/* __MM_VMA_H */
-- 
2.56.1

