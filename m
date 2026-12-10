Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893071;
	b=SiQr157lFA8TXzgszqN+kBJ+5LASc7SUWpCxwicNiDSKxnOR5NA9DP8C+rm1pBrOXEf0
	 qd0gdE3zRc7C9T7PtaCoFjEU0VZI2KZxIP5klk2cGJdHUForiIWYw9KtML1yOJKgLid2e
	 AqdH1qqS6iT7upclgdmr3VakDj6uBxpz/u7DLTrnnS1+3slVA/IZD8MBwl7sWEslKyPJw
	 s6Li+WbkHK9LOndJUnBokXkMd5NXx6vlKrQZtAhgcyvtwXV7yhReoyVGpVXcIMowwfMfE
	 LvilLVc9GKJNBa0ZtVDu6CnkUsk1zbT/91Hil3vBOTtTtvkUiuOMkn77mMILOwolu2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
	b=O4VfeFgGGeZDY2GKriq0Qz2RbGDSHdn1+JnyG3OEm9Wz7DPoUdVYjlzUHFvgfYgqvJlz
	 Lkucnlx6DVn3A6OZ2psP8vqocpI3rNh6Dugp+iCIO9Yfz/NjG677iueFWREmvQXQdJg9o
	 Ewu5YhwT+uFRCDSEWIHSuyfFas+3gO65NTlZoAFt85TgYX1oo1SDtHJWw5uoKHN1awmC1
	 dx8Uk5kQRkQMDMaH/6BT1TVuQVCaggCdZJtd/BXRo9pyBYP9hmTJsWvam+fNvptwK3IN6
	 6JF1s+RyqWsmcqujdLB0dYA7NsmofH9kJVrS87haKXFxjA+lv7KSD96q3Z5okeetDNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4acA2x;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16331606A32E
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 08:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16331606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4acA2x
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ccca948203aso884463a12.3
        for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 00:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796893069; x=1797497869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
        b=fA4acA2xiAhOGNG0t0uVARSY/apnBW9Y/RB5UdNP2KXzTrp4F7zu5VAsmnSlcCQZ5p
         1NA7vpkpb0G/7N1aU7mejOMfLBX5D6jjlQAi4NZ02db9cSBfBW80k/E1SO/uzfDyAVTr
         tQEwItDIkn8LybOZY/Turtqiiybnlceih4ajZHfDWu9vN2Pk3kA8nk4chIniuEZcPO3u
         eslxfZ/rttFTqng/8vcttT6hZTBms2hxHqN4p5Y2mwSJNIdW2PD/l/Ee2Icg+1onBo0B
         DkJAOC2JXSWIhcp6vc9VQtp/lS/iHD/Q1/i7mSN40EyuOhQUB7k3IGt24ChXffDOxR/Y
         MjDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893069; x=1797497869;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
        b=hfLpOnkf0uU9I87GWOpvoUqcJk++uUSnpkkORw/HVXE7CxcoRPXSpxbCFJ1okVI17/
         RVTEOKvLeZwt1xtIIPbtbyWdLD8YeruzdlGonx7XpKyHjSZcfsuimn8/ci0yqbUqBC0F
         O/D2F0hap2ityT73ymCU+gDdCUScqt7IABSUxWf2MpSf8vc9FGTbHW1d4CD5z9EwcSqk
         z3XCp8oWPb2+2M4DLO2Zu2IWdGswnfvd8rs2+q3rzsw9SlBSplhDgk+J+0RgmQXtdWUA
         +C8OYXkmpUrVsTVIY8VYcQ+V/BWtmhmJZiEL1XH1dHpY2TxdPVzUnc+t+IQv3G3yUiKY
         +1Yw==
X-Forwarded-Encrypted: i=1; AL+hErFk1+dFPRS4ZZJt/Rs0VshjEwpyRw5fOdyILSCGK1VDLikuboMCxvPwAPOA1WfVn9GH/M4dAdiYntW5ThEvaTg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN0zVnbWxeqcYkx5PNQsCeL4F6YFi7AuzBM8qOKOv/3ssBjmfX
	cjMC42NFjX8W927Gu4z4qktGndNMD98TqoG2dXXHfVhE10jA/VwfTDg8
X-Gm-Gg: AZFdTZee4TkAqu8CCynf4wrEgfXhADLHlOVcqcp5TtLPzSKBXgN1DUEhJQi7KX8xRJO
	eN0s3oy9e8jM5iyVd76g2bcv8V9xeZwammrK1dglx1eG3QaAUsCCtQ3aBAwdGhy12pJXKMvdABM
	eCzr+E8e0Y8AVw77/MaIPe78LdtvscngzL6WgipfEMbB/6V4706fiTGo1HMH+ZyfX45U8RR7g0D
	L1tL0JLd6MxaQetkAvLI1Ljyr+jcY7Dz9yw/quYhDGTuF3kea4TPzaA1iu3ZwiIqTr2EGs0MvN9
	oSaYi188mAyj/JA5WJDhOrxBAdGP12M+OSb6lm7YGwazKLep1kSe84vGpj7rh4GHze8bdmfL+JD
	usHt30RjnCe8mmLjHCX5IApgLiKdvVRqk5V2/L6P8tCFrZ4sJsyohmyOLQqGbn3DPse9c2YYMeR
	rLetW9rrvL9PMXEVdWjn/ASWuppV+o667Z+wl9S6xyrOOHrx6PHgRMQjH/amQ4XotxnUQikKyDz
	mQV+OZ8S0jiFhIEVatP1ltCO6W7UIyAwP9QnRCweCzSn++F/voGHUJMIhMrkPnJjj/Pk1eiO3ak
	eE38pZsUakl/baFdG6GgwNH4QgJuJSrqXfdh8p/EWXHMO6xGZr0m0j0U5mutmSjjNSU/2xacLAR
	ZbXmK
X-Received: by 2002:a17:903:2289:b0:2ef:d99d:479b with SMTP id d9443c01a7336-2f42c545725mr52109265ad.56.1796893069237;
        Thu, 10 Dec 2026 00:57:49 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f434deb6d6sm30091985ad.56.2026.12.10.00.57.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:57:48 -0800 (PST)
Message-ID: <0f485390-98d5-4356-ab0d-21af4e7ba0d3@gmail.com>
Date: Thu, 10 Dec 2026 16:57:44 +0800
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
 <b0dc032d-fa43-4f36-86c6-117af5cdcd74@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <b0dc032d-fa43-4f36-86c6-117af5cdcd74@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for the review.

On 12/10/2026 4:44 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +static void ma35d1_issue_pending(struct dma_chan *chan)
>> +{
> …
>> +	spin_lock_irqsave(&ch->vc.lock, flags);
>> +
>> +	if (vchan_issue_pending(&ch->vc) && !ch->desc)
>> +		ma35d1_pdma_start_desc(chan);
>> +
>> +	spin_unlock_irqrestore(&ch->vc.lock, flags);
>> +}
> …
> 
> Under which circumstances would you become interested to apply a statement
> like “guard(spinlock_irqsave)(&ch->vc.lock);”?
> https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock.h#L642-L645
Thanks, I will use guard(spinlock_irqsave)() in ma35d1_issue_pending() 
in the next version.
> 
> Regards,
> Markus

Best Regards,
Shan-Chun

