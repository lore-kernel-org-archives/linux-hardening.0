Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609250;
	b=197Ls5LU8QBrWGJrjxSMHhlv+TUj3IpYZGMgatsU0dxVbCYiQzmJmOrr/ES8uVSdk0Qt
	 nhQ784xduPHHQQtFHxQSbnXTys0MCWnJoLGd6rv5DQY9/unJJ8WIZ20/5jKY7N5/GBZsm
	 KxTBcQ/eNk3AG08ZGwGuY5fGCTvoFMSrUcgcrq0SlY8MTC8ZmLBmnO52dUlkS/Czq4dXA
	 6IpnupCxJgOKl2upB6LBr9y+Y9yLuFBCagF9zDq3cs0RrIoJ/mLpQ+CzdIUgoMlcMuCRx
	 4LM6JHw+Tbw9M7NNlit5D2/6UgTnGeeUmHIjEANu/smjcnZv6vc57JQ90WU8Ghnl5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
	b=dpJYZVTe907hR2xYx7zyeFbb2hg3llXfcirtHtNBqEP4jtImtNfAXpLYPClrw2ealNVj
	 SEvib6+AF3MbpPIEwocZHOWD5EqpwhJxoLIFjgYI5o2u2YHsgTOxPevKBozXAzRGr9VoK
	 i16pJT5QeT/yTa3e3f9Siw8fzodWHli+kXZlb4P9xshTRRCKi8UULwzIBxt7FWuDrgZZQ
	 Mw+tle4ItOtRgzK9CI/ok2Sb6XOUIFhz3SFVdMU27HM2DAEL2I8wtZDMjo8VFU6BXFScV
	 YEtBakDu7AY5p2estUKOaep/fIS3hzS9TJ55HPK9rjMS9jy0R8U8CYPgybIWZ8Y6n8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=a+9fpAz8;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8E9606A32F
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 15:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8E9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=a+9fpAz8
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-6b1afdf5196so896088eaf.2
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 07:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797609248; x=1798214048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
        b=a+9fpAz89DCWieWGnyqgK9M4cKLeTiRLJHP5IKvrtpZpitw9QuAeVTq1UYMaWDKW/u
         iLKYdyFOygtleaArcDnTPiJe3ebpEMf0wJFhF0FJ2u0iqIa+XKbk2xJkFmJmOQlpBO3E
         B+NRPubGuZXSRke+WelLHAZNG5ienFv7g7ixt9OxJRNQWKqQI5dIYqZaOzeZmecErj88
         GkDj3QAG0jm6uHfJC4wAQEwlhPjByIznxJkRBxDgOqwQrU3Uovp23HcwF0aIz0jLW01u
         uNorDGtI/7ua5bka2a1iWrggTn41/s6Uw4zsobqUYtirGCC7t0o1FbaBVude54ORTogf
         rHgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609248; x=1798214048;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
        b=Ee2omxrAqaVAxNyxPhFED+fiMaDo3hseUXDZQp5I3PV4iMK+P7YeDAlXCxPIjrufYL
         ha0aziyXBjTm9H5+3ls5mniDGid0x9UlkyBZKID6I0k+syRIvMmss5UkcxnEw9KBEjp3
         N605n5We2QegKfOrYBhihMJAvCj3wQo7V5dj0aTXnwx15q+xUyIbmr3wVICMrj8n2gHh
         nPE+U/lsAIpy6TtvqrwJt/Pg3rUA8suyb8Cuu/1Fei66+GLm8fl7mim9//xQSRSxjiMe
         7urFByzWJjy6QHwA56NLp8tcCXtPwqPY2OVVytjIrAN0hmAwn1P9Sfb/8OT6MB/8XllI
         97Zg==
X-Forwarded-Encrypted: i=1; AL+hErEmOfBb3a8nCjO0fYrmZNLOgZDwyW3miinY+fR3MPV2EEazGYYwC8Mmdt13d60Lc4hMHRNB90RtFrttw4DoKIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1gUJ7ANTnljrbhz3+3orn6cBnvsexVbrhYkdbNw2tU1lSuZ1L
	pjJ4L5aPBVNFSvY4aQLITz1X7BErVTSJDoDfjFBog6/MMLST8umfN5iaL461raNUObk=
X-Gm-Gg: AZFdTZcl8jHq2oLp15UBtqopjugYEDsCleYH4A+Nb15N7WNviYLQPfBTVyGro4Rrc/5
	L7zO9o0ktnDrRGtWdALJyHCWq5JzMV5/SqmUCM9nB48EjKfoz1OE34kInfjhFpJ+YhBmpxlMp9O
	wBQ1D89NlGSoCuF5wtjS/+flAgKoOcN7jp99aUMAjWRb20A+OfCbwU5DrDb2c0usMNHUwkgqKix
	MHlBvNM4mqxl6rrOhxl249BC6v72blqBJYXYtZAtDf/dYMWhu+40YeDAxJR0IvUPb43+Zn6Etxp
	DUc+yDSDt1A2SiN4PGrRYCa2AOyA+McBo/FTvqiozfgUKmKIjPd9FMk7rH83kIB/zy1Cl/1NdzX
	XO5BcbQamonsryb3GPNrjMi6FO9UrH+sp7kGuKVp/tK8YPlFat8WDydQQ1ISylK+X/YAhUxZa7Z
	QvzPALbJawmnNL5DE3y7IqnKSs4oCZEPPkNgiBh1ZS4NV2Ge6w+f4Y4nzz1zSQcZZGtzK5DR7Fh
	7ecItfXAxAd9LorrvlpvSP16jUOkWaHOeFHSq4FFX4sPW9o/QEl1mjDMRqY2uVEmXOjCusrRXQy
	my/MOifuGJEqI4KAC4acOWS7GxByyJh0Y4l9JonJdWQF7LbhGgG+IRQsbA3kNiYvMYh78E3aDs0
	quRdVjNG6JD8nCrmw3Bn8Bm1r99ByE5+v3HYR83vEBGVekOuu0SMBXFN0YRKly6oWpn75
X-Received: by 2002:a4a:ee04:0:b0:71d:a6cf:9da8 with SMTP id 006d021491bc7-725d510631amr4030217eaf.36.1797609248331;
        Fri, 18 Dec 2026 07:54:08 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2f2e70sm10802622eaf.12.2026.12.18.07.54.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:54:07 -0800 (PST)
Message-ID: <f5585ab8-0ef4-45da-938d-d8775246b0fe@kernel.dk>
Date: Fri, 18 Dec 2026 08:54:05 -0700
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
Subject: Re: [PATCH v12 00/11] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>,
 Ben Boeckel <mathstuf@gmail.com>, Martin Belanger <martin.nvme.dev@gmail.com>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Will you stop respinning ours after spamming with a v11?

-- 
Jens Axboe
