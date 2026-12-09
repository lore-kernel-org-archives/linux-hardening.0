Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854808;
	b=kzrdZ0U29I4pO+bJjwjRRgfHaNIHQX6XchJWL09hQZ/yOsV2RT0NQ7TzgHRonzWjVtM5
	 lfoAvStbnhriunhTBXzW5fzZeE1DpVBBHHh/KhV/hz37ZnBQQj0VCJmV4uhXuQ0hj/bFC
	 E6OnhObQTQLRdddtg8Ut6p0Z7q1T1cgrVQ8scXXdyIo0yBqwisLsRLLTfZO50rpjvCbkY
	 taFsQvIxAG+mytqBjtroUphD/Ad7oPVDTOkpj4wCurSNBqc7xV8rrchILaRLDUP63EiDg
	 mwaNFzs0CvMPVi39W9IrC9ejf9mIkIhyZrRyIgEBXEESNDiG49ssl+wfnuEMRSLUEPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
	b=rckGjbjOrTo4gv7y9YB0suskrW9+UweUpwW1Y7KYPpIfyt2D0rtR9F9BWYlGrPNrAhaI
	 z8YNys2CVUS6vny/0/BBqWJDGL3EjpI96iGBH2YCvFjiuaN65rS255AKr60wfwtlRMg93
	 3nZ6HJxTEXQhhpjFAefXecs5ggGGb6ZjHFT2lFo+3wx4QIpww/iy5DYJendnkR9T0fZ8X
	 4r0h1nAco8sdz4kYjUipVWwwMMRrqCt/vHiKVfKYeCqJ8GwSPenkURpIHqzV+BjmvHv8F
	 7tUn733qzujtPTg2sg2X/Ff1ykpyCE9WqazjSD2UvtyqLEiP6hvXT68I38w3Z4Q4XOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6H214zN;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ACB7606A327
	for <linux-hardening@vger.kernel.org>; Wed,  9 Dec 2026 22:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ACB7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6H214zN
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1208639f8f.3
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 14:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854806; x=1797459606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=x6H214zNKet77Zny0ptVMf1yRf/2rJ1TYO9dsc6eiUWbGltW0p3XWJkuTA3LmtMPXf
         FDz20R8PBJ+ay/E5CnwvzXLo9DtRBIe1SZI/z5Te7jh1OHbuCqnMGKNjtRt13qAHeRyo
         wpIA7eayUFQdqXxoeTg5uQv4MHcMdCGFKEnMpX0SscT0HDvUoAmnNtPv2RGofLfhtxgv
         +MaLttq4ysreX6HUr1AI2QXO/mMh5O3mh9VjyahN9+aoAntYZiH8WIvq5GiXel2laNV0
         D3ixXgBs/1wGq+KA9dINncH4fS/vUx0leb8/Oa/+Hc5fTAWqOwzP22Fmu7s5kf8zknnz
         HbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854806; x=1797459606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=tOviPrWxv0XZlbgdD4gbT96lC0QvVWuoU9Yhov39Vr3hjyIMNEThaUjIukPOOe7Kqx
         5KIfdDI6yOaHMUSumPoFHg2T40en9rD3cYVWOSUSrr2GfVM5/M9sWLddfnub3rAYE2WB
         KR2GuAOr2BkejCc++VCuH8GOx96TDqsIFvPZgyNqaRnf+BsBotHNW9hJCBoxCLQHvel2
         +eXEitEhSkYIio/ZPM2Yoeqv8kb2+zmXlA8lNTAbln5BmExPLfEPSQ4N71PHmQ+ezNKJ
         lthFthVul3ly/SDhJ86Cg2jspjhDVv8olbGwtJcUlxzyBDamIAwKKKOC2M8OGvsWWKT2
         AKcg==
X-Forwarded-Encrypted: i=1; AL+hErEB77ja8xe7rvnMOIfQCSG9IZnBOP5bqFVfrEjw7bGkZyvavXjkUDMDRrC9zj62XpXFG3dFBWQcjkhSPZzryhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj5u2C86OOmjk5ZB9nq+4//f8n55JSIizjzPG039FmCKVO47l7
	YItea1Qm842IuVzhMGPmEGdviwrrOpYaaXkl2aZGsd+rNZ9zEx2Q9rRX
X-Gm-Gg: AZFdTZejohbRTKj0ZB+S2DyKMuVUY7tsbt6N404356okG6ocb5oQZUBgvG+z7lUOHMi
	tQ98D0H5u6Knjw6T21b5OBn+jqEiN9MYFyJhNJp+SHPt3ryAxylcmvmSy1wnUpgfMRuhybwszw8
	a7A+mxtzUCSmaM9SWWHJjKWVy5sjmt2IUjGrdy6cdZhl0CS15rzyMOa6pcntk8Ww2//mCS9h+GN
	FwaYUC4P90eUykOyiyS6pwMd61WjSJPNh97V8uPxo5BaGFCoiX8qFlnnyPRgCD2/HVvVhQIqxP5
	1fi4/owb/53S0xQKKlha2ZhtZmvebfgH5UpRfzsSgziMINjZuhBnfuPnuiYQKFk4yW6cTy+lNCv
	UgSJM+V72NIMHgrLQQ9ILXgx8SVEFwTmQmcJmyID9XMZvSNVd/kqarmo+f8lWmhz1HlMklJ1vzT
	e4E/r3Ul5RIo7WkXwOTV7V7uZa4geAu2c1hutUy5M8Mo3odAJ2D7cFvAMGCXQB4LI4RpuQEFcWB
	om3CBvv4EGAfx01+eaEQtDEP6WNK/l1imYLNVnK/RMz09FDaUyZHQbdNTrZ2P2caNqVcnt97dTj
	EITo1kOUO8dAUXo=
X-Received: by 2002:a5d:5d0f:0:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4e04940be3dmr7144730f8f.39.1796854806134;
        Wed, 09 Dec 2026 14:20:06 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm9583218f8f.46.2026.12.09.14.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:20:05 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 9 Dec 2026 23:20:02 +0100
To: Oleg Nesterov <oleg@redhat.com>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
Message-ID: <axnUEjw0j4mLts1a@krava>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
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
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>

On Tue, Dec 08, 2026 at 02:25:26PM +0100, Oleg Nesterov wrote:
> On 12/07, Chris Down wrote:
> >
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> 
> Well, lets remove the 2nd WARN_ON() then? Rather than add a
> not-immediately-clear VMA_SEALED_BIT check.

+1 the 2nd warn seems useless anyway

thanks,
jirka

> 
> Oleg.
> 
> --- x/arch/x86/kernel/uprobes.c
> +++ x/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct
> 		return PTR_ERR(tramp);
> 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> 	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> 	return ret;
>  }
> 
> 
