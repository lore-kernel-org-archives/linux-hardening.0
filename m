Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639047;
	b=YUezukLtymq7yv0lWgAxugrl5hlqCOUpNUhoWtpX9+IQxScbCLnynusq7ofvMZBgrCeS
	 YDRuDqmWFgoIm8t/laYdxL85ShXjkRmmAruI6VKKRfZo6oEVUHivVWxMlsR27TkYRUWNi
	 SDgVrYdEyGfwN+CobBKqbRSZCYJ3BS9ghmd+95vle/FbeOBrqOyycje+tIWJxWEmeLrJ6
	 kp9yv3IDY7iEpJ46rpXEJPMlHQRiP5k9CTxGqaCEF/3DrPxs3+8vpGTpaKxGW4NnPeS1V
	 aMpnNVLQMbMnQzc1sqRYvRdS29loAqXX+J5azqNUyptwkk7r3v9MLi0pdsrMYAgHeiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lo57cjm4M6YmQuK4skSDQZxmTCTUdaisvrAIa7XUe7M=;
	b=YU59ruOZ6xNJaiNrYu2pv0Jpo4iln/50QDmTYF8EQWtd6FFgqQVQGpCKcMOS2/qJZUcb
	 v54FOuj1rrxmpYTdgyt12XvSGRpm7anzxH3+DbVIHKozVKvBZ8a5Rqr1q9+K/cXR+aKDi
	 7wGo9Pt5wNJr3lqDwyZwhtZfxYmjLqL9qj8lQrXUf66Kg7sgnc6EZzHF3I3yRjgbyzcbV
	 riSfbDdLicxR1nJLgjASEISFeJZfO5Lbex2GGVl9taME5gz6pKiaIPVH0+F5dNFjD9KbO
	 L/RmVx/1oiQ7t454mxjYIemP6H+2RcDTjojHR20lLjBCZOAr2QYQ6tm3PkjMdiy040w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RRN8AqxL;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DE5606A322
	for <linux-hardening@vger.kernel.org>; Mon,  7 Dec 2026 10:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02DE5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RRN8AqxL
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2559061f8f.1
        for <linux-hardening@vger.kernel.org>; Mon, 07 Dec 2026 02:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639045; x=1797243845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lo57cjm4M6YmQuK4skSDQZxmTCTUdaisvrAIa7XUe7M=;
        b=RRN8AqxL4Dw4jxkcMD3XKugfVPUqyQxQzFp/7i14jcH2gTUevoaUqyJTKB8vnEpTUJ
         jR7FJUm8zVGx+dncBye/7DNWvxARGOxuke32F/B1UBbo180EWChvnZyIT1ESCQ0vhU3d
         Hm+CZdq1+Uh6DQkYOMXgNgQLPI5d54GdF/LzO9B9Ayjek1G+n1j42TduKWNG88Je35A7
         wdJu3F0b0Z1CQUjkcMcTBfxXQMdN5dWx8Aw5TMJE0QI/fGogZ6wx8gT5WA1/ur/jItZ/
         4Z74A1drHKNRHvUXT0UNm7oUKrsKO/LwNo5qFmhdw4EnTegsoxDuqNBivu8XrjbvZpGu
         /mhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639045; x=1797243845;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lo57cjm4M6YmQuK4skSDQZxmTCTUdaisvrAIa7XUe7M=;
        b=ivXjVmeajjYbLZbT/6l19IxWQIGYJWRiqKdGfytA1duw2LeCQPRjudHjRiTrSDgSc/
         5z8HbBfxNSRnFFKpN6ffGMgjYP38stUO2T9wA9zD8d1P9563ZCBXPBVXlpPEuAL/5buq
         C43FLlwZUulKZBzeyYInof1ksg0KVeTuhVN8lt2725lJxg6s2/ABmZo3LoCZqvdJvvnl
         RtbFgeAPJ69PDvpE2vcaCECE62125UMAChR1z5aBc6WCWQtT/IY9H092QdwQKXPoXmxb
         aH0IvOmRT5gQcqro1IlYXrKUaJeqVQJXfEmHBd0/R0lTnMOw+YpW/IsAKuo9YUQLeps4
         sncA==
X-Forwarded-Encrypted: i=1; AL+hErGcuwiXYQQT3LAHV13AAVp9A0NGs88PPB1VE32ZfzmDw+RqBTqjSJZFtSp4ubJTCLqkHSq1LCakWIl9IsGEtkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uELyJtsKgJ05QBsCwQXDXFal1K+gJOEDG5YTDYUh2wJzDo6sYpp
	080QODAk3zvBJXsfpYUYCGecX82kemwJs9C/o8o7PXHYQSGcM/n9+NaX
X-Gm-Gg: AZFdTZeIRgmvmx4r4KX7y+LpQyohP8ufEWKCzoGbrHoE1YMgPuaAdBsXxNgPISdcn0t
	9IxlVqE6+4hEjDhbJmm15T1JtpIe4SbgyF3TXb+kVZJvZocxH/jvfVZVlDgO8pilju+SkK0VvIQ
	r+RFG2kzfXz2xJuwsIcivyvmcjAMAmtTKLgXtaaQpzsVtCQSWyQFoxZTlv5aZRBBxEVLZRLHTtb
	5oKj+yT0EuoIj9gLSpfy4WmzxiDVuP4LRd7UkxSnZMS6VWf5GWUNt95vC9m7fedXOFLTD2hFRhx
	gYAIRZ5eVgvODCK/fWSySYJBZ8wI1naPS5uUSr69h6DqseWjFctuUfiaL/FkRCFAOIh8DmoNaEQ
	e6xhDNvfHOK0er9AfMlFi1zThk6C6P+gcHmcJpg8je/aAlCw1fKY7gprC6c9MpMXIKXLg/3C4oV
	SMvJhWCvtG0TgKXKHyBwIQ17fJ5PDJbVME5RajMNuo3I0RDhWyoBspJ6kPnC/j0ukdcsVyoDW6v
	7DynfEV6aN/O5aREmdWKAv43e811awveDkfYkm2N8ZX878weitSMi2jVrleNOO0hhUNKJe+/TVF
	pf5XfgMd3CXoVim6/z9xwETwIe/zDm/lqZK+Sim2wcc1NEDH1RK+RrU=
X-Received: by 2002:a5d:5d82:0:b0:493:f3f2:2241 with SMTP id ffacd0b85a97d-4d1e92857c1mr20227562f8f.23.1796639045341;
        Mon, 07 Dec 2026 02:24:05 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm22712243f8f.50.2026.12.07.02.24.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:24:04 -0800 (PST)
Message-ID: <98e3b90e-5e4b-4a25-b106-26611ad39447@gmail.com>
Date: Mon, 7 Dec 2026 11:24:02 +0100
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/6] mm/slab: Support selecting SLAB_BUCKETS at boot
To: Chris Down <chris@chrisdown.name>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
 Marco Elver <elver@google.com>, GONG Ruiqi <gongruiqi@huaweicloud.com>,
 Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org
References: <cover.1796415960.git.chris@chrisdown.name>
 <eb48b4b725265420361362019100cabdd1d327fb.1796415960.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <eb48b4b725265420361362019100cabdd1d327fb.1796415960.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 4:09 AM, Chris Down wrote:
> SLAB_BUCKETS gives allocations with user-controlled size and contents,
> like memdup_user() and msg_msg, their own set of kmalloc caches, at the
> cost of the memory for those caches. It can only be chosen at build
> time, so hosts which want it and hosts which would rather not pay for it
> need separate kernels.
> 
> Add a slab_hardening= early parameter which takes a comma separated list
> of options, so that the buckets can be turned on and off at boot with
> slab_hardening=buckets and slab_hardening=nobuckets.
> 
> kmem_buckets_alloc() and friends now have their own entry points, so
> building the buckets code no longer adds a parameter to the
> kmalloc_node() family. So, let's always build it and have
> CONFIG_SLAB_BUCKETS only set the default. Kernels built with
> CONFIG_SLAB_BUCKETS=n still have the buckets off, but can now turn them
> on at boot for the hosts which want them.
> 
> When the buckets are off, kmem_buckets_create() returns NULL, which
> kmalloc_slab() already takes to mean the regular kmalloc caches, so
> nothing on the allocation path has to check the setting. It no longer
> returns ZERO_SIZE_PTR, which was only for kernels built without the
> buckets code. Neither of its callers checks the return value.
> 
> slab_hardening= is intended to dictate every slab hardening feature
> which can be selected at boot rather than only this one, so it also
> takes "on" and "off" to switch all of them at once.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
