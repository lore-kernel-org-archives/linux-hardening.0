Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026358;
	b=vAftcgqNxxqIA48oOD0lGB0EzFn1AeYfctSYSY0xaDjrhC4QHXC52Nghjtvz4tQB6Cv5
	 PLoXrZhOo86RbNcwCTytwWjx3+K3n8L9fMreWDfDeMUIM79KcCfhdLolwyvn2qXvDmc0R
	 E8U0WxPze/SxXnnBRzJVejMaRt9m+toDtMhjij0cJCCq+PlkAXY7y8PqxXAWj1CgG/Wkj
	 4kEXGU1b/FM7v9KezJ3571A5NFGudTW8NGBnADavpJhkpRO2Q+yx2gPlv2I5lKNT/01ad
	 lCDWDoIgn+gXAgK5BsgBDLURMJMxzJNaMK2BEUHcOqp4YN2tDz0N10U90M/+jiTrigg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8kCtt88lFaq9aUm2g+nlll0JwNrrdf0si+x29IC7hyg=;
	b=z97fmsEsWJ4i9VICTEVAEEJBfpl7f1EBClE7VgY7mzxfXD6UAc5rihiYXk1tPKZBYViM
	 Eh1Ejhni5XeXz1PpScHuJRSn/6tQHcI/CRnOZNnJy32L4DkWbnLdTQttnZ5mGmUd92fam
	 gDizlxSQ2VyksZ57yJCOSJkw1HKEG81DL5toJsp5foCd3Dbc7I5gXvvTKA1wSNRYrunuw
	 4m74ZmZCenJFVjRv8hBbyYdPpuLDJld1ADw/3iXmun8B538umANbWr4mfyW5CRfeKgiUH
	 4ZHw8mrWogDbSMHZ6LA8uNjrgbI5rJDrLoilqhU/vpzSN7mdhhnkIM98Urkakz4TY6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCSIQ7IQ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188EF606A338
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 11:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 188EF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCSIQ7IQ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efce28383aso1104333f8f.1
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 03:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026357; x=1798631157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8kCtt88lFaq9aUm2g+nlll0JwNrrdf0si+x29IC7hyg=;
        b=pCSIQ7IQUtPyTazDnzx3fAZj6Nzv4yO0Y49hCWctMScPO1IDA62ueJS/8UK6JQRyVO
         33oTmbFHCzSkltFpSYbRMrsMljx2LlboCqbJcYCIEjuTe5V3rlyzUnBfYY44O3CVf6JL
         Lr3Oxg//TQuiShN8zvgprCZbcThIUmZe7MNzXEasQ0Y0jYXdIRqBks+MrlbLcu+e62iY
         luoCikdGvilo4l3G3GNksmaPGfb4+V/5s7K6mxMKhurwrb+i1fTR93nsFax5iMbDVSF4
         NA28vfNiCNfbIyPfeiBCaWJ7wR7hXqeIagn2bCmHolijm5CoicfR3W2DhTfvHId3o5lI
         DRAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026357; x=1798631157;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8kCtt88lFaq9aUm2g+nlll0JwNrrdf0si+x29IC7hyg=;
        b=Oa6S8N9SKz9exnRw4g+qcy8D4PCfeZ4D41KA7JY7jh6hwjepoC8z9ScKUPog911fh9
         GsjY5wMK4RVsq47OucuT+Jk1Mwdgj3rKJ7g8sSa3GyDAAsrCXDEL+YRgTWovBKxuSyN4
         Ht/7j2QVisetHlq54UA3YgBuC4sEaRPDhx95QUsKyq1QOP+SFMHL+rsTJ5kNB/h9CUSC
         21yPP+1wny2mmgGse6ih24WKfNDi9wv7aDffdQrfi6O813WVckBfbBz7aZH3qMgqcMcK
         WcxK7b6Fx+wV0HV3mLlrg8RvlEAvoWSGyfox+0Osx79ehGYcZy3OUc+yTbwlspiF0UZq
         QGug==
X-Forwarded-Encrypted: i=1; AL+hErE4bVy9cSgdR3wQMF8vLruZM5zvatz/ZmZm/7rQu/4pnihjCjKP189YY/xGbJLihpBo04uQVs8eH2216tez73I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeKNOveBu/jszN0epkSa8hBBOvBEkTt/tl6vut0YZojXADin51
	mimWX9IXTB9IY3qVspqyeZdtbtxRWOOQQQt2pLLna4mqOalDPO2LoxUG
X-Gm-Gg: AZFdTZf5FHeemnGnnm3xdvmO7ewoR52tjdV6vxEq9oBVO7NbZThEC32CaOcxX9XvGsl
	peOqaIGuIMs0Nay2z19APhsGI/1WiX4ZZBs/W4/Whp491MiK8cfoDRl1QZzxQFEMdVDDQ20FviV
	H5L8OowoPCQfckMW6zaJR9M0YRup5/xSgm6slPnOxJ3dahX+DE8eKoYv9ixDWhKxYz/53ObDsFx
	MLh4+qRFoZ2AVO6ahFr8F0sdtcrPoBXTfXWtxxsAltpfeztJkv7smUx/Fv69jUhEA4jlMAT4lFG
	0O+al5hKj8ArwluHEYb4GDGIK8ffe5l+11OIR68VecRMuZrgpTlf/Wsu1TYY0qd5OQEEpEz7PYR
	XKAA2t5GUryXkujPqrfLJCw9Rg9pPMgbE0eH7LrZrODc+R4+BhfgAV72HKTdLKTAWDXcb/UXS4W
	YrJJoucjmVNp1ujVqIXZEcAySCzhWUzNfhy7Be5Or36iVeolQ7VkiywQCkjlv+QU14P8RZtd5w1
	m5nc0+aoCGwr21jSVQ1Z960iyc0zCFCfb2wm6XQ4uNd9kf0sWfLnLVJLbNb6UdJFY43YKVrjSFJ
	d28QNqoptqL21XqAwFoZg7FDnG4R7CWfcAtdPOEWOzmNhOL6I4Ew6O7G7v0dfbZFfBH506nZGJo
	vNyb3CWqXtdGR0SDBY08=
X-Received: by 2002:a05:6000:454f:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4effe7c2ff9mr6949104f8f.11.1798026356609;
        Wed, 23 Dec 2026 03:45:56 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm5342558f8f.45.2026.12.23.03.45.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:45:56 -0800 (PST)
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
Subject: [PATCH v4 2/7] usb: typec: ucsi: Disable notifications after unregistering the connectors
Date: Wed, 23 Dec 2026 13:44:32 +0200
Message-ID: <e3e6175614d3b51ae83f81de942a016692b6fc32.1798025833.git.tvlad744@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ucsi_unregister() disables notifications while connector work or a
partner task may be waiting for its command to complete. The command then
times out, and canceling the work or unregistering the connector waits
for it.

Connector changes are ignored once ucsi->ntfy is cleared, so disable
notifications after tearing down the connectors.

Fixes: 74ce3e412748 ("usb: typec: ucsi: Optimise ucsi_unregister()")
Reviewed-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 0ef695cdecea..b76a528b4a45 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2511,18 +2511,15 @@ void ucsi_unregister(struct ucsi *ucsi)
 
 	ucsi_debugfs_unregister(ucsi);
 
-	/* Disable notifications */
-	ucsi->ops->async_control(ucsi, cmd);
-
-	if (!ucsi->connector)
-		return;
-
-	for (i = 0; i < ucsi->cap.num_connectors; i++) {
+	for (i = 0; ucsi->connector && i < ucsi->cap.num_connectors; i++) {
 		cancel_work_sync(&ucsi->connector[i].work);
 		ucsi_unregister_port(&ucsi->connector[i]);
 		lockdep_unregister_key(&ucsi->connector[i].lock_key);
 	}
 
+	/* Disable notifications, no command waits for one any more */
+	ucsi->ops->async_control(ucsi, cmd);
+
 	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock) {
 		connector = ucsi->connector;
 		ucsi->connector = NULL;
-- 
2.43.0

