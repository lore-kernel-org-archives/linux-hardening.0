Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618520;
	b=ikGd9II7CUVIl/0Fdwd8/8VmV1LKEvxnGzbLvBAvAqKXFh1sFeWssWtpE9nuDfzJ10j8
	 Qs9gAlQgTo2Gud2XjS0OajtOqp/xaSSE7yzDVju3sQfAxZnaJ8YqBOJtDQy5yb6+syHru
	 hpSfgtw5KN65WIVjYeBk37+DjNdCyX/rwrWmG3zTzi9e03x/JCrLg3YZt2B3SYA+n1yN3
	 nDDM9kylGyJCgquZrKYZxN9rMFWhu9mSMdYAxd8wMvd2WofOvoS9LD2KAVze6RUe8HHZg
	 jcGJc5Ptp6dlRfSOYDm0wB8GiPil3Ge68V3Clt6TEIYyeae2tpgzfm4mqXR4X4jC0lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618520;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1YE/NBAjqjNoQKM9QfAgOAvUzQYzdGHyrSLZpmRBwhE=;
	b=XCUd1qUs61nqLUV5khKh5g1d/1t6sxEFsMHrHWru7uMotxBN2Zw4TfdjxPxXorbnmFig
	 r54a0uzPR/VGB0UBj++7COwIq5WpmDoIr9IUnQD+JcNmicxfC2rDtXa7J7fTJN/GN659N
	 to1i+sBsUEwOFbMcEXqjvmfSHicbw+KvyU4WYvcU+s9M613owIrsnonaF0STbS0SYT4NM
	 r6RYQIIXEpa0Tpiz7hIhXv3/owk4jQ/2vM8DaJR7IDgK+AKWLwLf5H5nW61EAEFAAKN69
	 C8DM0bgA1I6sTqBDZRNK6eCvfs3MHh1wAX+w0j5GEDrXZ6AgWRfB7rvagL1jkeWy6iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAHSL2UI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A43D606A32D;
	Fri, 18 Dec 2026 18:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAHSL2UI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63E81F000D9;
	Fri, 18 Dec 2026 18:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618519;
	bh=1YE/NBAjqjNoQKM9QfAgOAvUzQYzdGHyrSLZpmRBwhE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bAHSL2UIsPRu90JOc2zA+K0DpbStqoKRh+v+wvfVEcbwS5l/MSET80I1828iyLWzR
	 /qw8iYRRYlkuUeX2G3QEx3bWcDpM6hk4gq4Dv2nOmYGz+Klx25GwAAxWETDQT89yXu
	 1OLV1GZG/UheVU9RRuy39umcxztanqjMz8GKbzlqM/GBlzbdb4CcLjwff0tpLM64Xm
	 IpqtrHwdOlnWwfDDzwFnsc6MKvMEFCAR5lKvNstlUBwkfa8knCedNmDsgHC8xEgfCD
	 j+9xY4dN0j7H4jpmJd+lmjUGYNIlQJvTwCQolRQ+bmMNd/iksBMp0mYz1w1RiWRzYD
	 FAdsiBtTdzr5Q==
Date: Fri, 18 Dec 2026 10:28:39 -0800
From: Kees Cook <kees@kernel.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH] lkdtm/bugs: combine allocations with kzalloc_flex
Message-ID: <1797489676.6da2ca62b54a64ad@kernel.org>
References: <20260317031559.93544-1-rosenp@gmail.com>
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
In-Reply-To: <20260317031559.93544-1-rosenp@gmail.com>

On Mon, Mar 16, 2026 at 08:15:59PM -0700, Rosen Penev wrote:
> Avoid a separate kzalloc_objs call and just use a flexible array member
> to do so. Simplifies allocation.

Sorry for the slow reply! The separate allocation is the point here:
PTR_BOUNDS checks that __counted_by_ptr() works, and that needs a pointer
member. Flexible arrays have their own test already, FAM_BOUNDS. So I'd
like to leave this one as it is.

-Kees

-- 
Kees Cook
