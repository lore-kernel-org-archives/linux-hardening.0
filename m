Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678153;
	b=wizuf+FOoeMRu27Cg8E4ij414uyTMFAhhllrY2ipUs3RL8oG0FkL1Ccy0QkodmYklHp8
	 MXv84GA7CZjVKQhJUNN1fAl/OsWdQjeh4mevVD0Vjre5GRCZv2uCiBg7XcGtGWCnbGzca
	 a0oJ/wlrnVdtEn0GXsw8jMLpjwkj1ANWQQNd6rtTiMiMfL8EHkHzA5hgX5+xFac6uXKWc
	 pvuccz4g4PvYmD8XoeC+FhN7Ru8Kj01cu4gIcohRqTdlUhz5RV505aL0msDyIt/Q/vJDO
	 JykBfY9dtUsfZ2P2ii6eIRvMOTKiEfwVwE5784Q2iTjL3Atx6fhi8kpjkstgJX3oIKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678153;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ArhrhKQZhmZV/b7V+vc0zXQygdHL/iMqndWzCyNS63w=;
	b=RsOd2+k4E088oc1kFLUI1SqYFXUE7R3P3vgsqNcfYK/wNie+3gvus/wsBrSijLx280Mc
	 VmuZnx+J43EZMsZrvS4/PJJ4MTFDtuorv9h407n1oXfalggDQTqt/kSQy7H4VXPrQzzI/
	 7/njs3qTvvtHXnUcfLQVSwqLV0aBJw1V0Q9ZUmBIjOXAbh6InZH0IOLfHfWlBzDuDgNzs
	 HEpzIbR5HLXeH8iZBkwjKUnlMDNf/3cAod9d7ojaGeLFL2yPX5HcKjmiMYcNLZdyGkEXj
	 kZWsaTKmO/7rEar5gWNQY1UkMKpaWvnsqvuHSt2lkbdMFhGhx3whmpgNZY8k+971ThQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ka6FgWIe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEAF0606A31C;
	Mon,  7 Dec 2026 21:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ka6FgWIe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DD371F00936;
	Mon,  7 Dec 2026 21:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678153;
	bh=ArhrhKQZhmZV/b7V+vc0zXQygdHL/iMqndWzCyNS63w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ka6FgWIelIpYwQSXJfrxvegV/CsVSxsGFnDVUGkv0ZjSHUroFtFmbrPxACQRuVwv+
	 9qdCYtjIu0owRlIga8UmnERtj9ySmD+gKdqKoVY2E6KCyD4AbhXrfVOKtAM/3UV6HJ
	 tvNT1tyglvMScNc5NURqbgN/O3nO78j4fgn4ksohfom0wwDZDm/su+6boLiIgSH2AC
	 EKnuagmv8Phwg558NuP3tHpu/jX72dFSM+YSAmYmhf1Zqfm3kFSAhGZZv+gW7vNeDl
	 hh7hbL/orEYAHtAgDOY8EahaD7nWcj0xbEtMgB2np3tcI+xLH7N515q+QbJhTJt4te
	 aZS3+KPzWNmeQ==
Date: Mon, 7 Dec 2026 21:15:51 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Anggara Putra <anggaraputra87.ap@gmail.com>
Cc: netdev@vger.kernel.org, linux-hardening@vger.kernel.org
Subject: Re: [PATCH net-next v2 RESEND] net: tcp: Mark TCP-AO key derivation
 labels as nonstrings
Message-ID: <20261207211551.GE1010416@google.com>
References: <CALo22m1gHimbHb+-cf+C3ZfMszTssCNwAOfZpq-buE_w8tNeYw@mail.gmail.com>
 <CALo22m2RcSLLg7iB6F_07SdgGZ10uuXSL_pGKs1crM3VMEW+MA@mail.gmail.com>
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
In-Reply-To: <CALo22m2RcSLLg7iB6F_07SdgGZ10uuXSL_pGKs1crM3VMEW+MA@mail.gmail.com>

On Sun, Dec 06, 2026 at 05:22:38AM -0800, Anggara Putra wrote:
> The IPv4 and IPv6 TCP-AO key derivation inputs each contain the
> six-byte RFC 5926 label. The protocol uses all six bytes and does
> not include a terminating NUL.
> 
> The kernel build currently suppresses GCC's
> -Wunterminated-string-initialization warning. Enabling it flags both
> label initializers. Mark the fields as __nonstring to document their
> fixed width and avoid those warnings when the check is enabled.
> The existing inputs are correct and their bytes do not change.
> 
> OpenAI Codex assisted with the patch, commit message, and local tests
> using the public KSPP compiler diagnostics.
> 
> Link: https://github.com/KSPP/linux/issues/382
> Link: https://github.com/KSPP/linux/issues/383
> Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>

Reviewed-by: Eric Biggers <ebiggers@kernel.org>

- Eric
