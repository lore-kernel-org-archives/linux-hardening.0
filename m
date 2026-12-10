Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944858;
	b=CyoRrUttzItuAWWsy7UP+i8BFFvj81V0c88G7p8nqqU680MNzAtZ7g+KXAu9GdPj6gsG
	 K+fdMzzOVdzGajxvPY1N3Bf10RT4aH1oIXxnCPhkv3mUmO/Ri/g8rNY8LdRgatzVcHiOH
	 gUktYnXnKSU5box5o+OqzJp4k7DUAM1nS8E+ptfmutEHyaa0d95sBIx89rGJDhFHbt2/y
	 B9AZ7wX2WYu4D29uctql3QvVlGM22uZJvx3LDIGQccTTDU1HFxhlvL57xyQZZRrOrJJrv
	 qOYdxbrN418axnTo/GNd4Gq9Aj64alhtiPMNjgBJKVTa3iN1UbrB3wkmvhbLHQdYC6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944858;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=YI6yelpSr8/xWiH6ab/0BV2xzWUfCghKy7/Wm0N4vw4=;
	b=17owemeVTMm3gWZ131UuDlaEW79PI6nJ6MOGd7mYA/a4Ta9ZGqFkdXchf75ytC0gEQve
	 W/vdmK/yh2NsnRG1gQzh2pP9XC+VOtef9ChTnK5TY5/xaVi8Oe2mKLrcShlN67SRr4Pcl
	 IuzlY55Xog0q5qiu8dA8cHQm52QvIK3MdFo+IqlBZ/JUgveJJJbgiTYGSQfMOfAgWVE0Q
	 7+F8qz0C7Tr8+FLqM++vrZj2hTHyYM4mI5XaAeycDCgJNqyMfILdTWH4rWEdj8lanml8L
	 yeVKsx+Ftxdmr9LrAGRMBTG+e7568FdK0idIf+I5rZ4oxjCq5arfPxWgiBfvs9SPX3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3qxVGzq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E86606A31A;
	Thu, 10 Dec 2026 23:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3qxVGzq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C1771F0092B;
	Thu, 10 Dec 2026 23:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944857;
	bh=YI6yelpSr8/xWiH6ab/0BV2xzWUfCghKy7/Wm0N4vw4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O3qxVGzqXkTGEFf2CZNm9qXHRDudze54dqNTRFTEvvUoJ2ZKlmoE29NA9K5IXnlPe
	 e6oIUJvLfUNz933XoCG6op4Zk4ba6rcNXWPat2ol+0Ke6+SuinF/mYrepusH7368tC
	 euMm7MtJebEMBNP0soIoSI9mmcheNFfx+mv8YyjMKJsr0BkvawAAiWcJYtnBNYWHB2
	 aRG3CbJ0Pk4AZn4WZuYW+PylmlgR5tcsArmT8UxO9pmyN6WwUxO1GXfdVzCd9h03MX
	 EvXWUdSpnPqmX56HPW2kZXJONMq/cu7GSY0h+HHPX89ObG4NedhgwVOIHnFHZ/oz/L
	 RQVR+e29vysIQ==
Date: Thu, 10 Dec 2026 16:20:50 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Janne Grunau <j@jannau.net>
Cc: Nick Desaulniers <ndesaulniers@google.com>, Kees Cook <kees@kernel.org>,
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
Message-ID: <20261210232050.GA1837318@ax162>
References: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
 <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com>
 <20261209205805.GA795583@ax162>
 <20261210102848.GD998229@robin.jannau.net>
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
In-Reply-To: <20261210102848.GD998229@robin.jannau.net>

On Thu, Dec 10, 2026 at 11:28:48AM +0100, Janne Grunau wrote:
> On Wed, Dec 09, 2026 at 01:58:05PM -0700, Nathan Chancellor wrote:
> > On Wed, Dec 09, 2026 at 09:54:58AM -0800, Nick Desaulniers wrote:
> > > On Wed, Dec 9, 2026 at 6:37 AM Janne Grunau <j@jannau.net> wrote:
> > > >
> > > > rust-bindgen fails with "use of undeclared identifier" if the counter
> > > > field is declared after the field annotated with "__counted_by_ptr". This
> > > > became apparent after commit a1b818879100 ("iio: add __counted_by_ptr
> > > > attribute to channels in struct iio_dev") added
> > > > __counted_by_ptr(num_channels). The num_channels declaration follows
> > > > channels and results in following error:
> > > > ```
> > > > include/linux/iio/iio.h:663:56: error: use of undeclared identifier 'num_channels'
> > > > Unable to generate bindings: clang diagnosed error: include/linux/iio/iio.h:663:56:
> > > >     error: use of undeclared identifier 'num_channels'
> > > > ```
> > > >
> > > > This is not the only occurrence of __counted_by_ptr annotations followed
> > > > by the counter field declaration in include/linux/. Work around this by
> > > > expanding __counted_by_ptr only when __BINDGEN__ is not defined. Bindgen
> > > > does not seem to make use the attribute.
> > > >
> > > > Reported as bindgen issue in [1].
> > 
> > Yeah, it seems like bindgen would need to implement the equivalent of
> > '-fexperimental-late-parse-attributes' to make this work?
> 
> Passing '-fexperimental-late-parse-attributes' in bindgen's CFLAGS fixes
> the error already. 
> 
> This has the potential problem that CONFIG_CC_HAS_COUNTED_BY_PTR is
> based on the gcc/clang version but bindgen could use libclang < 22.1
> which doesn't support this.
> 
> For clang it's an non-issue as rust_is_available.sh ensures the version
> matches. For gcc we could add a check which requires bindgen using
> libclang 22.1 or later with gcc 16 and later but I'm not sure if that is
> too limiting.

That doesn't seem too limiting, as GCC < 16 won't have __counted_by_ptr
defined, which is the only case where this problem could be hit.

> Alternative would be to get bindgen's libclang version into Kconfig and
> make the CC_HAS_COUNTED_BY_PTR check for gcc + rust builds take it into
> account.

Yeah, maybe it should be renamed to TOOLCHAIN_HAS_COUNTED_BY_PTR and
include a !RUST || <compatible libclang expression>?

> In any case rust/Makefile needs to add
> '-fexperimental-late-parse-attributes' to bindgen's CFLAGS when using
> gcc-16.
> 
> I'll see what I come up with for v2.
> 
> I closed the bindgen issue as this is a kernel build system issue.

That said, I don't see this v1 as that much of a workaround since I
don't believe this affects ABI? Obviously we don't want to be sprinkling
!__BINDGEN__ everywhere, so a more robust long term solution is welcomed
but if that proves unfruitful (or we want something simple for
backporting), we could go with this in the meantime. Up to the RFL folks
though.

-- 
Cheers,
Nathan
