Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214233;
	b=2JGcbc1/y0sd5BGiGvSOVDCb/HPfcAONeBVyHrG++YGTRgyyBAhhPGfDytXkRN0lGyex
	 58cwWSOdtUzPDyxf9kwGPSdf6QXL909X8xNYd59xWz6+mMevOylF6vTxUJ2Xt8mO8qlwL
	 MJqWAYdE4rYU85QUDZsB3sxrkXAN6yvsE+1JUDV0vIGdZSwzeogrhrSXxU9q0LjgQLfNS
	 yNFMMwEp0t9Cx3G9ac/onww5pVBt1T4fa/puCTxNXnjm6baOcksdCvPjavW2jaReVahI2
	 /fAYwrwUV581utzVOb8aAr5nmDiIZOj9dbKyBwaxkOs7DdaLx4+K+os8ugWVGVI5K/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
	b=tvOlJrsdlk4crMZlfxq7c9XskoB4PpSP409C6Fy4luHSX12d3zHYt0trifHzE6fvtSB3
	 0eWt+855kAsMB/iyGfduEsoXWkkuL8Xj5MiJmJjs85Ck2bImvMhgCEmFcsFzkNzAm+99a
	 oAUdUTRR220CedSzYT5NTuglS0YppHjtOFJQIF9Bgeu/tVM4qFkSkJDouwnRBuRTHILNZ
	 YywaQg937thha/wD+Vse7jfuunhuhFjB7V/9cW/QmvOsAIOiBl14HWlU5Pd3Zptq+CCwr
	 H4PlbBTInU0ZSsEvfgKnQefELLEFgEU8Gb734qcEzqEtARzOWwLkVS7ZigEnEejwe7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7vxtG0I;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B76606A32C
	for <linux-hardening@vger.kernel.org>; Mon, 14 Dec 2026 02:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B76606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7vxtG0I
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57728d87699so1015557b6e.2
        for <linux-hardening@vger.kernel.org>; Sun, 13 Dec 2026 18:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214232; x=1797819032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
        b=k7vxtG0ItZzgwrP7TC0nLw4nXgOf+A6GkDF42t2x6SpmpDwN+veJq1jUCgWlxwMJUL
         9P4Uej9gMsrV459bdMfKNVeGk3Rz/4cRI3R5eD/5MeyCV7SWssaSvqJIX+9jTyndB5R6
         PGWJ77mYEETSda9oAFjswBccqfwhD2ADWQm8IrC7uY02rg/YFYi08LsoRteu6R3+0gMX
         G0KQoLyK5Yv63q14a8mYIN9QGu+ZJTar/4rqNPcaAaqlsg2nKdIa76Jrqq6KCYdvI4TN
         HMRSSBlSjoyP7wbMUUxmgyUaRP2/sJ/RwRU8LxG+7IGWV+Sb50UBxPOxwFl0ZqvzXhEZ
         Dv8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214232; x=1797819032;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
        b=dcUJ6G7zmr5/H+3lF7IO1+IFM4z+ErZHSY7nJXmRv6yGyoQklTVUNanYOsaO4XPn2p
         XaSlUt4qDPVH3ELiinplMizEL1Yhgk98JXIOcZbpKSVUkATbj+Y2SQn7+KAILBrYh3Uu
         0atbhj+Vr7We/8M5l155MCFJD+RayKX+OPYIAoxp+PdCDTnBqhAdIUlVQXipmvttziKj
         iiPgrhZleTr8fFcLYs+H0XGgoNH7Neu1yN1+oH8Emuzv+6dk6FQ2nGJzd4dI6R/Wn4/8
         OvuMlAmUs+3vil1F1F8Bx/aWknYw6EP2mGiBgYsrbMSgfsdSxFYZsU4oY/k2ECbOt1T/
         B2BA==
X-Forwarded-Encrypted: i=1; AL+hErGCH0gPTXGSce0vWAm9BZ9L6DPUgVGExr5aSp3sQmkbc6M9eT5gdbtcYGh4zD00Wndn0Td7xgJjWhcUqVTGAHc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZtUeRU0G+jeyzvOeBAiG3w9QvAApovn13NptEPLwmKdYxUUuq
	Vi7toRwBLxiBPmrtK9Ipk1qPeM7LZzeinTAIgNV00HyqT3kXgqYjo5ex
X-Gm-Gg: AZFdTZcLcWjLmk8PVEye3qiCFJ9fphUaGQdWL1VH3cnDcd6wWloHbazK5oSyWIbEuOv
	D52y64fPMQK/u6YyXnnqZMw2C5f8wwITCunb9peKoO8KrlhQcvsw6LXLrde6rwngiAP83EEoNEk
	oo6qWrJ+ffBkEkb2bGzWXYM3NUhSe1D5LdJZ7XtI710jccDpcyuOTkXO7CsASCwvMtP2JDJXviN
	SWNsJI4qzB56PhNyMeuMdq95F46mVRFKKEMEZkoC+YU55WrYhwZXLbcDHttkOPZdaC0pJ1nQvMm
	2gqmmIwybsctFcP/soIgO6FEnyVg4Ot5O0DhxlM2A4I/oC6ka2a3KnoXfLjbOAsu5zNeaw4z759
	BIh/95YK7MmK0AcmNrJ6sNhrnfEZYysZgCtrDg2mBrStCUZkBgQxa6DJ1hva2HJFZpn74LzETcg
	pm86lLwfqBLRtS1KxLCPosIpGG5ZvJMTcMM5tcnX23YeX/1usJS/i8WfqqreiYFIdFZR+Py+NvE
	0SEEniOxLwbKb3s4wUTz5JRc0eYMyPv7hlu0TPYu/Tv0rtkaGEEkWpiG0Ou/WrTpgjB7BtwA948
	ClL6w2Cxs+lUYiNuF0FK3wFZLRb5XRJUlEGJ2yDzLgwh3tiFUanu+3vtx5OCtSR23JXwk4fI4iJ
	e8fl9Scf/GN7qV8FtdbdJ9uB5Xa+P9w==
X-Received: by 2002:a05:6808:221b:b0:4b3:98f4:f057 with SMTP id 5614622812f47-57fed868a5amr7942033b6e.3.1797214232571;
        Sun, 13 Dec 2026 18:10:32 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71bf3dfsm4655550b6e.14.2026.12.13.18.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:32 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Douglas Anderson <dianders@chromium.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Joonwon Kang <joonwonkang@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	=?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
	Subhash Jadavani <sjadavani@google.com>,
	Lucas Wei <lucaswei@google.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Brian Norris <briannorris@chromium.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v4 0/4] mailbox: Improve the mbox core then introduce the goog-mba driver
Date: Sun, 13 Dec 2026 21:10:29 -0500
Message-ID: <20261214021029.2367657-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211025619.3129204-1-dianders@chromium.org>
References: <20261211025619.3129204-1-dianders@chromium.org>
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

Applied to for-next branch, thanks.

[1/4] mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
      commit: 4dd747770720
[2/4] mailbox: Find a matching mailbox by fwnode rather than device
      commit: 7ba22da0ac38

Best regards,
Jassi
