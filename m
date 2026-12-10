Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871435;
	b=oLzZkMuak4EMjzezin8TVXswVJ329+/bwPFleg0udj3L2O3ML9wvuF5ESMFfqABcyFwv
	 /r8ny9C78an8rlI9tJkNclqLIWAY2cNN5p//BomjkO9mk06VX1s37CrAET6AaP762k96X
	 4ypqjwX1+C9NPIpMnF5QfI5aOQY/DomCLXJDIe22sGoYAjQ+KNCDmPthRZsNM/mnDz6SA
	 OlLs4WEh+E/+lyhcL8690BGoRoMt75qBc3ImZyJJ/2SJ/O260prHSkflRtFxTMp3ZVWLb
	 zJjZKWMWyHZjh8K5nfJn+SOnlzV65e9tLS+WvQX7g6s2mwfVXVv69Jdu4PrmIus2swA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
	b=UWzQzOuxG11yWd/+UNARPafcFl2+8e1lab+L4AgUuhi2B22aJVTFTVLPq0ysYFObXxrD
	 AUelZ5KIuir1YXIWH+ZDMDKgVdBOuqOTx27PLVZuNE+2Dj/aX4yd1MfUvvaW5JlCIRBP0
	 dFih04TwqPP4HBSlvEVPPZxmBamPWs8BEhjsYU1ekvMT5OZHc7gFfEKXuP2Rm30BTVPkK
	 l8Et6u7vvW5wtaf15gMWWtCZIOd4gII/WZf5My3lHx/A6OCkASGTv5WIbGHuPOaHeCsLh
	 WC0krAjHAvgEQzzXJ207kLUhPYTG09oV7y5XkQJ11v5L3C+VGmbcnz3xGwWRv93Feeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D242606A32E
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 02:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D242606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b315dd057bso8540577b3.1
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 18:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796871434; x=1797476234; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=gGhz7cH74RGO9IIu9qT9DDLYInq1Lz9ISFkDhPHzz91YfPRISX4ctsThrv62lK5xvx
         Itee9jgZuEYBaz6jtXVoPByo7AAq8hOdD/Kdp4ckZrwJhQ1wZ/kPII5ByoWmjgAkNgf9
         EktEFe6bPji/S1dfScPF03VwW3AokACugLf/0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871434; x=1797476234;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=hL5ismdq+4oitorRaKW6T5ltmcfPqj0ePYXVmNAFAYKFiNt92BSpKDwEYNSe2BVlOk
         Ie6yYX8O2mmXuvTo2USsZf7K056m0E8ETcW8MrOZua01Z24a+Mw83G3pGyxQW0elGPGO
         kbnJGEHRaTtrMub8ZKft4gRNbsvLj1DGi7LRoKkzvsoMBsQAo+ZDTIE59sqQ0+mcuDsZ
         d/38IRTf8RBcynPiWqEp7dqPBM92XqSSBf9r3N9xRrgPjM/0/YZ2Jx0cAWXKN3sa17Mv
         ee8M01R4rXMHVdF4xg1TZUBtQptD4RLVpyG7jmsVBYhwiegVoTjYAR2TwxgpD765q01u
         GvDg==
X-Forwarded-Encrypted: i=1; AL+hErHmDhWlKIRmIwkIVIWZVO/B2qikvTGI4koqQKtILBRgiCvJ0KkwtrI6/+0NT1pDFLHUawZncsZY2EaEAeCARPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xaX50bdKvTqI4ZoiCpj/LRHp2qn6/YM4QzBzE5MEXwRotb68t
	zAFHaNKHmFmfTrFhIhb2zDa+Hh92hrH8DDP6IMExR8bvoUhqbPGZ/02EBfC/raGTEfo=
X-Gm-Gg: AZFdTZc2P2t+oNJVR0eWh5Fv6VdEWkD64Owftz7WmFOOl5x7tz6HuyFicK2nco8OmkN
	eTyVkHD2F2N7GdP4DeyRSZXHdv3OO5PjMDFt0EYhBcZtIU9udzZAV6SFtXiCHonpNcBLF8fdAWh
	GEFK7QD4zrYQfguBDcbqBml9ehfdeXywIg2/oO252MWffydY0o4mbDAlCnhq3vThE3M7Be5OA4d
	9yDnn/pTx0zJJDenWPUmx10qfoPK0zwMEpzB8LzTFPAp7gWzO9gWP2RVKULK/11KVfVwe4HYs0Y
	PWovC6zoTXkt3HRtzIK3CVJD0hQPa+J+cHcHLQxNRvZbBldfsJNSjc7L3uVZieBYgi2GJIEhq6i
	fifhoz1NcHyYNlm24UODZhFkGg3ycBE5rbf+7icdTQE+PeaiKr+H7gFp19iy2y9ogqYaaPNw266
	UoGbMJuBxhi8JzTRF2G2ZDeom6ThZD0UYS4s9CODgrqs5vyjvrN6cAo5fzSU9tyV2q1tIGJuOgD
	BTjoubJOa1FK67Nm6GH723r1oT9IpKh6bWkLE1MQpImXGRDbRqgsHbSmTJ7OmC5YtCb+caiC+cl
	oGsoVbUUcWjaB1gDmWnsmdekYngBzTVu40Zd9Q7jcUR+QMJM0hDu1r8jP5iayglSN7HK6kQK+mq
	Y3PgtvGLstoL5a7fNyKR6ho5dmD6Y2lKKCAgMOT0+PxfW1kRxbOQv60Avog0/zIpjvlgLnaUMdY
	uSL8nphp+zGqD4+YqcwZYFQPajjJ/+FZREI5ejZTxrHjKZqtyjk+XKD59QxrhocwbS9OL2abwpk
	VuOpLYeyzQv70O/8q84
X-Received: by 2002:a05:690c:ec7:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b735a4623bmr27603167b3.19.1796871434104;
        Wed, 09 Dec 2026 18:57:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73668b017sm18876757b3.21.2026.12.09.18.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:12 -0800 (PST)
Date: Wed, 09 Dec 2026 21:57:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Borislav Petkov <bp@alien8.de>, Andrew Morton <akpm@linux-foundation.org>,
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
In-Reply-To: <20261209203133.6942f991@robin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
Message-ID: <axoVBuk0ugHqkcgv@chrisdown.name>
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

Steven Rostedt writes:
>Sashiko review! After it comes in, you just submit the next series to
>get the next update from Sashiko. :-p

Please don't give me ideas, I've only just promised Boris a week of good
behaviour!

Anyway I think I've found my first kata, and it mostly involves sitting on
my hands for a week and staying away from the send button :-P
