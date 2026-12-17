Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484220;
	b=S3q82/hYi+LrSFcTYrPNCn7XQ7TyLzGqkOnWXQzXFIScPXQHB0rqQ1bnYnFUaoDJmfvn
	 HXRvh/JmL2aix8IpRlx7wnPByAlYP09wSTGF74Kh4IQbfzzRcdikQCDmET8+slC+fu8j1
	 sstxyKXCzD9DCsUUkQedZXmXrE6pvxy7RHKP13YfPQHIig76P1QAuP7rwFDsUCXqihJ5r
	 TFmy2S2OaMuqTmvGStxtcU5VgeJmh/fmMHjgFs6/sGEUFpXuW6K1BV02Vr0XIJrsbqLGm
	 gfWXE3XjFQBHkSaL5TtmskX5rSqNLro3LwVwRpwa50l7n6Z141CRnOdIGaKgZcYqRWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F7o4Q4b2cG6k1pmnsBoBdk0p9Fp6jbeA4zPira2NUQQ=;
	b=kdfQKK6uVpi18By3qXg18eq9ZjznNmysxIjNe0jzjCTuF0lXGnE+bahjo8Qe045kL3Nr
	 fhaAVzYWao79pB6dFcWs9EvKpkmAVF631a2LTNFaPe+exTCacFYSmZJt1JNGORTR2rq4U
	 tg9rwF0a6JmjMIFUafvp/bgH5dbyqhDihi9+f0SttQoZoyvvy6yCUEo9bsdEDdCWdfelW
	 7aoB/W334pRDGpvHFvrvtRR6veGgr0sSAKwdAFTaHbBycociPbPZoyHz3Ez0cNwfx5JiH
	 sPgWeBDhiZipo1n0Ad3pkkKYhFntAtYukrC7NthxVx6h5Y7Ay2wchvQdp5QQ2hvloLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ1QyJlC;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDECA606A320
	for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 05:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDECA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ1QyJlC
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso242789a12.2
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 21:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797484219; x=1798089019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F7o4Q4b2cG6k1pmnsBoBdk0p9Fp6jbeA4zPira2NUQQ=;
        b=mQ1QyJlCzqZaqO7dQQZsKVJiYsnnX+UNzE0WlKzLx7SxCodw8XVwL8xKQJz9N8bpUE
         OEXAWFVgdblAwSZErS/N890BUA0afkB8BGscF6DHzWYUm6Mw4YwVIZRe0d76XQtQOzly
         ZX1umznSW4eNWSZMWDYo+yHAnJpTTBHpDMkMyolc8QOfsYpc5encNu92PlYEsJ8vA0BD
         wlg42IZ42jdZY3mNbtGR8xjsdhKHuCU6TPPQ+rfOSF+pmKngoucqTuluL+BJOkFrgGnD
         FK1voIuz3kYujGDKgrO5cuF8dZV8k2dRie+7zZA9o3wSKHdmZQbTQxxoWK8EwOn7nan6
         zLUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484219; x=1798089019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F7o4Q4b2cG6k1pmnsBoBdk0p9Fp6jbeA4zPira2NUQQ=;
        b=ogrAgoVPh8eBFfAWBkM4HsUltu4nmsDxTh1a/EYuLjHeqYBobLsPyirmOZP90SeZ/7
         QF8IHRwoEZjVuCHRI/2D41gPOczNgh/nxWHm1jgD1prl7Q1wsgtGmOjxbSKcPAG4+VpN
         YIZW9U4esmR+7aC8WVeG1lrLMHXtHf/xsoQuM5JLO92pvWzNiilAQJDFmhsWC18g5R35
         o6Qe/0wXj9wZsrHq1xzFbH8XzgoAUePOkTP4LkaYJ8C/a93wzH1KG7+j93L/HUGQPL8E
         8nRjgZoYT+ib0AMOFpgWGTEhzQc789SjpygKt1pesn3crSW+17DH5fTMEJTg54B+HfQ1
         xekA==
X-Forwarded-Encrypted: i=1; AL+hErEtKE/Yt8H4OrQKNP++ZVI70GvnNHU0Xmbp3Cp0VEl2jR+ECEd8IjYRPkRsj0StvNYr8u700zWeEO0uzyYWXVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWyP3/+4Yrh+7L4roEZgukG0JwqO9tsYtBKGMY96/HfIoD6nnS
	5RVz26raIKjeD7wKpMvJE1PyF9i0LiAiJ7yygVBRrweFCdZBtUsavoxS
X-Gm-Gg: AZFdTZfGdrsZ9Dj/ySroXQPcpXAiaWM5xxqBVrnWBKeJli32e1PAgp9k3idIhW2t+mp
	AcAwqJnzXSxk/h89b26ervLgNPrfud+yIqyMjuMf58f1c13FerWLvOp8a8kRu4JBb1lKdqxjFuH
	ftuRS3Xn6EEioXY/fENnr1T2vEWd0v56T92VzN+H2VAjs/8gtFSeig4s14rvgm4FYloM+U3A+UU
	vrWnfhjRKpRuaWLMuxPzLcIHQR6qFhQACC+/sJIY7Dkd02eU5YYrc6a8XpX32BJhWXbI0osWTsx
	qkvqcLx/lEW9q6KoiAFImq3ukWQMh4Ahwqx2Gb7fBJeij2LmQlrfYkNAg43sdSFMLa7pmUprLJz
	o4uhUgl86oM4WmPe77Wx44TPq/q3UPkMfdnKe5tyIxxgH2Uy0gEjeUF7nfrlqEoUL7cHrYi09/R
	huujAZ7gZvQ9c/QQPhEy64W1U/udC+vy8HHpbrinddOgPAXwxSzSEg6nRcUm7RnbPPAUwDVP6WC
	/laQhDaBEpjDV1RH/r76mq7gIDi/rKauqYfr+k4yMSV7f35wPXm/LQ/QvPROrlCHoNoLD8PwYkI
	CJnHJ920Rj87FVng6+VL1Ldp8bVA7K4NlgBb+YgEy2Gqaz+m9YxHOqoazfIzEmYsvtsKsrym43C
	reLUNOP0pJrOOl7B+rB8VwuwqYhLfV2sM9GHHt6ZJMBPiu6Nyb9hYs90m57r2ktRCwEguPZ21nf
	sZBMlRv5BHIIhVGCfJVDoKKXsxWPnRA4OFtDjDMD3CCGXYM7V66c1xPL8w4x0=
X-Received: by 2002:a05:6a21:ed0d:b0:3e1:8890:8400 with SMTP id adf61e73a8af0-429e88a107fmr796851637.15.1797484219085;
        Wed, 16 Dec 2026 21:10:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7899dsm4537359a12.17.2026.12.16.21.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:10:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-gpio@vger.kernel.org
Cc: "Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	virtualization@lists.linux.dev (open list:VIRTIO GPIO DRIVER),
	linux-hardening@vger.kernel.org (open list:KERNEL HARDENING (not covered by other areas):Keyword:\b__counted_by(_le|_be|_ptr)?\b),
	Viresh Kumar <viresh.kumar@linaro.org>
Subject: [PATCH v4] gpio: virtio: remove one devm_kzalloc_objs() call
Date: Wed, 16 Dec 2026 21:10:17 -0800
Message-ID: <20261217051017.841424-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A flexible array member can be used to combine allocations.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
---
 v4: use devm_kzalloc_flex()
 v3: add counting field for __counted_by.
 v2: add space in struct
 drivers/gpio/gpio-virtio.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
index ff4b694db9da..436a2049a727 100644
--- a/drivers/gpio/gpio-virtio.c
+++ b/drivers/gpio/gpio-virtio.c
@@ -54,7 +54,6 @@ struct virtio_gpio {
 	struct virtio_device *vdev;
 	struct mutex lock; /* Protects virtqueue operation */
 	struct gpio_chip gc;
-	struct virtio_gpio_line *lines;
 	struct virtqueue *request_vq;
 
 	/* irq support */
@@ -62,6 +61,8 @@ struct virtio_gpio {
 	struct mutex irq_lock; /* Protects irq operation */
 	raw_spinlock_t eventq_lock; /* Protects queuing of the buffer */
 	struct vgpio_irq_line *irq_lines;
+
+	struct virtio_gpio_line lines[];
 };
 
 static int _virtio_gpio_req(struct virtio_gpio *vgpio, u16 type, u16 gpio,
@@ -550,10 +551,6 @@ static int virtio_gpio_probe(struct virtio_device *vdev)
 	u16 ngpio;
 	int ret, i;
 
-	vgpio = devm_kzalloc_obj(dev, *vgpio);
-	if (!vgpio)
-		return -ENOMEM;
-
 	/* Read configuration */
 	gpio_names_size =
 		virtio_cread32(vdev, offsetof(struct virtio_gpio_config,
@@ -565,8 +562,8 @@ static int virtio_gpio_probe(struct virtio_device *vdev)
 		return -EINVAL;
 	}
 
-	vgpio->lines = devm_kzalloc_objs(dev, *vgpio->lines, ngpio);
-	if (!vgpio->lines)
+	vgpio = devm_kzalloc_flex(dev, *vgpio, lines, ngpio);
+	if (!vgpio)
 		return -ENOMEM;
 
 	for (i = 0; i < ngpio; i++) {
-- 
2.56.1

