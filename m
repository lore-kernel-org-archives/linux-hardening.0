Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898548;
	b=UwoYfcs3FPNERBB3YrVbOCGRdYFHBCqx7LFm28xllZEMPxOJC6wCzDXRtBoNrATwNzH3
	 nNInxDT4qu/XpUdYfioFcXYvsS9iJxMkGuL2pFKRGDwtE34PVndBLofSRO5iwgO23di+c
	 +Uu1aDb6Nmz3MbZEHZxgxFBs99wvArREZtBAxKzeLPalAmck7viFzYtXuaXDe+Lx90oYM
	 A9NzUmcLTTNZsUikr0yPvaxivqpGdtd8nToEVbWf4pUCmJmgbGGvn3xDCgbc7MTPZp0sM
	 0xCAMI5kHGtLnAjlnInoJ+dglAhjFPRxC1X2UQbWx2mw1SmthW60+Y88gFvx9rc9CbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KPtYJ693Lm6n5A5jr0bXYAuVI2U7EWBuGKgLx1vl7Z0=;
	b=XnvAXI0vzrhhIoaaz3lQ5rW14N74BzkCNACnIx28FIzUVJTqVJmWPxKAT5RDP/Ob9y3L
	 pOZR79rbVtr1uHrEhQYl5fPbom5JcmMIFl+AcDnWBvvdGnKwdFI+T/TCcPqjbeP0PMnKD
	 EXHftmrcEza/J3FdqTQNFS1kU51NTFlfsRIcIknLDi9H9mJx0YKyYkn3Fle8/Vht5E4tV
	 Gh9qLyyeYnuODEOgxhMXfbEKhmkTi5fpqn/l9J4uENHa1QrmPK7dsuHST5F/OYWc1dOd/
	 fZk2lvS2S1V9t86FLWoRbfkxwdLzhSzajvTVtJeF+64RWavNaQfm1Ru1qdn4qDs90vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HflrHl4c;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F49606A31F
	for <linux-hardening@vger.kernel.org>; Sat,  2 Jan 2027 14:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HflrHl4c
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38adbe81e8dso11046700eec.1
        for <linux-hardening@vger.kernel.org>; Sat, 02 Jan 2027 06:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898547; x=1799503347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPtYJ693Lm6n5A5jr0bXYAuVI2U7EWBuGKgLx1vl7Z0=;
        b=HflrHl4cqegKW6U+rgA8xwQhrkWdjbIfQ6et9BRd6cE8p79fyWTaBsSVoFCIx+ceiE
         93AM8kRqE6vwaMepf1B+43AHIBa/hruQg6Af6YeJpTG9jQY4XhLAvUdPjeZWmRnZTehN
         I3v/+HDtMEw5dY2TPosw+ZsKywKzWMXzs507YvqDktWg+lttjYaUQpuf/ZcwZIV+XIrm
         A+ikwWS5segaKMXRrGvnLlCSr/X+IXgHOd6Mhn5kD9xtfgcrVxYcoJRasoj4JUneN2WW
         8lj3HxM4CK8nbVUJ4npz+MuDYcaPd9B7kE5pWLClu++1Z0VeYYpeUr5bafNH+f5Hj//p
         wbCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898547; x=1799503347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KPtYJ693Lm6n5A5jr0bXYAuVI2U7EWBuGKgLx1vl7Z0=;
        b=B588q9IeBwtuCIbpjNlpHedHh3LNYlWeMKPudLA3t1uNNRFKldbegXf1dgpB8VLPNr
         QaXzf6/6gMcCfKV10dgIEREYYU45axB4fmG+wKOaqZGlO12RJwaoG0YjKaa6DJgu28RW
         3MA2J4NOC3z+sVT0JgX4ELB8KtHKDwDTAksBo0xGfD7VVhxyTRE3z+ylrPuKxHj0V+C3
         n2lx4jvVXDtcK6O+hJWw7xRMXj/C/34T3J/WiuuiRkWih7MUX8txgS1gc19WU5IXWENa
         eDR2dtGYAP5iEdO6XC6SfDNri2TuHtLVYLHUKS/I1Q9OZGiTkGIh+BtDf87cZEJJktT6
         +W6w==
X-Forwarded-Encrypted: i=1; AL+hErEBiaGLI09uW2aFPQ96bdhT84KGlJrqQXK1j1vvfOamNvPPqBGKdDZEAWg8+010JzJXTT3sFyJsIeKX3SjLzeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfIINZvtQ8Gj1M3YRsTJWU4is3b3pGTtJL/cRKP57RG6xb5JN9
	UzPFp131k/k3BmbngWwGxFN+XmT0oslYgnQEpnQ+Jzx+5cfVDcfXLdpx0b0opPQS
X-Gm-Gg: AZFdTZeF4Bcwfs02rD/S/c0IkuC+qNZNXGXbRWuVjGFGl0fS520yIGxQtaMUx0KK8jE
	kSHcs4rmhl9VtUChilWxRbNDZ3Q3CjP0m8lPYuVZLPO3MATdQzLP7dureNp2jBIJatnEg9+Eix7
	lzP+lN6wJY5YSM8MkAX73WOw2t8L5MPTMU8mZ32olOtK2jownQxRUqDsqTL8BM7KhVDs55jcemZ
	uravglfCuIogHPj/x8SG56hVeGUtgxzu5LFBlSN84r2ADHNZHQVx3FT7IwdckDHXFMGvMQtSVcZ
	PjQlvDptx/ZokJj2/5+v9nkW9/NtTtEbeww7M+iBDXhIFfMSqJ5rD0E7U6okYq8T9UnGSZF2ohG
	SK5FnQxH7TGGp1uznnPsJOD3xIk9q4naBl9MljJ0S9hmaHJ2TWcE/LCtdB4p04fxWt0nPVLhgJT
	9HzJCB+SCNFTQ7V5x8IldAtTrzZcfUnqaTVooRVvlfYlk/tuDmT0MZnkujRhAT2KdHYoXI5dx5u
	SRiwAL9+dZv6XKZPOek/1tlYxVR9D1S/iGFRkNJCKMFe1sRpJhcWMeV6U0mlD5VqtwOXpNB84S9
	HCClI1ZaJytdQWHaTvrONlLXrVfiIC/2FIyddjq6wfNt9HF5JNobEuKvsFx2bXgWKPvBm3FXr8j
	s+sYn/IkXxngGhBFT
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr52341371eec.4.1798898546853;
        Sat, 02 Jan 2027 06:02:26 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm93678492eec.23.2027.01.02.06.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:02:26 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Chuanhong Guo <gch981213@gmail.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Nam Tran <trannamatk@gmail.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/4] dt-bindings: vendor-prefixes: add an entry for WorldSemi
Date: Sat,  2 Jan 2027 19:32:10 +0530
Message-ID: <20270102140204.ac2bee5a9f9f5f2a@lapis-mainline>
In-Reply-To: <20270102140204.027e74fabc082e1e@lapis-mainline>
References: <20270102140204.027e74fabc082e1e@lapis-mainline>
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

From: Chuanhong Guo <gch981213@gmail.com>

Add vendor prefix for WorldSemi that makes WS2812B
individually-addressable RGB LEDs.

Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Link: https://lore.kernel.org/r/20221212045558.69602-2-gch981213@gmail.com
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..07a1fb35e1b4 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1969,6 +1969,8 @@ patternProperties:
     description: Wobo
   "^wolfvision,.*":
     description: WolfVision GmbH
+  "^worldsemi,.*":
+    description: WorldSemi Co., Limited
   "^x-powers,.*":
     description: X-Powers
   "^xen,.*":
-- 
2.98.0

