Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529400;
	b=yk2iouu9CcAVfIVJCmDZdC5Y9O1BpRdKkfgqxUjjHuJItu8EBhyK+WOiFgjeLwV4S4WF
	 /6ZHuLMX8GnVufPD95TGGxbAJBeTIsXl8HJL50HcDv3LT3JIDw/c8w1uCqNxR8ggQ1Mlx
	 6rYpJQiv3bL5DKsb8sneq0lKXFFZzEfkwrVb96JCJQwZQW4QTU2Sq20lg03ZizSztlxMy
	 766k8gBH0kj5IZOUk11HAcTGlXOdoxzD5BDyozKVZl8jw7hGdyL6zP3Q2VcBlhO5EmhtJ
	 0H1HgBKd8k3bR7WqUgEhrEb6JA3eGs44gjmDgxp3qP9kDBiHnP52qErkZfgr7Ks1MMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
	b=A6NhwZhtNtAdsUNufQe6QV86GhJm5aI7sM6zSFrcHjm78iqx22fYcE/4/6808O0LhDoY
	 ATVEsLW2guBrJdrR4FXF2V49+3qjCc6TUb9NRj+YgsWBSJvjxEhJSG4Mc+E5Suc6fwwGK
	 B5NlsDpZBeTIsoedRnTDeA9/lT/c/3ciMXHtMAuQ35INt2oqPgIRqf4BKGlxqHVQANuY5
	 OzNwdzzKp7lMJxNavPpQvDd/kt7PC9euktMMUiE+TOtQDlARI4sZMF6W5bXlf+n7+Mg55
	 40qHUQjRowBz6Q50W7HbMhlIico7cGsno62c1zPkWPizXXC6nq5ZpTvuUVjn5m7mKBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="AoNWq/Ff";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94FA606A323
	for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 17:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D94FA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AoNWq/Ff
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so6404575e9.1
        for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 09:43:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529398; cv=none;
        d=google.com; s=arc-20260327;
        b=nbWH7IQ5Gv8mS6KpOR2gzK9Dxcz3FkFNoIuT8XEWaf+4+rbCeOO2mFIIUdtcBN458q
         ZVIHnsB3/Fw59HX45/LJfkqtvQijotS1pijbnbkSKdBWBRZ4Y1MxwKJw/GcWbuXJQh25
         zqPWxyCQ2yPkktXuJwrmg3Ixa0wrir5YarEf70j97hOHKP+GgaM0TKMQGK0TBs1zuJPp
         f/DO3QCccLGcJPyABa8jnQnoMnajqkU+IYcqrEPyJNWwIKA5+9YhkOEsp090v9mISQeV
         mHxqIy+n35nRxg57DpcQxYMB25T5CJ82uCJcp8WD3ch6Txov7Feo7yTucNbSKmttKe+L
         QZPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
        fh=2VtpmYGOSelbNo27rQrhYrEL/j4DZzeQEf8mZiA3Qp8=;
        b=cB4BhrhvfJWdUACcuyURyM7plzV2Vt08+XPMJpjcaU4d2x1B/lslG811DpOLUBW6J3
         WVEQNgAfjWr+Qym8gt1gd2cUoxwXXy02f+i/P3CsvlKNtl452jUM2DF/OGV9lQSX+Umk
         cpRypOPmC0v15QL4XFwBkp+H7Uk9I3VjA8gNYF+nEGmDdVf+4Fess/kNfcQtJ5RUXdrE
         ZtunW8ZE3nxJS98UUIeCXEg6qnFwYASncmDtCAcyDltwBrnS7BSp4nkLRTXHcYwA36Pr
         LMY9BMUN/IZB5f9eFGdkqxDqAXPlv8qzzNRYClYWFNPnsric+ys7Hk0JiB3/9T2UEMuA
         dcSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797529398; x=1798134198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
        b=AoNWq/FfvsyH8Z1E8dvEShddohiDY9PFoFGBHsFFLo4GH3lKcfi3o3UAzvsAhT22+0
         BBMqtNZE88nLI9MxSerqlW0t8dRPiiGRCANRDVx/J7rDsJs+4dDg91hzNY0VE8v9bJPg
         c/HVl4mQh//0TImN0u7URYU9magE0//Tw9pk9MJ+qcB5mzQStTMtaZn0elahBEMB1dWn
         Mq8wSzBQESA/0KsxiNh4GAnVi01W78AEayhsbAJ6q9reRoqlHOPAiZKvdvsCU8UokImx
         GLAvVmdQOw03JQWDCLzliKrqrVMHUz7dlp2K29+tFtvdIZgFCRuISThpG4+JG++nliNB
         v2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529398; x=1798134198;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RJrAPG8kMwldujzJEckNqf/YKrJl9VVK6j6SQ12C7E=;
        b=zw8jKQVD87r5H4iMh4bUmf7UjhvvbeuI2R30nJLykmJ1kGbJwIiVqcQIJDPIbX0x4V
         LOzlYsRAbyF5GrC2Gv2nlsiGB6yCpad6SXlI+yJAcRyss3vsXUpd7SCYCfaVnX3gsrRM
         /4JDx/yW439xs3EoitJ0x0zBHlTfhmsUPK1GwSvfkBWQ2lOt3DGSGSuJCEdkoaMP8baf
         8ceglKOD80Svg/0w1U+UejjSpqKSeam4r93xRGhdk0MKgtm5GxmskGZSj+/Zy7wlDWhb
         ClV3RRRNfmiFIBf7Cq7qjtGNmaG0mF2fY8pX8Q/cvbkp9Br0QfjKXJwe9Z2ZxZeDHbbp
         P9pA==
X-Forwarded-Encrypted: i=1; AL+hErGfXYlsKuBl/joeY59GEOzTGj8QDKDLL3qkJYmkT0dW/4CaVvzKK0uqFwD1BLRS9y4jM3odO398LQS/b63LEfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1tXzw61MZtUx4EH7wpt5SE5TtaNVajnj1YD2rUdv6nAhrTKNr
	MyKj5CybDkHkthu6QTbIzAIe0XFLLGcSQabK816mmYbRrbQVXcMmAi+cc8t8TTLPFYN6pHUjTiK
	LXG8Rwx2fh+k7QRnR6n4PFZo3+rpWjx+xVsze7oMs
X-Gm-Gg: AZFdTZcXiEPCU/k2hm696bKDxv0pDovIPwFAbEM4Sop13UugyDSFCxxG9p3syD6Cse5
	aIp7iw/IaY6b+c9XrFPu+QC07pjYOVd22qYXAwJlB2mZwBUhpKyKnyZOj9tvNOwXVD9sz4lGaXY
	+W39aocZqsRE/HYJEdXzO08Lq42TFmnLvrt738/GS88Wmr13z4mBMlUgXPIomvsCuH+VTasa8bh
	3UWT3scXnttuWWhnduhmrq8i+/EEqs4n/fItH7H+GvzxDKwjY6PBUjhdmrmyXHmCC11CIcgZQ4i
	ekopm066hUAPod0KRbVqjUi/b0z0FcxdUU6NlCvzub/kVRIRhjaOvISIrDFd2ZYU/Xljg1pyG1I
	ADDh0xZ8A2G43pMf/mCiJTQ9Ume5our1fHKnJg11inmrAThmeDYVSomYNOg3mT6XK1r2RuAvwb+
	yQW6YCJVEt5jxg8t6SimYdxr7pFKoL5IB0ICHAQj7W34lsvlfTm4m5UpuRta92TpGIyCI2dOqiI
	A3bM1xhcYKQfrdmi/+jYUnKKjiB86SQ2ls7r1qDp4Kzm8dhaBAtloHtlA==
X-Received: by 2002:a05:600c:6285:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bd9e0bf789mr43380685e9.16.1797529397769; Thu, 17 Dec 2026
 09:43:17 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217071707.2135364-1-kees@kernel.org>
In-Reply-To: <20261217071707.2135364-1-kees@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Thu, 17 Dec 2026 09:43:06 -0800
X-Gm-Features: Aa3M54rDIQkIFbvDOzkYXXVwD926e9QPyWiqAX_PUS-1hHO4XwSZAy-a8z0YXeE
Message-ID: <CAKwvOd=_KJDXpyMhO2HAXh0zjSbXcZYVOvr38m9p1BMzsCPmAA@mail.gmail.com>
Subject: Re: [PATCH] Documentation: embargoed-hardware-issues.rst: Remove myself
To: Kees Cook <kees@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Daniel Pereira <danielmaraboo@gmail.com>, 
	Carlos Bilbao <carlos.bilbao@kernel.org>, Alex Shi <alexs@kernel.org>, 
	Yanteng Si <si.yanteng@linux.dev>, Chen-Yu Yeh <chenyou910331@gmail.com>, 
	Weijie Yuan <wy@wyuan.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-hardening@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Dongliang Mu <dzm91@hust.edu.cn>, workflows@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:24=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
>
> Remove myself as Google's ambassador for embargoed hardware issues, also
> from the translations. Leave Google's entry empty until somebody else is
> named, as was just done for Oracle.
>
> Signed-off-by: Kees Cook <kees@kernel.org>

Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
>  Documentation/process/embargoed-hardware-issues.rst             | 2 +-
>  .../translations/pt_BR/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/sp_SP/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/zh_CN/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/zh_TW/process/embargoed-hardware-issues.rst    | 2 +-
>  5 files changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/Documentation/process/embargoed-hardware-issues.rst b/Docume=
ntation/process/embargoed-hardware-issues.rst
> index c588a71402930..284b21005be38 100644
> --- a/Documentation/process/embargoed-hardware-issues.rst
> +++ b/Documentation/process/embargoed-hardware-issues.rst
> @@ -306,7 +306,7 @@ an involved disclosed party. The current ambassadors =
list:
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM         Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> diff --git a/Documentation/translations/pt_BR/process/embargoed-hardware-=
issues.rst b/Documentation/translations/pt_BR/process/embargoed-hardware-is=
sues.rst
> index 4fdae43d99215..7b8fbf948131f 100644
> --- a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.=
rst
> @@ -310,7 +310,7 @@ A lista atual de embaixadores:
>    Red Hat       Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE          Jiri Kosina <jkosina@suse.cz>
>
> -  Google        Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM          Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> diff --git a/Documentation/translations/sp_SP/process/embargoed-hardware-=
issues.rst b/Documentation/translations/sp_SP/process/embargoed-hardware-is=
sues.rst
> index 15084a29e51e9..fc9e590a74243 100644
> --- a/Documentation/translations/sp_SP/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/sp_SP/process/embargoed-hardware-issues.=
rst
> @@ -285,7 +285,7 @@ revelada involucrada. La lista de embajadores actuale=
s:
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM         Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> diff --git a/Documentation/translations/zh_CN/process/embargoed-hardware-=
issues.rst b/Documentation/translations/zh_CN/process/embargoed-hardware-is=
sues.rst
> index c87d2ecda7d82..8fa47572e7b70 100644
> --- a/Documentation/translations/zh_CN/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/zh_CN/process/embargoed-hardware-issues.=
rst
> @@ -190,7 +190,7 @@ CVE=E5=88=86=E9=85=8D
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
>    Amazon
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
>  =E5=A6=82=E6=9E=9C=E8=A6=81=E5=B0=86=E6=82=A8=E7=9A=84=E7=BB=84=E7=BB=87=
=E6=B7=BB=E5=8A=A0=E5=88=B0=E4=B8=93=E4=BD=BF=E5=90=8D=E5=8D=95=E4=B8=AD=EF=
=BC=8C=E8=AF=B7=E4=B8=8E=E7=A1=AC=E4=BB=B6=E5=AE=89=E5=85=A8=E5=B0=8F=E7=BB=
=84=E8=81=94=E7=B3=BB=E3=80=82=E8=A2=AB=E6=8F=90=E5=90=8D=E7=9A=84=E4=B8=93=
=E4=BD=BF=E5=BF=85=E9=A1=BB=E5=AE=8C=E5=85=A8
> diff --git a/Documentation/translations/zh_TW/process/embargoed-hardware-=
issues.rst b/Documentation/translations/zh_TW/process/embargoed-hardware-is=
sues.rst
> index e8248217e5b04..306e3f354f231 100644
> --- a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.=
rst
> @@ -223,7 +223,7 @@ CVE=E5=88=86=E9=85=8D
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> -  Google       Kees Cook <keescook@google.com>
> +  Google
>
>    LLVM         Nick Desaulniers <ndesaulniers@google.com>
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> base-commit: a0ead7121d71c55e27bf89e312f26903315c3864



--=20
Thanks,
~Nick Desaulniers
