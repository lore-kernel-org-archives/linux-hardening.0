Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761306;
	b=m4pqzPAfudBFqBnd0YdCmKD2ohA/WTKSvX0zD6AwBIXIooOOG4YGPKHHv+kk7pzazq7i
	 EKyumXDkgAV5tBNMArd2v+ozemhcnE680NTt1Wi6efmjayCDNpInhln0Yt8LFnjXm59sB
	 5IKRqDRS7IfX2adr2d0pntZ+4gKfJ0+0ol+A358jlwcWewidruBfCGCl9u/zm13SaIKrV
	 +rPnCk0/kOSD/9Psp8gFtM3+IImRhHCmUwQUXxQ/3OXqoMNYUgDxX61WGVr+LZwpdrT+X
	 qL64sQUebhSAPzOuhj6dNH0ljFUnqe2mtE+YqGybkZIoB/TFlb9Q7DfTk0jR3Np/djQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761306;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=TMOx4BkP47SZWwFKFRyMz2TgPWzLbn3tT4ylW6LxSuQ=;
	b=jG5MHKZcYGXi1VRUcixtBaBPaylTSrDAZpKgifJ91VJf2RB1nZRgv2jHyDsDtKJNx0b6
	 uH4OqZdIaArk1X04YmsaDTkWhhwMabwCywpoNvqr1bqqEKxnbNBE3wnSFA9iAN3bliBgX
	 cgtrGhYnTcX9iohJWXsjaLkZOB5+80zrFsFtSQ3fv9XrEz+k7Ltt9L3rE/CbJ1+uZ7Cmo
	 GE7cYwYhNb66ROWslZdaFwyi0YbMe/IuOt7S3J5gnG71I/Ftva8JV3bQTNm0+xMTsFWUu
	 xz//5pm/Ll76NnRIddJufJ0KtVhTurCODb0Jj5bPMIb3eFhrzrX+v0LhnxHzFfcs0Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfiFBIRU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939D9606A332
	for <linux-hardening@vger.kernel.org>; Sun, 20 Dec 2026 10:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfiFBIRU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5321F000DB;
	Sun, 20 Dec 2026 10:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761306;
	bh=TMOx4BkP47SZWwFKFRyMz2TgPWzLbn3tT4ylW6LxSuQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=KfiFBIRUuPunsQHqap/tDXV6VYw4Uloh0KOTUZsKAPKGzdLz5r89h9juGNcdc8r2I
	 AcUKj8ialQjDQWvrwDT+fhyZp+wnUVe2DNop9O+68ccD+xfkLqeeCs61yBp8SlaQCT
	 CYG9ybiKWTvOSzDwmfnGH8ZapouvlE5ItG+Wn4oQwT6vRpUjqdJH0l8UUZLcd7St1L
	 lHR8/WFM3hlieJ//gHAZhIgmZtHPbNs/MV7qNhpDybzCftgIjAgxth73drm/l/HiIA
	 +UwSr5O1KkaLmarqPhKWolFd0jYzVLOEYS/fpmiFMzn9LozJK3yDETYWouY8ECeAdO
	 Rq+fo4MaiIxhg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id D74F01980047;
	Sun, 20 Dec 2026 05:08:23 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Sun, 20 Dec 2026 05:08:23 -0500
X-ME-Sender: <xms:Fakna5Ntv0Y80eCbBaVGn1-HLNCb4ZsqvZUGL89r-WcrfyJ8NWSPuA>
    <xme:Fakna2yNBnVQtnGIQItBWqHVJI49r7MdKAIezlg75ExUoNM9KwV92rsiotZfyoZKS
    5dc1QB3MTd-xJChO95V9Y-0pq_IIqyH_TV-ATgKtEP9Y3r1bvderoNq>
X-ME-Proxy-Cause: dmFkZTFs2QFj4D7Wlzu0VRSaS9uYnIhUaJK3ru+Qt0lBTDtaK6iSSFKGfCyKSFWPtggPx+
    aSJAUpM2WU6e2MZDuUp/ij7zbJuLGRKS9AVXG1ceTSnbpO7CEWY0r8Rl4OhLdl5skFjSuQ
    GWlEMNcDozRfjD2PhWgmW0f9854MQl+dgZtEXwQmoQcIx6Nwaa/EjkjTXJ1ztG1eRXUfOc
    1ePSKJRn22tIxA0CHl51RsmH3Cx1RIsyH8JLuSS0v/bunoYcZgP5YQ6imcCM+3Z2W6k9wH
    Imv53TS7+01uD3JPRre/y5+7xZw7+lshhRinGP+QWTePJHCPAIWkVpjnF9qjetxVTLVfm6
    TzvSY0Qwdr81JNLshIoeR+zHGj3MrNfAyacl8JzasTITkLw044AFbxPEcYFXM8QkV/sfn1
    ZSm3UqapEsRKsfI+b1UBph3IZqhxzKvhBny0nLb2ZAPLdQ/s3t7WPnyy2G7tdPO2+VT7oK
    FQgrNhWKTXKRf/RE0Ls6O2ot6We0sJRzpsqxFb4hDrqDWPOoLl47aTy77uUKsYvMPrCa95
    BObmFV8tOgolweBfh21VDVAd6qR2DlMS27NsfTvCZ/YXqqlyU3D2BONYh34O1O6d7oAvSv
    zPE3ykiIHdUxwpzrl9BY9okPu9z/6M9yGNz13Re7Vct0zupUrtMvp26EZRvA
X-ME-Proxy: <xmx:F6kna_yO3XsKk6gdcnoc-D_rJLxLPIi-T_J7VtWiSlXj9JKni7exng>
    <xmx:F6kna_dZjuZcdzARcon5dJISS80qyevqAEPOUb0NiCzrf0h2XX7PNA>
    <xmx:F6kna076nrofABKK-nrUxnO2tW2bCFdUHojNpMor8Ih6cjK8yIR8Vg>
    <xmx:F6kna0It8xC1D1EfNnKVLSBZC8F-6_TTFtYrgxrnZdVO20nFHXyOOQ>
    <xmx:F6kna8zUWZ6iB5BKJXar7wBl6jq-l74cKMYfS92ytxVm8d1AX1rnpNyM>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8A536F80093; Sun, 20 Dec 2026 05:08:21 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ASbeg1xjMyEN
Date: Sun, 20 Dec 2026 11:08:00 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Haruki Maekawa" <mahaerukakiwa@gmail.com>
Cc: "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 linux-efi@vger.kernel.org, "Nathan Chancellor" <nathan@kernel.org>,
 "Kees Cook" <kees@kernel.org>, linux-hardening@vger.kernel.org,
 "Nick Desaulniers" <ndesaulniers@google.com>,
 "Bill Wendling" <morbo@google.com>, "Justin Stitt" <justinstitt@google.com>,
 llvm@lists.linux.dev
Message-Id: <d9f537ba-a11f-40c5-bd39-a1ce9294a684@app.fastmail.com>
In-Reply-To: <20261220093205.29219-1-mahaerukakiwa@gmail.com>
References: <20261220093205.29219-1-mahaerukakiwa@gmail.com>
Subject: Re: [PATCH] efi/libstub: Mark the hex digit table as nonstring
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sun, 20 Dec 2026, at 10:32, Haruki Maekawa wrote:
> digits[] is a lookup table of exactly 16 characters that is only ever
> indexed, never used as a C string, so it is deliberately not
> NUL-terminated. With -Wunterminated-string-initialization enabled
> (GCC 15+, Clang 21+), GCC reports:
>
>   drivers/firmware/efi/libstub/vsprintf.c:117:32: warning: 
> initializer-string for array of 'char' truncates NUL terminator but 
> destination lacks 'nonstring' attribute (17 chars into 16 available) 
> [-Wunterminated-string-initialization]
>
> Annotate the array with __nonstring to document this and silence the
> warning. No functional change.
>
> This addresses one of the remaining warnings tracked by KSPP #385 ahead
> of enabling -Wunterminated-string-initialization kernel-wide.
>
> The change and this changelog were drafted with an AI coding assistant
> (Claude Opus 5.5) and reviewed by the submitter. Compiled the affected
> object with GCC 16.2 using allmodconfig for arm64, x86_64 and arm; no
> Clang kernel build was performed.
>
> Link: https://github.com/KSPP/linux/issues/376
> Link: https://github.com/KSPP/linux/issues/385
> Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>
> ---
>  drivers/firmware/efi/libstub/vsprintf.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>

Queued up in efi/next, thanks.
