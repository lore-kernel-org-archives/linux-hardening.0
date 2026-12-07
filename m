Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667880;
	b=n5NOh4kYz1hXcL7R6eWZc5YUs/NrUh0QF37Sj2PGLByiu8Cj8lkYaZ++uI2yFOuL5YzW
	 ZsPximVre1xUfp6h+/NPycEtYq2AYFN0OigIgWe16wI6Zz9hh6PCjtdbyGixjNDZcp/DR
	 ttdECpwUySFfrKZrePpIRlFdPwNAW4OWu8ISSFuQpZ20kBQMe8eQ+9mX7yehXwzXoSply
	 Wd6HCk50ojBXVnoMD11NMouSOEFFOuL1x8PrwXgE+L2J3nzBjsjrZBEAXdlHKnJFTDY6D
	 CdItelRJ3D7FU3idVeRcBEr4SMtCmfepHlh9SdXFLkTkvaLSNTtqo7pSDq6j/oC6W8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667880;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1pE5ocm/kcJ233OhdwpsQ+ft+tqNoEB76RGmTolthFI=;
	b=G6vVnP7sLYr3ayJgYU+YtgAF9tDdck/iTXW+1D1MFB5x5WSLDGVEv9kkamzg6qdn87F5
	 +VIaCRsygmBnuyqS449Uc88r1XhLGPMWQXngoRvRkK9l+gPkE8ppzCRu4PLauMfbRhy1T
	 1HUrTHvdeYOtOqdVOXQcuXln0CfCUnWXUbsBYGj7hQnCB64xreDCYOj66Kl+h6FC35+zX
	 VWmwrw1q2x6IMG7cGpXeF4xyw0VWie1msHul9QGC18uzNnV4DzkYq86MGo6TnkXSzOPpW
	 jfABeyC/EyDHhh4PnNDYOkWFv61aEFaIg8UwXEWMI21PP5J3/LSylLmGRRP9xsgpECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4MEEAje;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE80606A682;
	Mon,  7 Dec 2026 18:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4MEEAje
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879631F00936;
	Mon,  7 Dec 2026 18:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667880;
	bh=1pE5ocm/kcJ233OhdwpsQ+ft+tqNoEB76RGmTolthFI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=h4MEEAjeUmanmIIin56Jw5QjdGQDQ2G8ATRPp+AuafIrKytlxaXA4y4I5fG/0mefe
	 vUaimewE2nlCSC8lK3jcef1ZoVSJdYrckD1dM4x6200fKu8z+Yoy9vGGti96sSaxPq
	 M4stSzw3KtdCj2urUPSGtD2KIeHqn5TsUg5Unn6S83lUqT2XStW3XlYGp1oFRc/H1n
	 siOAmaGl+uWLGFQpfuaMHw/pNGZV3Vp+22JbOb99gSaVX3MmzrzJTOGaotteR5NPH6
	 GlV8bIEUD3f3Ui1hWJTZfgGZMVnMsvHGkyTFYNJ12enZs63701cO+4lWV0wNZxXshp
	 U16el4kta1diA==
From: Brian Masney <masneyb@kernel.org>
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>, Ben Cressey <ben@cressey.dev>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
Subject: Re: [PATCH 00/11] clk: Set __counted_by counts before filling the
 arrays
Message-Id: <179666785718.22468.13806506557105409951.b4-ty@b4>
Date: Mon, 07 Dec 2026 13:24:17 -0500
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1900; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=xk3BneG8jBehn2FSQT8DGuNTcW5C2Knknxorv0ye4xc=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFfj4MlmI5HLBx4T6Xypzr9wJ+bnibFvTHoNpxW7l7y
 NoPGVHmHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAEzEo47hf+qmT3eW+tjyz7TK
 rLv85YfLzo3LqoxU3x7zOhiq9p/nlQsjw72L1RIODrcsG0V8pu9eOX+XKp/NppIgnpBNl3a/t+s
 vYAMA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Thu, 03 Dec 2026 16:15:38 -0800, Ben Cressey wrote:
> clk: Set __counted_by counts before filling the arrays
> 
> Ten clk drivers access an array annotated with __counted_by while its
> count is still zero. CONFIG_UBSAN_BOUNDS reports those accesses, and
> CONFIG_UBSAN_TRAP can stop the boot or the probe on them. In v7.4-rc5,
> this affects Clang 20 and 21, where CONFIG_CC_HAS_BROKEN_COUNTED_BY_REF
> keeps the flex allocators from setting the count. Nine of the drivers
> are also affected in older releases.
> 
> [...]

Applied, thanks!

[01/11] clk: anlogic: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/030c937f04ae
[02/11] clk: lmk04832: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/0afa6e042a3d
[03/11] clk: mmp: audio: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/596dbd3b9aff
[04/11] clk: sifive: prci: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/03055ff0c726
[05/11] clk: visconti: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/5dd7c951e1a2
[06/11] clk: clocking-wizard: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/a771252e184c
[07/11] clk: clps711x: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/5a066b745ef5
[08/11] clk: starfive: jh7100: Assign .num_reg before accessing .reg
        https://git.kernel.org/clk/linux/c/2d0f3d949796
[09/11] clk: bm1880: Size .hws by the highest clock id
        https://git.kernel.org/clk/linux/c/04141c525fce
[10/11] clk: bm1880: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/da3420a12bbb
[11/11] clk: zynqmp: Assign .num before accessing .hws
        https://git.kernel.org/clk/linux/c/c61eff6c2f1e

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

