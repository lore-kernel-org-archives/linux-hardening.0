Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782777;
	b=uo1Pv6yhckRQaw+4yugDyPRydrHJ1Ra1Pd6UKGA2uHdTGtQtSpzzRcrBHWuX7RcgfPIT
	 GOo6OliQpWDMICfFhLT/n0Cu8TujkrO+Ua3+ZG3rMa/LiIpecpkPHvqfGVQXbRHvJO0nx
	 jhbWVkaItzBvFMOXh/UjiwSTUtoxPev3FsPL/GlIh6/IWB0I644dqIvhu9fsF4ly8tR0j
	 MCZCUhfO6cQjU6f4BpQcDp6OrEWvXhPzlt1qcP06Xf2T5C4/JXHd8oJYQUiDbqtf5FOYf
	 YSZKmQO/koSE0mwyPxUuTrCFuh44crqvci2CKR21mLgJPiG3dY23TDUfR2wBbC+QwKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
	b=K8xB5VOIvVOjjr4+g6uoRj7J8YWC0xl7vb46qmr9M9zbjGOjeUALc36a02mMm3gUZxiE
	 4Kxpn6f7sUDS/ldevQ/WvHT6Kfm2/E4idCBP9rIMk9flX0u3yVQKh1iX23UXSHeMG+ssm
	 u1rtnNjcAklHsgMhaHeLZgSQK1TQd9IWyuzRjF4xLLtCnXAzK1WACDS3Ln6nnwGfIkoHB
	 BNjkdrpyi74+a0TRvL0JjXDCwfYPj5kVxXO5pHxbknv8v5L4qoodWPs5/7nAVBckiI8af
	 xjBGJVh05B4w7R9H3/fJh0ZNwjxlA/HdLKZ/ZVZNcHwoD2E2rUKLAX5ZBZhRxuQh41A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD1C606A332
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 16:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD1C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so35464485e9.3
        for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782775; x=1798387575; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=GydHCw82YDNi73P8CQ5Vg6M1vuqszKCD1iEVNTDPk1F+CJpTJ0XYq7a67qBTMeoHQH
         1e3AKNcG/TI2ucqTAUbOZFAdiiD0xRUzM58lByOJHvwwxq+FKIhTHHzJi7vFqgaRCx11
         rXOBehiayG1IknIMUVR9PZO+qadc9B+8jd7lE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782775; x=1798387575;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=127eRdKIivOLNOqYlb5aXNyiUwNIacwiVVy3xocmAUAVALbfqKvrjrDyE/OW6kICxa
         fvS1SQP4m0yT0sACOWUYg6Ep/vk5J1edzIsBXrj91sd0LVPSzVp+hr6LF7jKSVSC8yoh
         xeyzYN5PBktPKWV8XJIjzK58eOpdEEvpECeLMLP10GH5vfAaaFTKl7i0BF4LA+6FCRGG
         lXEdZMSqo0SPm9NydiWPbNYTPzpBhkKJx0CNUY0Uzjl7yZV+Nf4nr2p26AoPq6J0SSMN
         3UNjbzWWz/wRDX6NwLsxqCfU90EK79FyWFCV0u69673R/Yk7vvZjLNdM8KYcbEUgeoai
         27Bw==
X-Forwarded-Encrypted: i=1; AL+hErEjVyL6HwKEa4njGQDb7ulFAOm5O8e1HAxUu6VmN6OfaVDKGsHb5pLEYZ4ba4zcJWrGb9rHFOKDxiknlMXbBD8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDWZEe4ullqW2CaRq9o2Rs+1/+LW2DSquRFIsx7n1n0zC53Vw3
	Hsp4WPeW0pphEnss73X7wE7dhdgiHCdJXUQJVbwBlqsjZeWN+25Mhhp/jQVgAk12+NY=
X-Gm-Gg: AZFdTZcitNDeyL/G+4PS+t8+0RsvLHxIZs2wi14PCgr8iFNX4NEj5qufdPU1JCpWY3Z
	orLOD8fM9+eu/pmk5B9YnbKZFgVSf75eyd/j094QSXWUUyMGjN8ATB6DpUVFHKEMR5UWMXAkjDA
	celWO/eHTNNQcbpu1I71pM05mEytjIZpvR/VMZpCHlwL+uQZs/bqPUmC+PA6JcB6YdXe1NrAOb4
	4psrw+XSXLu3VnomcQcqbMmvvKVuT3KObGZYTNSgAjiexjy+ZNsEb9NWwYoc2dvqBrlXy/Fycvq
	wG9dAOh8k+0IvlxLryh+YLCThl4g5XaihLZ5ynPw53WhgXmE1K7tcVKjhdE5yT+2TTfaYG2dSIF
	zTf54oc/pEFNZ2p4J/TqnlirS3UB/7qjH6swHupA+Z7uWgsSJxh2/GvKWvvWgTH41sH/0vBdfHC
	jtNNN513Q0mUuulu2z/2a2tIZXxhsGfY90Ev3CBhN4LCK1Bs7U4kPngkb8GiRsTNxA2uwrtEoBs
	S0GLBbWneqmOEvwVygnQbM8UHdnVL81kp70F6OOieH3tYgqfIkndLUdD2KuHV68DGzEdhLX17hw
	Czu+P3L/D6e2y1QuWMuW3L055BFaE0go0Def6ePMeEkrqtIwFCBCt0qoqh4bcDQ9iszIGFK9H2a
	InqL6U6cVCyMN6gXFUWOcbE4FDFIGd6+Sdm6uk6YXBZJIE8ips728qNAFsWhNFR/Z8GC/LOlL6y
	xZcFLtreLtIIUDV4rgckn/SEnysEvFrasJLgz1SOoa996crGue4qYmaJpGadUdNEHsgY0nNgxPm
	iH52uiiOdOBQl/u+3SZ4cCpq3Dw4OfTOb6X/oL8XNF/BE53yDBuwggOE5zXa81LfA==
X-Received: by 2002:a05:600c:4e91:b0:4bd:bf11:c3cf with SMTP id 5b1f17b1804b1-4bdbf11cab5mr28171825e9.16.1797782774562;
        Sun, 20 Dec 2026 08:06:14 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm117593885e9.13.2026.12.20.08.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:13 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:10 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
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
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <ayf88sLKTwsm7NuD@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <axrTVeU4vOf4hM33@gremlin>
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
In-Reply-To: <axrTVeU4vOf4hM33@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Andrew? :) I don't see anything on-list about this, so presumably an off-list
>request.

Yes, that one was off-list, sorry for the confusion.

>Can we not just have that change be part of this series?

Sure, I'll put the move back in for v5.

Thanks!

Chris
