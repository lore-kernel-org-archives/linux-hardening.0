Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559260;
	b=gP97snEPAxMShr56i7GLNpF3gLpzIiJgDoKKd/86nb6Obji7h4odX/7M+kE00z5bcG1p
	 s8hrTV4VBz+lRz/t4oLgegzgv7u1OY9jIElFqALBBM1xemINGZiL8Sv+a7ZnAzc1fRM8A
	 E1EHoxnI2RO64BkAKsXlmuEV7Hhc3jLigatmPI//zCNGgDEYkkd/1I0qo8RU8jvl7VV/i
	 8wbmKxTZmr3mzPJzsphr7+FIozjwuCAqWTzsEm5mro3IEwvvGV7uDK39YcZT3AGXDfZVG
	 kU/Fc0nrk0yPx0NN/ptYJepJSip7rHI4S2eWJXdAhMSa/qtj5UkwJxD1Zn92nPuvowQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dpAeyNEeZLUaQEiq+wtRsxa1ksQgdoKr9mkooJFGXYs=;
	b=jwiVKl68UvKgzDhM3Bfe317NoZvmOyZBJS0hUusLsQUYFHKkrF4aZIHEyrMofgchb8IG
	 PsG/CBZt9XO4mVUa1f5oCu+jmSGyCMQ3BQtgLMqcGZaNsbKLKhMkFv2n+UrDcOW4v0lk7
	 /Do0t4wAkAlG65ExLfu9odNYjq6FFAbG0yVZBSQUik/W5vT7yvxc0UktKUGkq1taCdGFW
	 033MsrDPbN5aLD7U5Cb4haZZ/4uBVrtcM8L3s0AxH7U6pvWvjIrKn/+bN1uHhhkT2QoP7
	 kXymc6d6lYY3xIcRZ9q4fK3lKI0i9Vml6+3EvgkzVoCRiw9dSU7t6B38jRU25K+v3ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=eFpMqSIl;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B480606A6B7
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 02:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B480606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=eFpMqSIl
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so1579825e9.1
        for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 18:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797559258; x=1798164058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dpAeyNEeZLUaQEiq+wtRsxa1ksQgdoKr9mkooJFGXYs=;
        b=eFpMqSIlm9YCCXvgqpPKh+LyCWVG1UouDZKwqGU5NyhsV6QLmIBRwZOeAkrpdFxpc7
         8Dyr6ChJlRdIPa8fOTDiuB7fddPxaGoTinIC5kjzJ8CFipT8Nw39IvPbB3JjQ64Z1iXO
         WMZyaqgmB8+i8dZ8IsZgA3V6iLh9DIPFe1mMTMM5pdMYCGQPMZKKK6ljzBeRnWkYZaWh
         XG242mRuY4AodbJtLoj02uNITEzsAR+Y2+e08q/Q34pvK15d3LzU3eHje/Y1oLmSzRMb
         dOLFhAlpH1+667hv/CYFd70EFQkd0olkqeuNunvhFXGEsVeoZoTjVaF1JBWGc5xGblqn
         kwJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559258; x=1798164058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpAeyNEeZLUaQEiq+wtRsxa1ksQgdoKr9mkooJFGXYs=;
        b=GfmyDHFMR/hFjG+EMJwjTog+K+soMJJrdsEP2GrXbYEgnnneCZJnCPY8A/1xH9isvN
         la2CE3jrZv75gzLsIKb+cmi+XD2P78c11GHgWvVAhdDTptBVV0thu25Alc1ZGDXLUFV1
         EpFum5j58CzPrSx5BIbhV7sPxNfGeY65vUJCXhIpHivCwYMsmSMGcdGMyIxeO6YABZhf
         6FEtjEwKB9toXIHSp7HbQ3ln1MLtnfaJtaBgNnItyUnP+rMImujewQH/YeFvY+UfRqC9
         YrL6bBdJT3XmU11uavEkrXlfDKSO7YVUjOT7LHUTVkPXImNYutHfGxhiUE5nz/YcvBjC
         QNWw==
X-Forwarded-Encrypted: i=1; AL+hErEKkBs6owLiMddeYMJsyPqphkgQqBK65N+Y9SoSv/Z3wekyBcRIo8+1lbLhBTTJlwkjuxXCKCAzhlHsjtIxs0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXlepe6x0D0HbyiF5tuHww8wOjlfb6M2NpHyxaqT3Af7le2W7T
	9lJzFVV7APLtwmqFdPniPLNXFwQpV95NljhUFa8v9yXEqTCunuqzi6/1UYXiwXbmAtE=
X-Gm-Gg: AZFdTZeE3HYV2Ac2+6C560sbQvFIrzoRUTowinp+JiuUgc7RSP/p30RGRgn8r98Xs5r
	omFP+afr+pDUO4f5BN4YzgsMWF2aaC5SDzRzXMqj4JtRxfdpv7mstRxhYdrj90a6P4cUpuOpIgK
	JR4LiRuZmMa3SV6+PSROCbh/dB9ep9v5gqZ+gxizWdShZW6gX0lHMm58sUd3i9Axd1wLxS3waAT
	DtyizY061vAaeJJhN5zf5tlpZ/EbaGKjVFdm3hBycjUgtY7i0L3hg4CJgWnS/D4frDSk40UxAxs
	kECCAeIdmVOI24oR0lkJpJ23o0UiBeqVDAIwfTKeR8RWX6XyFyValDEnhrqBQGAPRJWmq9fsek6
	oTmDWg5vl5h+t4YuMxi+nlNXbGgrvBizWRDZaiJgCWF2hBBCvYH+HCph1NIVABOyGSnjisfXFH2
	OVx7BDhw2A7cmsUCzncEgq9So4rUcohEL4UnyK+UDF4IPlYqHKeLEgDMvdp51ClDudbO1HASLSR
	Zz2+cl+Pp8t9xpFjRtqzSA5f0IkuhQibD9l0713JYpPSIY+KRYHoSN7tlj6sbZHPoWIDn8fqJix
	SSBcVLQkEaaucDKwvehSl8JXnhlvIoexBJ4RZVTC8PVIm3F4sq7HR4y0SgpMbrvCePRuakyvEXt
	Up3t5ZRJA37LbpdPiB72u1XSDvo6oEMc4XXGU04mv+YEcFS2IqLroW2t7vlgxPnM64UUXHmYDNd
	wMZUBNU7E=
X-Received: by 2002:a05:600c:8b33:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bd99c90111mr95744295e9.7.1797559257716;
        Thu, 17 Dec 2026 18:00:57 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm85318455ad.39.2026.12.17.18.00.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:00:56 -0800 (PST)
Message-ID: <672d18dc-20b3-4137-a296-f728bac03a71@clyso.com>
Date: Fri, 18 Dec 2026 03:00:51 +0100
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
Subject: Re: [PATCH 20/25] libceph: support one-shot requests to a given shard
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
 <20261209-libceph-ec-direct-reads-pool-migration-v1-20-855629aab191@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-20-855629aab191@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Wed, Dec 09, 2026 at 01:41:03PM +0000, Alex Ainscow wrote:
 >  			t->osd = acting.osds[pos];
 >  			t->used_replica = pos > 0;
 > +		} else if (t->flags & CEPH_OSD_FLAG_FORCE_OSD) {

Hi Alex,

This does not apply to the current ceph-client testing branch: testing
has 172b962d2b58 ("libceph: don't assume the primary leads the acting
set for replica reads"), which changed the context line to

			t->used_replica = t->osd != acting.primary;

The conflict is mechanical; to test the series I kept that line and
added your FORCE_OSD branch after it.  Please rebase this patch onto
testing for the next version.

Thanks,
Xiubo
