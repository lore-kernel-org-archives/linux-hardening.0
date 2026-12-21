Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876741;
	b=ginSI4NhC4kd5gwITbx49DIRpAZNf7GdYCdbLegEjO83wDfs9h8WthN8o2oB6rzgwu+c
	 S2Q5gRMGnZYWv3qH3tFlv83R756x1KRa4w7eCrvKAQDKLYO3WWsVkiAqzXdJTqrMkutZf
	 rowM/Hj1H5fiU5IGwHZnBQ0jxxkcmxKvlPjjcA5kw6CLVyO0PF//B3hA1MYAl7onGBCmA
	 Qu/MdOvVXZ3MdvB4W5g2gjl5cWvrij3Q7Aip/xIDiD3pdIGQwdj6dXnXGTpgOs9jecNev
	 W25MT1/2nHvdjKakd80co8ScfbebuUIbcnu5RWef/zlzApPfwEg1gtM8fEMRJap44Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876741;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Lhk9GNsHih0H2pKcY06WqrpbUx7VLQYk05oEsnI9XKM=;
	b=Tkt0kMIGYpw519ry87ceBKY3fFInk3gghF69Ml0btGKu1RUqUtIUuVKxDO8lTEHakK9d
	 Oo//PCncITjwPN9vT2t9rD2nQlAYQL3gdNA8CQxvrWgTOAbN5e5dLvknQRtB5ZuWl9Rtk
	 M4KikSrOdtbJWr0ppDYBj3zH8rnDxOQGChaDM+8wotwByyMIdx/QX4cXpn78aTq9Tn54u
	 z8V6tK/f7z2b2tb9+lN0LvErTatXRxshYITu3dQfTgqVqhLVp+/zYg1SxJosI5NQ0tYTq
	 1qt+NMFxdg/J1BegaTaLW/KCgFQr51MitHOKgQHcIg4moPbd3V7CuBWYaEJw0VsG3kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiuZbNU1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51537606A330;
	Mon, 21 Dec 2026 18:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiuZbNU1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3C121F000DB;
	Mon, 21 Dec 2026 18:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797876741;
	bh=Lhk9GNsHih0H2pKcY06WqrpbUx7VLQYk05oEsnI9XKM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CiuZbNU1E0fkXysp/hkeXpb5UgRXuzNHFJCm+HmT3Q55uZpNSAnl32UVhb7KTYY7S
	 5WltGF0SR+2fwwf8jjUrsCk5tHIkIa/3GlT6xhlsLqUxNEMW40GoiS/ME16vz0jj6V
	 z5UFkHum+PFa3SA2BvF1SXHaC0zTU5JYKZw4xL8F9HmhDC9NUentdK9/lyz584q0uY
	 MwUXfzRYy8LXlOYE8GTW5njhhzMI+DiJCeeDxa1NhilVuJMacOx2l4ATQLEpeMgWR3
	 JR3kLwHggeJHLGZ8gAXvZarwD3ns6l89+KyEf2CCLf5rwSK272zEDDO/bCOzvFeVdY
	 +oJ8RleQoWtFw==
Date: Mon, 21 Dec 2026 11:12:16 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Haruki Maekawa <mahaerukakiwa@gmail.com>
Cc: linux-wireless@vger.kernel.org, Jeff Chen <jeff.chen_1@nxp.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	Johannes Berg <johannes@sipsolutions.net>,
	Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev
Subject: Re: [PATCH wireless-next] wifi: nxpwifi: Mark region code mapping as
 nonstring
Message-ID: <20261221181216.GA2835076@ax162>
References: <20261220093657.31143-1-mahaerukakiwa@gmail.com>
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
In-Reply-To: <20261220093657.31143-1-mahaerukakiwa@gmail.com>

On Sun, Dec 20, 2026 at 06:36:57PM +0900, Haruki Maekawa wrote:
> The region field of struct region_code_mapping holds a three-byte
> country string (IEEE80211_COUNTRY_STRING_LEN) such as "US ", which is
> not NUL-terminated and is only passed to regulatory_hint(), which reads
> the first two characters as an alpha2 code. With
> -Wunterminated-string-initialization enabled (GCC 15+, Clang 21+), GCC
> reports for every entry of region_code_mapping_t[]:
> 
>   drivers/net/wireless/nxp/nxpwifi/cfp.c:138:17: warning: initializer-string for array of 'unsigned char' truncates NUL terminator but destination lacks 'nonstring' attribute (4 chars into 3 available) [-Wunterminated-string-initialization]
> 
> Annotate the field with __nonstring, as is already done for the same
> structure in mwifiex. No functional change.

Right, it looks like this was probably copied to nxpwifi before it was
fixed by commit c04d96913c88 ("wifi: mwifiex: Add __nonstring
annotations for unterminated strings"). Maybe a future change unifies
this?

> This addresses one of the remaining warnings tracked by KSPP #385 ahead
> of enabling -Wunterminated-string-initialization kernel-wide.
> 
> The change and this changelog were drafted with an AI coding assistant
> (Claude Opus 5.5) and reviewed by the submitter. Compiled the affected
> object with GCC 16.2 using allmodconfig for arm64, x86_64 and arm; no
> Clang kernel build was performed.

I don't know how the wireless maintainers feel about this but I think
this paragraph can be below the '---' below. It is useful context and
information for reviewers but I don't think it belongs in the permanent
changelog, especially since it will have a link to the mailing list
submission.

> Link: https://github.com/KSPP/linux/issues/378
> Link: https://github.com/KSPP/linux/issues/385
> Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>

Reviewed-by: Nathan Chancellor <nathan@kernel.org>

> ---
>  drivers/net/wireless/nxp/nxpwifi/cfp.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/wireless/nxp/nxpwifi/cfp.c b/drivers/net/wireless/nxp/nxpwifi/cfp.c
> index 9d18bde01..cdacdc0c7 100644
> --- a/drivers/net/wireless/nxp/nxpwifi/cfp.c
> +++ b/drivers/net/wireless/nxp/nxpwifi/cfp.c
> @@ -131,7 +131,7 @@ static const u16 ac_mcs_rate_nss2[8][10] = {
>  
>  struct region_code_mapping {
>  	u8 code;
> -	u8 region[IEEE80211_COUNTRY_STRING_LEN];
> +	u8 region[IEEE80211_COUNTRY_STRING_LEN] __nonstring;
>  };
>  
>  static struct region_code_mapping region_code_mapping_t[] = {
> -- 
> 2.55.0
> 

-- 
Cheers,
Nathan
