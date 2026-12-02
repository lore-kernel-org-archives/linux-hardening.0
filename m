Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176707;
	b=bPU33aGVdfQqCG1vxqbw0TCZcQ74bX4DxGj6ZWHa5b6IOy+5PuGDCmJuESymje06aWzp
	 BKF2BeaajDPdozUDckH6qJBs8C0DZ5TUlhjLk5vl0MK68estY31EsFCwe4nnXjBXjrlju
	 jRhl7zny8Wk6UsvhvZ6Azf2TCZ0D186qgvMfg7VyEKAANBxesMTH1bD7WF/yHABHjj7zV
	 MH1oPp1JPS9QmwtJWG81GWLd2xt8nx2h7CZ4XLpgwsJGWml7Zgq5leWczDdzrA7MexWLp
	 ud8upqdGhCiz/3uQdz7aOHT2AGjP8mxxRy/+zXueoSjHR2KlKjqjAJInKX8qwGy75Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
	b=KC40zM8su6GpAO/QwTbPhMOJ7Hyw4P+28BGOXSr0O19KCAuU4LB4j5vUKvcDGoWqZTny
	 ePi83748WHaTnKC6SlOANcF21M3ACt1lj60d1GitmvksgQxiwyErersplf7xd6QD7yawb
	 MUa3cBLy1gvijt5SBlCyWfrCOH6q+iBjWmCDPQyQTfkjfHqfpc4Z4ElC8m7O7aUipmsqE
	 ZnagfAgahdVVEsjZbrGqaBTIK1DRTd4zpziYuTuKPclydqeCN9tkEgZglz4+aqe/RWdH2
	 G7pw7/Ferlh6amDkyHEJNtpBBFa/hfe3sy+1xxaddFnivehKOxFE6ZaHtDG1uGGEStQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="HJ3/uIiW";
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCD2606A32C
	for <linux-hardening@vger.kernel.org>; Wed,  2 Dec 2026 01:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCD2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HJ3/uIiW
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67be1e468a8so12130913d50.0
        for <linux-hardening@vger.kernel.org>; Tue, 01 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796176706; x=1796781506; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=HJ3/uIiW8Hm3AGWD5Wa8iM6y70SDU0U2nf7AF2XP5fE327AOZHzwvCOWyEjuXgL7qA
         +/9xeQzqfyMPv+3+/etbT/q0swasoQnviNh7+8cwbXi+XQLHzQt5Dt7uWQK+5Oe3WiSg
         QrV5cFDDE2ZxbiZEwwy8hORuZ78//UkVw8WZk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176706; x=1796781506;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=P5/IgyqlIObJWF+mgBmE/BANkI+tiGgC6aFI8N6RbRJXDnZWrtom/8e9x19w+kexQu
         O/qMVBpw5NvmtZIjl2V+xPnRW47cF9CSP2Xx/jQiq6LasvgIuiMBbn66fdZ+LjQJ5qLv
         k8zwKzyRFYM0WE0EehszOp4YiviZzaIGJqGITt+hwYqFynZqhN3G8qJeLU+5mb9T7Xie
         8J7n9mMbzV/LQi+pRSBWBQR/3D1hhikiDWKEIaX+ql7IEqU16WYM0MC5iNHNNI7eRLsh
         vplP7p6Lau4q750Yhljn7imF27BfZjsxgdPN9p6ml7qB2AxKyQDC9WlEpZ9tKm8tPNAf
         X3Ig==
X-Forwarded-Encrypted: i=1; AL+hErHKJxaUo+etCNdl1Z1vitRQRmX7FAzLtsKpiANKSV1EIkr9mhr0nvjDy6isAOxOu84AmopcjZLmkOj3lsecWis=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xNpMu89TeXcFTReh8LMSu9lkpps8WIeBM4crvpcngxJ/XO35p
	qePnj+n/4rH9CgA6UnZHypI7QX7Qr1uiNf1PdLuABCctLGI1IwV0t9wAJ9vFtdp1Tu0=
X-Gm-Gg: AZFdTZdmBzM0ubvKx/LMb4G5XUARc2T4cyU3nAckzjPq6iRjZb7Zk61hlNgaD27wsKn
	VKNDqp0OdNyTm2hK0h8glPsfNQG5QheUugS79P0pwEwEuTA6j2U4DEXM96kIy8gNAAPRNDPDO6p
	huUkUTDo9wE/JYISW/JP/gXI4Zzpe4ik/Wbom3xWGjBO81QKKCr+iK8vX0YhbBdwpog2cAP9lGD
	tn66j1Pg5aIzhgGpg8qt55O7AI+BrT8ZRZHLpWYk6XwswuywQ4wiF6VTz9XnvmhrAucCAKPoxor
	TT+Fv1SD+pSYUQSUv5QjAYE4mr1vOrY2ODlgsyTQRh4OPs2X53iz9+teozntI9Q8VvId83cEruR
	bh3f0BZbLo/dmGXdyQ0zU2YgIIsa8lvLzG0k0SW/HL69t6FiD/3p1gJHwRLOhS+OZEzLDbxRw74
	OlKW+fzRRw8KXxu80hma1e/IapfmzLo/KcPDRJzSgGYQNfRuC+L81YYJkLKrfChtd6by/7yOr3A
	bLMF69LT0atOG2izNHayYyyxb5a+6v/Ys9nj2CD800trpRrJh+rt0s+DLiDRXeCapom2uAZITPB
	GiaIT+PWZMt066wxHdfZ6WCzZR5Q0jjm6yVfGvo1PUQFlaRmPYW7ZoLcMZZA13L18GigJFBrlFi
	QVdK7vegOL4utWUTsB045cE7aY5kV0d/W8RKhthmHVFh32LZSqi+QdUV9jsTn3iMLsUqEJrkdoN
	yq5zZ6ZVctgmP2ficXroAXPasWmoOhV2dCaK8RAvYVSTvS6IFIrTepJFvDl7juZJMgm1/4nTFQv
	zhJtyGVbU4doiwD4mlQeQw=
X-Received: by 2002:a05:690e:408e:b0:67d:b16a:d97f with SMTP id 956f58d0204a3-67df43cf2e9mr19984330d50.16.1796176705692;
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b8352sm17207683d50.21.2026.12.01.17.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Date: Tue, 01 Dec 2026 17:58:23 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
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
Subject: Re: [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at
	boot
In-Reply-To: <aw7kfyJGeLQft7Hj@gremlin>
References: <cover.1793718940.git.chris@chrisdown.name>
	<aw7kfyJGeLQft7Hj@gremlin>
Message-ID: <aw97PxiftNHJG413@chrisdown.name>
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

Hi Lorenzo,

No problem, that's fine, and thanks for taking a look at it.

I'll trim the series down to the core, with the cleanups and the
selftest rework separately, so there is less to read when you get to it.
No rush.

Cheers,
Chris
