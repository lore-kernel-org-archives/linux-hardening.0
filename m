Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480665;
	b=yghh52MeU8TRT5gu/mrcAJz57sFRx0FpqymO/P5sGm71otpOOuJVjeB6STA3VZ7PGNja
	 OXQu9MC2NPbXOjvKiZQgRvT8zJrQIFbyvLA+PtrNx1Rf85lfC0LVlI5xmIAUOaJvnOr6G
	 rZIQZuiZXuKkGYTsPWnE0AIdwyWv1daGW09iXC1uxSw0f6QDpexSqOyg4yNU7UMR5IuOv
	 L1qagZIPFRDLQQip64Edmwijd4fxfSBdivABVjTXvR96LZb8TYUoasIcXK/2fSbhq6Qrm
	 ZfcCCcy1unIuH9nYMTBL6diMSkbrDrKA8Xwv1JBMSvr8ltG3iAaBne+w9XbS30rNMoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480665;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PZOz388eWXSJDlH2qamjIGgvmr+Gw7Y3zn6f8iJOms4=;
	b=m0ZPnFJt/GhHXQqQ9Wxv67z1nqJB00yAic3+RsV8unOrXqIjRb+dOPr3aO8Xm4gu2Ivb
	 +XXFihHwYUoaPwE1NbtQMPg7Oq23Dg1yxyYk0HrwC+uloU7kJcSg3ztMySV6wnDNQe4jX
	 XAXWarkNVXl9RIO7rY5031CAgFC+b8LNHpOq4R530X11Olh7uKmuWSakTvB+HyRkdBQBp
	 l9B5Ow3MjbIrfThbKAFGaNKILRqprai4cwOC0QuSfkDIPkY4ORFOoa3uQ3G1iXIO23R7j
	 Z2ZfuVEPy6H4/3h+62FKgIctkbzb5wRLqHTgIaWQuVwO5QTc/fH16o1GaAxhWiDOKtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZIZJ6Iu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94BF606A31D;
	Thu, 17 Dec 2026 04:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZIZJ6Iu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A4351F00936;
	Thu, 17 Dec 2026 04:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480665;
	bh=PZOz388eWXSJDlH2qamjIGgvmr+Gw7Y3zn6f8iJOms4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RZIZJ6Iu935FNW6dJwFJgXmQPv7g0YxF4rK/cqg+PL9hOLLyRO6FtI5KTIEfIpJVx
	 8v/UuHtXGZfNSkNFvmNI0DyOYnzN+sSF2B9D282p1YFivOI7oI+tkPjdJmaxQ8poP9
	 qUSNb32IgwgaGc5dH11JN2c0g68DxiBd2A7NywmlYROLMyVsqYbgkcZ7vg3vM2BWSF
	 nPv1aH9phyem/ovdiQSzQdCHJXM2M3nsfugdcu6zEcm28cTVxSaI1Suet1W+ik6vEs
	 SZSHAIzGKB+bnTbk8f2OheC5fSN/FPAhr8hAZi/7ahBqPVKP98aS8Sz/cJkY97Yczo
	 qREI/+qfaG3iw==
Date: Wed, 16 Dec 2026 20:11:05 -0800
From: Kees Cook <kees@kernel.org>
To: Ben Cressey <ben@cressey.dev>
Cc: Vinod Koul <vkoul@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-phy@lists.infradead.org, llvm@lists.linux.dev,
	linux-hardening@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] phy: cadence: Sierra: Assign .num before accessing .hws
Message-ID: <20261217041102.0c519e-kees@kernel.org>
References: <20261203-phy-sierra-count-order-v1-1-eb023a382fdc@cressey.dev>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-phy-sierra-count-order-v1-1-eb023a382fdc@cressey.dev>

On Thu, Dec 03, 2026 at 04:08:56PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but
> cdns_sierra_clk_register() sets num after its helpers have filled the
> array. The count is still zero with Clang 20 and 21, where
> devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which use
> devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
> the accesses and CONFIG_UBSAN_TRAP makes the first one trap during
> probe.

Thanks! Even if we raise the Clang version needed for __counted_by,
the stable trees still need this, since there the count isn't set by
the allocation with any compiler.

Reviewed-by: Kees Cook <kees@kernel.org>

Vinod, I can take this if you want?

-Kees

-- 
Kees Cook
