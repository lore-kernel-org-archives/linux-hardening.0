Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952223;
	b=2hpwSx5sZNSVr30XzB1rUYs1IghbdXbLS/OPARMGuk21FO/rHvB5Uv94MoVW4S97uTKM
	 EXTvZtu8d2Wyd2vk0FsEkqNX5nCRl4dR9e+hKTAdgAb7SZP1ghhN+xncmprv1dXip/wlO
	 3ytfRHjBqKiLHwlGPFYeEVHyNv8CToL6IpxyImR5fkbXbDktXmdhFDRZ/LBkKgzD/bzxu
	 6Iy7romrxD6eFG0F+SSen3Pn1TD+8JlV/PVhkz7qCLQ6PTOmPEfQk2kOou0pdYxa79ftA
	 Em/KTaPkzLHzxj/wsiNxMuDSRGWnhGPCCERpAIOKZtQ0kKdHddL5c2cq/wKSDfi6tGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
	b=sFS928IYM8cxg8SRdUTsKw1UX1Pixz9duuijXOl/ugAYxhvA60HtQ+95Zq5JcfY7Nh1G
	 KrdAD9Kw0nhGjIeRDu/DltrjvQN9SYEXllFPebKn/lBtjYV8YH2EKMcBkhYxHj8oeJvTP
	 iHQQG4Ocixq8gZQsi6OMbwp2CoOYJGi5VUoDsTQfnShJOamTnFJiWZEd1azK4N1picX/p
	 V9PBx4SYo2zqKDBLfbLhLSPIufqnlEteyA8hJJg0bLw/6G4mznK+S/GqXxtjaPiHoi2TQ
	 bujuHlio+D52oY9GML5/Mkj3A6HVuiY9x5IaRlR5J2yvOiV+CDzMI0pOpDQnBH1wapw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBqXujLN;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2326B606A6A5
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 11:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2326B606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBqXujLN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso39018635e9.1
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 03:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952221; x=1796557021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=tBqXujLN5IgsnoMGvTEcZWystbD2AF3bL8wlBlyWukEqHlRhPZ7mkocsgSbkAzd7VD
         BUfojY//sFqWT0TfKXWKSFFC9+DHWVLW+LeYPuNWCE6hD7UscdB/0r0pD5kAkXWxI9A2
         1Y5EwS96ST9fIyai5TAhPyiVlkqG5k71dGTxHIrFe9HYirGPww+V4PUaBflf0oDngdaE
         OThajX+JYiVXbNEz8eIJnAS5h5bcl25i1WiXePnO6GdIu1a1diLQEVgHM7KokgXsE54o
         6KH9wYyUuh1ugxlEbko3fJCKr5cQlP4V8L27b3R/Uy06Y22lqhiVTYwKghilZQ7v3CGD
         bw0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952221; x=1796557021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=dkhHriIB+d3O0ZMFMX91ZXJVmty898VQ8l4bVVjUHBrzdSYJCu61wBm4XMVPaMoDFm
         rgZNO9Tx8M+sIDKGCAEvTHtVJY2MOpTH/CuJ4jjeH3U/iUu8cMQcp2irS5+xEBc2OMvg
         TgX6cZen1PNf1xL1IGkcN+816p9DWqui2l/wOuu6lbjQ8gGczviL3UL+NJs2/Uk4fI50
         fxZw9lrfKtRDvBkpyTNhSUjun3RXFr7B2sq472xP8oFTgik9JI8kFWZkq+b8DQfswHD/
         VJINcuZba/0aI+oEdj0FwwAUxYTxF/2SAV2k1jxmg37i+Vg3SNmc8Eb0UM2KHLacQXGB
         0Aqw==
X-Forwarded-Encrypted: i=1; AL+hErEuRDxtoTdBbEEks65Tlo9XDx7YQVQQafX2udangfMTaIGU6lfIAqZCMXslseb9Shj0pgtPpuR995NPPKAfajM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nwWc4jr4BnWqhv0ik5mp9WVATWP1vsMq9AfBe0IjYEhHaxRY0
	I3D3bpOneS+8QeaXxzSIktMGWvbmxB9RIPxQ0S0v91HrSlYsHyFMyg3mEZzl1TeFTaI=
X-Gm-Gg: AZFdTZcCAhSqZamg85BLIb7fzURvdSeberbFBUvVg8oiIDSXnAGPS7I/4KYXg4ljxXo
	D7NSAOkp4OMzUguUKFi6zYfWFLGjMW8mSJb+1pJ0oKKvfsShQ5ChaN5oBspG356G1xAuGx17ebS
	liJnzNBGWGlmHFjnrzRNEJdZDl1IduuzVPxS5LHYGiKNsgaas0vIjl74St4MxAzni8+LZYm/7fx
	5I9pajVm2UsdwxT4m6xjO5urHdQphIRcnSWERXUMf+18fJRqNFQCsBnKSB9uzbpGrFtgjhCJGtn
	Vu0dlAKzHM18Uf1FeBVJlLsWWkpDhnYSSb8t+Z84E3Q68gLwu5B8rf77C2LURKFFKUfskD660aK
	NeC+5nZfB+DkvCwi6BtYlPRoCuwKWXC9xMPd4FSc/BPy8N5sUHh4VhCbpl/C/1+WjK71gR8HaXC
	Q2lyWHgvnO97s/5fRU2NIhX4ZPBFxzbkIu5vVKEGJgaYI4yHqW2LmEGBYLvKvWA5e1qOXNeC1qL
	5UezMHD2LbpAGcnKHupofURdmGkNljtHfwS+ZsEIkdi679+xGX2mKpBejRldbyMwE6dKm1gHTqj
	bBhYdCBOOcChdHIrZthb4XxTLKkisgVdc2gmYhYDfnFbjck6emvR162iqgBPKDXpjSD4MSPXfBn
	7Hdrq8CNdlng2Nz1ScCszBNePm2Pw8+3VR5+yXkmplNtln5sZng==
X-Received: by 2002:a05:600c:6744:b0:4bb:afae:150d with SMTP id 5b1f17b1804b1-4bbafae24acmr202647815e9.33.1795952221531;
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:35 +0100
Subject: [PATCH v4 02/14] dt-bindings: remoteproc: k3-dsp: Allow a second
 sub-mailbox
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
Message-Id: <20261129-thames-v4-2-003b1e3365bf@tomeuvizoso.net>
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

Allow specifying a second sub-mailbox that could be used by the firmware
in addition to the first one, which is taken by remoteproc.

This is required by firmware that doesn't use rpmsg for their
communication with the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- List the two sub-mailboxes as items with a description each,
  minItems 1 (Krzysztof Kozlowski).

v3:
- Initial version
---
 .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml      | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 278b88b7f906..61aa27a6bdb8 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -51,10 +51,14 @@ properties:
 
   mboxes:
     description: |
-      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
-      communication with the remote processor. This property should match
-      with the sub-mailbox node used in the firmware image.
-    maxItems: 1
+      OMAP Mailbox specifiers denoting the sub-mailboxes to be used for
+      communication with the remote processor. These should match the
+      sub-mailbox nodes used in the firmware image.
+    minItems: 1
+    items:
+      - description: sub-mailbox used by the remoteproc core
+      - description: sub-mailbox used by firmware that communicates with the
+          host by other means than RPMsg
 
   memory-region:
     minItems: 2

-- 
2.54.0

