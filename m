Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575420;
	b=3UTTp8G3Wg4YVY9Z+IaBn0DrSDO1Hsho2qzWLpoZa/4iiMGVjo8lcauDknvLUv7T/DW2
	 KnKnU9dQNNDvRdIu8sPbcn7ZwNTqMtRM+AB5/lbO1EU62djJazrJ2fJYT0ofHYpjjEwoH
	 cbchy27rz8KXjzoBcIS25tz4IPG1xCgqYHhJlFp8dFFtRjBu3IHr2Iru/avpTk6la+KXe
	 BhUcYIY+yMYCoWLwa5GT1vP0gP/sDefQ6ql7+V8N1w/4JJifjKfGvKgy9Hb7+7/RJM9H3
	 w3zZs9UadHFLBwVkEUH79EmeP6pPW6ZrNgaI1GIyQr61GPRCbizG6Jp5gO+tFou34PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575420;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=SLukJOyG6aQ7rrDIr/0h8P9koLhbJQmLRdFLSGkF5BY=;
	b=RvwYwhheagawgJ0CPv51Z199ykfoPDYr/mDCd4X9d8ZcLB26ez5XIi7jYYeSccGV4Q4j
	 vCEfPquwgdHwU/OaXqXgEoElH5u2niLVFsf1ggYrveYKbrVSuKUoOEs5jChirq2tK127Z
	 veCGo4EnwjYdLXP9D0WUrgpZ+dSIpdoQjypdyCKj0nMmYidGIMItMkIRXIbNkWewCtFkV
	 jG28NUwaizwOw/n5gJYyMPi4uwoVpRISFHqe/cqmQlaDtru2VVtbHkdymNlhZY2tfroX5
	 ikuxtLF5LjmSHa6X4F1mIJuMtEsBG8HNqnIqlRlRicWp+bwWqIZxBnHiKIkTTyv/eQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=H51vYXF9;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4A7606A31D;
	Fri, 18 Dec 2026 06:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC4A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=H51vYXF9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1797575416; bh=SLukJOyG6aQ7rrDIr/0h8P9koLhbJQmLRdFLSGkF5BY=;
	h=From:Message-ID:From;
	b=H51vYXF9dsFHoxxzD7+e1xoC+AGohgFsmr+5o1K2lgXR8f50GqBZzDVxisCALis7A
	 rAyFkNp69KnBvuWt9cRFCS4I2zY8pZeE1JPRf4Ju6ZGHl8ZtJVY8rJGLMvyI6o0HeI
	 Jzk0CxdU+Y78yWpyfOPpcEeKU+aJsuLqvU6/yVh0=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id 8F6ACC06A7;
	Fri, 18 Dec 2026 07:30:16 +0100 (CET)
Date: Fri, 18 Dec 2026 07:30:16 +0100
From: Willy Tarreau <w@1wt.eu>
To: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: Kees Cook <kees@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Security Officers <security@kernel.org>, workflows@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-hardening@vger.kernel.org
Subject: Re: [PATCH] docs: security-bugs: ask for a fix up front for AI-found
 bugs
Message-ID: <ayTS-NyB55ZbrMld@1wt.eu>
References: <20261217050604.i.756-kees@kernel.org>
 <5d73642da7663c7c91c99cab84b6e2876126b10a.camel@HansenPartnership.com>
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
In-Reply-To: <5d73642da7663c7c91c99cab84b6e2876126b10a.camel@HansenPartnership.com>

On Thu, Dec 17, 2026 at 08:12:40AM -0500, James Bottomley wrote:
> On Wed, 2026-12-16 at 21:06 -0800, Kees Cook wrote:
> > The paragraph on AI-found bugs, which is the first thing an AI
> > reporter reads, says to treat the bug as public but doesn't ask for a
> > fix. That only comes much later, under "Propose a Fix", which also
> > reads as optional ("if a fix is proposed"), while coding-
> > assistants.rst says that writing the fix is not optional.
> 
> The changes as far as they go look good.  However this bit also looks
> like it needs changing
> 
> > If you are unsure whether an issue qualifies, err on the side of
> > reporting privately: the security team would rather triage a
> > borderline report than miss a real vulnerability.  Reporting ordinary
> > bugs to the security list, however, does not make them move faster
> > and consumes triage capacity that other reports need.
> 
> I'd suggest it be updated to
> 
> If you did not use AI to find the issue and are unsure whether it
> qualifies, err on the side of reporting privately.  The security team
> would rather triage a borderline report than miss a real vulnerability.
> Reporting ordinary or AI discovered bugs to the security list however
> ....

Good catch James, that could indeed be one source of possible
contradiction. I had tested the doc rules through 3 different LLMs with
dummy reports to verify they would understand the expected instructions
but this one could definitely be one which could fail in other situations
and trigger extra private reports for no reason.

thanks,
Willy
