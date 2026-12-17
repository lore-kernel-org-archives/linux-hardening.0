Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490836;
	b=wKsKLX+f+2LfpXJS42UH/E81WKXRFlHan0pMiWINNY+lurCZKvlwNhOtUjiRTem0UI5D
	 SxzLmKbZj93BdvzPZCIDfMpnLwOyrpSnTUXcfaDW6xeBlDqLPndxzm5CgFVLkl4Zz3dIa
	 zPtm9hqfwv1WZcc9W9psah4tVF+PbOzkag33eALIyzB5735DBckX3o/wWqGzQcf9AlDb6
	 rGjwV83+1kVUvAHYwJapsAHfGRnK8/zL4gp33jJ4dn8vv6pht2UAP58kdKj1f0WKfGHuG
	 vOh4V37PyJfxj5UMmQXBzOfOSO7flX2+bDRo4y2855ncO+sfweeeuWm+zHE+X8nl/+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490836;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mtCNMNe8sBOIW5Lor1cDm+fQgPrfLKySguP8dgkJo24=;
	b=ReYR+mGjeWWtvirqyle0dPf18pw3n+snX6mn3A3ezg0wTeSm6TJkJ0BjAjmr+e74EAmf
	 +tZchuvJyL3gErASIoTXyYyy5mXhtGtpyCKjef9BsifPMeMCWLh1LeY2ycVEqzoAqQ8NE
	 35nvaLrucasOx0b301Fqk7cmrF3+YBlfCUvu23Pwpekz/qcJZ2YQU4qB+ujEgB8PNOKPq
	 53qpN3EcWz7MqlsjIkGLB+qQ7e2k4zmpXrlSJ7EQIBvTw2GzaT1IUDWCjJtZOnzhIpYT9
	 o9AQNphqSuq4V+UkyQGWMcTCrhprJ19/9xt8aVcvuGl79cZbaQrof30ygyXACfSHg/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LS/zZRZt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7237C606A31D
	for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 07:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LS/zZRZt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69591F00936;
	Thu, 17 Dec 2026 07:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490835;
	bh=mtCNMNe8sBOIW5Lor1cDm+fQgPrfLKySguP8dgkJo24=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LS/zZRZtoRP5waXbCHtyfJN8GAR3jdRBR1bl31bHdXr0FrF2sA7PpCml11sEwYp8D
	 2+hmN1no0KEcCDRMHwNE7sVvmZI4N9k0D4dbsesXElkjVesUeyjWBpzWAkEHtlk4m5
	 CKJ/HzACVUU2UPkIWFjhtSOylCpWmq5Mo7SijY/1lCysAP0vmcKpdjBghqLOjLTx1f
	 uLvbraPK7MS3Kk8CY4cZvWWIXTE+XH/JiHvX6U8SWhCqzn3vVTEJEcpydFpEAjw7+G
	 +QWUng3nwmXELlJ5r1fZvtiUDwqWTqw/cX1jdEX19HqzA8JaWjeDcdPO8NwT6I9vM4
	 TAdlparG0GwMA==
Date: Wed, 16 Dec 2026 23:00:35 -0800
From: Kees Cook <kees@kernel.org>
To: David Malcolm <dmalcolm@redhat.com>
Cc: gcc-patches@gcc.gnu.org, linux-hardening@vger.kernel.org
Subject: Re: [PATCH v17 0/7] Introduce Kernel Control Flow Integrity ABI
 [PR107048]
Message-ID: <1797490566.b504503c22d6fa6e@kernel.org>
References: <20261005154028.out.839-kees@kernel.org>
 <3aaea3ab84c707c236b5012aebd4941dcfb96a20.camel@redhat.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3aaea3ab84c707c236b5012aebd4941dcfb96a20.camel@redhat.com>

On Tue, Dec 15, 2026 at 06:16:11PM -0500, David Malcolm wrote:
> I've had an AI agent build GCC RPMs with your kCFI v17 series as a
> COPR to make it easier for kernel people using Fedora to test it:

Oh, very cool! Thank you for doing this. :)

> It didn't quite apply cleanly to the latest gcc trunk FWIW, so I based
> it off of the October baseline.
> [...]
> Let me know if I messed anything up, and if/when you have a v18 you'd
> like me to build (though I'm about to disappear for the holidays).

v18 is out now[1], and applies cleanly to trunk again.

Enjoy the holidays!

-Kees

[1] https://lore.kernel.org/all/20261217065331.too.717-kees@kernel.org/

-- 
Kees Cook
