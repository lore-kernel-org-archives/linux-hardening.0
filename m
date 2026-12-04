Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374963;
	b=fodWjSwBYDnRTo02TzPU/xh2hVbpV2dddKgfqbgk0Wy/irx5pJEZtqPzE468F0o0AhUx
	 2JxLrtRnkPNTws1qgY8fDUDhQqj046rc3UQjkLOHJPxrMD0KqIl3EqIqHUnzqgv2c8eOy
	 3fjLQKTSTBBQyiUOm0GKNidH5e1WW1PsjPkLUJrt+QgWmR++c5zjAFmei7pAfM+FKmc0y
	 jTai2JIp6blm6a3UCvNc2wzqxMJFavjTTUbxjauYEhgRd8ax0vl17f/BsqddrqeHniArH
	 ByzMX8HsUSaQWBJ8vZbL1X6Vat0zNmEWufQ41lQjMEZZ8JPtdthoza/hgxnmRJ3ZKwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8lQ9Whe7xrfbkm+ZJW0W6f/qzif0KgMKcvfnK4GPquc=;
	b=FqDYDAJ3QnouOX1J6DuuNGj4IHn+kBbAbdR5zw9Yklw1n05JNQr/titTgeNIbkdaq4uP
	 kJh5AxJhznuMQa792U+wZoMwo0HS9S8mS+Wzes2VbXR8hwISWDO1CqHblQ2Z86eeTeA6e
	 ZTD2LjDq3JFBimlG1LnwM83QYq/3X2wcE6r5jxsOCVTBTwmTv3YvWTtrwFSqE94KOQXJT
	 FNBhw2TE0xwjwWSdhMFiVenwT3j/wr0UgpULKw9hNDYq96qZvsb37ZxnyjIVV2LZPpZWu
	 v+xfHtEvdGLHXOJfGksgUR/bq5g6s/zmj996WOJaE4RnhqkR5dexedWqY1qsUi0ubFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTlCkpc2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L5WGdoH6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCFB606A330
	for <linux-hardening@vger.kernel.org>; Fri,  4 Dec 2026 09:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCFB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTlCkpc2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L5WGdoH6
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45H8Gi3647530
	for <linux-hardening@vger.kernel.org>; Fri, 4 Dec 2026 09:02:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8lQ9Whe7xrfbkm+ZJW0W6f/qzif0KgMKcvfnK4GPquc=; b=fTlCkpc2l2MPLqWh
	9YZ5IHjcdMKQirYeKHmo/swxCxMOzZcs93/q7b8XEJdxCVUqlL0lWbTYABkRtkEw
	t+098XoDr+edQUa6hAHd9IPuFtcxo5FzzlVE5is8u8Nq3rGa93H5pa/i9/T+5ABT
	dYg0mD0rlT3W6WP94JfP25L9pzMVwuxedxEPfS3goaIFamsGqBRNnPV4QVNs7TMs
	+3tcBqx1/tMdGhgaQQsqUF8rbNpqbC7JGgsGH9OJPIRpdEotvlbhodoNDBnLzNyq
	9ZlLzja4MSU71I/uDUMF0sz/ixWYdoBGQYT7kEtXQK9wABkSkm5fbGg1UsiIMC2e
	BTpamA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w8p4a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hardening@vger.kernel.org>; Fri, 04 Dec 2026 09:02:42 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8dce0e7a873so822581b3a.2
        for <linux-hardening@vger.kernel.org>; Fri, 04 Dec 2026 01:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796374961; x=1796979761; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8lQ9Whe7xrfbkm+ZJW0W6f/qzif0KgMKcvfnK4GPquc=;
        b=L5WGdoH6LfDTB/u0m6K+Np7IkrrU+i7pVXSXu4/sNrPpAXkcrdLOTVAmuCGynVHcoF
         emFkGoHKo0aDh4kQLvJ1bqq+7xvEgAZZYpZsXH/7PZSlvoTkeCLpcl+6/mLFB2Um99kD
         lFvq82B2wmG+Uzh5WSKDpcRua4iDTxR8Cjj7mbfbqr5SwVVLQ0xIcUNBRoB76S3hM36c
         L6Tw+sY9PG0/KmQsYqzAWKMmge06ZhviRLk9Cmqhi7GEAnQXY02N+U3WYYDXOQRx2zi0
         3TdTyHSnl0nEVO9HsXN5obR2a7aR/pqRRAZdW5lfpVSKx7jUpWgvI67nrqD4wS+kQgOG
         8qWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374961; x=1796979761;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8lQ9Whe7xrfbkm+ZJW0W6f/qzif0KgMKcvfnK4GPquc=;
        b=q+ZmgjfqUsYe6TxqVaZoHqpbZfzjBB6d68swSlu9ZggptmQuL00qUOs4Q0X/9746ra
         38qURB2W/5zx9vLJAbzMIftonbse4UZrFqok2ScTHavEdUU0gYK2ws8pxMYBk4VMZMSx
         gE7X+jWNKISNUtRJVcaWaPs3VFpmLl/az8a63/XJKdYDycPh3Vi5bTTwejGwTYY7R5f2
         p+xGYA+muNs45stNvzhL/u8o3GtkSRBr5dmzq0oMLFTjpdbpAN640K4t6syz0OD8Et3Y
         jYuxpgLNLLT2gHbgXvTDoUmAM3obEb7VCGxMwu99BF8RROz+1lzz2WYj/Jp5ckz8VQcz
         rfsA==
X-Forwarded-Encrypted: i=1; AL+hErHbJY7768t4V9RWDGijtPv5+7Ce6SPMrfrwrQjM6uNsyspRJvL3BAtisCG61ngpfc8+VCV8WyCADl8rwV2KWio=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ySsWGaaF3Qmhasem8BvrPXphkFhEG4P24lz+z4pLkfLEzNsSu
	jACqn+hNZNm2EF2XPigDQAdCCaAEkH2EGlAGuDEUQPDAcQcmmzXgIKFjXaBm9YNLR/kbeOXwODx
	VPy9MAgK7j97JnwnY58o2ycI4Rz87f4E1iF5a1HzqNUZzLu0e3UGV1GmoEYwWBxRTkJVOH+g=
X-Gm-Gg: AZFdTZeZlMo+PEcI6KxidaYjbpo8ObBl9nN+9tDQZ+fq1H/yPYARA/a04XSByXOaF7v
	ey5XAxolRJSvx05HtKMtLXqyIqPIDaZiu5MJqnRwFCRLcls4/03NXmA1/C0RwM2Ju2p/++r+8X3
	AuPvuDrcbtpOKD5+Dze2A+hvxY41qBjmK8ocslstnKeuSQpBY497KYPwuCR+EY2JyFu4KGw3jtf
	OpWpti7LlVSXsXSgkSA/7UKuobEzbKkyYwyIwc8LyzjXJQuVOTfXXlKiZD2/2hYMewV/HJqeNiO
	ZiE11jgJ9qw/2Bu2KBq2LUjas68pP40xVQVIqWPglKprn8L+i6ctdIZfHYG6y2jlrztlgD1Jg2i
	GKIoLDk38sBkriZaYOeHnMsMxvPtG9edaHaMmI/FZZPpL2/ZAH/eipoEUdBQagiuBiplAxuopps
	gIyTyMq/EuKvzOoz+nftp5qZ+pv8hY5Me+s56sFE8Ptg==
X-Received: by 2002:a05:6a00:3cc8:b0:898:22b4:c8b8 with SMTP id d2e1a72fcca58-8de2a0a322emr1358372b3a.3.1796374960806;
        Fri, 04 Dec 2026 01:02:40 -0800 (PST)
X-Received: by 2002:a05:6a00:3cc8:b0:898:22b4:c8b8 with SMTP id d2e1a72fcca58-8de2a0a322emr1358340b3a.3.1796374960193;
        Fri, 04 Dec 2026 01:02:40 -0800 (PST)
Received: from [10.133.33.37] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1083306b3a.48.2026.12.04.01.02.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:02:39 -0800 (PST)
Message-ID: <68bcbadc-bade-4d7f-b7b6-abd801c00677@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 17:02:35 +0800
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
Subject: Re: [PATCH v2] cpufreq: Allow a terminator after a full-length driver
 name
To: Anggara Putra <anggaraputra87.ap@gmail.com>, linux-pm@vger.kernel.org
Cc: rafael@kernel.org, viresh.kumar@linaro.org,
        linux-hardening@vger.kernel.org,
        Zhongqiu Han
 <zhongqiu.han@oss.qualcomm.com>,
        Andrew Lunn <andrew@lunn.ch>, gregory.clement@bootlin.com,
        sebastian.hesselbarth@gmail.com
References: <CALo22m3zGuEk3++3g4JNrvH8OcGB0C+j1PLBmKPgqEM4TsnVhA@mail.gmail.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <CALo22m3zGuEk3++3g4JNrvH8OcGB0C+j1PLBmKPgqEM4TsnVhA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfX/9bDjTWdbAvp
 nrJGDg5kh1I5dN/NJRMhmdczp8CcX/oSjLCcCIJvu1/zFqJO8Ps3xfIfadBjbUuV+WDA/HHD1Uw
 AZ+O7Vyaq9paWdPd4m78KfZl9Ez0wp/cIo/9uCZSIiJRO1y7w6Dj2ikb1iJ6yS+u+FGcLwa6tS7
 csWI2nhVPcgFklV8UaIdtx+Fi7xM8EemBcxNDoEPjRrE4stOzaAt9/4ajyZhe0IZi5c1RjkNUSD
 89rpoxFFALMjhwecijjiUPEHNOwjf3TNtvm2zArSeBVBNceOCcNkFWKhd6Ju2SJ/EZ4cu7gOZMC
 LU2wWa/yAXkU551TRRqo6bvAfL34zSXcLE9w1CoAGhv2cDQ1/6qzpLWwBL2gLw56YELpCLeHKDQ
 7qL4mAC77qYeQUu0Ygz5Q8hwMmCvhO2c56S9P/KTajCqstD6nB1GyDyYW4dNnRYGWudcjJ7heMn
 L9PD5z9nJHuLHhEcxYQ==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b1281b2 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NEAV23lmAAAA:8 a=pGLkceISAAAA:8 a=XJyBG94cM_d8TyVUqCsA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfX/kJc0uT+JWAh
 GEE6+Itznt7Y3xyJspL/Gfg3XaQDNDFBKB9qdLO3jLAxUoCjWBwzUWa4rYatJbDprEx1bC/qBpa
 WrFBbnZNk3/SNgKuIKe/t3nBmq041pc=
X-Proofpoint-GUID: RNLwSyQ02YaZ_Ldz0jnle50XLTRiiOfw
X-Proofpoint-ORIG-GUID: RNLwSyQ02YaZ_Ldz0jnle50XLTRiiOfw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040035

On 12/4/2026 11:47 AM, Anggara Putra wrote:
> "kirkwood-cpufreq" fills all 16 bytes of the driver name. The
> scaling_driver attribute formats it with %s, and its 17-byte
> output limit leaves room for only 16 characters and the NUL.
> 
> Reserve a byte for the driver's name terminator and use sysfs_emit()
> to fit the complete name and newline. Governor names keep their
> existing size.
> 
> OpenAI Codex assisted with the patch, commit message, and local tests
> using the public KSPP compiler diagnostics.
> 
> Fixes: 2a4bd9f0db24 ("cpufreq: kirkwood: Add a cpufreq driver for
> Marvell Kirkwood SoCs")
> Link: https://github.com/KSPP/linux/issues/374
> Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>

1.This breaks CONFIG_RUST=y builds:

error[E0308]: mismatched types
    --> ../rust/kernel/cpufreq.rs:940:15
     |
940 |         name: Self::copy_name(T::NAME),
     |               ^^^^^^^^^^^^^^^^^^^^^^^^ expected an array with a 
size of 17, found one with a size of 16

error: aborting due to 1 previous error


2.It may be better to fix this in the driver rather than in the core.

Commit 4b972f0b04ea ("cpufreq / core: Fix printing of governor and
driver name") already describes the length:

"Arrays for governer and driver name are of size CPUFREQ_NAME_LEN or 16.
i.e. 15 bytes for name and 1 for trailing '\0'."

And dc559aabe2d4 ("cpuidle: mvebu: Fix the name of the states") fixed
the same issue in cpuidle by shortening the driver's state names.

Renaming kirkwood_cpufreq_driver.name to e.g. "kirkwood" would be
enough, but it changes the scaling_driver value seen by userspace
(though the core change also alters it, by adding the missing newline).
Andrew, Gregory (Cc'ed): would that be acceptable for kirkwood users?


> ---
> v2: Restore the tabs and context spaces lost in the first posting.
> 
> The Kirkwood driver and CPUfreq core built for ARM. In the rebuilt
> driver object, the 17-byte name field contains "kirkwood-cpufreq"
> followed by its terminating NUL.
> The scaling_driver attribute was not read on Kirkwood hardware.
> 
>   drivers/cpufreq/cpufreq.c | 2 +-
>   include/linux/cpufreq.h   | 4 +---
>   2 files changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 4332cb1..a6885e1 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -841,7 +841,7 @@
>    */
>   static ssize_t show_scaling_driver(struct cpufreq_policy *policy, char *buf)
>   {
> -	return scnprintf(buf, CPUFREQ_NAME_PLEN, "%s\n", cpufreq_driver->name);
> +	return sysfs_emit(buf, "%s\n", cpufreq_driver->name);
>   }
> 
>   /*
> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index be1eaa4..0f6c0f5 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -31,8 +31,6 @@
>   #define CPUFREQ_DEFAULT_TRANSITION_LATENCY_NS	NSEC_PER_MSEC
> 
>   #define CPUFREQ_NAME_LEN		16
> -/* Print length for names. Extra 1 space for accommodating '\n' in prints */
> -#define CPUFREQ_NAME_PLEN		(CPUFREQ_NAME_LEN + 1)
> 
>   struct cpufreq_governor;
> 
> @@ -353,7 +351,7 @@ __ATTR(_name, 0644, show_##_name, store_##_name)
> 
> 
>   struct cpufreq_driver {
> -	char		name[CPUFREQ_NAME_LEN];
> +	char		name[CPUFREQ_NAME_LEN + 1];
>   	u16		flags;
>   	void		*driver_data;
> 


-- 
Thx and BRs,
Zhongqiu Han
