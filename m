Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594366;
	b=GwqdJzFdOGy8rcc7VCscFKSGG0FLjXvJVHnEZFD37/mMSv0rGe9ihoNLO2/toqyiWsqv
	 Io424uflvSkpsIv1uJ39HZoQT7OzRifMEfKoqBlbIMAMqrOV7O8McAt2zyDHadJAbbQ9k
	 IwJA0AzR0XWloaXGR9xCDgYwlN6IS8JCaqP1Qptz/N/AInweN9WwBsGBUz+erYXUCng4Z
	 iqOrDRmy+74YI6pTBQOOAr7sd+aZ4xmkWPb9V8OPw8oLjFzEu8Fg4BQZ9ymdLupQIxWrx
	 twVFCRiXHXH8dN0oBjvLDB813QCKF6pYo/JmnRaKrDAbf0Wzf5s5TrJB1WhTSxUU4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
	b=NiR8WiK2y8eCOH4a4RKUQ1VLOd1L6fHld5hZ4MSOrSfdNDIo9Skqj9RNFC0v+P/E1TN2
	 Bt1mR9XFsUre1blgnhFsIK0A6gNGjv+fxu6kuqYUh/pwvOKqzF0U3FYt6EEzimzOA9KvF
	 0XWywVtIRT9sozdxvjnlH/8eVwZhE3nC1ZxFBF+Mp3zHp2Oms6evyJzY5kLKgMyKpg7Qt
	 R/SgTKXlqEcR+o9L+MqbMFp5O8QxpYO+7RXqF4uDtu7mBhYJu0fgSSUd3J3321rPQzEPy
	 uclRmbv+UOm/9SE1cA4P3a+vD3R3TMJL3cHiYvkE1pKbytyAfwy5tc1kFH1Xkm3A2Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsPS6DYZ;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD350606A32D
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 11:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD350606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsPS6DYZ
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d1c50fddso3405287b3.0
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 03:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594365; x=1798199165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
        b=fsPS6DYZSi8mQWnx5FHv+bDT7UYyktZKOQWHwSpFlz4i72hmW/kVI6Cx3kFj4GTbR/
         ZefxEi46SdGtCb+2Am1zGFAx+Ji2Ac6i/lKzAduQl+YuCKjp+TvvM4uvgVaqCROsYkSQ
         GfVsfzj8C+TpmZYGvjzC/U3uLeuQT9fyahkdghHh/KXi0y2kjEGPizzLMgrgt+3ZUfVu
         yiGRSia6hcww4qh0qtehgddWFfdF/CXxhlve21QsxcoMwJ6RtFr1ewM/Z31zAGnukf/F
         wVJqnVGp8oU0odxT9ci7W496Ec7bDGFnrze4318BeK+mACkDzK2kKipwmcGg0n93LBH2
         wudg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594365; x=1798199165;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
        b=whE+5ePZpyl1X/Md7ckGGdKSgHcsCyM+7ocbt7lzPCRacYwFeZfKkj1Lszj4sgNDRE
         YqFF40aNWOq9ifBqvX/lcAnR+D/1uB720n5sX4rG5XM25UZrFEAL2F//h+nq31htEVOb
         isEw0O3Aoaq3OvKIjnY8WfY+aBStGidBLKaSR5U4WxTCS7yz+5NVeeRCv3jaWmHYSuew
         RS/W/C6bZyBqqa/UrNNlWYka629Uvjdi+SlthAX7z5ZgmBuu5Ud5T+4mN+Yy/jS9VNI/
         F0e8vkjYsL72QExA/R9C4rM+DCOm1YsWV/C/fZOQHmp55eXM76qDn77JcdGmiOaihJtj
         1p6w==
X-Forwarded-Encrypted: i=1; AL+hErFLYuV5gXomATbGoiq/kXR9WBaeQ1EW75t+LBQx53ilk3CktoDHftK9/BG7ZtzxEsMUhq+TBdZsEOCtiA+D9VU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEkCYuCo6OAsnF/OW558/wm1mX46Ak1JMV8bb1DTpDMKlQrqwQ
	R5osghChhPbjHZ0sTltEca0Cmqgrc7QDbpqhIDGwJFR9yzIaJ9maxK7m
X-Gm-Gg: AZFdTZd1yxeGHF5S4bD7LhgKyo+YqaRw6KcWh9GkxYW2cskXlwP+gzXxpVY440CvLop
	m9Jnoc+f0pO2sbSeTx1UqeMUoQtlE4OHIkUrlK+KBXKyCB/xpoEXSIXrnSq0ToAwvK3PsDR36/V
	OkukkEZIezudUfjHg5gulnwP0hQ0/qPOoSu53VvHtBQ4ItdDDJ2gbhqnUDs6GsD0sXauCkZrTLu
	tPu3Cx033sHt/yUCe+600lgjLHSeasfA0i2DZJR11xa1uqY37X7kOoxfGh/ra1X63LkqT/EngBL
	js7BUoCSIaEwltg9kzC+SldTQ1/7QLwnhBFY7xxLG6ZWQhhFnywKISFkB7bnAtBKfH3IcHPttm5
	x0PF04n71/6fhTs+Wr2A0cuBWt+HFnfL9Rh5m73hWVyN3fc36QdJ44mMsMglgUAgLmuxUtJhdwX
	QgASuGNSa1F4MJoZkIECMSDAmFwMKUfTuCemmwjgwRADj1GXlXt04wVwH/o6KwiIxrqI5WCJfag
	szPuzo5wq1rndeuKjAaL/puo2OQOvZJ99wKBVPtD5xxUkAP0MWjKqCQJfOSEGmcO4f/7x50P01q
	8uhjgCtGeBSR0S5vIw6mRAWLb7YO512VXKN6u9o+pmlCxGbNe9jiuupHsw==
X-Received: by 2002:a05:690c:78e:b0:8b0:f116:122c with SMTP id 00721157ae682-8b7f3ae89d4mr7454157b3.8.1797594364928;
        Fri, 18 Dec 2026 03:46:04 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7d04d8515sm27465667b3.4.2026.12.18.03.46.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:46:04 -0800 (PST)
Message-ID: <b6678338-15b7-4eef-9b7a-f3a8d5f52bf7@gmail.com>
Date: Fri, 18 Dec 2026 06:46:03 -0500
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
Subject: Re: [PATCH v10 02/11] nvme-keyring: use user_describe()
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
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-2-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-2-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 04:30, Hannes Reinecke wrote:
> The .describe callbacks are indentical to user_describe(), so use
> the generic function.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Reviewed-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  drivers/nvme/common/keyring.c | 9 +--------
>  1 file changed, 1 insertion(+), 8 deletions(-)
> 
> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 87cb51e1f5a7f330af4705f4058f661d15f5984a..04dc2f6007f2576519d6c7eec112fc37137cbbd0 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c
> @@ -4,7 +4,6 @@
>   */
>  
>  #include <linux/module.h>
> -#include <linux/seq_file.h>
>  #include <linux/key-type.h>
>  #include <keys/user-type.h>
>  #include <linux/nvme.h>
> @@ -42,12 +41,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
>  }
>  EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
>  
> -static void nvme_tls_psk_describe(const struct key *key, struct seq_file *m)
> -{
> -	seq_puts(m, key->description);
> -	seq_printf(m, ": %u", key->datalen);
> -}
> -
>  static bool nvme_tls_psk_match(const struct key *key,
>  			       const struct key_match_data *match_data)
>  {
> @@ -85,7 +78,7 @@ static struct key_type nvme_tls_psk_key_type = {
>  	.instantiate    = generic_key_instantiate,
>  	.revoke         = user_revoke,
>  	.destroy        = user_destroy,
> -	.describe       = nvme_tls_psk_describe,
> +	.describe       = user_describe,
>  	.read           = user_read,
>  };
>  
> 

