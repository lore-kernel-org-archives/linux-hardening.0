Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493312;
	b=Hc45vdMKTgg+pQxQOMXnEhKz9y+9ypFgulI2Itka3MqHZHMv/KfgUW4a0OHr79RmRgAm
	 k+tnMJt9hZ1F7EeO3tn9QWczyCYdE8IjG6875UAGkrKiWUhGS8A/NrWRyFq1eLeqVUV9t
	 3jBrXjxwBzIvzNzkCtizaNZa/6JUOZVx1vZ+UOH3jBp0bBo0THM3diNGK2/kEXz8mutXQ
	 5M01Vi3/uHTFgBTIySn/esx8B2qqr7U9IRX/grP6De6yQtuG/9dsAQEjXoU/MIYdlKhVg
	 a8TI8Vie5H0wVrwqoKgedeXPWZGgsFOubqkIMJdOxKk092av2hhO9bCt8oJdpbia9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493312;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=utkie4CvMvvxGL3AF4jzbWJPUKtqCfgvG8i2GTksTo4=;
	b=GrBZbvvfYSu3rcWQU/y68O3xMoJMIUejc404fx47v64lHh997E5GE3+UB0DjGWnZ5++b
	 vZx0oALfkQBclXJiE69ng3g4WfAU9dTYJUM1mIMt25s9XYBlCcbv/2BCmZD+CNDEMFi0t
	 0mg/l21qeeHA8K1vIET2l/5p1iyirVMjEZPfJyPeQGwhKhB58V6dgDvhDSEyzP4SSJM1S
	 i9gqs2XXHQY5N0i6LUXiaY+x0myiWmvQohxeJK19rH1Jvwtj++rI7mI7HyedgWCB6KM9q
	 w2uZQr0LOoCWRW87Y1vU509PQ//F9GG/jRiDVPw6lCvJe3R22fjsFhZQYil/jS9ROyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TlHTB3EK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0654F606A31D;
	Thu, 17 Dec 2026 07:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TlHTB3EK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B04E1F00936;
	Thu, 17 Dec 2026 07:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797493311;
	bh=utkie4CvMvvxGL3AF4jzbWJPUKtqCfgvG8i2GTksTo4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TlHTB3EK1pvKKfs5pEbLvRfyy5J3qZxrd1IVhd+JwkY2X6QxFEFIrSRJI2JZ5R9Lk
	 V6WnwhdtDp3f268oLe9D2BpyyHn84hbG/TS9YTd2V+zgp+QqPRONu7l89I8LesCInX
	 WQvzATxnI/C+2wxeXPFGldEaIH3KH/l5Izdjm2Co=
Date: Thu, 17 Dec 2026 08:41:42 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Kees Cook <kees@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Daniel Pereira <danielmaraboo@gmail.com>,
	Carlos Bilbao <carlos.bilbao@kernel.org>,
	Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	linux-hardening@vger.kernel.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Dongliang Mu <dzm91@hust.edu.cn>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Documentation: embargoed-hardware-issues.rst: Remove
 myself
Message-ID: <2026121712-ardently-blighted-c1cc@gregkh>
References: <20261217071707.2135364-1-kees@kernel.org>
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
In-Reply-To: <20261217071707.2135364-1-kees@kernel.org>

On Wed, Dec 16, 2026 at 11:24:46PM -0800, Kees Cook wrote:
> Remove myself as Google's ambassador for embargoed hardware issues, also
> from the translations. Leave Google's entry empty until somebody else is
> named, as was just done for Oracle.
> 
> Signed-off-by: Kees Cook <kees@kernel.org>
> ---
>  Documentation/process/embargoed-hardware-issues.rst             | 2 +-
>  .../translations/pt_BR/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/sp_SP/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/zh_CN/process/embargoed-hardware-issues.rst    | 2 +-
>  .../translations/zh_TW/process/embargoed-hardware-issues.rst    | 2 +-
>  5 files changed, 5 insertions(+), 5 deletions(-)

As this is against a patch in the documentation tree, it should go
through that one:

Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

