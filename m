Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952221;
	b=O+aBvMWN2w2s3k3r4N35ycocnOZ9AhV23HICwtrZMBE/Yr8uJt7ZOnqJpPa3vI+ij/sb
	 wgSUQrNzl97+L1WBJ92BAeUK82ukjqlppJb2/U1spA3lMBVgXgMHde5JCHPyBZqQelNUp
	 rrY3mhrXZXGMjJ4wMjpF5D7WEsOXOFht9TaxClO9dAM+1P3ik2NrdcWZuP7voGF57wDtU
	 KX/bQTJmDoK/WaZGXJuVHuEN3F6eLFXMlp2n1j00ofJxHfv6rmecItSXZY9GrcZDejXnS
	 2hxuc8fwNOfzblmPqC1DtnaXLSguhvQbYvv0fsKEkDdEOUwb68Q0Voprpc/AiqqHc7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
	b=X4hrur4PaCPcJS1JyFgAa8IWKqd/hkZ/HuXtRV3gcyF2rZ/mukFXIrqo+8ReET45ZLK0
	 tZFC3TK40sCBvFMiTqNBszHlZLcIlJ+HDcsK1MerpITclrNh9QzToBZ7wK/0GgqglfsUv
	 LYMcnDs3O7KR0c9BIGDcFfWCUPw9OEnLvuv88FzfRMhu7TxCb7g/fCWd+gYK17RkkcH6c
	 dShQ2VUjPTqZnIZvuiYdPkSKr7sV4lfwynm+CmB3TNOBuXh2mtQDfSUDk4N4AOnOqYttU
	 Ig462/q+iHFaO3FIgc4nE2jr94suYDrU/KPEWeU8FfCLRh4JrSg7FDkwHaXQBdWz3Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cS3GBw0f;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF925606A33D
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 11:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF925606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cS3GBw0f
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a32576da88so5454147f8f.3
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 03:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952219; x=1796557019; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=cS3GBw0fypg2UMxtiMDBFyWqRvpO/EH08GEi/kL7F2NTPmkDOd0T56ZMengB1NWUX7
         gxy0yakPlHUYMJlWDEtiLVNovnI9ZG4H/72TaV9n71ROZKvZYtly6nII02EU0AWca3SJ
         Q3BkmH2ih02997VSQkpZz7ipzaR17fIOKITdtaOyPC4TsTJRjnLow9RScRI/W//Jw1xE
         tBCmTPVwWje26nHnuWbVqcpomYKWDwZvLKvtwPkonYKJQn79KvqvJf3FTxmiEo+PNeGY
         A2DhWgDL+ZSOi7MQMWxvOVTVK3G5I0PIVhsOaZUDgnVNcwSXvWJGI6V7EBvFbK7acLed
         TLCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952219; x=1796557019;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=OgYrfbQcVTB/WXYxLqtvCmnlvmSsDTm/mFYrxRuP6d29C8iJmlVWFRwwXGJ4Y5IDQL
         +Rd8pujQgX3rgGngpK4vwRX4zbgEDpHsLObideutxiEfYgbh0EDKP0NjRwTF+paDrPF2
         KzJiPZLDabSOquBfIKQrw9A/a69rMeHlGFnYOJN1jeq5uboXyiiNWhCu5Qad85/zBHez
         hnc+kThCvVjpewMhfx9WS2GuiY/wMMg2XiZWzHxx6dlbJfnlB8JSySU6wOXP1o7OuzR+
         duuvySH9dLXl/dT578PSV5StYrP/HQycloW7h4EPQQXtW51kQNlPvTrcxivQ/kjelsc1
         gRdA==
X-Forwarded-Encrypted: i=1; AL+hErEixfJnMSO+NmRnD6Z6TacXJYcGB1JQkQ7PGAl2uPM+TzZ3o0wzskUcH9AEhhmgf01NNkW1WQmoRoMfjUZuT40=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Y5LZpoF8Pl1wgxvFpQHhM/bymHAYdPs1wKupcJX5lcLedWsQF
	3WearjGlj4qvOOA2uGu8Rtl0Et5iPnIB+xy67vyExydvUg5GRpXQW3q5PRACB1HOn30=
X-Gm-Gg: AZFdTZfvf5emjv2xOSDEeOJuWhKZs0fdV9EY1cnzuIcgvgqXpdp2CCZ0x/38ST1YFK6
	tKkxIMA2UcKma2Px80oQJ6RY8OZmrzA1Eb2MLqnwvn8iPg6z16X4ySX5JeYLk7xDQ6z3YKEcv2Y
	w0/3/B5U22QBQ+aF3u/Q7ucdjI50tMUNKbLO5qQkLQHjMSmGhg3J8sGMfTo1P2kJAWE+0Bni3Ut
	y/BitZCaXzPFGmzrCUK2xyJ/CAoK12EUmyi6St5O+/omcy4YAo4iMzAcKCiHd6SMvA6G6OoJ+YP
	F05iyZbE1QiERRlqOCl8y98txKt5gC4aCLSKYCwOyAErG4ph13YuLciVbukz8EihjT4+Qo8f8wo
	vq7FlUeexcpgC1fPN/qOTQ8bN2VAHyG/OEwSg/pgOKjgaHpHG6WcjWC7aM6lLpFyw/0obRcJHmh
	SZgAvTrMVTS1g1RAqsdneednzWnWfTEyDcSKDxKrWFeCywxPko/fXhGDpCCnwdKu+3ov6LBnV/t
	g+S/xBlxKER7kggd52FU8HMIM56UFM5oMuuveoYjVBglqB/yL1SK6YbtIncXwnk3J8Uvae/uMHe
	hQBi++B1dsZqOd+JOYwYlDW9zhuSYCNW1EKQBeThsOmYNCWk2WnEbAbysfq58GXy0YO7vll5qfD
	4TQyPoM1Atzw1dSZ5FZODqBx/Pm2OGGyiEjV4XMRAULvy9EPflg==
X-Received: by 2002:a05:600c:848d:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bb88940f1bmr599635895e9.34.1795952219141;
        Sun, 29 Nov 2026 03:36:59 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:36:58 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:34 +0100
Subject: [PATCH v4 01/14] dt-bindings: remoteproc: k3-dsp: Add the L2
 auxiliary and DRU regions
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
Message-Id: <20261129-thames-v4-1-003b1e3365bf@tomeuvizoso.net>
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

Besides the existing L2 SRAM region, at least some C7x DSPs in K3 SoCs
have an additional region called in the documentation "AUX L2 SRAM".
This is just some more SRAM that is accessed separately.

Also add the memory region for the control registers of the DRU (Data
Routing Unit), which allow starting DMA transactions and polling for
their completion.

The two entries are optional, so existing device trees still validate,
and are allowed only for the ti,am62a-c7xv-dsp compatible, the C7x
generation that has them.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v3:
- Initial version
---
 Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 8b1ed384ef22..278b88b7f906 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -122,11 +122,17 @@ allOf:
     then:
       properties:
         reg:
+          minItems: 1
           items:
             - description: Address and Size of the L2 SRAM internal memory region
+            - description: Address and Size of the auxiliary L2 SRAM aperture
+            - description: Address and Size of the DRU real-time register page
         reg-names:
+          minItems: 1
           items:
             - const: l2sram
+            - const: l2aux
+            - const: dru
 
   - $ref: /schemas/arm/keystone/ti,k3-sci-common.yaml#
 

-- 
2.54.0

