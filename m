Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796897999;
	b=S3XudtVDhLolJiiZUqyIppM7bbyssmw4t6xsdMiY0fBtfZ2IFjErW496wH8rr5aeS81X
	 FvTA2WdGtPMrPbVEgZpooUTZgyS2JWUWCUORbnt4F4OgbzM4Z+bhFB4iTWeB0Ym9XzJ8+
	 vDRePYW2gy81i3GFIACU8bE2t8V9vWsXWipUJypUFE6KjmbmHx8aKQP6mGGd1Egb8oawu
	 r4zBgoO6mBTl1CHDNiX//BV1EXBF/gE1T7biUwAE4qcIsQ0VZPiHJIEBCXP3UOJbZAwkS
	 vGwdMRK96bM6fTyEaVpFUi2kNdsS8YFMEK646YnX/56ijb2yBTDHK/vWCsC+3VzCzhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
	b=S75XeHPcYE2IzeVuy7iAnLNRJlsv4RIhTJyZsj6huJvbEORwjXcpp8XvG3fZvmLtSiK9
	 NAnjf3y5QylAsjSWQxmdn8+7UblcLdGWM948oRCvMTAyhjpu9dl03e8sCIBCcuKeXkNFn
	 dcvo/vD8iwaKtM7OYu2P9BjDQldhaxzY7ftDhBFANP79tS/aKFplGbtTNSXy11S0Qvj5x
	 CqL7vbg4Yn15RhlUNGWlEE4FAqZuAL01rhIHetO4POGCk3wdmBvDbAitbOV8yim17P7J7
	 Xfv8W4IAkbxsvl+spZGRnOPBlejCY9s1DvwDoIq8CDxd/pSO5dm+Qr5qdF+8ZcFs2wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3B5um4B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1BD606A688
	for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 10:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB1BD606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3B5um4B
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3aff61583c8so1560051fa.2
        for <linux-hardening@vger.kernel.org>; Thu, 10 Dec 2026 02:19:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796897993; cv=none;
        d=google.com; s=arc-20260327;
        b=TRctx9Ac2eysIJGbLpbNLadp0s1VzTjtYdp7UQBosl6u/xTCUm952AOYFRN06FROVj
         8S/mj7JrcQnp/JnRFO+2yUEjn8ryKcztrjqS5PhwqNDP4DpKZkRXlfFUMbllhVzkREwe
         3jXZGur0QXHiFQfi+vey2xqcxvbr5SNuO92e8vcfyCijXy85cVnQOq7dhjrgCAG9aI3J
         g57WCGBUlXHEmgw6LLFIU8oNm5P+ebZ2qLCmXdSXyWnjINE2+zivYHB/hbC6fID9wPwc
         tunPzDc/70Df20P5HStptfXq0s6P6QPXG+E7nXaYmUDlpWQlnGu8yx8Hicyg/91TNL2r
         GV5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        fh=bWmNJFYeryabxuPzvRMjrwPMYuYy1mdbBgbR85xIJn4=;
        b=k2e29aBOUngp5zhh1eOdK3LtgbK8Qbbx74v/DQb2gQ9eSSUjOcgHcuW4LjpZM5Mivr
         WX0GAMFdKwc74eYJywl7+9+30hujRjaFEE5yQQbaZdv7+CAXDyLDPqbAJw0T+rqlwO4S
         VCkZiKsTHkvJhHlLx4xZ44o/3AAu+nv+G8UHt5f/jjxKU/klab2lhJQFqTrE6nyIq24P
         AYTa+gb0T4WLA4vQdXuctjbDGY4Eh8KNr4GcppIhoYsl+wbPbNtCwua5ccHsdkcq6WyT
         k2Zy74IZ5krD7wLPwyA0X+6eZMGQQS9JHUFkZhkOsmHxm4CNppMxrDa252cCO4p62tS4
         u0qA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897993; x=1797502793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        b=a3B5um4BqcS5P9nsGaicjkbMezNpRRPT+sxFmfD4Weombm1x9AcBQ2LBB0k93NR6ms
         eRUghbDyJPJkRn4H7k0lw0sOnCEcK1UdrM6e7Wkrn2/H2BQ+o0cNOWGP0QDDulqSl0Pl
         EDgAP847Pwpr67Pge3VlnwA0vOteb2fEzDAnEVh4f0xFpGciaXPEZ+smLJaPxb8YXrNS
         ufE4bQGAmwltW5HpBUiWKTTlmPix4616kqY//yPJiOeVQqlHgxD/fU8gorucYz2w3BHT
         QQ7/jxvDkn4lZoOQVG0XY6pHjgy6XDWKRXewzmm5kfP8lI3hM05ZOFk3acjfhbhlQsjG
         h5DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897993; x=1797502793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        b=fSMgECqQauJ6AMTrPghw1VN2MBgiH8MJXW9HL+Faq2J35K+piBzxrd20fzZoyUGySZ
         /Rd0psjTGTr4434z0eKeGyy4Lnl2odQ/Bqra+X+d0kSQUQiJ4+Z8jJJfTU9whMvq9No4
         STYLxPO+SwOPdbrd0cv5QkJl9HjREdbjgMzHyJHZ/n4dcJuA44ZcGaXhw/WInSp6tMJk
         dicIM/kOx6CBH1uoWTvo0pdom4OpqBbXGZlhDELWMkkg8dCV8wlWjZ+D809Eq9YoGlsS
         VjpRMT5bXhumf0rI1Q47bhSjVWmBVwsCxzRNyk03fD/vim4MxDA6+LhCrCAeMTGy3b37
         vVjA==
X-Forwarded-Encrypted: i=1; AL+hErGGbCjbAURWbE7jKg9nyXNTCv5HZpzEUBGD1B3whaQRdtAIyKIrz4o48Dyj0OqUSUOX4wmzIWG4XrXiFsFIrpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2mEqvTfVwxOvSt+uAQpBaKdvLQiQg8pYo5CbTLXaXUzx8wrUB
	hIIr4jubdbxMWIuXcWnvUYovART1r88i1Yy1KbkFPFtot+yh/2SEzxh3UupvmL6T89tl+DFSRTa
	v7Lc3rEhaN/nPAckQdLUiEG7SFILYoIw=
X-Gm-Gg: AZFdTZfQ6V2Bb97JhU9FEc0SlXX71CpTrpIWOdux5oCFSBchVhtcMwx1GZFr8WIu0zV
	8+zi/2rndu62QQuXnABlQkNncoDmofl4c4mWR7nHX4fC8SK0CMLK+jw5gom2709XgcIB6vf46lx
	mPmT+NeE3D5UW57D0M/QLs1+SHR3f2Z8UH5/XI03q+EtcQ6tEbw2xdfSdeTlEPjflznSF7DFXS2
	MF7Iouk0AiSbYCujD/vRUPXBMF9eN69E7FBjtVI17vPAVnl/gyuMxWqDIL0DNSXxJtmHrebY2z3
	VSM++C/aQ5nsK8wpfWfnWbg/HSul+EYx32k6KDZGx9j5Xg6sz1/Dbh9seaqv9qthbEa3CuXpL1w
	MRbxwG09Tg1546rQkwKqtVbbMmPZRiG1XtMm7Q8lNPnWlCePlQEaOsfBWiLmSBsU8G34Y6rzlnp
	SFjGmu+2J8T1hyKo1bzL9VNYd4ZFXKA+N5IhHxkIcBFQAWMRZ4Ts4ZEenVpaSWSyeqYfDR/BWwp
	xm/s9ec6Ww7FgpS48SZdz52HiANmkJMl5yXf1FSwfIBo1Y8tHK5zJ8lxcXIwegv3lpsxI4O3hBm
	kALU6uKv3A0yxXUAJjk=
X-Received: by 2002:a05:6512:1095:b0:5c3:9e05:140 with SMTP id
 2adb3069b0e04-5c3b8577f7dmr1246676e87.3.1796897992690; Thu, 10 Dec 2026
 02:19:52 -0800 (PST)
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
 <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com> <20261209205805.GA795583@ax162>
In-Reply-To: <20261209205805.GA795583@ax162>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 11:19:41 +0100
X-Gm-Features: Aa3M54ofvRIwf7oVpB0H632lMSYyDEZHYqAT752kf6_hiWbaO03tBVtElcNx-h8
Message-ID: <CANiq72kotKAMxXH7bMZpDvxerZXDw=jYFJ0=QF4sDVA7ViE2xw@mail.gmail.com>
Subject: Re: [PATCH] compiler_types: Disable __counted_by_ptr for bindgen
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, Janne Grunau <j@jannau.net>, Kees Cook <kees@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:58=E2=80=AFPM Nathan Chancellor <nathan@kernel.org=
> wrote:
>
> Yeah, it seems like bindgen would need to implement the equivalent of
> '-fexperimental-late-parse-attributes' to make this work?

I see Janne tried to pass it to `bindgen` and it seems to work, so that is =
nice.

I added the entry with a couple references to our `bindgen` list:

  https://github.com/Rust-for-Linux/linux/issues/353

Cheers,
Miguel
