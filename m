Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864809;
	b=DTnxn0QvWTEe+UkhMAMoR9sZKqQ+EDml/6kjvw0DEw/tQlIf4d+1QFD3TzA7REBLqqco
	 afdbWm9z6hIj+2qo5DkJh2B5rH1s/Me9JiOzZuTmXjC3UuTK6RQUzQiNNQ7FbdOttmQV4
	 4c78JDIfWWIgw+0tWQHfvvtu7zulY5y7obcOvE9o0vXCninyHXbEmvjAu9ttEv5oMKy1b
	 x5K/vS7+ByslHfYiDnn6jbscZ8P6X3GgNQC5jjNWyBI6qnZBLJPHyetunxpJs+sHc/iSp
	 syIcyEhvJwMb3tw69YsHxIDTcxpfmAtkTmwf6Cc4xod8RBPjvpB6COrY6s322XtT+kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
	b=D4KzTs8fNugqe+FSckmApTD8mpvUyvknUP78cpjPBBgC/MII9k3aX99M2w3iOOdw6Uue
	 zS9/u9cQkukfcbRPT8+tRSFLhnr3UIw9V9W+JzOz9TvifdhLjUWzC+Upen9mB4vgz4MHn
	 PAeV/ayiIyCocBmz6TFahwMRVp7lfA7WWufEY8+CNUo/j5ev1BhI9HlMwbmrIevScmmm5
	 0bHnL8XguCmHKmJ2veLMWxQtsqJiHpQEi5JT6SnxxCL7pYc1x7BeAZFRQaHEljW08HEN/
	 EwwUImW01mIlbd4kk1OEd34iLbsGzWzGhpfSp99a5ZGB+AOhUfUdKvSGZR/a2ZT4eLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD60606A323
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 01:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD60606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-675617e81f9so1586578d50.3
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 17:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796864808; x=1797469608; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=hf0tY6OY7P9od2Qi0C1L0DPtT0SQOcccBCNawD2CUhwqpON6W/uXJWy+qrLu3AdSsx
         F2WubRSiu66liaqNNI+dccFMNl6NlqpEdLyKw/8LF7lEKST4z0KFcsUhR4U8vEeQFstq
         Hs0njz29EhkgMcLpGPvE15TxxcW5rqW62wcu8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864808; x=1797469608;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=2lw3XTWcm56P1/WCIzlgl9i+jO7x2F9gnBh811mGKWteSiYkQJZz72sHyQNUSXYAc3
         1HALJmk3imdhxdgMScbDUdLxAyxTGM1K6gC91KPqP5m9QVewLPPQZA8QAnE5uOpe8TO5
         3sdPefjcKiVNWlND88eaIskZgo5fn+9qJjGcKXeUwFEcuKTRO3+AmS5H1gdf1xxB0EGX
         x/NI/aQnOHHI0Tf/6XJFQlkspmBX+T1HFLcfQlfWFbXAk/oWONhcnjOg8OUvOn1BgxbQ
         6YHaxVaF8rLu+7vhbqA5kSp7dRSLaxsv++jhwBlw+6Wtn1acfZ7VAPuRtC4KwexNkNLJ
         rycQ==
X-Forwarded-Encrypted: i=1; AL+hErEhBsQwLuotozDGlelldj9oYQjsR4L9JTpwUt8GA9uOK8vyggOPq8kjZMswIxGHcAoCQKw20nSOqP1A+NZvY/0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GpNfjUG2WtYNFoXKANxYZePvu4eZ5tPOEEpICqL6cgcOwMyye
	jCmciD2uEgGB5dEJuTnTv/+dvesG94oJGWU9nEIgAoBb0smnWGqUKsmDoV6M5NTu/xw=
X-Gm-Gg: AZFdTZeaHvIxCrWdu9kiQ3nBHIEhotFdbMkzk/wqFOgKx13X77/PFKS2AkZReleUpKR
	oI9o2piKr6Dtp67Q3o5zryAgioK4IQ2sibD0sTA8+eX4faRrHHjtNFc1kcpAhi98XVfVAUWeZfz
	0zaKRdDcdM5pKsMzYE+6xvng4GU8Hs5ZBmfwsaeuL+SVrrwEeCp5d0RNy3EZfZuix1tyxe5nCXR
	gp6TI8J9Xr3TSXSZ/1BZKUaeXC4K29ZBhf4YjfY21C+2Hu35dzt0yEVpcI/Jn4V3zpOS4x9167h
	D8CAct6uiXvER+HysVExomHhdlsIcMCBkm6QHn20mP0N2HfRbNARkCR1Cb2pZEn/uia5AgPzyXv
	gGZ8ShklLpNbtgF1tk9WXRlIGaR4Gc10J9S2Mw1mG9RwMh4tTEBkZR7m4V0JGCOfbn0vwchS05r
	SQcGbtpJcbVaI0/0wdi3tSkQMLHbPLGDk0nnV6CF4nEhCEHIdvNlJPMF5aPODHb5UyAFMp9L+ZJ
	JxTfdZ9XFoSf50y83uwOZVWP9wzl5Lds0L0+7vvEGwEpNrhr/mZfAlX9Kbqd3nn1cEVOUnJUhNn
	6MoBdoUnYx+V1wQeqMSO8IuqlZTDF2YAj+5vMQJZqwvmjvfZUHPI1LJj5F0UvGUxxFBC0fOuOrB
	+r/4NL/DHiu4mHX40UkZ9WOgbbnREdeJQUccil+5vIPLyHRn7p0ghrZjb7vAFDO01Kp9Why4g0J
	F01In6qnyxWIYhDr/cUisTfk/F7QgWqI4LH6CECXROY8kSutbWMW1sOebCIl26l66efzegmA4tv
	SIiDEy2LqnfULg2HoT4HNLQRvxw3eQQIo4HG0u9
X-Received: by 2002:a05:690e:408b:b0:67d:d7ec:57f with SMTP id 956f58d0204a3-6802d926e7emr2251137d50.6.1796864807646;
        Wed, 09 Dec 2026 17:06:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17392557b3.17.2026.12.09.17.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:06:46 -0800 (PST)
Date: Wed, 09 Dec 2026 20:06:45 -0500
From: Chris Down <chris@chrisdown.name>
To: Borislav Petkov <bp@alien8.de>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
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
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
Message-ID: <axn7JSK4riZF-vUz@chrisdown.name>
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

Hi Boris,

Borislav Petkov writes:
>Please stop spamming!

Fair enough, sorry about that. v4 only changed one line in patch 1 after
Oleg's review, and I should have held it back until v3 had been out for
a week instead of resending two days later.

I'll leave v4 alone now and won't send anything else for this series
until it has had at least a week of review.

Thanks,
Chris
