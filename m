Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623775;
	b=YzAQtFVFITtlEkJELFW+2cAjXZNTVDrniFIlkP0O/j08roGMa9L+LHxYJJfEkpTabHpH
	 d+SG5xr1gxSI6ORiTLf9Yaur/8ifCNzH8vKdlMC1+kRh1UNXBlWjTZoOoynHfI3mbNhni
	 jt2fphMimvkHmu2FzHEuqy6LCyjzvgaiWy/Z906U4ZWxL6ZGd4g3sg/zFa47gFirZ9JFK
	 pOBEKi/d1qzP7TccRth66a4wkseZAvnSnbqUMGf/R4M5nAKWQgMOe90jtcKJJxl2Gjesc
	 Q72iNI+2uDMGeXzU7FKjuumEteuMlagI8C+3Hdw8WVHE2PSKfMrg9v9CXvf3XyI3CVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623775;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pRr+IjxeEpID3dIdjnFZK+aeyNjljCmoQ6QQwNlmL3c=;
	b=z/hyNKUoJwYr/BizgCQCRiHydPdhzHWDZDWg/KDTuyR5AQOXEqoQ68YcyP8GrYHMZeJ2
	 t11sHTPTFtjRUr0+RBBxHdBQ7Xme032tV4LxQEUomqcaTX1S155kehvwvQTgsnGCrz8ly
	 LKSX+XbTUxv5be2cQvuUL9SoqtE/h6/7xSus5/2oPAUJOnt+XUmoidLj4jEqyF4wxlidb
	 QpYSG6TD7J3Nc1C8sd9G65TcFU8lRLbchuBZ1m1CkIw9X4cCCR3rEoB7doV8gjAxC1yQY
	 RLrIYFo6r++qh6kuWryR4KgmY6ObFhmxte8u0iboaWx4ZRJ8AmjV2BcI7Z/nwP4wbFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyWLX1IQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF91606A683;
	Fri, 18 Dec 2026 19:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyWLX1IQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3E01F000DB;
	Fri, 18 Dec 2026 19:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623775;
	bh=pRr+IjxeEpID3dIdjnFZK+aeyNjljCmoQ6QQwNlmL3c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HyWLX1IQ6g303I1HnR3B1Z/kt0sbm4Rfcq7uCzT+jOxYgGlWAGwX/gminwfj0r5Sd
	 GnMk8O3JtKZMqUQNPIr5Pn0tQkPmB6SjFC0Js1itFl90yATczXQb4b8ug3Pmel76/D
	 /ykL6Qxp6OMfm0+s7mhOPOaYZYN3l03bP8R8L4OZEDZPDwefNuNEO7kvnKWWdun7wk
	 QK++3tQho4xwMk1CKGmxZ6IgISboT0YLekgPeWEMQ675wuXNKsQVgpcOmuRmVnEG9A
	 jDkVoFK3sEdSNgWI0RYBmVjO/SgXLjeVE+2xW3Gwp5P50gg0n/HxBNaa7wpFyNiR82
	 W+k9K0Nd/ZWjA==
Date: Fri, 18 Dec 2026 11:56:15 -0800
From: Kees Cook <kees@kernel.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-hardening@vger.kernel.org, linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev
Subject: Re: [PATCH v3 0/5] slab: ZERO_SIZE_PTR alignment and ERR_PTR
 hardening
Message-ID: <1797489676.123c392a062150c9@kernel.org>
References: <20260903203720.63689-1-kmehltretter@gmail.com>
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
In-Reply-To: <20260903203720.63689-1-kmehltretter@gmail.com>

On Thu, Sep 03, 2026 at 10:37:15PM +0200, Karl Mehltretter wrote:
> Patch 2 limits ZERO_OR_NULL_PTR() to NULL and ZERO_SIZE_PTR. Patch 3
> handles ERR_PTR explicitly in kfree() and hardened usercopy, without
> giving ERR_PTR special meaning to other users such as krealloc().

Sorry for the slow reply, and thanks for doing this! Keeping ERR_PTR out
of ZERO_OR_NULL_PTR() makes sense to me, and the usercopy and LKDTM parts
look good.

I'd lean towards Vlastimil's suggestion to use WARN_ON_ONCE(), though,
just to avoid potential log spam. As far as fault vs warn, I think it's
better to warn to make the system survive on what would have otherwise
wrecked it. And as mentioned, the truly paranoid setups will have
panic_on_warn already, so no problem with "survive" being bad for them,
since they won't. ;)

Also, answering Harry's concerns, I'm fine with these changes all going
via slub (or hardening), too. (It's easier than coordinating 2, or 3,
dependent sets of patches.)

Thanks!

-Kees

-- 
Kees Cook
