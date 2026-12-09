Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838911;
	b=A926SQowk6P9CMAzQcEvPeqDLg3G/Rv25fyAtCKE9y5q1//n2OHpoI0wJy4h8088Cel4
	 zSDDU5qMj1HOM9Q3ow203sYCyRNPN8bt0U7C5P0tpgRhJYEJCekDoAhS3CdYquYZtL2Jo
	 lIbYmdDQ5Nj/V25ftxBUzCT0rGFpTATxVLgGEFxIfoTAXXKp0ErJJqQvd1Vj4bSyTrM7C
	 EVfh1KPcuGH4EpyVckt2IuDbTZNVQymRi35JDTjV7So2cc/3kzr/RG9nKD/Bv17p2IRA5
	 N9kkYC9SKydK9R2h7DmX63Xgnipytgaco2QPceOpM54DQgfYcTDJCk0CQWREssOVPFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
	b=VLyRBXQHnerq0N1HmidpHE5ny2BGeIHEDFhMRL07wOmWy0fo7OvVcAHbMTBFUHFI6wDm
	 BdkmQxmWV1KLSHpULu9u5awJNBYZOD4Xfk5m788liodGHia93aNM2geTQR7fc9YL5jmsj
	 qmM3OETNw19AAd4tW/enKQM0kGy6bV7R+ORtdOpMn2cyZEGrjm4ilnEdjN4Fg5ez+lba/
	 d3TJwqRxzC+rjkpK8WBTs4nckDgkHRLFr10pU/3dRr7tm/95++3pwpOLA5hY436Li3iDY
	 pnGA33ZLL+6ps8wK5PN/oLYOHfCaqVT0vMbb1adjNlwqBhXLdTLZcPBmr2D1KP69+Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gZ+Ku2yr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91420606A32A
	for <linux-hardening@vger.kernel.org>; Wed,  9 Dec 2026 17:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91420606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gZ+Ku2yr
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so902739f8f.0
        for <linux-hardening@vger.kernel.org>; Wed, 09 Dec 2026 09:55:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838910; cv=none;
        d=google.com; s=arc-20260327;
        b=WkKTPqNiMaH+NoDJizHlEBkKUbsECo+Pc4Zc6PqGa8qqPxUK5XtTH9y6GF1udKErd0
         jV5kSHj63ZBJmIt2/ftg5j9CE0pdWP/1I8E4t1p8zD+cU9RxaQs4NWRmcCRoiJq4XiEd
         R1EeMif8Tp4ystPbXCbKO0InCn+EMTmaNIhlWrWo6orqLWYn7qZUZxbQYW9m0IRLDiRS
         CWFS6B2h68u6so4EhTHyLCapgiZLbGBR75VNFmXKPZ6nqn6F1JpY0qnYWuNRl/XLNcyx
         1NdFDyGe8uUUbQNDUys+uZ7EG72YT8uWn1JqJnTrNmexrGzUOJFjjDN6ofD0yzS5TT2f
         h+ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        fh=qTNKSk9VVhp4jMQzhJ3cFKkBCVaiFUYsTwnsBeeCFl4=;
        b=GN0DZXeFwWL80uD3NxDLtOIN6a5ojxX/puntxDAzwID+AvjvZkaQ2c4nsh4uzFMw4B
         tkK3Yz19ggBIoXwMPBeXdF4iKuNTvW/e2sk1gL6f/r+JnXP82Ji/r1b5h9XL+Fq28RH3
         rT9eQK8x4THRCnpfzqIGGmlE+uu0ljl0Fp003q5fKrLDB7+WMBvNW+L+vLxmzKnxfYWZ
         KojhIuPH6tA5EXRwSD7vrznmnOMOvTp288HWI/p76rKPefXoD1YadnSApuRsUsIYH9ra
         bM5dIXwLQa5i1GEHrPGQ7KCxvKlLs9VCTDP18McjKW+YHPtSlFLqO/XCuNJECUeiLVqI
         BKrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838910; x=1797443710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        b=gZ+Ku2yrvazLuO41DIcXFyQ2aQeA1DaMhyEedZrdfHBMFb59a9ybjCLkzCWzGtj2KU
         tp+QT0pJsHbTOJ0I12gjXMJ1RDuwkrBvzqJ6aGj4TWu0v76b5ezr8LasxtgDsQE3TtNQ
         X9HdcfgTf6zZPUknkiES6Spu4e/n/rcqbywzUwsRxAY4LpVihCXEWMfGF+TvI7p5L+P/
         J1y86XPeAoTSXw0HL1oCwqE3Z0RkUD3l0stmDZdED9+QUkKm1vpiRVrK6GLTrXDycEOh
         kOuB1RUApm1InDlBggWUyqW67TpMg4vEUKMGb64wpk5ZZlbTzpghXlbfZjMx+V2QTvxI
         2wUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838910; x=1797443710;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        b=eORWIz6PWiL1k6P2dV1cNYjE8UqoNd9CcK1/nPJREzylOEKs19kc7sANO1a+PcW4S6
         rPMrR5su72sUBrCjbxtRXB8MhdhQjzjPRW94vv8W7EmaGnMMah9v+wGlwQ5NDMKlWmHk
         dhnjTQV7ffC5geoDynitdumT9pFZk6YHEzSmFaWcrQII7rmTApZWWoUdm5JpTudGOHE1
         /9mUDdOixNTC/sjQx54lF8GUE9bS5YlGRwOkogiddDAQbFCyY48wY5hKg4wNjWzQ7/9P
         z4l7mak480Fr+3ACXrIA7Yadqlv/L6oc+XLRPm2xEz5FLVjAF6i7e25TVgfbDDD39u+5
         WjKA==
X-Forwarded-Encrypted: i=1; AL+hErHJOMHeV0DziN2/mt/VPi0gGLQcgkBQbdHD8T3ucL8If6yz7MvkAXlZOSAuMPNKEKsy8mE/hORqx8xFXWv9qxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPIB1oVvYJoLGlNW4rFvsK/Ji6QtGfjKKzXtdJguj1k25ilO3N
	5PkZMLbLAe4P86FC7TODX3Bn7ftK4UhiF/qzQH5jyjP/EOmd9r99N0+I9MP58IBbFJZJWVa/DWi
	5N4JgbE9ti3fBI+L75J4YagK/PDQL+nyxVPXanFvs
X-Gm-Gg: AZFdTZeZzR0vYiaHhOmeVmGaLMg7GIu1Uc7u0Ohl6pL/P+b61E2e3Er4m9oMgl+OIRm
	ZvxkFH6SFDP/p9r876tWBQvKXRn0jQTStsh+pymHkyuffHq3maedh5oIcluHbfWa6Xji033hYqu
	p7zOQRXMN/4IDZRdJWMSr5A4ShHJntA0AxM+Ej3jBfb3J73lB5oavvn1A0HtS2EmEmTz6iN740k
	EzoJZ7hgKHsvcigXyatQ2+GxIj7FpUs34WnNihfu4u8uPnbBWfEUPLKTE/k2mEN/mmzpbWOJrN1
	9gQWVwfkMG1NFoHQblLdhql6+bQ79BN9y1pcCBgBypCSRjMlqetP9VvonDfpIR0IsCk1TItVCFS
	sG3vsXvv7UIUyftjdsCQ6k7kgC+Xda576kTE2AdKxcJd/rIIDWvtVR4z+aQDjOoT6sQ4AkByexO
	bbznL1c6sEXv/sNRGcrV5BenyRyybHrYuLfFzI0oRgDQrDS3ylNkQ+8PuB1OHXLBItHuv2EbEnD
	I0T9hpT4azTklvM7mZSE+d35gGuOsR3KwIQx30EI7JVFDTgouaAMnbkusTeNg==
X-Received: by 2002:a5d:5958:0:b0:48c:4f6f:62e3 with SMTP id
 ffacd0b85a97d-4e04879880fmr4679264f8f.18.1796838909501; Wed, 09 Dec 2026
 09:55:09 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
In-Reply-To: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Wed, 9 Dec 2026 09:54:58 -0800
X-Gm-Features: Aa3M54o7liwidqvVlmLzTuyzQ9kqHXxlQFTdE3GvoBYtyVvGWXBJNXbXh7zKPl4
Message-ID: <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com>
Subject: Re: [PATCH] compiler_types: Disable __counted_by_ptr for bindgen
To: Janne Grunau <j@jannau.net>, Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:37=E2=80=AFAM Janne Grunau <j@jannau.net> wrote:
>
> rust-bindgen fails with "use of undeclared identifier" if the counter
> field is declared after the field annotated with "__counted_by_ptr". This
> became apparent after commit a1b818879100 ("iio: add __counted_by_ptr
> attribute to channels in struct iio_dev") added
> __counted_by_ptr(num_channels). The num_channels declaration follows
> channels and results in following error:
> ```
> include/linux/iio/iio.h:663:56: error: use of undeclared identifier 'num_=
channels'
> Unable to generate bindings: clang diagnosed error: include/linux/iio/iio=
.h:663:56:
>     error: use of undeclared identifier 'num_channels'
> ```
>
> This is not the only occurrence of __counted_by_ptr annotations followed
> by the counter field declaration in include/linux/. Work around this by
> expanding __counted_by_ptr only when __BINDGEN__ is not defined. Bindgen
> does not seem to make use the attribute.
>
> Reported as bindgen issue in [1].
>
> Link: https://github.com/rust-lang/rust-bindgen/issues/3570 [1]
> Fixes: 150a04d817d8 ("compiler_types.h: Attributes: Add __counted_by_ptr =
macro")
> Cc: stable@vger.kernel.org
> Signed-off-by: Janne Grunau <j@jannau.net>
> ---
> This seems to be the least obtrusive workaround for the bindgen issue.
> If __counted_by_ptr had a #ifndef guard it would be possible to override
> it without source code modifications with `-D'__counted_by_ptr(x)=3D'` in
> bindgen's CFLAGS.
>
> This currently not a problem since the problematic pattern is not used
> in any of the headers bindings are generated for. There are downstream
> drivers which use bindings from linux/iio/iio.h and there have been iio
> related changes submitted to rust-for-linux recently.
> ---
>  include/linux/compiler_types.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/linux/compiler_types.h b/include/linux/compiler_type=
s.h
> index c5921f139007..99c1c24e03b2 100644
> --- a/include/linux/compiler_types.h
> +++ b/include/linux/compiler_types.h
> @@ -388,7 +388,7 @@ struct ftrace_likely_data {
>   *   gcc: https://gcc.gnu.org/pipermail/gcc-patches/2025-April/681727.ht=
ml
>   * clang: https://clang.llvm.org/docs/AttributeReference.html#counted-by=
-counted-by-or-null-sized-by-sized-by-or-null
>   */
> -#ifdef CONFIG_CC_HAS_COUNTED_BY_PTR
> +#if defined(CONFIG_CC_HAS_COUNTED_BY_PTR) && !defined(__BINDGEN__)

Why aren't these guarded by a __has_attribute guard?  (Guessing the
kconfig check guards buggy initial implementations?)

>  #define __counted_by_ptr(member)       __attribute__((__counted_by__(mem=
ber)))
>  #else
>  #define __counted_by_ptr(member)
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261209-bindgen__counted_by_ptr_fix-12d0a13be21d
>
> Best regards,
> --
> Janne Grunau <j@jannau.net>
>


--=20
Thanks,
~Nick Desaulniers
