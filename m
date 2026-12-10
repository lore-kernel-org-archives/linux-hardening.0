Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862784;
	b=vs0mjnRp9/DbUQiuWggCNmaXJg0j26BONFhMFweWUnpiEYrwCd1zI5PZlZgG4O8T6MZ3
	 hoNa7dG5weKtr/AisZZqURaXpODiS1GQmSL2PogjBqgzQpvm/5bLsaQcqGXyE76QcycvY
	 KGBT+qrjKg2CuOlAAtNuewtoEftsSCQNT+uIyNsR4psO03GRz5NjxbVT0KZXOhk5T5X78
	 gTQLt22mUPMJ/i5KqxrnrWZqjV78AaB++ivLYTqIIglb/w0f8D3tAXjyY0ByvIqjXk8/X
	 fqX9DBXpJWiDfwSLuKQacGQZPgScPuelv/pExMdlJEHV+2ybh4Gy60wFkT5Jnq7FpKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=HrwGb+2z3qiE35JPGn3FnEMoGk9xMSpVLLEICpf6evs=;
	b=kghv1Tzirt1EcZfwN1IYe6+UVI8siEAQXrOgscYL6t0DwV6o9onfIM8IPLpwdc8H3OIH
	 TNxDNJbBw0Fq61kkVGwPTmWjh4JAbISOqQaM7TXYd0I3rOtTa2xYFN/Q2vg/UoGSTaydx
	 7zlabk/mfCDmGgLmu1ki+Ikavk8xHi/R5xonOowgtWCmyboGcILK8v2lLU4wMN/TxfDoD
	 /sSXFEAbJ3uUPTQ17MQK3JJ6HC6SFqCIwONAxqPU7LgaxdmkdMAt2aKU/PT1+FYgUEF4l
	 nooon17bE3OmWozFRmtG/b6ij3TajA9H6SttrJTrTvgg8SDtF/CWxm9nBWIlJcYzN5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rFrD81nD;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497B3606A323
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 00:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497B3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rFrD81nD
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b5c0d8a835so18217357b3.2
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 16:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862783; x=1797467583; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HrwGb+2z3qiE35JPGn3FnEMoGk9xMSpVLLEICpf6evs=;
        b=rFrD81nDTr519wm+Js6FH98l+hSpqKGY0sG+RLKFfxii/sV0YxTxVf2JZREBUJ0Up6
         79LgSr13lMdscWM/yrQe61364qsTTwhBHGMRC10DrTb1vZ1K+VDPVBCwj9/1kOfLbQoz
         jjp38Wu4h4eTnu1OLvXGjf71Ogi+9RyeiUvT4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862783; x=1797467583;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HrwGb+2z3qiE35JPGn3FnEMoGk9xMSpVLLEICpf6evs=;
        b=pqek5UePC6z63rrYo+vq5DCoLW9mghnrL3M1YwjQ1gUWy0tLeq9FnBOZhwFAz/Cl0V
         e4bAT5yGsGI2GTJ9hp2z2yPUrY95QIMORkBlmoXOBK2t9TVEXscUp35c+/p6kHYqvyim
         bd0bWf2SQqcUcrU28VD8++HRbtlWEI2nhXUuxf2ucZDQ6K6fmsU8WwkhVP3C36AJln1F
         5ZA4bNaPZ4U/7VYxy+0z8lkeCvJArE021Q0XQFTISPGDVMVqn0GcFI0BDbqsOEudmAIe
         gLbRKesfKRuR+SUiNJ7w/Grf0/H1WbkzsFE1I0lKthiJw/TOpkc3eDbE7nE+JelwoPw2
         iQiA==
X-Forwarded-Encrypted: i=1; AL+hErHZSIHeT9YXr6ZqAuII18AiXAvT5t7GOc8fxZkDEBiZnVFO6NwjQvYula7CszVvh8RJ8ghQ+ToE1AWM6MlQi3U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pDP4IGicWHDD13O1+bmyPhTTOYIG/NQ/qQUa1IgEAm2JFb76k
	NOX7Qrw/9ML9LQ21q5PhcqDNaymUzYlmOa3nZ8IJIbU35/pOvCRUmER8UNkh4U7N3Ks=
X-Gm-Gg: AZFdTZe4xAPgnQkTftoYzFOz6kHnBEJ9gQlgbBCX9Sgm4EpqcjZ/IijppArJ61DSM1m
	mtEovKxdr6IoUtaf6Avd8Qz9jX8C+NXem5y+1K8h+9xB3XyMC0PIvKeVljEMWnWODOkVBV28oO7
	AXS5GxSPU0g6TZB4xTWrSXdvD2vCK4e+dhvf+tju3gxJhHdU4nT3LIRbO/k7duCPcaZq3BDxHAv
	NtwRTpsXyxRqBvvgA+qvztRpJ2Y3Tjs75Vy0oO2iR3r+btj4kgVBZcuo56DUEvsOkGq8IeBTSGa
	QlmPFhf8VgXfaKQf/rCNBYLBnC/UNRgtv3aIENSWGIZgg8+a4D36fOQI/SXZBVhnE7RgcRNTXHY
	9/52kOFcjHyCne0bYbiaz3WWeDKawjxpM8igsn7wxRJ6iwj8fDPR/h1Yt8IWrYIAv+T1bqmadnD
	63QZSZxrMu0GO6GnkfocPjhrpxH3JpUDc8x33TtH06hfbQ7gloXFPinOwHnUzoCA7ienEuidCeq
	hrEPEnZlik5HIglrn/GTzD6e8YIK3dBedITipcV3D5vT9NvCy4ZoTFWF76K2n/dq6mVriyIb68d
	X7oU6rK0PlJFldNE7468JMsRtFLH9OJcotOOL1yTQlTa/VyVIM75egsJaAs+VPutRguy5bPSstj
	+gDnfWzwKiRo+5kPM9rnMwtdWt+Gtd3goFLIArsiOVjwa2sWZJWF/oQFyfRk2s+m9yZsTnVUKEk
	y+cqH989UTZf6YCT+HSq27q23a940UyD2v3f3B+2TK0aQtxfw1T9IHGK7WiMRb2BwJJ6srKqeUq
	2FH3NuYkKaBCEDBmJPV
X-Received: by 2002:a05:690c:a20e:10b0:8b4:c8c5:6b11 with SMTP id 00721157ae682-8b735a8a32dmr19325097b3.36.1796862783251;
        Wed, 09 Dec 2026 16:33:03 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73666793esm17524147b3.14.2026.12.09.16.33.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:01 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:59 -0500
Message-ID: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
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

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html [0]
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
index 62868c746143..95f6a2eaa840 100644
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
index 5107c29e92e8..bcd7fa5e2b21 100644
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

