Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605607;
	b=zxu1nd910qowhqVu3/HKLoyNHQtLPe+NBxTTcoCGa/1fRZoCTX4mzauvqZ+exsCfm7tc
	 LBftdGN1vGi3+nvm+ONZPBzRhmHTI0R4+CBtzq3QZrLz+OA8rKwderDnDVVvFrQIeWdLW
	 ikRoFBObgGo0Ghwkb67Kag4/Z6214pzlFQ0n+S9veNpl7zFqspID4c3/lg3RN3ao6XDig
	 HRPG2COzlulZscV3XWrIH5NtPcWb+6YYCBlTiBXkW6APWR+mS0LJLVC0fnLWyy1rdNomr
	 N+rippzxPWU6wJrxov3me3/f9n1KnJYHQAMY66nyEUQK3C21syQcYT+Mgkm/Tm0dAFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605607;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HMdQXR1lhGrImG2KAd6EXgGI6upvE+fvZSYyXJmtILU=;
	b=xfiEc9A1na2Oyca5d8tKrWb3E/fcUkxSMsuqbqpZE1zooz+HgBb0UApaH5zhORTaurNE
	 EwkShzhjzndsKrbwwe/nUQrt4QPCS7WzujGas4Eg1WRLIjsksuDdtjivKS/LjPxDlQrBc
	 SZH5EK99i/qeFWnUtZuC6wg8NKiO+7FsCQDZcDlMIrAWYVMdT1X3MeRfQVJ5gFePzBPWW
	 9JkN+lQyDp/cckh8CGyvZSniMVXEn6cBFC9Mle9sbGxEKaHt+VhIke4BkWfATR9cb5sgr
	 lV+NAsvaab4SZULoscpADZTM/qhL9HpM25lCBpTPjglMqbIlyAK1T1+PAU7o9Lq/xjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMjXCcTI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFA8606A32D;
	Fri, 18 Dec 2026 14:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMjXCcTI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64DF31F000E4;
	Fri, 18 Dec 2026 14:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605606;
	bh=HMdQXR1lhGrImG2KAd6EXgGI6upvE+fvZSYyXJmtILU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FMjXCcTIWT8aGP1/1ee4z49eC80zQsumEpUZPv3kfMZRa5J84Dw+HLThLDU+neXpE
	 U/gdto/DopRAdUNb3KX1MSGp0WWtLLhkbeKT75UMy+Iwz+5dTNxf4bWKUIHMsi8z5f
	 7UPZHVO/j1mDugTTYo3feJ9Qqhke+gYi7qBssi6nnYEud4Aaedeapwn7pyaflvf2N/
	 Y/ao9OOhOvdrWwqA+L+WT2kBXv15TuLN860Idq3W6IwPWt82GQUkMt4i7UsJwLpMKt
	 gZBkNxtI1S4kqUkDoH/CKjafz2g6oNJNXY/px3XH+K2VdIoHVjdiuOrBLQfrdga5SN
	 i4WG3GhQnlDfg==
Date: Fri, 18 Dec 2026 06:53:25 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Kees Cook <kees@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Daniel Pereira
 <danielmaraboo@gmail.com>, Carlos Bilbao <carlos.bilbao@kernel.org>, Alex
 Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>, Chen-Yu Yeh
 <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Nick Desaulniers <ndesaulniers@google.com>,
 linux-hardening@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Dongliang Mu <dzm91@hust.edu.cn>,
 workflows@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Documentation: embargoed-hardware-issues.rst: Remove
 myself
Message-ID: <20261218065325.7ab9ab02@kernel.org>
In-Reply-To: <20261217071707.2135364-1-kees@kernel.org>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 23:24:46 -0800 Kees Cook wrote:
>    SUSE		Jiri Kosina <jkosina@suse.cz>
>  
> -  Google	Kees Cook <keescook@google.com>
> +  Google
>  

<peanut gallery> Why not delete Google's entry completely? </>
