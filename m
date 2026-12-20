Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782792;
	b=I7e2ATLUv1kkX5cqG6pESTCGeE8oOON394NUii5I6WgALX/rt2Tf1RpHlG8p42ZdzDcQ
	 YC7bhjsO/SllCRknf5Gr+orIKvPgJi5B1FqCDUMysQNPrM8f6/jePq2lI61KU2V11TH5e
	 5BmTW7EHn8BFz0pMsjVSBdo5mELr7G7rq+/NzBZyvVGbAQwRRSHNcWG3o3V1cTYC+JOEO
	 VgWivjWuHqvROHQS6bQt+FRp3XCh9ESeeg2opFZ/52yTplOs4rg3gbCUsY1U78Ul7xHRo
	 AAVzR5TZuTbyOzdLcntWgCTpKtEB/cHIexLTIjzG0gO/hgT/FyEdX1nGNw/YumhATiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
	b=l00G5Rp2BcAmMQNvugLX0sYBNIE7hBnJys7LlePCTbY0VjyXzi6RfwJaPQsCzZc8DDtg
	 pltOTuWQLhisPUUqdCbs/rdqLPUZDKu2HKJD+KbWIo7kiSfQ1Vi2BAt8zYuoH+OGJcF5h
	 l+/wwsPjeC5ayu+I6EE/4XKblBGF3t15lHI/CXFZcQD6Yzfqq0+4AT7/bbB/rbOEgpfQc
	 rSyxtsayOSCYRPERWJZI9bqJhwJA1c8sG7IoGY6ULVGq0/uAvn4bAFtjP62vW51KUGIpU
	 GjPxSHz4H34yCR3/AtS7+7OymSCVSd87zQJHNXvJpxeD3OR3Pwm51aQKbiygxt6KfPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eZEhvzse;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DBD606A32F
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 16:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DBD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eZEhvzse
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so26448975e9.0
        for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 08:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782791; x=1798387591; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=eZEhvzse4VfPQlqaHq32tWFgdE3d9dRoXPibTPzt9qPhTmbOtSAVRwC2BNJDQZ65ge
         32shf8kHVZg+wck+UKqvXP34NBqlPiAfxch6S1CnfFiaNdQHcFIqT3t6vgiwWrbX4EtO
         dRFn7UTixRJd4B1x9BUX6uJxN469xbxHZ8mzU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782791; x=1798387591;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=yLTR8B0u9ycXOrBVoJKzbGIHr3iGB3zgH/IkS8AAulf13IrWmzywbqI3HUxENqDIcq
         mVJ5coPJaE/G2cUrrpdHZT/jFU4cUklodIA0mijGZUVATryakIDKJQx3qoR1oU84+CqE
         GUyHsernbqwpavCKV/eNGtMEnvw3kw6X/67XpP+tbpsR1Assg36dp6JfHczDBcxPaYW4
         PRktkpOpP0AUAvtV7bskZtll++fLjYBWdwKXRbURXAmlp89aTwXMwbwAE9MI+c0gvhQk
         L0LOJ0Mx2bGgrqP0CegsOLj7FppTV+RpAKN+TqgosITx8kLJGUOQBc4C03b5Em8dps2j
         qZNg==
X-Forwarded-Encrypted: i=1; AL+hErFxUzoHV88DlPb246MXNKsrlsvjY1pxSr8zp+JCyySjOmknLkTde+CBJ8Ms6cyV5aZaB5MG5vhgjDIpId5qCPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDc2qWmMdnibK6aqEYXc9rTG52Ks1G5D022edadeMgPvheGhK3
	4emRuuIkYqQ9mwPGoFDmlOsfihdaKLdaa82OWvXmFdAMQmV+WhrPCnSakI46U1l+fws=
X-Gm-Gg: AZFdTZfJxqx3oCCpLXhg4GAn0oQhvsUyTpSKFljH3W4QyrBm1p6WPGMn0tPEDW3Twwf
	02xiyZehoYybfO4XsIm9Bg6s13+rW1+VOk3q+XHoaf0iEEmAZsk6vDfwUG5YUuPa8NEE6Gy7DN5
	8hEJj0+RcVZM9iQrrcNi7MRlcmXCC93gO0+IKkufUdtVK74NBLXOisNi37cKVpU/5+ZhKrpFo6T
	q3OraVcNl4tQ/X92GjL1HyPSF+ru0hSUyoMtvdyRACvNbmZIJAz2Yv/a6ODoH5G27oaqQ9F/yfo
	gPsn9i7I+rOP2LEVLR26gioAZ5nTEZvH67COSIRBu9f0z1Hk2TI/gWrhoXSQsq1TiZ8hVKIozHa
	qID/hNqo10HSEKwSEklHWmfuezvGT5Td5p30ecnFYSwuQqav1rxkbYzVPQ9SRA0DDUU71KIi4BC
	zhuu2bgDAsvsg8/BlJXtOmdnwaWR/MUxHtLwbipKNcS+rsndJEQUtozVh1zCWQs/C8liknWgGLi
	v4/ckYeT87K1/atvYszvBsHn8qpIzH5XKr68eC5LwiOcxpZOwDNS49u1kfW0W/qszT8bq/vUWLK
	56KDJMzgJbgZN5BRiRN9uWB3SLYpBGAFq7GDRp2nalw9sUJKj8Jqh121FrYjER3JhFa/japl0xI
	y7anPaaoqRSG4HKFbSJCwT4nw/KbgD+xzfqdCjUeht8ns2iXLuxJnC072e0vjY3E0nJ3uQkGicB
	lPoaacKHa3a6Af8y1udWuoE7y+2kPfn3AscJhn/07IQgNqGbNBVQnTuRvO29sBz6uLzPjBNAu2W
	XXPaSsawtbob36LmQ/WO4hZ4It4uoybUUT9RZsQ2zY=
X-Received: by 2002:a05:600c:6290:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bdb28c28e4mr82823415e9.22.1797782790704;
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm11897858f8f.26.2026.12.20.08.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:27 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrei Vagin <avagin@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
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
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9A_FuQW7nn3Lc@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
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
In-Reply-To: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Andrei,

Andrei Vagin writes:
>If CONFIG_MSEAL_SYSTEM_MAPPINGS=y defaults to enabled at boot (with only
>an opt-out via no_mseal_sys_mappings), major distributions will not be
>able to enable it in their kernels, because they can't break existing
>userspace tools (CRIU, gVisor, UML, rr, etc.).

The last paragraph of that commit message (dropping !CHECKPOINT_RESTORE)
will be gone in v5 per Lorenzo's mail [0].

>I think you need to add another config option to specify whether sysmap
>sealing is enabled or disabled by default. The default value of this
>option should be 'n'. In that case, we could even change the default for
>CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.
>
>no_mseal_sys_mapping should be converted to a boolean option
>mseal_sys_mapping=[yn].

That's more or less what v1 had, with mseal_system_mappings= and
MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON [1]. Lorenzo found the second option too
complex [2] and asked for the parameter to be negated [3]. An opt-out is
enough for what we need, so the series has had that since v2.

I agree that the series doesn't get a distro kernel any closer to turning
sealing on. But for that, sealing has to be allowed with
CHECKPOINT_RESTORE=y first, which means fixing the map_vdso() unwind, so I
let's please look at that separately instead of as part of this series.

Thanks!

Chris

[0]: https://lore.kernel.org/r/axrjE_5ZiEKI-twA@gremlin
[1]: https://lore.kernel.org/r/7ff59c2ab6c234ca4d799f862eb7c3f22d671f99.1793094611.git.chris@chrisdown.name
[2]: https://lore.kernel.org/r/auC7SFhV_qj-agQp@gremlin
[3]: https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin
