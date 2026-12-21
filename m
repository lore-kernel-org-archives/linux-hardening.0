Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797849301;
	b=tr6SciBoxoQQb2nNpnPS9PztoTiuqkNjtkpBA04EAMsB2P/WbNJlBuwCgb8DMeWE7Clg
	 4kNkGKa7mr39Hg+HwG6PEJbfWrSIYIPUvWzdR+DyA4w8qxY5xebaM/JrIYj1Xa8iG2AUe
	 ws3SK0fG6TJKfXaHYeowcNm5dNWLHCHpo3jE2J8E/9BWB8dYlq/ifjHo0ntlBLzGE68oP
	 Zsg0Wcn1Jq7kEsPF2hwzMgJvLcrFnobDdJCzrBf2dL9PFfberjH7n3hdYP0rtkp6AQZrW
	 8KY3NMlk3ipRjW8tGSXNfkoBPX+aFbRihHcKJuhGLeb/IPlVGO65aoc3mAQiTZUElag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CsYpMFhJESSiTYN5qM9mwkee4JmXmF8xCGeDFvOqxo4=;
	b=F7j/vIaWRLBUiIY3rof8evN4DKimB6oZaA4iwdAeTbfAF3t2mn+PuwCZjTJU4HRafCRx
	 BHn++wKK47Oorw3yN7/HgNxJBYQoVnWEeGOoVcokj12V6wzC/RLmSiYtZkFZQ93S2DpJH
	 32AHAdK4T6lODp+yICJXWCwhUJ1C3WahplSg7uVYUJDq6fp/wKLH6VMTBY553q17XjR8c
	 KtvLrIf8Aeq4W/FF1Gi8UrOqYgYFjA2B7ahNKC9AvxCBmGPor7qUe9kXHA/RJMKC78f8F
	 K2SUsaRZKksEUVpSuPFgo8zA9ZPna5raxAxjKvqWBkDGLI2VtgrGzSCYL2NPftDx0KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVXkQ73q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADC8606A31A
	for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 10:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ADC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVXkQ73q
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db763cec7so3282432d50.1
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 02:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797849300; cv=none;
        d=google.com; s=arc-20260327;
        b=N/bp2Q6vBPrgvfkF7Nr2nDjFAQhnDP+4Q4dsjM0slJs6d5wyM++sK0icaaBRFqyu+M
         MU7VC2AgsrtnTI1jWqorjeRJbV941WO7aMxFrSS0DbOI1m3JwHDb+vUyvSQC7s7UlD4M
         Vk9RhGYenAuZHwmkj66QWFCrVkHnsH3ltbB7gzkkzQRJoAEAcRnGjFSI9EFDyEQBBVg1
         U2mqUwH3M+v+2rb0g7r9dCsvO2hYgGt4E4t8AtT1DA+DfL2VQDyUFJ/5DjzuX6yJro+U
         4MQ8O26c6oR7dz0njTsuZu8szXfNv0dB5LCKW7xKrjXJVwm97cyn/tj4aSkIu2MhJDLq
         AMLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CsYpMFhJESSiTYN5qM9mwkee4JmXmF8xCGeDFvOqxo4=;
        fh=M786wNBHC3Yhq2qHr/lXWwUVZ7gPtJwpnP5WgatMKVI=;
        b=Dh7uJZczTrv2thw52E1j/bHeCQDaeFgOtNf/lGpW2w51fkVox7OO7BU8pdviYdU2+H
         FbV8sdrOb28cUZRiiyuKpwr9Gh/NFsBiex1xz94N6KMOU89APaQlZKe9BFPlrggiLXLo
         b+Q5UtHgkSnMGApy5iy1Cr7HYngyACgATapB/62Yvgl4tZt1FwB/SLL0RAxavCUND86o
         9rLQDIQ+yVkc71VfZBVfAuw2t3ooLSIlCmybx6OJyi+SHRTFqXRd3Fnf8L5SqMRnclk8
         hunODFE0qY8HeusFt+waXc0CSRlSKlmXOOjIkzVbpZ980ZnkcBJ4VIcPMlv0VaI80iEr
         7uGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797849300; x=1798454100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CsYpMFhJESSiTYN5qM9mwkee4JmXmF8xCGeDFvOqxo4=;
        b=kVXkQ73qQvlm0fk5ChBcDOsvbb1f1lCxLbXeEE+x8YQSByVA9si2jePIn+ANltCMP1
         z7NZzirAXcY/eZt+VrmdSvyi3A5d4IdFXbjV3GWgKaydsfUGxIeeX3Ua1C05gHg2LP9i
         XB20DRB3oj/JaLZVwIxh/M1nBQkNuWSKmmy6W21BiFoVlqlyo6wTMTdZ/aLWoBnQzoAp
         c/wX3oz7TFXHjaHgLvXGj0pQUbgzT/t17jdD6uGBnJ5qNyK8JdT6rh+SYmei0QuhUHY0
         GkYo8YPnUEYRQDDmlFxTiN61ZQxxSqKjoHtHtJsGF+8xULV9tk8p2E7CDiE3UesAUIuH
         tU0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849300; x=1798454100;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CsYpMFhJESSiTYN5qM9mwkee4JmXmF8xCGeDFvOqxo4=;
        b=SHCvJlyC1rTQDu6d/hMLCeW69IxAGUTBUSSCVs4Q3rZOQiUZGy1blEAFdfv3OGzBw/
         3zAv9Idd2eBsXiCbSUL9KURUVsnZpGzjyDAAxCMw4MNF6UVeXvI5fbrXZE1GYlrjG0S5
         k/+9ZiZYaRDBP3MSsrZN0CwYh14kpcIzuD5dE8aadwZg4KGEb1qqB24xUDJJ1xvvXiDz
         k0mU+AO9CDepfpEiUeHIzqzzWxrAXjY6O5h18h1j0j8/oYIcQ3A4x131Mx4w7NE+CoYq
         Do6yPeXHgc88FhuXfn/YDjC2+szq/jL7GveOuInBnAsINCu1rn7xSiC8AtG1DN8+64fI
         eUJQ==
X-Gm-Message-State: AB4q+uFGkU2GvsEZE+jIJDSkDPlpfE3ANy2+W8C6rtqq47kP+a8r+Rrd
	pDOg9Pc0LftrtlkWX25O32+sRBymvTsHkXkryCzwwBgCRXhoss6qXWDHw4gx/9WRhR7YSsiJGjy
	T+M3wAxdyATt/KsZmA0MwwqRc0y5LxEM=
X-Gm-Gg: AZFdTZcAlSLVVoLxsZ0A1mNqnb0t0BfJQ15dtiBNbLZST+c9T+/CJZBIPM/iSHLFzTR
	+CUXbP0tInheN3mF0F1aZlnL3+x6G81vhZChnBxC5FGBsK/NWGpgys1oMNVZzJJoz+SFIRHRyIi
	sng0UJsCJwMJ1XCnsHqCkZdgAttdHGla94oYXzVLvQex8lyjPkTK3CRKBzYx06bBSwyt8eF3ZGl
	Zn/72SFj1XBJuANm3yFABes93C3jdKMEoo6opKZzskhVyOMiNNjNiZraoMBmLBguLzOAZ5/Q5mI
	w90m/Kf0ZfFwgyJZRqkQPFr0blxzy6aXMXTEcRzUoKDhFQk0voufKSYonPKPMrsmzoNJk5r0y5E
	wSoYp6pSBObopa/uVoHlRTeU/Ky/ZaDBWubfXnFTQ2ahnPEBaHM0N5Ip577qAVRwZCzUddfxqjG
	QCQgHqhIRybri9y/kr/Ja03XJrYH3ujc6fF1yA33GmWEF6cCv2uGYDDhf7voUY/4yfClvCP2DnI
	4Rb2jYIZbsu3KulVKzSLdyMjv6N+wWsCSskRAKyxepl8dNhm4XEJTgV3Pu0CB2R9BaOsU0cNdQ0
	rYphmnDTHpi1Nsf7kmyas/mnP194
X-Received: by 2002:a05:690e:450b:20b0:67d:d7ee:e253 with SMTP id
 956f58d0204a3-681d9f2eed7mr1152038d50.115.1797849300183; Mon, 21 Dec 2026
 02:35:00 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797803692.git.alx@kernel.org> <8fe8d29579d30ef8b89cf0be786d7f49caebd043.1797803692.git.alx@kernel.org>
In-Reply-To: <8fe8d29579d30ef8b89cf0be786d7f49caebd043.1797803692.git.alx@kernel.org>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 21 Dec 2026 12:34:23 +0200
X-Gm-Features: Aa3M54pdQo2WjuY35VdwunIUUz_ENYR8Oc2sZqdqyFXtn4xJfDzrLJd4pfNM6u8
Message-ID: <CAHp75VfZV1ex6bJtnp=1303ODS8hGThwAQzvU5KE+rzL4fm-Jw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] args: Add DEFARG() to implement macro default arguments
To: Alejandro Colomar <alx@kernel.org>
Cc: linux-hardening@vger.kernel.org, Andy Shevchenko <andy@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:03=E2=80=AFAM Alejandro Colomar <alx@kernel.org>=
 wrote:
>
> This could be implemented in a simpler way with __VA_OPT__() --it avoids
> COUNT_ARGS(), CONCATENATE(), and PP_ARG_2()--:
>
>         // DEFARG - default argument
>         #define DEFARG(def, arg)    DEFARG_(def, arg)
>         #define __DEFARG(def, ...)  ARG_1(__VA_ARGS__ __VA_OPT__(,) def)
>
>         // PP_ARG_1 - first argument
>         #define PP_ARG_1(...)       __PP_ARG_1(__VA_ARGS__)
>         #define __PP_ARG_1(a, ...)  a
>
> However, sparse(1) doesn't support __VA_OPT__() yet.

The commit message misses "why?". What do we gain with this exercise?

...

> +/* PP_ARG_1 - first argument */
> +#define PP_ARG_1(...)          __PP_ARG_1(__VA_ARGS__)
> +#define __PP_ARG_1(a, ...)     a
> +
> +/* PP_ARG_2 - second argument */
> +#define PP_ARG_2(...)          __PP_ARG_2(__VA_ARGS__)
> +#define __PP_ARG_2(a, b, ...)  b
> +
> +/* DEFARG - default argument */
> +#define DEFARG(def, arg)    CONCATENATE(PP_ARG_, __DEFARG_SELECT(arg))(d=
ef, arg)
> +#define __DEFARG_SELECT(x)  CONCATENATE(__DEFARG_SELECT_, COUNT_ARGS(x))
> +#define __DEFARG_SELECT_0   1
> +#define __DEFARG_SELECT_1   2

No way. It's a non-scalable solution. Too much code to just make
*some* of the APIs be happy. Note, we have some calls that want up to
15 arguments (or close to that number). This only changes something to
the functions up to 3 arguments. I think __VA_OPT__ is not such a bad
approach, just make sparse work with it.

--
With Best Regards,
Andy Shevchenko
