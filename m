Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898597;
	b=uD+KAEm+fn4uB9cd4Wrs6br24fz8XfHsF8VBDARnMi0/Uktekv2IsIJ37KY8fAXvGUMh
	 IdqKXZWNohYQmXEbTmh1SFZNyPzBFmLhs5A8ggUYXbuz9RZynqiud+ap2eCZ6CSYzjliJ
	 53WVUysmFfzIYDPsgSU6i9svLXB9sDkyCJOl8CP27neOpZ+WkW+2c0e4wPgOp2kZFJtLw
	 47udhTtEvLwU5C0TJudpymgeMZUYbUs8QyOIhHeKrGj/fEnezepuFT4y+0MLb0kv1znU2
	 URJ+ElZjOkexbBj0lXzilipcHu7f6sCgyUPNA+ma2oOTCUAQp4CHhEjhFLCa6Mj6XrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898597;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=WZzZ+r61VdirlHzYoxaSk9i3e63XQ1vt5m86cDWyqi4=;
	b=t03yhI1bNS0V8MHBJykiAtvp8lWqAx0esjiMyX6iAOvHlOY5cWu5XX8wUctFSE8DHVwe
	 cABgvzuIboOTgKcI6fVvrOs1ek1NR3m03iD/7dMM6GvO9iUNj6StueMXbO8PJVN7OFDTM
	 46fXjzVtcA+hpEMAEY9/cmmb2yGe/pKGZDmF8vZik2d8F+DCK5Zi2xwZryAMm4euyEczY
	 XIBaKXIXquFeOK4pCwK5FCAvOouOfVgxvn1AkxGCOPf2mrnmy985f810a5WDBAQEe0M3Y
	 nid5inUMlHtGwIMFBBBmytIDnK6UnrR4mIO18vIz/kM1GjP9HmcCcsMwOAhlB4wA1+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=embeddedor.com;
	spf=pass smtp.mailfrom=embeddedor.com;
	dkim=pass header.d=embeddedor.com header.i=@embeddedor.com header.a=rsa-sha256 header.s=default header.b=sjajbukB;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A850606A31F
	for <linux-hardening@vger.kernel.org>; Sat,  2 Jan 2027 14:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A850606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=embeddedor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedor.com header.i=@embeddedor.com header.a=rsa-sha256 header.s=default header.b=sjajbukB
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id juz2xVYC1L8PEjzhMxdmRo; Sat, 02 Jan 2027 14:03:08 +0000
Received: from gator4166.hostgator.com ([108.167.190.91])
	by cmsmtp with ESMTPS
	id jzgMxkGGCUSdIjzgNxwvoy; Sat, 02 Jan 2027 14:02:07 +0000
X-Authority-Analysis: v=2.4 cv=foPcZE4f c=1 sm=1 tr=0 ts=6b39035f
 a=vY9Mjuda9oMEc2E4Cx1x2A==:117 a=vY9Mjuda9oMEc2E4Cx1x2A==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=7T7KSl7uo7wA:10 a=6gVrcd9FczAA:10
 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=XNv9DDC6XnLvDnlu4hUA:9 a=QEXdDO2ut3YA:10
 a=2aFnImwKRvkU0tJ3nQRT:22 a=NWVoK91CQySWRX1oVYDe:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=embeddedor.com; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=WZzZ+r61VdirlHzYoxaSk9i3e63XQ1vt5m86cDWyqi4=; b=sjajbukBCR9U
	uAd7oiXoGsW1t0FCVTa/f7OJpAaBGKMJyikBvAKnN/Cv3Po8mLBWnlMbUb8pXZbSbpBR3sxVA+1xV
	BGKYtrAlkW/He6XJqC0Bit4qfjIQn1x+jiPmGm+9bypC/NP2P1EgUWR7Pr9rvX4GXvv6GBn5oCT47
	H1gEkr7hWLkjROaOF7owf391qK20BJ7SyWzae0HODttRjeMftGSxUIJFmoouKsqYcLulbp26l/saa
	DAjaC2cXtJ/veZgMuaYSP8tazHUsiivgtcZV3HsUPfuzIpQFaIi139Yv56wfo8O0j4ML6MfI0ofaQ
	C3PXmfyJAqwiqoGUYsl5Ww==;
Received: from [116.46.67.117] (port=37888 helo=[192.168.219.100])
	by gator4166.hostgator.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <gustavo@embeddedor.com>)
	id 1xjzgM-00000000Oc9-1bEM;
	Sat, 02 Jan 2027 08:02:06 -0600
Message-ID: <0db6c1f6-ee03-4775-b911-30c911750ca2@embeddedor.com>
Date: Sat, 2 Jan 2027 23:01:54 +0900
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
Subject: Re: [PATCH] ACPI: APEI: EINJ: Set component_arr_count before filling
 the array
To: Muhammad Abdullah Maaz <krnlbash@gmail.com>,
 "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>,
 Hanjun Guo <guohanjun@huawei.com>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Shuai Xue <xueshuai@linux.alibaba.com>,
 Len Brown <lenb@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A . R . Silva" <gustavoars@kernel.org>, linux-acpi@vger.kernel.org,
 linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20270102120814.28206-1-krnlbash@gmail.com>
Content-Language: en-US
From: "Gustavo A. R. Silva" <gustavo@embeddedor.com>
In-Reply-To: <20270102120814.28206-1-krnlbash@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator4166.hostgator.com
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - embeddedor.com
X-BWhitelist: no
X-Source-IP: 116.46.67.117
X-Source-L: No
X-Exim-ID: 1xjzgM-00000000Oc9-1bEM
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: ([192.168.219.100]) [116.46.67.117]:37888
X-Source-Auth: gustavo@embeddedor.com
X-Email-Count: 2
X-Org: HG=hgshared;ORG=hostgator;
X-Source-Cap: Z3V6aWRpbmU7Z3V6aWRpbmU7Z2F0b3I0MTY2Lmhvc3RnYXRvci5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfN+afgInr0vaMlvsjjrRpcE+xHAXdXz/sOXUZi5Vb6FGOHklWQhpaO6xW6B/GFaaehv8p2Ro3b4XdmhEzghfcX94MTm/eK3X1ufBppDDRpSylFVl6cyx
 Rh2HmAciqY71yKZZ/BKAv1fORLOOZzVEXmVn6gevf/tOkYRCUkWBSDgpdzzEvbrWUzvfwj/2FY9aNPTBXj4Bb9pF9fz9LeccRQj89rSUQ3Ubq9V44A/aNSFw



On 1/2/27 21:08, Muhammad Abdullah Maaz wrote:
> component_arr[] is marked with __counted_by(component_arr_count),
> but __einj_error_inject() fills the array before setting the
> count. Until the loop finishes, the count still has the old
> value copied from firmware memory.
> 
> With CONFIG_UBSAN_BOUNDS and a compiler that supports
> counted_by (GCC 15.1+ or Clang 22.1+), an old count that is
> too small makes valid writes get reported as out of bounds.
> 
> Set component_arr_count to max_nr_components before the loop.
> This matches the size the buffer was allocated for. The final
> count remains the same.
> 
> I wrote the fix, built it with GCC 15.3, GCC 16.2 and Clang
> 23.1.7, and tested it with a small userspace copy of the loop.
> All three show the false reports without the fix and none with
> it. I have not tested this on real hardware.
> 
> Claude, an AI assistant, found the problem and guided the work.
> 
> Fixes: b47610296d17 ("ACPI: APEI: EINJ: Enable EINJv2 error injections")
> Signed-off-by: Muhammad Abdullah Maaz <krnlbash@gmail.com>

LGTM:

Reviewed-by: Gustavo A. R. Silva <gustavoars@kernel.org>

Thanks
-Gustavo

> ---
>   drivers/acpi/apei/einj-core.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/acpi/apei/einj-core.c b/drivers/acpi/apei/einj-core.c
> index 947f32812..d1c8c2a16 100644
> --- a/drivers/acpi/apei/einj-core.c
> +++ b/drivers/acpi/apei/einj-core.c
> @@ -594,6 +594,7 @@ static int __einj_error_inject(u32 type, u32 flags, u64 param1, u64 param2,
>   			v5param->memory_address_range = param2;
>   
>   			if (is_v2) {
> +				v5param->einjv2_struct.component_arr_count = max_nr_components;
>   				for (i = 0; i < max_nr_components; i++) {
>   					if (is_end_of_list(syndrome_data[i].comp_id.acpi_id))
>   						break;

