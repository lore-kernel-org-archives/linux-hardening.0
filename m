Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701577;
	b=RweuM3s0noAzQUsNwp06Vk0uI/0Cr19hecnxMMPT0V6EetHwFC9wFIT6ZPa7UIuJ1HRi
	 Fe8MUZSwtdnaYaMwc9uORECxQZQzO5xrO7oq7Dl/K0xbvbx+1nqQ4mn9DCf/NScslvwmA
	 KojusC4BXUUM73JlJfI1+jGPS6cfEg2IdZbiXwO0A7wx0ph7TX9UAA2aGzjLb7skDaGVa
	 mAUhp13K+BBpeN4wu/Y+JvBgob77SMlwhMHbkqgUIQaY07TpOQQnWZlK06RiPzALq77K0
	 Ifd950B19oAH+0h7FZNJ8yOJcExI3AVuUHpHQvsBR6M1++a6S6feAhAEqXlPZY2Ko+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Gga4/HsdR2/u/ii9kAQD0+xRANM8Uz+ZNUJk1j7DAX8=;
	b=RCmdUZnivTk8wkW2P3szQC4g1/j2L/xg8xUUXIsJfLryFk/P5OWhc90l0MuU08H/V6zv
	 Vl18npqzkKyRktXAep9MKWMRtizasCSSVEoWsoEPVq3t5xKhlYub6eLhIZMXUxkv+1PlH
	 cX+5qNlowGm+9MzSLnK33Q43fyUruei9B6U33S6XRXgfJph8gxjxKkFQWKz3G0w6J9gzP
	 j7bA+KMnOABAOlv3TXNuevl+bjbdO+pID/jGL3dn3rcfHnzRGUvPKljzqZXH3wL9ovUoL
	 4daHZABZcSCBvybH0V2lwtWvl/nUxm2bBFR6vgJxy7Ltndtw1gc0NdjAK2ZVjb4AkyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZUgLuuoE;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7C0606A330
	for <linux-hardening@vger.kernel.org>; Tue,  8 Dec 2026 03:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B7C0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZUgLuuoE
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a9be758734so3261575f8f.1
        for <linux-hardening@vger.kernel.org>; Mon, 07 Dec 2026 19:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701575; x=1797306375; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gga4/HsdR2/u/ii9kAQD0+xRANM8Uz+ZNUJk1j7DAX8=;
        b=ZUgLuuoEi73lIcAred1mS4SzrWxWUJM72TdZA5lOl926Kjsy0VenSIrTa6UvJVysLT
         NpivbxgAW6+rDX/URWb4X+YPIyqR+qYZO0UnVFnAi4+j7aooHF4T1Yr5+0nrUrik/1Ig
         5LwUmsG88JenczX4txVc8lcxNxIYe9l32Aa5I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701575; x=1797306375;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gga4/HsdR2/u/ii9kAQD0+xRANM8Uz+ZNUJk1j7DAX8=;
        b=Ax/09qzVeU7a6uSpboFIWIJjhg9MGV8kVJduEuVTUeixRcD/5cHvrbeaINk6lseAob
         sUPP1wcbupPD4A6n5jqcMvslwhyQpZEBJGFsNyRM+RbNZY/FcObmmlia9235Qxhb3wTX
         kVzrCyqTDYP/KuUv7yjtZax9/TWmIfKqUlbjYr9GZCZo/g2qhLNaaLUjbUDy3+XRNgG/
         NpH0AV3axxcsIx8c6lqLL8sTIQK6GEBf0xbUqfHkzxIxB3AkJXNdzgBTgpyT9tQ19aMQ
         c1N8sCukCVXZBqKGWtdYzC/05suOtRIJ0s3+NSaTYTm48ngo8VPLG2HF+1cpvCLaVvHq
         tkPQ==
X-Forwarded-Encrypted: i=1; AL+hErHkzqvfqpDVs+NlaCtwCMD1NSBohJfSqvPOFal/Byj8gFs8z9nG3J4mPJNu0OvFDFrlHYOVZeu64aMpeKFAnRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF980IUSpXfEpxI8AbmR9+mJv5FNxDwuuoUwU4rOgHE6ISrSE46
	xrCnMipG+arSwpgY4lMF/4Evoje+CLp5B0/VWkbEXCAYcs1D6oKEs6JI7m4h/Zg7hFk=
X-Gm-Gg: AZFdTZfwgoylEzwwaS8chYMSb3YzcIH6Juu8/c2s55BOfiOKMioLBmWkaG7purFtHXf
	YdxI9dQMefs+rSI+wHcmat5jgGb7vRa90iwUIFVZrxXD4G8+YOUq7Fc85Y/52WoDVydvrm+J3XN
	7ek06G4fmNep7enwIfKqHe/EGbIMtx72bnIabdQgDDfUJAIckqUzsx7/A0JneKPw7Q59mlTWfOq
	5p26yuKaMMYf8JLb/5jhRYpYkn142iHXRuTmqrz26gci3eCE0NvStSFRx6y/lNYjS99wbJFm7OG
	tvIPdRChYagJwNNnRmoayxoDUuQXN8739JuZgHIlzM6dhVLRtNT4+3r9yumpyzkfi56Gby3LSJi
	dMgTWnZ4MEWu2gCufnqGyNwS74W29j3RwV/cZwAz5OGtcs1zow9k973wKLvDuwmH84X2FBu1XQw
	YmnQxcPehHp/Tp5Lh0Nwx+DchamTJTzoB11SPjlyTQWU2GJhKGhzK+xLolBfimB4Kd/CL7vZPq/
	tfUTm/aUbs4YoeYTAlEXQII9DPTvoZUC2D6IBadJiwaNvL8CoQf8+y7hurzrlFVKvHL2texbpRV
	9/5Q9zCANpyVh2cAjovPfozSomIXlLRMFQ3hG656hB62eE9i9yAI2zamn+DHGM9ZfOkSWDxqMh+
	eBOZ7cRiC0EEk/U4xz/Gq8fmdlZC0MbvStqerP4uFzvkalnzJiepu1gBQx7ELfVvY9KJ4lC+pUl
	5Z8Ho7KV+3X8ZNpcU/6F6nXZ1A1KxUmB6HCa/MsLgZ4uqV6sAZA38CtdGaSUGa
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr24127695f8f.9.1796701575279;
        Mon, 07 Dec 2026 19:46:15 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc422sm4900297f8f.37.2026.12.07.19.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:13 -0800 (PST)
Date: Mon, 07 Dec 2026 19:46:02 -0800
Message-ID: <fc20abc860f63154161465bcb7b0185ec90e1f59.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
as the vDSO, when they are created. These are read-only or execute-only
mappings which every process trusts, so sealing them means that a memory
corruption bug which can pass a bad pointer to mprotect(), mremap() or
munmap() can't be used to make them writable, or to move or replace
them.

However, sealing can only be chosen at build time, and it breaks
software which moves or modifies these mappings. This is not ideal,
since hosts which want sealing and hosts which run such software then
can't share a kernel.

For example, at Meta, we build sealing into the kernel for our VM hosts,
and we'd like it on as much of the rest of the fleet as possible. The
problem is that the rest of the fleet also runs things which it breaks.
As one example among many, Reverie (which our deterministic execution
tool, Hermit, is built on) patches the vDSO of the processes it traces
by injecting an mprotect() [0]. So right now the hosts which want
sealing need their own kernel image, and this option is one of the
things which forces that.

So, to improve this, let's add no_mseal_sys_mappings. That way one
kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=y, keep sealing on
by default, and turn it off only on the hosts which need it. Kernels
built without the option are unchanged.

Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
default and already documents that it breaks CRIU, so let's drop the
dependency. For the same reason, the documentation no longer needs to
say that it can't be enabled universally.

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html # [0]
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           |  9 +++++----
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.h                                        |  5 ++++-
 security/Kconfig                                | 12 ++++++++----
 5 files changed, 36 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..3d01876de9d9 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4606,6 +4606,13 @@ Kernel parameters
 
 	nomodule	Disable module load
 
+	no_mseal_sys_mappings
+			[KNL,EARLY] With CONFIG_MSEAL_SYSTEM_MAPPINGS, don't
+			seal system mappings such as the vDSO. Sealing them
+			breaks software which moves, unmaps or modifies them,
+			such as CHECKPOINT_RESTORE (CRIU), UML, gVisor and rr.
+			See Documentation/userspace-api/mseal.rst.
+
 	nonmi_ipi	[X86] Disable using NMI IPIs during panic/reboot to
 			shutdown the other cpus.  Instead use the REBOOT_VECTOR
 			irq.
diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index 060c9829306b..0efdc5469085 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -143,12 +143,13 @@ Use cases
 
   If supported by an architecture (CONFIG_ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS),
   the CONFIG_MSEAL_SYSTEM_MAPPINGS seals all system mappings of this
-  architecture.
+  architecture. The ``no_mseal_sys_mappings`` kernel command line parameter
+  turns this off.
 
   WARNING: This feature breaks programs which rely on relocating
-  or unmapping system mappings. Known broken software at the time
-  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-  this config can't be enabled universally.
+  or unmapping system mappings. Software known to break with it
+  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+  and rr.
 
 When not to use mseal
 =====================
diff --git a/mm/mseal.c b/mm/mseal.c
index 7a8ac66dc215..271b44e628c5 100644
--- a/mm/mseal.c
+++ b/mm/mseal.c
@@ -7,6 +7,7 @@
  *  Author: Jeff Xu <jeffxu@chromium.org>
  */
 
+#include <linux/init.h>
 #include <linux/mempolicy.h>
 #include <linux/minmax.h>
 #include <linux/mman.h>
@@ -16,6 +17,17 @@
 #include <linux/sched.h>
 #include "internal.h"
 
+#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
+bool mseal_system_mappings_disabled __ro_after_init;
+
+static int __init early_no_mseal_sys_mappings(char *buf)
+{
+	mseal_system_mappings_disabled = true;
+	return 0;
+}
+early_param("no_mseal_sys_mappings", early_no_mseal_sys_mappings);
+#endif
+
 static bool range_contains_unmapped(unsigned long start, unsigned long end)
 {
 	VMA_ITERATOR(vmi, current->mm, start);
diff --git a/mm/vma.h b/mm/vma.h
index f519d13e119b..82245fbdf250 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -799,9 +799,12 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
 }
 #endif
 
+extern bool mseal_system_mappings_disabled;
+
 static inline bool mseal_system_mappings(void)
 {
-	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
+	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS) &&
+	       !mseal_system_mappings_disabled;
 }
 
 #if defined(CONFIG_STACK_GROWSUP)
diff --git a/security/Kconfig b/security/Kconfig
index a773985726a3..3af1b94665fb 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -53,7 +53,6 @@ config MSEAL_SYSTEM_MAPPINGS
 	bool "mseal system mappings"
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
@@ -64,13 +63,18 @@ config MSEAL_SYSTEM_MAPPINGS
 	  No specific hardware features from the CPU are needed.
 
 	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
+	  or unmapping system mappings. Software known to break with it
+	  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+	  and rr.
+
+	  With this configuration option set, the feature can be disabled
+	  with the no_mseal_sys_mappings boot parameter.
 
 	  For complete descriptions of memory sealing, please see
 	  Documentation/userspace-api/mseal.rst
 
+	  If unsure, say N.
+
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1

