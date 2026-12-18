Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609793;
	b=Oi2MwCOxrAeEsJKFZiBjR+3Ui2MZfCUnvHyeg2ESB06944i3E+VMG1eT/B8V7ufkk204
	 d8CV/ncKslz5G08Em/b4kVewyk16jJpbYsg3KyJpWZmK8p2qlvE42RkABSznt2IpgTlOm
	 jcQAtRkEWYQtk4qgLtZDQKGb1ZSYgch3Ox2ae8FNMMREimPF48ArAnUEqPZ+ozr3Vjfkw
	 bwdanlXQcPnhJrq9UE46Lk31cv9PbvLf0gu9nNEb1TWt9+v03cqqC4py7oKjcpqwHoc0p
	 hpfh/FeYPIuIp/XksOD1+QjjLVh26sRZcX+ii0py7bvqwOsdcc3HKOIzUeZlZTSUf+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609793;
	h=Received:DKIM-Signature:Date:From:To:CC:Subject:User-Agent:
	 In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PBSbCVuA4nbmSU6uj1yZ/ZvnBn34dnMTEvkNAgEJR1U=;
	b=qp9WAzsC1F047dnv+v8F8ITvoivEqPAZR8jY9fOINgsbAj3e3FzZ3/RgSuNysli2x85h
	 JF7xI/V/kCcrlrgXFrg1oIfrxuUsAwn6OCDJ9QjIfOLzqIITrR+TX2/6k4xtcSE0zZJIx
	 zYJlUjucDoqpcLCVEyBurUFKlDhUbI/GsNLgNuSGLUspwx8pS3q4RmvjcZMKGgyDq0DRO
	 i5V7stjjZrvFXJudTbx0XsgHWme6xSiBPxKLsCOj6uu+Dh/qV5om5jZIRlXIorFzoUf+D
	 FKYIMR1ZmLToGDULIGobcw7Mi0vmIBJEqztotKno1XEbAPvzy2SjaEsjKXIjGRJe5RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6vGGqct;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30FB606A688;
	Fri, 18 Dec 2026 16:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6vGGqct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AFFC1F000DB;
	Fri, 18 Dec 2026 16:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609793;
	bh=PBSbCVuA4nbmSU6uj1yZ/ZvnBn34dnMTEvkNAgEJR1U=;
	h=Date:From:To:CC:Subject:In-Reply-To:References;
	b=P6vGGqctbPlyswviGNOJpKQJsj3laqJEoYgKk/sZNvzYYwqT8rVq4uxkpit9nY+Nu
	 m44qNcrsFz/MvWl5k6eVgeIG1zuy/XEmiTrfctFb0uQYgQMW+eR+FzVKP4FBh7gC0E
	 xpI0Bmotx/A+G2hGjulUHWG9TKxjGUlsEjwZfDfCzp0PVa2ap0eOE7CGyJBEcwAMTY
	 qkv8tiOJFE0xV0EtaNSZQaQYIcPLdlQDd7wjyxS5pCvIX1PjMylADk0d9mMYB5ozkW
	 8HWlLnS/Ui+BnVdPaoAy3SlFXSE3GoGPwKneCNeuf/q6SlfXlD7hN9SmybEZ6Z9/R/
	 jXjMo1Y7qdhBg==
Date: Fri, 18 Dec 2026 08:03:13 -0800
From: Kees Cook <kees@kernel.org>
To: James Bottomley <James.Bottomley@HansenPartnership.com>
CC: Willy Tarreau <w@1wt.eu>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Security Officers <security@kernel.org>, workflows@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-hardening@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_docs=3A_security-bugs=3A_ask?=
 =?US-ASCII?Q?_for_a_fix_up_front_for_AI-found_bugs?=
User-Agent: K-9 Mail for Android
In-Reply-To: <5d73642da7663c7c91c99cab84b6e2876126b10a.camel@HansenPartnership.com>
References: <20261217050604.i.756-kees@kernel.org> <5d73642da7663c7c91c99cab84b6e2876126b10a.camel@HansenPartnership.com>
Message-ID: <7E2565B4-7F58-454D-8A6A-A23D2AD05E9D@kernel.org>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 08:12:40AM -0500, James Bottomley wrote:
> I'd suggest it be updated to
>=20
> If you did not use AI to find the issue and are unsure whether it
> qualifies, err on the side of reporting privately=2E  The security team
> would rather triage a borderline report than miss a real vulnerability=
=2E
> Reporting ordinary or AI discovered bugs to the security list however
> =2E=2E=2E=2E

Yeah, I was struggling with how to make changes there and decided to
leave it as-is in v1 since it was kind of a separate issue=2E My main
goal was to get the "send a fix" part well specified=2E

But, yes, I'll update this for v2=2E

Thanks!

-Kees

--=20
Kees Cook
