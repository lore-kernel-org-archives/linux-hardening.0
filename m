Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114011;
	b=CchqQ9YNf5c+QOzFgjVdh5EGl8GF1K8GQuc78HmpeJTLSrB8FASEPs7bT72RpOIiu/O8
	 KYlNP0ec0lDj3fI0bC71Z/73jXvlo8rAPt6OtSpR5LvLToNTpSQA2iHOBFekjIE69Bm6g
	 ZJZCwl7luJGOsSXLUKvIyt80kgcQ8PV0UFbXPyoxi6Z1nJODGBBjphiZJ1BR6gCbx7B5t
	 tCpI7lnuyUGYKO7mw6BLFzje/iQs2jTnuZOlCJHyr9hbPIR+SQ8mjFcWg4+iwMgroNXHD
	 /i6ljiUna3NuHYop+YJY2QpLqPtlukRUOVydfcQgveIBikzTuZGB4HctIi1rrDBsV/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114011;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mVL8bUl55PCTEKBTKs2cyNHmkmR5yKFOwE+jnTHtvOk=;
	b=dyyCVubDwCv+XqFvdJ8B/JJzKW8A5XRZak4L5nEN4+wErKVp6PyELHF+nB73GcoD8WKK
	 kCNRpAMe02NkWjbUSMj/qckXQvpyuuv/lQm6+S4L1PamVnnes1cTEF113x3sdOFRSR6hK
	 35tJk8DxYAmkRMHaoB9tYqwj7S77yFNe4FU+L/VGeoVvNRl6EXzd+AKgCRmpHiHfrCfoJ
	 qIkVAFgB01y8tEo2eOS9TXa63NhY2yh1B/RjTNpLVDceVDmra8KWFZL9sbDzhnWJH6llY
	 +qpQE45HiX712GyL41wl/chaTaQf17yB0oABHyP/gi5Yofd7oldZuKOJlJ+WA0oIIFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UZ7/osBk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82293606A31A;
	Tue,  1 Dec 2026 08:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZ7/osBk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E49071F000C1;
	Tue,  1 Dec 2026 08:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114011;
	bh=mVL8bUl55PCTEKBTKs2cyNHmkmR5yKFOwE+jnTHtvOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UZ7/osBkI9Gv7LZjpt/6UTIAJlYMcJ8pSv3VFMXD6Xd3v7mUyuWCqAmw5CNaUJB1H
	 pUMwr/eh0u57MfYm1cnAQyuLK2W+pmt2uSCx2qIfzvyU7v4htwwC2UGY7rSoRiliIp
	 jaeXQPSPX98upP4nrTHzfcSkGc0epfPhSYNfl9ekqHBQW5Zg7B1auQet2CAwQ3X+Dy
	 kPhQbY8ONSq8gg02AaNFmDzgvmrB5zovXdyULefZM3pm/BlpBT6brKEVeBKniC50l6
	 d5sP/wnDrBaP8xXIKz3ONtipbiHFsLjRc4ftNiIcxWd5fpxdisKFjYB459okUkSatU
	 deDNIny6PebIA==
Date: Tue, 1 Dec 2026 09:33:27 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
	Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, Tero Kristo <kristo@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, Robert Nelson <robertcnelson@gmail.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Jani Nikula <jani.nikula@linux.intel.com>, 
	Tvrtko Ursulin <tursulin@ursulin.net>, Markus Elfring <Markus.Elfring@web.de>, 
	Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, linux-remoteproc@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v4 01/14] dt-bindings: remoteproc: k3-dsp: Add the L2
 auxiliary and DRU regions
Message-ID: <20261201-translucent-tasteful-dragonfly-a9d59f@quoll>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
 <20261129-thames-v4-1-003b1e3365bf@tomeuvizoso.net>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261129-thames-v4-1-003b1e3365bf@tomeuvizoso.net>

On Sun, Nov 29, 2026 at 12:35:34PM +0100, Tomeu Vizoso wrote:
> Besides the existing L2 SRAM region, at least some C7x DSPs in K3 SoCs
> have an additional region called in the documentation "AUX L2 SRAM".
> This is just some more SRAM that is accessed separately.
> 
> Also add the memory region for the control registers of the DRU (Data
> Routing Unit), which allow starting DMA transactions and polling for
> their completion.
> 
> The two entries are optional, so existing device trees still validate,
> and are allowed only for the ti,am62a-c7xv-dsp compatible, the C7x
> generation that has them.
> 
> Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
> 
> ---
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

