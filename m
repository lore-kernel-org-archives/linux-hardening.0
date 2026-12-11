Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949364;
	b=W0S6AdaH890DV/6/uOm/16uqyayYC+5XZvpnS3Ld6MYNOL6F7USxY+WbEes//xWPQLVH
	 MncT9cgty14otRHiRIwCyAeyS/pL9ekq5X/XjURiuMEVY+XJEywyUjyYtJjR7s6XCUOLM
	 9yTWg70ZF/cD462x2yEs4n9/5GVBgehWw04skxoAt6XiyQu0Aq4imNtvYJ8fGD/Q9Jk+e
	 1CvqTIrt6DJQ4Np4pL4mD6fLdzysfR+yRZazdhJ05LWXdSmvlcAlDoIfTOZYbe3i90try
	 HLPbNCt7JLyxGfzvdEI7eS0pkfY+/JzSTitDR3u3aB3GmJZkfaLEzhi5waLAzZuIo+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
	b=HARWsUBTZD5wcDF7FKIhfdkV/ZobqnYRQqiPDhaasNfOZhTUqW4PL4lRGYvx/aKzqPqD
	 KSAPSy1FTJuXDZTl6tBX8YZi7L/UsvRzM0LwYq7g3p4fxbMrC96PMLEzU/GRYCEBSi364
	 e5YnA+u7WI+EtPG3Ue5FlKSdh/KHVaPuQxh2eaJhErcPnESpTmJGq9YMsJND8qtAHIYf1
	 q/T6+zJu4JJ2T4gEIjInZzKOsW1wfY8m2gAYX40hzJV35bwSTG+6JQvi+lSamh8yE+VX7
	 SJC3BzDJxahNwhrhOcEOyjGFE3TSJVSRjv8fWRR+R8Ev4rtjEppRmW4mZv+MATS15gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5O1DZNf;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF41C606A325
	for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 00:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF41C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5O1DZNf
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0918f9e6cso490345ad.1
        for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 16:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949363; x=1797554163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
        b=L5O1DZNfnOZM6MMlGDX1dlQ0CwDN22lmfy2XFOibIGpF0DophneIBjiqyzYGdro5TZ
         UtTPyyufZqkDOO7uQ+7KSMOTh7wJUMmevXL7r1bKWv9eCStoEiPfW4M6bl6VNk7Hjmqf
         1AGzJhqGe6bcUkCSDwIREgU8ZnNWuikZm3KPYpwPtVjOHaoGNy5ggegxilsMSTo9HB8x
         AXIZvKISEz3vuBpYaeEE67ZFni491VKzaHJV7O5s861v9bMU03TYc7Akj0tVEYWb0XJr
         L9NxL9QjLvRZ6X+s7a4IHshuby598povsaABWBcpBskbY6gPlk//wZsyadEy+85pDL5M
         Z2KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949363; x=1797554163;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
        b=kJiTsOPCD85VO8OHkQGFbXS+nYPPCz66i40kntigfSyEAeNfsswfZKLKf8aRL8l6Pt
         aHUI4rAUSyXxtoauMoAa/ouAB6++NYuChHNV+oDoKoCNM4mBb2anMbYwdW3CNu+d/0RM
         moRZyC9sxDteBVFxkQSfDWreVk6PaZ+Td7yKIEPcS4/lD9kUKZk6VNhZ6ObGSq1YJ/X1
         oGlQp7nufeE+2mTnHuIlF8GhNp1Ziw8lgBuGyOhyd5AfPbYxupCzGXKvg2bt4JO84ww4
         suuDd6QLl+6AVpgnz+uanvOU7mezCnHPbH3LIZAYNdu4DXg2a1eNaTYEl+yscBhLKZnO
         Nyuw==
X-Forwarded-Encrypted: i=1; AL+hErGAQgmdxRevPRX0dNa/UUcOeJwH/lQDg8DuRfTbCr83Y9AoC/Yi5McmXwtlKU+xzttSg8w3JQ2aKL8fLogtFj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2tjZpaLQT+MGFST/j/TK15iRI5lnhVY4N6OC/IgDXbWK6Jo4I
	dPTAh8zNoPTdGHt7gii0cY6149o0bIdhtKhFSCar0138D+q3jShIYQARlE5ISY56
X-Gm-Gg: AZFdTZf2s2QVB81Lg6D5jD4X3Sa6phNERrHAosBH7KoL4uaIkrj2b12Q5BAJ0JB3TaU
	sA/HADVqLV5Pc7AW8zkjH+qD0JlXy0OiEtOSn1ixMSM4zrOFeAiQctlhsPYJtD/nG99FrKkeM2c
	WpG43qOtLWvPsuOkSuTwiAdb15dQBpyVV14be2CM/zTzGJjPdP1+92tSU8A8XK5DmQUSoMEwwVh
	BFSFGsisvU4iK4F7R2wZL3VRRjWagItWP93976txM8Lop9CW5nqE99Tw53q631nAqxibx0kEZV6
	hUbuhxk1P6GqMnxFr/KJLYuj7y/hQjjIM3v1E6uGRuo9JPKF9zFSAYJ8oWSPGYVeukJ6T8cMshO
	MtnM4VYVIGZlRvb8MYLyCKgu3sY3Af2o0n2Po7xSBa17jctkwuhJmL6nP4RrCQSZK7G8vIzgrUu
	UH5vQCgl/EvAnViOmJUim1/D6AjBsa4b/SnvLvWmk8EGPqZBu7hHO3/Usld4aoqcBiuRyUGBIyQ
	/1T2gjx4LxVgl8UCVwN4G53G2kzbx4p67L5Pqm6GZV0y78t1/gvXx3BphEFMIuVLYHkOmA2dSLh
	M8W1PPgxOy4tV1sfdE9yVeRzG2a0zITMhJBAKy+EcmfMOqavskMa01ywTSG5HBE06oj2VZxA/Xk
	OyJtz
X-Received: by 2002:a17:903:120b:b0:2ed:1b26:2bf5 with SMTP id d9443c01a7336-2f47ba082cdmr9454785ad.44.1796949363221;
        Thu, 10 Dec 2026 16:36:03 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990e57sm3495665ad.33.2026.12.10.16.35.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:36:02 -0800 (PST)
Message-ID: <a61cd138-8f71-481d-afe8-fe17357e7342@gmail.com>
Date: Fri, 11 Dec 2026 08:35:58 +0800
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
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
To: Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hardening@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, "Gustavo A. R. Silva"
 <gustavoars@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>,
 Kees Cook <kees@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261210000342.1841100-3-shanchun1218@gmail.com>
 <795c41c6-03a1-4cf8-9de7-4caffe07ea33@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <795c41c6-03a1-4cf8-9de7-4caffe07ea33@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for the review.

On 12/10/2026 5:20 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +/* PDMA registers */
>> +#define PDMA_DSCT_CTL		0x000
>> +#define PDMA_DSCT_SA		0x004
>> +#define PDMA_DSCT_DA		0x008
>> +#define PDMA_DSCT_NEXT		0x00c
> …
> 
> Would any enumerations become helpful for such constant values?
> 
> Regards,
> Markus

Thanks, I will use an enumeration for the per-channel descriptor 
registers (PDMA_DSCT_*) in the next version.

Regards,
Shan-Chun
