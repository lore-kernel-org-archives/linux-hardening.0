Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513163;
	b=C0QPcB2xrqXJqXuN8k2XPSeGjPxv0h+C8jZxgySUpHeGuUgYxg8M0rTQTQY0Wd75fDLR
	 BIU1hCnBF51HC/E9zpskSxE70U3X7lel/5/VH/gUB02cXkjB53JAc/GVX1L49lmx6KzWY
	 +mSpyencNdabUB/j7QBV4HcSq6j/S1Ys3b2BZAPwiVh4NJLMHbyxBQOub2LMDacFYYgbf
	 52tGX+pIuu2uXDLwTLS2kpsZcO4BRPjpXYLvdUuZ8AwUyDjBtyWuhDkZm0WaJG8snCSbp
	 lo1I89oXrnggyimW4h+RGUS/cDfPF4qoTT1K4iIsHgp6PHHMlZ78VQZhpFWzAfiPopg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513163;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=WMYubz1LX+/goMdFG+LPg+1ayevwu6OMdkx0CYuvsGs=;
	b=Fun3OgGXiD81HlDB1cg9XQkPJZ3ZV5nsWO/xzJ5x13cjhen7Wwb6z74bxRitZ1NYLz0/
	 m/RB9n7zWmfNjU0OjPmsYZF+Y29RiVrUshLyjkpd68RCOSJ8MhK6p6U+3F5qC5Oglm43b
	 xSNkRsbLB55IG6CzpGb8KeBYK/D+EthgJBhaTFG/2/D6yIxuiLOBi4xA6mIszpnfCKHYA
	 6OwrULJnX++sb9cXG2OkhDManO31zxE9SfH6/zpT2dDY6bPlYz4nR34x3ow8GGYtuDBzy
	 X1bC71/Z7PWsmkZuC/4N2XgKzudREaYgQ7LuMtomGbIUnyr/QEI/QF0t3onwnIPc4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=hGPuaHtg;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FDD606A31D;
	Thu, 17 Dec 2026 13:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16FDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=hGPuaHtg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1797513161;
	bh=XKdZGkJHfbjZ6rU2RBQ5GsUQGDnGASsVke08c5NBQVo=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=hGPuaHtg2BZw+RTjrOgKacWyqbyR22jsKyhwxzQbYxH9wk/fJX7f6PJri8qzKYsHq
	 6xRQENpl1mvwAUwmWQb55zU2b1kLczYtz46+9sRiVwIlp0RyR4ZhYFr8ipZy0Q/K9t
	 4rNB+VnBtCohWjvLnGgEfrkE6QcUIRQHW7fgtYik=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 73C031C0069;
	Thu, 17 Dec 2026 08:12:41 -0500 (EST)
Message-ID: <5d73642da7663c7c91c99cab84b6e2876126b10a.camel@HansenPartnership.com>
Subject: Re: [PATCH] docs: security-bugs: ask for a fix up front for
 AI-found bugs
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jonathan Corbet
	 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	 <rdunlap@infradead.org>, Security Officers <security@kernel.org>, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
Date: Thu, 17 Dec 2026 08:12:40 -0500
In-Reply-To: <20261217050604.i.756-kees@kernel.org>
References: <20261217050604.i.756-kees@kernel.org>
Autocrypt: addr=James.Bottomley@HansenPartnership.com;
 keydata=mQENBE58FlABCADPM714lRLxGmba4JFjkocqpj1/6/Cx+IXezcS22azZetzCXDpm2MfNE
 lecY3qkFjfnoffQiw5rrOO0/oRSATOh8+2fmJ6el7naRbDuh+i8lVESfdlkoqX57H5R8h/UTIp6gn
 1mpNlxjQv6QSZbl551zQ1nmkSVRbA5TbEp4br5GZeJ58esmYDCBwxuFTsSsdzbOBNthLcudWpJZHU
 RfMc0ew24By1nldL9F37AktNcCipKpC2U0NtGlJjYPNSVXrCd1izxKmO7te7BLP+7B4DNj1VRnaf8
 X9+VIApCi/l4Kdx+ZR3aLTqSuNsIMmXUJ3T8JRl+ag7kby/KBp+0OpotABEBAAG0N0phbWVzIEJvd
 HRvbWxleSA8SmFtZXMuQm90dG9tbGV5QEhhbnNlblBhcnRuZXJzaGlwLmNvbT6JAVgEEwEIAEICGw
 MGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAhkBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAml2ZBI
 FCS3GUMIACgkQgUrkfCFIVNZKjQf/deRzlXZClKxTC/Ee2yEPqqS7mm/INUA49KdQQ5oIhSxkUBy0
 9J4qjMIo5F8ZFkFTqikBqeL35LKu7O7rn8WETfX8Bxvos3HUsl3jHo34DES4MUFIpoQPgtiLRGwLb
 K0cVCAArR2u2qj4ABmTRrs1I1kvdjEw6gatOuXtEe/j5O2fvfzTq9GBr0Q3n2IAsFXi4hLlx6VPE8
 tyWUZ8BWJKtih3JAeUiXFvASL3McV0rV9RnU0VbjEQEhSE7PMYhWpnDC9AyBb0lXJllQRvC3NSkUB
 8KVQgNNxRPss0WE/nBoZ4dFA42jTyzTz8lNylxZoAWV7WJb3QxVg4oCodRVrxxrQhSmFtZXMgQm90
 dG9tbGV5IDxqZWpiQGtlcm5lbC5vcmc+iQFVBBMBCAA/AhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeA
 QIXgBYhBNVgbnPItGJxvq2a34FK5HwhSFTWBQJgS5mYBQkbNYS9AAoJEIFK5HwhSFTWBpwIAL5Bk3
 5FB34U6iHmDzzgdCbxLTs43T/YQyJpcGIvopBvnI/fDY8oSG6Df64/O6B+1R+A8TDp6ZG5ysUWnCC
 6GuIaEHemBYkitMPglR6+sGCMQY7O0mlsPvdssvKK1KI9Bno4VU6ogaF2qVzefSqg1Djmf/DcsxWP
 rI/jdJ8FB5AYR2rjIdDFc+zRdAJuavo1/anyY2wgpFh/3R8IOYAEfWV9nGgYkf9+tA4EIn1sxE0I3
 L5oW2N3mbyRrkzuBwO8ztMCwqEPk7moWzhokcZqMXiAIahaZdkashJC+s2X2RZSGCy+g+pvY5NN4B
 BVG5XwLgVBqbHMTcxE0fbmPqz+q6O0LEphbWVzIEJvdHRvbWxleSA8amVqYkBoYW5zZW5wYXJ0bmV
 yc2hpcC5jb20+iQFXBBMBCABBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAmODZ5ACGwMFCRs1hL0F
 CwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQgUrkfCFIVNZu0Af/TzvL2/NdgAcw9uN3x60H8
 jc4QUq14VpxcFEFEMpcj1morkX/G93V+56HBBaXZj+yK8PhxIA/SIz+sU7C/0YvKuvzakP8ZX/7WJ
 e32SOUtjfr/VTaqjIBzNj6OxLvZpmNbBw7s6DwhhNpHOWqJ/1ml+PtDRDV71IB58yVqQjp1xlNKVl
 ZppcJ5908EJzsFnRIVjiQiDSKoppqB2BCibBbrWcln7CiWMyOC/cco6SIn6twH+f7+aivJ3xGcOE2
 a9gBKF5rNi9TBoX9oyPmshv/TDmnohsVrH7AYXlGYfZTk15SWEiROh1QX8/uD9wl/gcIv5EDUpT/F
 L2jzOsA5663bw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-16 at 21:06 -0800, Kees Cook wrote:
> The paragraph on AI-found bugs, which is the first thing an AI
> reporter reads, says to treat the bug as public but doesn't ask for a
> fix. That only comes much later, under "Propose a Fix", which also
> reads as optional ("if a fix is proposed"), while coding-
> assistants.rst says that writing the fix is not optional.

The changes as far as they go look good.  However this bit also looks
like it needs changing

> If you are unsure whether an issue qualifies, err on the side of
> reporting privately: the security team would rather triage a
> borderline report than miss a real vulnerability.  Reporting ordinary
> bugs to the security list, however, does not make them move faster
> and consumes triage capacity that other reports need.

I'd suggest it be updated to

If you did not use AI to find the issue and are unsure whether it
qualifies, err on the side of reporting privately.  The security team
would rather triage a borderline report than miss a real vulnerability.
Reporting ordinary or AI discovered bugs to the security list however
....

Regards,

James
