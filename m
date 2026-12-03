Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296542;
	b=a6pxm8zAhrF7I7mdzmDFjSmcJtG8UwY6songoSmVM9uE8GuIyg8v1w4GVUZP+GGN0MLD
	 qGj4FTIBe2gUrn+s/fsNwTJ4ZhQJrAFtVdCU+6axMgLaV8rUxTj5LaS66wz12LhYAcjMw
	 RSBSLz7Vo58DBvqtWzTqti010bnnnVYUO6PB7/zBFCNdSYgwtkb8ytiWc9S0rNVfVkm8M
	 4iS+tS1MVBjyh39aqqFi1yJEHamB54JrsJsKeEh9ik3mOcbu0OlsFmWxTeJqAO8RMLmg7
	 y0bfd79XLOUjuqLpmnxJSYkUokELKk214uhQYtsXGBKHOhBtRqJwYW2yQWXDSny2/2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
	b=2HMnfZdn5jPh4tbGOsYhB0ju6i7qMB5QiCxn4WMZlW7Bh2C6zUH/5JdJupkikGZez5xL
	 8di5ldUnVSaOhoBEwg30xB/9vQC4Py2eXNvofudAGhEgbDeSVyPHLLuEfeNyJ6VCgYa5A
	 VD2tWaio9J44SWKOticqUAmCJ55f+C7hlyl8LfeOW0WoFcoXgCB0k8EaVsZ4K18w400/Y
	 w9Z7AASDgeCklen+kNrXujZWWSeeKFnKP3nEQ04n4aXBDLrbHzjJnuiiXhjpxrthHPenq
	 BrAX/m7+12fIKb9IXr7Ql/V8Dy04wS0BfGx+6Rtvy2IVpt5/YLiZJ64TRCCIpXwKrkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pELKH6Zs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FA2606A687
	for <linux-hardening@vger.kernel.org>; Thu,  3 Dec 2026 11:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06FA2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pELKH6Zs
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3adfb0c9e3cso12884161fa.3
        for <linux-hardening@vger.kernel.org>; Thu, 03 Dec 2026 03:15:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796296540; cv=none;
        d=google.com; s=arc-20260327;
        b=JrPlo8ZlcwhqGJjAte5RhcpXsacFZaklyVrCNBn7nputCHHlkug1KzbZnaOOvcCEhP
         WhrV26Q3Do79HMuOOkVHtvyMq2kR0TRM6nZ//7QhikcesSJ4JXQNQKsOGhTLymxthktr
         +nOyhT5Lpar2sUZ9UwoLoPM9iYpCy+2sA4gFHp+sb27OP8dr4FsexWLjtUUAFrNwzyht
         GZXIR0XpWC4ImE0Q/PIT7/+94appKEPmRz8hg945rs4mOlacYFVzZNg4bNWa4KgsFpx6
         mDoG36Nltd8L2uzVj2E/yMjZr4s7j8mHNdgwL0PbeZICh7nHLARInuyvOLJ94kAdAuFk
         NkDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        fh=3gPW+pe7Am+Tr75NPUGtjr7CuxcxZxb6ggZauaNvqxc=;
        b=XIzkbmo172iFp6dGQd5OlPdXDhELXcpAbmsGV98WOZSZN8ZJbrNLO/aCDcQK493kdU
         8EIfNZaYnkMHdWCiBIrIxgI10LHjaAPIZgb/yeudvzgtQRTDp9ImLUYT6vb7MmpXfVks
         +FHcm4Qik7sRkf93v71byskt3/EbJ2jWb1enl6vFGiGhjMYe2Dnzk3qaBDqgy2Tvfy7Y
         mekSScZwfOTYxDDmjpk7qcjs5AgerNItyyB/SGo21WrspYGt9K5DtCnCBW8c5kQxDSVH
         rodZiTf3EopxlQhtuUSyd52QHM+IXpGYUeozeOfLQoFTDOLdTVzrZ8VQnFoqH2cEZilW
         8sJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296540; x=1796901340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        b=pELKH6ZsRLMaihk+znibkNsdCNC0umGqMYtLP7rDvsH3W//zGEtmxR6Z1k337MZ3iw
         9XcpNpuGoXlIql+K6p0RwqS4rmIIPis2UEX3pzAF7qYPKqk1e7Tq968d9e9PC37y9Hz7
         5dlmdxbb0TylbVHjljCp9DPb9uQrzfPiMzCwZndWhtGL9hYwYEc2MaGhTpRBQc0jzZB5
         xK56GTFf7VjEWfAkE0AhH1XS3Ha31PE9/t5PgSnYuuVy5cf8bn9qx1ZfJLcrK16mfFyb
         iNcwX19/feVX6tehR2Nqu3zpuitw3SSllQ31K5DCKX9aRE1V80VJC3cdN42a8uiQSALo
         Cfzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296540; x=1796901340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YlEVzWB36HJRddkTzRxVTfBDkbbf83Gn8bYLKTW9YRU=;
        b=VaaCeVKN817wYqrByLQEDR/HeZWtsQqSwG5wpkLsi90dalJN2O7h1pS3xGdSu7upPm
         TKANzrLen8t9tON87rhu73/wWdZaj7OzNVlS7Tb1SZn/tctRIAE2l6/Z4YCbdh+vZKFk
         Mw0tEpfSqsbS+TXVHmWd6cTCaYqHTpHJNB3Wy0Tm3FsF20A/uh+RSKpy4QJvpB7N6kbe
         LELDlhnzIrGb+OUWf+K+cRrs0P/MU6euwMK6ClbM0YD0KxU2KXH4gAmcN5xq2ESRqwvF
         iEP2aYTbmys+0PuH1Ry+sgXEM8H5hRPwvttlETtqiUSGmcGyHxARWItDXHEyGFk/ez5u
         l2vQ==
X-Forwarded-Encrypted: i=1; AL+hErHzvK+znFskwUen62j3sF+YSy1wc5CfGwMyZQBm/hujHrAKgHiLnhPuXELIkfkGjONjfm2wCbyBnT2aMBrMOck=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ywEVDOaiV2IOsWBeyF78tUXSq4IWzAadLTrNRLyfIJFMmcO4f
	6b0HRbNWBbxZYb2Vk3W6E7p7ZZpGGQSurwDZ3pIvEu5zw2M6Afvfzfownk56HbOSq+QV/FYm2QD
	XQs2U8o6azjHhq4HPrBd0QLyyVYFVwtk=
X-Gm-Gg: AZFdTZcun3gOpDnHd7gdcE01FI15stWjbX22cZmGhihDGRV5DuYID1ulMlsHEytfvoQ
	clEx/C9bIUHgwOMuRmd7q8GfwhXEUdRVl8ofyxg7HDTRVJ3m60qktnc0QLxaFZ8c6CZLftfXxHC
	sJF1UhDRViStL4DyXRtQU9yHSiiQyHbePLIJEAckAw1kXbidjs3O+KK39xrzZNYg5BNYh+ztfiy
	cWbKA3zvIfyMNSFJogt/4yPpCGCoY6m5dwpRIppOq16ceO6J81uFHTD5wfbV5kzZjjnTLrQWm5L
	6YbCGgHkinrMa0DdH4InC47uprpOjn543onDyBQ0OmqJJOs3dxAW6wXGuCr7NzduteYEiZRwJgr
	PF1qYWGQqRkaA+UMf9cx6WkkwZkixuRPuV7h59bpiJY3ApWzRJPWbiU4gVsEx7J2q2+sXpL0NJa
	h10jug3Cr+jTMcemC+/FKueFUGzC4yK6GXzx+q//42uwqWv/Exqqu+mwbu+TjNB2sbfR4B5LNsX
	zBGIz1s/O+CqqaQRUtw99L86gWQK0We84hnji+NHUaCiepN27tUtqpHg1Pp2O2cy1G/rwPo
X-Received: by 2002:a05:6512:3d1e:b0:5c1:57b9:90b2 with SMTP id
 2adb3069b0e04-5c37b103562mr593420e87.1.1796296540287; Thu, 03 Dec 2026
 03:15:40 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260518130157.362555-1-stijn@linux-ipv6.be>
In-Reply-To: <20260518130157.362555-1-stijn@linux-ipv6.be>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 12:15:28 +0100
X-Gm-Features: Aa3M54o1BgW3b_SWqSKyFJUpP03mJhKGNsgUtnKcUFd0dpDwhy-HrkIq_CQMpT4
Message-ID: <CANiq72m8318m+hfAQYby-SpWRHfCK=Es-Mu=_n3PrvR-jTJ3bg@mail.gmail.com>
Subject: Re: [PATCH v2] rust: bindgen: disable GCC latent entropy plugin
To: stijn@linux-ipv6.be, Kees Cook <kees@kernel.org>, Emese Revfy <re.emese@gmail.com>, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>, "Theodore Ts'o" <tytso@mit.edu>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>
Cc: ojeda@kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>, 
	Linux Kbuild mailing list <linux-kbuild@vger.kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, May 18, 2026 at 3:02=E2=80=AFPM <stijn@linux-ipv6.be> wrote:
>
> When CONFIG_GCC_PLUGIN_LATENT_ENTROPY and CONFIG_RUST are enabled, rust
> bindgen fails due to latent_entropy being undeclared:
>
>   BINDGEN rust/bindings/bindings_generated.rs
> ./include/linux/random.h:24:39: error: use of undeclared identifier 'late=
nt_entropy'
> ./include/linux/random.h:24:62: error: use of undeclared identifier 'late=
nt_entropy'
> Unable to generate bindings: clang diagnosed error: ./include/linux/rando=
m.h:24:39: error: use of undeclared identifier 'latent_entropy'
> ./include/linux/random.h:24:62: error: use of undeclared identifier 'late=
nt_entropy'
>
> Fix this by adding DISABLE_LATENT_ENTROPY_PLUGIN to
> bindgen_extra_c_flags.
>
> Fixes: f1385dc670fe ("init/Kconfig: Only block on RANDSTRUCT for RUST")
> Signed-off-by: Stijn Tintel <stijn@linux-ipv6.be>

Applied to `rust-next` -- thanks!

    [ Made author match the Signed-off-by one. - Miguel ]

Some months have passed, and I didn't hear complaints (or anything,
really) about this one from the Cc's I did in v1. Taking a look again,
it seems like we can't really break something else with this, but I am
Cc'ing again here a few more folks just in case they don't want this.

Please shout if needed.

Cheers,
Miguel
