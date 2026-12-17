Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489780;
	b=EtLYcEFKE6R4e4UMV4ZjUqHD9DOZOVzlIAV/UqTQ+k4s70idgAOPs5RD2tl9OYVOClaP
	 DIqCI3zIb95ip2IMV+3TEPdwVPhIilliMyx2xJb0xO6x+ZamgAVdCN5sUNVGqvn/Nh4HB
	 s0ipbQNRV401prDPPBRXUWLv3ldsu5JV/DCsybRJ/9W61jiDLnfnvLUtvtokEZwGqNplQ
	 pWMxnrRnnLHjJT85gGpjko+ScCz2uqBI1z32pN8M6kdTT7pqPn1UTC9xBXx3NDwq0ePSx
	 TT73E2pmAaMwmVB0S+oi8JtcO8Ipx6UbPY6PgiGAoP3fWVgnWusN64pPjVi3YnEa+Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489780;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=oDZX3Ab2zOkehlA5xerrvluDiIHD9zJYQK303VACOik=;
	b=HY/MaUlRPS3p0KDhCoOQEl7WKRwFvYom32yyNjlIgNceWB4IE3PN9y1EisbYbIJvf78v
	 LolLa6uMLLw8LdQoSthmSrTHjzCrmEHB6GeJlBuhlK0VyjEFMzS6pXYxjkrJmGjWzxQ7T
	 TIjKRzf2pkchTPzyCsWSqc+F53YIGYSn/M1UFH4j5kcDNXYHspWRBU4VrVTVligDWQC8a
	 d2L7tYSWfovNFci+vDnwo21Qg7Chs5HT+AmYiM7H6YrGBKandQ14cpNVYVy3xzSv64uQe
	 U1/vi0YsqY1SrxxgEsLV6+x1qzu80BPAMnGc2zQvCGOObki7cPiuj1pv4XE5pcsBnnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXdkqaVN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F4A606A320;
	Thu, 17 Dec 2026 06:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXdkqaVN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A80C1F00936;
	Thu, 17 Dec 2026 06:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489780;
	bh=oDZX3Ab2zOkehlA5xerrvluDiIHD9zJYQK303VACOik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nXdkqaVN/JLnBrH6kbxOED76QvxqYEs/SijPmX5u7T8+wZQ/J+gpn7mw6sOA4HJf3
	 axUCupxUgpRbJbZTmo1BSv7RTPw9hUGKEAiLYL67rQxi03+csUTpTcJAiKs9/7it8D
	 GWw7nkTZZfB40hIer4BOc7ZjazHCztgMvCKlqZfSpar5C/WTsQK7kaJxNOe9VX1fFa
	 Ey09JJR/VAyGUkslClaSufx/nNuYpz9dj6VBuOTOFRbv6mFzCPy4/LRg4jnj79tICv
	 4hh42+R2UQOV0OBP4BZWZXhh+TnPGNl2BMTJxv+USqxasLe5uunYR9YuclWKWqfxEJ
	 Q3RBWoWbR18Eg==
Date: Thu, 17 Dec 2026 12:12:52 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Ben Cressey <ben@cressey.dev>
Cc: Vinod Koul <vkoul@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	Kees Cook <kees@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	linux-phy@lists.infradead.org, llvm@lists.linux.dev, linux-hardening@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] phy: cadence: Sierra: Assign .num before accessing .hws
Message-ID: <ayOEVnTrrTyoLMN4@debian>
References: <20261203-phy-sierra-count-order-v1-1-eb023a382fdc@cressey.dev>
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
In-Reply-To: <20261203-phy-sierra-count-order-v1-1-eb023a382fdc@cressey.dev>

On Thu, Dec 03, 2026 at 04:08:56PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but
> cdns_sierra_clk_register() sets num after its helpers have filled the
> array. The count is still zero with Clang 20 and 21, where
> devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which use
> devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
> the accesses and CONFIG_UBSAN_TRAP makes the first one trap during
> probe.
> 
> Set num in cdns_sierra_phy_probe(), after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
