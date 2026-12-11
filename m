Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006583;
	b=U9sKOAQGgjIRQnkOafqeNcC7gw/6a+CT9fvKyYiEMyTZpP0TEvSD0zZHXNo2xOuYTdN/
	 hQs4CQrKcU0+tF9L6KfUMKgxoMoXhzy0HfhomScYga6R8YtBNgBB8C8yfKi8ULNX34M8e
	 flz7yYwfP7tzdNfELTnbPR3m5va8n7DvuBLzE9sqTUlnVqfLPa7FeMUmWvC0ov7lJrINA
	 ZGnQd7SjNH5CoDbQFPHfXy778s2LDC0vy0JWebKaMLE58dOltVmoOuTDjz/Z2H6eeJKy3
	 N3Qw4XPE9JTraVwaCAZcn6cypqjE3rK7VB47V8eRireZm3648ffgVWACyAkAuuiQJiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+blxTaKbmTxdHg3FaltMf296XX54d03qD/42Yw7HdRw=;
	b=SfhUhywAJwa0TR9DfpTxekpk7tOcg9nNVFCco51ww90CDM3wnvOkVCzrmc4TR5eck4rg
	 LQjGP5OvoYvl0xUV29fdCU/7nCuIinQBWaxxCAvPtk23Y81bJufAq3vIbGIGKXS23ypWt
	 MIJwTzAO1YTiEyudiWUKNT7913Sk/iNRi+WJ/CCCOeRsIRnRzp+s2+jSZC94hSH3aU/ui
	 YLmzxm96QNleZJ872Sj4LtQ+9QBIIC50P5wwMSNADv8UiHF5e4ID9fXmmd1adbXzeA6iV
	 zeMXNFFz7NK41Z5RFpQbxDgPmbUAZP1yDVd90hiubM4l8CGnvhY1MyBAFV3Nny3NS/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cTyh4wef;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E25606A31A
	for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 16:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cTyh4wef
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so10244675e9.2
        for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 08:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797006581; x=1797611381; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+blxTaKbmTxdHg3FaltMf296XX54d03qD/42Yw7HdRw=;
        b=cTyh4wef3/+9IOilXmFqfrYaUMTdkRa/5CNaU4J0psqZ9+uHAbFE4gxwMJDsCnJlWp
         +5Jk1nvhmXri/t7MXtYYKLIofETb+VbttAlHc+iBJIZ+YJTEx7b9ehUV2lDCQ4hLBIhQ
         Ajci0l3P2lvJlYWwV44OZD5sIk1TKClblPMBSmKLx4yybR/5wmQwatXBmSsIjZ+w358M
         ENau1ABgQB68IklwPHG+brerFAoF/Afil96VaRUAj36RMa6odZbTkDh+x4rBLQtsfIv7
         O1fhp2VPfHdZNdn/qkRHQvELQqtxWYPZ49lVhVim4RjpYXOVA3MWVDKauf5klTaG99kQ
         04+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006581; x=1797611381;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+blxTaKbmTxdHg3FaltMf296XX54d03qD/42Yw7HdRw=;
        b=K5crAH5fDwk/QOoIBGH4dVb/l/MK0IqzqYjEEj76J8SLi24HS2z7r2jwQCUVF+q9Nh
         Evk1D1DchGzU2t+pYpLOvmD/Drg/dylAYfCO82UyW/EfIKFDtjIsoK8C9JHhGJvgTNxX
         7kFrRmE6EeSVredKhJWX95zCXZ0EB6hT8IgfNVRWNYT2AjFRiOFQgjeBRzZkMlx6fjtd
         8QGcqGkmOoozPYLcSsxlR/JQSftlnQ6EEptBUD9DNGv5E9RWqVwOMbPcbLSutMA7yh1t
         YSLCDybdk8SREtlZv11wLr0HmQsnmwEuszQQxR+N9t3/MtJxRUCBK8XZvJoMD1ZqtEVr
         7K0A==
X-Forwarded-Encrypted: i=1; AL+hErGEG9eHmSUZc74eAzVxbBs3LLzf9HYre6wyPDLoSF5bwy1ytti4iW8I3zLiZkfuN7h4oX9b2iYpk0gQ129eLfk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ozxHvEmRJeee/08+CmvGA09pJQQUtL1sEieEHk+vYz+0JuxOh
	j+ydz1aCAIe8w/sz82vIrd/yqK4a6n1Q3wN2nfQosyJL08a9eRNn3yHJcxdFzdrguZM=
X-Gm-Gg: AZFdTZf9UfufsdvXW0jLpDdZb7O2CEFEY4j1e5jfzJ/b80d/qNFyb3IcpM5VnizSvx4
	iIHVKRyupfdx7LAxZa/jB+SAkSFNHppBDkw32qdStNlSTqM+YX4Pk76GV2DtAZ9RC9o4AAq8nJU
	g9KtnCmK/gtYzUVmts4/keqUvlv/GUQVRQ+tq41xYj+W3/KXbFcQKxAK1FgUv+I+X0m9RuODkWI
	SgQy373nmqdD534fE1rUtzI5jX49Ey5Kc0WpLcLzXNrPN1ABhP3ydE3kdxfiLgftmulsgDWnNOq
	Hlv2mhyPx6b6Tg1x+KRRQqa9lv3NwiRHE0sUMVd+DTkeyyS19xmddjAy/kEYqj9HFTvlnxF6JUR
	57rLDbksQrEk6qa8FpLwKZtrT6HYbDGIobYq6UVcvvRlVmbtxnEo1K6TzMtdIHfw3wZZQnYAbpI
	oGwuYRZA4cCZTGiA5LorrIRPv1S5/CjjAMnArhG61Nz6f0t4gqbu36TyYKq33KU1AwM9J2vrD7y
	FwEGDuImBupVzq2ZRFEIMZEqiF3tnT/lGDAGhEejWD3n6PdihL9eKcgDsTzBzb59mIlrTlMQ6ac
	h09K78JZ2gixH3nYKjWRHPrX0Ro4gry6LmlJYQ==
X-Received: by 2002:a05:600c:6995:b0:4bb:d46d:a400 with SMTP id 5b1f17b1804b1-4bc27a47310mr64536645e9.25.1797006581309;
        Fri, 11 Dec 2026 08:29:41 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bd2esm7108966f8f.47.2026.12.11.08.29.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:29:40 -0800 (PST)
Message-ID: <84b1f79e-b57a-4ed0-aea5-54b678da4032@linaro.org>
Date: Fri, 11 Dec 2026 18:29:39 +0200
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
Subject: Re: [PATCH v4 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox
 driver
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Joonwon Kang <joonwonkang@google.com>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Brian Norris <briannorris@chromium.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 Juan Yescas <jyescas@google.com>
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261210185604.v4.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi, Douglas,

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

A few comments below, none blocking.

> +/**
> + * goog_mba_rxq_send_data() - Mailbox send_data op for RX queue mode.
> + * @chan: The Linux mbox_chan structure associated with the mailbox.
> + * @msg: Unused; TX is not supported on RX-only queued mailboxes.
> + *
> + * Return: Always -EINVAL.
> + */
> +static int goog_mba_rxq_send_data(struct mbox_chan *chan, void *msg)
> +{
> +	struct goog_mbox_info *goog_mbox = chan->con_priv;
> +
> +	dev_err_ratelimited(goog_mbox->mba->dev,
> +			    "%pfwP: Cannot TX on RX-only queued mailbox\n",
> +			    goog_mbox->mbox.fwnode);
> +	return -EINVAL;

maybe -EOPNOTSUPP?

Either way the client never sees it: msg_submit() treats every
send_data() error as "retry later", so a refused message stays at the
head of the channel's queue, no tx_done() is called, and a blocking
mbox_send_message() only returns -ETIME after the timeout.

I think the core should fail messages the controller can never send:
keep retrying -EBUSY, plus -EAGAIN and -ENOSPC which some controllers
use for a full queue, but drop the message on any other error, report
the error through tx_done() and a blocking mbox_send_message(), and go
on with the next queued message. I can send a patch if that sounds
useful.

cut

> +	/* Start with all interrupts disabled and cleared */
> +	writel(0x0, goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
> +	writel(GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT | GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
> +	       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
Sashiko flagged this on v3 and again on v4 (part 4 of
https://sashiko.dev/#/patchset/20261211025619.3129204-1-dianders@chromium.org):
the startup ops deliberately don't clear MSG_INT so pending RX messages
aren't lost, but probe does, acking a message the remote posted before
probe without reading it. Clear only ACK_INT here?

> diff --git a/include/linux/mailbox/goog-mba-message.h b/include/linux/mailbox/goog-mba-message.h

> + * 2. Queued RX mode (google,rx-queue-payload-words):
> + *    Exposes a single receive-only channel backed by a hardware circular queue
> + *    of fixed-size slots. TX is not supported (send_data() returns -EINVAL).
cut

> + *	  completion before sending regular messages; violating either ordering
> + *	  requirement triggers a one-time kernel warning and returns -EBUSY
> + *	  from send_data(). Setting @init on a non-queued mailbox is rejected
> + *	  by send_data() with -EINVAL.
The comments might let the reader think that the core does something with
the failed, but it's not the case as per my goog_mba_rxq_send_data()
comment.

Maybe add a short paragraph on the overview and refer to it from both places,
e.g:
 * Refused messages: a message the driver cannot accept (TX on an RX queue,
 * @init misuse, wrong payload size) is a client bug. The refusal is not
 * reported through mbox_send_message() or tx_done(): the mailbox core keeps
 * the message queued on the channel and may still transmit it later.

Cheers,
ta

