Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849893;
	b=1XREBNCRqlc9y+zQYPcyzkiil4/M3JwAO+B5FNjSl22XBUJEwaW7iAe5DBivtBw7OxUN
	 KYxCiC0sS1qWnR+VaEAsMnVmUOVXz1m6KWplHR3xaUND5WsKnzN5CrhFWTKOtSqth4gnq
	 A0nvzm4hhTtvuRJfBrCWXrQwaqEIeJpCFv58f5dBEQ+0EYrig6MJ7J9oKOGYzI4zHZ9/2
	 8cAM7C5zCDxTzUiXicR1qCZ2gwhveSWmpZvoS3EUOVzcN8BqPt2fs4yZUWTZa2KAfb+1P
	 FAVmAS60Y8INenKWUlOH1axfa7MlGC/EhQUpIEHO2afZ1m2i9lCkjOiHZqCJ1bm790g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849893;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=QuKg8qZHQyU/BPFqxUa5pCR0SaSrIaeCdpkm4tSCDCY=;
	b=maH5vR6EkWoaSn3JvXCqnlczW+zcHM2J7r85T0axuREnPandJCmDdWjGpIoz7pw/gfnz
	 gRoZBwBg5Fvl7r4fbQXfEXrA267eeFY3OiPaLeIy4uAxjuo+YhUOp7tiAkRobrEqvnvIs
	 uSNDk6+Zx3qf6urzTHKu+NczhKNiEuuYhyN3Kzz7I8AzY0VvTloa1JHKMe1n3mlKv7wHs
	 QIhn9dox0bOc1AwQlYNVXXuZjIzDO2oYFxe5qmWfByVgqlnI6/q+BWYEVKDa2o88vbB63
	 0g9TYPgpv4KJF3IAzmGR6Aqc5hYVQOGCkzzEzom5sBqf2jA34WngWCj+pat3zBcLohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjSUvySB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09C3606A31A;
	Wed,  9 Dec 2026 20:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjSUvySB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047581F00936;
	Wed,  9 Dec 2026 20:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849892;
	bh=QuKg8qZHQyU/BPFqxUa5pCR0SaSrIaeCdpkm4tSCDCY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WjSUvySBU4y6fyZY9b2oSnrbTQKU9ow/5lcIE4zwOywoGHGUxbHKTweADgmZjZUEQ
	 Loa6uE8QiFSPXjdXF6YEi6HaXQJTIme1la5iX8dDJTflpgTetXVPPWf5u/lIsn/Fdt
	 4SBPtJDY0UyE1aB67P7ORLLJ3DhQQs00oqYSwTTRg7S1CSkrNdmxEdxBmVmKNDRdKS
	 mfJBnevFdqkeYTJR3Mb5duFo8VchtPNeN//5CMCOUNW036QuRp9gxqQYQi/OgXhThz
	 DoGJyEaDhvrrjkWF/xcccbZR+VlS0/a198JVuXFsNJS38DFhlRHfkFo4eXQixxfr6a
	 r3vXYput0svSQ==
Date: Wed, 9 Dec 2026 13:58:05 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: Janne Grunau <j@jannau.net>, Kees Cook <kees@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org, rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] compiler_types: Disable __counted_by_ptr for bindgen
Message-ID: <20261209205805.GA795583@ax162>
References: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
 <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com>

On Wed, Dec 09, 2026 at 09:54:58AM -0800, Nick Desaulniers wrote:
> On Wed, Dec 9, 2026 at 6:37 AM Janne Grunau <j@jannau.net> wrote:
> >
> > rust-bindgen fails with "use of undeclared identifier" if the counter
> > field is declared after the field annotated with "__counted_by_ptr". This
> > became apparent after commit a1b818879100 ("iio: add __counted_by_ptr
> > attribute to channels in struct iio_dev") added
> > __counted_by_ptr(num_channels). The num_channels declaration follows
> > channels and results in following error:
> > ```
> > include/linux/iio/iio.h:663:56: error: use of undeclared identifier 'num_channels'
> > Unable to generate bindings: clang diagnosed error: include/linux/iio/iio.h:663:56:
> >     error: use of undeclared identifier 'num_channels'
> > ```
> >
> > This is not the only occurrence of __counted_by_ptr annotations followed
> > by the counter field declaration in include/linux/. Work around this by
> > expanding __counted_by_ptr only when __BINDGEN__ is not defined. Bindgen
> > does not seem to make use the attribute.
> >
> > Reported as bindgen issue in [1].

Yeah, it seems like bindgen would need to implement the equivalent of
'-fexperimental-late-parse-attributes' to make this work?

> > Link: https://github.com/rust-lang/rust-bindgen/issues/3570 [1]
> > Fixes: 150a04d817d8 ("compiler_types.h: Attributes: Add __counted_by_ptr macro")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Janne Grunau <j@jannau.net>
> > ---
> > This seems to be the least obtrusive workaround for the bindgen issue.
> > If __counted_by_ptr had a #ifndef guard it would be possible to override
> > it without source code modifications with `-D'__counted_by_ptr(x)='` in
> > bindgen's CFLAGS.
> >
> > This currently not a problem since the problematic pattern is not used
> > in any of the headers bindings are generated for. There are downstream
> > drivers which use bindings from linux/iio/iio.h and there have been iio
> > related changes submitted to rust-for-linux recently.
> > ---
> >  include/linux/compiler_types.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/include/linux/compiler_types.h b/include/linux/compiler_types.h
> > index c5921f139007..99c1c24e03b2 100644
> > --- a/include/linux/compiler_types.h
> > +++ b/include/linux/compiler_types.h
> > @@ -388,7 +388,7 @@ struct ftrace_likely_data {
> >   *   gcc: https://gcc.gnu.org/pipermail/gcc-patches/2025-April/681727.html
> >   * clang: https://clang.llvm.org/docs/AttributeReference.html#counted-by-counted-by-or-null-sized-by-sized-by-or-null
> >   */
> > -#ifdef CONFIG_CC_HAS_COUNTED_BY_PTR
> > +#if defined(CONFIG_CC_HAS_COUNTED_BY_PTR) && !defined(__BINDGEN__)
> 
> Why aren't these guarded by a __has_attribute guard?  (Guessing the
> kconfig check guards buggy initial implementations?)

Because there is no way for __has_attribute to probe whether or not
__counted_by__ supports both pointer and flexible array members or just
FAMs unfortunately.

> >  #define __counted_by_ptr(member)       __attribute__((__counted_by__(member)))

-- 
Cheers,
Nathan
