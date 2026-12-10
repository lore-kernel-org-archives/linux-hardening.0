Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862778;
	b=PeCaQuUu8TUWXdh4HsTJTqe/hCP7+ECSgGLlYd4npTfw/RoNA8wvj6IzpIL5hiJpnExR
	 BsO8WU687RskKa+6aa9cK2+821Zk8Ppkm0k0QCUNqpcPCjR2syjIPViEZoD+KdrGiqO+V
	 fovOUFzT9wvXaefQZwfSjJaAcGTvU8FgqaHwCBZyyBihATa0D6zdH3pUJgl5UX8lH3lyu
	 yuiAxmle7vRhtd/4AAVgg2pC8PerLll5Mu7S+AYqOa1EAPmbO+jkfqyIrgrBO8S0gxKMI
	 jpO4C2Lsqj5hn9d5j5hvsGcK8PSZMmbKcJxL9EJ0d1TT+3e970itMtLYtL29Bh0ijoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
	b=DtKeO/LROLrd+ukSSR1ePfUb2q7SVMxWgRHHLfqU1Bx06jE+MpjGMOjleXos66WBdCOl
	 wkA/8crpVz9gD4TbxmtlYfQNEQgTdWlPkYqkHrF9Cl3XTulYAs9mr5/LIu7gLTpbQF5Bn
	 x7f5hPX94/i5+uDPT1WFksp/yVtXDBwDDbZYDInafw5DyqE+/h26W6sWfPSO9fE6sjENK
	 5Dcs+tefayxON0UuCkilUrskx7sT2yIg1LOeslMyp88Bm8vOuy5un0iFE2i7cBIXFVZlf
	 X3cIe+bygU//CVDJwEKEcjgAuxpdqSxDsd4SAiOVk2W9zAkHsdSePn9BkRlopCaBFpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8523606A31D
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 00:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8523606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4fb5d96b3so6046187b3.1
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 16:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862777; x=1797467577; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=sBZTaW51C/Fc2Qj2Er36jpHaYdS68epAN2XPvcp5eu9YR0oBreA5iaYMYedvnEZgUS
         Bt/m/j/+Mz/nfcSTJoSEbJr4xF7K/NYBb0Ru87JwITm4GiRz9A/4lDAmpVIlSXYuBCja
         YqRa1+cgeHeD0KXzRmf4Rju7Egtzc4HIP3MxQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862777; x=1797467577;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=GPr1pb4hQgEvUiEzNRVUB8BdOg2eA4N4wDTTudzPXJpksdV74Y3fEjIpMUIynXZGox
         pFoq0DETr/b4WCPDiuatRzH1xrsdJrAM/waukO7c+CKCfrAPhn59ZReyLg4bBElPgmdM
         oKRtlUoW0vFlrzGVY6cy11eJmVm4tR9O6Rg0MfoM9lon89uz0dhoTuf5QsJ8N8nVUpFz
         Ge1HE43dkjnQBpeFlGqFBHIczEjOgubYW0bITd8MfHI2euZeAQtd0GP3qK41t2/Rfkt0
         pB0DfQA8JioNn7zboZejmyf8ykXk2fpIsYZrjaN0iyKhH4Dxts3qVW6bKzIb5FY5dzup
         0skg==
X-Forwarded-Encrypted: i=1; AL+hErH3Q6T8vof35JC4rMLyRZdTprcW44p3EQ0r8aPfcQt2UxMochQCVrURNfOSavheS+iuFQexaaEIxwlLhlqv6JQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1MT7afzmUKwTd3zpUJXdrc3Q10EOMwfRxf0vJYlmS1MFsft3M
	MmxQUVR5cCJPxeRj9ZlFbOBOqOdpKEHBuwO7JBOF0EZsTH3+e29cwj6aSYn/n6YqgzI=
X-Gm-Gg: AZFdTZckXwC+W9dRqOpj5K864YShe8xF0yNRd9kdYWIBfbprs7Gea2j0BZnibmxlUZU
	7PLPdJK35dVXHP4deOUTfJKZ6eZw2gOofSnChL+iM4S/nnd00UJiYoOGjFmDbS63UMs73NKEUK5
	yAbYFE7wa8XF4CRsGisgZSW9RStLvDfZLOjq2PJpzuCjaZPfr4tSsiGGw6mbHdlnf4egNPxYtTK
	PmcgrZ20yKGj6M/cq6JUjF5GQoi/G8v58PcSZlXcRTJmdW5OmbW9k3mR4UNdobrmsOxas3a3hw1
	bm4dBJyYtN6r+PtPPU08s/9QnDiiN8MFNFqw7HroLWIqtTTBYPo4o1DlWGPONs076xV4OrD0zja
	SNECtz9BF/BRnwmoARWbaH56pACKECKOWqGv9ljq8+ckdRSyjHGK4fHCWYRj9OmpH/87O6LOzHS
	H2iK8aCa2PkW1Z0GWgE3ojI6xhWmfJIxTQuWwVJZ6krbOXUjo0HozldCKL1jJQIDB4iz+SNW/tZ
	zzs5lL19C0IH7QoIhaNMc/5h8IJ0Ediv+22N/XWpGV1I9f2lNdqvICYF5/dknhoraoqLU3V0fRk
	KFTJED/fXHiaSvkxFf9UCzZRiFFnclBrjrN5Fpg/4bQRRW67P088L29lty6oGXq0WtZIRsdnSRk
	qPd6b+Ulz6c1vI0D88b17RSPGgk2xF6GOqB0ZMw4cD/PZmNyjuT7UdoOj+jSYvHIn+4YfIAEte9
	WXb0qTm2jTUzYi+kj8aGk+/iVz79vwbyhiVtjWXSQA7MlpiG8OzMUFpYemfU7cDbvPZ73VTc81B
	9OVqkJAWYLpYqhoZsA=
X-Received: by 2002:a05:690c:689:b0:8b5:9d75:1856 with SMTP id 00721157ae682-8b74866f24bmr6112767b3.11.1796862776725;
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736676f86sm17652797b3.19.2026.12.09.16.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:54 -0500
Message-ID: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline can't be
 unmapped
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

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if the trampoline stays mapped, since
get_uprobe_trampoline() reuses any existing trampoline which is in
reach of the probe. The failed optimisation has already warned as
well, so let's just drop the warning on do_munmap().

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..f3e99ec2c635 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
 	if (WARN_ON_ONCE(ret) && new_mapping)
-		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
+		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
 	return ret;
 }
 
-- 
2.56.1

