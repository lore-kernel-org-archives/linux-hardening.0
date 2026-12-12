Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087521;
	b=BRLhdEaIqn/6VlNCFLiLtyjpwG02+IHLazpRKEKQaHHdRWqaMbZRe0qswzdVbcgyqtpv
	 G7DeWZN1LYgBO2/Yx208WY2gCsXUnhdhyt7DA1LcxnugDEngQXRISvH1HzcQ5BS0D0erK
	 M9eEtNQIqoIr1lq23m4oR+FF2SIOELJ6zNE+gW4k8ozwH37uqM9LzR7oRHYKuapayKLeM
	 OAulX9aUTKZdE2qXw4aZnMbR3D1i3hJN1qio0SqU/lG3CwhrxWcXpYlftJHAmTKtLn6eO
	 7aeAn9OO4nAjVjPfp4YPJsZZSX6kvtxDDGN65IiGk4hDxlI7ixIxHRP4JVLYJUgNH7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z+w3mZJVkWufVC4NHv5076Kor6E4uAJmk2j9/ogjOnI=;
	b=PH/DdyKR5Y0Jo4cUDnU+Jh25bIzm8fBpWwdJBR5b1QMoe+Mf9UfGOHKYr9a8ZZYRq60J
	 9RMYXjHVy4VNjYYhOa7SjKB8iNctVTtTTOobC41G9hyZjAFc7hlfjY0jdaAEJI/WhVM4y
	 U+wR41/DIm5TrOt/bD4e8bjM6dB8kFCvi94COsWKIPF4oEe9F8T3GXWILF5X/whl+alAS
	 GlsmF2S/klC59OCrzrn+VWXHA3sAcUdojC1sxhsijHW4NfI4a+IA45n79XNkEXENAXrtC
	 fYeSxb7tn4pE2NlrunaXHHZQ0OB5MaGfyRkmzJJkhsFlw0G55OTVBbps9eH0vtmG8aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UjM6U6Yo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666D1606A31A
	for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 14:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 666D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UjM6U6Yo
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67dabd38cdfso1678193d50.2
        for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 06:58:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797087520; cv=none;
        d=google.com; s=arc-20260327;
        b=GMmZwz6CH8nLnsWFcToQNOnN+Q/U+/UkAexExDx1NTRLSY/PnnlkwQOqqA5PtzM3CY
         ejEe7x56AQz81TxVHEhA2s/ewhMzkBMLj8mQTvSbnzSsO9teNzOHgvE4B4/2ETJ8WKxR
         f9RTZfYK7t7jh5DnwpY3GYtbFC99tDti593giJEWlHAyW+SQxCPdT/8Qmbgn1Idb0cCF
         SBfTuIIat/Dsyu9vdvn43ReY4MDCV/NbicN+U6xCasAW50E4drJBZDXoc59DDel66clc
         Dv+yrj7uUI/H8SIJyGoL6YH/4fvbeyNqFJb87EjbpvLfU9bUQBsjtfifzsLe6lDEf1dp
         kGaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z+w3mZJVkWufVC4NHv5076Kor6E4uAJmk2j9/ogjOnI=;
        fh=YpDnkg7H3V+9mD/rd1FLfOqHApbXF/G1CFxT4AbuJDQ=;
        b=iGCT7xAlgskTOIY6NcYXWUKv8V8L36JI5LqaQAkCNXv2MhnK9SkSThD2LIxUFjI93c
         YthmCAM6Kl1UvBVknTSLbjG2c8DLiFRLnzV6InGDHOLBbkFdy1n3oP6ipnWJo4lfzyn3
         +Aq5S6QZsga4fZRhUe3n+D41kMaVUhUGfvJ6RSmPsEhGtxpA4mftTAbVcBjl2n88jh4q
         xj9u03V+xRjyZmwSkGKaSVNJe8gdhHjtACap/L5AmN/qy/z0a2K/sRw5Phl6eJmk4FGU
         JDv2fYzcLQFmb6fZFXI9CmsU2m1BXSgLKhQhTfUhiE/Z9e630lLX/duc/68Rzy4ozJFY
         evVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087520; x=1797692320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z+w3mZJVkWufVC4NHv5076Kor6E4uAJmk2j9/ogjOnI=;
        b=UjM6U6Youiia13MsTtkzrEhWPV406vGW3yXiltwOjSuEtGjMtggleQB3ujEXcS4Z12
         /hsotGzMmMOt+EfO+w0+PiM1Rpg8f7vHH+3eW1fdON0cxMr5I75eNiBVOQqEnTI3pIsh
         nE6DRnQrR5SAJfSkKsZk3djnKkz0HjWfYIvi+GuhKW09fvFeKeAq2rPV+J75p91YK74N
         OwLQWdg/1Y2VjlWlV9Sqr4UGzk0s71kRhbZYy9gBNmdBmdTvzKk7yjGex2qovyR9F/Bq
         +vGjrC667rSjxckgvFZIsanACkgJAXMgjBb6WGbPOxGjh8EzBFtJIP/rbbyhPedKZ6S7
         zKsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087520; x=1797692320;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+w3mZJVkWufVC4NHv5076Kor6E4uAJmk2j9/ogjOnI=;
        b=HXGkSGiu9SDhNP+diTctFHh5nQbakdYD04BDYj14z2dqAdWNCNQ07CUaMItNdj07Ri
         xVR+a6O2jfty1rpv+V/gvGvFaubvUcWlIWnl+cwAA0103KZlusvsHuj+iYaDj0iGqlxt
         W1SyOYexu8LCVSJu1fCN37LCR0OyTxqcGaAj6HSc7w3iYXj/zvHJ9WcArc7Y++EuPlW6
         9rtzI4JbHw7ECUnZNMToeuYaz+2O+bJ284qaEWjvuJRj6ykvecSN9W/4r36hv0GT0v5l
         OZdxo4qfQ+GS5fFFbBd382DVMncVi4v6VRu7XEeUUiV/Q1I1A6Q1wTQ+YpWRSwDC/vAA
         u/Vw==
X-Forwarded-Encrypted: i=1; AL+hErEhBJt6m+hlZgzrFCCmrGZWVa0vn2I1QCl3JV7DdCfof7dVZXm4IBGIGb0gB21hoV6Y6c/+3Hu0m5iuWK9iEO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEppx24+cyDXvz83KXHhndmeNtfvplPS1Mo6NSWpEOtrRVMYPOs
	CcYPPnLms6J74NUZTCP9zs+6eeZyDg679bDqfMoh5OFWw2/JxpcZ5iWT0qx0NPWUn/VTkB9Eyxu
	DJUM3anX/q5fJq2HzZv6mfLh9AEH+CeAFQBN/3351QA==
X-Gm-Gg: AZFdTZfaFYDG3RiyR4ARsi/ewuKfkogu/LlEw5Gx9gAULfoqLR8ByOvLUCt7glI16Jh
	AV+yyM0OT9+0O8Go3VUTgYeeggxJ9KlfKy3OJF90n482z3ez4Ao4QQ0H8wZkkx+8aKawpjZ/dnl
	qxrKK0tUGppU1tGjnpgx9B3mra421ljvf+FBI8GpqFG08SDyF9byk+U+PLsx9NjjXBMw/7Z9dS/
	vZdSehEOd+kbNQ2FwlAteA5ZaBm8rT+Pds7wKcbfSnHe7Q05MCq+mvDWxjmkwuokbEr8GXnZlvu
	zLjxuvZbUT37lQH/rPvjsr5iFItbjsiS102B9zEpQixohnzWddDL/rOguwBDl4Pd0fe/SuMW4+F
	bCFPK9cj5cXF3mE+fBjWh50e76rSNV9Ftqg1lwZ3YFGMW/SkAcqe86w1nQKXiSlOQUgbcKKO8FD
	m4esZ1yRw3N3Ally+Edu26S7urcZZi/2A/iedVjuxe6xwz5p+M
X-Received: by 2002:a05:690e:408b:b0:67d:d80e:bde with SMTP id
 956f58d0204a3-68064381dfbmr653323d50.8.1797087520302; Sat, 12 Dec 2026
 06:58:40 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212070317.13257-1-daspreetam4@gmail.com> <CAHp75VdWfLHBrPiDihk=gwuOcQZ1TgPdbaXzooaWgbPdM41f+g@mail.gmail.com>
In-Reply-To: <CAHp75VdWfLHBrPiDihk=gwuOcQZ1TgPdbaXzooaWgbPdM41f+g@mail.gmail.com>
From: Preetam Sundar Das <daspreetam4@gmail.com>
Date: Sat, 12 Dec 2026 20:28:26 +0530
X-Gm-Features: Aa3M54qG_1ZmbLAgCIu_5HlOcLg6kR_xPauTA0G2LrkuZe5RTEs4BCd26i0GYf8
Message-ID: <CAJK7woOqDM76ZoMeQ=8TGL4h0sUQOmhwS7yEcfBPMnXEaSRrTg@mail.gmail.com>
Subject: Re: [PATCH] lib: add KUnit tests for string_escape_mem() buffer boundaries
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The description sounds a bit generic because it was written to just
summarize the testcases. I will make sure to write more descriptive
messages from now on.
Regarding the other suggestions I will check and get back with the changes.

Thanks for the response.

On Sat, Dec 12, 2026 at 3:54=E2=80=AFPM Andy Shevchenko
<andy.shevchenko@gmail.com> wrote:
>
> On Sat, Dec 12, 2026 at 9:04=E2=80=AFAM Preetam Sundar Das
> <daspreetam4@gmail.com> wrote:
> >
> > This patch adds KUnit tests for the string_escape_mem()
> > function present in lib/tests/string_helpers_kunit.c
> >
> > Test case 1:tests passthrough characters
> > Test case 2:tests space escaping
> > Test case 3:tests multi-character output with truncation
> > Test case 4:tests special-character escaping
> > Test case 5:tests null-byte escaping
> > Test case 6:tests octal escaping
> > Test case 7:tests hexadecimal escaping
>
> AI generated?
>
> ...
>
> > +static void test_escape_mem_buffer_boundaries(struct kunit *test)
> > +{
> > +       static const struct {
> > +               const char *src;
> > +               size_t isz;
> > +               unsigned int flags;
> > +               const char *expected;
> > +               int expected_len;
> > +       } test_cases[] =3D {
>
> Try to integrate this kind of check to the existing routines.
>
> --
> With Best Regards,
> Andy Shevchenko
