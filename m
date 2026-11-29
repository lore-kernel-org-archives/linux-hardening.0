Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929671;
	b=wXSSVkEklbljcKHVmYd3m7HyW1zwl7NRo0PvyREYjwPAN5pG2RmRk/Cly2dZiLhNj6n0
	 YsjgBMg07cEDePXJHRg30J2kEhqVAGk1F0p9Rr8bexS2NIjWhcpKE0yHfinjkXsujr2cv
	 L+5zT7DDaVHAcrWT+0pejOOkADWEf4Cb8AwzAGkzkVbINF9GTC1/VfxXgG/ZzvsAZQ5g3
	 VbI8ZtbkKMbGiSGdQh3FouJLuqdjRU4SZJ2lEgvavCdFOPfsXMaOIcU7cpaMD1UZk1OAy
	 bA+mD9cF2V0uscHZ4CNAneOYHudLJx5qU2eoGEf6EG4YG3mhqh4icXRr2dpJkbJM4sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=nZu8+QY3dIRf0k0EukvrFUJ2f/GtiKLg8W6LKYkcntU=;
	b=M2lXRAhSkAf9f8VOv2uOA6e/TGAPoGcU+iP6vn2HDqwtA6/WJHxnqnjzSXdhccX5ARtS
	 IYdd1CMAkRona1IXoQzDQ2H/vcNO0zMfyMXmG7UyzlOW6VEW+Z0Pm/+ANne+4lz9XVY0s
	 J5RMtsoXRjfQ8lnx/NM9KF/+/yur1kt9hphRsySQItrZbntYeIEW//7FNrMC8DzPsO0cD
	 DptFz3JrwNN4b54tYrlt5BMNANb1Eds5SePnr0SvuJBgaNbahYG+tDZzFkpSGIk3WjgWc
	 rjD8HPZHtd/tylzN2HcaU9KXlVSl8wDu4GlWUL2UQ/Y6Fn48ReGZJ2B+Qj8P5wDAxXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sKSEpmuo;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4386A606A323
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 05:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4386A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sKSEpmuo
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-679a2b5fe87so8450252d50.3
        for <linux-hardening@vger.kernel.org>; Sat, 28 Nov 2026 21:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929670; x=1796534470; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nZu8+QY3dIRf0k0EukvrFUJ2f/GtiKLg8W6LKYkcntU=;
        b=sKSEpmuoSFsWKDtGmE/XcZCkv5yxPVs2BlVr8sYHY6CQHB4NQTId9Fnza0zbwAom5z
         8exhETtUsY8rzRvxANJIDaNVs/qVQEv/s9WbFjveIWWXh/qfacGlImoKCcS+q9jahZnv
         4Z/gTB+VZvmeCzlGl0d5dYS6PL5r7MvYn+zaU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929670; x=1796534470;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nZu8+QY3dIRf0k0EukvrFUJ2f/GtiKLg8W6LKYkcntU=;
        b=GzbupP9gycaoFaFyMQvznQVyd+Z63OoGHx5MJxWH6ORNOcYPMCNey0PwLjBVtUvIzi
         i/IuRJSHs4XGQWlfd+TSfr2q6ALo1vGUBmYIGnf8VBqpn+G05utR3min73fPFaOQEj4b
         VkorhsZW+coKDAUCmvA22Nq2DA6+omAg7YYCpSXyBwwm0xFdlAqjq+qLxf1nuekj6K5k
         sMkkeZUwDimnUCjS4AfJJ6ZHAKqEL5jf6K3s9eaWKSwZM4fZRYTvRKqPEbqlrfkMTZ5k
         GfhuDns4+GYCY4K6az15uDxEFc7ruSdw5lonPLyq94HCkiRjmesGD57Zu/6XnaY2eJ+3
         Gg5g==
X-Forwarded-Encrypted: i=1; AL+hErFddXTvuKPkgLj+mpm0B8mnG32/9jsWZAv68SQ6KqICgVKMeoAQ1Dk7EuAVbgTjuR2ckQ2qEepqG00un4/K48o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bQLhkQ4/wHQX053K1aKWOZzIn/Vxu9HBcfKxJNFAmgKNP19Pz
	oVi0SIdJ0C4YzkkXxj5Gibpxv7k0NDzVWPBG85dh8Toh/8URlhGnK4P/6MN9DScdU3s=
X-Gm-Gg: AZFdTZc4heaaSei9bK62GOOvM+xySoxVgNW4K4dP2DgovHZUQRHGJjnTtd7gPmkUlkD
	Tdg5tfwaLM12gBz+eFMsPrk5xv96Fl8vCcFHORu15uaDERHrcvctYJicK3m12sdF4/URA0W1t3J
	Qr289syZnhA680Fqrn3NcG779KjhDF5GDSHA3CdA/TOGb/u6vofGMVVyqYGq/dejWncC8yeown7
	UoMQLjODzKevoSKGFBp5FTBYUNIzf8f1I94LqvM9sGAq6yUGNye3LCwEAzHIumILYdsgsukUP+0
	DdX7oZmOfsUEYgjtvUTJEph9IrwJscmrq2eiZhvVYfNXOZd+Ni9CcQXClf+Y56AAI+Zy9WrNGbD
	P3xem0EWjXymm7JhBvdrcoYt63mLPyKXfcZmwfG4OoU1v3l8/iI7VAz44f6bZl9/dyaVnYU/vsN
	rSqk6A4oFBiK/Hu4G+m1BpwZBx/uI+WUs2Eo99Ku3mxC/r24FPWO7NR+mL0euPnL8hZNmD4Z67y
	fmj479UW0qKR9fg807+BjR2YlWIvm0tPOMoTK8AkprOAPkCtfqLT9ioNatGfoKhcQyHy+7adiwT
	hFgZqIJghkrdG7zl9ZCcO4AWXAp35YCGO6BFdjCifwMvQYhpIA11+B8pSz4THbTJcl0e6bmNXPS
	3G++4Pd/Sbtb/AQqXw6MbHBBIHKb3p2w8ZH72TxIIOTXPQtpH5kdlze7bsiG7G2dZbeYGkc+LyZ
	J+HpmfnPRljmp3dB/30+Bwacrv4S3LhcNoYvJjhgjkPW5FeSr+eB8mMXsNQ7WLpiR9FgPcn1/XQ
	A3OMW3YYjR9DkvVWwFf19E=
X-Received: by 2002:a05:690e:4503:10b0:67d:a0e0:1c8 with SMTP id 956f58d0204a3-67df4425b61mr7314888d50.40.1795929670176;
        Sat, 28 Nov 2026 21:21:10 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33a1cddsm13609703d50.18.2026.11.28.21.21.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:21:09 -0800 (PST)
Date: Sat, 28 Nov 2026 21:21:06 -0800
From: Chris Down <chris@chrisdown.name>
To: Marco Elver <elver@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
	GONG Ruiqi <gongruiqi@huaweicloud.com>, Jonathan Corbet <corbet@lwn.net>,
	linux-mm@kvack.org, linux-hardening@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 0/6] mm/slab: Support selecting slab hardening features
	at boot
In-Reply-To: <CANpmjNP0cWB_670hYj7p+Dd=do1qEu4XHeW+c7sTv-MXi0UBTg@mail.gmail.com>
References: <cover.1794506262.git.chris@chrisdown.name>
	<CANpmjNP0cWB_670hYj7p+Dd=do1qEu4XHeW+c7sTv-MXi0UBTg@mail.gmail.com>
Message-ID: <awu2Qux1XD5TsFp_@chrisdown.name>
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

Hi Marco,

Marco Elver writes:
>One thing that users may want is an "all off" option, similar to
>mitigations=off, should they wish to get max performance back with a
>single option. So you could consider slab_hardening=off. But at that
>point it may be more consistent to drop slab_buckets= and
>kmalloc_partition= in favor of arguments to slab_hardening=, such as
>slab_hardening=nobuckets,partition. This would mirror mitigations=,
>and should cater to the usecase of slab_hardening=off to get max
>performance with a single option.

That makes sense. In that case, in v4, I will have slab_buckets= and
kmalloc_partition= go away, and slab_hardening= will take "on", "off", and
[no]buckets and [no]partition as a comma separated list.

>But I would not add options such as 'light', 'full'.

Agreed.

Thanks!

Chris
