Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026459;
	b=K8SqBKDPL3To4MqX6VrNzq2U54J8nOwLSu4+H4hQJDtWDUE2rgF7KbFtgNKJOKMMAV8U
	 Eeo7aFrV2s8fwfy7e2y8JPOrI2WLAc6ZxsS7m/R/TJpPKCc7tZSOUL4EO++9kZtAeUBHg
	 XNFD8cRB8d5ARgQxmzHCSe/4bcjmZ1ExMfwxFwBmqHStinPwnPUko0k87ZnUgELKMjw+H
	 WHQt1CtiNnbeRPU7H3h+qlLdMNinU3GAhFHPuFATguBa0IL+SYQvj9aZ7kYdWa0KM3Gba
	 vyOcgfhcA2WYSkGilIFZ6Xgqqa55ZajIYEa4PNlJnglHok9LYQwZ2RmwkZXDeSiL9OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ilcsg1ex1U2wgEcdZfRz+6d85DKaNiicLkMkqxI8j28=;
	b=WvL2vlU84gdS1DXeTM9dGaiobWmGXQEfx89bWeb39n0lCDY4Hq8PW4xyavsRX9+ygGKs
	 ZSvOnGIr6l8gbEBYpFWp8gToYdIJC589N5rucVWoX6eHb1Fmq1D54BFUcwkTzXHrsYk7E
	 8ppos3PVCcarm34IEbG57TQdbBZ+c1sNBPUR9N3mkLpi5Ry2G4G7MsRSQmBsLOlZF6m98
	 W0MvRfdTZuaz0muBQoeIzPFT7JrQmfIBZK95bHEMO/P8NQdMuqyBoGWR2qe+V4lPXZngR
	 0eCoWci7Uv/bmkJ2KcGPrBcRzZg/CiR6sN0+2boJ7XaPWyjXYNtdUtUFDpkYCIytgyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sx/PK6s8";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB874606A31F
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 11:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB874606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sx/PK6s8
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so12904205e9.1
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 03:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026457; x=1798631257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ilcsg1ex1U2wgEcdZfRz+6d85DKaNiicLkMkqxI8j28=;
        b=sx/PK6s8ttFJFBh14+fFVXzkmUnZ+93APgkR5HtFjEXNyherOOY3gdd83irWWilgLQ
         DygADbOuDwyRTDfhVNKEPAVZadDJQagzMzyNhnGdnW1ZSRtqL/cCmRUrRkCCbT+RXlIH
         5Ar6JrxxY/xz77xW1nRyNFeXc5JxHJQeKPnlY8kpNq/djRnUt209RvlC/+OnTNTG+a34
         Pg5QtJL5UtRrvwX4kOf5YVkH3Y6KYFGxqRBO/znszDcaZPJ+Qz7cxPIY1LKP+d1yOyYw
         5YcgPsQY1u9/sYA5CLyX4aYXbWOvlURE/tEICPpAJH7m5nnmi7b6WWtECBo+MPWS7++W
         8ZiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026457; x=1798631257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ilcsg1ex1U2wgEcdZfRz+6d85DKaNiicLkMkqxI8j28=;
        b=XYMjpcJZ7ZChnUz/3CbdQ7QlFMkW7Y9hPpkRWOdl79FmAzv9of8bRObbt63CIDsVKr
         7rPpnoyzBihHJCj40VIInWhjPlmCgXlw5Sptj3wsAqdflxrPcZJOzBTrIlbxCLYnZLpn
         +8XP/dGts2GCQ/b8l1YTUY4SfYfenEjWyim0Glq5onAoyqtKTgO54FvFmz/aVwEqucU/
         mjSZ/wGGbxMad94vzQ0ux9vAR1qNdCaefkuEr4ehXFLGFwssIJ/Ddjiy1anZgaigAEZv
         xDLukvjOYR/dhipoSVtwWjNWlpYKcSV9cjIm3z1TwSmnY/QNSqwk5e5xkcr2pfjt7sWk
         WwKw==
X-Forwarded-Encrypted: i=1; AL+hErHJYNZshOm3P5o0oBpMuukgS8dAONvLkRO6ywbZ2+lkSJU23DcwQ1wnLD46FcUn3uA9ROQY4ETRP5k4VtRdxvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3mBdQApMmHthisrmGsikIp9RS5WSdgKuHu+soVQzTKdv9jhq8
	FwmBEIvwFcCiziOzmmlor2tWTS1uf6mUjd6Z0683cEqcq2CWPcZ2bAyI
X-Gm-Gg: AZFdTZep3aI0UozO60mz51ORb5Wa1KOlLTxAXHFmsyunt/J1i4KzWJwMznrQ4RV4pj8
	tdPyA2+KWw3qtV27bCFAolWFprzZCy39q45OIJcuLpMcv9kWNNzvfSu5DTXmc7YyyFfyMuyH/Xd
	IpmgtG55B133xk2U/T5wFL0q1w08Ei27il5YCd+G7usl9nA9N8LOPknrSKtmFSlnL6UJijvtoXB
	GiMS2ppwR8ljwnutDLNGnxIu9AqMqra8zjZh8+dYL7cqeX4zIRnwBsz+GsR3gPiQKDnmHicJiCm
	x+34+dRGD8ctjJ2601XMoLh4xtespDye2FFtH+4beZIr8pocU5cloUoficzToUeyy2qHp+DwqUG
	YXrNRC5Uv6m8TohyFUbzRF0eFs2FyFAnYLViOxqDI9OF7hlvEb/cV198gUekaxfpWzf6jOkShPA
	RExLBKBq0SW6eeFaWvcWrwDdJDbFenPgGg97ktFCWoSm3mEx4zD8Ud4qhIKKFWYACbDST9rwy0r
	pXo68NiP6CB4VqX4ewt5SEhlWvKNC8x8TyPhBl/OdzFPOjRXyC+6/sFjz7FaWAgOha1n1A1qPQK
	4v0ap9L8S60f+fRv+1aCeML3GDRIzlUfImFJFaEC1oWJIERaeFJJs8XEABLzEbiEDnGBhSghgZu
	242IQ/3byy7oQwnCtOGHH
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr98522525e9.22.1798026456933;
        Wed, 23 Dec 2026 03:47:36 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm25421145f8f.24.2026.12.23.03.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:47:36 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Johan Hovold <johan+linaro@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Mingxuan Guo <gmx472@qq.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 5/7] soc: qcom: pmic_glink: Report wakeup events on behalf of clients
Date: Wed, 23 Dec 2026 13:44:35 +0200
Message-ID: <ba269cfb3839e737218a62404e0c057ea3ff4004.1798025834.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025833.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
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

The GLINK interrupt is not a wakeup interrupt, as most PMIC GLINK
messages must not wake up the system, and the clients get notifications
only after the system has resumed.

Report the wakeup events in pmic_glink, when a notification arrives: it
is a wakeup event if the device of the client may wake up the system and
the optional wakeup filter of the client accepts it. Use a wakeup source
of pmic_glink, and keep it active until the queued notifications have
been passed on, so that the system does not go back to sleep before that.
Messages accepted by the response filter of a client are passed on to it
immediately and are not wakeup events.

No client enables wakeup yet, so nothing changes for them.

Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/soc/qcom/pmic_glink.c       | 85 +++++++++++++++++++++++++++++
 include/linux/soc/qcom/pmic_glink.h |  2 +
 2 files changed, 87 insertions(+)

diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
index c018ecb02c02..15e0465c3799 100644
--- a/drivers/soc/qcom/pmic_glink.c
+++ b/drivers/soc/qcom/pmic_glink.c
@@ -6,6 +6,7 @@
 #include <linux/auxiliary_bus.h>
 #include <linux/cleanup.h>
 #include <linux/delay.h>
+#include <linux/device.h>
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -16,6 +17,7 @@
 #include <linux/soc/qcom/pmic_glink.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
+#include <linux/suspend.h>
 #include <linux/workqueue.h>
 
 #define PMIC_GLINK_SEND_TIMEOUT (5 * HZ)
@@ -81,6 +83,8 @@ struct pmic_glink {
 	unsigned int num_notifications;
 	unsigned int num_dropped;
 	struct work_struct deliver_work;
+
+	struct wakeup_source *ws;
 };
 
 static struct pmic_glink *__pmic_glink;
@@ -90,11 +94,13 @@ struct pmic_glink_client {
 	struct list_head node;
 
 	struct pmic_glink *pg;
+	struct device *dev;
 	unsigned int id;
 
 	void (*cb)(const void *data, size_t len, void *priv);
 	void (*pdr_notify)(void *priv, int state);
 	bool (*is_response)(const void *data, size_t len, void *priv);
+	bool (*wakeup_filter)(const void *data, size_t len, void *priv);
 	void *priv;
 };
 
@@ -109,6 +115,25 @@ static void _devm_pmic_glink_release_client(struct device *dev, void *res)
 	spin_unlock_irqrestore(&pg->client_lock, flags);
 }
 
+/**
+ * devm_pmic_glink_client_alloc() - allocate a client of the PMIC GLINK service
+ * @dev:	client device, a child of the pmic_glink device
+ * @id:		owner of the messages for the client
+ * @cb:		called, in atomic context, with the messages for the client
+ * @pdr:	called, in atomic context, with the state of the remote service
+ * @priv:	passed to @cb, @pdr and the filters
+ *
+ * A notification for a client whose @dev may wake up the system, see
+ * device_may_wakeup(), is a wakeup event, unless the wakeup filter of the
+ * client rejects it. Notifications that arrive during system sleep reach @cb
+ * once the system has resumed, only the latest one of identical notifications.
+ *
+ * A message that the response filter of the client accepts reaches @cb
+ * immediately and is not a wakeup event.
+ *
+ * Return: the client, to be registered with pmic_glink_client_register(), or
+ * an ERR_PTR() on failure.
+ */
 struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 						       unsigned int id,
 						       void (*cb)(const void *, size_t, void *),
@@ -123,6 +148,7 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 		return ERR_PTR(-ENOMEM);
 
 	client->pg = pg;
+	client->dev = dev;
 	client->id = id;
 	client->cb = cb;
 	client->pdr_notify = pdr;
@@ -153,6 +179,22 @@ void pmic_glink_client_set_response_filter(struct pmic_glink_client *client,
 }
 EXPORT_SYMBOL_GPL(pmic_glink_client_set_response_filter);
 
+/**
+ * pmic_glink_client_set_wakeup_filter() - select the wakeup notifications
+ * @client:	client from devm_pmic_glink_client_alloc(), not registered yet
+ * @filter:	called, in atomic context, with each notification for the client
+ *		that is not a response while its device may wake up the system;
+ *		returns true to wake the system up
+ *
+ * Without a filter, every notification for the client is a wakeup event.
+ */
+void pmic_glink_client_set_wakeup_filter(struct pmic_glink_client *client,
+					 bool (*filter)(const void *, size_t, void *))
+{
+	client->wakeup_filter = filter;
+}
+EXPORT_SYMBOL_GPL(pmic_glink_client_set_wakeup_filter);
+
 void pmic_glink_client_register(struct pmic_glink_client *client)
 {
 	struct pmic_glink *pg = client->pg;
@@ -230,6 +272,26 @@ static bool pmic_glink_dispatch_response(struct pmic_glink *pg, const void *data
 	return others;
 }
 
+static bool pmic_glink_is_wakeup_event(struct pmic_glink *pg, const void *data, size_t len,
+				       const struct pmic_glink_client *served)
+{
+	const struct pmic_glink_hdr *hdr = data;
+	struct pmic_glink_client *client;
+
+	guard(spinlock_irqsave)(&pg->client_lock);
+
+	list_for_each_entry(client, &pg->clients, node) {
+		if (client == served || client->id != le32_to_cpu(hdr->owner) ||
+		    !device_may_wakeup(client->dev))
+			continue;
+
+		if (!client->wakeup_filter || client->wakeup_filter(data, len, client->priv))
+			return true;
+	}
+
+	return false;
+}
+
 static void pmic_glink_dispatch(struct pmic_glink *pg, const void *data, size_t len,
 				const struct pmic_glink_client *served)
 {
@@ -296,6 +358,7 @@ static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 	struct pmic_glink_hdr *hdr;
 	struct pmic_glink *pg = dev_get_drvdata(&rpdev->dev);
 	struct pmic_glink_client *served;
+	bool wakeup;
 
 	if (len < sizeof(*hdr)) {
 		dev_warn(pg->dev, "ignoring truncated message\n");
@@ -313,8 +376,16 @@ static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 	if (!pmic_glink_dispatch_response(pg, data, len, &served))
 		return 0;
 
+	wakeup = pmic_glink_is_wakeup_event(pg, data, len, served);
+
 	guard(spinlock_irqsave)(&pg->event_lock);
 
+	/* Keep the system awake until the notification has been passed on */
+	if (wakeup) {
+		__pm_stay_awake(pg->ws);
+		pm_system_wakeup();
+	}
+
 	pmic_glink_add_notification(pg, data, len, served);
 	queue_work(system_freezable_wq, &pg->deliver_work);
 
@@ -416,6 +487,7 @@ static void pmic_glink_deliver_work(struct work_struct *work)
 		if (!event) {
 			dropped = pg->num_dropped;
 			pg->num_dropped = 0;
+			__pm_relax(pg->ws);
 			spin_unlock_irqrestore(&pg->event_lock, flags);
 			break;
 		}
@@ -520,6 +592,11 @@ static struct rpmsg_driver pmic_glink_rpmsg_driver = {
 	},
 };
 
+static void pmic_glink_unregister_wakeup_source(void *ws)
+{
+	wakeup_source_unregister(ws);
+}
+
 static int pmic_glink_probe(struct platform_device *pdev)
 {
 	struct pdr_service *service;
@@ -538,6 +615,14 @@ static int pmic_glink_probe(struct platform_device *pdev)
 	spin_lock_init(&pg->client_lock);
 	mutex_init(&pg->state_lock);
 
+	pg->ws = wakeup_source_register(&pdev->dev, dev_name(&pdev->dev));
+	if (!pg->ws && IS_ENABLED(CONFIG_PM_SLEEP))
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(&pdev->dev, pmic_glink_unregister_wakeup_source, pg->ws);
+	if (ret)
+		return ret;
+
 	INIT_LIST_HEAD(&pg->events);
 	INIT_LIST_HEAD(&pg->state_down.event.node);
 	pg->state_down.event.is_state = true;
diff --git a/include/linux/soc/qcom/pmic_glink.h b/include/linux/soc/qcom/pmic_glink.h
index 044e3b1dd3d5..99c6dd200268 100644
--- a/include/linux/soc/qcom/pmic_glink.h
+++ b/include/linux/soc/qcom/pmic_glink.h
@@ -30,6 +30,8 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 						       void *priv);
 void pmic_glink_client_set_response_filter(struct pmic_glink_client *client,
 					   bool (*filter)(const void *, size_t, void *));
+void pmic_glink_client_set_wakeup_filter(struct pmic_glink_client *client,
+					 bool (*filter)(const void *, size_t, void *));
 void pmic_glink_client_register(struct pmic_glink_client *client);
 
 #endif
-- 
2.43.0

