Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952259;
	b=Rw2GCBKra+BGEqU8w68efSEr6tzuPs3eVi5fZI0vfVmx+lWakr4wpjxPnA1Qku9Ebs7I
	 5OrxHmbdZacngevQiMycaH9bzB/2oWaTTwlHGzBVa/o2bEkIJz1NkyWhRq19dJ5/G/Owi
	 jY3KG4jzJCNYrbJMoCmnhbDvVujh1f01qfPLqKsUqu1KSh02l/zdzMMdCzee3Cg9B2x4m
	 RrUCYqx8by23x+cLOmorSeHmyFZj1YPz+m1TnE6Qyc1d6w1HQE4kP5YmI0oE+FEG0gpBY
	 H0kIxJu8885p/f1VPKjxDf9a5jLveY95xTJBqF0viNkzi6hOlCgfftSwYuWMbWAJwdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
	b=dEBsQI/u3jfehkQUNBS59lJQG/QrLQYEGG2+YJHWeK93oV38OrPETePxSMCffeNeic/W
	 gj08dj0rIW60r3/Ux45YyXqkf5xxHe1ZDRunwFJw+eHjMwYlurNc56cvHlbeLI5ssg2Hq
	 Qm1mWOLVGhdbmsIpL+AQb6nSLXd57+tMVky/RGv1d512KFOy9B37lFIutnY26UCKqF9Dy
	 7OMuY2Zahx97LCaYUb0J6ElpfKMlr2y8oSeNrX7+/bDTaEhQnKsFqJDvn2gOUVI396Ffa
	 55ImQcBnB6C/x0O06Dx/PbdCn5G7cMmydHHgq06ZYlGndaLAgPTSiKIFiYiBCpS6CjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFeDmLI8;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C701606A6AA
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 11:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C701606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFeDmLI8
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e09aa5264so5549631f8f.2
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 03:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952256; x=1796557056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=oFeDmLI8mznGXOQH/gGfc8VVEZhuo0GTsiYBcU0ONxSw+dqmJm4+7LarCaQvE4frnj
         ZFunqRY+n2Dcd0JruWzxtRfLt43EBHcRGt5eBddkcchDFghNbqXHIhUqq16GdXjvlJuN
         elRYtTQwii2HbUhrHp8/WBuEhlMQ+CObJjotFoY5JjRq3fqj479rt3AmZ6fbNeDzlgqQ
         1oEcyjW15fX7HTrKWOlf4ivC5AjbAg6wXOtBJqdI1gaYXlW/Oir3N59LoStf1wOvqC1x
         qTP+4PrPD3nq5nHikqrgh+PXxMm7h0gohneL5nKFubSiyJ8W9L92a4pZKp2nFxLR2RjI
         pD7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952256; x=1796557056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=KHKV/6r/mqoVpX0IG0lh+wtxMEmIXyJ1G67/P4GlfhU8lLwucFsfnE83nnmts2ZHHT
         0BgTr2ZRXWTCBMnjcW4xbkHubrWe0B3pZHGfnN3waVE5R98MPTfE7wS3ZCccvk0Uy2s5
         N9biaeqoKp2wWQ+qepkQ5aUNlJToGqX779fT2CyRi1X80DRAjcs6WAQ0FqYPDd1p3ra0
         K4EvbT74BgoYd4JxsAIcDBfp0OCnjOTneV7X435fUOXjUEyasPCMI7BajKPOH9cCXx3A
         nGAFz/GAev1KX9NZbL/9Kb+rRvNKsn36+DRXwIDnEMl4E3/hfV2C3PbnBb70smuaxzN+
         VQzw==
X-Forwarded-Encrypted: i=1; AL+hErHRBtxaTxrMUYvHraz4WB5DB2jlnOt8eDKq0rjiI1SJ7XKsYcWWxRMeFpCNA8KUJjVQLxzyzxykZsyxSWEfNjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z//itWHCOWNNZF0X9KoeJdSeGroqIDr6Eh4PbJtwrMXy6Y5M/G9
	uyCInAjpK0h5VsPyiQEyV0Uy9MaYo3J5cIvyGmfOKorosZ1bT/tTnjRIc5f5YKmlCN4=
X-Gm-Gg: AZFdTZdJT6PWXgNHrrkOy8EyR7INmz0qD5eSYsMIRV3ssS5qVcB1lZ3Jc7Xr3YLsS1r
	xcWdJ9k90ZvKBWGjUzID0+0GrB8FpIzEA3OnoKWKziHbQ90IY+JhbJak1YDHqxBtMaTSgm2jDFE
	rtTq/lyD0+grMlU2hQOqpG9Al+Bw2AxCnWUasPdDLbozpu0ylvGZZveAA0p62TrfUOul8yp76a2
	CYIKOqIx5KtZ5vHXXLydDfGgC4ZklKhg6JZKCWwxjAuJTscrinv5K+IIJPWm/xYbNuN+YExE5ry
	iWpyzUtWLOSw0ANXj+1GZD/NlEN2F3kakJr8ECvJpnIvWgfVkQ+87Oipm/kCNlRFjNsV3bKLJR5
	o+j5sSHLb94qKPYIIX4Bp1o+y3hbJrnZVZuTffosDBW61yTvYq/umcIqcqG2W9hdoQYZ0MvkiNU
	cGUkq0Npc5ufLfpKfbheHxmUnViLmT9JfYQ3qyQX4tLCAL6+TrgQapRK0x66SJqae4O3m4rZl5v
	aC3J26T6XBGo/ClxfAG/QmoMaEyWrSXNGgJCulSmBGcmPKO99Pm17VhpQGyczhjWsI+0DzUYKnY
	5+8EWXdxx0FdBiwGW1L3jK5r8rtqT/LTDQebVmrw86qwWrrOl9l1dNAMhJQFgVHjhJ0sOS1Vn+f
	1okYrGKr8+FaPUcvk/WCVYwA/FFO54LQtdQ+CPay2TdoEMFnx4Q==
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4abaa97737emr58068157f8f.4.1795952256014;
        Sun, 29 Nov 2026 03:37:36 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:34 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:47 +0100
Subject: [PATCH v4 14/14] arm64: dts: ti: k3-j722s: Add second submailbox
 to the C7x cores
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-14-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

For firmware that uses something other than RPMsg for communication with
the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
---
 arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
index a59c3648d805..611220ff2655 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
@@ -86,6 +86,11 @@ mbox_c7x_0: mbox-c7x-0 {
 		ti,mbox-rx = <0 0 0>;
 		ti,mbox-tx = <1 0 0>;
 	};
+
+	mbox_c7x_0_client: mbox-c7x-0-client {
+		ti,mbox-rx = <3 0 0>;
+		ti,mbox-tx = <2 0 0>;
+	};
 };
 
 &mailbox0_cluster3 {
@@ -100,6 +105,11 @@ mbox_c7x_1: mbox-c7x-1 {
 		ti,mbox-rx = <2 0 0>;
 		ti,mbox-tx = <3 0 0>;
 	};
+
+	mbox_c7x_1_client: mbox-c7x-1-client {
+		ti,mbox-rx = <5 0 0>;
+		ti,mbox-tx = <4 0 0>;
+	};
 };
 
 /* Timers are used by Remoteproc firmware */
@@ -152,14 +162,16 @@ &main_r5fss0_core0 {
 };
 
 &c7x_0 {
-	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>;
+	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>,
+		 <&mailbox0_cluster2 &mbox_c7x_0_client>;
 	memory-region = <&c7x_0_dma_memory_region>,
 			<&c7x_0_memory_region>;
 	status = "okay";
 };
 
 &c7x_1 {
-	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>;
+	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>,
+		 <&mailbox0_cluster3 &mbox_c7x_1_client>;
 	memory-region = <&c7x_1_dma_memory_region>,
 			<&c7x_1_memory_region>;
 	status = "okay";

-- 
2.54.0

