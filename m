Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613745;
	b=DG/yF++urPSURgv8lJRKrU0qsvm4FAb240r2bpABXqqPGSu7UdP5qujR2FrfmAEquAkW
	 sT65ILSpEifkL/t/8a6tov7jBaofXKGBlov6HOiOVQr730CctO6Xb0Nb9z+HlFXL9gnD3
	 KZs5IMvNeGjMGe23SKzbXKp9qpSWWYVmBLxJZOl0/2mJZWRSHN0gys+IGJP1l3SPPU3dm
	 2qOOTQPA6vcl7+H88jIJd68e5Zgg8e+5OjVoDGM/WSz0RQcmSmchyu/gvNiu7+HeuwAzN
	 bRsqzuQuljWWeC2MA/TzB3sn7lU/4OzB21lNhpe6ssi0O81A71ULsudj1k+2QlULuDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613745;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bHrOF/s4EQD0hhdlRaQ/swlSFIUntqW8CK4q9KMbQhM=;
	b=jJAYDrTERcPDYkiVo4NU5nbOk5V/ZCYgjcrHvbmGjI65PDOp0Lv0s29VjwczkcCl467F
	 jEm25mJTE/GX8Kfq6eYMNy94gc0b0Q68ZxDOTG+NXPEhWZjbUlOVV6sr/ZUWk+kFmV3nm
	 ZbAW2woe//pAgQAgCcTKSqw2yA/j+iJOKLmo0ORkaSmLWR7czUWY6J5WyEaFDj7Y6h/mn
	 hHaWr/TTQWAso5g7y9R/2z2RYatteE5yChcoq80mIVL3OIYKwu+5Vj24AUt8kZ4dqs1xV
	 Vznuv/vpTk5wiXPxma852tupD+5Q9tawpZDwYIXvF3WKmW27JVQSUcnas2kRQMKnMtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z9Vq4172;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFAD606A331;
	Fri, 18 Dec 2026 17:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z9Vq4172
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42F931F000E4;
	Fri, 18 Dec 2026 17:09:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797613745;
	bh=bHrOF/s4EQD0hhdlRaQ/swlSFIUntqW8CK4q9KMbQhM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z9Vq41724Qro9tFEHxcT7jRGQmsxjoxSAMUD6H2ieP2ZyJ5wEQpi2MPhu5QdGWlIu
	 eK1tP/wxFDptVh37sX3w5ApkEB95ZFmJsqaYDrduX6jfoeSrx//ZW9jbR5fjC/ox6X
	 E8ucVlrIiXDK4YRUsB2ymqY3heHdPQYmKD6iXpu0=
Date: Fri, 18 Dec 2026 18:08:56 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Kees Cook <kees@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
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
Message-ID: <2026121810-moonlight-boring-2d5d@gregkh>
References: <20261217071707.2135364-1-kees@kernel.org>
 <20261218065325.7ab9ab02@kernel.org>
 <1797605928.daeec8eacec94cd0@kernel.org>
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
In-Reply-To: <1797605928.daeec8eacec94cd0@kernel.org>

On Fri, Dec 18, 2026 at 09:01:08AM -0800, Kees Cook wrote:
> On Fri, Dec 18, 2026 at 06:53:25AM -0800, Jakub Kicinski wrote:
> > <peanut gallery> Why not delete Google's entry completely? </>
> 
> That's how Greg did it for Oracle earlier this month, in 75220eba3399
> ("Documentation: embargoed-hardware-issues: remove Konrad from the
> document"): the line stays open until the company names somebody. I'm
> fine with dropping it instead, if folks prefer that.

Let's leave it as is to show that these companies have agreed from a
legal point of view to abide by these rules and participate in the
group, BUT do not actually have anyone assigned to do so.  That's a good
signal as to how they view these types of issues I think :)

thanks,

greg k-h
