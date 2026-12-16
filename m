Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441910;
	b=d4o9v56Z+vy1tPEJLiu/g/b+G5wWKcod6RwUZJpmyfmHIuEkYSNIZr34v/yTwSpHGnll
	 mPPiIRVyYUk2OT+6Oed+NPwfRhsfCE+RlzV0HQczdd71CVGmO0VL7ewg6Z5K+NAaW8Vxr
	 /wzPM/pU/hc2euC+Oze1fz+PiU9nan0NR4ItRwKYZwreG7jK7/06XS9PIsmKiaatiQ3JE
	 UIvmbw724wWHR2qo403dTjLejg/OY7zrd3itoHoH6ESUaLnQlDwupqbmXx2yEekS35TPY
	 3rcHl+5Pk5zdCoqCxeU5Mxw3+iWbvBvgbMptM1eGs/PuAxGcY/yE7mZpRNgRrS3VQ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
	b=5EPf24B+MUC3tiCixpCLetqtPqa9h1fi5G9jzE1B51SfGj9D1iOlwTnzI8LPzGD9cpvU
	 WjFgCtBBGZWTH8LoeaTTVto1b0jWjF8U0naLRVWVm+FRmd81YbRyYuu9QPHlA4vbgrAdr
	 EHsRjHQ/6KNZ2ZBx/pGINxvxbUeigPdqXrOZHYVFKhCv2I9nqVJ2Xsjb3l3YROm4GARtD
	 7avtTM23VEKjfIdlKGZa7IeZBSU1HBwx0xsjZziOF0u83wqTCtokURpE+0jDiGvH0qFk1
	 nrf/HOHm7CCdSkpWELeFp1NwQ0SN/rJuGnUXKHuRi7JEyAIiP0zu3eGtSTG70ww0MSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGko4grJ;
	arc=none smtp.remote-ip=74.125.230.135
Received: from mail-qv2-f7.google.com (mail-qv2-f7.google.com [74.125.230.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB25606A321
	for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 17:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB25606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGko4grJ
Received: by mail-qv2-f7.google.com with SMTP id 6a1803df08f44-9243f3868b0so2442946d6.1
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 09:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797441909; x=1798046709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
        b=eGko4grJCfSxiOMkoFSNDH13lcuA57ETuO47lZTaTxKNVeyjzLjCOL0myqkdhckQXU
         8tD+SWDB6YdMQqMCXQc6wzQACnSjCnOX6vv2qRP/8imbJoA2pnRPpYhFkYoQLXvfppMQ
         DV670PtCwM2IoQ3bag9OI5w30SCkYjUaQZR2oy/6bwwgGasoTzMZiwNkzLzOAAW0Zm9z
         ZpfsYa2U3zPK1lwrJyuldH10zZbZTQejEPOOxptP49pvP+rK3lNNOqNalqogPHoqtkhu
         7ZuUD327yWoNv+sCHm9C6vr0qAfAnOogGEgJYwPQx1+osS9xpOJQwdmr+Q+nh5Eaxgco
         zz6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441909; x=1798046709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
        b=fseA9EBPuS+pSojRpKJrj0BSQs8FKTzz7fKyQhIOMPSxVkMM2aOX5zEfm+16/qh2Dh
         gmlR+2Q2adweBe/dssw2q5dzWVA/nF9Y1iel4O3hQkRYO8U3e4J8AQPAjnqnaX+TIXlh
         fjo3d9ndYDK7lGr7hLGtW6jSFWV7esg39EAl5hpUZIyuE8Z8whTECNUStKAlHYe/VyuJ
         7RzrIG77Pw75Q+e8t8pEzvi/aTi46iqHKh9iMlKgFFAPWYqI0NVWF7y//dLIXRcVIiTq
         99IsCge/Bmc2iGcYdVVlv1vnYtFZCLtBm9/Cfu0MM5/g2ojrwOV+qTpMEXKHzy4RhoXC
         c66Q==
X-Forwarded-Encrypted: i=1; AL+hErEtsW5eoLcJ367RwXzoCA1kxZUgHaB4drw3rJL8WbDK5ozhFDsuCR/WV8gpNARfyMe6Kxz0F7FP6PWlBmQJ5EU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH34GnoJP6a1fgx9EcpHmd4kbYM/iotx5ml8mb6dxxYmqzeQnAg
	EyDIQxG06//ZqAprl88gRwhRR9uFlLI1HDP7EIQTwG1+TWnBt9I2JmQ8
X-Gm-Gg: AZFdTZed8jWTekSaK51cpkHVoNZW9Z2xNfvFVSZJVI0Px7EyTf8VvrmEtZA6JYrMtuI
	MVvW97eoseWfT+CTGD//f1bfOVadFM1hVQlUT0nQQ5WxARPpvizVfltnKxOpZG/5UxFpcgC+TZo
	RPkr6SpYqBDCNVwDdewKwFcLOFtfn72lf2rf2xzMVFaHsUcZJZIeo3FtQmKjd0wsTsYdxhVp8uE
	2eAePqfWPf8rtXJPxCwGNdM8KUiL8wIIKbzvRBL61dLbjQmPUlxV7N7CDoNgOijB2HqUcid7fdo
	+LZxp56U79i0cYFpMgRyOs7Vgt5JGAuQA6kMRCtCJ4EhAGxO7ozJ+LM9PAWRQ773oG5agnt4PLj
	gm72eH6SpaedW9tIkwAKh7dOas/zrTXSnHZsOJ5lttD7jjClRJmW1qsybwL6geSchgOPlIi10OV
	a0EWkU7RXFhZFxVAyBByZ3O0KP90mmrOEgDrzQye+VeLIrfRSEbLtRq7/yuqNMiRwkazWtxvMvT
	qlzct223yuPRUxRb2LVs6i5bKUKV2OOBfiZ6XT6+7XCFsIMCV0UnaB+dYFaFdWluU5oXoKaby1I
	ikQcLf4qlF2AP8XxBrOBtloFTPStr7/KAxBVjZxD82b7anuw2GEN8xaAmwwgX/6jvo0cbd0K0aw
	TCw==
X-Received: by 2002:a05:6214:3f92:b0:921:d4bc:944b with SMTP id 6a1803df08f44-924358f2fe1mr54683256d6.43.1797441908784;
        Wed, 16 Dec 2026 09:25:08 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3959sm23232496d6.10.2026.12.16.09.25.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:25:08 -0800 (PST)
Message-ID: <fa5decd2-ee3b-4591-abdb-036fb13cb077@gmail.com>
Date: Wed, 16 Dec 2026 12:25:06 -0500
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
Subject: Re: [PATCH v9 00/11] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@suse.de>, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <68e91edf-4b52-43f0-830f-75f6fc30785b@gmail.com>
 <1709ad56-de03-4e2a-be4f-71a0891fc9f5@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <1709ad56-de03-4e2a-be4f-71a0891fc9f5@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 12:13, Hannes Reinecke wrote:
> We need to fixup nvme-cli, though, as I've now added the 'kxchap_X'
> sysfs attributes, and dropped the possibility to write a key description
> into any of the attributes.

I can do the nvme-cli part, unless you already have plans for it.
libnvme already links .nvme to the session keyring and finds the key by
its name. It only needs to pass the serial in kxchap_host_key and
kxchap_ctrl_key.

I will skip v10 and test v11 when available.

Thanks,
Martin
