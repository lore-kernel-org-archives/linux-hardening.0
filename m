Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309540;
	b=NSyWkNrWDBX+cXP9VaJLQRrGd2l5xBwSChZ6k/2rPC6IZL8/wp3j8vVeIn1vX9ny6Lrp
	 KB5ZabmWPkPOyop51JCB6awxwCXCu7mFxw6KV8794GlKKcyU7jLb18zVB7FXgOgBbCK6E
	 6ZS8aqblQUOtjFMXLCo53sRVT0TOWsyzQGRgdWAG1h2RTIt4Dx2uOJTiAa12gUzekajR6
	 ojnryHUvO87WHPqwbj0OPoJPKlK8g170qgyh+nrbx/K2BuFkvGkk811VjnkwFmfORjQSQ
	 af+IsKI69y8BbUvZR812cvQlOuYl27nP0bv/kBlao+cFuL1PuBWm/Apgn0Ssz201ymQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309540;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rE9/aRBvLRHW9ZpYCV7kgyLeMrcaifmE8zDLq4KArbs=;
	b=QtKv9MIFFnOm+TJ9njKVprqGudmGBV2ZeN6XBAnqcIV9E3tNBvDGO7GgagUdaM74RTtg
	 P23gKgwRg7ttDqO1VU+3DTYqsZvMZmgAvHT9ybsluNIeVRPzPHJJP/XF2nhtTwVY/SZgV
	 +pU9nf7JdFtsTINvlcxt1EYCC5eTgxL1S0ci1jYMbv/9L/TJsIn2qRlV77pdSBwMdoNjd
	 oUqzMlq0b04McD94efhsJ4kHpdo07l1xd6IlarPY83aMaN0hFgnxmzt1EhH+yVbuM9eg6
	 Z9Ds2/ZpDTxcYqetU340kwcasG3mB4WPQ4haYDaEaO5S0/x7E7XmUZzuOWihpg140IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqsH6ycW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF5E606A31D;
	Tue, 15 Dec 2026 04:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqsH6ycW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DE7E1F00936;
	Tue, 15 Dec 2026 04:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309539;
	bh=rE9/aRBvLRHW9ZpYCV7kgyLeMrcaifmE8zDLq4KArbs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NqsH6ycW3K82nwLedp22Dx79lUjiKn0/27BA0rdSXXHASh9ooQaQpctbDIY8WugV4
	 URf4DHRqxjpZMuiWk7jNH+GKbhEvkD4nIjJ72q8awH9berBFuzWZNMf8j5sKfu0ps0
	 u81BysnCW6swt9nY2XievslkX7HusPppSnLzy46qgPT8NpusXuLT6n3FmaUC4wpakL
	 xqAV0w1shjTvVRIhRELa+V5sOYDsYjfYtaJmFD7jxFMTsetsiszpUl6h2jkXiMeomj
	 PttNIXS/9rqq9g4sTP/b9L4l/IuiXITkbe0T7HRKOuR4XfNCCZxEl2oVCKxf5TdyG5
	 r/s8+3gwTZgyw==
Date: Mon, 14 Dec 2026 20:38:59 -0800
From: Kees Cook <kees@kernel.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: Usama Arif <usama.arif@linux.dev>, tglx@kernel.org, mingo@redhat.com,
	bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
	peterz@infradead.org, hpa@zytor.com, gustavoars@kernel.org,
	ardb@kernel.org, hca@linux.ibm.com, nathan@kernel.org,
	ndesaulniers@google.com, morbo@google.com, justinstitt@google.com,
	linux-hardening@vger.kernel.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, riel@surriel.com,
	shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com,
	atish.patra@linux.dev, dgreid@meta.com
Subject: Re: [PATCH v2 2/2] x86/kstack_erase: Use memset64() for large stack
 fills
Message-ID: <202612142037.3DA1709B0@keescook>
References: <20261123174703.133167-1-usama.arif@linux.dev>
 <20261123174703.133167-3-usama.arif@linux.dev>
 <20261207193524.6bdda201@pumpkin>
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
In-Reply-To: <20261207193524.6bdda201@pumpkin>

On Mon, Dec 07, 2026 at 07:35:24PM +0000, David Laight wrote:
> I've done a whole load more benchmarking since I last commented on this code.
> In all my tests 'rep stosq' beat the code loop (even one that writes twice
> as fast as yours) for all lengths on all the cpu I tested provided that the
> loop count is different from the previous value.

Shouldn't the compiler be lowering this loop into a rep stosq already?

> For long lengths it is much faster if the destination is aligned.
> This isn't really a FSRM (or FSRS) feature - since they refer to short
> lengths and 'rep stosb' wins on Haswell.
> 
> (If anyone wants the test program I can send them a copy.)
> 
> For fast stack clearing you really do want do align the base address.
> Either by using the same 'magic value' for the stack limit or rounding up
> and ignoring that fact the the lowest word might not be cleared.
> (You might manage to use a CMOV to avoid the stack limit, but you don't
> really want a branch the might get mispredicted - costs 40 clocks....)

All of this I would really expect the compiler to notice the word-size
assignments.

-- 
Kees Cook
