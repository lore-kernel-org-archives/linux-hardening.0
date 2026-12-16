Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432657;
	b=BBwBMw/oXqg5XykAJ5lHECWXeVdt8yxyvmUUuHnQVzYDW1h9mozapo+kJevAjq9wDjgg
	 6ILLTjqk81YMiWM/JKSB1Uo2Trxse8UsaIRhlmbENX2+UN6JwtB3m+vf7Igub0ie3ESE/
	 NJPy54w+i/o9xdggw50QIWfPYDPAoel63+9BMMnHr1uGv5RPyiw85VRFWscxsqp2W6YLT
	 wrkS4uplPjvPfGkOFa8XzqF741iUz74P/KDstKdwowrzYFHnqk057YMtXFBrFGus3WCAf
	 dRqDNoI8aOjY2FL90kuMp0zI/mxsEynpfSaUifdpc/Q78GJMIr6zkSK0mhg026JLjeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
	b=ZjVPItY2ER0BZmJkHrVYLSQHxWYvqkcp6vFX7pCaA2vMg30lI0eSCvfdzCdIbjfIbj2u
	 daJ/Wen6ilV4jjXWpX6yiqQKhU90GqcyFOsXdM4DE+leWehJ4mJC7UhByAxOSoux2xXFv
	 0iQwM8Xof6J6c7PR9DQSeREz53WR8PP+BiOoMT7NCo+9a/u2GE5usZlfguJ0WGcolUma7
	 dem5hz2JXaDE9SpZwibFrh5FH5bp9CCo8fyPzyzw+1daGXXQ8HzfMt6enIjG/ouYbM0OX
	 osO/GhMwU7x8QjujDNczHKxQIoLOXdfm1YSyioFjD5SXXzPpWU0gGsa8hFNnOfwQDAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5n0zTNk;
	arc=none smtp.remote-ip=74.125.230.202
Received: from mail-qk2-f10.google.com (mail-qk2-f10.google.com [74.125.230.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD32606A324
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 14:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD32606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5n0zTNk
Received: by mail-qk2-f10.google.com with SMTP id af79cd13be357-94d596d59d9so48620985a.0
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 06:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432656; x=1798037456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
        b=c5n0zTNkjXBN5R0hSazK3/BA9suUM58twv7eEGJ5sEZBG0XTFXYQtM5J7iKF9XE6Kx
         CKF4BTLyAmm9nWKNja2vNq169XwUdQa+7qEsmD16MaNbklGHp3MP/IJ07aEJrB6zECpr
         S1lp8TiKsMw+e6dcRicMDL8fvS7drKd7nbhkyuwyPJQN1y/WcAr+k0ZktGG88gs9HPj8
         eN7ukiPy5Jc0TvRVzDGaMGOwFSaKCCaZVuYw0d2Tt+Q4ho82Km0dV4eX0zIFJzjFi2KO
         yw5U0sgnEa8IDZnAbsiqG12FNZb4tELpw/trbFXi7YEwrrjUr5s+tGRrHbd0TS1OXP38
         9YNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432656; x=1798037456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
        b=KGeIfQeE/jfd+v5SIrbLR74m3hRo3Q99OintwishEGhU138Lt3b9+E7HS9aQNAqqKu
         BwAsfTarBYiyXv35yaKk+WS52CVrkSGwx+yoHvm7ztJZi/sMoAMQxt+TiAE2oWxtAvdO
         D+6INFfZUdzkh8b8BOG5BXrqsokEe4DhCwxlyS/ty0cTNrZD8S0eRq6QBOdg//Xq59gJ
         wak7Uk5MdSkXiegqNdE+4xPb6FTZTK3UwYqRImxiebcQ7YX7KjCzKKrXKw3+1ZXtrt3/
         +/rctI+IbCkDlUSbkBKXnd01K+T70KSME7Pzp9F0sdZpK9SfobcLnRlCBPXI7oiQRYBR
         cmsQ==
X-Forwarded-Encrypted: i=1; AL+hErH4CqeHxAa5UuC+/HXtt1QXoTJfJM0pvuWO9ZMRvJA1S7kxr3VigmEQ6EyyNhagT7LJff7YdQgDnW5a76PlcLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZL/TQ8D/Ght2SCFrb8m4lYtb6FdsHTzl0TgS4gj1BPRUO7V3n
	NK/9+c5sW1Bx5Llk6nQwyYcvMx9ce2ASTq2lIKKd25khLo6bfMXIgeIa
X-Gm-Gg: AZFdTZe0W4guq1RbHPRSEccbxvsbYExXsFYDeDOkZw2K+Gl602rdtpX0fxoipAU+gJn
	hn7BENqdc/I8bIydpGsWJOWD90zOBIFwomQj5P78CPBTk6plmOpMfgrkUgHhZ9H5jzCUC/vPV18
	lhg82YKT1V30pVEfkwR27GrYK2mPID+QDlgvBcxGeDDOtj75D+H8aW2rpbLHbbAl/Fq2/8dNzt1
	RHkZEVPzvgOmKYnYmTnmq5rVVyFfx0a675+Q/togKRaPjUNerphTSoiQF8qB+sXPDFIaakZrcOk
	HhXDATHLnTQZDsem+hs1kwfAKeBAP1+WidjzgVO3391GzE2aJQUUUXPwMNcxf62jGmE0hSNRmkK
	6KVZDev/xT3NhyOvZs1+lHZfUUgQczAPzDMfC4nFmPHSdUcc84+ogLtR0sRZQk2taQWKuybxre9
	sgy2zNAMj1JTU9MLuuqZcPjPRSWdZZq/cH5BXIfIP5eKjcNAEv1oGtuiT6FMLBkVYNS+HP8PHOI
	vMEBuUXCC/z9AoqLrkbMVKHE6TaisEzqqCgudWbudTf0q+xnKlhWHjDaPmecr40jkXmL6Cvs3f4
	/AbgAFkp4blt3Dtrv9n7f1IaIXuF0S5Z6FAB146gN3znpmv+RASqe4FGpw==
X-Received: by 2002:a05:620a:4550:b0:94c:981a:7431 with SMTP id af79cd13be357-94d807173c1mr376026985a.53.1797432655707;
        Wed, 16 Dec 2026 06:50:55 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm20242666d6.15.2026.12.16.06.50.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:50:55 -0800 (PST)
Message-ID: <8f57a7ac-ebf4-498b-a06f-96b52689fed7@gmail.com>
Date: Wed, 16 Dec 2026 09:50:54 -0500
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
Subject: Re: [PATCH v9 02/11] nvme-keyring: use user_describe()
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
 <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> The .describe callbacks are indentical to user_describe(), so use
> the generic function.

Looks good, also with the seq_file.h include removed.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>

