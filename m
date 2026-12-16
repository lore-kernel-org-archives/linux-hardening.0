Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797413848;
	b=qBo92vMoQBF+mWV44UIn/1bgSHkU1VIZ01baC6mLndyOk207HbV4gmleyH7dMDJRtFHq
	 nvlniziwuYElYn+Z8AJQzTpj+0JvCs9lfGG44IrNVlPQfZ2N/CyPs+AKAsds5FbjmYB9v
	 TTxU7+FTICrN0RwviHKQquGYYM+Om66C3ql1ytuvB5+pVcAJkKfWVNBlFWm8x/+yd66Ts
	 D23s3R+x/TfyQeC7RweK5N6TS+lxXI9LNGP/RVQl+VOs7gRWWF98M8vdauU/nz4wjd57S
	 1JW+/9oqPfbdh5lqCS1hUM0AoP0io8FhmpVUpgGFRtJVvzFkjzeWchXWtdQPe6hUisw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
	b=egO9uAGzDKBW7VZ61kIY9O6lP/akgVphsWKp2dDvuw2A12PGBCukWQnanWgV7mUWcak+
	 1Z0He9uKdvo62xZXoLD3k3Q9+CDXvr94lmm5CoSrvChBAFVh/MS0GHVS755cPbUofqnrW
	 sMEQ+8rvHoDpHkajRBIzLCEGLbmB2B7T5WI2gCt8NMUy6cGW0ikNxxJFlDxEk+md3Mnhh
	 Ae4nFH+lH9rqHi5EdkCo5u1zJDRKxlihmDCBaeOLBhz4pEB8pntdYSc2Q3hFltmtVgGiO
	 pBPCgksmnLUlRCWcCnLOd1Egkx+OpVsPhOdtuXwWkoIgV7wkV6NkkT6mQmkM6375PNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z20lqWm6;
	arc=fail smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A1C606A321
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 09:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A1C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z20lqWm6
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so46815ad.1
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 01:37:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797413847; cv=none;
        d=google.com; s=arc-20260327;
        b=CzGk2S9jejEw3AlHMdw6GiQ7zFGQlDSHbZj6D7OzowEvHXSditiylRW+Gp1XO4fTZM
         QDdok/YMt573sCBmS4lfWMkZoHJJKnEcZsJ7zUVsV6pWHaJNMtt4yo4JCy1suiltmrBU
         LVoiOBYCRYt4dOcO3OpvuZRz60Ce9gp8nF6gpcsJ98QhPZ4eIp46D+eZJGD8pHQLrnAO
         kFvZ8CY5srty+y/m87Q4J1cQdka5CnlG8ouuYjxtdkn8ex0nKevmwsx48KNeXnWHPByQ
         jAGvXhxUw+Uu8n4nWCitNq1//ICKduvbU0tv0JGrzff9LcPN+AXR3aZ1yL+ICCBkTUcH
         nrDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
        fh=MmfHt6KkWzyXHkKNpquFcXAlOW65V4CIZaKMxA2aTOU=;
        b=F3HXfii2L6hFQyhCK/YSatvfyY2WnBnUhsWzphPJBezPfbh+SP59q3Oi5MH6/FtS3z
         xafEjYIWyrjWZRHDBiyoNlC5hmeX45rg79j0AfQgeyMhlJwiPaqOPbeTBR3sVHqfeaSR
         YSAHYR2mbWTyej3xisELXTUysJ5jnFqmjTS/Z+o8bn95CAT2fniIY9WskGdWRwrAEeIY
         /Fa8NUfpMdea9XL6MkYs66vq/UAZ7utPBUdy6bX1RmPxr3GSKt2mrA8ELXxzSWquzMLu
         TtjC2Mul6DVmLK5YqQACm00xYI9acDAdzfX4hVsjPg2CuNI30WpfOgY/hSGiJ0vy1TS3
         O/Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797413847; x=1798018647; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
        b=Z20lqWm60uOgcwEoUSHFg+twcVXmxrTkN3ur1oir22enVnst3sEg23duTHzK2wcdO0
         MZ2GL7WNtkSMFBIWH1/d2KCDCODL8nD9vEGow+xs+q1z5YnNjY6g0bRGNXeKBl4+CQIK
         4YWnAu/fszWtTtR0PFA1Ue1eD4xql+ThkcV92ebiM/0UHWscLMcZI6+HWBAjPIpNp7b8
         XX+WRPUQoWYx/wPCa/EJhVn/lCVmE+yI5XyugNtIASm5ozZm0yzf1YmFGQ8vHNDRO2NV
         pOswTzvWdlJtLNKdWR25a3VBoPwPbv7x/0EBlCo8b7s5SzHY807nZhujcrkJa96jdQvh
         ZmtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413847; x=1798018647;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rHbUjzg604kJYC9sgoICVcnOu/waaYy3JKAN11iKvt8=;
        b=1ueFpBOKW5aA49F8aE2RwJs4EVCMqGEgmZAaAFcGAhpbVeZ+fC+IKJpkX8C17ZhUWM
         xmmxke/9ker0W6Koxl1qiFsGni2mWlr2xEsi1USaGc+12gv0I6EGtHhS4NiQtDgbiATg
         uO751fj873KCwWaKQ1PxPLN5NIcCsJlrKNKWD0lkWAiwyCk9SYXTxHpqLXlWt2xcjtVE
         9ZWmh5u5Y98J4DL+f0NiAqlufcaLy7xOueH8w9gx9C19Fg8x0HPmS+xNyx0L2TASKy6s
         kDgeegGfuUvQBA+E5I1SQm9gfte+QTP/hysXdMzmigupZxDGhaVpekiQdHY0lskdHI5e
         F39A==
X-Forwarded-Encrypted: i=1; AL+hErFnuSgN5TVxyKGdcXhOX2nLZPYM/35nn1DMmDs86T4OWk/VMYeGnYaThk6IUYfhy6l5KTpv7PzqwhqLSC1uJus=@vger.kernel.org
X-Gm-Message-State: AB4q+uHid+JMDnPgMyrB0RKOmyHEosOYeY21Y1xAz6bOQLJQpjYw0m9Z
	2QL0NSZx58kZRolwDyDnX4dv/Od7RV9qoR6I96oTbQRLdYXQMVxZHApqo383EYAd2XyKsIli65Q
	U0HBcBV69rRXSYRYJxX/1iwmcjAF1kVYxjUwR1u8e
X-Gm-Gg: AZFdTZfzXvgklwmJmSWJcSOZkyKp7wuSSEFh//rAuiXqSUu/ZQEyX1O0BJFpjAEt0oM
	4PRqNgxy2u79mRmKCvPYgDhU+HNsChFNOrnemyqMGRS/Vq15QDD9jqB9tKZH/wvOI6Xi5VGmfki
	nf2uZRkjDrqJTS/wW3D/EhQYMCegVDLEcF81obpxxHONXCIirlcV8BZozIGs3ovTiS+rPN6UkBG
	RqQgpHSu0E2Vulrwg4BWPysOe4X7uvvU+mMg89fmXjttCrnhUTlyk+FKI12qsOAPBDBscsKC1sV
	PjhhNd8vIu+CYvsHb+4hDyAxHovxJ0gzJihgAXArrIk/ViiZhl4JZn6hNKpuI+uGF+yofO3QTfC
	Sz3CVyP23unfKP2cPnqGGo+NtT2nAm3LbciffeqWsx84Oznvb0peNg1BOS1pjpTjVyN7fKcLr3o
	z005CfEBW0Z9sx9uTN
X-Received: by 2002:a17:902:dad1:b0:2dd:8958:f8d5 with SMTP id
 d9443c01a7336-2f51ec7cbe1mr2564105ad.6.1797413846848; Wed, 16 Dec 2026
 01:37:26 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-5-stani@google.com>
 <DMXO0JIUCNYA.1940X1XHRX6SF@gmail.com>
In-Reply-To: <DMXO0JIUCNYA.1940X1XHRX6SF@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:37:15 -0500
X-Gm-Features: Aa3M54qdrcR8i7KeU2vccoy4ciDEfSS34hBqPhTNglaJy2neWQyxRJACj8HWPR4
Message-ID: <CAMGmCKfFhi9jfuKeuKW2YK-3HKHqb9WGss=srOUz7wc0AGmzWA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 04/15] idpf: psp: add psp offload initialization
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue Nov 17, 2026 at 12:34 PM EST, Daniel Zahka wrote:
> On Tue Nov 17, 2026 at 9:55 AM EST, Stan Iliev wrote:
>> +static int idpf_psp_set_config(struct psp_dev *psd, struct psp_dev_config *conf,
>> +       struct netlink_ext_ack *extack)
>> +{
>> + return 0;
>
> this is supposed to enable/disable PSP Rx on the device. It should
> probably either do something or have a TODO or comment explaining that
> the HW doesn't support disabling parsing packets as PSP.

Right, the CP has no command to enable or disable the PSP RX processing:
the device decrypts the PSP packets whatever the configuration. The RX
datapath (part 2, not posted yet) applies psp-versions-ena in software
instead: it drops and counts the decrypted packets while no version is
enabled, so they are never delivered as plain UDP. v2 will say so in a
comment here.

Thanks,
Stan
