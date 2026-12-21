Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848928;
	b=XZhG6kK/K1GBkwB+o6yjdAo78PfOHzT5Grms11o73FLDncz/jT2WsAymO7sRiQG07SZb
	 dPKldRLhkitvdEs5KtQfT7KlvLZ5iHZJ3ISXd4XrgsxMrEM4yc2zAGYEPXvGty4iPO4tH
	 wGsOn8Dzh2U1LRndCBJzr7qU3nPLmvnoPBc+Uvt4VUlU9d5DzYvAFqHZzTyIV/eE/lTw0
	 fepzAfpc/7+f3qWMYQPRQYtbe2lcdTKT42o6V/JfGNRc9cVoGA7cx3LVgG9caLgN3rDtt
	 OXBL6TR7Guqqu7itu2rra4k+T8tQfINwLhSqIMOpM/bgb5pNHP5i4WO2JGcIYJQo9ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UJWICvvF9o9FNbI6vDZA9TiyQpxoZ+9V+zFhqEdLsSM=;
	b=DzrBYBOrdFRV9M9MK5AdiiPALSeGyl5wP/ml0MK1VO5zW7bBufgUxoutdD1ze+73nYTO
	 82FU6nj1MU2oYIkZXC4mMBFPpazS/UVZ99grOJ7JDZEwhQzlXIS7XfQ5vjizf107FiFk0
	 zt+5hqIbjcJDH22ETcIiq2aVBnL+xVvvZghepLrFQDv99j6xkUwbbb7nC88XPKUudMUy4
	 Z1BhkTwzzFxypCvExC72oh9m1Ug+bM3OUkh1g7QqXckXUMVe6Xws72vFUG9CJoHdG1dNF
	 Awx+ol7VhwjVOGmESLBZwRyeokCVv120a+UNeUlWXwxo8n3YNtgJfPQXauSG2FE5Kjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAHENSO6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1565C606A68E
	for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 10:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1565C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAHENSO6
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8f73b7093so9392377b3.1
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 02:28:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848927; cv=none;
        d=google.com; s=arc-20260327;
        b=LXZz97ZMNLojaQ9MN7QnqJTnxsnyQFlqbE+7Tkytro5dmO+v5FVvLbtsV+2FtCbgyX
         7x47ZPHt9+zlfbgBDPQq9y/MWm4m1PqzIEqJ6RSuRwmPSNcn5O1J1huWbmJYR5cbXWw+
         0uHxKuYEhz7qMXbCHdtX/sqfBSM8xsvxSNTm56bwsaXUgFs88PGgD4mT6FsJRxr+hWC0
         rCGLYzjPhotU0uu5jPCWN6dyr73jb33YhPea2T+JpB+EBg+UeXZlVD7IjaTvNLlmn1zx
         /u6v0mNSYA0xHdYHk/cm2gJcBLbV0bDiNOtg5kJUexkozpn7WELqQFyg/egTq4FhORgU
         uxMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UJWICvvF9o9FNbI6vDZA9TiyQpxoZ+9V+zFhqEdLsSM=;
        fh=M786wNBHC3Yhq2qHr/lXWwUVZ7gPtJwpnP5WgatMKVI=;
        b=SQcShi5CmfZ87oikEwKj4TS5ggYOIqpyuIHXPy4kmrEJ5H++7GjV7Sc2N6W0IbRswS
         Uw6gSxG0VDZEOOoNVZjI5LyTMY7aZe+nD+cPRjN57Si4WLUO6+HbcdRwMfyN7GGsbAJS
         S7zeNNnUgn6YEdLhdnWmyprRalTMgzvaPcT56L4zu1kHJ7teb5tx7I0vQQjiSfzWBbtC
         I6Uw0YAidmWGF52hVCZSrFzBEmXnomB731GNacyFAjvbwemt0T0hr23rDCPDWFiyyisr
         9KPklGzJtCd0CjdM9H3GznJwxrMb32/xQVK7jNIUtmOfVIJjYXglUeqYh8llGwNGHHno
         oGwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848927; x=1798453727; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UJWICvvF9o9FNbI6vDZA9TiyQpxoZ+9V+zFhqEdLsSM=;
        b=oAHENSO607pLO0pcgv8b5HC5vNS8ktmWJ8Zt8O9ZC0SFn5YxFeIawKPu7+nU3SLteV
         uaCU1+J1SrWQ4ztzgrlc3bLK0ZgB8tAo+k/MwuEHn1pt9T5xQnP8H1mdEMOZQJ7oS0hK
         r6t8gcixiPX69wEy4bpo4E08ZKMm+01upq8tlWiPPuobXy7sdNJ20O16w2q4pM4oXYdn
         Dv7FamY3x8XF1vuzHJ6P7oHv3iWcswZNW2dPA/7XNMLEmdQHXgztBKeU+QugfSVPs1nY
         4dMTmpVr2Fa7tjQgItuohQM4hYUrbAq4PP3oF1iVQx5sSsGXXTDNj9+n26Sxg+sfa8zo
         aa3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848927; x=1798453727;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJWICvvF9o9FNbI6vDZA9TiyQpxoZ+9V+zFhqEdLsSM=;
        b=R6cTLHcgM7CD9n3xUz5VAiG7jGILyv8n3A572HlOTtvxEF7Oyt0+Z6ZhqaVddAIehm
         zZkrZ6eEznCnBjP19p0sCzOMUOFnFJSjcdI2scai5L93k8Iwu+Mn1GrgBV9fb7f6uhFV
         7494y5ZoahaKnwv/4lIoPvootTshVftRTmhVDdn3GDV/niWRYG7FjBSyo8IHmOQsK9/G
         0JeIH3Hp96UfXnwjGeWw6lUn/RrmF1DHY7KZsVaDQFFw1eGhNC7qgehNYu5YH1s1lpQk
         ZX6y7YAbHHf5mjMUKdVl+nzZi/pzRfRWLtfNF/YZHYNxKSrm+wo/oEOVwxiKPdOXyhsM
         LHbQ==
X-Gm-Message-State: AB4q+uERS0lONIzYJnK5+Ur6GPyCGe1h48QC5CUX4RxTn0Lzr520ePh0
	bvn7ba/bich42wdn/81agOADiq7SXw24mqmO9MevAr4ngnNRiuqo371bO5M6wa4DicgMTTM+1BY
	UqisxrDOafho/crBTn9DLn0cL59TQpOg=
X-Gm-Gg: AZFdTZfLtFQ563+y65meDiSbWkxxcU4KVH5erRPBYF4i2Q1GM3os09PeuptIs0VV0Nc
	nlquJ7fUQfxt5nK/UD5AiIOtxYmowrT75trj5TANw20nQdnOty98l3bNqn+Es4wUhgtSviKPR2+
	noNpeEjkSdm/yn292n1OeQEdMQYqXFtGMqFCiJSh7DcIBFMgKkLymup/ZhSwnNifV6qdkCrNLOJ
	TQjOeYhWZNtjtMiE9Nu7EPRBH3f5P/F9LFyBczwOal2OeHzf88pfSwxYA6uYKP4x3XvScqNelmA
	uKK6Sut6nO62qnSUOqwKC2paoO0S2dlpmCX6ICF3ikh/ZMGwxcAtjRe4EVS4y8RbOCTBj3+KGlo
	+0TC2y7ITJzFpYC5Vx9nd+itZG1sMWxavS4p73FT3gxAIeD/1KrStUOrK+w5S2qQ8GMy6uTcb4Y
	I8ki7c/cU71AQo+QL4NOUFY6yI/89F357pVHYXgIwCZe+vyZtJrH57ijMJM/ZvbQaUoQRvx8cZ8
	wQrYMbHrVVXIj4nc/V6bsN/sftWDZiO2H/ZqB8eZhrzT+Zsyxi2mR/eeNg2iG9lAUsM3yihma+F
	gR74Pi4=
X-Received: by 2002:a05:690c:6e86:b0:8b8:fb32:874 with SMTP id
 00721157ae682-8b8fb320eb3mr8471897b3.98.1797848927019; Mon, 21 Dec 2026
 02:28:47 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797803692.git.alx@kernel.org>
In-Reply-To: <cover.1797803692.git.alx@kernel.org>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 21 Dec 2026 12:28:08 +0200
X-Gm-Features: Aa3M54pSR4EbcYYYUOKsVfF5Rgc3e1_n8UuBgMKMPbIwADqj_we5gMlhPmOdXdk
Message-ID: <CAHp75VebHx+SrNrSxWCnVGc6LXJB=wYTt9gpbm3UGQzFBqN4mw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] Simplify implementation of strscpy()
To: Alejandro Colomar <alx@kernel.org>
Cc: linux-hardening@vger.kernel.org, Andy Shevchenko <andy@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:03=E2=80=AFAM Alejandro Colomar <alx@kernel.org>=
 wrote:
>
> Here's a simpler implementation of the default arguments in strscpy(9).
> It avoids having to build concatenated names, the ignored '...' in
> __strscpy0, counting arguments, etc.  It's replaced by a quite simple
> macro that takes two arguments, and picks the last non-empty one.
>
> The DEFARG() macro used for this is itself using concatenated names, but
> the API is more obvious, and the implementation of strscpy() remains
> more readable.  Also, if sparse(1) adds support for __VA_OPT__() in the
> future, DEFARG() could be significantly simplified.

You forgot to include maintainers. What `get_maintainer.pl` returns to
you? Or do you use `b4`?

--=20
With Best Regards,
Andy Shevchenko
