Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276361;
	b=CP2yQ06Fve9wzPcChX7/qLWyrHUpmkGjIqFNjRc80Q46wSwLM6a/jVqjz/sz7oMqst35
	 hphU69hK6imA5IWajGRIKx9UxH1v6+Xapb1CGOhd4lVQUEpWqCYTBxoK2dRODyYFAU2RG
	 gXB9ophk7Lq7Uac+SmFu1AFJYFOvT3TeBtsvsx/fjiNHPKR8hspfNEhBTTG9bEb0F0x2s
	 70c1QAdvcnNQJw7wpz31aQcBmNZOfyelrTQ6LKSdy0mu/MHJo0ecc1/9cPXxyjGOD9I/x
	 +lAgUigqVlOzmhLIpRE9BKpB37AkzQ3AyT1uD+5Dg77tuAAtIyataJSmeAgc8ZsRUiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nFblm2j+Kx4auxWONWnfVn9N+wpd1UA6eG2Ab9bzvl8=;
	b=G3jUF9K3JTL+kiwIifVdAtQm+DLz23uojPqO9aOPTec8eCcPdYPr36wSCI4/oNBpDlu9
	 YorE9fXYfylZpuaSGdRmG5k3tr4RXpWcAIMVwrxMzhQTeGwnbg7KKsqBYidjd9RcSHT3S
	 O44puEVfiQNzjxgXzPgXUJ9c9SFeKvOWB9u0gBLqgmz3JI4rQd0dQ/CAReAHOjK0Bk44k
	 XgBRjet0GEVZbvYqAYnQU1tfZYqUSTPaNXZZd40eMpYt1NxsvDzqX6nUf1SS8ZStXMNWd
	 gzle5M2GxnipYjfdsJ9c9x90AHHkrv+i0cvsE/5CiQS+q4UxmQWGDs47f9TyDApL+Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Pc4ywwok;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05771606A322
	for <linux-hardening@vger.kernel.org>; Mon, 14 Dec 2026 19:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05771606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Pc4ywwok
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55e785b41fso458743666b.2
        for <linux-hardening@vger.kernel.org>; Mon, 14 Dec 2026 11:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797276359; x=1797881159; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFblm2j+Kx4auxWONWnfVn9N+wpd1UA6eG2Ab9bzvl8=;
        b=Pc4ywwok/PUstd1tjk6zk4aIylbvUBxMWcReseIX6sxF5Lv401RRSpAKNSorQUXKbi
         sWGXeS1dOxw4JVzGlkKd87wyuHlOZjEv79XcXpUnMAjF36nDUwu6gUNUgCy7jXHVwsOt
         dEtI3gH4hloVLWXJXbV1biqH3XPeKxLwhwBQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276359; x=1797881159;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nFblm2j+Kx4auxWONWnfVn9N+wpd1UA6eG2Ab9bzvl8=;
        b=sQTdorPyIVP+M8h+j9HCqri8c69YDOnTZO5XvlONff53ztp1bxy1NOSAkx6Q/Cw1Ij
         6Ni4il0EjsZi5eXHkMVsQAN6mqeHX9xHp97gBZ2ur809bSRLgxmyaq0mw871prhoKlF7
         3x+IU1jyCk7G9H6h/GGKl0X55mcSsE2d+O9/+NUNETWmc5JpV5qyz4OCj/8tVfk1yqYo
         6412T3lCbhTZUGu+LZ4X0nX5fxTyspV5f6wD1lTyHhHEM6APMbM4xeMw+AEFeOxatXrp
         3LdOkCb/FWIuF3eInWjTYCEBeM58EScQcV51NMbJZov3w8FuwRXDrBpqZsNyl5Ff222v
         ZohA==
X-Forwarded-Encrypted: i=1; AL+hErHD/DlQccM0UOIFpyja6qNSVWi+fAIK7dhMo7opkbbCsG95vRlRYwJVp62K6u/E9IdesvYrG17sNQR5E9yV3YA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq9JUtC05xYTPFgP+6WV2qHvwMTtBjATGcDdG3ZgpJ+N45J8m8
	0uLseKrTHrPMAPsP636/Ar8sJZ1qnVfs9Xfj6kOXyX3ki4wFtDZsve63mTeReNe5+zIM5+tKoQ4
	irKJkdzVK
X-Gm-Gg: AZFdTZczr3J+x9BeQZXNFrK1xsLQgVVfZGbJEQB6uiqHsF8eAqIfZe5PH+PjriH20Fb
	PaFJ7Czho+9KRyz26XQyicVkV7i5JMPsBKkV4Og2NUS5T/XRgau7hbKKQ5t/P9PIf6j3o0yYEnM
	9yBl0+25d20D+aZK7j+beAIZ7UwfBEOlf3MLeUyWTzqraGn0tRfDjwRpJAC42PXw5ohMPXdn+ZA
	iWBm9+iE6Pulzu3Vv6hx9ZoUZSsAGkvNSdnHp9HLGiitdrnG93CQqLFgK6r5M+q1EPiyR6B/5I4
	lJlc+XDpNblIiObA6LZVjIrHfrPzWNyHjpMX77nJ2i4BaBKapPzlPuzQTW7lmUVYMMkbDXNH/z5
	ERzce8pVQPIvENyQY+tr8wpTAgUHwnVD48s2Ndgx67ZAtcAB9XWegytqRsEbV+w7yknSWZE44A5
	H7XAe7WTIbw/GSZ881B3OzCmNDd2jjjc/OWQxOG7tbFQe1CTqfF3aNIoA8XXC9cX2jYPq1Z8jtQ
	rIiUiJxFGPpuOy7MOG2/rMnttaIxyEiQWp84jyIK3IrKiQtv88ptGiFlTQ/aPYPDL1WZ/cYtDU7
	9QjbX02uQYSe18vAHHz85gh+u0iWgytjf7Q17FyY+eUFk86voSjx+Xm9LDW/wEQzc80E3ox8vyE
	Qumrsu9X3fxCV1g==
X-Received: by 2002:a17:907:7b8c:b0:c55:e655:2b4 with SMTP id a640c23a62f3a-c564b3542d2mr1803266b.21.1797276359296;
        Mon, 14 Dec 2026 11:25:59 -0800 (PST)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com. [209.85.128.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181710esm218020766b.81.2026.12.14.11.25.57
        for <linux-hardening@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:25:57 -0800 (PST)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so23099385e9.1
        for <linux-hardening@vger.kernel.org>; Mon, 14 Dec 2026 11:25:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEl7xQzUIK1nUaextYG8/Pw4IbGDNF5ZePAlkPpFSlhVwrP4vT3UAOp3OTiMksZXZPpG7oM6/PehIu7CheBVGY=@vger.kernel.org
X-Received: by 2002:a05:600c:4704:b0:4bb:e306:b046 with SMTP id
 5b1f17b1804b1-4bc34d696f7mr150957895e9.27.1797276356627; Mon, 14 Dec 2026
 11:25:56 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid> <84b1f79e-b57a-4ed0-aea5-54b678da4032@linaro.org>
In-Reply-To: <84b1f79e-b57a-4ed0-aea5-54b678da4032@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 11:25:45 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WMaJm+brn6XhR_EdfJ_6YKDVrBchmOJmHei0Gv54eOqQ@mail.gmail.com>
X-Gm-Features: Aa3M54rQjrjpWkfCgMy4ggdRXfGH71_co82Yu8GYrUptY0DvI4MscxiON-aGNFE
Message-ID: <CAD=FV=WMaJm+brn6XhR_EdfJ_6YKDVrBchmOJmHei0Gv54eOqQ@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox driver
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Joonwon Kang <joonwonkang@google.com>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Brian Norris <briannorris@chromium.org>, Peter Griffin <peter.griffin@linaro.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	Juan Yescas <jyescas@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Tudor,

On Fri, Dec 11, 2026 at 8:29 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>
> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
>
> A few comments below, none blocking.
>
> > +static int goog_mba_rxq_send_data(struct mbox_chan *chan, void *msg)
> > +{
> > + struct goog_mbox_info *goog_mbox = chan->con_priv;
> > +
> > + dev_err_ratelimited(goog_mbox->mba->dev,
> > +    "%pfwP: Cannot TX on RX-only queued mailbox\n",
> > +    goog_mbox->mbox.fwnode);
> > + return -EINVAL;
>
> maybe -EOPNOTSUPP?

Makes sense, switched to `-EOPNOTSUPP` in v5.


> Either way the client never sees it: msg_submit() treats every
> send_data() error as "retry later", so a refused message stays at the
> head of the channel's queue, no tx_done() is called, and a blocking
> mbox_send_message() only returns -ETIME after the timeout.
>
> I think the core should fail messages the controller can never send:
> keep retrying -EBUSY, plus -EAGAIN and -ENOSPC which some controllers
> use for a full queue, but drop the message on any other error, report
> the error through tx_done() and a blocking mbox_send_message(), and go
> on with the next queued message. I can send a patch if that sounds
> useful.

Yes, that sounds useful. Right now a permanent error from `send_data()`
silently stalls the channel (blocking sends just hit `-ETIME`, and
non-blocking sends get no completion at all), so failing non-transient
errors back to the client and moving on would be much cleaner.


> > + /* Start with all interrupts disabled and cleared */
> > + writel(0x0, goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
> > + writel(GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT | GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
> > +       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
> Sashiko flagged this on v3 and again on v4 (part 4 of
> https://sashiko.dev/#/patchset/20261211025619.3129204-1-dianders@chromium.org):
> the startup ops deliberately don't clear MSG_INT so pending RX messages
> aren't lost, but probe does, acking a message the remote posted before
> probe without reading it. Clear only ACK_INT here?

Right, clearing `MSG_INT` here was defeating the startup logic for any
message posted before probe. Changed `goog_mba_mbox_init()` in v5 to
clear only `GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT` (interrupts stay
disabled in `CLIENT_IRQ_CONFIG` and via `IRQF_NO_AUTOEN`, and TX queue
mode keeps `MSG_INT` masked in both hardware and software).

Odd that I never got the Sashiko review in my email. Maybe Jassi has
it turned off for the mailbox subsystem? Thanks for pointing me at it!


> > diff --git a/include/linux/mailbox/goog-mba-message.h b/include/linux/mailbox/goog-mba-message.h
>
> > + * 2. Queued RX mode (google,rx-queue-payload-words):
> > + *    Exposes a single receive-only channel backed by a hardware circular queue
> > + *    of fixed-size slots. TX is not supported (send_data() returns -EINVAL).
> cut
>
> > + *  completion before sending regular messages; violating either ordering
> > + *  requirement triggers a one-time kernel warning and returns -EBUSY
> > + *  from send_data(). Setting @init on a non-queued mailbox is rejected
> > + *  by send_data() with -EINVAL.
> The comments might let the reader think that the core does something with
> the failed, but it's not the case as per my goog_mba_rxq_send_data()
> comment.
>
> Maybe add a short paragraph on the overview and refer to it from both places,
> e.g:
>  * Refused messages: a message the driver cannot accept (TX on an RX queue,
>  * @init misuse, wrong payload size) is a client bug. The refusal is not
>  * reported through mbox_send_message() or tx_done(): the mailbox core keeps
>  * the message queued on the channel and may still transmit it later.

Added a "Refused messages" paragraph to the file overview in
`goog-mba-message.h` for v5 and pointed both places at it.

Thanks for all the thorough reviews and the R-b!

-Doug
