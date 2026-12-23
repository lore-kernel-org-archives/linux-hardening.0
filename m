Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026392;
	b=HNqc/LP89PfMug40T45KoZarABZm0wsvfFef2nBJ5TPoNMdF/1uXKvoQPuILFo8y8pfv
	 cJxf5LK91XcdRQ0OQ2NejJpJjriHLKD2kmOsDp8nxRyDeQ6eMC6cui5Xwl4aH3DZjr3BA
	 4KcVgcDBY2EUOP7wpzEUVAIKhhpx4ysdrJwmcq+sAYiylP05ekFpurN9QnmVP8IU8JZlz
	 ZFwcZTZ7TwPws2v/cIhzzNXBZOMVXTrc4TQ/Trb5iPAqz+2JgayKNpor3AWZ1eASHcdws
	 JbjRLXx40uRC5IKEJQr1QG+sg3qBmc4SL0G0V+A+1shoYwFKbQO72ywSwCW6R8JRizw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bYg0k3VDC0fvogruTZzpq0+2yKRovsyxTaZu6vJAdIQ=;
	b=WxIs5D0TJebBDqup69SJnb1XHqySjEJKTRVxMtQ/bjZvEZYWDc7SvNSrBYzZVHEQqTo3
	 QW28vJX50SPEDyTGWH28PyvlZyZze+HG1MrmudVHFTFlQnClqv9zvVonCWIHcOR2zKncy
	 TSQk3Jyw8GWb70rMQudxUiAy78bnxWrWWf11FjJdvQ/2Q6Gj+9Ox7P6klKP6lI043MEjG
	 dFSN6FXHrN6+jNB+NrFZW3AUzCKfw897jaMXCKkGwsiC36db8Yatb5ZfN25Y5XE4T+FMH
	 8kc7sK1aQk44uMOG8OstN0M1HRXhpWDaNxO/uoGZ00hvVt1tU3MJwWsGGabg1zUUO5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tb5dywVf;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05665606A337
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 11:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05665606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tb5dywVf
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so336364f8f.3
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 03:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026390; x=1798631190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYg0k3VDC0fvogruTZzpq0+2yKRovsyxTaZu6vJAdIQ=;
        b=tb5dywVfDDKBvMcQlNJAYKKc0wSiMniQ2jWmkn5rBdWCJ5SQEv4SpI5CD1EhBobXkC
         Uv6fdD1tg70ESaIKeHH/jZIV7fP6NJ8ooPHj2ixupIqdsj1HKrBE91vZicWI5QUYOYkY
         jsfE9CR4A6Ssys0qqijJ7EkAFG8lmzPkBInVN1Bt7jat37604u1mrsToP7vtRZIBhwHM
         jUsPuTJ+T7W8wG3hFododrZWZjsbjTo2npR1eWIy8FV16sfN+c1Z/HZX+jEJu+r6i54n
         Qi9HYLnT6Oitq2RwD8hhZUWEVgOK3YZkBkYbR58sraImWRGEOtfRa2VZQo3YzZyp/fvz
         4QEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026390; x=1798631190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYg0k3VDC0fvogruTZzpq0+2yKRovsyxTaZu6vJAdIQ=;
        b=vN0BFTgvEZd/AyGMLb7IIUeBSvSAax5aA6DMnMgr6Ay067NS4sq8zPCN5J3zLZcEdO
         /CnJDbdErhqDDnBgJ0mwm5yk4TWK9PcnmH6I88QPz6+QXkcenP4bQaGhWjhe8qL4dydu
         h44zWm6izpt8Iet+9ZrgAmTa11uyEf55GiqR8ow+YJUAldu4ktgr+LLY+m+Q5HrzRA1f
         ObhUCuU2rQf8RZCsM4c3NKnUTwMeyKtXU6gMYLDhSnI3mcHJ3brtTFMxgxSMwYXAZ6pX
         muMeBgCD7OAeCEoOTkeUAE1PIm6gKjaScZy8DYqUjGAoN0h3QbsXcs8XoFmwMIKYDCpf
         tVrg==
X-Forwarded-Encrypted: i=1; AL+hErGqg5o3Ur0tXXyaTDeYkNgSS1rxnunGyRP2lU9rwapwrTdkBj8iZFHt7G44m/n8qvktVvyeoiUv8o1iQR2ExqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfgyYeHT/xo2YgpjD2eNd0GcL/Gbp1zl0CLsQnjUuWxAcKqKeN
	Kbbl7TWmHuRyG0yBX4WQteiHprjqOUqjR0XNfvslirTV3PinaGnuObZu
X-Gm-Gg: AZFdTZeVEoGvHBzfFbKWR2BwD3J+zwQxJS1lSWfKtilqW9qRHXj5auVkgSCiInVlJyz
	zJfwOLb9fzU9ZEJnTnHdVf535KYz5p83IVgBgKksOJX2S8+5Gp66tNkCx9Le1K6suPo5AF0z0tf
	0MWd/DwJF8OWRabT2qwTrvQ6fSyXSdOJumqx1x/TBIwhhB2PMhY+yCqZFw3v+iTtp6yLqvMG+Se
	wNFfOqUGq6JMeSmk5fNvUFVap5SR5bmZOD8Nx0bLw4JO1w5hNIX3b210qUUPxNQnivOea7Wy8jJ
	0LmZkmZYAvdUjGtFk5YlxNEW62yOnRBNjJUHwrcvyzar5KqHhUT18Ki+H2nInPd339D+r0UcH58
	9RflQtrE3s8Mhfxx3k4+LdLz1SQfZ1TeVU/Mgp8Ojj0ME1MW1zujNnUwGSFGSeAQ9Hj+3+IE4Ca
	37E21CEkR5d+e67uiK4ywdAuAgcN6kLjMMU2naFCHA545lJdORksz0ztO/sPnqbs2HqxRoHowNf
	sOQmBRfUjClLflgAnn370hLTusAXVbSdEJNJw6mKAjxPgVEEoqHF4mqjWEFuenb2TlR+SyOOLKp
	wERHxiPO2fijcdVYBmOPsMoJBnPn7RTqy8BHkr4Hdoq45X4gzjr6gvFQPotpyXhl6v9p74dO7yN
	RuL7BSaKueC0x8+x2Byg=
X-Received: by 2002:a05:6000:2381:b0:4a3:d1d0:a38a with SMTP id ffacd0b85a97d-4f00dbfc84fmr9498664f8f.14.1798026390097;
        Wed, 23 Dec 2026 03:46:30 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm9379339f8f.4.2026.12.23.03.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:46:29 -0800 (PST)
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
Subject: [PATCH v4 3/7] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Wed, 23 Dec 2026 13:44:33 +0200
Message-ID: <2bda33da3cbcb4e0a0452027c801bf1cf661b795.1798025833.git.tvlad744@gmail.com>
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

When the remote service goes down and comes back up before
register_work runs, the work sees the service running and UCSI already
registered, and does nothing, leaving the restarted firmware
uninitialized.

Record that the service went down so register_work unregisters and
registers UCSI anew. Re-read the service state and clear pd_restarted
after ucsi_unregister(), and only mark UCSI registered if
ucsi_register() succeeds.

Fixes: 11bb2ffb6793 ("usb: typec: ucsi: Move unregister out of atomic section")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 2696e0b978f6..74b7babe5d73 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -77,6 +77,7 @@ struct pmic_glink_ucsi {
 	spinlock_t state_lock;
 	bool ucsi_registered;
 	bool pd_running;
+	bool pd_restarted;
 
 	u8 read_buf[UCSI_BUF_V2_SIZE];
 };
@@ -313,19 +314,33 @@ static void pmic_glink_ucsi_notify(struct work_struct *work)
 static void pmic_glink_ucsi_register(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, register_work);
+	bool pd_running, pd_restarted;
 	unsigned long flags;
-	bool pd_running;
+	int ret;
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	pd_running = ucsi->pd_running;
+	pd_restarted = ucsi->pd_restarted;
+	ucsi->pd_restarted = false;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 
-	if (!ucsi->ucsi_registered && pd_running) {
-		ucsi_register(ucsi->ucsi);
-		ucsi->ucsi_registered = true;
-	} else if (ucsi->ucsi_registered && !pd_running) {
+	if (ucsi->ucsi_registered && (pd_restarted || !pd_running)) {
 		ucsi_unregister(ucsi->ucsi);
 		ucsi->ucsi_registered = false;
+
+		/* The service may have changed state in the meantime */
+		spin_lock_irqsave(&ucsi->state_lock, flags);
+		pd_running = ucsi->pd_running;
+		ucsi->pd_restarted = false;
+		spin_unlock_irqrestore(&ucsi->state_lock, flags);
+	}
+
+	if (!ucsi->ucsi_registered && pd_running) {
+		ret = ucsi_register(ucsi->ucsi);
+		if (ret)
+			dev_err(ucsi->dev, "failed to register UCSI: %d\n", ret);
+		else
+			ucsi->ucsi_registered = true;
 	}
 }
 
@@ -354,6 +369,8 @@ static void pmic_glink_ucsi_pdr_notify(void *priv, int state)
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	ucsi->pd_running = (state == SERVREG_SERVICE_STATE_UP);
+	if (!ucsi->pd_running)
+		ucsi->pd_restarted = true;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 	schedule_work(&ucsi->register_work);
 }
-- 
2.43.0

