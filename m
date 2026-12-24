Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070478;
	b=CbnLh7e4I/XuA00oTwM/tyy38l95Jogq5lDnngOudFQE0E6xd8dfM5p1/e26EwcSzKM+
	 gkU+3Ia1nNCpmDp3Rb9wieBA1oNVlGDV3mYoB0KNCodXB1XSn2IGQVv2vr9wea2x4DBQ5
	 CXmqjOBSr4N9oUcxcDNb9L1uFVlAL1zRcDeoHclIvcYsNVXkNFlPdvdJ9BKZTymjINbi5
	 GsbyKxyvvpGFru56qGBJ49LPxOIxmNWh3vWfbZLY3qfpbPtbPQL+/pHBEqgjTVK7ntpkg
	 VVoSgj5oW50rRMo2GAdtBm7EsS0eTcSa6NdZKZXJRez3eFlzFe0mAdX35mXbyRgUhbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sDAUsVEDwG9bTvuP9SH6cc3mEPhAn/3Mi34S9O36K78=;
	b=DrWw1k2OEQ0Wzciv6TDmb2M0Gm72Y6T/PEUWZn/uFzOI9tbnpdbQJjEj88TJioJWmb3f
	 J6EE9O+FiW9rK5hYXAmTw9SAIykrEFBfvlsrT0JJgC4JVKdHastu4/wlKcPkWPeDrUK7x
	 jm5Qw+m3ChethYQtt6Ew5OqKRyALxA3BmNLHKgoX7pJrJLfG9Y1lQNzUnyFVW3sqItJZX
	 mSe2r0x79zIuR6TLXnh7KgJzIQGQKjNprOD3ZrWXGVKQQyJKE0LGzZ4CsgSJ378BGC+Xf
	 HT7N+MMqx28lc13PXLh1g+M/I9SzwvBRSl/FsZAfIXtkfzFoPdzucqolKmEFxa1A7dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="q/0EZCmp";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8A2606A31A
	for <linux-hardening@vger.kernel.org>; Thu, 24 Dec 2026 00:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=q/0EZCmp
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55995a9ca3so273227066b.1
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 16:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798070477; x=1798675277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDAUsVEDwG9bTvuP9SH6cc3mEPhAn/3Mi34S9O36K78=;
        b=q/0EZCmpQ2jv7xErWwyG1ZwHzW+ej/iiXqYWHaLAFpWpnYAf+/axoAjN/PD7WvFan0
         UAWDih54pgkCGdgkqpfbJgD/EUm2u5gV3paBIMogLMPyWLhg7LNQlT96Z3w4XYB+VHDg
         BryLbye9dp7gdulfAfbr46kfUj+3dalhNBuUQKURPvb3P1JlX9d/FxXQkPTmPtNsJDhS
         0k/W2j3IE2OxaDCWLv68Yfqd152GosFfAFfCv/E/y0kgHA/kk40gub/BeoDYcl6avG35
         x+6g+FBlqxEz3hpQabdPL0Ldkkyq8raD3/jtwwQLfvCytrVZHUxhERs61qdN84oaJcHU
         sYKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798070477; x=1798675277;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDAUsVEDwG9bTvuP9SH6cc3mEPhAn/3Mi34S9O36K78=;
        b=L/U66cTMNDyPm/Q+DgnmwbJ+JeDvfGOMvfSHOsO6UrCUAoxnES779TPw6FJggH0CCZ
         iDwtnK+rBhvmGbs1mT52YKCrC/Sxzc2OZ5jv13MEiX+HeEdUhsQSxbo/UuPj4nQbzZAg
         s93KzhER8Jn3B7i5eHZp7Taj+JuJUbxVdZf9BNtGMaOkcDBvVaDYbmFzvPqF6v3i1J8N
         6Flp9ETy8ZBDFLO8WmOq2K7O+iU7eHI01zdKnOJ1oYinEUbKNi33kVE3qUyjw16tdxhk
         4x28qBqSKrPIOwT0sMIZ5wpaidkvwOJWIbkTzCx/D+MHmR0e7qle5zLOndlETFLA8wi4
         SYbg==
X-Forwarded-Encrypted: i=1; AL+hErEBqLXZWGG8QYu//9vj/9tzUYAvh6WzTGAXDhk6inoZZY8Rcc2hkeTOy42Z7Rez2GO0Wvenc4qlYBv49ymF8uc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0YHrL8i0Os44jjh+AYEWPSak8IXtb1CzELZKT0CgoSEeSQIYY
	DA6lWlhBWTVs06CB7plE8pnFhvf601ZSUgsSWBJmygQkebhK2I8xp5Du1o9QExXMxvg=
X-Gm-Gg: AZFdTZdkka6My1dMpGdPiuutm8b2aeSOw1hEE9Cvkxq6lOU3c/DOWQuiO1hzzqfwrtW
	+O8lldV3rPVjtZWYKny883l/UeDDBfCAG2XV8GKllu2iolGGdjNwC70aF1xN/i26/mLEZ9OgFK9
	KmPbwTp8o2rPSap4xU/HnYeEVI9TXiZOBNOcH2jno99K6d2VfVOSfXpc8vZjWVrQwa/7yAKJgMf
	Mlz+4mVszVZ21q5UXMEf79SYDKg66evw2ngtrWuHqoMe6cgM4zzHg2l2k90q+xV21u3qfiDmuKW
	y4csiiYM+kpS/5UXDiBJ8K9V0gKunUSBiUyHglI39RAqEoYrpCZrcY/SRdWiPAnz53JKcpSp5iD
	pvIy5zaLW1H61npDKUshZJarP20r0rwhaiaHhI7wPGMt7qu8b4GLHe7RhVuGiv1cas81YxMLSCA
	hELbqnpyL5WiKny1UXnPuHwcuZTWSt+Tlg+Qpi9WcXQcyTUKGFeFO6mX7jxUDW8d3CFF26RAxr7
	EhDd0PO+4u6eVQ1gZEuC9iUYlwSpLYFxTrpZIlfe/hT0WERtgwchoV+qNmyacY8m6fDFfXn1s0r
	ML8rRR/BP4PkG423X4NWEon0hXCvA5FqpvHvyw124Ka51ovA5GsOPyA4q+WQt9+HKuSOEJRGebl
	bzdmGf2wJGcQyeAgr1EVlZPNaEOV9RkBpEo8A+FhvQtBFv5oXKeTQmj6Ap9EncEMHfbyWC3gTYf
	7+zxvRCiuX2sAaXcETtlaXP6jKltak
X-Received: by 2002:a17:907:d402:b0:c58:f229:450e with SMTP id a640c23a62f3a-c59ea957352mr482869166b.46.1798070476263;
        Wed, 23 Dec 2026 16:01:16 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm11895989b3a.34.2026.12.23.16.01.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 16:01:15 -0800 (PST)
Message-ID: <b5f02341-34ae-4ac0-980a-48fa82336bfa@clyso.com>
Date: Thu, 24 Dec 2026 01:01:09 +0100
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
Subject: Re: [PATCH v3 00/30] libceph: EC direct reads, pool migration and EC
 pools over zones
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Tue, Dec 22, 2026 at 04:08:01PM +0000, Alex Ainscow wrote:
 >  - Patch 12: a watch or a notify follows a pool migration again.

Hi Alex,

Thanks for v3.  I tested it on a KASAN kernel against ceph main, and the
watches follow a migration now.  With 6 mapped images and their pool
migrated once:

                                              v2       v3
   watches on the new pool                0 of 6   6 of 6
   redirects in 20 idle seconds               24        0
   watch errors (-110) after marking the
   primaries of the headers' PGs down          6        0

There is still a problem in 12/30 though: in two cases a delete that the
source has already applied is applied again in the target.  The details
are in my reply to that patch, so please don't add my tags to it yet.

I also ran these on v3 again, with no bad data and no KASAN report:

- CephFS (EC 2+1, EC 4+2, replicated; buffered, O_DIRECT and 4K reads;
   with and without sparseread) and a krbd image with an EC 2+1 data
   pool, with read_from_replica=balance.
- O_DIRECT reads against full-stripe writes on krbd: no torn read.
- Readers killed, timed out and force-unmounted while their split reads
   wait for a stopped OSD, and split reads while OSDs are marked down.
- Writes and reads of PGs with a primary-first pg_temp.
- A replicated pool migrated to an EC 2+1 pool under krbd reads and
   writes, and a CephFS data pool migrated to another replicated pool.


Feel free to add the following tags for all the other patches:

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
