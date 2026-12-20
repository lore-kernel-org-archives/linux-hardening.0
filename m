Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782783;
	b=zWIbk01RQJgQ0VtgXZNgnNxih1R7Vp5MA4+nJhXjKDyqjNWJV7LlNxGfx6MZ1ZX9bUqB
	 6t7D6v++f1W6dTBfKXtKeqvrbmReG9A764+rYSJXvo1FMUU4iLyytuhTRU5Hep8a6rm/M
	 7XTVr4DnVSk0GEedgcLgcXF43Mwr+0Bgb153SVhQ2p+MYn/x4Zm2OF84ajctU90Wkyhnl
	 pdUdYtPMpn9udxCuedWroWN1gJ6RUZripof1wq+Z4AG3tDDoGCJjaTd89dHQyBJzDmFG0
	 b+xIeSyYEboP6FSKXstNEB6ZuoHx915/vhoqUZpq0F4GWqdr5EXeALINdzVsYfXeduQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
	b=UubbApJQl0bi4bR9ECB2M+AjVgTxvRtHQrHdcY5QfayvtXZj/j8chLT/jayEKkANQQLI
	 g0rpKJTCcCtd9dXvX8P9ri/Eedoe2jgONsMMyGtsrpzQ26piKgFdIZsU9Uw/BoHXHq2t7
	 dLZzGIuSPqftNQv0i4vDQ+xNahxyGnO2NOvNt1KCU/l1yhrHoGAur00CpnhBF3a7u/9VE
	 O83hnRgakSbpPDqrUf0LmVro1j/40/QBaFBV1pKqeYqHr0Le/tKq3cj5zQYUIfdxF1GX5
	 ou12SWUlnXgPCbA7Eze6vJqeVke+8xt5c99QkS7D4kszEm1Ef81f7wB2F6glduI/iTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C111606A336
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 16:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C111606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so23946765e9.0
        for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 08:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782782; x=1798387582; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=uU6DiCrp1cG6nHzsSRtXEJDlMEgJClTPoQ/QeVLQORqLkllaMDUD0j4YU/cN9lB62y
         U0dhCdzFz0a6xGkngD/48gTzt01c4tPK6aEzycW8dXXooGx9bP/iMaw+fe5sYf88KK1f
         lMl7w90T86E44rlTvbLQAi299VIXKW0sJE5X8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782782; x=1798387582;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=Y+GjSR0umSeo7FaYdfvl1wPag++ugjNhGEPayj0H/30ufbNIucKmrO2es/CzLdRbS+
         lqon5PMrZ40pUOrJ9erLfM3Bp7vi3wUb1rjdXv2q6A7yBId8H5KRbB3DV8Tk1kOssib9
         96Npi/I9f7sYnCIWs6ieiMrqJiyCFSwHoMbuxTWvqYA+1lA8D1oivUjXx7Tu68BK1MLW
         sbR3jlECIe6X0Kssqz8V0krxuwLzdkFZrdaCrrDQ6DWZ/uzejauTDDc1UvczokZ9gl9z
         kWxyZ64dzvuxmo5Ie0dFT5cjEQ3TeyZxvax4NUSHo8qzzcTpjc7IeiODohDEBkQxK9tp
         M3Rg==
X-Forwarded-Encrypted: i=1; AL+hErFHZ+RIDrwJmFP5E8FLJyXWOxwNp7nppK7Bxq9+ifjborhPxOyOYHLk2CTIHiLXNg7s2UqE9v/kuXv2zo/F4xo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCW+H1ii4mmP/VKfV6PSemYdZ4+TiuS/hHHCM0ybc5SQE/w+wV
	+eo2McJkjF6Ev5w/GBJ4Q2/n+Ynziiiw0urGIfnd8AIockPfNw0By/l+lGuT+dqX8e4=
X-Gm-Gg: AZFdTZdrvacWAEx4WMiCrBSerHxTcjY44/XZ0shQGEOI2UGuzO3OFD0AQRf/rH/gp0F
	w5P0ccaXV5jsjFwdv6s3flomxIn1pwV8DRUkwJL/bfduyv+C1Ong7j7XyTL7XL1NAY3R+EDKqkP
	0SPuqHLJgEnBcnblmn2SQlklEFQ8hRArANGtY5qepLXE7Gsy+FXvWJdNCbdOVCziMPmZmXdsCn2
	5h716Y36pS0HDZdwFAifSsn2DFKmrtaQw0hDzHMlY5CsRVzP5ld1mC3G9bONt6LY9l6ZiCGl1fB
	QZCc6bFE40LHxa8VSc/KI13tLdqOutChRH4XNIskgKOvzZFXDv95gMxuQhmcPOaGA9PGoiHG+UE
	zEGLvTxy4p87T4bFbLbaiq2XK1Yg18svHt1gBo6OcYtINsNcpa4tn2rNhJpEYwM2SvLwNxSCIrQ
	3QmIzeycURnZD3BtjbFfQUfsCJ18dgKabTdNoa+nM+vH5snTP6bASkWr+rSSBzMkw8glpes1qF3
	SgUzcO7a6PbGk+OZVFfiXzv7MUoxk0b0OP7j0FKZ7qps6R1+KSPXAsHKi+1sjyqdsIe9Uvq2990
	R18GnpBTosH3iNmSpAYTTR1ZluQQJv633oyHoqizvy8xpzDpcq0XBGkuvv7fVH+yjrOxWA5kb8G
	LjNtKCIjRGUot/Iv/lk64+44JnVtslYpHTdnUg1nz/k6gIjQOEeDxO2ThF1xcMDx8hnovqi1gsn
	gqEkHz13uEITLCm8RwMydSBj0aZM6+KagM/KKVkku94k3XVwhZqb8z1LVqyUBTE92j62NvW/bBC
	g5WDb494d1sndk5sjmgRebKLXNY7+3iT+GDWUtRzyY=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdb25557eemr75968545e9.26.1797782781344;
        Sun, 20 Dec 2026 08:06:21 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12583395f8f.15.2026.12.20.08.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:20 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:17 -0800
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf8-VP1Y2Upjag5@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
 <ax-5e60hEViZVZSn@krava>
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
In-Reply-To: <ax-5e60hEViZVZSn@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Jiri Olsa writes:
>ok, I think it's better to keep unmapping the trampoline when the
>optimization fails.. is there a way we could seal the mapping only
>after the optimization succeeds? from that point on it needs to
>stay mapped anyway

Agreed on keeping the unmap. v5 will leave the trampoline unsealed, as it
is today, so this patch can just go away.

From a quick hacked up version on top of that, sealing it once
swbp_optimize() has succeeded works, since we still hold mmap_lock for
writes there.

It needs a small helper in mm to seal a special mapping which is already
installed, and trampolines aren't sealed today, so I'd rather look at that
separately afterwards than add it to this series.
