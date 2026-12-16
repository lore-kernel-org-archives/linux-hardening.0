Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432579;
	b=E8uBUX2coNmzEEepe+H0BgITKLS83z7yNt3TdyKCgh/HpOKaGygG017h1RzHNEXVvqUw
	 2zNBJLVZ+lmntiFjhqKztFP6oDoHy+BRykpd3poTKA9LVFhAvPiLuxMkIMM34KUgNLEhQ
	 XbHYy3k6AnQzagPAU7LHwVS7BdareuyNzsaA6I2qHSgp0X+16q3d9GOhHfIPkFiHceUcv
	 kgG29WVom7WeWkq6wgHgHub66vLg7tphYQF7CRA4BTW/hHCqrubNKWkmZDS8nfeKCKFFR
	 RMGJ1q2E5gaao5P+XRa0+h523yWuVerg68/Z5NlZRFlplL89tMcUhcI6DExKF0wmyIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
	b=EOUZhSOZgoJy5AXCjBbpRQbUmJUs1Vg+kU4lphCgbfi1TiBvK5Qop8Xp+ngCrS9Q947H
	 Rht7PuxwX4/N0+FlphV1QCjv7Kj9WaR3cIitvi477xQBebMgZTxNxApqsu4ZQImvIHBDX
	 ++RR+amFqTFHwIWbtJb36s8yMJ6M57NHQ9HnSM7Xfg6El57BoISynwC1lzmuNqShnuL8K
	 4q2o2d7fOqYVi5bVr5ploOF05LlbFZZMGDtbrOWzlskJJlv6zTPBYkzzKQeR3b3YyYT/k
	 L8HmS+0yjOaCbS9bbO5DsL/NbuMsHbixb81o5kLul8b9+I4VV+KQ7mjrvinSDh3i7Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/62NxDX";
	arc=none smtp.remote-ip=74.125.230.201
Received: from mail-qk2-f9.google.com (mail-qk2-f9.google.com [74.125.230.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF27606A321
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 14:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF27606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/62NxDX
Received: by mail-qk2-f9.google.com with SMTP id d75a77b69052e-55e72101468so11792511cf.0
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 06:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432577; x=1798037377; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
        b=d/62NxDXsGAS2ihgpwkJsd19RLVGGHHsEAl02XyNXv53pRwbGWNW34nZJnQPkWE4UT
         kTFw1J1yhlAeJ5384fi9TpVueCtyZWozPgKM5yleCggpgGYg9z/ImpstrIZYDTCF3WkF
         rpjKf9snAxAdj/T5B8VCB2G/6oo57DRZckpvKn+LxFxTlA/cHF/zhyepgUSll1aEbWsq
         CLHBKOTvSieV5r3sy6q2gFt0JDd6/TgkvA6s38lApday2WQjXOk1SinyGaPK5230/AaN
         576itnmNxQtYhogBT/ktF1vVlfpPGrX1yB4NBrn84QxPASLuaWMvcvGvcfORBigSsePu
         pIwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432577; x=1798037377;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
        b=Lx+LNazNOF29ltU1o+KBdBiChbylAOJRK93mnt7JnLF7NXgEhjjbJjSaehUS9HDhjF
         NVocHWLcpy7oe0K6YkjAlkCUBPJS3k9+L5U1VkeKHdA54WkqiitBRGs4hASMkiZpI3Yq
         QZkSuaN7tCEiT/XJeN8lb5FLh+8sfj6ib6PnQOEbRBw2pKzWABcYcKc0UvVMvCU8q1qu
         bH540Ypc9hQAnpFilvbHK73jNCdEpNbskB4zw1ra/m3jdef2SCAq+AnWzDB4SK479Uvr
         iVirrva3s4cnQDEjYuBM06BU+d9NQQ1MRV6OGFfaT/+XAIU+CynolGsXp998zjH6IbYu
         hD3w==
X-Forwarded-Encrypted: i=1; AL+hErFqeoi5iNj10RLCSl1AO3HFW4qAFoCMx4/pG1dAsDeJc2ntxHYtbqDD4NNuQETfyACRk6qsBl6hHM7IIO4F+Wc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi56Yox52hHJ50rB5LC7SymruLzNwIFjbDzp68kxrA4FbfruKx
	2d6UiXGszJyYqUg0IxFC3eFjdDz3D8UAIiN4xiP9+YH4C2co/+70RAMa4BUellhFV+o=
X-Gm-Gg: AZFdTZexzVLXUSrOAmHZySod2F5kSp62e62oz8gTiN8/S1wKVi0St38gp6OACkFJrwy
	NHLhLrOHCfErIaEtRiUr+0ZJ+AND6hJGtYYjCs/Odlquwhs6wkJfYkuVtiPnWOF5iGKa1mf13Z3
	f8nOiN9mwnMIPUmSCLKM/ZjGP/OFzYlSqlbsBN7nvxplFitwdElmq6DiO/r23Kc6sUL0S6iHBG8
	nuE4andvGo33nrO2CzBuor/UNGOZoVrp9TnpHOt3N0pWlt1QK/+aUUrPYr29GhvG4wgyBJKfKEk
	ocImTSkMYnpRCqFnTA+JVwVSHs+LDLZuTh/klT8ZZsY49qDSKqtFNmEugN4r7e3SyyN8uB3hwlQ
	kZkyvPh/e6EH+O4WgIYoWo7HqbPodvt3JqpFFQ821hIYMS9DASJaDC2Tk+MRJ1s55znI7zx1NUV
	/ieiky6sxRclWQw6hfgBlEZScDhSQhsJ4UgQhg2viKJQuQnphYAF4JvfzlpAGAqFtb9r+b9X+nb
	A+RpLoKm0HHVDVpSYjEpbQapLSuWNiDhaX/veuoteDUih06SHodx9G2qSq8gq+vX/scL9hMo1Lp
	VQ9n2O29iMrqPWl6/3cwesCOOFAL8WhJWX5PfjAo2A0QeUC7wufQVG/Vyw==
X-Received: by 2002:a05:622a:4d8a:b0:532:caba:3ade with SMTP id d75a77b69052e-5603dc94a7dmr54118761cf.28.1797432577022;
        Wed, 16 Dec 2026 06:49:37 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08703asm20550361cf.5.2026.12.16.06.49.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:49:36 -0800 (PST)
Message-ID: <88fbfe02-9089-4bc4-a811-cb62c9cdcbc4@gmail.com>
Date: Wed, 16 Dec 2026 09:49:35 -0500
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
Subject: Re: [PATCH v9 01/11] nvme-auth: modify nvme_auth_transform_key() to
 return status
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
 <20261216-dhchap-keyring-v4-v9-1-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-1-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> In preparation for converting the DH-HMAC-CHAP code to use the
> kernel keyring modify nvme_auth_transform_key() to return a status
> and provide the transformed data as argument on the command line as
> raw data.

Nit: this is a function argument, not the command line.

Otherwise looks good.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
