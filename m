Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612959;
	b=WazoNb1jc9AxnR6qmTSbDEjvbuaLhmsepltmrmk1Idy4f6bYdRAbVT/mKo7TRvfY1MJw
	 yPTfvFzpBjvGP1077IRe5WCTGwj8+00QUVlohrQPTW7pF8WqAxjWU7ok+k3rJ8SGzfBpr
	 snf62C5T/rFZXoFX6lWRS+TY49t6Nhs4wWdUz640K2bKv96wzZdQGwhRjAAMnFYUGy+rz
	 yGJhZIzScitp3yU4aVRC2Bl/MtZ3oikpdO2cy/erZYcnk1oTXLL5TXjiCHV3rEbhn6qYH
	 E1bUWyGx7aX2i/YeiNhlkTdZr3JUpzOXEIwTyANhxh1fBKS74Kn2yWsEH/VFcfE1/aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=SWFanKVJTZ7hYsOdXfH7B6QrrEYivGEmTNAj2JHIwc4=;
	b=rj63I5dmMO/ll0WN8DNgoH+ulg7WC4IJwkwyTEdYwQtkPBSgCSIIoHhRId5aZfmdZz3x
	 xv1EzD5Qcj1VvjNS6RHglfnCiRbBCN/03Udu4a+6sHT7pTVj14yqEOpvoboRLmoNcQH6r
	 x4uHlBzKTiTXCyetLJ6IuqKkiiXVGfK+hKA15L7okBFG8LDq7q5dDlSvAVp1su8cIsRb0
	 HT2NFueyw0U0jen2hmAXQ6BFXv+a4MvEduxp5W/aYt92yXCWvvd62GzQGQ+OdOOcXJ/Xg
	 1+zkbEa+RcwKA7DmLlb7M9KONKvZEvo/y+jOkKiz/nuwiDYZ1HaT9d0myjYpPHSzZ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uKS087u+;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26C0606A322
	for <linux-hardening@vger.kernel.org>; Mon,  7 Dec 2026 03:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26C0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uKS087u+
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67da3aca3b8so1372885d50.1
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 19:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612958; x=1797217758; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SWFanKVJTZ7hYsOdXfH7B6QrrEYivGEmTNAj2JHIwc4=;
        b=uKS087u+McSLLWKjHIeZ1ui6cMVM22m7U5gWH6OytyRjItTO5nC6YFiBV1Gpr6DwD+
         fwbTJcabiFA2p7vR24r/w8P+KKrxuPZizsVvBtD9z51O346rv2mIk2ArgOhsGPezQWax
         G7ZSl7ws7dvkdu/KuOECpQgIyMnhcJYD7BSd4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612958; x=1797217758;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SWFanKVJTZ7hYsOdXfH7B6QrrEYivGEmTNAj2JHIwc4=;
        b=fqn1nexCC4pjux4MqvqDsMZ6HRH9uEEZ8r7iVVxLGBQ/2uCXU50Fav96Ed9Q31a0r8
         GwDRI+bK9c2q2Pc4H9PpsI6Q/XK4pva4moBlqq5Cn00F0R98qGrNtARMy3N7XE//pkb2
         pqUwm67++81aRm4piMPIhObeSwDIJ8NsFEETHfbX4Uo/NaNSP4cBNBAHLVCvZ7M6AfGn
         SZppZ2wMDDnKWNpGLfHH8jW7GqbKoNg3hV4/Js4Sh+uzpuiYCFORAxRNxEe6dFeze29K
         b2bScGrSNzmDc1b3tlqkRmBkuG7hB4vmMKy9i/Bt8ST3iL9XbVMpOuqFqZOV4D5WClVp
         GAYg==
X-Forwarded-Encrypted: i=1; AL+hErH4M5ZM7KNLTAwdiCZOTjh3aBPAP8HYQrwXS/SFyDnp0ghbmGYNsR2XaeuWvv8w3ravOjggDkPPiADXvF2Gxv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjbjfv+g+N3ApU4iW80YSqC3XSaXX+6o6hBD/WzNsI1AU/edg9
	r346e4KpMB/E0SKDQ+5hStKQldHnnjS1v8ACBXIIO32he0ajzmvz1qoGx/ZPKig/gF0=
X-Gm-Gg: AZFdTZc/9GiEwfCeTz75koWj/N8elj+H/FHTPMlsW1wv7B5QzDChF+8YHJcGxGYhvZM
	8ElOdQs+Zm8Gjhd26kcCpVAMsMtk/lpxpYDsdMy5fynrCwuiD3MNLcLt51DsvR9B9A0nTx2YoNU
	VDH8DBqdceGNqRSONTAZ+xb+rku1sONCoNSt+xwVSEk44OGH48/7fVlxYXHvQaM/pjlGa9XAiaU
	mYm7b0PgWVDMr7qHPcBVE1gcPApDXKCcqnpLI8KwLhbp8gYVPlmhUNj3wNfeWHT4CpLIcIhPPPQ
	UAQsTUcm9dBSG+2leVhDRNUJiCJ6lNXyITWxJHswhGyRyikj3PtNz3U9ZNHchQ/KTwBxDngN6ib
	Skvl+AxrZUoMBPwcSWk2uCF/PD733jh9VpJIeH3x+uKizYsrNiHb2gw6Bv0d732W3CsjOp6G8dv
	nVvNMnWwpQ7FQOKCQ8uxwpsqAWe83jeMtrJZhRhr2G4ZYLiJlfi65mC4hHr9ch/ovay/4DrtnAw
	mFp7yAg31/icFE2BR8RGsg644ZuuAuKmQimaPF2eewSx8sAxPS/5DcII3T6Y4khzCGEBi0BeTKM
	DRcMv57HBYh2WLf9fInD3YLfMNFvB0BBoTJ32Dk6VGnvbzCYmNeC0v7jp3E2dVHyYJ12Y9BBiRQ
	q/4Kpcpzs9/eaCD4N7ht49Pcf+WTYM2JazsIOsx+0Js9hHEfOy+5r7SJYMnigIuhbjGQ3h6maoi
	knbVGBphLb/w+VUCbJiDzlSPxcMWkQdOi50gSwlCQasL4sX8J82Ra3YNZBaRhUmarQN3BMtmy5k
	1b0EbxHgA9STAyRPFx70h9MRnmv/fjCNhin8RKmM2EP
X-Received: by 2002:a05:690e:4148:b0:67d:9bce:53b6 with SMTP id 956f58d0204a3-67f72495280mr4484983d50.68.1796612957970;
        Sun, 06 Dec 2026 19:09:17 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0378dsm4253301d50.9.2026.12.06.19.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:16 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:13 -0800
Message-ID: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 0/6] mm/slab: Support selecting slab hardening features at
	boot
To: Vlastimil Babka <vbabka@kernel.org>,
    Harry Yoo <harry@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
    Christoph Lameter <cl@gentwo.org>,
    David Rientjes <rientjes@google.com>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Kees Cook <kees@kernel.org>,
    Marco Elver <elver@google.com>,
    GONG Ruiqi <gongruiqi@huaweicloud.com>,
    Jonathan Corbet <corbet@lwn.net>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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

Slab hardening settings are currently all build time choices. This means
that, unfortunately, hosts with different requirements end up needing
separate kernel images. At Meta, for example, some hosts are built with
these options and the rest of the fleet isn't, and that's one of the
things that keeps those kernels apart.

This series does two things:

- SLAB_FREELIST_HARDENED and SLAB_FREELIST_RANDOM are cheap enough with
  sheaves that it makes more sense to just enable them by default than
  to make them switchable. With both on, system level benchmarks didn't
  change measurably, only slowpath heavy microbenchmarks did [1].

- SLAB_BUCKETS and KMALLOC_PARTITION_CACHES cost memory (Harry measured
  about 1 MiB and 18 MiB respectively after boot on a 64 CPU VM [2]), so
  they can now be selected at boot with slab_hardening=. It takes "on",
  "off", and [no]buckets and [no]partition as a comma separated list.
  The buckets code is now always built and CONFIG_SLAB_BUCKETS only sets
  the default. The partitions are on by default when they're built in.

This is based on slab/for-next with Vlastimil's kmem_buckets entry point
rework [3] applied, which 3/6 needs in order to always build the buckets
code.

v4:

- Rebase onto slab/for-next, where slab_tiny changes the Kconfig entries
  that 1/6 and 2/6 touch, and onto the kmem_buckets entry point rework
  [3].
- Leave SLAB_FREELIST_HARDENED and SLAB_FREELIST_RANDOM off by default
  with SLUB_TINY, now that it no longer rules them out. slab_tiny=1
  doesn't change what slab_hardening= selects, so a system booted with
  it can pass slab_hardening=off as well to leave out the buckets and
  partitions.
- Replace slab_buckets= and kmalloc_partition= with a single
  slab_hardening=, which takes "on" and "off" for everything it
  controls, and [no]buckets and [no]partition for each feature (Harry,
  Marco).
- Always build the buckets code and have CONFIG_SLAB_BUCKETS only set
  the default, so that kernels built without it can still enable the
  buckets at boot (Vlastimil, Harry). kmem_buckets_create() now returns
  NULL instead of ZERO_SIZE_PTR on those kernels when the buckets are
  off.
- Fix a clang -Wtautological-overlap-compare warning in
  new_kmalloc_cache() when KMALLOC_PARTITION_CACHES isn't built in
  (kernel test robot).

v3:

- Rebase onto slab/for-next.
- Always build the slab_buckets and kmalloc_partition tests and skip them
  at runtime when the option isn't built in, instead of leaving them out
  with #ifdef (Kees).
- Declare slab_buckets_enabled and kmalloc_partition_enabled in
  mm/slab.h without any #if (Kees).
- Drop the remaining #ifdefs around slab_buckets= and
  kmalloc_partition=. Both are now always registered and ignored when
  the option isn't built in (Kees).
- Keep both flags as plain __ro_after_init bools rather than static
  keys, since they're only read when caches are created and not on the
  allocation path.

v2:

- Make SLAB_FREELIST_HARDENED and SLAB_FREELIST_RANDOM default y instead
  of adding boot parameters for them (Vlastimil).
- Skip the memdup_user() part of the slab_buckets test on !MMU
  (Sashiko).
- Keep slab_buckets= and kmalloc_partition= separate for now. We can
  discuss whether to merge them into slab_hardening= or similar, as
  Harry suggested.

v3: https://lore.kernel.org/r/cover.1794506262.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1793253633.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793086056.git.chris@chrisdown.name

[1]: https://lore.kernel.org/r/auITixAJMfLtfa7i@chrisdown.name
[2]: https://lore.kernel.org/r/179312451613.474906.1475329637924619088@kernel.org
[3]: https://lore.kernel.org/r/20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org

This goes on top of this, which no tree has yet:

  kmem_buckets entry point rework
  https://lore.kernel.org/r/20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org

Chris Down (6):
  mm/slab: Enable SLAB_FREELIST_HARDENED by default
  mm/slab: Enable SLAB_FREELIST_RANDOM by default
  mm/slab: Support selecting SLAB_BUCKETS at boot
  slub_kunit: Add a test for selecting SLAB_BUCKETS at boot
  mm/slab: Support disabling KMALLOC_PARTITION_CACHES at boot
  slub_kunit: Add a test for disabling KMALLOC_PARTITION_CACHES at boot

 .../admin-guide/kernel-parameters.txt         | 22 +++++
 lib/tests/slub_kunit.c                        | 82 +++++++++++++++++++
 mm/Kconfig                                    | 14 +++-
 mm/slab.h                                     |  3 +
 mm/slab_common.c                              | 77 +++++++++++++----
 mm/slub.c                                     |  9 --
 6 files changed, 181 insertions(+), 26 deletions(-)


base-commit: f09f31fe9feee64cc91be9a7641048e9d6f6c11d
prerequisite-patch-id: 9814da555d4fb13364b8d2831445b48bee808788
prerequisite-patch-id: 55dcf516d0b06420486cfbeafdf6665a7a8130de
prerequisite-patch-id: 0e1c68e23e27136e01518284593dbe9deacf3cad
-- 
2.56.1

