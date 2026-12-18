Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603642;
	b=yA6oI2w98topAR1lJ8h89teHQxM/4cF38GpVUlOhiSKtinlnNqmmov8Vob93HVJKJzvH
	 zk/SlfYxcSW+K27Rt8Twj+jOD07WTpt7PcG+S5ou/tlVkicq/pCJyEbdVHMrRFCkY0QzX
	 QaiPtgHlDWaOaYvT6Zk//SoUs0ZytiFdAiWmSw5YdzByz1iUWmQ8CuOHmfDD6WIoeh+wp
	 3clQFFubOQx08PemUkFQAkBDmEUkymfCfjMRb4VhclW7wvoaLp59uGWTXxx6RtJQ6mhDr
	 HYegiJzGX7GkjQt+pcnXZKagUhsA4DcgsugZCSWozGwzerrDDSYrS/VAETQZnv8306Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603642;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=/taDzTg1byPTJzDq/8if+TzHLgBRuPnV3GytO7hQeyY=;
	b=nz/WhvDEflUVJgEmnrgF7EeeNEFhmWCovBwEzMsWMJK1OwO/Z2P5J3GydwI4aLRbc5Qr
	 Up5tD9WWSFuWOid84GBeVpQdLlrg0FKmOYnuylUQ28gfcC3s3HPXFA8R4ki2s2dzEW93J
	 asXCcnaWbWH/BNSHDjSpUizzR0uA+gp5HBJqOT7XSPuKcw19zV3PsyoDhOj7rmLT+98os
	 BtStVR9fi48Y8NAxwubKB4ysp8fe7+aiAqxI2akXMhOrxo/paXeHH/Ouh2U1gRnJim4SI
	 7KUrzWY3437bRa5T48PCEt8/m+5/Mc4gbhHtlVoF6lXdhjXVpshl5+E02s0MDo6YSEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=UAzna2KX;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D71A606A32D;
	Fri, 18 Dec 2026 14:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D71A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=UAzna2KX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1797603640;
	bh=Zh5coVEeuZ2KGU+R1H4bZOggzxFiFvEladbMqR8MdF8=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=UAzna2KXoju9Ok6hA1sPvE6sTUy6Jfxvr5Pg7iepln5rgcq5m6jBZahn2/1FHtaIa
	 zRAF1DQrc0Ske9vUQv3+PVxGI6zl/9yyxMTuImV2hxrZN24BofcEmJ454j2ndF2h9x
	 ctTy1AGWeVJFUVtIc33qgOfIkd2JKpmJXr850RiI=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 904BC1C03B9;
	Fri, 18 Dec 2026 09:20:40 -0500 (EST)
Message-ID: <e7a83b4aa7fc5b1e5afd1e843e88a7a89f163836.camel@HansenPartnership.com>
Subject: Re: [PATCH] docs: security-bugs: ask for a fix up front for
 AI-found bugs
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Willy Tarreau <w@1wt.eu>
Cc: Kees Cook <kees@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Jonathan Corbet	 <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap	 <rdunlap@infradead.org>,
 Security Officers <security@kernel.org>, 	workflows@vger.kernel.org,
 linux-doc@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-hardening@vger.kernel.org
Date: Fri, 18 Dec 2026 09:20:40 -0500
In-Reply-To: <ayTS-NyB55ZbrMld@1wt.eu>
References: <20261217050604.i.756-kees@kernel.org>
	 <5d73642da7663c7c91c99cab84b6e2876126b10a.camel@HansenPartnership.com>
	 <ayTS-NyB55ZbrMld@1wt.eu>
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

On Fri, 2026-12-18 at 07:30 +0100, Willy Tarreau wrote:
> On Thu, Dec 17, 2026 at 08:12:40AM -0500, James Bottomley wrote:
[...]
> > > If you are unsure whether an issue qualifies, err on the side of
> > > reporting privately: the security team would rather triage a
> > > borderline report than miss a real vulnerability.=C2=A0 Reporting
> > > ordinary bugs to the security list, however, does not make them
> > > move faster and consumes triage capacity that other reports need.
> >=20
> > I'd suggest it be updated to
> >=20
> > If you did not use AI to find the issue and are unsure whether it
> > qualifies, err on the side of reporting privately.=C2=A0 The security
> > team would rather triage a borderline report than miss a real
> > vulnerability.  Reporting ordinary or AI discovered bugs to the
> > security list however ....
>=20
> Good catch James, that could indeed be one source of possible
> contradiction. I had tested the doc rules through 3 different LLMs
> with dummy reports to verify they would understand the expected
> instructions but this one could definitely be one which could fail in
> other situations and trigger extra private reports for no reason.

Actually, I was more doing it for humans than AI.  When there's
ambiguity like this, human nature causes us to construe it in a way
that supports our desired outcome (in this case discovering a bug so
serious it has to be reported only to a closed list).  So a human
driving AI discovery could take that paragraph as support for reporting
to the security list in spite of the updated preceding paragraphs
because they think the bug is "too important".

Regards,

James
