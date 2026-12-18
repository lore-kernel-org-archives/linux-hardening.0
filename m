Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559229;
	b=vHVGKAg3wgHZIuwOEsYVJ2mUdb+cep/CX6x0sab8Ly6YdFt8PPgHl5C27Qq7WI2vnbiA
	 emMpXYX/Y0NXr+/6dJs2AK2coeecEoJr2Da1731i3+nPAn+xhPO/i1WSR5CzpoFYVM9UR
	 ARLbQytbv7RcnfUBLxuwuKobMlUX+Tz7yj8Oy8Zzm9BF6Zb6Lt8IDHezYfXjFXjJ9VER1
	 LgE7H6/yGvoqjkcP/aq6llAc2trPxT/JrLNpXy2bFSmK07mApuChJ08EMtgMOPFW2cFbO
	 N7gxy/D9mtrzZw+mAfqBXpQsEqILXWO1gKh0dRytwENo/hmNHr/MSVMHguOkLacQB8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Bj8+Lc2gLBEz94KYzLTrJMK1/WCuFXboZoG2ybWxsts=;
	b=kzhwMyX/iS7N+CzrsRVOoc4h8jk9jUrLTyGgT7+9QLHSvswmVfDNDzOjs5oVKnFFR+jy
	 oF6Wjoke/8E//J7hYTZon8LRtkCWpWVY3ZmP69LnF8+Q1Vpjhw4QQhyH3StJyjrqPujGC
	 uK4bZD4IrhqmTYjOpo/mnLmLSr27N7hEWNKuKlwaCYEabobCasu4l7Gy/gKPcazmSGnqJ
	 TYPAhvqyr3qY1NHadcb2MODb9X63U/jICBPZDKtwdb1G6f+1PMrLEn9EP5k6fO/V0z93M
	 xH6n0PWHYo43f0AeYh8bPwCk4S+mpn9mjwJtOLeF7El7KZx6s1lQNwOluv9i8c2Cz9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=IoZ0+3Fn;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C018606A6A7
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 02:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C018606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=IoZ0+3Fn
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so9948855e9.0
        for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 18:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797559224; x=1798164024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bj8+Lc2gLBEz94KYzLTrJMK1/WCuFXboZoG2ybWxsts=;
        b=IoZ0+3FnSMs21Keagv5phJ3d+BbLjPDDvbkbSxqg5dRbupXQEn5cLpYphsBRmdF6kF
         VhdDlwWcnrG9tubYctixcH/2O8FQE+0CJheX4FkOyOIM2aJSvLttllh/2TbgGJ62Rxxh
         66r6L5P9lBckIX9pnG3BhUuXp6UMMHPWkOXelqxPp9sS9oJjosFdqtQFm/XFw+94gSMv
         jNZUV7E1ELcvlzFlFFAExZJG1lUcNf11MGFgSdBNQQrR68UInHufTkcQ8xgOBKHRDfz0
         9LeWIDmJMK8uHKM1Y1MVww6/WMC+FYfT6HuCN00kZWKF+hw2UWOZcRcJEglWtfBCos1W
         QetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559224; x=1798164024;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bj8+Lc2gLBEz94KYzLTrJMK1/WCuFXboZoG2ybWxsts=;
        b=vnE2Rzl3YhqqTR+Lu6ZRsVwoUgwpuTcFjlvtRHsxWgTul4W9HadbKICrcGMWegfTPO
         UjGva0zzvW9eO84Ir6Gbz2DFValQq9nGsgnrdxO6qItZ6pQKueFI0OM5A6Ws7DgIFzcC
         xcQ2kWgdHtJ2tEXzO1HNhymAqQNoIrnOc5cbJZGXHjt1ZBEwTcS0GDun1fKwhYjTBzN/
         74Xnh1rGEf2mcsAM03cx8NmCvI6EzLRyYyxL9gDFdDgt0FQDby8sakNQQgv/VEqiqjei
         1NwoY3b7yhayRC5TQrEIG/c7gY6KFiZyz2Lm8Ml+8mvr+/IjF+alib+chUzOZ0JKF2M5
         b6pQ==
X-Forwarded-Encrypted: i=1; AL+hErGWX/wscfadP8Hblzmj/Shb+OLH7TKLCq/eJO6LstO8IrRsEVu4xoIFTsiL9nPqSanyL86SYUepTvNY0GVPBUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8XAnS23VojP6t1IQTOcq9mqb8TsMARTSpiKv/VvVgt6uGLdBr
	IXhpXDetDujfKIez3e0G4W6X2OFYEVoVgp6+Y6E+gKtnHe0XtQcERx7Y5jdP66PplbE=
X-Gm-Gg: AZFdTZcFk3DvpYkvDfJiauBGRiHMXCSg1fA55SaP9GR1VKxE1SGOB9bhmlu6Ms21Mli
	qo6zjvxg4eqh2N+T1jn4nqkChz8knr4xcTRrmFJyo4U6k9xibykcOLYrNnjrchwypfADe0bqmDp
	Cg30K9tl01rUSVCAibCP67iUZ6BggQbJupwerzATLwkX6LgUICjPbVwhgtHPdD7JGutXustPV7S
	q7Yc/btZHoIMfdFD6CiX1FHiQ833bWLsIss7h+TAKILJpzDgzjiubpvq4UjdKZRU6YiOOEVb1Ol
	cB8uqp7/761HNrVaU2beGIo+xkttT0Pqj3xM4tlzIeCDuLAdUPGj3tgAnL75Mrer9BRqhrKWats
	ShYglJ3xZEH1VV+a5yW6qb0jGwAw93ZloLN/p0rumDSSRO/XE5FPPUK8gk4nz3CN/np1OVSiff3
	wyjPC0tQdbgfns4mF1Bxg3YoCPAm8Wy7uKZiIU6x7jUXoc6Ghg7FeWq6abaWK4oLn33hJLov5Ed
	5b9d8YZoRz1RIYefn8j3PIAPLupeHaZJFKSHajO1ztEv8WXzoCoho9SL7YM429s1MxxZp/8kDTq
	WFwyKjs4QeZ7DXtznmP/eIcUu1UeCZsDir01Ljo+DXgdgto7rxJOkph5pc2SAxmkOUyP41zMfHz
	7WGM5ueolNxqulMbh4Pm6X23/NVq4aGCicftTxbSFymPwBsBryW6eBgEWr0IUsFATsCCuwl6xOq
	qYDSlgVmM=
X-Received: by 2002:a05:600c:e551:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bd9e0cc192mr49079935e9.19.1797559223761;
        Thu, 17 Dec 2026 18:00:23 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm1078867a91.1.2026.12.17.18.00.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:00:21 -0800 (PST)
Message-ID: <87756e6d-a6fd-4eff-aa97-758ee40e19d2@clyso.com>
Date: Fri, 18 Dec 2026 03:00:16 +0100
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
Subject: Re: [PATCH 12/25] libceph: follow pool migrations
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
 <20261209-libceph-ec-direct-reads-pool-migration-v1-12-855629aab191@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-12-855629aab191@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Wed, Dec 09, 2026 at 01:40:55PM +0000, Alex Ainscow wrote:
 > -	if (osdc->osdmap->epoch == pi->last_force_request_resend) {
 > -		if (t->last_force_resend < pi->last_force_request_resend) {
 > -			t->last_force_resend = pi->last_force_request_resend;
 > -			force_resend = true;
 > -		} else if (t->last_force_resend == 0) {
 > -			force_resend = true;
 > -		}
 > -	}
 > +	if (pool_forces_resend(osdc, t, pi))
 > +		force_resend = true;

Hi Alex,

This does not apply to the current ceph-client testing branch: testing
has 2e63876d2878 ("libceph: check the target tier's force resend
epoch"), which already moved this block into target_force_resend()
and calls it for the tier as well.  The conflict is mechanical; to
test the series I took your pool_forces_resend() and
calc_migration_target() and switched the remaining
target_force_resend() calls to pool_forces_resend().  Please rebase
this patch onto testing for the next version.

With that, pool migration of a replicated rbd pool to an EC 2+1 pool
with ec_optimizations, with a krbd image mapped and a writer and a
reader running through the migration, worked: no bad data, 24
migration redirects, each resent, and the image matches the expected
content afterwards.

Thanks,
Xiubo
