Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624583;
	b=ektzd1/NJDaUfyaCtvYVpYMkNGvj90980MpmJE3bmdWekP2BNvQQ2Ra3scvyNZnX1dZN
	 fgE0iXLmUs+gh0rUEGa3iOkoSGpZa6ZcN2x6ZbDP9R9XucTC7PkwoWr2KAl6QEkNxWDXH
	 QmGlyZFfAmZ3kcl7LYk6wjPqjWeFDgHpS1q7KeKrThkSOJK7k96pnAHudiDpsV05EgMW+
	 8fDsPQYY8D0Qfx8F3bP0qiqGuX10l4wbdIeoDqqYHnQHczjMgDOX+M93FGuVoN2UTMYuY
	 tR9bntFuWZc1GVTG48pgoM5Gt7oFGRI2v4UXECpjWEHiTAKWDVIL204y5vEQqfQaoIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624583;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+NpIrtjyVKrsH3u6p+B+L1uUALSsXW0dU6xvtzALwbY=;
	b=daMSK8mcjEYUTFdEzgeOH8dN2Spj6j+d4AZ8tJUFiqajOw2gJLiupwvKPpMBaDeKOpAa
	 B3kPRC47+FTSEvim7NltRnLBLuUIuk+fcN4PQktWpDgJ6uGFkSfsdxcYWWhv4euFytbMg
	 l2qmu9iS2X57z2t89nbx7gE7syeLSOydmQpUnTcaygHnJePGe58mH+YucyzUHAPz+qgIQ
	 tJeQDYksrYdrGBRvS/xkUjXZMU+Lh0wZZBvcMWYYt921YpLcFdoonsqwBTUakRtIWQMos
	 9iPyGZyM4YECWpMidpOYe0f7nkUAiIsi9DyMv6AcpxlVcCZSfi5ZaUASdIq6i2RxJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMYzZHig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B6A606A32D;
	Fri, 18 Dec 2026 20:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMYzZHig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 558501F000D9;
	Fri, 18 Dec 2026 20:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624583;
	bh=+NpIrtjyVKrsH3u6p+B+L1uUALSsXW0dU6xvtzALwbY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dMYzZHigkczxwTSK7T2LokZ8C7+vg8ZBbJYckLtDC59rh/GEf03AHPjpxGVVjpXof
	 fMm+0C1j75fgWnXy/uZT3JeT335BMywHDSYmQ0qpfK0Kxs8rhDJoeUq9W2iQ0E5KE7
	 MEOXl64o0bQCme76jFJdYjhUm6/4qkI0zfGLFgT3sKrHqR137iIPeT3Q6ZTMXKw+wI
	 COAfZSAPSRsvfQBo0UwWIdHERqQ5Lsfe9A1PxKHk0doApp+KMYF/PxxvRtfIzZ2zON
	 Kl496c+NaAhDvl3i+hmkBoxKcFo97l8lmLL95fi1NruItbz049gMnW32mb/P97ZGH8
	 MkAkgdmkSnEDA==
Date: Fri, 18 Dec 2026 12:09:43 -0800
From: Kees Cook <kees@kernel.org>
To: Dev Jain <dev.jain@arm.com>
Cc: Matthew Wilcox <willy@infradead.org>, akpm@linux-foundation.org,
	gustavoars@kernel.org, linux-hardening@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	ryan.roberts@arm.com, anshuman.khandual@arm.com, david@kernel.org,
	urezki@gmail.com
Subject: Re: [PATCH] mm/usercopy: harden bounds checking for vmalloc
 allocations
Message-ID: <1797502807.8f2bbd6d71668560@kernel.org>
References: <20260722142936.3287702-1-dev.jain@arm.com>
 <f3db438e-6cf7-4ccf-bd4f-379c549d1e9d@arm.com>
 <amXldUo3LfIGs-zs@casper.infradead.org>
 <0a312983-3d63-4d60-8ff4-d53dcfff7819@arm.com>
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
In-Reply-To: <0a312983-3d63-4d60-8ff4-d53dcfff7819@arm.com>

On Mon, Jul 27, 2026 at 12:33:49PM +0530, Dev Jain wrote:
> Trivially I can move my diff below the existing check to prevent this.

Yes, please. :)

> On 26/07/26 4:16 pm, Matthew Wilcox wrote:
> > My quibble with this patch is that you've made this more precise at the
> > cost of making it more expensive.  Is the extra precision worth the
> > cost?  You're not running into anybody else's allocation (ie these pages
> > are allocated to you exclusively), so I would tend to think not.  It's
> > like calling kmalloc(93) and then accessing bytes 93-95.  It's out of
> > bounds, but they're not anybody else's memory.
> 
> I hope Kees can jump in this as I am not a security expert :)

Apologies for losing this in my Inbox for so long...

I think it's worth it. Nobody else owns those bytes now, but vmalloc()
doesn't clear them unless init_on_alloc is set. They still hold what the
page's last user left there, and a copy_to_user() that goes too far hands
that to userspace. With kmalloc(93), that's 3 bytes. Here it can be
almost a whole page.

And it doesn't look expensive to me: only vmalloc'd buffers get here, and
find_vmap_area() already takes a lock and walks a tree for them.

Can you send a v2, with the LKDTM test you mentioned? If the mm folks are
okay with it, I could take both via the hardening tree.

-Kees

-- 
Kees Cook
