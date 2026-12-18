Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622892;
	b=2uhM6JYLnd9k3wJ4d5t6UStVpDJRi+SBjatqwAp4zsaCX7q4+YkQXEBwUlO0Yx9fXUtp
	 JwSk0zwGmIexHVncIWPA24VHY3EJEZbXfDq3zggJ/PbJETFet9jleEXhiXEWypWEaeGN0
	 xueD1/EfuRHR1CiePuCh6ZlKWKdMzG6Nq1HfXbjPIjS9O9zSp0LnIz5SuX77h/G8OO7R0
	 6j8LpEjHDFO07x2Sfrn7B1VHD3mjsGVRCE9Xh/1Zc9E7jGvaT+OBqrgYX8FAFxv3koi5l
	 HiFYu0nrAlymo57njLQHwEShap0oybQ7g38usm4vnyRe8Ugq03eZI10/XEgkOttEeqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622892;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uJpL5aA/mnRn4IFe81f0yB8eYQi7KVhr3sSZetUN9uY=;
	b=aTV3k21Joc1o/Bcy3KJ15x8jztHFnXVzn5ios52w8FUNVGhULW01UIgDCjN1QzwkzHoo
	 EpLdOxgxCtWA/RwRJ6sqssgyzy5R6tYJwHvO+RROuetdiNRaYm+FshFVQCici0shFSM1n
	 1Lc6FPqZkMCTHdltA59GInmfHQh9vwxkiLst1IeJzpcYAeKYQ8njkfHUNasfS94sXAj58
	 OYCZMrbZyGuSZ7eTQ0f97B5bb3Ks2JWQODfowXlNxVGh63k8e2P67qS8UUlBBGfCXWYOG
	 ZIe/ntQdQ2OwM7HsJ2c/LTbjvQuuAJL/haDycMn7morLD1obncckmn6Kvx5WWb5CgEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtCgGesl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCC9606A32D
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 19:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtCgGesl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 720531F000D9;
	Fri, 18 Dec 2026 19:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622891;
	bh=uJpL5aA/mnRn4IFe81f0yB8eYQi7KVhr3sSZetUN9uY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dtCgGesl0gTl4+rp967SUhKzJ7EY9AoikLd1Ey43T6yu3f8ygkxpLRn4DNztGryhb
	 suHbxsgwE/MtPwbYlj+YgNVlm6k2+1tsYRTCkY6BWgk2dNFEmybPMPEoFafvuN0OB9
	 gczPvIkOgF7QV40jTJA4c9cf+480ZV8sa8U4P64/qhjFnxxgFvaMwLbXXSc46QyKpV
	 Ynr5yL2i0/i6bTo+CS+L0Ugb7UW7P+DT0xkWFA2KckaxWFa12xMdL1N07qFZkqsogH
	 M5hHGycdJ0pHwB3J850uhrn6KjPfFWVGiSkIWsNWERuhFuiPkB1nQHGyq/Qx//45mX
	 DW1OP3e3ZeGgQ==
Date: Fri, 18 Dec 2026 11:41:31 -0800
From: Kees Cook <kees@kernel.org>
To: Jakub Jelinek <jakub@redhat.com>
Cc: Kyrylo Tkachov <ktkachov@nvidia.com>,
	Andrea Pinski <andrew.pinski@oss.qualcomm.com>,
	"gcc-patches@gcc.gnu.org" <gcc-patches@gcc.gnu.org>,
	"linux-hardening@vger.kernel.org" <linux-hardening@vger.kernel.org>,
	Jeff Law <jeffrey.law@oss.qualcomm.com>,
	Richard Biener <rguenther@suse.de>,
	Joseph Myers <josmyers@redhat.com>,
	Martin Uecker <uecker@tugraz.at>,
	Peter Zijlstra <peterz@infradead.org>,
	Ard Biesheuvel <ardb@kernel.org>, Jan Hubicka <hubicka@ucw.cz>,
	Uros Bizjak <ubizjak@gmail.com>,
	Richard Earnshaw <richard.earnshaw@arm.com>,
	Richard Sandiford <richard.sandiford@arm.com>,
	Marcus Shawcroft <marcus.shawcroft@arm.com>,
	Kyrylo Tkachov <kyrylo.tkachov@arm.com>,
	Kito Cheng <kito.cheng@gmail.com>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Andrew Waterman <andrew@sifive.com>,
	Jim Wilson <jim.wilson.gcc@gmail.com>,
	Juergen Christ <jchrist@linux.ibm.com>,
	Dan Li <ashimida.1990@gmail.com>,
	Sami Tolvanen <samitolvanen@google.com>,
	Ramon de C Valle <rcvalle@google.com>,
	Joao Moreira <joao@overdrivepizza.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Bill Wendling <morbo@google.com>,
	Osterlund Sebastian <sebastian.osterlund@intel.com>,
	Constable Scott D <scott.d.constable@intel.com>,
	Siddhesh Poyarekar <siddhesh@gotplt.org>,
	David Malcolm <dmalcolm@redhat.com>
Subject: Re: [PATCH v18 2/7] kcfi: Add core Kernel Control Flow Integrity
 infrastructure
Message-ID: <1797621036.0a1e503edaaed1e2@kernel.org>
References: <20261217065331.too.717-kees@kernel.org>
 <20261217065339.314033-2-kees@kernel.org>
 <5F7D0C5A-1F6D-4E85-96EE-2D5938356374@nvidia.com>
 <1797499030.e042b2231534b8b0@kernel.org>
 <ayV7J_JSlR91aLwW@tucnak>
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
In-Reply-To: <ayV7J_JSlR91aLwW@tucnak>

On Fri, Dec 18, 2026 at 07:27:51PM +0100, Jakub Jelinek wrote:
> Wonder if it wouldn't be cleaner to use a parallel, like
> (parallel [
>   (set (reg:DI x0)
>     (call (mem:DI (reg:DI TARGET)) (const_int 0)))
>   (kcfi (const_int TYPEID))])

Hm, I think it can be done, yes. v1 and v2 had the type ID in a REG_NOTE,
which needed way too many workarounds, so v3 moved it into the pattern
and wrapped the CALL. IIRC I tried to use parallel but struggled
somewhere in making it work right. But I'll try it again.

But looking at the potential changes, with it next to the CALL, it
doesn't need the special cases in df-scan.cc, final.cc, and rtlanal.cc
any more. And combine, cse, and gcse look for a CALL themselves, so they
don't even see the wrapped ones today. Which on aarch64 is a bug: with
--enable-checking=rtl, add_call_result() fails with "expected code 'set'
or 'clobber', have 'kcfi'" for a void call to an __arm_streaming function.

In a quick test on x86_64 and aarch64, the KCFI tests compile to the same
code with a parallel, and that failure is gone. (aarch64 wants its
UNSPEC_CALLEE_ABI to stay element 1, so there the kcfi comes third.)
I'll want to do some more testing to make sure there's no way for things
to get split, but I think it should be fine.

I'll give it a shot for v19. Thanks!

-Kees

-- 
Kees Cook
