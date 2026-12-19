Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656838;
	b=e1IJKwOEdzCEo67A+3nV+3CMUUY8cGNzj+iFJtaD8lPY131DLWw0noMe+uB/3Gbn9d+3
	 HY73Of+fPIC+6gU6Lz9TiSfP/sDxiYDTL7y1QL1SmEbQqvqq/ktms56N5y4OYu/yKgUlZ
	 zBGfHeXkBVp9udPK0ApAO5JoPPoFU3oJQwRt85bnFoc6dRBZzt5HNUBYI1Qb3lb1yLnfH
	 mX6G0RrWT2LXBKzysnAgEALcrBbRD5GPBW+QB3vkM/peOOWg7HUWYSAcOgm+8tQwmmD+D
	 XPd9bHCB00V6ihkQU5jFirZfzCs7epv1f6EygMzEEedflJDPafvUhzj7xVophG51rZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656838;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dPJ1SnSF9sWJQSwOdxWOBZKoiJZWGXdEcqhUNkSKEJU=;
	b=Z7fVbRLY248gR2LkRz0EEeLYErZaYsUvwBX1mILVafBXXyK8xWaJlxWbHBUMNDYNqFCm
	 rJwX4Jh2vJQncsKFR2ic7sLwC8AT/f3iBlWfhV27wED4y6vbcvJxNYrqqrp30JDBKW1mH
	 4AFIADmM+SWO3tku6+F+FIVNtYZIFYXt0GbZbBcjFR8DCVVdAxnm2U2Kc7piVtl96QzRU
	 zj07uSwaEMsML1tzi8Ai5xbaM6pR5wjgpyfJhXC1Y4u01Fsd8x5w07deDfosbvl9R5Iww
	 MtX66XqHbU2/fT0Y/fS/V6/jrXZwH9jyvT9ow+KpegiDnSM+LPNyrxzWKHLEyfJjiSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oA9z8kmj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61821606A32F;
	Sat, 19 Dec 2026 05:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oA9z8kmj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C6841F000DA;
	Sat, 19 Dec 2026 05:07:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656838;
	bh=dPJ1SnSF9sWJQSwOdxWOBZKoiJZWGXdEcqhUNkSKEJU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oA9z8kmjdZXtItIMUhb7MrN1B4J3LiPshXPrQ3PBOfGqoUfdNTQBrUqaVGxeGZ4u3
	 4D5iXUMUyPVmXtqDgiYBg8877mydOHafiDz/B0sIisr2BPQkwufDTey6AgnpNDi2g8
	 D9dyoZmRFZOnUFAy2hc48x+0Jearv7KaByd6XwBou8qAmuqUm4n9ozXirUt4uTyjk3
	 b28XTezezwHLQZ3lklCFxRpoeo/uBF2XsSc5etVOoOuiaEr1mDoo/cx2h/7PzXoz6e
	 EAIXrjPWnlhn/sb66t5pTioRC/BZZTTwkGcI+zv0dNiagnS05zFjW6pSdAeI1s9HNs
	 /+MzN5facw7Ag==
Date: Fri, 18 Dec 2026 21:07:17 -0800
From: Kees Cook <kees@kernel.org>
To: Alejandro Colomar <alx+linux-hardening@kernel.org>
Cc: Iurii Trukhin <yuri@trukhin.com>, Andy Whitcroft <apw@canonical.com>,
	Joe Perches <joe@perches.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] checkpatch: add vmalloc() and vzalloc() to alloc with
 multiplies check
Message-ID: <1797635978.cc36d8dbe7a19915@kernel.org>
References: <CAOx7e9K707oLMN94TC=FBBZYKnwACsN-8mDVjsL+N+BBCmWTOA@mail.gmail.com>
 <atXD1bP8NqDfnaoE@debian>
 <CAOx7e9J=HPvJem1fcD6coi=wQeBLUzsGiuAyLWToq0y3aqeh0w@mail.gmail.com>
 <1797502807.108f731726a44d81@kernel.org>
 <ayWU1aq4Bd9K5I50@devuan>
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
In-Reply-To: <ayWU1aq4Bd9K5I50@devuan>

On Fri, Dec 18, 2026 at 09:20:50PM +0100, Alejandro Colomar wrote:
> Yes, the current kmalloc_objs() uses typeof() internally, but is that
> something we really want?

I think so, yes. :) You're right that typeof(*p) is more explicit, but
what makes these helpers work is that they're easy to use. I know you're
not a fan of how things aren't as robust as possible, but changing this
just isn't something I think we want the churn for. What we have now is
flexible, and I think that quality is more important here.

-Kees

-- 
Kees Cook
