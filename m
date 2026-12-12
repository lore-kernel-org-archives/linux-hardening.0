Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797071518;
	b=qoCrYk2k0ftRc4L2XnIkuZL282rcMSaYAM63ehSemBaBqet+q1KUCr7Ypg/uaC77A9R1
	 7nc0gbZjK4/LzVsWj/EAn1Z7LQf1HQBeNEFqCvZUBbRD3mLFm7UXmF88JHKF7ayDbfDM1
	 dEp6iEnM207xpDaq2blGXLtQJowNeHtzOEboj5nkpmZR8GERXtfeuoCqLuimaWiqhWe3J
	 tdM27FeDuLUTxZx0fTQshkFe9ihP0DYa14D/xaZctStyTeDB9R1E3PmIw3mDTjn/RE+BQ
	 n1PLtqBIA3sWVMSGgYwzL9lONCVJlFKv0lN3QVPAcB/+uV53XyUqoUwsatKHdq8Wkhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XUstN0iANe4Gd+z5h7S02ktTuTOzdSUmBGm14wKGgMI=;
	b=Lwf+/PRKh69Mlg4askLCKCqBWbLQCWn3LWTAnKt/i9G6hA0FzCCX3NebCrzczYluxZHQ
	 4ZoXwtogvMwGjbb+Qgg3QnfK3eUU01uzLr2gcV/Lr9sU9GulMACdHBJZRhSxSW0weqVmF
	 L+DMul7ym8rajyEMHtCP7ozvGxYbClkpViN+IxoIyyorq9maFFvVJ+QforBe//JRmVDjH
	 HeYdxxU8amjCPD7VcBfP3RDZHFBOa7hX7ac+PGrcQfXKeMRUxC5eP9/c8J9sY8t5g6Zn9
	 ck+LnKHvQWQ3w4oMcfJaAGsR0sjZwLB3Rx2h1PLD2d5GWTqmbNyKqGne3qAZ2ajdR3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ec01ydya;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29114606A31A
	for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 10:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29114606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ec01ydya
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67990a45e02so1543137d50.3
        for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 02:31:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797071517; cv=none;
        d=google.com; s=arc-20260327;
        b=lmk1Y+TKvdLCCQMOKJciwoRae4GbaC26cbSG6/YMOkKtIVpM1gFQ1R3rNlpWcVhWr/
         +a4jSwSDmU5ILgD/LSf+NivrGleDsYzjofNabXQc+PfFYrmffQQ3h7gSNCXGxjyJLQsx
         d5dLt/lsLWcyD0jTAo2dU7zluzYNb49MH60M7laUAkvMZSEehg10R58DUC3X1LeNQ/KN
         I2kCsIzTDtaXHAlYBh0lXn0aoncgZXbK67zHj2j263cwgO6mWvQrKZIB04fjJPBNUSO7
         h/EJfYk1Xmo+pqBulOv/m/nouHi0DTIJgG8dyimqjs5/K/MHHyXHoo65iBJKdZWGrkxk
         IpOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XUstN0iANe4Gd+z5h7S02ktTuTOzdSUmBGm14wKGgMI=;
        fh=0UGaDqO0grFHG3h+iHpJYbchxdgH3kwYQjdQU6Rjb3U=;
        b=XC6RvK+045s+97vSo9DfNKhvnwLdg/2J8yh/lVtwsS54GUlWjf2PrWK7nHvC9zxNf2
         DuzcsTJVISF0+lFeC69NS9KTbr3njAnONQVYBzKuV2dDw22k8kBK/JzFAzf2jS5pg9PX
         E6JNrHCz7ks9IIAMTondvD290EBNSKJqQWarDRNn9EiNl+fnqtr3bk3dkJMew7tXXGGb
         hWEN1xZzXlAOWt0d4TnTkb6eZiUgdkOhP51OxVLSiF8zxoLZgkk5Kr3z2CRmjExPbp8p
         sjIuvPSqBYrJOwM8qK6tQfWaSbbWnxGVp2IYMpOuXz61fVPu4Igy1cOStyRK1PkaYJvZ
         gXTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797071517; x=1797676317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XUstN0iANe4Gd+z5h7S02ktTuTOzdSUmBGm14wKGgMI=;
        b=ec01ydyapU7/Z41fumzAVMmE93YiHEAejBl8nWYTDbdP+0MmJVrV7rxYXMnRmMFZd3
         Sney2Q00WUgMJR79grxgvVXpXYF7Vub1RNbkf0NAL5H9QUVaTF+2sI0OlSxFjQ08A0j+
         gS6MOXTO6kOShtGY5PD7O4LPHegSdYfwronsQdtGaNwSZwFnmVQu6tiWvGPMRXBjxx5W
         gfBHv0j9wrED6FDS9sgo9aa+LeVfcmcXPxzmUxYTR5MUjoPi3lcwh0dG6Z8XTxUindNp
         YzhpZl4R4+MpE98mpU/4c6EBAOQViWW+en/SSbuBc9cQGq517JWUOuHmkkH7OkP7LjQR
         0CdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071517; x=1797676317;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XUstN0iANe4Gd+z5h7S02ktTuTOzdSUmBGm14wKGgMI=;
        b=L/t+WWSB70zZszoo1OgMauIAe2TAYvNSD4QBOu79gy/g0crkHcnbDICCd1wldw2+Np
         lOsUqsAhcFpokdmry0HL0H0APva+IQ4gNFy/EmnpMAIpQm0eSX1PIfcH1OF3Vlmch7it
         quBVB22xtLB+mwhNeTbWx6zEDjG7JEpHOCy9rcYO3b6WYFTlRsHaMjEXcjI2jJBqux/G
         HQxdO+ql5PxunG3zfQOYzfHUpaU7/ZHngNOHxzE1eEO25bKdf8zx60/Zjo+mDen4IlrS
         OZeeEMZ3n+BI8QmjR3cwJ2YahtAe/o4GgSrduU2m2TK1tckVC3QpN8tbyaCxOJrNzeS4
         11Pw==
X-Forwarded-Encrypted: i=1; AL+hErFIkfNSMFgNyG0AtjP60N9eZXfhKd4w/xABRJXOGjJS2G+LH5/M3uczfpTgHF5j4Pppg7DuPrxjTtkG/DKcE3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb9wxdmgbPRB1S213Akvw0uFINOg1s/wOinzFM0UmoDnTm5JaW
	UTwg2pAsufTFMumRmB1UrZG/2fDz36AvgvPb1WD4PmQv7/1u4K4GmzZPkrGdZSTSefT2WgZYTMf
	FU+DZZisw5+cZvFZdysk3ZD8bA/DHNrM=
X-Gm-Gg: AZFdTZfM3luWK7OimVIy6jvJ78YuPsIK34QPJ1p0MpGK47S1g0nVGYHKIOYrTUny0NM
	2/W0oxPzGkJCNfNm3EXUJnom5sCXhf/C3Den9K5o/tbF+jqJxlKhLMvF7r5VpCScW0hHeCf48cm
	gRI1FgA+x3yy2iKRYPjIpOr8mo+8nRrFitCCgtb450GV8qWAygcXCCOy04hRak+JY4fHzH5kjzi
	yuS9qkoB8Yhlnk4YTYm44gUT3u32L7V2eKBNZCLDoKsAWjVFxhkp15Jx6LPwlqW3T6cVEPT2x5o
	4EZu+5DNNqhH2VjKC2NoItNXt9VoajwEJ+YfpjCb5ZlUNN/d0O7wbcj8hu+m4k17JPukaf25LV2
	HUhBFfu6mzJyIGT09iEWJC5dQriCVm9u0lKtvU3gGy4/q5XoXVUxig5JyYmRGlfYBog+6QkUQ16
	FLeoKPU1fIaq6GihUiJ5Lfgyru2PUVpqR/E5VAuW29lKPPW5NW2+o+TJtxlnG2C4DXib7UFqYAt
	HItvNqfBxd8rpSg595MKR6MgDjFryqPSPeL/K4QdvoXvuDu2prSv/JG4im/uK8=
X-Received: by 2002:a05:690e:134d:b0:67b:ffed:e1c9 with SMTP id
 956f58d0204a3-68064487328mr423867d50.37.1797071517261; Sat, 12 Dec 2026
 02:31:57 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212100232.11057-1-daspreetam4@gmail.com>
In-Reply-To: <20261212100232.11057-1-daspreetam4@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Sat, 12 Dec 2026 12:31:21 +0200
X-Gm-Features: Aa3M54oqFsuG6yyAnManHpbaVtHKaOtW1AYL8rtPobgk9KyTW7FXBhVVV9d1fs4
Message-ID: <CAHp75VcwBGmUH4LrATn5+p8_8PzRcbQD+nao1S-M0_fieb6AVg@mail.gmail.com>
Subject: Re: [PATCH v3] lib: add KUnit tests for parse_int_array()
To: Preetam Sundar Das <daspreetam4@gmail.com>
Cc: kees@kernel.org, andy@kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 12:02=E2=80=AFPM Preetam Sundar Das
<daspreetam4@gmail.com> wrote:
>
> Add table-driven KUnit coverage for parse_int_array()
> in lib/tests/string_helpers_kunit.c.
>
> Test comma-separated integer lists, range expressions,
> empty input, and invalid input.

...

> Changes in v3:
> - Make the test case table static const.
> - Use size_t for the test case iteration.
> - Move test_parse_int_array() registration after test_get_size().

Slow down, please! You send a mess of three similar emails, nobody
will understand what's going on.

...

So, parse_int_array() is a little wrapper on top of get_options()
which already has a lot of tests. Anything is missing there?

...

> +               {
> +                       .in =3D "",
> +                       .inlen =3D 0,
> +                       .out_ret =3D -ENOENT,
> +               },

This might be okay to test the error code from the wrapper. But other
than that the only useful case to test is the range that spans over
the entire INT space from 0 till INT_MAX. This should likely oops the
kernel as we have nints + 1. which will be UB?


--=20
With Best Regards,
Andy Shevchenko
