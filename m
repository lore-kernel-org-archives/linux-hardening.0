Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060238;
	b=5K/yqv+DWcvM7q7MmNeV6CTbHiztuywSL+OpIIZc6NPKBZAo5QnrfsUBkq/L4cLsBPNJ
	 FwnYeMM6KtnB+qs+MzET4E4X/+npOW5bOb+P/hYQVH+ob1y4lM7el370OfA0R9aXAZMtH
	 UAmfqm3ROsM5QzT4qlLAjE27IWJlFVUBv3aZhHyT94LyqDupL37fIoGGZlE7TboKfEMNq
	 BOX/3xKnRktyg7Odh6tTrte6FM6498+wsiNN5BlO8nINVaW9Ynx/FBi/YFRy1P5DFgyJL
	 D8LtYk0HFgU4HEmzjcbXu5DjxNyv1rRzr1WqeV5a0s1z5fHy1bjNJJZj6bZxGI2a4+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=epbYapdeb8w2OiKtcLA/ljq8EWyk7UF48rxoJB/XCAQ=;
	b=ocucjXuJkcNMFw4jSHJrH10kUHbPUUDSNJ3N5ZvwCd0ffDUdna5Av/IsXAfbACSbZBag
	 BO/+bjL0eSrTGq4jh4mo1fScYK8yItSq8H+cG9Yq4O0hsgpMgKkzjZihQsya5S7owNiyz
	 L8tsYmSdy3AplUZ4Z4NDRommY0y/I4K9yfxbF8+9LBrDE/IrgGMryYTB1e1w5j2Lcx+FH
	 3inTKNbDOW1iMPP9oRER4bBNPFp9ede082HlxyCsTW0WVXdqiKaAx6s3a0QTl9NtDOgot
	 tH1khAHYYCc2KAaj7v0ZE2qfRUYXR+flhUDfXaDbqz9uBrngmxEmvXq3854aTbwslDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=QJbTVQUn;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A016A606A31F
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 21:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A016A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=QJbTVQUn
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1398440f8f.2
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 13:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798060236; x=1798665036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=epbYapdeb8w2OiKtcLA/ljq8EWyk7UF48rxoJB/XCAQ=;
        b=QJbTVQUnP/2P1mNUC0gd/ISjtHl4V2dv58+LQYIYDMkPO3gRhWEkmb5ME4AAWL0AWQ
         GlRKVq3A1EONT/Sh2xHOor4ElDJGOPDh8y0DXDHtXQ81aws76yYEf4DBYxPiBSNR8qSy
         qPbdFJetYTJfy1zGweDy/zYtYHP1g9Xcbu+EkquPJlUxZtx/nzp9TtHYcKrXrc58X+Ch
         H0FGYAGLgbngO64feLDy6ntW0YvE+vWKB9ioTqAvy/2QzZ2+lGvoST61XqV1Nz75IMIp
         w6IijXMXzSncd0BcLKEJub+gjYbf1Eln5deJRJ3LtiWdLfq4jZkGrN8iZRsvwJoDp/mC
         ZSZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060236; x=1798665036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=epbYapdeb8w2OiKtcLA/ljq8EWyk7UF48rxoJB/XCAQ=;
        b=IHNrYv9JQZHF2DcQv8Rd+WoD/7rnOHQAsImu6kFbH+MQm++qyZKGdJOtPEBQBLY/Ug
         Assf2mcQtJiE4BpItpSdzs4LAbKOluSC8IhAFNI/mrSKQSOKbEiU/gvKrCkK2/tijrMs
         W7OOloF73NHM9Jx4trQOtDpYTzKw1Ynzj0UIBIKivs2Ev4ty5t24Sg6ZZS7wvEvL7Cwz
         QqSg4aQ3UjLKUr6gDahLFUyY2UtOzAqY/v5VbsMNBpZZGkWarApx9nWDiZ+xTt2jwdg6
         Iu4MDQ7gRS5d5/hJlZZQeEeZwjkSDObCN4n31Mm9Y+F2Qyxi6PGd7nyWL0xqgh7ed6/N
         k5fA==
X-Forwarded-Encrypted: i=1; AL+hErEVhtmOmJo/iya1zUDl5X/Pnqb7uQy7kjsPO2rQ55xZ23HEubN4vqggPR313sPEHzYwuTDJzZa5gu9kB3DXK24=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhk131YzP6di0O/2CVlA19gzHlSHLqrtBJ3j3wxlHW5gaJz6XA
	Wh7mtbtR353HcaLA7rjYbe3c1gHd3QccelpJ7gIJh60WxMiyszO5s096d3J3Pad3ao7uIZ7UYlh
	Bb85c
X-Gm-Gg: AZFdTZe1xsgIj7jY8QJZp6LgFYyfvKnMbEboZcATZE7zD1Mc9m5dEaLuY+wuvGeNvTl
	mdPyNoGWXlw8pQ31F5Fw0Iw3Scy/2bkK+jmxqQQUBaOIgjcjeAO+27o/9D7BK0suDh+ybe8cQPD
	/022RUzQ/9XC6oPrJXixeYpJgzaLK756IS8bJOMegOovxIiq0OJQ/jSebID1KmPWDCBEzTbhRHh
	ZIf5bJtwg7QvJpdU92vmrRNDo2lGMfinWwyrDLRRXoNElSAz4hYWa0bU5KDcAFkPgRyOhpA72Qp
	D4/btM0blM60iqKdcGIa7cBZsv6HA3EdXqvFHJSHUV+6reos8YrfAOj3zbXhUCcwRyZFSooQCUm
	Uyfcg9HiqIQ4UMYhPy2KhpmOKjlJzPe/qmJ9jybAbaZQ3Qpehg2KyQ6wyM8Tj+La36JTvZIRicG
	qIO0qPDSEBP5lN9V8OiRCw0WDyucrrZR8nAdZb8fzZxqPjJA1iisUxMStX596qSY/e8504BB4Y9
	E21vW2+DDMxUo+26XtHu3xr3zvWfKcLcdYNkCX6oi7VlZewdGwK3gmXOrN3Pctl8X49TL8OBTUA
	8qXSoSHXH4wWfMGYGErfRJvIDTY6gWMzjuLej+WjQ7/3FU1LOAJw9LaDpg7mdF0Jjk4SU673UoV
	YhF+ugxCMHln6mXRhXjYqd7gZlmCFrrHZiGo3AYVGcA==
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr127733905e9.34.1798060235985;
        Wed, 23 Dec 2026 13:10:35 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([82.79.79.48])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1601375f8f.5.2026.12.23.13.10.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:10:35 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: mkl@pengutronix.de,
	mailhol@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	kees@kernel.org,
	gustavoars@kernel.org,
	p.zabel@pengutronix.de,
	biju.das.au@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	tu.nguyen.xg@renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-can@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 1/4] can: rcar_canfd: Handle close after a failed resume
Date: Wed, 23 Dec 2026 23:10:25 +0200
Message-ID: <20261223211028.286504-2-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223211028.286504-1-claudiu.beznea@kernel.org>
References: <20261223211028.286504-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

rcar_canfd_suspend() closes every running channel, calls
netif_device_detach() and sets CAN_STATE_SLEEPING. If rcar_canfd_resume()
fails, the channel is not reopened and stays in this state while the
netdev is still up.

Bringing the interface down then calls rcar_canfd_close() on a channel that
has already been closed by suspend. Running rcar_canfd_close() twice is not
valid: napi_disable() hangs on an already disabled NAPI. A second suspend
after a failed resume hits the same problem, since the channel is closed
twice.

In addition, the netdev is still detached, so a later "ip link set canX
up" fails with -ENODEV because __dev_open() refuses to open a detached
interface.

Return early from rcar_canfd_close(), rcar_canfd_suspend() when the channel
is in CAN_STATE_SLEEPING. In rcar_canfd_close() set CAN_STATE_STOPPED and
re-attach the netdev, without repeating the teardown already done by
suspend.

Fixes: 3a34330f6339 ("can: rcar_canfd: Add suspend/resume support")
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/net/can/rcar/rcar_canfd.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/rcar/rcar_canfd.c b/drivers/net/can/rcar/rcar_canfd.c
index e861006962a6..9878b8e26831 100644
--- a/drivers/net/can/rcar/rcar_canfd.c
+++ b/drivers/net/can/rcar/rcar_canfd.c
@@ -1676,6 +1676,16 @@ static int rcar_canfd_close(struct net_device *ndev)
 	struct rcar_canfd_channel *priv = netdev_priv(ndev);
 	struct rcar_canfd_global *gpriv = priv->gpriv;
 
+	/* A failed resume left the device detached and in CAN_STATE_SLEEPING.
+	 * Re-attach it, as __dev_open() refuses to open a detached interface,
+	 * and set CAN_STATE_STOPPED.
+	 */
+	if (priv->can.state == CAN_STATE_SLEEPING) {
+		priv->can.state = CAN_STATE_STOPPED;
+		netif_device_attach(ndev);
+		return 0;
+	}
+
 	netif_stop_queue(ndev);
 	rcar_canfd_stop(ndev);
 	napi_disable(&priv->napi);
@@ -2392,7 +2402,8 @@ static int rcar_canfd_suspend(struct device *dev)
 		struct rcar_canfd_channel *priv = gpriv->ch[ch];
 		struct net_device *ndev = priv->ndev;
 
-		if (!netif_running(ndev))
+		if (!netif_running(ndev) ||
+		    priv->can.state == CAN_STATE_SLEEPING)
 			continue;
 
 		netif_device_detach(ndev);
-- 
2.43.0

