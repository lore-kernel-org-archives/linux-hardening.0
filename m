Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559334;
	b=aXtTlW9pfl28jpI/Z6I4VqtaaV1lKW7OjjeB8l/wQSAJy2ld4q1kMNUs4rPnVxrn/dfR
	 6ZH4RjAFhZrlmX9x2ulG8c1Cqauvracy3UEB/lGVj1I7sq+eWVPCfzct1qyXhL4gJQLNx
	 CDAIb00xiudtVgoWkQVZ/8UiESes7Ocin0pSddR7raXr1yjTkx7usUVM8oqJCLugeLIhq
	 CBk83wN0asEvfurSsmiEIGjmKa/dsOr1IqWRLAn1oouAw64Tf376KzOdVDY2b7GWJItBm
	 5SQA+NU/nHInBFjsDAyHXPdqNP5SwR/MCyhjRSfFE13wI4uIN0payUdK9blJYIMJoug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uLpA85/b4skX/ta4kQrWHArk7kRTSCYHRMUMDBcPLBM=;
	b=g0mC+hA1LVuIsJPlvEMXEHVP0HuHhm9OgJD+34XZxcIwC4IXJLIHZ9zNYp5EljZF2WPb
	 OSILcQydFg+qEaux3UBF/6raUyT09/1xc2f9utGEJWTfA1OBzzWi5STqwM/1HDuOngVyo
	 q9A6DZkCYdKU1YPBGf3zRg1FwKZ/cPoCV2yH6k0DTJUqLZ/pN7E3eMO+WeD6a8EcuRhkG
	 o0uXxNrxZD323ONfTXs229hGqjA905Cpqlfhv4l6pFpnray1tbZ5SsPC2VkA+EUJU6YGz
	 G7wmj/lAPqM52mZ2TKp+AFPBPCBgWNQ68p5AfDY9WwkL107a3ZHiBErIzGVBDLiUyzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OU5BKAfb;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B22606A6A8
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 02:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B22606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OU5BKAfb
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd999df950so10792355e9.3
        for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 18:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797559332; x=1798164132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uLpA85/b4skX/ta4kQrWHArk7kRTSCYHRMUMDBcPLBM=;
        b=OU5BKAfbODYFu8TTVi4i4pQ/gyuOOVaP4euMSpDU8a0sRKQ0LeFHYaW94hy/VuHiN2
         f5HurHKVzd2atfAUFreXXii/zqR2ccFVzBfX/ZQeD+24il0MMPxSrPc9KLJZEff9082V
         65UzjKB6zWZAPaLtNiWV7lxnsnPC3lRtlacFr4a0ph6kW9WKV9iESFLm2q90axmKL4kM
         T6T1lyXqczu4RCeLrGsJbVSQDQICrfOwLQQMCqpYqkPfy+aPfsFtpNBmGIG+NC9roPN+
         2mDz4PQM7MD0lCyYpjpwC0CV0KHpKnWcy23LcvJk88L6J1jgpztIKjFOjrZNpOQW6Dg6
         oxig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559332; x=1798164132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uLpA85/b4skX/ta4kQrWHArk7kRTSCYHRMUMDBcPLBM=;
        b=j771yeHgTjt8iBZYvNGOaB3bJ6IB/4kIeKMsduLQ/59X/tZC/ELJD4vcMoEkDuF644
         t+g0UA9AR4vSO/rM/DLHDtQdq9tvjNc2t1lv62zt0Q2GXJyZfMJWoFlVnyTJhaYOQtwe
         CN1zW9wI0nEQzS2e6nZBT36NBF5RSyft2jmNTuKN2K7X1/BmI2tEUx1cetVclN1lsm+O
         gUMLUC3XJYwNZFPaKpPyl+b2BFBQp+eeFpkm8T1EG7/Te9eimNvu7LOvfkgcArzGJ8Aa
         rFSGXjcoPAZ6vMHVZnAoDm+Hk2tNuwaW/1DL/kAtiRd0ds4UGpVMZ/Uur4OBvNfg0XFt
         lB9Q==
X-Forwarded-Encrypted: i=1; AL+hErFAkyJnzg6EdWVAc6qejCNsDzaRQXP5FnEJJRWQLcXf7PxKNtE2MoO9ZYyELqVmUwS3EHSyqgueQjOGfZwhX44=@vger.kernel.org
X-Gm-Message-State: AB4q+uH14LGdDVCekPpF57UKn9TBz3ERnISnDBRSTWcEcpYHaIle7UAn
	e84EmRN9EaDVtoIwZZ/N/JsExblTT+cMjC2O/3hgWZlJ4mmo4tP0eNRcPiK2CZCZwCA=
X-Gm-Gg: AZFdTZdmILsI7wY6SASw4h1TsvN97+nMFe8fiKW/VnMcUKBFq0bniKC/CcgpYbgkU98
	SCO7xDz1+WRUBnlhvUjovB1VoJOyDmr6BAq5rrlKd7PUZNAfVGw8szPHBRnFxVAVtIuwvzuTctn
	V6O73j3DniIu4QvExf6cnI1wzjYR0O3h/HvajqkFXgZ4uPGDWl6cCBO1Q45cecgXU0TudGK0Ae8
	hFnMSMJpgdV8GD+jDhSWQkbqicis9BH5CJCLpIRP0b3qjBqYNGPpPM5Hc15LVL9C033VWEP/Hmo
	9OJmQ5x1w85+SjTO6lG83krE2M5hhEBch0onWWrvKK5YE35F+g7q+6PsuIbYQ5lZ85sS0BJndhF
	aFa75D+bz/LqXXFKZ+srWv15ANkEnbg+i2RLtbX/7XAWSmm/Gy8MX9NLauGPOqTo94TNluYdFee
	DoSabVY2uFccMvswRdc8uA/+XXBxxfR8rgB6jHwl36wjYcBRKQ7K0fpNWsNOqEC/NWaJwKi2+MN
	yfL4xlRVN0Z5fq7+2GXxtUvN2vn2FnfqAwy9GvJyUgcK18DLq1Yc2DsCYUs9F1D+sroN2anTwpU
	GUzckIrQGfW7v5F0/P1NGnXlHvKZhTwNBD/ASYBs5ZoE0x+7IDAY6Wtf2lNtruR8Y0zulfo/SHf
	NEvNlgakskI6wCkXsJdWK1Pid/0mUrybZ1W/n7mduMGl94eJy65Y5DCT9igR7ML4waCtorelIGn
	VIV5/G2ok=
X-Received: by 2002:a05:600c:3ba7:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bd9e0b0e2dmr60719995e9.9.1797559332088;
        Thu, 17 Dec 2026 18:02:12 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28d98sm83603645ad.19.2026.12.17.18.02.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:02:11 -0800 (PST)
Message-ID: <47161558-3330-43fd-ba43-a41c57db507c@clyso.com>
Date: Fri, 18 Dec 2026 03:02:07 +0100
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
Subject: Re: [PATCH 00/25] libceph: EC direct reads, pool migration and EC
 pools over zones
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Thanks for the series.  I rebased it onto the current ceph-client
testing branch (52117d176e39) and tested it against a vstart cluster
built from ceph main (0689d850668, which has the pool migration
series): 6 OSDs, EC 2+1 and 4+2 pools with ec_optimizations and
split_reads, a replicated pool, CephFS and krbd, on a KASAN kernel.
One problem, in 21/25 (split sparse reads all fail on current
testing, with a fix), and two rebase conflicts, in 12/25 and 20/25: I
replied to those patches.  What I tested, all on the series plus the
change suggested in my reply to 21/25:

- Data checks on CephFS (EC 2+1, EC 4+2, replicated; buffered,
   O_DIRECT, 4K reads; read_from_replica=balance): no bad data; direct
   and split reads both taken (442 direct, 432 split in one run).
- krbd image with an EC 2+1 data pool (read_from_replica=balance):
   fio crc32c verify and O_DIRECT reads of 4K to 4M; 20482 direct and
   3641 split reads, the image reads the same with 1M O_DIRECT and 4K
   buffered reads.
- krbd on an EC 2+1 pool: 64K O_DIRECT readers against full-stripe
   writers for 30s, 3251 reads, no torn read; split reads that saw a
   version mismatch went to the primary.
- Killing readers (SIGKILL) while their split sub-reads wait on a
   stopped OSD: the cancel path of the split ran 20 times (one
   sub-read cancelled, one already completed each time), the split was
   released, no hung task, no KASAN report.
- osd_request_timeout with a stopped OSD: reads fail with ETIMEDOUT,
   later reads are fine.  umount -f while split sub-reads wait on a
   stopped OSD: the readers get errors, no KASAN report.
- OSDs killed and restarted under readers: 21011 split reads, 915
   sub-reads got EAGAIN and their reads went to the primary, no bad
   data.
- 9/25: with one OSD down (noout) the 2+1 pool gets primary-first
   pg_temps ([NONE,x,y] with the primary not on shard 0).  Writes and
   reads of objects in those PGs work with the series; with
   is_primaryfirst_pg_temp() made to return false, a write to such a PG
   stays stuck until the OSD comes back (more than 10 minutes here).
- Pool migration of a replicated rbd pool to an EC 2+1 pool with
   ec_optimizations, with a krbd image mapped (read_from_replica=balance)
   and a writer (write + read back) and a reader running through the
   migration: 423 writes, 82609 reads, no bad data; 24 migration
   redirects, each resent; the watch moved to the new pool, a resize
   after the migration reached the mapping, and the whole image matches
   the expected content afterwards.  A client without the series is
   refused by the monitors while require_min_compat_client is vampire.
- A client without the series (testing as is) still works against a
   cluster with the stretch_zones osdmap flag and EC pools with
   ec_optimizations and split_reads: the same CephFS and krbd data
   checks pass.
- rmmod of rbd/ceph/libceph after the runs: no KASAN report, no
   "objects remaining" from the libceph slab caches.

Thanks,
Xiubo
