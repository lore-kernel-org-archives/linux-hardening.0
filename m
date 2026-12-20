Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782786;
	b=vIdD965BlL70P9/vcPpJCauYpE5ycpVQM1GG+c02aIgA5DdfbkBZt++H2JanHcZVmcIm
	 0M0qunFkKbWKYQg139lKCF3yGarqP8IqdVKAY9W/hFIe+jv+0g/it/IcyJGjZGFTsHKQI
	 R0MJhvnH/xZOcvX6hX67zAR4bSpgWgfIKIDFLkumFBAwsZVz6XV0qDNZC7NEgFe0hEnIs
	 ckbup2fbiXL/rBtAm7Jfw6w0M9pI3ALM2pii0LLCwzQkqZT/jwecbKAs5FF3521TtwMeX
	 fL4jPv48hVjdK46gPpORpD4lHyrwdRTAEq9wLvp16Lp1ahLzYzPR8kk9TPRnCpu9tsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
	b=PjblhZ9gdyjnxEnBQ7IUHMtKqoSZ7GKyn93d5bAA37zGuPIXsmGLORAzmXkefxuso7/X
	 6w102Chmf3KcdG4y67nP+KWNtsWsUMhEdQd5zTImK58yqOAAuEljKYl0WXsUXaUwd+f+Q
	 sZ97/cCdiWnD1iWVm220v2bGS57V/h2hxCjzpnEad8ebC8sMr1vk+BzR4lngHNbRWDO/7
	 QdvDrFPoW2EDcPIlMyJQGHZFczaXODh/MqxsLTXLawgvjSdcn6lA//CVgVCtPxZdgJmBA
	 3v5B/bxkAdjkJt8xdoVgzphX9PcvnJFoczBDfz1LiWecONS4dOVb8diZjYuyw5wzNMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E17606A333
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 16:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E17606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso1447235e9.1
        for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 08:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782785; x=1798387585; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=RFrL0ESeHP7sMYupKvtOc3y0ICr97F40iVHvM48pPFfqjkM2BDdcPyUjftW5Gd5oh3
         N+1Qo52qn/iGxd/oU9xQRvIi+uvwTOaSv6iUJcPH2wi61Hf01S95hM+q1GS1k/h5gqnk
         77MQ8SUOsgIvOIp+KtlHsDfS62o5j+5bzVMQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782785; x=1798387585;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=YlgKbkqRcH0w7zo8d7kCo8m06LdemfHd0Fcq3eo5lNmT6dgiAvx/iVkzvkAwKTDxBV
         N5rDQ+NLJt7idlV0RSK1txiWB2U6LcayGhAcceSNEUw0YgTSb/0lU4/lS35Qf7d9Wkqn
         grjXExUceVLSWGDUxu/bQCvGOWcpNkn0sLM3Cr1GpPhhwKnaR1orwwvVZFjZEZuHVRDw
         RdkiRITgOZcH81eveAcoiOBhzf/77+VYrUSEDfTOHMht5sIOTI9Ysdgj5fIPQkTTAOS3
         10kwOZ0N9cRYYpq4ZW+ZHjTU01YHyRjWe9XNBySsTSxU+W5KTQl3GEpYQi1Nc/b30hs9
         lQcA==
X-Forwarded-Encrypted: i=1; AL+hErHsTBUg7HHOCYM9jB37GKYhMw1XTgFoUdnfh7PDMnTv+XaRzSAdI79+eTnMFzA6DONL/0FcRmFLvm9s/4zLLKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3v4wT8pXkJlaAZrWaUimfbC0NVf+h9oZbQxIeR3cN1/Vj2SEm
	SQfPldggm9nxvZXtNC6KK9wSJd9v6kWxQA8TMFWzn2Ex3jAIfXVWt+P/xXvzFYuW21w=
X-Gm-Gg: AZFdTZf2DTg6D4mXwA4AWhgXswxw7JNO4mj0ShDvRwGmq2mkuoru3xkuItIgzd9lgml
	KBH2QNa/RYsBAxo6e4rnYmv+86jz1pR8YRK7o/rDyiGQ8AJR5HNIT0XxyuMl4MNGF5ZdIyNSVMx
	2YYeZwWN05+DQtN35v8s4AfQr5GXNtxZ+tBO5evNOqQrtm8oJEKrFYJtzyqJhyDHJDClJbKTApn
	VrjEE0lc2ol2KQCy2TsmPicPhZpLTLitNC6XVZ/thqSPjHeg3WxMTTSt4tlCsKDvqy9mRFXqY8c
	rLx/E6yGlpQQuabvcWdejoO+rKC9/k+/0B+RhTc/xCFdCv810F/fRAz3bZ2HJ2gmUJDuBos6Rx2
	J3/CMNx45Ekwe7SnLRZmr3hepxwET6rFsXDqlWpJ3XGsl9Uw2gFpL3cAcK83CSdbetL6Xm3Q9el
	x0/lL+p/3u3ZBGYggiYeIST/Muq/fbw3BDlR5wb5oUdTZ8qQFR2G1qF+F6osIi7Vp/VzdkjOCeJ
	8l7juVZLd1nw8UlWiBoorQlj/0KvEy4PuU66F/12K6+zx/ufpEwszbrg6G3f+rhNw5K4ScTsDyp
	92n4wgTq8kTDlzASrokST52H7zmyDoz+q5fQvln5ZbIz5ssQTJ0iOPJX72OwuJzsrlWfhwnR+G1
	lHQJd2HiVkC2njPG0+GgcOABeYDK/Ww45S5G7yMlzesRgruzbvWMyEos8KK8jBos1e0YnpKQmBs
	4qZE9X8fF6XbufqRZB8ALsRP9j4NaqjdULa2d968BmC0xr9l1AFifUHS6Hp7vx3PSrOyGDlMX8p
	3eRdRvf9VXtoMh5V3Bo5zVDnnpZaEVvinXIVQz2GXs=
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr80963235e9.8.1797782785006;
        Sun, 20 Dec 2026 08:06:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm86353205e9.2.2026.12.20.08.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:23 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:21 -0800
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
Subject: Re: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <ayf8_bweOgjTTgUG@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
 <axrVWOMUjMfyyoLi@gremlin>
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
In-Reply-To: <axrVWOMUjMfyyoLi@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>Maybe worth saying instead that VM_SEALED_SYSMAP uses the legacy flags API
>and this patch avoid sthat?

That's much better, thanks.

>For x86 though,your series changes things, it removes the
>!CONFIG_CHECKPOINT_RESTORE conditional, which then makes this reachable
>dynamically via map_vdso_once(), and then you do have a problem.
>
>So you need to figure something out for this or reinstate the
>!CHECKPOINT_RESTORE requirement.

Good catch, thank you!

I'll put the dependency back in v5, so that those unwinds can still only
run when exec is failing anyway.

For the help text, I'll go back to the current wording about system
mappings and take out the part about passing the flag.
