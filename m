Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797071090;
	b=FoGetWk7Esjaces3HDHYjrC1xsgVX9bhp17rZb+XQ6128jEtXbkUlYooHvZ9aB2dLMZ5
	 DvXDlKILIiWAxf9B1jVB/w6zbCootHcPQqPgHf1hSwaV8OIlPSqENjxaE/WJUPB7xvgio
	 Ortv/9M+W67HCvv91t9CdpvnUS2pZC8Voh2WJ4P7P8B6kKjCUfq07vhIi5b2TEjlTZpeK
	 m/vWqae3vKnyCGa/1EDNRo1u9UHlHortSrq1oSsOr4rSMzFKfzSNZmkACtEXc6l6v99DZ
	 cFmd5yghxtLDL/ZxYlqr8SOEnAlGhOYdTOPefZc3mhx8Yu6GR6l2P2xJNVO9OLpMS9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Aw04T/us1gO9uH+DRNoJBbCcD8NvFl8W/T76le1HDEc=;
	b=OirYFsMTLMqmvCLPGGPnghYpExlK2SuQBoH1PObvVFpIGyIy5WWoqKu08IQFcB7IivcW
	 Wevckxbk4wLAUTXCzJA4K8gYEzEPa2nvze0mDXsHsqSPqKr712ROsmsVHBAcD0FHLCdB2
	 NSfJBmkPkU/ToqoQ7izArWe4Jtjh0UJTOd+Bq4zfvF/5tmrBW9kNkyn0RIj5Z4gcBF6Zf
	 XpRgDylPW+ehJkwlfFLTWARHBJtnIIB8WPJWvQQgWKoRnqwazJauoe9t2bpV42r6bJ4Vx
	 VqrwlX3Dsh30jfycURUAlHk+vokntHx4ko4HC3Gw+UzWBaTIX7Qe2gjkUglcmE5Wj5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EceapVDG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1057B606A31A
	for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 10:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1057B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EceapVDG
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b360828905so14932057b3.2
        for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 02:24:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797071089; cv=none;
        d=google.com; s=arc-20260327;
        b=bYwTYcjNnh2gnVDREZjVdZHON9H8VVeqgWBdPCpS16/zNjOsK+uBxA06yjM2lim4BR
         jSbKW2xSq3CJjN1Dzu+rjgS0IjMh7DyyV2/CCleGSvB0ZasW6MiMxjHH/8K7qDneGYyg
         1bLy8AW7NAPAnpZSljxjYXMD71jz11GWUEYZ77KCPJZXAogCjpSJ5CoXmjmYT4v6j+0Q
         fXzLTSOptwXGI5MqjEhFkPuwAJJYu1rdL9tjT37USafxNdYSxKFQIAKo2LfQ7RrXhZTv
         hd5iykqXBtCeJfRllsvZD0aLTuFv3H1xh9x365ZgW4H7gpT+mQfP5Ah0LRvYd9I4iHgj
         niig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Aw04T/us1gO9uH+DRNoJBbCcD8NvFl8W/T76le1HDEc=;
        fh=7oH/5K1UnxA7Hjr2QZoAfDdYE10qVCK6RfgK5szqmoI=;
        b=f3V8JvoEJ96HCQ9CsMf4oKCdWHJq+NHDAz+WjsBVJJ8BvqvhVsg8Fgl3S3WrSCA3GJ
         6JEUX7UC/iitt4HBHQpzmdzdXqPVCj7J583IETyE9Cvx4zcpOsADkKugcHB2IZ4Gb43f
         kCOWIw/IjfsxOnLRvk0Ehd1qAJseQer6J4VMJK/Z4e8Aec5WriHE6jOcRmosx2jqOuLu
         qixfVQB9iLtkNetuFn/qbM7p/d+Bo0PmjOeLhiUY17e1Ox5myzdpl9wOGWRnxJVj1fhw
         ytcvrG58pDpzCoVxnxGiGbHg1jhDYZXCT+959+0LtoDixpCRsdo1cT0z1GKNmujqbVaf
         YRMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797071089; x=1797675889; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Aw04T/us1gO9uH+DRNoJBbCcD8NvFl8W/T76le1HDEc=;
        b=EceapVDG23l0kGy2kI35K0J4jkMnanyndmVWAyt2E0dN+djADtpPiotwh2EwZmVdEV
         ZXLKzd7qyD5RhRpXWo3LKEoGS4AK+DwyxKOf34JIshXTRsQscjjm+7QoSzj9UR2PtV/d
         oa9qrLD3TCA6gimd6DJlxEiUcEbtNd4f7TTf4kFvN90HTPmfgcpJdX/KtA77dWZOr2qd
         d6F6MNzv17gX4O94khpFIR7jhoKq/nExBuCePyAIVji7PeOinn0Qg3RRP4lwcO//nX0z
         Rb4Dr07pZKW58Jt8f+wI3ItuQGG7scaFYvlZWanwIUU/n5NUgk0P4wB1LWgQhH4/D9Df
         YoNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071089; x=1797675889;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Aw04T/us1gO9uH+DRNoJBbCcD8NvFl8W/T76le1HDEc=;
        b=qEOQ56djdZvZWZRTxeRVOKLZzPmAfa63Ss1Y462DkBR5/vDdfXKz78tM6g5ndCLlzv
         BkDKALAOZqUdIXVoVuMJAmMxBttw0K+jo1j7w3qIxvE7e+nJJQI2dJADbOiqMrPrgvUi
         Wj0hfrBosk8Rf9nykyGYu+lEb5X9B0CVNzIKTCHHjQllNvg9qcXaMPYc2paGI2IcR6Mr
         NbBfymxvfzoPwrnXHrrpnmoRZ11UrcGhXdhKVxHM+lyDR3XV9i10Nx6lJzTTbIIdzPyS
         /D43CEQyM0GtkSk6FadPoOFMt5k76WVBnQVEjEqqVbLVjHu49EvsvVMTHCgDzB0wI/Zz
         j78Q==
X-Forwarded-Encrypted: i=1; AL+hErEdCYLsfG6LStio28Ttefebd//SFYx8dB/G/WQ3WEtnexB1Mk5+1eRzLZYpJkxrCRiT5PojsY7lv0Bmc8VnAsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8Lks95OINe5FJJpK9Yzswa5E/Wr3cOa6JjJ0eBv9Ny3OLZAFJ
	Y0Ha043Ba3uRxGAaXs3dXG0zhsvLMFAulWhSPYojA5sNV8MG//GbOY9fAnzcn5fitVA9/yop5db
	MNXU7GKQkLresgNfd99ZnP4dQOfvKqI8=
X-Gm-Gg: AZFdTZenhyr56/WqYP3vyMqG9x39dZ049+nE9CND9qH0h3mFyrIMnMAFoQBj0YEDGs7
	+EASloXoSiWJ5V6kUlQ8pU8fCs7vW5todonhm7/fDFX/revF/srpQ3Oa5gXQZwHoJHFo2TyWjoe
	wUGmprmyFiDQEAfO+lVCPXbjrsTKesGvcruy+SHYBQPfpRK8BgD/FxfLsP+JHGspyCrYoZxObxA
	2GPNEJwKPCqOTdOd07zDpeyJGC7oA5Q6aCEdCMYIrSB7jUFFKAbR3iY51I9tzvIIRyN8RhV2D+X
	y/6m5nyGwJu5zklkOyUV3MTN87zqU2Pu/MwKP9WR8LigyPZL35P7aluyYTdBXGFaNywM4vXJQof
	NhBxNoD+ExICHCuaTt/Ep9giJDNdTlv5ifY/QMx6xaFaRZynZ31Wz1IlWM+XHZ0g1Wwt+uhqizL
	Iz1TDozsDpUEi4hVgggEZqxJFD+Zle+mmbx4kmeDnnsiwHvhjuaEdZcMwlJkDAki2RrH68XdLYN
	yQlkfzJcK5gSCgxSKJMHNJO5lV8F2CllBQGWMFfH0cCkVE4o7xUL12qdZJnjA==
X-Received: by 2002:a05:690c:fcc:b0:8b4:aa69:a777 with SMTP id
 00721157ae682-8b7773256a9mr1772227b3.16.1797071089084; Sat, 12 Dec 2026
 02:24:49 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212070317.13257-1-daspreetam4@gmail.com>
In-Reply-To: <20261212070317.13257-1-daspreetam4@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Sat, 12 Dec 2026 12:24:11 +0200
X-Gm-Features: Aa3M54oSgMtAQniDdOb_fxO0V7i8P31PX6h2AcZ0SXTQtwzpI1oSSROO9mgbzMI
Message-ID: <CAHp75VdWfLHBrPiDihk=gwuOcQZ1TgPdbaXzooaWgbPdM41f+g@mail.gmail.com>
Subject: Re: [PATCH] lib: add KUnit tests for string_escape_mem() buffer boundaries
To: Preetam Sundar Das <daspreetam4@gmail.com>
Cc: Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 9:04=E2=80=AFAM Preetam Sundar Das
<daspreetam4@gmail.com> wrote:
>
> This patch adds KUnit tests for the string_escape_mem()
> function present in lib/tests/string_helpers_kunit.c
>
> Test case 1:tests passthrough characters
> Test case 2:tests space escaping
> Test case 3:tests multi-character output with truncation
> Test case 4:tests special-character escaping
> Test case 5:tests null-byte escaping
> Test case 6:tests octal escaping
> Test case 7:tests hexadecimal escaping

AI generated?

...

> +static void test_escape_mem_buffer_boundaries(struct kunit *test)
> +{
> +       static const struct {
> +               const char *src;
> +               size_t isz;
> +               unsigned int flags;
> +               const char *expected;
> +               int expected_len;
> +       } test_cases[] =3D {

Try to integrate this kind of check to the existing routines.

--=20
With Best Regards,
Andy Shevchenko
