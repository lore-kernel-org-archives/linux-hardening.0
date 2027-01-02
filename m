Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856239;
	b=MV6UislTYOowD0UleBaJLeFmSwwghvpDGcwG8WGtJ44cleu2g5yG/7mZoSF0mpVFjulg
	 fG/w28p4LFusix5T86NYHh0xL0BjH7pz0lPxWPxNdTnQ8eie21bERvr3z+2wGyvNvENAx
	 SFTHlZlgPKBmDYjiFrASr/+TNBxppHEfPpijpqDnMWKo1KuQAqlaPG254alEBUPjSdxb7
	 fgmLBlf9vOxzp93aOP08G1Km44iH5XxiWUG2JuIkjzryOrv4dEdrFRjbwDzD3JNwl1AI+
	 M9lyUL0FhH3fsiPLRgSGP0N/Sb127dIC0S/yZlNH/UW9RJCB8IHa4PAUi5Xspq8k2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=E9ILf8bJAsx6HOSDWqZZhS/cKLdyCM8fzzx3Goiur0w=;
	b=BFO4dT7OMoSNQ9H3F4WlduYiPX6sS8I6wkfTn6NPJrjoT+KdLNc31wODoagqmrb06MxK
	 srCGqw/4dd5/ogROPQg+Al1k6zQzWUe0f097AAbWq/3MTJUUhANsUINee9DLpPQXOBULC
	 mv0D1liBGVQeVt2FrQzsBHsW79asFHx+GJVqwicLbYEp/fpjTuut5klNNul80oZaHVwvl
	 sFHqCq/pQbTUfVdl3KWW9fD62tXw595gnTaE1EbNEXRsIxl79FAV9XpxBIRVn9cMI0vHc
	 UMl0NnE0TfcVZQTcrnImIXym4N20icYIa9PLtjqDqNP7pu380PzhHE1xdAEhgqW1ytQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=p2ZWXkm4;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8453C606A31F
	for <linux-hardening@vger.kernel.org>; Sat,  2 Jan 2027 02:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8453C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=p2ZWXkm4
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so63462925e9.0
        for <linux-hardening@vger.kernel.org>; Fri, 01 Jan 2027 18:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798856237; x=1799461037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E9ILf8bJAsx6HOSDWqZZhS/cKLdyCM8fzzx3Goiur0w=;
        b=p2ZWXkm4ltUWmYmGCMCEDi/WmIp6OqJR3dnxHWSURHY9olHyuoND/hPo+jz2WTtrW0
         hAzHvr9pDou+0bhyZSFs7w5FX4cyReMeZCoT4gSugMzd16si+ebjIh/Q3FJamR/eY+7R
         V3tjWb0KVlwIOI/DMmN02tWTzXUW25KDhSydx1yp4W+lBwB8NMC5Ic1SUN1Nc6AazrPU
         pKJ4QPj/4LqnzfVY0dBUdKaYb53glS8edJdegp9j7C/OZ3NVnjuKp37qQW1TRCguvJ3t
         WQbSDIzrImYG/leTEPqO0915VJgHlQ6pcf5OBRuzUlMUF0SkzPD1dR42/mKHu42dUwOX
         3QOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798856237; x=1799461037;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9ILf8bJAsx6HOSDWqZZhS/cKLdyCM8fzzx3Goiur0w=;
        b=ZkdrLAFDs6lNIqtGeolbI4xfQNMpMAOTL1beQXbo+L9pDh8xh9t7StNoSfPcXWbnvd
         5d3lHsEVv/9B07Rn3F479LkTxjcJ/fi4zRO5Vy6HS8UnIVcWzQb7ej4fpocnaCOyhhHD
         oESXuQ2LLNVjTOGvHeaEARiDcJYG7CLe2A7ib4y++0qIQFY89o+J74qMPjNIHPVFd/ZF
         qYz/CyDAihKpZFMzUX15/zAp/Dkoz4xDQaAoFjgqJmEdJPjyimO4TF9tnt2Uy2RWPY2y
         77dVqqSp4+8kuWlx1slXq2N7m0j6YUUTL1W+s08kN8ypP6WErBJe/wztg9AGGqov8IHy
         vqfA==
X-Forwarded-Encrypted: i=1; AL+hErFov/oZoGP3/QSnE0GLzuGzJYJa5tJbYGJ9C9MOqZ7c2Kc/wYBa/8zJq2UkGte+zEESx7K4qI4+jDcQ6JmrcbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxUy27XeUKVZJIyOvBhtxmTFjs69sbi4Zzdax61j/W+KABhcxI
	vUpxG/gsN6Nw7o7GcGg5H6HbuZ49qOfkJdk9fgEyJHcTMnVd09P4GNtR9c3KyglHSRc=
X-Gm-Gg: AZFdTZeNcNpC5A9YHwTfWIJyQ5n0TeArV5e6sqWUEBEo/3t3QfUKdc12kPvvylV8J+w
	TefSSgvN4ixZz9Tpa5ls6a8Kg5HOc/yFRFtEsKP7sc6n3W10Iae3/N/nJyKocT9P9zx8NBNsalq
	H4K+vpJ/VDuTakVv1lpuykBXPACnbsYIhcv9spk2pNlKtWBY4I6Pk3rqLi/IOVZcxkKcRc30uJG
	zYYtvra1UC/cHl+I1SfD9ny3DBMWQFp40UrtUfR6ePl6hms8k4CM6zsiQb9G7jSYDajGE7/izWg
	uxVj32KgNf1xbqGuCmLxNf9vMcsZUcX4W5f6v4x2Mvms+DFAIUk1SzJNXE6DrGskPbJfY5MLTT0
	wxmd7Azcddt42lQq0hhQFuO7f2mcOle+8xiZgpY7UvGu0zZ5SMvPDNU0V4StG22EdFKqDJhGqCG
	2A0mQbtyEMXG7shZfid9SyGs6umkUnj5ix5bhTdLOSKrVuvndE3oPNJbc0I8dRtlceN/xwAGDbM
	7waVUxfO6ezn0/XLHAg1zTZ61OtnJQL0tE1VQWCIqjzzmPTCcrk6L1eiuhGJ5v/AAOMPUVJeHqw
	okP2YD1AkO4lN7TKCmRoe57KOyb1H+aZvOieAwAf8ywqzzzdWC00jCeh3jlc0YpgwizZ6aNDcnX
	EGFb77w==
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr450929785e9.33.1798856236804;
        Fri, 01 Jan 2027 18:17:16 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm686104695e9.1.2027.01.01.18.17.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 18:17:16 -0800 (PST)
Message-ID: <72626e63-5bcc-4a94-a053-cc8126091e48@clyso.com>
Date: Sat, 2 Jan 2027 03:17:08 +0100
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
Subject: Re: [PATCH v4 01/30] libceph: check for a new interval for a read
 sent to a replica
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
 <20270101-libceph-ec-direct-reads-pool-migration-v4-1-21712ffd582b@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-1-21712ffd582b@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Alex,

On 1/1/27 7:19 PM, Alex Ainscow via B4 Relay wrote:
> From: Alex Ainscow <aainscow@uk.ibm.com>
> 
> An OSD drops a read that it got as a replica in an earlier interval, and
> the client has to send it again.  calc_target() looked for a new
> interval only for linger requests; any other request was resent when its
> acting set changed.  A read in flight to a replica when, say, the pool's
> min_size changed under the same acting set was never resent, and waited
> for a reply that would not come.
> 
> Check for a new interval for every request that was sent to a replica.
> 
> Found and fixed with the help of Claude Code, an AI coding assistant.
> 
> Fixes: 117d96a04f00 ("libceph: support for balanced and localized reads")
> Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
> Tested-by: Xiubo Li <xiubo.li@clyso.com>
> Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
> ---
>   net/ceph/osd_client.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
> index 0170e5a08df3..fd587dbb6c0a 100644
> --- a/net/ceph/osd_client.c
> +++ b/net/ceph/osd_client.c
> @@ -1692,7 +1692,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
>   	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
>   
>   	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
> -	if (any_change &&
> +	/* an OSD drops a read that it got as a replica in an earlier interval */
> +	if ((any_change || t->used_replica) &&
>   	    ceph_is_new_interval(&t->acting,
>   				 &acting,
>   				 &t->up,
> 

I just noticed that your patches 1/30 and 3/30 overlap with the ones in my 
series: 
https://lore.kernel.org/ceph-devel/20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com/T/#t.

Even though mine were submitted earlier, I plan to drop them from my series. I 
think the remaining three patches in my series could also benefit your 
changes—could you please double check and help review them?

Thanks!
- Xiubo
