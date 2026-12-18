Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580006;
	b=Phr0yGx0/8cZBKfg7ochnC4jEy/3QIHrzzU2oG13yu0/AxuBLl0M54rDZ9b9DqpOVpU9
	 5sZm454DBVaSL8DJktV/GJ+8E2vQL8WVmou35q+ztSb/rB46DbKGkDzrOpaW9KjCqc4uo
	 aSPe68VHqxmEH/TgdALt/vGgLkrR2HXQYoGyyPK1KnSD2AOz1dIH32T6YDnx9QuB5bszJ
	 1tKVOXDh0ZDHLFH9Gb/aCh/kJ5YIKCTE/wvxgYM6/x4fsECsrjOX1bnymTr5dI8Ce5CY+
	 QghEVHLW678PATdnpJW7bgAUtkoLdAgmS8MilTotmrisM4hyURU4YxxO1Kpz6vfjcDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580006;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Yhd2UXwZTbypbpH56GtGTKyXygOch3KOC4wQ4J4Y7LA=;
	b=L/s9INbrz4EnFKFr4fRHMTkFzrxROF83wOd4t/OtWV8SU3UpTDreAug02Ukb1yKVarlx
	 kQcHJgt1gxQESKi55ZQszn1sGm2RmUHl0m2qqFptWh1e14JxqxKGwW49uELdFEqdu3Vaz
	 lmbSKVm+O1XQiA8i+YGv50Pfa1g/Sp/C1bEroG3TLtpzwyMwcwRCN7U8tfwSY7ozEbIdM
	 KDKaoddHeL6zf+L9aTlX9Xo6Y91vLvmsMVPCZTVBkRM3yEh0zUNmxVgm30Lw0oSNUbI6e
	 2zDZc2Au0tXMMLipGw5oF7Ur3HxSwYCwE8J7I6E8mO6drvqQMsO9zcVvfWVkoBF8ZdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vcG2M2ib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309B0606A683
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 07:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vcG2M2ib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A8961F000DD;
	Fri, 18 Dec 2026 07:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797580005;
	bh=Yhd2UXwZTbypbpH56GtGTKyXygOch3KOC4wQ4J4Y7LA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=vcG2M2ibz0JJudo+3Q/JwODpWnL1Wmw/TXnsHVOxTVAf2j6eVWzRI056dCXN17L9N
	 dPo49dYo0A39ey+Z436TMy4KUmBxFJmxkpZnMLzqkyPXEjRLI6kn6w7+Y6F69WHoyW
	 ZNTejL4A1drnKOVngzdSe67xG3LtJ4cKwGwRIR0E=
Date: Fri, 18 Dec 2026 08:43:44 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Luis =?iso-8859-1?Q?Ot=E1vio?= <roberdoogarcia@gmail.com>
Cc: linux-hardening@vger.kernel.org
Subject: Re: [DISCUSSION] Reducing Ring 0 attack surface via userspace
 isolation in the age of automated bug finding
Message-ID: <2026121800-stumble-prism-f9f4@gregkh>
References: <CAC24RN0B3KAXfuW2mRzw9rSDovJQqae4kQ8MW-0fYJ6mTQ=Mww@mail.gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAC24RN0B3KAXfuW2mRzw9rSDovJQqae4kQ8MW-0fYJ6mTQ=Mww@mail.gmail.com>

On Fri, Dec 18, 2026 at 01:08:09AM -0300, Luis Otávio wrote:
> For legacy device drivers or obscure filesystems that still have niche
> users, is migrating them to userspace frameworks (such as UIO/VFIO or
> FUSE) seen as a viable hardening strategy rather than outright
> removal?

Sure, but if you don't have the hardware or filesystem on your system,
the code for them will not be loaded and so the kernel code isn't a real
issue at that point in time, right?  So what exactly would this help
with?

That being said, please feel free to move some of those "old"
filesystems to fuse and maybe to UIO, but that requires some userspace
code and maybe api changes for the users, so be careful to not break
existing systems.

good luck!

greg k-h
