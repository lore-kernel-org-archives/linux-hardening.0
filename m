Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701544;
	b=Rf04aXAi3aAZs0oGm4Js9aGc79HWll6QJtaj83k1XbmF5FO0ghtiZLcmq72lHAyuh4Vw
	 ArCATE7FbrTJGoBKyspf+umEjyhn8re6NNxidwTLbcjrAUjsrEr+9m+s/ZgXrSa1vXEGL
	 bIvQ3bSI/aMIA6X5h+4P5bcD8ga2r50Ow48v0invxQI5Wgvvb0dZuSmSAs185E+gqjepk
	 /B5eUcIsRnb09x0SdOjPekQchRMBj6y3g3Ggu6oI8svQE1b44aWdx2RiPS3gWuhXkRdbs
	 ytQLml+K5AVymC1ax3d+bmbARVPeuAT45ud+Qfy1FlJ+Wc9dN0e4F5S4GXWo24qQsog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
	b=gOpsBLMmwPPvpZwuPzrEoN6OdvY1+528xAu7TAYobM9ohIwPyz7jfQ0Cw7ut4Zblh+cR
	 xiw4TyLu/1Vq63ZMjVDLTfOXhMa3ZiTyyQw3+MsNagATp0DQA/tVnXRVGVrk69IQTWdIM
	 htACmcERY46LFMuMZM0WOsvxoptM3bybPU7DZolVr3LFsjKQTPY36AAUkjCvxhtMK3gns
	 T8KeJw6oHGUv722QKcQEH7Tqybp82nCq8hrdZNG4zrHg0EOR+cXPbFFXQzm7LbhK+uF9y
	 QSwoqbAP9HoZohmRiLw0hbfyeqi6DQwn3BVevXxVzicOfx8m/5RdrXCEllGu5ltoW9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eA6+vGFe;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2256606A33E
	for <linux-hardening@vger.kernel.org>; Tue,  8 Dec 2026 03:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2256606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eA6+vGFe
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso39274255e9.1
        for <linux-hardening@vger.kernel.org>; Mon, 07 Dec 2026 19:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701542; x=1797306342; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=eA6+vGFeDYm/RA9XNtBTctcALyXSb25MJ+LamKHD0BGymT+TRdYlFczNWz0BqhaeqT
         oLdxLLKQvnx7LqTlBUXl9dGfAUG+2rpd7iI4+0m5DLgkkRhDdQx325M89lqSpTvIRmMw
         6Jr2lgxeWPFzdEuiTYYf533bp9QQATvQacLVo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701542; x=1797306342;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=ZxIEiYJJ0ocom3FuAU0GBc3Ni3vS76cpPnB+K7y99ziofO0cAHqEqVVGO7veXtsSzr
         GXMgvQsyaqkXc1eUIL92Ouh79Mcj50k5hYAux2ONbHl+hyxl2Sg+EPPQIgb+vnscsBAY
         SON6vjW4a5ccdOlctqOGBp68Gl/QFlLVkgB9OztoS7DItG995eHnI6k2O//PHBfvGt+l
         KOza4Z/ppi69hLdfvujSM8vGn5bmyCppzCbnFgRZY2VtMxkWgGiDogHcjIR1FBm1UuYZ
         IaYTlTjqq5/371atuIcaZ16DUwvLUD+pdR1y92VPcLLMo282VmAq4Ig77sziSyidj7bZ
         +2Rg==
X-Forwarded-Encrypted: i=1; AL+hErGBk0sse+hm1CG4AhIOjr5693nBU8X6a1e3dIlyyW9ioIclPVbHzNp2/tXd3CotQSbsFB7DJz+xZNxMzH8w9Do=@vger.kernel.org
X-Gm-Message-State: APuU4Z8O6e5GRVw7fXszyJFVXgqlZNi0XELiiJFGpE7Ta7+jAXT4rjNE
	TM1jrZCEoK2AHDn0BEAav4JobeGVA0k1vEwF93wHKTYQjZqiUl/niTk5K4LTRyvhPG8=
X-Gm-Gg: AZFdTZdKxqK22VupLMOFQ0DH8wGTL7uTKLy9jI94CEVzDwWgZUoyMe/Ir1SC/Csq0s3
	4+uApFbVoFxbdS21tki6ZmgG/gi4ZOc9RbMkc+9bBCoy1vhFxi6C6PuIJpcKjNfnbFLSa+IgAmO
	XKnb6kpqdn1tK0FIcYbwuLNybVEQ1bqhBuvfhg40p3JXvrEcbcb9+IJ7BbaXN/adV7382iLs4wQ
	om6ArNAJ32GJ0JccMqf5AAc2kADAtoi1+SVcpO4w/sRjyHSVqnZLKVoahQJCYJsONWNzZ86pet9
	VWY4xs31rj9zNBn5/N3tUmDTi6tKMvlP89E1NoqPPle5tKXvHedZXlSlihbYh6G4cI+K/vCEJ3A
	bow8CVEO3af3nCvptGZJb2ZDfEIgi39f+gOr4/SEfgo2Qj7KGxqechNuNNPsYpiKADq1og1GnF0
	njD7CClHNsslPs6sG098iiRsZhogyluKZwHn2ItZgKPVTPCDlQhlzax2ntSCS/mzA2klvi/2Vh7
	4zMVBSadQK/tikdGdX4M2hpBZ6pXRyIAm5nWevqWWSyNkKYA6ON4MZu5slA2nYnjw0WRRv/ZeXL
	gkCwtWQl0uifAZxk0k0hl2tOpr5Y4JjfbIFjPBdhQjrlccSvttlA6nPAjI4Dhq6fCRzj0LLRqQL
	ZOJvSZJOgIbxhXWXWMU3AVGZo0MqduUmafT9wkHCxEcxQmSZYjoUOtEefRM9ABBg16UJoXXp665
	GShQTVlehGm0Yr6dBuk4FNfcNVwhzubwXeBjc9z6arDNni9KPmi8aWp033WwfL+vhmVsVK0PtVQ
	Y7aUUmjhA==
X-Received: by 2002:a05:600c:4505:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bbeb8f8339mr250521535e9.35.1796701542423;
        Mon, 07 Dec 2026 19:45:42 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4971sm19432125e9.1.2026.12.07.19.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:41 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:30 -0800
Message-ID: <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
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

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if we leave the trampoline mapped in that
case, since get_uprobe_trampoline() reuses any existing trampoline
which is in reach of the probe. So let's just leave it in place when
it's sealed.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..5427cc37c72c 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1183,7 +1183,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 	if (IS_ERR(tramp))
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
-	if (WARN_ON_ONCE(ret) && new_mapping)
+	if (WARN_ON_ONCE(ret) && new_mapping && !vma_test(tramp, VMA_SEALED_BIT))
 		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
 	return ret;
 }
-- 
2.56.1

