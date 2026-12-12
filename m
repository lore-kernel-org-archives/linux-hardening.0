Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087705;
	b=R+gC+CsF5E0W9N2ciFJAM004vqdktZrYfPdqeq35zTCacNpH+MFknkJ7jt1OMDPnBVUK
	 zPnNLa9IdtZqUKrExeqbvh/Az5C6MDs1m4d2NraOvVdeeOQs++v4Rn2myzyotViQwxYPK
	 tpWTdjQ0gKWEUQS9OirN0NqIMV7TTIY47QsOJ1vCmisH9XyVddXVw82SgX+ddYoe/1a4M
	 53WGOwdCgtO/xx/TBQniS7UecVjDefKDCE/pwZ5rC15EnTlboa1uHjwDmAanIG8qdxSUA
	 9pQZ0PCmbQSPH437RgvpUtvnG8qrg4GLAzHJkt4NhVoBj+Ihs5e4T7T9YmTs4kk2X8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qWzZBmAupx2PzaUfuvoExWFh8gpQST775PQC+lPTA3I=;
	b=rhKrqIwmTFYJv9Iyz0TMeHMjZv0XECiy01uwGaucVJNng9Ev+bC2RRqwSrMWR65x9Fxs
	 IRUm+mGGI/ajwNddjAHFIgjb2CT6CB+jlB6/IW3EjcKEdzPDmBW2treH9cZauEcvnyNxE
	 Dl0qyPmjzMhwbrNJXr51jbA1EFiTVKIHrwLRP/DNqAWvD0NSgNNfQTAjeBHv6L8V4iMeh
	 +eDgjpzlt1ZNnEIDfvtPazP1trwVWRNjd/l7xP9J3C/YgapMh1/xoIhH/GhzdFfnLBJdi
	 98YzEvulOtUqbdhQksD7oJhvUkcE50bA20hSJQaKeL0YL3en+OCkRk8C/CV7jxhavlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebrhi1sj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88767606A31A
	for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 15:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88767606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebrhi1sj
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67bee1f693bso1054378d50.1
        for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 07:01:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797087704; cv=none;
        d=google.com; s=arc-20260327;
        b=ZH09sTJpd1arjZc2wUg0eK8P9oLkM4S//ilD/8SA711GwEQbvq9hxm8caJgtQJH9AU
         iANramk4Wa0LyYlm1IlK4Eem+D6ef66wl1QRhuvvrTOufdArCD4p/vgR0ymdTrAIGSto
         b26+utoIXbp56Z5PweeC6dnfGF95hPGAjNgVe4OdBsSXUtpMO8az+hcdWs/cpTCKSVin
         UYbo4jt2gEUVxNlaJ0Vzh7qclc7YuOR6vyFu82gsaKOkmsml2jPYZM5jTLa/8dxW8QtI
         y9ZLAbZ2M4DbbBYZ1tFK8Sx4goektX/frrhAH+DHaWIsX+ohVBhrVKSA6FpAF5z44oVX
         tFZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qWzZBmAupx2PzaUfuvoExWFh8gpQST775PQC+lPTA3I=;
        fh=GkzRvQbQGao/eYQLibc0Br/lvudWW26kznp+KfEd0hw=;
        b=rpJTkx0WdwRClH2KAY1HLu0JDpeq4k798AAAp5q2xh176SD8E7QYrxwMH/7ExH5CI0
         9yyRtOabnWPLqRNY3MWtgJl7FjJpYF+lnaLukLcdEUlLOgtzvec6HRZC8UXHm0nF0Dz9
         g4EyoNkJW03zDimCxWv/1+l5SXFG8uXQb+fiDcD3YZ9/QasJ7Xhk8dyGaph13PndbOpB
         59zice5/af8enivU6OeQ74CX/HVQ8InHbYAm+InMoaBqxeZjCLDemPzEAxwQDcQs6EBl
         g4ThtCdnKwNDDf0b/lUjDAOsc7M8mob2Qp/Ygl5phKTKPVqqAxP4zKW4EaMsVz86mxa4
         6g7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087704; x=1797692504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qWzZBmAupx2PzaUfuvoExWFh8gpQST775PQC+lPTA3I=;
        b=Ebrhi1sj3YtD8Ox5acJUryOIWG/1bi7nn9bcKIovoGjjVlm245c1tyb21MT5HfUMVI
         WsCxHCufIBezIK2y0a5jRENooUrcbOvuuFa107MLmUfXRACBwx58o6sFVQXvL0ZW2utC
         NJimhxsmncM8Uyd0pWxn4Sl8bQqBwTRoBQV3YwstZ/eNsIq0e48UvIw/H8eV7lSm4acT
         7caOEthw0n9jym3UiCdSZ/R1ns7+8/eOCsB+Qcoe7u7FEF329xiBBcaWF58WZcJeMI1H
         frHveDoG9c3OKGouwWb9bGOwUPD4KxGlMmoS2qhV2Ef9BqEnvOrAgPEl0G16tSwmKJ6j
         KVrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087704; x=1797692504;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qWzZBmAupx2PzaUfuvoExWFh8gpQST775PQC+lPTA3I=;
        b=lD95KhgJBVx8lb6mO7IhBh1fZfZcpAwfLoU2njS+yRZqKZrz+g62IbtdllyeVX+uON
         IiYrVyFob4ddiZUepA9UsJHNVyaDhJV1WqD1dRoIysXpATR2XIZAp5jpFVcrhl6yFHZH
         MOQMJfEiq3szQCqp3rloQ+qi/Cn49dOwItoZ2VxuNlc4QMqHzQFFYNY7bC52wxwpDubM
         acz236ATEjYvY+OtL8Mb3GOhJoAVXqSJZSCGl2izlN8ME2zGs8AYkQNfCOddymNYhQ2V
         vmduMZzcSKibRbqf6G5tlZ6vKp2P8klSqOG0JUBsq7xeEPJ69dneA43eGfCZbmlo+OoY
         Zq5w==
X-Forwarded-Encrypted: i=1; AL+hErExWU8Lu7cqNsrIgk+JCaOgDC1e0pp0mgoBkexaWZhIgjTjjYu6ggDwJ+JBNXxNqikIjFaYmythcizwkjHiO9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+fvzRmuaVrjLmjHzrl29HndSgIwo81Sv6BxBMVJawpRSEIcD+
	F7BzNCMEsdPhkqMwlwsrdeEMJB5QapxUIr9G9SYhKdd0PFcy0Cgw4I1Nhzn2s3deGfClwP1w5w1
	vXVdJCaCmg6Rue/7pnz73TXB4fSw+KNY=
X-Gm-Gg: AZFdTZet8VaKVI7uD1kwvBryOHdtkMzMtjr0jW7Ylwwz2+2Q98v3cMxBhVsBDgv9m3C
	sxnC4GHecZpmWrPD3KfHkC7dfL044W2nL4+gSKSEIzH+9eIXZ18Donhs5WjSWITgmul9zzvm1bt
	QZ1CnFUb0Q9RtLN83p/e/+MgRVsnnJMxN3ZXSctr5lkJ+SiUJ+W/EAOnNpPlgEx4AtlW+uYyO8x
	iGtVm1TqtEnMqRE1xLTaW4M5Ev78DqfXXD6T0jJ94q4W0lL9Egtfewt8o8RP+HTOubwyWLbvo15
	vqjiqlV+aSF3Kp2h1WymcAJdZsV2PewTyeHmruDijsxJGSuHOv++f2m+RHGTT44akPX19mJZOaI
	SRuHZRcHk+aim+lCQtcyaJFYbrIETfmUuWt+3o0oCiuzFVek1wrrqHo1D68bOh4JSg4SxyU5rPJ
	374krz03NoR2bjVOjXc1rEPr6eeMAXIFQMx8CMrz8gfFssLMos
X-Received: by 2002:a05:690e:190d:b0:67d:c05f:a36e with SMTP id
 956f58d0204a3-68064487215mr620407d50.17.1797087704476; Sat, 12 Dec 2026
 07:01:44 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212100232.11057-1-daspreetam4@gmail.com> <CAHp75VcwBGmUH4LrATn5+p8_8PzRcbQD+nao1S-M0_fieb6AVg@mail.gmail.com>
In-Reply-To: <CAHp75VcwBGmUH4LrATn5+p8_8PzRcbQD+nao1S-M0_fieb6AVg@mail.gmail.com>
From: Preetam Sundar Das <daspreetam4@gmail.com>
Date: Sat, 12 Dec 2026 20:31:32 +0530
X-Gm-Features: Aa3M54pvSyEP6rXSAzqtbgeEyNf0onZCfVnIiyd33iiVbeOa6YQSVFgbPKsgBWM
Message-ID: <CAJK7woNwsgt4XRSBamRLDHNpHpfLJux9EVnrNExHnBdHqajuyw@mail.gmail.com>
Subject: Re: [PATCH v3] lib: add KUnit tests for parse_int_array()
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: kees@kernel.org, andy@kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry for the chaos and confusion. I had an issue with my git
send-email configuration, which resulted in the same patch being sent
multiple times. I'll make sure to verify the configuration and check
the submissions carefully before sending patches in the future.

On Sat, Dec 12, 2026 at 4:01=E2=80=AFPM Andy Shevchenko
<andy.shevchenko@gmail.com> wrote:
>
> On Sat, Dec 12, 2026 at 12:02=E2=80=AFPM Preetam Sundar Das
> <daspreetam4@gmail.com> wrote:
> >
> > Add table-driven KUnit coverage for parse_int_array()
> > in lib/tests/string_helpers_kunit.c.
> >
> > Test comma-separated integer lists, range expressions,
> > empty input, and invalid input.
>
> ...
>
> > Changes in v3:
> > - Make the test case table static const.
> > - Use size_t for the test case iteration.
> > - Move test_parse_int_array() registration after test_get_size().
>
> Slow down, please! You send a mess of three similar emails, nobody
> will understand what's going on.
>
> ...
>
> So, parse_int_array() is a little wrapper on top of get_options()
> which already has a lot of tests. Anything is missing there?
>
> ...
>
> > +               {
> > +                       .in =3D "",
> > +                       .inlen =3D 0,
> > +                       .out_ret =3D -ENOENT,
> > +               },
>
> This might be okay to test the error code from the wrapper. But other
> than that the only useful case to test is the range that spans over
> the entire INT space from 0 till INT_MAX. This should likely oops the
> kernel as we have nints + 1. which will be UB?
>
>
> --
> With Best Regards,
> Andy Shevchenko
