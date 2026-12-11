Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008957;
	b=UWNNh0idbDc/fH8tRhJr62m0l0ZtMu9V8NYYu1NZx0V+F/RoiBtcNmg5BrVlUBjJbkhs
	 0nE72dt0FjlRzVvIQiOacYZIgsHGnTmkV0gO74wQ31uOXeOHkNcEP9TDN/3W3LYAtttUk
	 Gt1gRAgXrzkkO5QDE7HyKGF0wqIhgXOM2NiiYTfjAYm5XwOUTQZaiUEZQJCoxJ8tuF70G
	 XSqdGIy5J8NGC9eYkNTpZufsGTFRodwnQUnbhYABaK7anculDc2EftmAP6S5aqgEyj74e
	 L5ip2CA1mV2+85WkmL9ib47I2Mhzlie675nYCH1doGxQUv0ppBUWI30vJ3wHamkSD2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g6TUF7DKqu1d8wlucLEnrZlAMPjB+Xpr3ldoMNoL3vk=;
	b=Vl92M6iN8pQTBgo0bdDqbxKY699cTSMLs8MM7MZ+lH0hQbIE2v2r+IjaUff9W8v2cbkF
	 ItDIxJqO0LVXnCRyubQ3wBTOMHmROd5g/dSsmm809ew+2SpuF3QfFeeWxXsykWdEtl9s1
	 ux1os9Uu6XimHihz2O1dguLzLXoAk+7NqhLQmJQ7oz07jEKT5qBCnn7Xp20NRksvCmu/M
	 Z2mi6OZ1on8Zmpy4VJAXJpuKXgsyemcHzmH0pqK/X8rU1IW6YkHpCTjcUpQiaiTc793c3
	 RYqAvVEDUeEhjAqTMPnegnaDEK/VNoJiqtNSJcCmjGl3oGb0Xu4nEzN2KhSyPlAPOUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgJPphmP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A57606A31A
	for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 17:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgJPphmP
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b595601695so10883517b3.3
        for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 09:09:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797008956; cv=none;
        d=google.com; s=arc-20260327;
        b=Ame85j+rd/f1RwQLCoQdQiDMbQ9R4CrFFTs/2HE31PrFvjKnlzBNMe0R+EQhSpHQfn
         6Jtl1MkuHmdah6K89cmuhLMFee8ukOtQf/YsTRA3sNGSvIvpKZbg7CBlHwlcysZlUv/7
         9lzwixOY7dCrcE6CoQGoRD/42n2V/E/g5cAMpErgL7pMH1zI4eWLSRMMmforK+CDs7pt
         yWc2y7DszYksQq22DNR6x5csrKXlFo6oBBqourzxHq93KZ4oprkqbkPKEewJ7n2ePfgv
         1hlO1TP3NChCuakl64tWIjjcFLdnIAydqL3TmqMvGP5aOKipPlTziJVGmlXYwDbZxBko
         gflQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g6TUF7DKqu1d8wlucLEnrZlAMPjB+Xpr3ldoMNoL3vk=;
        fh=gxeRloolL/qbfXONlF0KHpFOBs4EPoeloLdoIvD51PU=;
        b=UL1+AVQtxK6VF8mvGtOwgFq01XoS2CYSr55mSPm6wuZSS/RZiJkNToa1igXnm1PK7N
         6kiVEMunyH9j48wI8dbB+GZkqrlJpInk+BckBcx5Hi+Jl5x5lG+CZ0bYbBZxJsKqhBWW
         ldL/sgKz8fSEWQDPYSvmmgmyEGfBksoAU8lYuxl6nJyw9qsmncTrxhhG078M5h4liN2M
         I3hL/R2vFMbkls5O40q5MEhQ52u7nZFZg67qGfgZqBrJc5+SUPyKgtZgeqVdNfN6mYvX
         +dG7oREPCehHXBhp6JDnYGKAsvDEciGYz4l6nDc7lID6Y/S6MIlIQvywA+F6B6ug638r
         dRNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008956; x=1797613756; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g6TUF7DKqu1d8wlucLEnrZlAMPjB+Xpr3ldoMNoL3vk=;
        b=KgJPphmPeqnKLUP7J199PXEZUKnsdAknVc/KSRLmwIsbQXHTDcG5eSR5zpa/YUUyCn
         QRR2qEqnvG8k5krgrvXsKz7vaONqTnammF2o4vTfJ3TDb/PdejvXvuOdSAIXSZdJ+9sX
         BGbJTmul5kLLIF0jE+kZaAsjLcQkbfEpHxiOferP5saDjstxP/DU+Nm2kF6yY4pYSYo5
         t2/3VIGpcxdEnCOV/80TDNDlSwsF7nC46O2qPqDXXESRwef5Buy/p6E+nFnzkGxBbvxT
         7iIhXm5MPeOQZ9W63j6r7a+DZJB/g752zEHUPaSPgeQN276097B9/CSHVfaI7gOgmVv0
         hMdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008956; x=1797613756;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g6TUF7DKqu1d8wlucLEnrZlAMPjB+Xpr3ldoMNoL3vk=;
        b=J6hwfXbRxXNGWohaxgWeTYRl7SbvWGUhgsNd4+cUlO1tzs43KJg5elWt1MyRA0oZDL
         /4klbSOLQkCTOokaReaJqWxL4xTRSDz+x2uYCnFoNJO26lKaj2X3VQ9q3vqD765qjHUG
         tBLwRlUnXdC3d1xrM0S+mxwe6InrpGqugSIB53Q/zV6l0P12AyykApln3FGhGBEXHthl
         B/+48fMFxSouAL61rRwPMdGtZxBQilqTpyfIozvMPAzpdmAcBFtrrL7OmotKMfrpNHGw
         nvCAvPLAliYWltxXZeaNH3s6n9bMwRQ/Fkhn5FzjArq2ioJmPyYMyIMZB1S/APtxGqna
         HiJg==
X-Forwarded-Encrypted: i=1; AL+hErGa9G39wtgQ9qUIGGBF7FHIIeS8erZL2IM8TYpodYiaro25NPN85XnnQSYSzb3pj1096C82QKGtFuVDIZhFOUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBFddvcI53LAIGO4H977yAm58FtPgIUQbeRlc8flFWuCJRCPB1
	97rBfrpdQzaRetXSNZfQ7bE1PKPzGje0/BzT55ieFPG49jwCF8tTNvF0uJf+ILC0P/EPRZN4138
	FEQod5JK7WvK/rxXwocxZzPqm9OT4EqQ=
X-Gm-Gg: AZFdTZey/ALwzGzBtfyTNnujtFK5xmRZQhb8xdkx2Sox65z6JhDXOOebe7teTXJ0XPn
	Y2Lx+A7e4aKMPC52P9K9sxSYsilsu20nmQkI9DQnSLP46NmDbddEHJIleasUNQHVGVDxs5SB10E
	IdEqvYM0XRX5vH8O0ZfHVwh4AJj5TwEUKq1cLfgsoY7+jcQxgzFBodLE5+ZcrS5W6ovCXIO2unD
	l4ofGEPPEvYzDt4rjx95peXc7QVSfe2Rfy0/8B0ObdZd6Ka1Xkm673FZ9r2TPtVcLxx2FHLn/b0
	Hky6qCe+JrxySrD/tCABbdHmLTSg09ezcHQgkRvrsmbOd2w4d+cR0hIeQTUnvbCx92uovUXuZwf
	ZHf+EbX3sCeFfqT8oOAS14imYo5O0ZHUD8hlvIuTqTgi5lUG/8cM5vw0Mp8tpgZlO38NlD3A8Io
	3oQYwKz2sJHG3joucqM8d9m/9yfX/rqsTnvqXmbJXHZ7sHaIaicAEy8nIB9aCW1y+v8IGG+J77q
	18OIM9NcDPMC1UbpMeGcMcd8vDNVF90g87BTcrUl/5/oSHo2lBedfINJoJvYQ==
X-Received: by 2002:a05:690e:11ca:b0:67d:b995:a5af with SMTP id
 956f58d0204a3-68050160e20mr1306836d50.116.1797008956158; Fri, 11 Dec 2026
 09:09:16 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210183019.17580-1-daspreetam4@gmail.com> <CAHp75Veym6_e6eSzsrG0tdx+rEjwu7POvZfbu-=WR+Y_nmpvhQ@mail.gmail.com>
 <axwM57uscBuyKHts@devuan>
In-Reply-To: <axwM57uscBuyKHts@devuan>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Fri, 11 Dec 2026 19:08:39 +0200
X-Gm-Features: Aa3M54pH5KHyd4LtdVpgNtKLak-ENzuJHuKsNZvSes1UITA5ojnaoKUgGLXHR-E
Message-ID: <CAHp75VfZt_5Bk6iRjRok8BuJ5r=2X5hcMjgAF3Kxc6KQbNkAGA@mail.gmail.com>
Subject: Re: [PATCH v2] lib: add KUnit tests for parse_int_array()
To: Alejandro Colomar <alx+linux-hardening@kernel.org>
Cc: Preetam Sundar Das <daspreetam4@gmail.com>, kees@kernel.org, andy@kernel.org, 
	andriy.shevchenko@intel.com, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:55=E2=80=AFPM Alejandro Colomar
<alx+linux-hardening@kernel.org> wrote:
> > Date: 2026-12-11 16:26:15+0200
> > From: Andy Shevchenko <andy.shevchenko@gmail.com>

[...]

> > > +       int i;
> >
> > Why signed?
> >
> > > +       for (i =3D 0; i < ARRAY_SIZE(test_cases); i++) {
> >
> > The 'i' is local to the loop
> >
> >   for (unsigned int i =3D 0; ...
>
> Conversely, why unsigned?  Unsigned integers are generally less safe, as
> the sanitizers and static analyzers can't detect wraparound, so logic
> bugs stay hidden.

The above compares to the size_t value which can never be negative. So...
Do you see a problem here or is it just a bikeshedding session?

> I remember Kees has been working on improving this, but I don't know how
> much that work has advanced.

> BTW, instead of unsigned int, size_t would be more appropriate, as the
> wraparound becomes less likely.  But int should be fine for a test, IMO.

IMO (in this case) this discussion has 0 value.

--=20
With Best Regards,
Andy Shevchenko
