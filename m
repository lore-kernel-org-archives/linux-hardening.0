Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432699;
	b=kVec//vfJvuN8C336e9DqsW1/JWmV0yHO5M29JNrEp5qaNU7gXhLAvXhXKTHb7H3B48d
	 9LkixxfcCce3281317D9K5URkrU8/lVO5bGyvqg7oRfDkCLApm7kV7eiMmmL72qLhhJ1Z
	 W2jDrlXVNRT6ZpU2OmCX8D4YXRnG50Vb3OYkkHRA4e8vIEunbtslyo7YiM/Y1Z12JlXGO
	 GHhaW8Ez54wl8HD5cHVry2/lxRfRkiEe+E9gPFdZ+89K54bNiajhLFMZnLDyyU2pvoKNA
	 G23tOme4D29miqpcH9s6OCTHpx8bPRauZy7m9ctTfbFrNWtz0js4G35A3bv5g1ueCxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
	b=K6VTs5b+bIM0azIrPibUbmvXNWNxsVfzaH7X1XdHEmc4yA2J1KsTCEv1aDjDWqoaDOjD
	 e2KQoH1j+HqstEJliRhMWWxS3wPOXsYHROeAEb49W7dLInsqOd1J9uwaFPjT8W6N3nPXE
	 rH+J2ewbyux1ZxM2JKF1Ye/O/O2qS+o5TturrdvcfbljgMqfNcJFscZ9EsK+7nF80t4Sm
	 v/mp3SosbcOwpuwt1bRvw6ck3xPbOUvh9VlhCqRsoFTAsfJYDUoh2eVyxW41W/+mkZdjd
	 xn4kUmBIzznLQFMZctx0OujkDlEv8u8yU+dFHHCBXLRw34FX2wIif5aCLbrx3o0p07w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tUxFN/KL";
	arc=none smtp.remote-ip=74.125.230.202
Received: from mail-qk2-f10.google.com (mail-qk2-f10.google.com [74.125.230.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975D8606A32C
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 14:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975D8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUxFN/KL
Received: by mail-qk2-f10.google.com with SMTP id af79cd13be357-94ce68795edso84961185a.1
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 06:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432697; x=1798037497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
        b=tUxFN/KLJ4wUzyEEgmEahf/8VJysWVLY97G6KUCu5hwNwifQ9cU3ab+hM8Qk0wdkg2
         XeTD8YSn5pwgj/8IgwuxsrVje6saQqabdfLC+Q3NceT68CdtuqgFMMEdHeyoZFAwqJhK
         QzxIPh4pDg/2g+4gMBEAZNgrGKMZ4+v1MLH9+GLZM0aKDWQ9F8vQ72nnYxcMW/apj6CY
         ZPC8hygXokZkV52sw6tx4dMmqx8x9qe+wo1NQvC3j36c9ONCMzv6CXlp/cNjfpH966Gc
         9iBT4mJkOVFfPUsDRyKFZmtwRdhIo2ELUqMaCsOOPa1sS8CvoGd8tmKagzRDbKB1UkXj
         mwEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432697; x=1798037497;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
        b=SXXoKlyKURuA2En1Qs4+Ar8EZ2EOYpVYJkvVtZWt5FXlFCz/ZGxV7hxibrXBJTd9L0
         uWqEg46hPgX27q1gp26J8ur7Thy5gwyD1SkIhmM6gY5fBOvHBTN2zOWVKEzWL68ZOqYY
         bJlIKwqzo7fHjhmWx/v7Rxzi9EdWlJkExVK/4ap+y5pRp5JfOjtQvoSLfmHT7no+il9v
         /CUstfdHRo43FUR8n1tnXMpnTJWom1odny059BhUFODiN2d/FN0jNlMiqwvFkoIEOcZG
         k+M4O1g/tA/TgAnuHY5zjWCwIRG4mA+zHgYOZj50sre/7CQANrvcepp5svJ6inXDZSQ7
         gcAw==
X-Forwarded-Encrypted: i=1; AL+hErF4rrn6hZ9VCHf2IGaZvplHZ7qGv4rOoKjir2Ec/qqCQd5PiJjSX8qUsKYyrHhg3D9RgFkYzzUuUYevAbR4PMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1GHDf3xIOzzxD/PNKJAhAb8+zi95xQ40440yPxgXBdXFS9om5
	88Uufh778k4SAxpTT82o7f//IC7ScIQ5w44aHZ57UNrggHGvRcCzCwK5
X-Gm-Gg: AZFdTZdfNB61Wv8oVbiMtzvwQqk+r7+NLBOzg8FwJMyyL/EvCsnYm/MOa65FyU2aw8+
	fPMuKw/Hs/BGSm1LN6TLcH2DdkNxEKFv7FgZDFemhMbqvK7f+sIEZtJaobm9c7v9necVKJb3Xxq
	awaAnuMf0jycyPmWhFaO38+Ct67cdo3fY8Fe2c3FKMvWiZq0V2uzH3BLpj11JOha4xaq1VTfEUK
	JCfKAcfe3GTWX7hIAYGHWyKmusNKMLYhVqhf61vrohWyFvvQsqe3LurUdSdqfYkMoHcLYXobPB/
	qaAciNipTAgZ1wSjAIotSGF/K2v5/J0zpVJDLBjFT6mSFHzze13bgAZu7+vC22t3KpsvWfzUZKC
	i7UMpwVjlO92FuNfkSTFnN59Zv4lnXHbRqhQVxigxY/gn7iwyZ7eIv6UKdTMTIJgPrDVewzPQp0
	xQpOdk5ceLA9VcwfO5uRiQ2ZT2kF2E2JUpVLbGkTOMVa8tHLAufg5nJZ9/xmPvWz7nefdMObHjg
	QSfFcLQ+HOdx5YPx45kGG0MedOKS7Hu89d2q14FuTtqgSdeG3QWLuDgVblFgg5wctCbyx4FHVtS
	V5a3gZ4/s2htaVcnsS2R6ZajthJMmGQ62cHKPk8DEyxgx/Ypnfiu/7eUBO6gfNcqY8xzmaJtOMf
	nQK0=
X-Received: by 2002:a05:620a:28c7:b0:94c:96cb:96e1 with SMTP id af79cd13be357-94d45a26bb2mr526565585a.10.1797432697459;
        Wed, 16 Dec 2026 06:51:37 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e64f985sm195324785a.22.2026.12.16.06.51.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:51:36 -0800 (PST)
Message-ID: <828e1a80-ef34-4575-9649-8527101c683f@gmail.com>
Date: Wed, 16 Dec 2026 09:51:35 -0500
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
Subject: Re: [PATCH v9 04/11] Documentation/security/keys: fixup function name
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> The function is called 'key_validate()', not 'validate_key()'.

Looks good.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
