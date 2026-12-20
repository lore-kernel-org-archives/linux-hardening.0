Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782780;
	b=c3nNNyDybjlKthFSA0hiwkF4tAYOVrAXNc4GY5a+jhfki3Jf6uDmr5Rzy8cWkuYpW2ur
	 VgzjKJgKLTAxnPQKgtGQjEj2L+bwEOKVZwk8XXq+qinVUoh1sqrcVA9qZyAbexpogxFE7
	 KgIrOj/BI5d08gUwAyTQOPm5vZ2rmtqUWGhToYKdnRKZZYMXcVJiSPIjx74G2KlPxmhay
	 D6IsePLX/YZO5WgryUNBrCsJ0om0x/L5yuWMvDjfFMy4TNP7wvYVbYPRtG95R0bsNn2LR
	 NAXE0sjnUoqKAOQ5FUdEiQfrUbPYuNkc3UaIupSs/0XQQifCx5dTCWYO3/69vyDjzxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
	b=oMzMwCvwfNthHzfms9TtYQVxsN8Xi6+IGNCtfXyVNXgM62zZuVPgRsi8FXuIoUVuHgPb
	 Vm2yRa4eSl1J54VMI/+Qui1lMy58mZmnq8IKNjFsXZnhfGwrT4xlweHOs9B2i2xyROwRE
	 +qkTkMVjmAXHfcQXDdc1Ab9PCfGnGNqT2l/Z/hysxPw3bxCTm3oyhEJvGBFfHE1+QgDOR
	 gCjfdUKvRXUnDDM9GzErSbGAVgr+Efx1uTvtod5/GULSmJ2s8QSzYaGYAUf6H6FoLPRxt
	 wgWF2Mk7pjob71SHjhgGEo6nWGnhOvtFg7xD9s7RwBd2jVBd3laURHqxByx+mBLQemQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=en8Wwtr3;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9872B606A681
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 16:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9872B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=en8Wwtr3
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so2587753f8f.0
        for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 08:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782778; x=1798387578; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=en8Wwtr3hJGFsj5RIoWTwy1ALOac6LHgPrf1l1U5Swyasp3PmmYK5VhuwJzc0btsSy
         GBTMjC8Y23Iwlcymoin4TkEN+uG0yyqXDQMwn2dlxpyKFCOgqbLfccm0s9W60DcKWm8E
         ZB0HbrRAM/Uuw7hu7hlmeoZcZDoy7tWoR1p6Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782778; x=1798387578;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=mFeX9RRmqZCdJWczdI16bWGwkFh09kI9Kk8bAAcxWqWjE0drBvK1SDBIpizyTKizdt
         Ag9ywZKfpDXB9CE52X+W9mG4L5vBsybtmDK19QK+nbzpeunCQngKtyDQqthnrnivpcS3
         7BYU/o7vPj+XRkvniRTOR6dBaoHb5trfs9kIM5LqiakMPxaoJrgsGj/Y5kLvUZHiPfdn
         bPpG5Zd5ouqrQcPzP6JDcaUk+S5w0WPHkI/QjzgYKp9L/Wf0/PlrW5+AohYsyBoF9r49
         d5+aeL+s9D/cbsdQXgNlPgccQAA4db/niewzo1vycVoOHSGwdrES+EDSzkAJQIbwK0vM
         bGdw==
X-Forwarded-Encrypted: i=1; AL+hErGyxYYFO5/5GhiaYvNr6+q1iUqWsrieBeVCv/Me3Tu0c+GxyF9kiI1byMR04PVMezSft9f3U/ECztd56GYhArQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKa7e2QCfrAKoS3FaL40C9zFxGLdetv/nLMsjiQuojjN2pKu4t
	zP3F/Gss6n1JxEtLYQYzREyABmrAhHCUKG7oX4cVkZdBDRy9i2KjqIr7FNn/BwqpDcU=
X-Gm-Gg: AZFdTZdI4wPES92L/iN/ZW+XlHgPmZ/22GUDYBnv2ACrsiop9ENQ40wbzb1HDp5eRBK
	5ddLe8GKpM9Avnu5eHiR/kPPOklYAoQnhlhzXTzV2rZXeD6a/F+2y0hwxKarxA82bHKTv/SO0u4
	SRKKQm0t9Wu0W+vRaoMcotCG70NpEShqswlGQqmD3xE2uc6+Wj9rblYDgTrQximXAzaspcwBVqw
	7+WD523y1tTPw4fdXYQLl2ulgJVg20MlGVDbgGGRlRojxIq2uUDeEjwR3fDOtbqTZNo9CEm/3K2
	jZP2n9a/WXAS7D2c8IMY4tH9Edwe3r/eBENozWhtCHCS8QCtvKrFtFu0Vp6YAd1kdxsQAkKgYri
	Av7lqR0sr4uszpAoKQ7UzJxah97pbM5NbCvcA/4iGryoQc1StujS82G2Z/0NusS0d2ECg+WwJWu
	bg9AZkOJh54+dhtbWPiXU+BWCp85JFnXWWg66bVcJCY6Sg5N29DUYKOXVV0fHXgPs9fNdHB0YjD
	DpVTyCjWKy95j6zLb4MsL0C38CK8N708zS+63/EoghkaOzNE9mtiaVmN+bZJGaeT7Euu0tk+dZa
	UKwDznEDRwj3qUs8XxFgvdVrcv32cWP6besq3w3YQDalk751wTEnr9N+M3RXgU+rcSOuHhg47mF
	Cv5pCeNPvNmQJ6XsgQPm0jyPvuWJawZ/oNkZ51RrKZ7JfRzNN06s48KSM4wCoIYBlEFI1DvkFJ+
	s/NiLztLEcPJwT/Ci8XxcSMVHdtXLy2VIHMRn7lq/5tR3Dni5dV6y1A3uuUohfxj8sFDusll1Y3
	k2htAy3RGXQboSK7z/Ejg/9H7xSc/ANGiR/PIOuJ5EBAQpZPa/9TwI1Oq06YXnS
X-Received: by 2002:a05:600c:3b95:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdb28d2bd5mr74693415e9.26.1797782777845;
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11317806f8f.31.2026.12.20.08.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:14 -0800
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
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf89obmuvTrW33B@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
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
In-Reply-To: <axrwVvcMM0ROzTFG@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
>("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
>whose whole raison d'etre was to eliminate a leak.

Hmm, what I meant was that the next probe in reach would pick it up again,
but yes, I agree with you that it's not ideal.

>This feels like a lazy fix - honestly I think the series must actually establish
>the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
>to unmap if you really want something sealed, or if it's sensible to unmap, then
>don't seal.

That's fair. Unmapping it is the sensible thing to do there, so for v5 I'll
leave the trampoline unsealed. It isn't sealed today anyway, so.

That does mean __install_special_mapping() needs a way to skip a mapping,
so I guess I'll add something like a no_seal flag in struct
vm_special_mapping.

(Oleg, Jiri, thanks for the acks, and sorry for the back and forth on
this one.)

Chris
