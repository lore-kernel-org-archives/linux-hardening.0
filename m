Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782789;
	b=hbIYods5oiJPqVW1gqbeXk+fa7iRqhKLM9bWJNc+Xs3KQu3YocVxZJDqe3I+ybM1IDlo
	 ZKjanl9U0OpZOmeYGHG2fOmddO1CAqISkHPtpdfeJw72Hui5E+dp0OEepX26H0sxBX9FB
	 9AsmF8DwRxohbQQezDJhrmDafs57hvG5grPo0UCZUfDz7Aj3t6WboKgVkKTEEyajwmmlr
	 nJqLY6rtOVNcaf9dRX2UIy/FRimg0OGKEhdyTIpmw99x3RRTc6bKzskpE9CApjAAKe0rv
	 0fVuTsgCRs7ujxABScjwfStINzCJU5K1SlVVPwqx0KyWhQ6ljNEPs1SyVmzzsrQRbRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
	b=e0NyHrX9YOJ3M5Ta5WlP7RKjfQayMUTBBwxXirwkWlZ3MD6Kke/fpbM2XZJYnCaGNM7l
	 gJsnGM/tRgqqcb+HRpy4YWnmVDNZ6p+FbCZsweYtfYMq8tygssX8BslKqrfY6vnoGxVmk
	 ejuUf5VJWusK3yL+5q/a8WpX15hBnoolx9Xwnq6g03TWujiJ5zXWbfVog4uVz+xzthsxG
	 8pfW5sjG0iI13X8MtswsEqScPxyq0tGt7UtlN9G8AgFiWvJaRt1L0wJoZAqKdlIKWkOog
	 /WHhbBjUdx9pCzJf7opm9RnonyhnxiI3LrYvHezPMFNAf1uoHFlaZThihYkNk9M6bUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844A5606A338
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 16:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844A5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce28383aso156506f8f.1
        for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 08:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782788; x=1798387588; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=w0lChU5ny5M8Uh16sXqSJnw1P+lYPNtuszNTKiBVhSPprHS3vlJLfEOoCEmPZNfuTA
         tw9Ko7/CaAP7QxRVRbsTidgvp55k7zgxpo5vcgONw63CD71fA2ryLOCzNUd2fwIYtmKD
         Rf/YoGXzMprU9yGHLRd5xeIIkcYqZA/Mfg96I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782788; x=1798387588;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=a0WtqcGMVUPDacXgsDDG+EgfZ9f/CoSq4DUYxyF7EQKk7LgYFfWjIcghdYq+wUUiBs
         ACOJqhaWyXwZJ6L0hraGmH4W0Th7PJFFe9TDzHTBoOUsW8Rga366LxmYR3uPuR1TSHmU
         N0kuMD96HK2tWqNpbc/a5UFsuY0feXHE3tDQ8Pv1ymkyM6pMq6OKv7j7eL8WA2Jta9cs
         Rinzx43P4bdyg/NiNWwx77TY2dYlrDPge6zqqDjxe3DCsPk9+WVWIZOK2WCM3IRe6cx9
         hmUoNe2GhoR1jVVrRZMInOKA8I6/LUKYA/m/i+Firb+mFgjVvS/SMRyO/1DVLECnwn36
         TJXA==
X-Forwarded-Encrypted: i=1; AL+hErGyU6Rl/NlZuRclGKQcN8zBXAWBcEWiOHoxsDwPPP3MqhfcIOBVxE8jsrt54OwjZr3BSJqVX2HCqKVgJ9whM7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZiKETXylUmoqpJSCfUyoE9zvyM3Xin8k2zWRSVLsdl1MKvFxQ
	8QbAfmh/MaRi4e2dZGB7GO6CfyqhIILZckIwTq0LqTkyICFi1+upUzeb1nXJGgAFvd4=
X-Gm-Gg: AZFdTZdq6M1joqaC2ifw5GvjqyGOAsrzplSi8g1w2HWzDfgmXiAPhYMz8A91P4OqBPq
	5n9ufD7EMY6fET9C4/hcp3RLu75Fd0z/xmL2sLiXhQf5ufMy7csOsv6hSa60O9kz32y81lf4jER
	x9Wmi8I4WGuES70og5vJ3w6kbAjV5sp1SMSjONg9Jgl4UUs9u3THYIaenprT7aA6aNpzoBUUbR/
	rxq5G/AywMPKxJ2cfDlqfErGgpLG6simd63rgO09kD/VHCrn/yO4w78Q9tzS8JB37oGsQjpXymQ
	UALQ5Y9c81pJ3IIMnpJPAeA3x1uFR9Rt9Id2NarS9NU3H+VaWbE7m5VVykLnq+T5YED+bUZisKa
	7JSV6NKE8jGpoXnZuzLg9wv6F5Uo3Rb+9WeZYZJYVR+jMqG7pc2ySFs276BUpmX//hC6ceaTT2r
	k+c8WgZ7btaqF3nspT/wTec4l8csJOap6Gpy6kAXtKWo6nPbnP6V41BbxHKzD4EV+7kyvQaPehi
	w6tc7DyiYQir9WF5xg+Ab1ooXUadFH30WODEln7qV7TmbU43z9dDY27cJOZ2qphYhHfgXZiDV7z
	QLbaN/3d9J8gUiB6hacJlhJkq5gHx879gZ2jSGs7amot+DvzgkYUtXy/w2vkXGmogcOvbqzVdlL
	bYx0pl/xWuOwJuqm7m5B1VK1v3KVZfMFoMA2kJjLzLNXQHhHMj0ho2W0CS1/GV/w5rq3VJ4aB+I
	eQ58/dPzReewKJ+kVdDpBzzvt9HUFq3Xh29ZCW2WaXufIGQdIVaU63x08NSFWaQiEV8OcPebMAL
	fnJRwR79yRhOXzv8DxVccK5tkgkPknkGLYsb9lpdS6yE4vOqOg5kuoKkQVlrIjE
X-Received: by 2002:adf:e014:0:20b0:4ec:6361:e484 with SMTP id ffacd0b85a97d-4eee1510bd3mr5950143f8f.25.1797782787899;
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm2486205f8f.7.2026.12.20.08.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:24 -0800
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
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9AEhvYnzoRgAm@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <axrjE_5ZiEKI-twA@gremlin>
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
In-Reply-To: <axrjE_5ZiEKI-twA@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>So can we retain it, please :)

Sure, it will make a return in v5 then.

>You might want to also set !COMPILE_TEST to be explicit about this, though.

Sure, I'll add that as well.

Thanks!

Chris
