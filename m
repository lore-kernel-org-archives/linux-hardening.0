Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114032;
	b=I6CTOEIg4sTt8L6Jc16Z28ZJhltyK10iROnp4JrKDcEQKTrPl3JL7dSL7UruHApy8KFO
	 YerEdj8ZPqGvy8D3TAkWXUJQH0KM3PemX0OmlzVbj5L66GmTd3qgGG/xQHzMaEtqYgX+f
	 Zt49jGtVc5ohxw0ZK1OQ6Azqgr+NnCVqjhX7F73kssDZqWVTDsVeFojC9HssENaF6yufm
	 RwGLKD1+pfkepg2n2rrDMGPiRfb2sxDej1StjdxDdBb4ZyGBjYAGd4ug0iMRYUbWh5h6P
	 GF13cRs3KGDkgPUpnjkDKb75pXFOFROotbYC/TLx1WprF9CgO4gZRDr0QGXH5sgs0qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114032;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XODXqWoFBiNNbPlgIlpNKFzRjxz0pwa3meH3I5ngq5I=;
	b=3HZkBEoaCPnNygnF851rtM67QDaFQ2H/OesP9OtCj7s0AYOWwgTyXKM8j3Kifc/ZdeiQ
	 2HbV/JD/rK4Vbc0Jj4bc4PEXxh9TH4RjOMQvietsweM3eTwH/GBms5C+ylcRfrN9YtSAx
	 U0XE3VF5+kPf6r9gI9dRbXxDiiYeyJKMpk+LoY2AD8MUVp47TO3K6p4/QyvTYhvXjP9tS
	 L4w8UwXw5cAyymgzmusdkac42XSmwnhy04vtfRb89R3IyEuDdVBTj2uUKdmyAIuiJEqPD
	 nqniP05mLGEPUn7NjkXE662Xr7BzXX0CvvpVn6fUyqRb8N5fjefT/QASEy8Ax409ndg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Igswvo7Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E0C606A329;
	Tue,  1 Dec 2026 08:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Igswvo7Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53C261F00893;
	Tue,  1 Dec 2026 08:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114032;
	bh=XODXqWoFBiNNbPlgIlpNKFzRjxz0pwa3meH3I5ngq5I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Igswvo7ZWdqWk77hfvXiesAnhaSzOktuSww0Bewnq795OstxGSDPtPlSWEtn7Ww49
	 Sm1T7VnNLM1LjRJA9qWo06YqCbf3VLsfy3PDngJ3vn/4hOjjN5pu+47opmkQzWyOxJ
	 a7GvH/C2HKDi6Ii80V8wYDQ7x/01UG5/t3W6OEZjltqI7fxncbK1lfy3CRDa6iWJPz
	 mWOEEHhUACycylesSNzw2u68KjBEXk/vqjJVJw92LAipPFZ2PUgjlQzcT2vsIC1ah4
	 wKsUq09Cyf/kB41c29gB6iuAizsq7vCCPSEsjBml6siLiguSfiEudOa03AzRNodT9T
	 +b7sFFHsu38zQ==
Date: Tue, 1 Dec 2026 09:33:49 +0100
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
Subject: Re: [PATCH v4 02/14] dt-bindings: remoteproc: k3-dsp: Allow a second
 sub-mailbox
Message-ID: <20261201-perfect-dodo-from-shambhala-f1ac2a@quoll>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
 <20261129-thames-v4-2-003b1e3365bf@tomeuvizoso.net>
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
In-Reply-To: <20261129-thames-v4-2-003b1e3365bf@tomeuvizoso.net>

On Sun, Nov 29, 2026 at 12:35:35PM +0100, Tomeu Vizoso wrote:
> Allow specifying a second sub-mailbox that could be used by the firmware
> in addition to the first one, which is taken by remoteproc.
> 
> This is required by firmware that doesn't use rpmsg for their
> communication with the Linux kernel.
> 
> Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
> 
> ---

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

