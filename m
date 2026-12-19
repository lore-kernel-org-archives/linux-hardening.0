Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666298;
	b=LtTtPQ3SxZ8hiBnHIUw3GkK6NezK5oyH5vLOO17Kvhrwh2oce7JcUl/4ucjC+iNRqq4K
	 5Tt16T0bFhUFZHSQeqLlMXsfRLKaFWO8HF0uvYjs0WEGGe/8imGVfZ7YjaPZBnTHpB/el
	 jmYhzm5VBGiGGklug3atEs7/bYLwR/00YrNqg2aSJFg1rezVUf7w9y9w4lMwzNTHyddGk
	 aQ5r0YncFYE1e5/u+1jeudZLwliRfZ71n7amm7eHNVWIC0wBNSWD9xOumnsx8rU7aiYrG
	 1xzyxKRC/5DnYXu0GpWYyCGFrPsAvoYZauBtHfttZ8SKPGYQGy+L6zdYHtfCiPvSkow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666298;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KPwYr0fmd7ohwRaLar2CAUeKlZiV15Y3SAuSXknB4Do=;
	b=z1Q96/cXgmtXVCAjyKuPnU6ZeuZBnkI2F2PM6aIZg2qNDa5ZwKYx2heByDjRcAEYnI0I
	 VUx4EmEx5WqRLFxJu4Ji7tExOuJroZdHLbWJs4kjfR6KFF1hqrMZ77NiTdO2C54WMMuTK
	 xerGr+8mA6pSPb8r/KlTAjlYcW4nO8/gYel2yrdJB8ecSuo/515AJnRUzk6qE0BL/S/wB
	 LyZytGP1zmYwbuFh1GReBdtAhXXkorgQ4YdjBxwDYchraaZoqk6oFnamc6bcHDisnYUUj
	 EFvTP8iiTf8rJWXPS0eCdA5UwOqLEhd4fQA2zmEFQ9mJ54L69g2VbLsbSI1Q5lhFSZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rbZnHoeo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0E8606A331;
	Sat, 19 Dec 2026 07:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rbZnHoeo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5D61F000D9;
	Sat, 19 Dec 2026 07:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797666298;
	bh=KPwYr0fmd7ohwRaLar2CAUeKlZiV15Y3SAuSXknB4Do=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=rbZnHoeoNqRkF3DHhlQRT5wbWmi7R1aMYDia1E5FXXr01wl7wVzZKQWxbsBrkOivK
	 pdXn4UQBMKSzVccXNG58gRxtX29CuDI82779cE8LLB9rZ5J3BzcXxWrmEbKkRN7eGG
	 BfyMEK03/C3NxGKML91HGnnoUgb6w7tr1taGDQog=
Date: Sat, 19 Dec 2026 08:20:55 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Kees Cook <kees@kernel.org>
Cc: Willy Tarreau <w@1wt.eu>, Security Officers <security@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] docs: security-bugs: ask for a fix up front for
 AI-found bugs
Message-ID: <2026121946-boondocks-snowstorm-531f@gregkh>
References: <20261217135322.3660927-1-kees@kernel.org>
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
In-Reply-To: <20261217135322.3660927-1-kees@kernel.org>

On Fri, Dec 18, 2026 at 09:33:07AM -0800, Kees Cook wrote:
> The paragraph on AI-found bugs, which is the first thing an AI reporter
> reads, says to treat the bug as public but doesn't ask for a fix. That
> only comes much later, under "Propose a Fix", which also reads as
> optional ("if a fix is proposed"), while coding-assistants.rst says that
> writing the fix is not optional.
> 
> Ask for a tested fix in that first paragraph, rename the later point to
> "Send a Fix" and say there that a fix is required, and rename its
> section to include "and fix". And "resorted to" is weird; just say
> "used".
> 
> The next paragraph still asks everybody who is unsure to report
> privately. Ask that only of those who didn't use AI.
> 
> I found the line-wrapping hard to read the diff, so here's a trimmed
> version of "git diff --word-diff":
> 
>   If you [-resorted to-]{+used+} AI assistance to identify a bug, you
>   must treat it as public{+, and send a tested fix for it+}. While you
>   may have valid reasons to believe it is not{+ public+}, [...]
>   needless embargo. {+A tool able to find a bug is almost always able
>   to fix it (see "Send a Fix" below), and the fix is posted publicly
>   like any other fix (see "Sending a fix").+} This applies [...]
> 
>   If you {+did not use AI to find the issue and+} are unsure whether
>   [-an issue-]{+it+} qualifies, err on the side of reporting privately:
>   [...] Reporting ordinary {+or AI-discovered+} bugs to the security
>   list, however, [...]
> 
>   Responsible use of AI to find {+and fix+} bugs
> 
>   [-Propose-]{+Send+} a Fix: [...] [-Please ask-]{+Ask+} your tool to
>   [-propose-]{+write+} a fix and test it before reporting the
>   problem{+: a fix is required, as the procedure in
>   Documentation/process/coding-assistants.rst describes+}. [...] the
>   issue is likely not a security bug{+, but still worth fixing+}.
>   [-In any case, if a fix is proposed, it-]{+The fix+} must adhere to
>   [...]
> 
> Built with "make SPHINXDIRS=process htmldocs" (Sphinx 9.1.0); the
> changed text adds no warnings.
> 
> Reviewed-by: Willy Tarreau <w@1wt.eu>
> Signed-off-by: Kees Cook <kees@kernel.org>
> ---
> v2:
> - Only ask those who didn't use AI to report privately when unsure (James
>   Bottomley)
> v1: https://lore.kernel.org/all/20261217050604.i.756-kees@kernel.org/
> 

Reviewed-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
