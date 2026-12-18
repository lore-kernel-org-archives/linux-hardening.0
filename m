Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609496;
	b=exFYwB+xLTZkdlXNpjWHVqQhf9m5ALxd2TD8eXuR31qozq6GmMlNiisQtyl+lLgt/E9/
	 3QF6HwmeyRmzkJMA63utKF3A1KpGVH5GTURsGOqV45Yt4/hHsS5PE7/gcahB60fTM4Rrz
	 XDVU5l0T6nq/prFnkkuS5vQVZf8Cu0XEd3mIQO1KoNKhOrKWhqUzl3ZF3DPwkVKRgUBPI
	 jBsIfkyBrrvBxdIrwPyvbsRJiZGgM1YjevbPLJQq6HYLbnYIuFpIJxrqUvD+kxnyDlITp
	 wG3J1HGfJ/mdv5gLN2+PFoiuC0r8j178qGSgvhfYPGP4DwYe6IwjzkPNGbMqTVrhgoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609496;
	h=Received:DKIM-Signature:Date:From:To:CC:Subject:User-Agent:
	 In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=K7TF0Nhfo4x9S+kcVLAn+/M9HZsb4hSrJVXlCXme7Xg=;
	b=TgrPSP6bui85KwvFCxrdJG8q/77+hoEGuzAT6LVXNcrMNpOKEYuZ4y7q44jvw4TUOaif
	 Fqlz/IRcfRlLtdefV45E5Zpi+VxI5wvPT2KnF8f15EqNzuJYhF5d3W+jYdCpUnoeTJ+nw
	 WjiD7Xzk2FPS+cycmOZbkY3QK8hG2dgNbPg8U67RA5IjqfGwxCiYlprP5BE53FVOCpEuc
	 8TQsbIxUDV+oywW373jRZZaBHK2YoWsrJuzGVLQy9KLDclKKVDyiHioJSoXG9oodyYt+Q
	 URXQsR4jThDB/XVWMhfd5b3aqJh8LPvzyK8U3sa3Pu9PhSmAunAZvmwRPTjVG92zZaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSllWHCG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88073606A32E;
	Fri, 18 Dec 2026 15:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSllWHCG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265E31F000DB;
	Fri, 18 Dec 2026 15:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609496;
	bh=K7TF0Nhfo4x9S+kcVLAn+/M9HZsb4hSrJVXlCXme7Xg=;
	h=Date:From:To:CC:Subject:In-Reply-To:References;
	b=nSllWHCGzjj7OKh5e/tpxzb+zwSjY+jTo4B3YEeSdyRUnmGtWG3gdAtY2apXdpeLu
	 mWpFZqpFE4+SnedifczVQprN/5YsJpxtpZ7lD7cIIv/p2iRQaAwvHwKNakWsDrp0oC
	 f4Kx+bvTgEOoNaI/eZtrbl+NzbACRp25vGstMKamAEfYPSdWfwk9xtcqV/Agn5/nof
	 vxGR8svRsvw2tAJiIVnyNzjneOnwo6EmEzJkURLED2lsQs8VL/cYCMn2pRaWLg6j2q
	 ywkm+azT8grMzMeIioalCSxGDMeUtCBbvcwLYLMbCzZSqDbR5JEZ6iYfwelzhJTO5W
	 /ELy7l3x7DQDg==
Date: Fri, 18 Dec 2026 07:58:16 -0800
From: Kees Cook <kees@kernel.org>
To: Thorsten Leemhuis <thorsten@leemhuis.info>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 CVE Assignment Team <cve@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-hardening@vger.kernel.org
Subject: Re: [PATCH] docs: cve: Describe how security fixes reach users
User-Agent: K-9 Mail for Android
In-Reply-To: <5fa96a09-9004-4de5-894b-06a9e801e363@leemhuis.info>
References: <20261111014419.i.586-kees@kernel.org> <5fa96a09-9004-4de5-894b-06a9e801e363@leemhuis.info>
Message-ID: <8245B99C-779F-4C77-844C-DAE7BD258DA6@kernel.org>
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

On Wed, Nov 11, 2026 at 07:57:18AM +0100, Thorsten Leemhuis wrote:
> Not sure myself if I like the result=2E If you do and want to take it, l=
et
> me know, then I will polish it a bit more=2E

Sorry I got distracted; Yeah, I like it, especially the point that
staying current often gets you the fixes even before their CVEs are
published=2E Jon has already applied mine, though, so can you send yours
as a patch on top?

> Wondering if we should mention what "EOL" on kernel=2Eorg means -- and
> that some CVE fixes are not backported to older series

Yes, please add that, too=2E

Thanks!

-Kees

--=20
Kees Cook

--=20
Kees Cook
