Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672996;
	b=N0giyq+PwNN9naxtCJplAMAEWPbcFvMoaHidlKC1sE0Nru6AdRfZgnOc1VxZV4ESIJJH
	 REB7d3OZEpcehLLiJnpLoYS5aJHWZ3NH60VjwG0l+sH/9uALfBm1L+Mog6Gi57I6whobU
	 UxdhJE2lsZdr1wamL7SN+w2PsMkYXpT4GXWFksZMVeG7e29iDNqAFgz2vwNp8rlqeljn6
	 aGBc3EAXQK6fqL3F8uoaBmc5jIp8DIT4pH27kBkKw76aBnbhGviYMRE1VDAK1ss1phx9F
	 sNhryRdlS3Q0JUv5tFcDpNMvE+G46mMaaRPMRV1YLp+JQRoOo9sohugJwwCJqbIFTJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672996;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=lAoGAVDo1g0vdbHaZTWoRECGbSZkjWpowataGkmEic0=;
	b=pYO5lO6wuVA7QdcaW5u3eg8LGPsp86HzhJ3ik7PT2y6qeWbIX5QuaFTnw5F8VlYi6C6h
	 9zxsJUwzvUMkpf7mei8eDkHlWkRzhQ3Dv7y/a1zykErQBP9VrhETyj+Amj5MuY1ovJMOA
	 D5dwoqGBarb/omRbAPUEaAgdA3lM4m8xANDMYjH2zfa78hR1YaHKEXOC44ez2WbRPxwaN
	 aZTgKy/4tZt02rgpIo27/kiirZhzEef4SQ/qWwwH477VCKRL0ZTaP/YaaFZGW6FkqOJIG
	 KHjHdv2FzuAYixm01ZynoY7BmyBlvoTtQ6c8OpzIg6G4gON0HQIF6T1tAB6vq5a2nEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThZmhdVj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D14606A332
	for <linux-hardening@vger.kernel.org>; Sat, 19 Dec 2026 09:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThZmhdVj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9E21F000DA
	for <linux-hardening@vger.kernel.org>; Sat, 19 Dec 2026 09:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797672995;
	bh=lAoGAVDo1g0vdbHaZTWoRECGbSZkjWpowataGkmEic0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ThZmhdVjLEHOXGspCSQ8TIxsZU02PpqA7qW0XqbTpJ/g0yo1bS9TrYR16i3WjX3I6
	 QgFUfqIwRgb+QsLq4Ju+UKXW2jUMxNbRQDxJ1so5BDedB80FKpyMW+dFsnmL92dlhq
	 gK9ud/Mv2UFATi22t5uyGlApRxr2DkPlkJx3ijSfj9m0JKRekXeIjWyUGibtlJ9qbS
	 1vLG2TGNvHF0dyvVjmB1KbKGg6pUOSoKeBG7AtxHz6v6UbZoX1x7PrOjtOpVNseb3m
	 gikbJ6STrTDzCN/uB5tBx7qsLn0a1dF5Z0de0hOabPfRxLXscuB1UBexabMz+WLENi
	 ZfJkOeIx7nHoA==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so4081824a12.2
        for <linux-hardening@vger.kernel.org>; Sat, 19 Dec 2026 01:36:35 -0800 (PST)
X-Gm-Message-State: AB4q+uGmYsGBXnNMfpwO5o+JRuPLP+3RUc+PZmzJ6qIxMaCzW3rfdEqS
	b+ocEBZJBt61I3wMuHXdVFJhPs8XjZWH0dV/AdRZ2wO3UwfPsPSinWP5t5KPqYX/NzEOor8aIxs
	Xkt9vX87K41BaWF7wijwXzz5jFuOWL/Y=
X-Received: by 2002:a17:907:3fa5:b0:c56:6b7d:e619 with SMTP id
 a640c23a62f3a-c599c78c023mr55602666b.43.1797672994443; Sat, 19 Dec 2026
 01:36:34 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <202612182128.E5969EB378@keescook>
In-Reply-To: <202612182128.E5969EB378@keescook>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 19 Dec 2026 18:36:22 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9i-bCWafNzVcaTB8+RENVEzjV0rfGs7gQAutvL28hyrw@mail.gmail.com>
X-Gm-Features: Aa3M54psU9h7xb2T4aECS6FoEFg__aDsCWHasH8WUOqv5tI7GQPCzjFYaee9WvI
Message-ID: <CAKYAXd9i-bCWafNzVcaTB8+RENVEzjV0rfGs7gQAutvL28hyrw@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: Avoid a false FORTIFY_SOURCE panic with Clang 23
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Bridges <icb@fastmail.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:30=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
>
> struct sd_parsed has several members of type struct sd_in, whose pointer
> has __counted_by_ptr(len). For such a pointer in a struct variable,
> Clang 23 takes the counter from the first member of that type. So in
> ksmbd_sd_decode(), it checks the read from parsed.sacl.p against
> parsed.owner.len, and three of the ksmbd_secdesc KUnit tests die with
> CONFIG_FORTIFY_SOURCE:
>
>   memcpy: detected buffer overflow: 48 byte read of buffer size 28
>
> The code is correct, and Clang 22 doesn't have this bug. Access the
> member through a pointer, for which Clang 23 uses the right counter.
>
> Tested on x86_64 with Clang 23.1.7: all of ksmbd's KUnit tests now pass.
>
> Found and fixed with an LLM's help, while testing a fix for Clang.
>
> Fixes: 217d4249c651 ("ksmbd: add a security descriptor decoder and encode=
r")
> Signed-off-by: Kees Cook <kees@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
