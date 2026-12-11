Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980059;
	b=OoZWpCRLE/KEW9d9ymvRfQSFhYKzBOCvpxgqU2qq+aKv0GnfxT1NP/Zexl41trJcgXXC
	 zDxS/RXNp3nJToAPjDlPaeapZRuHn/2MwgXJiqKhKWhJZ06Be/W/0F/NO/08g/BfLwjOW
	 4BlWnv5Nijhl/epLL0coZtmLZuAWgv91PvvG/7QHeNHDWJTkdx0cA/q+89M44MEyVXPhX
	 lgGfzjCpl8pnlAtfYjQjX9LMwCtxFhRNnQT0zizMujY53qvgIPropgQ4hw2A715sZSIWr
	 cNHWKqhGs8TSahw1+td5ipOhosL3despdNY80wbFov9rIfPNVg4OaG+c1aRauwg4b8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
	b=nJJuTY92UI7SXM7wOIhya1oZ+3/B0Aaon7zgjzjJa8HP/2SxcEzUmoiTR2WNYVH1RLKE
	 e7cdIVvFQZlkiX4JXwPt7pgFv7vQ9uDZtoRpVxeITGFjV7jMABkDeUqVVuwVkPnx3SlDn
	 V/QQnVfMJoxQfdoQQ6QTG4MqN9tXlwBdOs2kXKf/oPRKclCguza04gs+6R4ACDVY8OHzh
	 0StOuUOHNLudYNu7YKQG+QmQ6v84TJCUw1Rx4atQc7II0hNj/rxgvFjYvOzgXffTSA+Di
	 JZdPryGW3J4LA7o7Kg8endpN3PzRRTIeebJ5LtfhFl8u5refSPcEiCIEQuCMJqXa0rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlFvIqFg;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB35606A31A
	for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 09:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlFvIqFg
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so517306a91.3
        for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 01:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980059; x=1797584859; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
        b=WlFvIqFgkbo8g9gflKmb0j3GLe56oE+PKtakZHSLx+DZZRzXlKSGoXsVhGgVO2P96q
         c07uTWtEgJ8V2P3UWvlZh0SWVrSlpNME/ajhTJrfbJlTT0E0pSy9OAJEQVUyDDEmXPDD
         u4zX3yUjy+FKZI5qoWDUspSVcjfL7sQR3x6D8JVHNkXaXu2ucwGb42I45su91iYGorD/
         Y0roC3U1fa16IBOd0ce5als5WGPnh5jf13QFTrcwb6U2fGfE0ZK7yMsB/fnz5hnPvsCm
         F2j/tgjFDPJQeW1jrgx09JFi44LeNxxsiPUbkHONKi91GRDULBh6HitEBA445/oe2S95
         jVbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980059; x=1797584859;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
        b=1bmCr3Idv0zHhtT6Tnxi3lXzpZpLnXf6lk2evblQ4RkQREQHNfUgwzQ9UMFYzi9Ea2
         EKosX/cDSCKdklZ9jsX6MZNxfb6Uy43bXUUIXJARX5+nvfVTax6UeIWqlY+uFrGgOwYd
         0ylb1zqpPGjdNPse3qWlRyb+aO3LKilsj/EVFLHC6UjR4JJJfyNQ+zd8QgZK+wD0iJGg
         Q1ATJ+FSWve8Q3ExhlnQysK8qgFcCT2+YkeUv72ip6RVnvaHDuLmATaY/cJe755dCneA
         +hU5ed+6cFzE+vpvhfCYqlVLSB2pWO4OQjp904zqDvpqLm0vX4W8GFCUWT0h+4pSEFaY
         X2rg==
X-Forwarded-Encrypted: i=1; AL+hErFtXxKjmB6PABN2WcRqq7sYOffe6rK5yiwVzV7shiOBHoKYIJi7pgkQxj8XinDzT8kRjRFjaZbAG5hsijZLE+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPSJYs4bKHyGb292Cl2Y6QzjQ8DtpEP8wWlXhp8edH7zptJGD+
	kNrpbunQRIX3rFrh4jb7Zndrn5r8b/HTG/8+RWGAq38GbpeIkPopj/8y
X-Gm-Gg: AZFdTZeC0fh7yE7wG4U/yPsj7H8tyAhk/XPuAGwxXSlEuVNuW0eHavIVts/OaqYomRV
	et9OlaF1uDLbmQAu4gzJjAmKXa3f9bQQCXn8T/69Sd8jAF6bVWsyQH0wl7Lwkp8trxQ0yKKWv6n
	q17MNLT/3myZVTj3N+mNqsEajtOYxeFBsFdZbLJPNOme8Y24XHTM5w7lPQhXKBMaLsOMT+dnqut
	ofc8BredpoYA0v4uQRTqxHG60jlwAirmnGrV4kkuaqRn9KpwYvBNJOk5m+Py5gSR+zAAQKElLj6
	239sfwech1PtDThvWeGMy6QyhqYtjXxqfC82t5xEPKTvysPacHleor1ohvWdCMnDKF3RpQ9rA2m
	SiBLM34Pru1emV+CUxV+5NEkSEl0YJs4nV7JNnaslye+Mvhf6q3K8MtQ7e6AAHbw1+StsRvEjAZ
	1LDfX8ajvlTz5frpRZLRv9aMTSoBbfJAX3oh5OqV4gTMzG/R3E8GWChsqZsHB+eHVkBxpeWttcV
	m+0Bdw+8xVYmdeLD4GEn2HicHSXy3fAF2TgeVA/6M+gu4HmxwDnluy92D7oezKNQnu4GtNMOTCD
	nDskr0YoiPQvqqdDoWeQJ+yYKGgOkzxx6tHiPpcc/NfAe+pWA01Vrd2NFpjzwB/F9Y/y+4SRomp
	h78HC
X-Received: by 2002:a17:90b:2d07:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b8ba838391mr1741486a91.58.1796980058819;
        Fri, 11 Dec 2026 01:07:38 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc40ce49sm1595012a91.3.2026.12.11.01.07.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:07:38 -0800 (PST)
Message-ID: <998b5d01-bede-4f4c-8278-53515a75e2cc@gmail.com>
Date: Fri, 11 Dec 2026 17:07:33 +0800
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
 <ec583a98-9e60-43e7-bd30-fbc52d3527fc@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <ec583a98-9e60-43e7-bd30-fbc52d3527fc@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for the review.

On 12/10/2026 5:02 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +static int ma35d1_pdma_probe(struct platform_device *pdev)
>> +{
>> +	int i, ret;
>> +	struct clk *pdma_clk;
>> +	struct reset_control *rst;
>> +	struct device *dev = &pdev->dev;
>> +	struct device_node *node = dev->of_node;
>> +	struct ma35d1_chan *ch;
>> +	struct ma35d1_pdmadev *pdmadev;
>> +	void __iomem *reg_base;
> …
> 
> Would you dare to reduce the scopes for any of these local variables?
I will move "i" and "ch" into the channel init loop in the next version.
> 
> Regards,
> Markus

Regards,
Shan-Chun
