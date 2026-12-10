Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862787;
	b=HBlUw0bwCSEEHjQykaS9h/QiWJ/4SnPUfiBSQaxptx6SO/izzEYmoChzjaG6AS31oEr3
	 Xn6Lt0Uq99HJLUjS+fpO4XORfLNlAfRAwbqFa32PNiSmFR1TDjs0BjVejReOblaG+upaV
	 n9wDpXR8V6Kqn7qK5hqZ6HTehEDQUDY48EIgafxjzkqJNirbR+ZRMyjKMdWOd+tKFq9Jn
	 mId/VbaGx05c4zmlF44c0PbciqJ96VElSFYugpHyxJl5k7ExT+irjlMB34vkB5dPbCz6G
	 dtj+N2+HVbZn8Y8IuCM+mT5TUk1Uu0YOeNfaNEUvKpwAWmrkdAkmbceLS5yEoJ+WDQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
	b=oZjvS31WBitpFyvj0vfwfKWh0BCNIoixesNrqDdcstg/BzJlrj2J1yfGHVozfyoJ0Gie
	 cKx2//NBdNTTzJtTq9otozZIHW9uLgCcTRbYjjSEEbmtPKBxENnGd4zgAv8Z5hhe95bFt
	 xCh5cpRO0HedkGgo2dOUX78FpuvHoSUnqeJiQ3vYjBfsPok0P3Sp2qxkiWKO3t/scDgOy
	 O0Tmsg99mbVu/DaRLhYwAyHEn3VrTKOlBBoYuw8CsAo0xgn85n9jrIJM6RXJPm7l81K+6
	 U5+FnvIOExcvJm1z8hDeYBPlDCQvmD2K4nMZX6o0j0KE8ppOT7SNYcsk/g/zqzU2Few==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66F7606A33C
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 00:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D66F7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b2d14968c9so11988677b3.0
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 16:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862786; x=1797467586; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=YCOXzJzzsJQ8bXrTFNg8GqbG+aU5sSJYx6mMfRA1mL/GPSqCWqdl/vx5hAR1itKVqX
         6aXIR4i37sowEbBoDTy0Jlfm2TMfWMS2+gfxT6Uho84/lQTe9x15vdG8VcubuYb3+TAl
         UZMZ7OQRYsAuZTWYiywlYjEWpTbcT+kGPSNK0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862786; x=1797467586;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=Zz8yYCQkhMn+/gK7F72/CQ5ZuhJhBSLva79g3vk2IpIFvCLllnthgfNcTt1Sg3iGxP
         l+If8XDVtvS8+StVYMTD4FaoVfq1MsqloL2OHndBgi93IUlT4c3Lmr0xvOLNYeE36sUI
         eiG6Q8QleBMT9f+TPmNqZQfxR7OXei1RRJPn2rNiGDyF78W7fo3zVZXfwVWSnnGN7puw
         MwbGkIUK7WaV7qSjiEWVx3nTMybK15la7wWxxTH+Eer/2wk/lg0EYt7j0IjCNUFyJP1J
         s7p4EVMOSpiobrKP7ZQeylQqXI9nQj86NoRKHk5QFTkDZD1H9brcW4afbFRCLIyzbktF
         umOQ==
X-Forwarded-Encrypted: i=1; AL+hErF5uYfRtUziVkljD5F3QD8g3TLdwSiNHhygD4PHlP4KnayiBqlhmJ0DvijIUkP85C9FKjhbtJiytc2EWsxeL84=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+TVKSsmbICkp2sm+NFiBkYJks/3pSeIitLyzZlWtErq4Tx2W7
	7QiYUIYiWJkzI97rIoPDtsotvx9UppljXyy6LhIqo5xZnTjF4srX+6xYYlLG3zRU/ug=
X-Gm-Gg: AZFdTZdhRsdQ7+aBah8HZur0csJXHpJN6E3Hnzk9E/eDFW/utsa8LqTcia/MDvPpm16
	SyPLQ6wXEFNZ/BEj23f8AiKtAjKgqstN8/PjKyCJQ/v7P+ME1PwusSIm1L3q2+ASNuq6Rp8o0VR
	w/wBzfDa/aSHRSldkA0LcmBBl/r4LeFFVUgldNVRtG+rMh8faIk0G6VukMq7iMRwbUnDY2KjDS6
	Thk5+ZCmF9B565K17eko60gIQ/5q7ikD7ws1dfE2agmk6fdzMtNI+tM9hFswIZT8xfHTZNihv2I
	Ra2SoSM5PguqWvCxX6QkbIn+q4+unR6bUzKX3FHaFj3rd22+Tx0YOcsZudfPY5yCYE+DIomrGK7
	4sGxXOxkBUAqjzj+j6o4aBsET2r02YxPHrSpmxu9UnFethDxKgDQWAOqMZJyzbm4ryWsZqAViw5
	kBbFHFmWgD7vOOcPjkJL1TbSIbmT7vTIZy/dYwcTbEVmu1d7ODjL+y6JUAuZC+5jzfpdSGR6ut1
	LahE4e2ZaLJaVJMS2tlSFDOaauXR3z6yE046+1+42o9ZJXQFIliq+tfAJr6m1GeYhhgmdJmeFEE
	zN5agjv4WlwGgvkdODLtP6Qc0ygk4RB1DK178x1KJl7n9fzdS/dcXbn23aChkMlBHNgN9+fy6Lz
	NujCls5JKS1ujuZqxNOnQ3ZTqw2f/xlzN3POaf4+lfn0zLtidLvjTvrE7fNcgSEJRBwDeXdm9Td
	L2i60mLDMn4jSIKUNwMaW9ie6z9HJZ+csx96gWKnBvLykc70NA44p2kJiNA7ppuIs7K0BNE5T0g
	F8YoVwd70VJ35Zun1c=
X-Received: by 2002:a05:690e:1449:b0:67e:4603:e7c3 with SMTP id 956f58d0204a3-6802d973661mr1950151d50.3.1796862785698;
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ae766sm17445497b3.24.2026.12.09.16.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:02 -0500
From: Chris Down <chris@chrisdown.name>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
Message-ID: <axnzPnc58rkIiXyN@chrisdown.name>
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

Hi Oleg,

Oleg Nesterov writes:
>Well, lets remove the 2nd WARN_ON() then? Rather than add a
>not-immediately-clear VMA_SEALED_BIT check.

Sure, that's simpler. I'll do that in v4.

Thanks!

Chris
