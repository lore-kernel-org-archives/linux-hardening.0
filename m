Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701533;
	b=2iznJ7j+vOfIRR4tC94ZW/vR/bxqDsDqyN2hCSknDeUVYvB6LUontTbPEm8Z4tbYnEMP
	 JTGp4DthwoHJZYc/idDIRWBJXHQBlFaRiCNiDQxsgCczBn/uMV3OA4c2kG1AC4IIS+bKx
	 PY/+c7NS9iFDVIzKi3eqxNNRwkRhA2tO2u9kxWXOknar7G0UocVrMXeygN/S8rmbbtxwD
	 DdgTz2+mJbxS6SkukUF0mQQe0XL9RLJl3p127+BSYQp6TppFCpzWOVaC1Uajb3yu4ehKr
	 8QK4rmhG/dtiM/8dGM30Ou8HlheJBchvUps4iX7E9j37es6bzwvW94HX2I/EFi5xZ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
	b=41B1ALQL4FIFuQ01NmUXPLOlpmoBw/7ZxPDjlXciUQoUlzKcer1HJpb6wjTNG0U8mkvT
	 fEdt/bu11TmnPAJ1MfsZsJelpiIPRMvuV9rJECuKFMEjhR9cCw/JcXh+0TmQh8s2L8p3Z
	 +sjFxYmIz2KItW/OM0NmBcBTOoAcVGwRpWSeYEXxu0s+TD4fmV7PNKfF7zRm82zg/hUL2
	 KRt3J8VzH58wc2fhsbABUxipJSCXBusQ+OylDZ5aaFDf+cvlEcaH09WNcxHRHsCOY21/R
	 RljUX3bQE+AZsoZucApdkI/gaCn86wMtBDIaLaUFdRrtcdTXDmpxnqH1Ck6v4FKghOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBRc9ZyG;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415E4606A336
	for <linux-hardening@vger.kernel.org>; Tue,  8 Dec 2026 03:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415E4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBRc9ZyG
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so24731685e9.1
        for <linux-hardening@vger.kernel.org>; Mon, 07 Dec 2026 19:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701532; x=1797306332; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=UBRc9ZyGVM2pa3zJS6OJfw3nK6BQjhJ65yAsn+UYhLh0kUxYB7b64bPnhs3Wm/Ju8U
         pRCdee16NxA47HMNCZWvIdNsWsWETIYl9EsgZ3VaGkJ6LvOEddb9BomsRLKLvQ0jKODz
         f8Ii5YzzYmbJVS/eXCVkBcHPHQutR//8dHKF4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701532; x=1797306332;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=BuAmaUpq31jcG3L2wLEQrUAKpm7G9KUkXYVylVBvYYV0ss8UOQGN5ajFD8VvfswK1P
         AXI0h58FA6T8QCDwaA2C1x0f3YoVHrA8b1zwBGB9mbSDDmPNV6ZdzFg/6b5TyXbGNPhu
         tNT89T0bTpPflMExsS2N/rjN/hVEVz5mwoHOJXn6p+i/G5thvHBFxFmYY5ma/A4JwMw1
         gCxD1NM+n1yhMtxGZr7C1p/dHaX/79qCySGWqvF0zhLl+pGx7z/3KcLQF7DiJCiESczX
         nTic/q5Lmo5J/7TAk9vIx3gtJTQvKUAWqgtmz07fMm4A28Kr3hseTmh+qKZES22CwYjh
         D7OQ==
X-Forwarded-Encrypted: i=1; AL+hErFNYgUKKGCSheg6fdUtUulEQ1/5OB0l8caxzQb8aKN+VcvezhwtC+4wplR9GoLKIvfODQ/y9OVTKaUESSjPPdo=@vger.kernel.org
X-Gm-Message-State: APuU4Z89Qrc7tmUkBrOQ2Fm+QWEzlmM4izpxT4zhh5fDP4FJb2aIjGYy
	5u1JnPUnnK8E63lJTkoClJwdA71wgN5PvxfV4+ppe6tfjugeJTsr5rkT3R5ES7lUbN4=
X-Gm-Gg: AZFdTZcBGYyUJvrcpz7AFePRTN92hKfbj1eS4PhotNVWxj0yMHkQ8ok/1nsyWHkyvnh
	v9k4nAmqjhbgUFdU3G2fFySGupNpGPvTqCwT8hmj3fXCOzcYefw0af5PTu91BVJ4Xitk01H+Vc8
	3V9lCuuzNX7HFjzsiSjQtKO7Ms+RhQQqhq03mwwCcrNJcpPsLp/kkOFBR56+DIuGpxYdavGyZ6p
	QMJZf1w7X27aNvMXEJV+eeyYTke1r5f5aZUBcx/tYqsszt6NR3TK8HnfxtWXlL8kWWVuzSKagf5
	/dilJlgy9FKxqdaTcWFFJL/V3b1KhXqSMUr37+oo44A0jroAExw/+fc9Gjs5al/bVDc40lsH8xX
	/hxhYt5IRH51zCOgtO/zhYfKMM4Zj+K3IwPM7Y2sP5h/xQC83AOADYe1IRkSYOdItrX1SBhQU0s
	muW3wEHJ2ko1aJkLEwYtxroNlGgMFgiB3uXE3+LphcYdJL+7uqGghFgaqgm9nMpNdVVnFlp3TAe
	+QZ6T0wN5xJPl1rtpsSqqamNaBZwtbv2f9Ep/NUnTgk91wW3lHeMjaUCDi6LogaK3LeMChEAfQs
	APe6g69mbltEiziepaokdtxigU/uq/zzCD5Mldq0b4Ri1fxLqjgjuyEroRb58ooVDaOkRUn7wNI
	z9n3Y0Px/zRcGqNCGz13dCHSq8bgPIrV0OISAr+Q1qqRSLgXS44WWh77c++VZk6fq9IMCcNzPin
	n+1XbaI1LLTJnBXK6BAEp6U0K/+k3NsU/kYb12x2tZw89ajJUvTDqo9iufIOyY
X-Received: by 2002:a05:600c:a318:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc0696ef22mr24338425e9.7.1796701531662;
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e58439sm21140115e9.3.2026.12.07.19.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:19 -0800
Message-ID: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/4] mseal sysmap: Choose system mapping sealing at boot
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

System mapping sealing is currently a build time choice. Hosts which
want it and hosts which need to move or unmap these mappings therefore
need separate kernels, which is not ideal. Let's allow the administrator
to choose at boot time.

v3:

- Trim the series to the boot parameter (and mandatory infrastructure for
  that), with the move of MSEAL_SYSTEM_MAPPINGS to mm/Kconfig and the
  selftest changes to follow separately in order to make it easier to
  review (Andrew)
- Split the removal of VM_SEALED_SYSMAP into its own patch

v2:

- Skip destructive vDSO tests on unsealed 32-bit x86 mappings
- Move the sysmap tests into selftests/mm (Lorenzo)
- Use shared vm_util helpers in the sysmap tests (Lorenzo)
- Use PROCMAP_QUERY for the vDSO lookup (Lorenzo)
- Keep test changes in separate patches (Lorenzo)
- Put the enforcement tests before the kernel changes (Lorenzo)
- Move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig (Lorenzo)
- Remove VM_SEALED_SYSMAP (Lorenzo)
- Seal mappings in __install_special_mapping() (Lorenzo)
- Leave a sealed uprobe trampoline mapped if optimisation fails
- Replace the boolean parameter with no_mseal_sys_mappings (Lorenzo)
- Drop MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON (Lorenzo)
- Drop the CHECKPOINT_RESTORE dependency (Lorenzo)
- Document the software which sealing breaks (Lorenzo)
- Keep Kconfig default-n regardless of CHECKPOINT_RESTORE (Andrei)
- Retain sealing by default when built in, with no_mseal_sys_mappings as
  the boot-time opt-out (Lorenzo)
- Explain the security rationale (Lorenzo)
- Describe the Meta/Reverie use case (Lorenzo)
- Skip general checks on unsealed kernels (Lorenzo)
- Add expect_sealed for strict CI checks (Jeff)
- Use the existing -T filter to exclude strict checks when needed (Jeff)
- Test that no_mseal_sys_mappings leaves mappings unsealed (Jeff)
- Add the vDSO mprotect() enforcement test (Jeff)

v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (4):
  uprobes/x86: Leave sealed trampolines in place on optimisation failure
  mm/mseal: seal system mappings in __install_special_mapping()
  mm/mseal: remove VM_SEALED_SYSMAP
  mm/mseal: add no_mseal_sys_mappings boot parameter

 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           | 12 +++++++-----
 arch/arm64/kernel/vdso.c                        |  9 +++------
 arch/loongarch/kernel/vdso.c                    |  3 +--
 arch/riscv/kernel/vdso.c                        |  2 +-
 arch/s390/kernel/vdso.c                         |  2 +-
 arch/x86/entry/vdso/vma.c                       |  5 ++---
 arch/x86/kernel/uprobes.c                       |  2 +-
 include/linux/mm.h                              |  6 ------
 init/Kconfig                                    |  5 ++---
 kernel/events/uprobes.c                         |  2 +-
 lib/vdso/datastore.c                            |  2 +-
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.c                                        |  2 ++
 mm/vma.h                                        |  8 ++++++++
 security/Kconfig                                | 15 ++++++++++-----
 16 files changed, 59 insertions(+), 35 deletions(-)


base-commit: c3d678a97d8033920cf1ce048dc5aea22c9c81ea
-- 
2.56.1

