Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987298;
	b=D1xSKvcbacDNRVWn+H7xpIkllyfGHrBUK3FfjPVStLqXvERP1UTx9Ss46FxPQM8V7K+y
	 bkLUlJHsO/obRoUbRr5ZC3kKhsCog3PKixSq3cRnTLYzM3FYuqHym0YMSttKhcbxU9MJm
	 rqvFOEDpEsTO/gSQUjqqjZHKDPoLqRLBOh2E9FeL9wamxqHwwLGouYKb5l2feT1JVXhwx
	 zoO7wMv10uI9fRATyy1iT3LW0Bio5aHd8xerbWTHDAv7QTGCY/157XsTg4Q9JCimoxB6f
	 F7zuCOXGfEu5ilmZJlqbtSTGRuJhJ4w3wE+KggKKhTGGSRG/F0j8e+z+CqeXcrKBaFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=c9vryEqVCzetkulNzXDXNRsK1Qr13QY6jhcy4DmMrdM=;
	b=NhNOLSVxYdPzDaoqbWA9IVbLnSYaVCeloIFPnrV2517cJbbzrS3igBVDw4FT+5ul8I/v
	 C6TXGmSaB6YUUJYvdSVHQq/zHgJyYpC3ywKwE7hMJRCQZQfvFPor9MxI2kul/Q0k/K67L
	 LT7se7Ynpwd0Yz54mpd5swd/U4fEQVGOmKjjH4OGlJjzobQFRpmzKlsTT1mA6fkx3I5ib
	 PPhFMUevX/B134dXs8durBvLTkD5RAjLUj3O/XktbYVE4WPomW3UXBs9szW1LLwWn/G7J
	 3kDNWluco+TvM0YUbx1RmpVZfO9crJ3IqYrXS52/OkNMUFWKS8/dbQSHDW5Lm1yS1Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bD97FMBC;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A03606A334
	for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 11:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A03606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bD97FMBC
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67de22b31edso324812d50.0
        for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 03:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987297; x=1797592097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c9vryEqVCzetkulNzXDXNRsK1Qr13QY6jhcy4DmMrdM=;
        b=bD97FMBCV0ZyJTwk9otxTFne/1QvjAzHDvzO9qVXqcLL+vHH4V6w8bc/gF+ta3yzlv
         trM/KFTrdwCto7W9XOHBLuah2qioe7A9BvY2i37hrXW3+RZo3ghqIOdu3uFdYR/LgET/
         P4dLg/Fym/O0F+WJs+bsa9OBVHb8Pfwl1S1uzsZbb1DG/URvkDbwhBbTirWU6Sa8sOGX
         t7iGK3d1LLz7TaEIYtomABAWzW+HzR7Ql5ReoT1agTErjFnJMXDVe/znYpn5cZ/V2gY4
         oGTOCydFFy+ABx/vfIkd45LcriuOffWMSr5dzi5RRerKL1ALjtLgGNxaBfG9T9PnNDJ2
         gwQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987297; x=1797592097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9vryEqVCzetkulNzXDXNRsK1Qr13QY6jhcy4DmMrdM=;
        b=nIFbz7XnC4qKfp27xPq6RSSjgX7ZmY8T5Bk/ifrLyIbk4z3qCbkYRqgnld/o+0Wi6v
         sGjEi2FHgxU23m44GyJKP01LHiNYDviq8n8xrsCWMR+PdAT9ntDXPSjaoGBJ1q4e/iIB
         ChK70cPYnqXYclFG9r8Nieq3AXLH7VrDvePVmyPqIs4hksfFD5knQeITbpVuP7YSL6LG
         Uo4tnVkmAqi1xjMIdanq6dvWaSaATk9ZusaA8xLAfMK9XOLU0vyZqddC5JZkkMK9fQmS
         ON49QmKEmHWuaW75Eg/Z/R0eQ9MDFjuDQANqFttqC5mPEqFSLq11LZxOmO030bT4x+m7
         v5uA==
X-Forwarded-Encrypted: i=1; AL+hErGU9vDhMtyLsfen5IrdYorwJ0+3C0HY/WQ/Wdtqib3HjAi0eqKacrHuZzy4NAft4YEmOLBf3q6IEso2/dvoGWo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sAUumt9j7xqNGp7EC3FcBqb8wRS0XhZfqmgXQQl4xIHpO/Pc/
	FeY8nlscRZn8To5CS1Fi8gw+VBg1O90NVW1kLJnt+Shla2o9vGaDski+
X-Gm-Gg: AZFdTZde1yMiDJw7YGz6e37ZO1sSNcbKCkQp9Op5KC6qhtyAk5HCkLZ36aAAgI3axnS
	y42RNg1M7W5oIVOb+QBAGjtGF/KOK3csSQjzLrrYQdzzdUUYr9nQiVvbxEmRRler6FEflYyUpYf
	yzzLO4pBHjWtDqAT3f89keGgcC4KEMzXNo5djSSyRNngUIoUFD+kIXpNgcD5VBM4hd45e78Dvfy
	DZdRTIkAxFK3ub6TcSq1OVhstHsrQTnOUp+TLhZdH28PcT7SUsRbsCvkHQlD4E5ktyZRbX1HOCc
	A5zEO0kwaoSc2EItS24yrpMXtEltbxmSGCJc1Kpz2M89bwvuszXIhUyOrMxKVozEpn39cQfrO6X
	FuOoLOoEyjKw96hTwudA5g4Jp1kVYjc1geov6Hfj5ZPJJFQGzDuvx+VzVXpzi4hJk16pPIKjJjg
	vipQgxFcNMpyp4TZL6QjdZOLwdpX4r90JzZdkNpDn0uOBdHBRGwlbJkxZBtR9OGy22mT+VTBoaR
	BcvJoDC4nVeZPqheZ2IULdX7BnBRJ405hMqwtkUrGL0K4qtXMuos30747Bf75n+L2D6gHgLsGm7
	Mnn00Y5yvynEcJuh+m+gAzdutGgZCdAp0us=
X-Received: by 2002:a05:690e:43d3:b0:67d:a6fc:6ba9 with SMTP id 956f58d0204a3-680501f7f35mr813154d50.106.1796987297116;
        Fri, 11 Dec 2026 03:08:17 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050aec61esm1072184d50.10.2026.12.11.03.08.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:08:16 -0800 (PST)
Message-ID: <0cb6c36f-90cb-4bd2-a302-d12af9761b4d@gmail.com>
Date: Fri, 11 Dec 2026 06:08:16 -0500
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
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Eric Biggers <ebiggers@kernel.org>, Hannes Reinecke <hare@suse.de>
Cc: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
 <20261211022427.GA2514083@google.com>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261211022427.GA2514083@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 21:24, Eric Biggers wrote:
> - For external rotation on the host, userspace can scan sysfs for
>   controllers matching the rotated key and write the key serial.
[...]
>   The only case where keyctl update avoids touching sysfs is if you
>   wait for controllers to reconnect on their own.

That case is the main one for us. A path failure or a target reboot
makes controllers reconnect, and each reconnect authenticates again.
If the kernel holds the key, a rotated key reaches every controller at
its next authentication, without any action from userspace.

nvme-keysd does not know which controllers use a key, by design. It
only loads keys into the keyring. nvme-discoverd creates connections
at any time, so a sysfs scan by nvme-keysd races with new connects, as
you wrote. Holding 'struct key' avoids that race.

So I would prefer that the kernel keeps the 'struct key' reference,
as Hannes proposes.

> - ".nvme" key description lookup should be dropped.  Userspace can
>   resolve descriptions to serials.
[...]
> - Overloading the host's dhchap_secret and the target's dhchap_key with
>   serials, descriptions, and raw secrets creates parsing ambiguities.
>   Separate key-serial options like tls_key=%d would be much cleaner.

Both are fine for us. libnvme will resolve the key name to a serial
and pass it in the new option. The new option also lets libnvme detect
kernel support.

> - "dhchap" keys should be write-only, with no ->read method.

Fine for keys loaded by nvme-keysd. nvme-keysd never reads them back.

> - Key lookup should use lookup_user_key(serial, 0, KEY_NEED_SEARCH) so
>   permission checks aren't bypassed.

Agreed. nvme-keysd will then add search permission for the key owner
(KEY_USR_SEARCH). By default only a possessor of the key has search
permission, and the connecting process does not possess a key that is
linked only into ".nvme".

Martin
