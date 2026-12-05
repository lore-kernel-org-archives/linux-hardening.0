Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796457712;
	b=ktqvZlCFUK6JJt0C8ZSCjSn3DG7R6K3mvv5d/GKbex5IfTA22tpUCZt6fL4KROJm0WCJ
	 IIMFhpEALor3qFq0gBG+nGiVW4IcdvB10S/NlTlzmRZKxa6D5Mn5N2F8flgNUWeitAlFs
	 qHv9Jq457yGZZN2rtSwtChIQtLEoynts2CVPQwaMgDDre2tgDGTDZh3OYWpYiNX8LGh7K
	 g37QZXINB4mcxQ9iuPjpLegQUkzKkWnY8sjRng/DV0jfWNlUP48e4+g/jDCLHq/SAV8AL
	 YmNymSCV48RS2PVRIVYwEteG6ZQ+m9UWGhTpnzbPrgc85NrlZjg1nE3HYQBd1QUAXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796457712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ZPSZySkF5pUO/9msF0qVa4Kx3hhO4gluHyEsPQIasyI=;
	b=xqmP3RZBlPvbY2hpAtzLWN8HBVhGS5u07SdbzdDsFihKbnl509efmM8zamYdPiHlUFJY
	 Mdkc1iyqWWqwKiXTxygdrOB0X8jqBK1l79XarV5eFNE70S+F8Mor/WUoVmzE6BdovZGMy
	 PqH1zd+/HmqlUbWDb+S7/yLUTsspD0Jk3t8NJgpyPWV0JYbgk/ziNSGl31xhlD8mmDVBX
	 Fvo7lqilgV+TOQcj0Y/sjgZd7uDudhgx4LNs7n9aFr8O1ZExF0kJDSahrEdr2g1TYv1SX
	 udenslQA6JdSZzKoodYErnZjUoikGKDNKkZvhJuuHzA+Uu1PIrXxl7eqKlnBTsrQEuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JHsGxAbM;
	arc=none smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AF4606A330
	for <linux-hardening@vger.kernel.org>; Sat,  5 Dec 2026 08:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11AF4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JHsGxAbM
Received: by mail-yx2-f7.google.com with SMTP id 956f58d0204a3-67a3d39e406so688794d50.1
        for <linux-hardening@vger.kernel.org>; Sat, 05 Dec 2026 00:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796457711; x=1797062511; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZPSZySkF5pUO/9msF0qVa4Kx3hhO4gluHyEsPQIasyI=;
        b=JHsGxAbM2tto+T9VyazInjHkb1Vr1ZK026UBaqqqwNbSzh3vQGvd+IZ9f90JyAOVwP
         QRmcC+MLGf56+74KL0+hVkDPvfsZxJOXm5wmuy51qL2gqB5vb2Dr01a6MdacCeTXljlA
         aaJkZwNs6kONmabhoTsYpmEsiKcMxrHKqfvQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796457711; x=1797062511;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZPSZySkF5pUO/9msF0qVa4Kx3hhO4gluHyEsPQIasyI=;
        b=WHghnaxJqRebsmR/9nH8k6eHfVVlF/oPRQY/FqwXX+VUaaStIoekmRmvR++v4AEnKE
         f8G9t5jzazdCYFXX3ZixFftFpgZzcTz8j0zp//NyRx1SrdnKOHMXyJtKfIVzwggWgcJ0
         edGIDuZIfogrsQ4hRmjh3iOe55ldnz91UIMNLNfHo1tcCyZFDsZhY4Y8loYN915hH2/r
         Yx7gdpDNZ/C2Lvq0dGdbfXc4tsvBO32y79x28XB3zh89ejJZp9eFHhcU0GP9n9E3XCHE
         FbWZ9VdKOvWtxftZ1Y6obkcOgOs/n8Dh3BweP3AHvf5qdZTN7xfnhiozxcOkR5ezzZJj
         uP0A==
X-Forwarded-Encrypted: i=1; AL+hErHpG5Sn805+j9O6BUPCqJDWMqJiqXyLrCaTYxc6yjAFRmNH5ltLw8Om5GG2oKu5eExDQNIaXB+GLAnTtqP0ixg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRboIhC8EuqWrLXLhWuBRvkRgS0iXa65PxJLfNxYrcjdb1OLPM
	2BVDOIKgj2jeYsG/0sVO93XJWxBWupHpUVyBCxbdqTqGeOHE5FwTzg9hToyqGFQCY/U=
X-Gm-Gg: AZFdTZdKGFgNjuJdP4QZ8sz4m3ENRXrUL0RbUkQYH6uUZBrw+Fabu3CXT3mxZ14X/Ie
	tLFBIqfMd2T0ze55Opo55jcTCiMw90DRkDEOZ9L7kzT4JM/sL8d2J/AXbHyjuvM0T6bw3+UXEgd
	i5dkSz5LZnUZ/+BsAaR9Ha2GqGBQsbCQvH3XXxoUJE7PDFH2KNgtwwkJ4jQBFADBzzlEZ/E8B0f
	aWXe49bt9AxBT8APKRh0owlvIssJNDHRfNtH0JINKzE6pZyExavkstn4SVvSg6o0Jc5HT3JIpBs
	os71JKx0Zt8+NRMfvcx6FX+81IvnkBNtDSKIEo8kSj2S2fZw8CV4GMJCadwv3egTX7xUBsbliKX
	fvrPFqf42GbkbLf01jsjkJHFJq+6xlAA69wwrRSQnddS89BBds6+RCTQ6U5IZxM/I4tZJHFB7aC
	Bd37BOlfEWzKcL+dAs+MGNtC8/oadCRe0esPBQ3RMXZMZKA4mOUGVaUgVgIiOhlxzsXVIwikHxA
	he45Fd7R91zMd7JIRvtOUhVMwIPVSu87AP2ss1eFkKPLq3LVqHvZn11us8LY+eosXkL3tVPXwhY
	bptxy8OfVLJ6MwBOFw3CEQUaMA1KEyjjzKzlwtZhVvxMr7I1sXv6lxBiG7zTMdMklIrB7Mwhvzw
	BYal8oxNKzFX45xGgsYAYAzaVUrZ2kp8y9tV95kOL9dPOjkeucMrDQ2Sr5rmHVmN7Bi5jNKPHF9
	btqSjrkEI+pDk/uAbiVtex5yIHh22Sx68xAakoxTEafdvDtyHq7CoIOKeaBOPxVYb6Crf6q3mrO
	RJd4vp7xPe+gzLvs7oOFKA=
X-Received: by 2002:a05:690e:4894:10b0:67b:f414:d8a1 with SMTP id 956f58d0204a3-67f7241357fmr1627124d50.56.1796457710837;
        Sat, 05 Dec 2026 00:01:50 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd06396sm2134597d50.11.2026.12.05.00.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:01:49 -0800 (PST)
Date: Sat, 05 Dec 2026 00:01:46 -0800
From: Chris Down <chris@chrisdown.name>
To: Harry Yoo <harry@kernel.org>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
	Marco Elver <elver@google.com>, GONG Ruiqi <gongruiqi@huaweicloud.com>,
	Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 0/6] mm/slab: Support selecting slab hardening features
	at boot
In-Reply-To: <axHy2fPB63lBBoGY@thinkstation>
References: <cover.1794506262.git.chris@chrisdown.name>
	<8b6e489a-eb73-4b2a-ac65-dfadc8c73bfc@kernel.org>
	<awu2R73hy6gULDkz@chrisdown.name> <axHy2fPB63lBBoGY@thinkstation>
Message-ID: <axPE6lO8DX_xBx5Q@chrisdown.name>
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

Hi Harry,

Harry Yoo writes:
>For SLAB_FREELIST_RANDOM and SLAB_FREELIST_HARDENED, unconditionally
>compiling in the feature has negligible overhead so we could instead
>let them determine default behaviour instead of introducing _DEFAULT_ON
>configs.

Do you mean that slab_hardening= should be able to switch these two as
well? Since v2 the series only makes them default y and leaves them as
build time options, because their cost didn't show up at the system level
and so there didn't seem to be a reason to switch them per host. I'd
prefer to keep it that way for now. If someone does need that later, the
list syntax means they can be added to slab_hardening= then.

>For SLAB_BUCKETS, Vlastimil is working on making it less expensive to
>enable at runtime (which is inspired by your series)
>https://lore.kernel.org/linux-mm/20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org
>
>  "If this is accepted, [1] should be rebased on it as it makes the
>  slab_buckets boot-time handling really straightforward. In fact
>  CONFIG_SLAB_BUCKETS could be repurposed to only control the default
>  behavior, while the code is always compiled in."

Yes, that sounds good to me, and it's a lot nicer than adding another
config option. I'll rebase v4 on top of Vlastimil's series and drop
SLAB_HARDENING_DEFAULT_ON. I tried that on top of his v2, and it does
make the buckets side a lot simpler.

>For KMALLOC_PARTITION_CACHES I don't have strong opinion on having
>_DEFAULT_ON flag for this, but I'd argue it's fairly reasonable to
>assume it's on by default when it's compiled in, as compiling in the
>feature has _some_ overhead already.

Agreed, I'll keep it on by default when it's built in.

Thanks!

Chris
