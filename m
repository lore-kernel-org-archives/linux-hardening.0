Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639056;
	b=RXUUGnKrUFhcrUfO+V18V0bFXfh8wMDWKrE7Hchfke5uUPaMYQYx5Od4d1XE7qtZzLLN
	 eXFzRbgFUkC8++N8978yXDa75M4sE3ZaqHXbLLftB9xLkwZ+OiC7vt7/aQrgmngdW5eKF
	 ILPx5ll6ZJ7ZighTirZqcx05YN+D3PvT68uzFj9/H+MEoCqcm9OUbic9RfBYd7TF0FaVv
	 NA1OEL1tNT3zZy8PLLWeAbRbZcEaaLi42SPGRBd6S0LQzORysk47PKZJbKhaS7jTzXkhS
	 ZE+zjgrgr4hmk+iq04SHLiepZLKuVSD2TcdJDFfKpW4KUDiLgYHaftshygk+HtVK3Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NRrXbXlVuhizb8J17Gn40CYkt0gWPQVZMcK/F5ROGNs=;
	b=LHlm4LMjO76KTYPwzbJlfeA4RlA9hTsMX51wyorIEtGvuZftN9iEfj80OdgHtR5KIE9o
	 IFFweg6T72FRvZrljzE2+kslFcS5vd0JrUwnMKZvumAcfExFDoLo+oobiWV71JFaG3XX6
	 hoQOnOw6GWx95fzlBbQwbOxWkhMXRnBBIqQKvGd072XM1HPpxckMGyBIYqxtLLM8IuwvC
	 TMNOJ2u1Jlrb5j7XUuinfMMxmthKnGUXWL0r2WlOt6ZTNFYjxjfLN0DgJklbBhwZTxsrj
	 Sajar4IhAQhyndHoCaPcD2hErc7THaiSr09/7VCc2myVJMF/0vJ7OZ0ksqLVvVk60Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtWrR4jP;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C31F606A321
	for <linux-hardening@vger.kernel.org>; Mon,  7 Dec 2026 10:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C31F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtWrR4jP
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so2662706f8f.0
        for <linux-hardening@vger.kernel.org>; Mon, 07 Dec 2026 02:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639055; x=1797243855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRrXbXlVuhizb8J17Gn40CYkt0gWPQVZMcK/F5ROGNs=;
        b=WtWrR4jPp3g/nu1pmpSqjcxiudi7HN9xCWVo2IT/bMDCoYsTuSNsIb3YAogrofvDPE
         Hvab1PJceqihd4gbE1oUp4rnxsk3k/L+5gISlIpya6okMjk9eIkcQYmQN7PmNLNOIdS2
         io1QB8SswwLDKK/80O1UGnK3dLk1ar3AxFa5/YsrZ7oUcRb2Kg1bAcnUsJi87gX1gA0c
         gS/CDcitbMZyhZYh2wFzofN4+feBP5URGouKANstp+YMTRfep/rHehiP0gjm/RQpHDM6
         v7aVg7a0ZW9T0dXHyndRGHI4/kKc8bgMCFuCmyCrCQVCVJrLi1hQHpcfjK72npd10plM
         ocMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639055; x=1797243855;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRrXbXlVuhizb8J17Gn40CYkt0gWPQVZMcK/F5ROGNs=;
        b=LSs4qdcBTRe1eFNIQraXbvTppFningIDYSn8lZdYypU7kpQyOFTUDEP6iw8TlJnWuj
         nUH8wKiT7jaMRa74c+4/Ppr2vWQ9z38UthI9kdCQBV1OPR6k8NXkRG7hkmW3E2srNMJ7
         FSa5JpUfTn3HjzQvcb0XsJxAZefT+w/C5rUhaKMw1vhGqM3dMcHQJstJWqwsfJ07LGFG
         TzemkCETOw+ptnk4H2aoke2E0h7zG8Rp4YPFwbrYD0pyYtjN+eH7M47AO5JphkhJwhd/
         ii+1ZnIZ5rWzX7eVvL+J+0cCVFVeG1gKuFBHucM26gzx27i1SceDOLG7N1wOQKV+ikV6
         PJqQ==
X-Forwarded-Encrypted: i=1; AL+hErFXWwSace2wllyN0WedxDmzvt/2jLjUytvHTsfjBLmlDCWbKS5Sm4d/we9iHDB+DjC6iNM4p5tVzscthaS8xQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc7Qeuz4XD57GoaDY5lUbKCiIO8UvBSJyehRPOL+PNaFpksYwt
	uHBHGLPlLe/SCJGnGYlqknOY8w9cM9apb5QoWn8dUfyFbmhNBmGo+dBd
X-Gm-Gg: AZFdTZeBUA31qGeafZqYBgWg3I140/Sh6O/dbSC1YGSVVPPZDXbWBnS3VghfTD0L37Z
	Jc2M1+Elf60qKXaRE8j7BylYGwe1FAFjKxBsnDpJa0cvXTmf0n1RGqXRx5gzrLwHBs303rU2yqJ
	Q8JhegG9iLJ2qTkcR46jBX8b0D0urKSdCWeqJJRw8dnK6o0GEQRM9p6bGBrsszo2qYr7qfw0kTH
	/hwXrC/htipedk3d4xYCgPs4lXKJhJB6kAJtgj/tJUu3cS75734ec0OlrojJppu9HOUEkzJltGM
	qB5ByaWTUjrQk/OMiEGHUwhmfIYu7oYEA2Q9JZe3sztzLNWeA7UqFP5J8QbF9Eve7tLCfm4m+Hr
	dnZeoD2oxR+0dIN6N12AiTS67LXZ1Vl9QJsnFL/B5sJmrcU6HlxotmrpVAQx4/myzRF3UC5aZTN
	jHATkvlqyEZg8ajHz3KEydfkPtd6xS+ou7zMmQiM9uhmBwlSsrmT03hrdn+i6fKHYiM/4GRqfba
	09zOPEidTSHFmTHJNhp7GWurx+RFfZz+9svYP7ojVRLZaEgsmOS3ZIW9i7oS0JDxA29Tpu4yq8B
	VMCvpS2ARVeqsbf/YGQBx3isltXlLCssyd7MVNN6JbSW/hQdyvtC6EE=
X-Received: by 2002:adf:ea86:0:b0:48d:f996:1814 with SMTP id ffacd0b85a97d-4d1ec81dedfmr17126334f8f.57.1796639054672;
        Mon, 07 Dec 2026 02:24:14 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm22799093f8f.15.2026.12.07.02.24.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:24:14 -0800 (PST)
Message-ID: <b971353e-396f-4d62-940c-3ecb13f66675@gmail.com>
Date: Mon, 7 Dec 2026 11:24:12 +0100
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
Subject: Re: [PATCH v4 5/6] mm/slab: Support disabling
 KMALLOC_PARTITION_CACHES at boot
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
 <52dee5b5e00d5f469729485690e981800184b5ce.1796415960.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <52dee5b5e00d5f469729485690e981800184b5ce.1796415960.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 4:09 AM, Chris Down wrote:
> KMALLOC_PARTITION_CACHES creates several copies of each normal kmalloc
> cache and spreads allocations across them. That costs a fair bit of
> memory: Harry measured about 18 MiB more slab memory after boot on a 64
> CPU, 64 GiB VM, mostly from under-used slabs [1]. It can only be chosen
> at build time.
> 
> Add partition and nopartition options to slab_hardening=. Partitioning
> is still enabled by default on kernels built with
> CONFIG_KMALLOC_PARTITION_CACHES=y. When it's off, the copies alias the
> normal caches rather than being created.
> 
> Unlike SLAB_BUCKETS, the config option still decides whether the code is
> built, because with it every kmalloc() call passes a token and picks a
> partition from it. Kernels built without it shouldn't have to pay for
> that, so partitioning can only be turned on at boot where it's built in.
> 
> Let's leave kmalloc_type() unchanged since each index simply resolves to
> the same cache when partitioning is off.
> 
> Link: https://lore.kernel.org/r/179312451613.474906.1475329637924619088@kernel.org [1]
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
