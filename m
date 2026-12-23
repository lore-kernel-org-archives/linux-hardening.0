Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026526;
	b=s+t4H8ebx2999eyBaEW6jWi/WpVETU2Zv8UA2Xw8/R+j3MeyUi96+mKrpVdl+zs50IXz
	 PkBcGOn63FHGuAVXpe8zBi2sG15Ui/KK4l0Z/Hh55HwKDyW/KuGsyPQGuPqgAjrvKR52o
	 vBb0B54uRSgLC5DBop3yOX9UuvQ9xCpbfalCSDQrANBBv1jIfAOrkHtlSOjLWxVyPSied
	 t4M8elo6WrDZSjDNpyLzd6mu9T/bL/cI7+1Nuz9p4gbB2ApLdtfugecfnmh4UTbzuF4Je
	 NFhqiccueuH/KKdf+qh04KiaTRjGDHtfFmuslBX29x+snHP+xJk28kSU0o0hjxU87Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IawfKhbVEc2Sp26AUDYV6MQYT2nFnOIVc1m+2vC/cic=;
	b=TxSdrTY7KzbrOXuuKPtPIp4kaD9+H7T6zXAvVezhNLUcbEdIbk1U74+EwINixqzFkFyU
	 Eb8TebYbRhzZLxExHGZv4Pfxoli6svW+QAsOyN2dIBQhsiAm4bPYUIcKExjZjIiICpX02
	 Pd9cUwwAe26HM/T7gXUA6zV5OIXod4oQ0pR0g6Qma5iK6Rm4LGvLJDLJdQIH7FRhcBaUf
	 CeX76C00DS5nd7+WttPX/Y4FJCrY8nLfAPkvZjtNjcJxiCNvdYz04d/+zFhoYuSynp2oc
	 EXV+/RUlnM8jX6N9NTX1hIPY9aCCzrszi2SDPDWJ70ZDz2wkUqdpRliBRhqXEGGA4jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqCR8Cpp;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A83606A333
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 11:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A83606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqCR8Cpp
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso647995f8f.1
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 03:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026524; x=1798631324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IawfKhbVEc2Sp26AUDYV6MQYT2nFnOIVc1m+2vC/cic=;
        b=uqCR8CppesNS7n2/8UFPd/7RXxae+dEBgi0xtrz2g0k3mWHHUYX7SNp/DCLotoc2Zp
         UBAalkrp8V6vdfvzoyIGgsr6usUhEYVUkPl9w87He9xljRn9HvXen7nsr9nWUyW1QIuF
         KybcOgWOdJdfqKBSXZ3BAc+tsM3g1e/nxJbR1AUNow/lZ8HdpwmS4SMlzH3zxr5TTlHY
         8eWipdaWxxDTVLF4RDJpX5+q+6GSbZXeMzxDU3UCnJMHc5HTckhzQ/C3UIBWnxdJr3NP
         XE+h/8TwZEgf990UF5FOQr4ywccK2zMXxWlByKyDXcoGJCabM10ltMi97pmofXiAtmi0
         TyfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026524; x=1798631324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IawfKhbVEc2Sp26AUDYV6MQYT2nFnOIVc1m+2vC/cic=;
        b=QYwchimaUtswIcgysaib57TthO4w0zPiaYkZS9fpPNjtwJqDuWPpZ53CI8JGO31rmT
         J4SzcVY/pJvMrC8dm3ezWcMkrgl4MeDcZjhqzJDCzED+wSjN6WKUw/tSNLUpzMyXZfdd
         M2cowwSC4W1utJefHY0rT8JejxJfncuCek3G6VdbBNrJrjh6Tb5eLBreddSIhEvVp74p
         SqWLWsO5zNBVBaZjolN6iqyLb/wUGnMbJum049LT/fIeFJDxdQSjmjS5JaRqpXjVqG6P
         tVglwoXiNoD5mLm7PmusJHECyY3sgrWWRVd3TvtPRHUMonmMPn3mDsroLRh8k70NMsWC
         95OQ==
X-Forwarded-Encrypted: i=1; AL+hErFB0xCeu+tAi4EP8Aidej1F7GAbEtrLFvwZBzD/xNQdfdh5chvOcj0FiKC5edz6X6tSuPBIaADtVEkPJVPt/Ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAhzhO3SNviI1g/WSvNlZ2FuneKgOkQf/YK9V+QWmKN2ghQRke
	VbfC18YNOVbx45VlhEIPqv+3ppQT4aRFEFWbfdEuhk79ey3KrUhUYQFJ
X-Gm-Gg: AZFdTZcnv+fVCusiPNvzPzYcQmtxRszR0cIVVgSbQCnMKEQZa0IG78rQa+Z7uDtBKoX
	CzExkUe5MRY+eJNFIaoWFvK7eXWpW+G2jDZAF7SWQFxyvQciUVz8Fuxb12zx82vpTZQd9UESV4w
	enurc0rvpcAcNmQCme6xY0YKyy58ulqW1exd5jK3uG15Ra8NHZQ5NB4qJQExnBJCxq8WxerU5u7
	GPPnd/5fwOS3y3gRQJXRcCfYdGR3sjkh+wrgchafQTrrOJeq5hGGIZnLaT0q6AmoxHXvDtv339h
	Sty1SpTgM8sLco2PL/sEzAxtIM5MrD+pL2UZ0cQvV5Hhk7YZybDVrApTz9hy9xbzko8zcscrIek
	kPP5ltsgj6NnAiEt8RLY3kE595Ik2nE/F5HGUtLNDXIn6bmzk2cqVStmf2IYsjlQGRpGxNNEI0J
	paYBLQX48mIE9dEEdYHPfFZPE92IY4eEa9GYiRHrmxk+Scd10sh42q/GP/qcN8APWdVq5agyIiy
	ZrrmEmpwXtU+6UFkEBTjjEqWOJkV7WGx551OhGvBNG0mVADtpKYwwAS3rZX/cD0SFOZYRLsqgUi
	9w4GZCuHigZb8YCyKT9pX2orUG4sFZuaSp+/ExxSU7H0nUjV7xd1N1H/ALjeZPUTnJjX3qep0bp
	q04vHWmEnd2C5+fypyuA=
X-Received: by 2002:a05:6000:451a:20b0:4ec:455b:9f6e with SMTP id ffacd0b85a97d-4effbcc8e05mr7565089f8f.13.1798026523525;
        Wed, 23 Dec 2026 03:48:43 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm20549701f8f.42.2026.12.23.03.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:48:43 -0800 (PST)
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
Subject: [PATCH v4 7/7] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Wed, 23 Dec 2026 13:44:37 +0200
Message-ID: <1c7ad1897fab65e1384f69add1b520d835a3c8f5.1798025834.git.tvlad744@gmail.com>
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

Most notifications of the battery manager report battery status, which
is not worth a wakeup. Changes of the USB and wireless charger, like
plugging one in, can be.

Make the device wakeup capable before allocating the pmic_glink client
(with a devm action calling device_init_wakeup(dev, false) so unbind
tears down wakeup state after the client is released), and register a
filter for charger notifications. Leave wakeup disabled by default, it
is up to user space through power/wakeup.

According to the comment in the driver, the firmware for the SC8280XP and
X1E80100 variants sends no notification when the charger state changes,
so enabling wakeup should have no effect there.

Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 539065978c1e..946acfcd8867 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -5,6 +5,7 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 #include <linux/auxiliary_bus.h>
+#include <linux/device.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/nvmem-consumer.h>
@@ -1724,6 +1725,20 @@ static void qcom_battmgr_sm8350_callback(struct qcom_battmgr *battmgr,
 	complete(&battmgr->ack);
 }
 
+static bool qcom_battmgr_is_charger_notification(const void *data, size_t len, void *priv)
+{
+	const struct qcom_battmgr_message *msg = data;
+	unsigned int notification;
+
+	if (le32_to_cpu(msg->hdr.opcode) != BATTMGR_NOTIFICATION ||
+	    len != sizeof(msg->hdr) + sizeof(msg->notification))
+		return false;
+
+	notification = le32_to_cpu(msg->notification) & 0xff;
+
+	return notification == NOTIF_USB_PROPERTY || notification == NOTIF_WLS_PROPERTY;
+}
+
 static bool qcom_battmgr_is_response(const void *data, size_t len, void *priv)
 {
 	const struct pmic_glink_hdr *hdr = data;
@@ -1800,6 +1815,11 @@ static const struct of_device_id qcom_battmgr_of_variants[] = {
 
 static char *qcom_battmgr_battery[] = { "battery" };
 
+static void qcom_battmgr_wakeup_cleanup(void *data)
+{
+	device_init_wakeup(data, false);
+}
+
 static int qcom_battmgr_probe(struct auxiliary_device *adev,
 			      const struct auxiliary_device_id *id)
 {
@@ -1888,6 +1908,11 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 					     "failed to register wireless charing power supply\n");
 	}
 
+	device_set_wakeup_capable(dev, true);
+	ret = devm_add_action_or_reset(dev, qcom_battmgr_wakeup_cleanup, dev);
+	if (ret)
+		return ret;
+
 	battmgr->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_BATTMGR,
 						       qcom_battmgr_callback,
 						       qcom_battmgr_pdr_notify,
@@ -1907,6 +1932,9 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 		return ret;
 
 	pmic_glink_client_set_response_filter(battmgr->client, qcom_battmgr_is_response);
+	pmic_glink_client_set_wakeup_filter(battmgr->client,
+					    qcom_battmgr_is_charger_notification);
+
 	pmic_glink_client_register(battmgr->client);
 
 	return 0;
-- 
2.43.0

