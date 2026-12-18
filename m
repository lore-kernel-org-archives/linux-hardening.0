Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613269;
	b=apyf20/CHUXNKBi6KjYcw4azeMi5NZHauahBEA8FXwqfstJrwEMN6rguzQAZz06HsLLK
	 q0Fn8FM7NiIxwtLgT9+hBAmKzzec0m93E44xWxk1dxViHXgJzk4tX8tx+3Pgonfp4HOmC
	 F9LbcM+lSqNm0MaLKsbmzMEpY1sQ8WRkJb/w/oMpOAYZ/9vjH1f0SaBdPte5j8iZtEa8K
	 8bJdrV3h/WwH0w/iFIeqiV5ysDm82DTJXjTkoVlPWpXjNIxkRhwFKbpI5WQxv3E5UZXSm
	 oicjivn0p0UxIEOoThN5Oc+i6AYy2ImlGRiKilEOG7pwBX9uZB/Cx0Aa6DMVNt9Bw1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613269;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tF76MUIfUsbcg5k9FKOWGasIsxQ4CpDzzJV/98E3Snw=;
	b=tXoSj1oIbtFvqE+6xT7w5Zae4ErbXtP18yc8R4lV25mFxG9hKML+97C6TAhVkI01Cvj8
	 H6RFP8HNHHdQQl+VQ4IqFEAOQKxR5awbnuwXs/qJjORWqv49S97dWjLwBpLtReuhM4O83
	 0H1RlxonMtrxrTHdjy9QZQlePR5OR7CRDCj6Tz9hHunNjn6TkPFZrv+sF8PeOE+6QNVmf
	 DyHC18WATxL7TzmtXmz8od4gQnnCXAosbUtzsgu0U9yLSZTJedyxSqhRNxWBurL6e31Hh
	 hbaE8mkrKrft71gHC/ZZXX2VMLyAKMnsh/y2jw7QXyIEUjqR9LYfzxmPRyD9drVMYRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OW6HdFVc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6AD606A32D;
	Fri, 18 Dec 2026 17:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OW6HdFVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 899081F000DD;
	Fri, 18 Dec 2026 17:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613268;
	bh=tF76MUIfUsbcg5k9FKOWGasIsxQ4CpDzzJV/98E3Snw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OW6HdFVcR/AOjiDU2tinM3dfV9AAuW4ofTNPuonvXBhL9RuTtq9toX4BqGUXADCOK
	 9O6uJADGHlmvbmln8l3X+Rdx3BNnJU9ehtPqzR7H260EuUzKCfvHW0R3FTbvn32abr
	 JPzitmHoNwWhkVnVmWU/lgU/q0zxS4HNRDWQTle92LOFV2wYqTxM9XoTcopd0VRTR9
	 bG431tRVooC0nt6WQpJ+pM6z0AJiKzsrYb1g0ewrOaQ876bmy1mCqfuxwbNJAZGoK4
	 BH2ziQA9s3k29VWb4xVl/W7L5NzwFTflaA006eg1UPLvgZpBQbjcQz/XrOTtD+kpt5
	 uWtDyUalPuEOA==
Date: Fri, 18 Dec 2026 09:01:08 -0800
From: Kees Cook <kees@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Daniel Pereira <danielmaraboo@gmail.com>,
	Carlos Bilbao <carlos.bilbao@kernel.org>,
	Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	linux-hardening@vger.kernel.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Dongliang Mu <dzm91@hust.edu.cn>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Documentation: embargoed-hardware-issues.rst: Remove
 myself
Message-ID: <1797605928.daeec8eacec94cd0@kernel.org>
References: <20261217071707.2135364-1-kees@kernel.org>
 <20261218065325.7ab9ab02@kernel.org>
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
In-Reply-To: <20261218065325.7ab9ab02@kernel.org>

On Fri, Dec 18, 2026 at 06:53:25AM -0800, Jakub Kicinski wrote:
> <peanut gallery> Why not delete Google's entry completely? </>

That's how Greg did it for Oracle earlier this month, in 75220eba3399
("Documentation: embargoed-hardware-issues: remove Konrad from the
document"): the line stays open until the company names somebody. I'm
fine with dropping it instead, if folks prefer that.

-Kees

-- 
Kees Cook
