Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063469;
	b=U8ExXHmvGiCG2HFDneuAfa2zeyc39w8jd9whlTx6wKOmpAQl4MMEETP10+NLH1oQhjrN
	 xK4EFxr0aaHkDKvBytqV8fBbjWn2z1pNh7ca3+7uZAN5X7IJXY2qz8JG0Kp8LynMF80Ve
	 Q2nzzP77MiGjmy5IJykeihT0S+R00cn4Yn5hTaocenFvsa8Rh9PZm3QP5Mz4hZwXvbtr3
	 ELPWDII6iiBnpIUgJr0NH8iWLSBRphJo8jHNDB0kQAprcmH2n3X4uYYKOYd7C/VpVyhVK
	 UL9Sda0yIg/dGofzf/zQWbolRcI2QUoI35eJ+iOx2TseFZN/1F5RSR20TYHwY8rkSew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063469;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QeWHZIAMMO40AvIoDz/qTv4xTM3ghWqQJBnAiaRRd3k=;
	b=MhZQRJSbD4uQY7yr1Gm2MwllYaTpwxmo7VLJfERjdNj85wde1chk5OAuei9x69/eWqHR
	 raH+KwDu+Y44gwV+wpEJyueqWdfkoIEHOiLTEpDnU147hoZw+FYmPk8mSMosnn8xumWp6
	 HGEomf9zClfJwRqiw8YxgIRFDvej05QNMxGXPNWEmmTUPFNtaiXDB9bB9uU+hirGqFvja
	 DlQbQTKLvaYgH+pqOPq09ud+TgTHpFjcs3kuGhmUUZDc+uEThlXx9E/8utIII+bzVLiA9
	 n5ONPcViA9IeToPMYRqURixgvRoEZ9vQMdEIjIjk3uBidIKQl50nphO7bipVkT/bb6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ByXH1I5o;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F0F60A3824;
	Mon, 30 Nov 2026 18:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F0F60A3824
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ByXH1I5o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063467;
	bh=7/JDfbhCPvonYlSXxYCaszrZC4psz2znUttzXd2GGX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ByXH1I5og7n/+lZm5eyPO66O+9o+mttVYYWLtcj8D7Otgb2fZBKsDnrk61eJdeX3m
	 crbeR8sjt00+sPmNJe47WpLBs2jCZodD3Ko/wM2lhc3uhdqTK4ax0IsYcF3FlkbPtU
	 xPr4911GFg3AkI5zqyAVl/OMXY6HtnoS5ehIo1ilq02M6tPd8ngaep0vmkT3UCkiCv
	 1UG8h/xTBCp2kbEDVAOwgw2AXlm5goPYg7kS05Gu+3xPZ1qillNsyaidSxx0VwOxrW
	 eP5TTs0YiMx5EDXaQ7O4QUOyHtvus+SK2ImI5vY6wkHZk//nRptWXaRLUs9H/F5qP9
	 ZHvvTSGLoCyIQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B57C317E154C;
	Mon, 30 Nov 2026 19:31:05 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: benjamin.gaignard@collabora.com,
	p.zabel@pengutronix.de,
	Mariia Nikitash <nikitash.mariiaw@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	mchehab@kernel.org,
	hverkuil+cisco@kernel.org,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	kees@kernel.org,
	justinstitt@google.com,
	morbo@google.com,
	david.laight.linux@gmail.com
Subject: Re: [PATCH v2] media: verisilicon: Replace strlcat() with scnprintf()
Date: Mon, 30 Nov 2026 13:29:45 -0500
Message-ID: <179606297692.348956.3153925576840326489.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111032446.29803-1-nikitash.mariiaw@gmail.com>
References: <20261105084518.386234-1-nikitash.mariiaw@gmail.com> <20261111032446.29803-1-nikitash.mariiaw@gmail.com>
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
Content-Transfer-Encoding: 8bit


On Tue, 10 Nov 2026 19:24:46 -0800, Mariia Nikitash wrote:
> In preparation for removing the deprecated strlcat() API [1], replace the
> strscpy() and strlcat() calls in hantro_add_func() with a single
> scnprintf() call.
> 
> This preserves the resulting string, including NUL termination
> and truncation behavior.
> 
> [...]

Applied, thanks!

[1/1] media: verisilicon: Replace strlcat() with scnprintf()
      commit: b9094b6e6fa85c21220446f43f0f71cde4ba8003

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
