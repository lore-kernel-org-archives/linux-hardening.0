Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657384;
	b=Bwpc0xVj7lu1Hjnj+uFYV5Kvo42bBIQwhvMNCLnT/k/UWMILZiLV5w8WCHoEugadCU2T
	 7tQnvaUXvBh76TSOR/CDwKMqpfNMRsdFosMMiq317t1V1ybDOtR8c5a4yKSnWJRcA0Jmb
	 nbUwjGPEcvGCfVG1l/DxBWMghTOzDuYVHKJpXXnpekQoLRvsczhLgOTvN1gPdISJri+YZ
	 JvkaJx8iFUrY0Ezqt2/JSvbu2jOsfVMa1hGfCv00pE1TQ/KpCol2AcSRXBUztz/IuRXIe
	 cR1oVJN/mVEC6Obndx1WH/JvL/Bc3mHl1UfzG9EvkqJSCpYWzkiB4HSscfadGe8a6+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657384;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U93QqmPxOGUPsnDTWljul46m/ZKGPd8mi92O8VrE2Hw=;
	b=qUitJxWNh6fGKKgmRuQidyb+Ls+yqkBfWCarl1ziHm9v2BD1rFfXg1wyAt/ghCvunibA
	 /xZ4KfbD3NDt35UJK8DrGPbQoo2s9L15CIaldIK4Z6hV/EI5hkiJk8hKthLmPdIiNEB/r
	 v4F39L0SC1DEHbA0b9N6ocN/I6XtLVDDikjdil8lxNZ0Ad5bIWQhpz0kEpwyBZBrSwQJW
	 p64gwMvPkG1I+Nz+hGoO74+kyYWue41cv31fFceC1GOIumeDVHgFTYuwfpkM0iep0+lP+
	 hk3dM0jJZNR1YILICRSqupOpDLrWqmV0d3QMVo4YlyBPSy/qByh/tZSZu90cGuITtzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8MR9MVY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93A4606A32D;
	Sat, 19 Dec 2026 05:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8MR9MVY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67F211F000D9;
	Sat, 19 Dec 2026 05:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797657384;
	bh=U93QqmPxOGUPsnDTWljul46m/ZKGPd8mi92O8VrE2Hw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N8MR9MVYpBu/mhW8ExqoAcX0+sOKqH0g9ANJrbRokeRaTfCoqkStiAnvk0F2dGyAL
	 WD1p3tg9/TqS64gJ1F2Ma+Okx/4rmco4Ff09wicog9e3A7pVkjJl1P2FEtZyP6NBsM
	 EBM6xxc2SGt9DLSmw9UROL5IifUdYUbvZldDgsdqczsdF75+fdLsHPh29W6fuStF1/
	 c6w5SUIDCQk1Cfyp7kohiamfEusYHyNEPDFWqqPoYzQAKmsnI3lKa1uNQcLv2CWOko
	 y90xCwr31b6Ne1g9H/zblao1+xM5ZS5rRFSkzTdSmX/M4zi3NriL4ShEnQPVyuBzYc
	 1+nTnWV/ubbUw==
Date: Fri, 18 Dec 2026 21:16:24 -0800
From: Kees Cook <kees@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Marco Elver <elver@google.com>,
	GONG Ruiqi <gongruiqi@huaweicloud.com>,
	Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/6] mm/slab: Support selecting slab hardening
 features at boot
Message-ID: <1797516472.c1ceb80ee97ecc9c@kernel.org>
References: <cover.1796415960.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>

On Sun, Dec 06, 2026 at 07:09:13PM -0800, Chris Down wrote:
> - Replace slab_buckets= and kmalloc_partition= with a single
>   slab_hardening=, which takes "on" and "off" for everything it
>   controls, and [no]buckets and [no]partition for each feature (Harry,
>   Marco).
> - Always build the buckets code and have CONFIG_SLAB_BUCKETS only set
>   the default, so that kernels built without it can still enable the
>   buckets at boot (Vlastimil, Harry). kmem_buckets_create() now returns
>   NULL instead of ZERO_SIZE_PTR on those kernels when the buckets are
>   off.

Sorry, I said I'd go look at v3, and then didn't. This is even nicer: both
flags are __ro_after_init, they're only looked at when the caches are made,
and nothing is added to an allocation. That's all I was after, so there's
no need for a static branch.

Reviewed-by: Kees Cook <kees@kernel.org>

And with the buckets always built, my kmemdup_nul() ones[1] shouldn't need
an #ifdef any more.

And a reminder note for myself: my skb bucket series[2] still
looks at CONFIG_SLAB_BUCKETS, to skip its KUnit tests, and to do
nothing in kmem_buckets_destroy(). On top of yours, it has to go by
slab_buckets_enabled and by the NULL instead. I'll fix that up on my end.

Thanks for continuing to work on this; I'm glad to have this all built
in now.

-Kees

[1] https://lore.kernel.org/all/20260521124026.work.036-kees@kernel.org/
[2] https://lore.kernel.org/all/20261006092030.got.500-kees@kernel.org/

-- 
Kees Cook
