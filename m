Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862777;
	b=G/4MUC57nrOAPH5DZ7MJp7b2GMTcR6pP4szMeYL9stc/KuHQ3w2kWvjgpM0gWpjwPcFp
	 J8zzuqnb58ZLj3QjvV4j+YoESSyXd08E28xmWNMlJYm+yAimr+JuHDYmcmLmNtAVxC/Yw
	 awBSVnjwNWqOd7mKJ6toeMqClFiL7FFiP7WHRb2gCeNHtJrSMSE8lVpb0yk8aAFWO14sB
	 S11HDM7S9+2Sp76rbr+GfaZ9a6KYsfze8sh11nJcq5h1uy0Krxg/jvdgqm29w5WqyJRLn
	 0oQID36otuHF8bwDkxafFR4wmhRii9J1oFNqXzPH3GRBaCwK7nMblxQu/MvDJQvOI6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=ZDQdt/19bZUSFszwfgW4HNINUJumP1Qauoc+qZHKtcc=;
	b=JXn+19xt5QOGQpJIpQG6Zbw5tHt7Mgrmkpb65xFV3cog+BC1ODPaZQsTl+LiIdwBv7QY
	 fHpIb2/bAyq1Wdt8r4P90kvD6xOG/TrGMuJoTT6mJeVhIe/ntBPWeIoCAb2zCW6NlaPCw
	 o8kYmCSy5kWqabw9tNWUoJXjacTcRDNXGrBDreMJOH1QRBh7/3tfnIQkcix3NcWo5QwoV
	 IKMfddOf3LdcKx5wDPJXYRMVYmEOLVyYUennV3ZvUA5FNCo2RRc6Vjy3r5DhhI90ScThx
	 abof7duRikYzu7sRLhUoT/EB/XPj1e9OcljlpjuMqBoOT608vEFgUOVXfgfersAZeqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=e2702bIN;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7F7606A327
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 00:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B7F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=e2702bIN
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db8985419so1988985d50.1
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 16:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862775; x=1797467575; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZDQdt/19bZUSFszwfgW4HNINUJumP1Qauoc+qZHKtcc=;
        b=e2702bIN+UH7ybQjwOf1BiXMbjNzNZSQ9l6IJjceV0CKfAx4Uvz0hbQL/Xje3Jr97d
         GZ5ggu4ra4lfSw3kepQW33kF4/y7P200+1hZQJ94Ih87U5tjX77MsfZEXPS+6MZWFfts
         dghDVbx24pw1qhcf1wObm7Hxz7au5NSQwIxE4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862775; x=1797467575;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZDQdt/19bZUSFszwfgW4HNINUJumP1Qauoc+qZHKtcc=;
        b=yMGe9f4hahkoWT0BZQ2ISnr2GaX22UP6lLJe4u9LOJd5NxW51Cs3WO/HcTLfbIfP1M
         dKonK5r1ModAeunk0X2Gk3mTKE71kWkC/cZ0r5rTeSI/ly9/IGtFCFeao1wAooI0MHJE
         taDhYPdt7ND3y9LfFTqjtE5jiadD3zgZ/W0PhNanO4IJi+hMrdxo/bUR0bDDP7GA/CGJ
         t1kZqDbL7s9XTb8/o+rgcfhl4a+8+mF+QhBN9cnvQhoO9rICnj7V97KwrXs5Cw1Yc7hT
         8R0o5nkBbIwZpXimNS1FMTOQkxpm5qfeJs/vvplVPiUVaekfGun86oYX//+Ie/ZU0S3H
         qm3A==
X-Forwarded-Encrypted: i=1; AL+hErGAqCvpuBbzu3pzS1v1yIDk8zydq2XunpJYRqEyPz8/1HORSGPkKvaOeaPag+n2Kkbh0+JAE2ZcJdvrgz+1E0A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+18iFUwqPw3ClluOr8hFKDYyo5GmW5PznUI84MvYkCmhdSK+J7
	uzTDT3fJmCApFu6ivHkT7oiiZpc8DdHWp4B9eXuFfkoA1cAaZH6gka53Nuitt0oS2Hk=
X-Gm-Gg: AZFdTZcPXttGbveIOBAO3hbXTdbwmt0HXLwoyVBn8f+5b/6Atj9OeydAbJeerA/8A/m
	N8JVgVlOFV2QjayJfEeJ2Wjz8xRzoDhy/DX0tVQ9IRqqtjvRf/LTKR+Ld+gOzWlQlIkRAoG1seq
	XIj57sVnSyzw3gmDc9ekj8ybD2/lgaplyVZL2LQznSoSzGt80VMG9oHaYEjuBMetkJiN9OZwr2v
	r/3TPrp8pqZsyDVhem4PJHsA3tHKxcUIrLb0ucQiF9GLMnIevBvmJ6+22EsiQzcQ5IMZLoQsh2f
	IZ3lUbKkRw+sBWXRNgac4xaTkVFEolTUIobqgMkRkWy1ENWRG/ec4teF8PuG54kkDJDiy+aHmUj
	mSNmx8QBjUrUo6XgC+MEISDJQrSgGSdfgTwJHPiSHT8ukWREbk2O2TI0wyjtdKT8lvuMlijJ25Y
	r4im8w9ViiMtzKAiZoR+NoSL/OTBupZ2KyyrF1mQfIHEjDLovGdqvBpvB+o+G1EfBMDB7UMM1N4
	FlSRVCjC9jawm8uv6Xm53AnucZbCrzCuUOn9xHhHSBCIke9tAEkPA9akof941ETu1A18R4U0HRP
	8l1NSvqIVDgGD/LXwYNeYAip4mmoaYCj75G3XZTyjSWwzf+OngNPq5SOAaPwa/AOMNW88wqZk21
	bmm3O/U6rGz1yEnlk8CKNKvyy9Kf2m2NJ2ohx8TxmY8MuKun0RSK2D/DTeU2py2Pjz8liIW5qxm
	ylwjShFjgDXAJvWhF6/z95135tounqWtsH3Eo0fHkH1jplB8VAZK0SM47YQQfCUzGzrcoKsjvu3
	XbBTKnizAxnEpHbw5mc
X-Received: by 2002:a53:ac99:0:b0:67d:be3c:9582 with SMTP id 956f58d0204a3-6802db043f1mr1819086d50.74.1796862775179;
        Wed, 09 Dec 2026 16:32:55 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadb6b9sm2143769d50.12.2026.12.09.16.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:54 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:52 -0500
Message-ID: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at boot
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

System mapping sealing is currently a build time choice. Hosts which
want it and hosts which need to move or unmap these mappings therefore
need separate kernels, which is not ideal. Let's allow the administrator
to choose at boot time.

v4:

- Drop the warning on unmapping the uprobe trampoline instead of checking
  whether it's sealed (Oleg, Jiri)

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

v3: https://lore.kernel.org/r/cover.1796692823.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (4):
  uprobes/x86: Don't warn if the new trampoline can't be unmapped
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


base-commit: 5de611897f30f5c33d3bc62b67a5c51c225917b4
-- 
2.56.1

