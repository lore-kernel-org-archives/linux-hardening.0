Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217617;
	b=kXCvTL+pipVSn6pZFYVunAMCdyO6L9nPK2r5BDB1umVgtSGoTHYKO3QzgLRrwxDF0Jfr
	 +vVRVLQMccK9Kohx/zqsej6pG1MFeOwBzlUV7qliRUWmYYN2TuVk1ELNUl9iWLcxa+448
	 OIDVKnW0sNbzsJPQikM6ba9BQ/cLlDxX5EVD/om3BLqFDD8HpKj4gqqMmW0oC2MpMmdu2
	 Dgjw0G6VOPczp1uFyZpCE4Gxxs3y3F3oV69wNnkIvOdMhGCTwo6OBxwSTUUGUczVhDQwY
	 toq00VGm8CmuVhmcfMy+l8RfgPRz5NdK2kM/OBTazYg3IM1SG4RRtoBF/BeW+XoO+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
	b=BAj10gGnQ+HcJrVSqVP7xMr+/heiZ0ETNKwxE1Hu08MayVySucqcub8kYmlKR3+rQDgm
	 1EdnpS+N0AbUWcO46Y+AgB2seqCH/i8xaTStWSiSDugKLBAcQjX2jE8RGvOJHs5P/qFcH
	 OB54GkegkopORMNaYTod+6vfp77NskL19uXt/aCNaoQELXJapLrGTUH7WbxCKWfJvN6Wm
	 0LQbPjiCh1pNv4enSxrcLtFGheyPw86a2cPF1RTAnm7MSy3RTnIpWIf+e6pMWGw6GdjW2
	 m0GkEnLzwnysuIvDEofG2vW27gK1uimPsF+H8Fk6ayHehlFLgd/6yuOC2gFgI+Gfoiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMTwJ7lU;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210CE606A327
	for <linux-hardening@vger.kernel.org>; Wed,  2 Dec 2026 13:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210CE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMTwJ7lU
Received: by mail-yx2-f10.google.com with SMTP id 00721157ae682-8b50788d48eso17499487b3.0
        for <linux-hardening@vger.kernel.org>; Wed, 02 Dec 2026 05:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217616; x=1796822416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
        b=nMTwJ7lUwJPBKx6uTxOwAMU877UEq+tbiLB/OtqXsizkRwbGYcq//wOknUWkPMis31
         ci0237wKhbH+0HiseglH4WpSAuiV3Hhwk3b/r+6iSsRtUOdWua+3IfAAHbUlmY6w8viC
         feGs2/7hw6LNXC/CYnj6PkYS3CrA2y5pWvNV2T9SMEHzOj8W+IkbUytADRyt7fM5wiT/
         DsKDY6FWJEwzcKc7R70xCKSG5W2EKZhUmSxZWatT7oJcVxlrRS5MFyRclL5fj6HqoGOM
         eFBJWlEaLP2ckVbQH5T2z455qJM2eERyo+8MUALXpd+nnto8pMWxpLpAwLodJB+5g8kp
         JnKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217616; x=1796822416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
        b=sEt2/aywdVv1LeH7H15pXSxLZXu7NcaMsVDgWXuYlvA3J/11FRl0o2F4FUTsd4rxYr
         c0V2OH0L9tVba8poxJxQYfN5f5hdQqbX4V7sBnIX5OqozMpUfJSRvpAu/nOiYRlftqha
         1nShbZZGi28FECD+Wtgomj0GXnZ44JDVTbRZgh7oYw8MNRm5RX9jQ8ZVQ9lW3zItMjEz
         GAapRNAq+pSfbDNm+xPSnZjLZW1ofcaLTn2fMtvuI+efQGwdJlCFhQZHtK2kBH9qScBY
         TAvGfgGLcRsCb/sIvRTfoF8Gq5He5wJ85deL/h1ndrAJvi/+EZEqTogVw61ljLsJqIDj
         ruIQ==
X-Forwarded-Encrypted: i=1; AL+hErHEPkZxJEH/ewz7YSzYe/7dFEx/CCrLibRoJAEzGjsv6/FcmIwfI4Ts+Ak9sK/a7ioAKMxQn+xBfa+AmL/w7XE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tu6PY0rDswGTaCO0btR/ybz9jEekRmdb6RW2r0MG7+fNB88vp
	JD0KkBHgzTYcZk2JhqaSzBEmO9GagNUraazwb5BNs9dTi8J9kmH2aCGa
X-Gm-Gg: AZFdTZfPzSt3YXthsPiZnxJZOIqSSWCV9IbjluTie6E0xizylMH+E7+NaQeEDhQ0EWj
	bJbww1SlVOLLeF3qSOXsyljWLohMReC1MU0NrScbc7PPZRvx3p39sqVtx7R4XwCEGeE0Ebz2ESA
	Jx3c9dlZFPMrMNS3pVcvTsFBBme34dGIJCgmd+Tu778dVz+dyx3JSwwT/JSJ7nhNJ1hCAaK924f
	3oae/ZlWDAGLMU4yrG0GOS0HKzXSdaozCnDqRfmZcjBd39QzRqy5hDHvT7i51b+hS5MzhS5y8I/
	4apeV0dtgqR/5p5IOhMQenTutAaGDVxHI13QteSGv3Pmng9L2MElu5vP79O5+6of4lj8sII3dIX
	4sIDzaoXRoN9BvA2xhvKfC32q8tsWzaAnQeNeBjjpzp3zpU5LhiCabEWXhcHVKABvOOFsODnsje
	CUgYzOnLefUF6sfppLlEdU54mu5BF2kg+Bqfnm9sJe3ZN+qWOaV6j4fNxNTAlKgC7DUcFpkZrRD
	i2Bo8UG6TtOO9HVPyVx6FlmJ/99e8xyqLdHqFvwGPUAD1A2ms5ry/lyOuIbV00SBnAVR5AoHITw
	IFw1MzFu5+2udnVA4O4inUSfayCMw8MRtA==
X-Received: by 2002:a05:690c:6b13:b0:8b4:fae5:191 with SMTP id 00721157ae682-8b5204f1269mr157262797b3.56.1796217616215;
        Wed, 02 Dec 2026 05:20:16 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5c4a41536sm32504217b3.43.2026.12.02.05.20.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 05:20:15 -0800 (PST)
Message-ID: <1476db26-db6b-4c2a-9c50-22081a6b3e70@gmail.com>
Date: Wed, 2 Dec 2026 08:20:14 -0500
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
Subject: Re: [PATCH v7 09/14] nvme: allow to pass in key description as dhchap
 secret
To: Hannes Reinecke <hare@suse.de>, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261126-dhchap-keyring-v4-v7-0-ee438ffea527@kernel.org>
 <20261126-dhchap-keyring-v4-v7-9-ee438ffea527@kernel.org>
 <17a445a0-16ef-452e-a174-5bb09940d3fc@gmail.com>
 <2900913f-d7b2-418f-9a1d-4c7c5c8879a6@suse.de>
 <92bd7230-87cf-42e6-91ba-05e62bd6f2e5@gmail.com>
 <4a471c28-37d6-4473-8985-32ecfcd6cfc2@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <4a471c28-37d6-4473-8985-32ecfcd6cfc2@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/2/26 07:58, Hannes Reinecke wrote:
> True; but I'd rather defer the naming change to a different
> patchset. Lumping it together with this one will get too
> confusing.

I meant only the two new attributes from 07/14. The existing
attributes keep their names. A later patchset can only add
kxchap_key next to dhchap_key, because a released sysfs name
cannot be removed. But if you prefer to keep dhchap_key, I can
live with that. It's just a name... ;-)

Martin
