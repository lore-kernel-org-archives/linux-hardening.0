Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618944;
	b=x38Nf9TydbB17U98f5M+m4pTU51LTpF5Kir4U4+jG6ogT1UqruiVYyMwCMhGqEMfk75q
	 BdBPt645EfVBnoEOg90upCsiUa9OVngqfT14PgXt+bNNMDA0zQsc7J0kuCNWc0AhoTCYH
	 3lLcyOEZg5JPAHdDSr7vi6JA5cuL4NtLJOXtThz0boEzUo809EZOR6ippExZgrhSPIinl
	 fkGxKRyDaUA8mIvDPgRCduTgiatIDCBhXt0k+1ckooPx4yQ7CmPgklC3vCWaia1ewRjiG
	 ApVl+iowiTT5eXE8AYu5vC0WAlYUq/9FqD+mxqtjMnaRxv5xAHrC75SAJBoqCoPfSEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618944;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V5BLerCb964UPAOONMt7E+5ogE5KzqUga/BdWfvUqso=;
	b=Kf6/lL4x3s/Bqr0gYGKLSyITKYTk4oQqdxaQkMNWP3H/O5NYdF93GqiDeXlXXzKW+6Jn
	 KLfzDfMVDyg3qEqHD+IaSnIxJc6BoYCp5AWFxk/IPZk0WLYCHg4cEycXduE2Im9ipGNvc
	 QChksGDkjLd3fHGd1YDjLBqWWQjSkohHdnEtBzyTzJAvoqUGoscrnNOyeMp1zi9xKeRS9
	 xJ3lWVs/+sKUHOsBQmcIcFZ/T17rTOMD49Ld7pYOIm8GAZnNckfXzhYAH4ovd+5OqSHU5
	 Up8E3LZRNPCAB0DnljKkf0lbEOJbjTAVnD+rcFcLWUHd/XO6vcOcf9satMSYWRrMzsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3Lkmnqx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E53606A32D;
	Fri, 18 Dec 2026 18:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3Lkmnqx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9D21F000D9;
	Fri, 18 Dec 2026 18:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618944;
	bh=V5BLerCb964UPAOONMt7E+5ogE5KzqUga/BdWfvUqso=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A3Lkmnqx9x0ULNJypYfnokiML3Gz+OH85wfKqkza5iKEz0DKcMi184FVZapwbYutP
	 QjKnL1j98Ens/WJe08ds2YcePrOJI/3urwjmoRpyNUm8VGFzOA2peVgQn6qpFabSfV
	 2fhCQhSFT0eLp/YGVJXHLlHpJIGDS4ou7VSrf0x1faUjsTVGOjWxzzj/L8LjmEyf/D
	 iSyg2CnNMEuTCvfozJvTyb4eDqSY8kMlpb6KSHCc5ozpNExaJujEw4XJQzObKfLum3
	 sgQXdazsXk4sbdaPg575xFP5QSAhGZ/bcv+YiqjOqwCD0tSrgMzjSesUTP/NqO3eII
	 Cqf3ELX06njoQ==
Date: Fri, 18 Dec 2026 10:35:43 -0800
From: Kees Cook <kees@kernel.org>
To: Iurii Trukhin <yuri@trukhin.com>
Cc: Alejandro Colomar <alx+linux-hardening@kernel.org>,
	Andy Whitcroft <apw@canonical.com>, Joe Perches <joe@perches.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] checkpatch: add vmalloc() and vzalloc() to alloc with
 multiplies check
Message-ID: <1797502807.108f731726a44d81@kernel.org>
References: <CAOx7e9K707oLMN94TC=FBBZYKnwACsN-8mDVjsL+N+BBCmWTOA@mail.gmail.com>
 <atXD1bP8NqDfnaoE@debian>
 <CAOx7e9J=HPvJem1fcD6coi=wQeBLUzsGiuAyLWToq0y3aqeh0w@mail.gmail.com>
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
In-Reply-To: <CAOx7e9J=HPvJem1fcD6coi=wQeBLUzsGiuAyLWToq0y3aqeh0w@mail.gmail.com>

On Mon, Oct 19, 2026 at 02:30:08AM -0700, Iurii Trukhin wrote:
> Kees, would you prefer the typeof() change here or as a follow-up?

Neither, I think: kmalloc_objs() and friends take a variable or a type,
and use typeof() themselves. So "*p" and "typeof(*p)" are the same there,
and your v2 doesn't need to wait for that.

-Kees

-- 
Kees Cook
