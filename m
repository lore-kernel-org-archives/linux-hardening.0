Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026492;
	b=V9AslMNmJ7pASWW2sr+UTwHg5usNgnDOyc3bx5t+4qvuKWDbsO6g4BcGDG616x4RH5J9
	 aruUgVVPE9LgVg8vLTdJ20ngm0kdDAsHN9PQvkyUX0Sn8pthfzylNG9gZhc5Xa49tCnJ7
	 9zy6IlBZRSCqvDsYxmxCbjUWhE9/OQ+gDFGvC+VzLT0nu8FegS1VPCYrluvDeibVfQDYU
	 5UHaJRWMXwnk1dOoY7sxxmA+uITNHaOpYlF+rpeOE6EDVhPhSosLDhidh+UMTxWI2FblN
	 2TjeWfZ8NPGIa3dheg8Oq9YhPICem5o2mwlNXMKPC8BMVfGAcdX/lngvEnILVCEkRbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GRXrPTIm8HBxlVdCCTdlAFxgGxDRCZuJBQCjWg2n62g=;
	b=wp/drjnPMu8gsVYAYhgEn29yz5fhznFvQL//x+ntbmrtGwWJqY1707SHbi8iWtenyO9W
	 o1l4mprEXKwtY29PLECFyNj4q4BW/je+6r1IrpIUZoWQUePEqNHYVbbF9UBZdhgZ4ED9w
	 v2jJPlQxhZ+JEsg3bKH+0In9DxQP+UtQ3emaj6z5kuviEw0zdbHXrtFJl5wy2vIMvPqbo
	 tgrz5cpyRHelmR5kXRkCkvTJ8Zhxinhl7+zPfAFyKN7fOQ/0NyHJBFLDh7Jo9ruwaxQz4
	 fnihrKC/Pf4tSBIkYQz/jy6Hl0U8sQLI50FDKe+Q37FMftIns9KTfXxXdJtef5rzgeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUUZCti1;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104F9606A337
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 11:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104F9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUUZCti1
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso1001068f8f.3
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 03:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026490; x=1798631290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRXrPTIm8HBxlVdCCTdlAFxgGxDRCZuJBQCjWg2n62g=;
        b=KUUZCti1rU7Ai8bfOA3tL4WssOb0Qlv9fguSGlYj7J2f/e1946txE8Ha+ZPwfSRlt3
         Wc+CKQ9ndJ78YuWgGmYi2LjWRWjfMutJ5mxdWLa9Ga+NWqoyvwJjTWHUJaUgMziGXSaC
         AAAyyxuIB4fjH+HqADDHdhmVy+Gh6kjQDdtQeZoT/kc1v8VNTM2gcL/xq9ebMUCCnIIT
         QYe+6s5smbG31ar21Nk01GSXpwj9xY+BZcJ4aKfPOZ/cxEuUMpFyz5eRz6m28hUgCZKf
         vSFc6JLAzT6ss/1Yk8+KSGZ64HZNqstzy16sRruKVcN/udMSuTMGhphEOTl3qyr/tbGK
         GJdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026490; x=1798631290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRXrPTIm8HBxlVdCCTdlAFxgGxDRCZuJBQCjWg2n62g=;
        b=lhbt2E9cAoi58MDEy0tTcZQmzWXNBOcYDwnjsdLUEQkb/rjkgc8L7F+CTPrqO/2x7O
         ee4N38ZXoG0em1b0aUmiqcT/qZsy/OYNoUvW5rnqbZIFfzy8rVZY6KzCBQKfslgbuj5q
         Qvp5Gk+ac6xD98CqGxRSviXBzOxBta1tKIJTr/cvMcA1+ZP33i1L7+DjS7CmsyGFvjN+
         lBSI16OnS0BojL+L1jCkwOcGD6C3nfV9GA99b92giAlAzU7TEzhx9bFuN0q/3h81Im6u
         QUZ+e6oMVzhM4cclKAUS4BuRJBkWrbAZ45EbteIkNkKOTtvjxzCmmudfTfMmvNPur4di
         3Zbw==
X-Forwarded-Encrypted: i=1; AL+hErGWVioUFEHzk+pmuQSLnDKP9D1Wchg7S/a56MrqnHXfWVaxkekBP8Z6CQJgpx++cIta5RIyII8uN/v9F1dyuJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPAMuSlvQ1f5ttCfqibHsyCjFPrFXUzI9m6N2OpI5J2HMxzDfp
	3q9yS0csW/CTH/vOpukMMtr1UHZ5u4T8MsdaXqK0OvZFNLQZ1TP4MBTr
X-Gm-Gg: AZFdTZfAwWR+sSa71XCrUWxog0Xz2WA4B0+kRsurzglss3vLGiqQ4i/7iCvLy0BJek0
	WUiVlB4Jd0V8KrvTVVBqjOwESmxY/hLtGx+3fqE72EGuWpSMIgaUEP07nDYX86De3PlKBLi2anp
	R2ZXXqCYr0zrRauQFwCpxC4BFEESfXYO2/JCZW6z5I4adQO8lKtm96PYnol79mIEVjelzA/erBy
	RksaLdp6f552GFDKh2v91zkQ6JxwHf7sH6uQhAnNPHI8hxyRPZ5MZbtFdUskbKZxrM422TSkKZ4
	8yoo9qAi7CPbo/a2dwH1RRhYFKF9ETkwav0WOkaXWYaVfxazO5xtC3DiwJ8wRKFb4coumqDK6gd
	Zey3GAXZCHl62oDLv4F8H2+Uu2WMB9Z1OzqM+Dx815A6U2CvCJlXw052rQRc7KACnIvxqHIZnj6
	QMMFOAceR3VpZueQBrAp2jTLQz0cl3yQ3K7yU1NyMC+THqQrvBCHPnY0zux5/ntdDhnZBmAEAhn
	jUgke0RAjiUjPXwVdcqbuO2pRk/tlQzQZKqzV8Nlxcn42Nfzco1XJGfszK5wOWicUMkXxOdd6dW
	1JbaENM2Yj9d0cyj0b8Hq+efzwnnvTK5MJRr6Vxw9j9QGGr+ZJNOTkeUv+IWDvEJ4nyZcWgEfLR
	ZNw/CvABYg10spGl9BS0=
X-Received: by 2002:a05:6000:4283:b0:4ed:35eb:5722 with SMTP id ffacd0b85a97d-4effb796fdamr9034459f8f.2.1798026490296;
        Wed, 23 Dec 2026 03:48:10 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd150dasm24384871f8f.2.2026.12.23.03.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:48:10 -0800 (PST)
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
Subject: [PATCH v4 6/7] usb: typec: ucsi: glink: Wake up the system on connector changes
Date: Wed, 23 Dec 2026 13:44:36 +0200
Message-ID: <687015eade2218a5635482cb0a086162022b1e76.1798025834.git.tvlad744@gmail.com>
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

Enable wakeup on the device, so that pmic_glink reports the UCSI
notifications as wakeup events: plugging a cable in or out brings the
system out of suspend-to-idle. So does any other UCSI notification that
is enabled, such as a change of the negotiated power level. User space
can disable wakeup through power/wakeup.

Notifications that arrive while a command is in flight bypass the queue
of pmic_glink and its wakeup events, and only CCI tells a connector
change from the completion of the command. Report the wakeup event from
notify_work when CCI has a connector change, so that a change in that
window still aborts suspend. CCI keeps the connector until the change
is acknowledged, so a command that completes before that, usually the
GET_CONNECTOR_STATUS for this change, is reported as well. A completion
with no change pending is not.

For notifications that are passed on while no command is in flight, hold
the wakeup source of the device until notify_work has passed the event
to the UCSI core, so that autosleep cannot suspend the system again once
pmic_glink has relaxed its own.

On SC8180X the altmode notifications have the same owner and opcode, so
they are wakeup events there as well, unless a command is in flight.

Jishnu Prakash proposed the same [1], with the event reported from the
callback, which queued notifications now reach only after the system has
resumed.

Link: https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56df24@oss.qualcomm.com/ [1]
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 33 +++++++++++++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index b6c645138ba1..1775071347f0 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -5,6 +5,7 @@
  */
 #include <linux/atomic.h>
 #include <linux/auxiliary_bus.h>
+#include <linux/device.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_device.h>
@@ -13,6 +14,7 @@
 #include <linux/usb/typec_mux.h>
 #include <linux/gpio/consumer.h>
 #include <linux/soc/qcom/pmic_glink.h>
+#include <linux/suspend.h>
 #include "ucsi.h"
 
 #define PMIC_GLINK_MAX_PORTS		3
@@ -316,16 +318,32 @@ static void pmic_glink_ucsi_write_ack(struct pmic_glink_ucsi *ucsi, const void *
 static void pmic_glink_ucsi_notify(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, notify_work);
+	unsigned long flags;
 	u32 cci;
 	int ret;
 
 	ret = pmic_glink_ucsi_read(ucsi->ucsi, UCSI_CCI, &cci, sizeof(cci));
 	if (ret) {
 		dev_err(ucsi->dev, "failed to read CCI on notification\n");
-		return;
+	} else {
+		ucsi_notify_common(ucsi->ucsi, cci);
+
+		/*
+		 * Notifications during a command bypass the pmic_glink wakeup.
+		 * CCI has the connector until the change is acknowledged, so
+		 * this can report the same change twice.
+		 */
+		if (UCSI_CCI_CONNECTOR(cci) && !(cci & UCSI_CCI_BUSY) &&
+		    device_may_wakeup(ucsi->dev)) {
+			pm_stay_awake(ucsi->dev);
+			pm_system_wakeup();
+		}
 	}
 
-	ucsi_notify_common(ucsi->ucsi, cci);
+	spin_lock_irqsave(&ucsi->state_lock, flags);
+	if (!work_pending(&ucsi->notify_work))
+		pm_relax(ucsi->dev);
+	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 }
 
 static void pmic_glink_ucsi_register(struct work_struct *work)
@@ -374,6 +392,7 @@ static void pmic_glink_ucsi_callback(const void *data, size_t len, void *priv)
 {
 	struct pmic_glink_ucsi *ucsi = priv;
 	const struct pmic_glink_hdr *hdr = data;
+	unsigned long flags;
 
 	switch (le32_to_cpu(hdr->opcode)) {
 	case UC_UCSI_READ_BUF_REQ:
@@ -383,7 +402,12 @@ static void pmic_glink_ucsi_callback(const void *data, size_t len, void *priv)
 		pmic_glink_ucsi_write_ack(ucsi, data, len);
 		break;
 	case UC_UCSI_USBC_NOTIFY_IND:
+		spin_lock_irqsave(&ucsi->state_lock, flags);
 		schedule_work(&ucsi->notify_work);
+		/* notify_work relaxes it, also when it was queued already */
+		if (!atomic_read(&ucsi->sync_pending))
+			pm_stay_awake(ucsi->dev);
+		spin_unlock_irqrestore(&ucsi->state_lock, flags);
 		break;
 	}
 }
@@ -498,6 +522,11 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 		ucsi->port_orientation[port] = desc;
 	}
 
+	/* pmic_glink reports the notifications as wakeup events */
+	ret = devm_device_init_wakeup(dev);
+	if (ret)
+		return ret;
+
 	ucsi->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_USBC,
 						    pmic_glink_ucsi_callback,
 						    pmic_glink_ucsi_pdr_notify,
-- 
2.43.0

