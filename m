Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272809;
	b=xKUAZv8z6Yp8ML5LUZkeIsW6/GHbugzb927P5iW94BjsxR+AkUKq/iWoI/kZQ2H+tLUm
	 y4uKpMZMIkH1LM4AT6giBVCvSTk/P8Hr/eujvQq3qe4UdP62mMDZ4iS8wgOcleEwxZZVW
	 71ZV1KDE9eIE1MTGgrEJM4ZGapNhrmvyStRjMFd+yOJlMcJLiLN1UUkPEPaYlSNCC0jWi
	 75ahqc5WX4EPkq2tOdnDh8xK0bwaiAyJSkEThe+qoiT18jvUHGFO3HB6yk1MSB7oHe9CE
	 CZzaCxMooipMX2a6nzGcSiLKbfxH0XSQ3I9eHL9Ex4jc2N/Ro/MllkIi7q0YrsC2CXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=o2OoK70ttK3aiDAtpp283WXg0Yrr2t2kTpT48jG15hg=;
	b=3nidMCNl/o4s6aVK+WvmdWiYaZi4TKCPj2pUgKvlGPaHA7/dHvY8vJD3SCcC12j3LV3D
	 Qc/2lRCiTaD5O/Y0ubXsA8I4/LJKwjghlEkNZTw5C16HxH5LsfXfbaChftizdbCHfmrqr
	 OQowOkW64uHJqpM7pWgiT802KmusFKol6VzlozpVyYZPoUjWWp0ST5DzyDpPWOZ68CUQy
	 FAuxPK1+yVjnJSLYTfj53Z/nesQzYfqpkxBbcehhubZ0fdbfg13MBsPFjaWC6xDS//B82
	 2mMDf5MUb00WWuKUZ27LxTfPhNQM1MHGc+xf6y009Sngqo3ygePhQD/UULzNJVjDxWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvpawW0F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A24D606A33A;
	Thu,  3 Dec 2026 04:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvpawW0F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7CA1F000C1;
	Thu,  3 Dec 2026 04:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796272809;
	bh=o2OoK70ttK3aiDAtpp283WXg0Yrr2t2kTpT48jG15hg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mvpawW0FWWk6+ltoDDD16bXhTmvEutOMG2382QnQrVy/GqqIFTRp2thTqXr73yDVr
	 w22nfzIch0WjcpqWLi2vTkoGT0kmFIBsdDx0l6UIX3/n6FSLvQgHceOdYvRCCERYsY
	 k9dKQyhV0TAqy/cYw7N9rTXNgk61hEUcMtVg+vmAPt6QFpg5uvTU2t5gEgUZM5tUY9
	 Tv+uc4VGsNPm1RuhSrTinozKRu6phH8tL/3NTQG5wTaNBT+rtubyef6lOG5U4h2rnh
	 XFxZHhgZoLDpIQyke4v3ZDpImukofazy4MTCrejrmDkyRTOHas3YKVeGsP1C2VO0M8
	 9zxdi2DNf+qhQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 347E73808236;
	Thu,  3 Dec 2026 04:40:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v4 0/3] net: sparx5: add router legs for L3
 routing offload
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627280774.2359732.15240984311199002064.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:40:07 +0000
References: <20261125-sparx5_l3_routing-v4-0-86a9bac28fcf@microchip.com>
In-Reply-To: <20261125-sparx5_l3_routing-v4-0-86a9bac28fcf@microchip.com>
To: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard_=3Cjensemil=2Eschulzostergaard=40?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	=?utf-8?q?microchip=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: horatiu.vultur@microchip.com, UNGLinuxDriver@microchip.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, daniel.machon@microchip.com, Steen.Hegelund@microchip.com,
 kees@kernel.org, gustavoars@kernel.org, robert.marko@sartura.hr,
 edumazet@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 14:35:05 +0100 you wrote:
> This is the first series adding L3 unicast routing offload for IPv4
> and IPv6 to Sparx5 and LAN969x. It adds the routing registers and
> the router legs, the hardware interfaces where routing happens. No
> route is offloaded yet. Routing is enabled in the chip, but with no LPM
> rule a routed frame misses the lookup and is redirected to the CPU, so
> the kernel keeps routing every frame in software.
> 
> [...]

Here is the summary with links:
  - [net-next,v4,1/3] net: sparx5: add l3 routing registers
    https://git.kernel.org/netdev/net-next/c/0b54fec6d3c6
  - [net-next,v4,2/3] net: sparx5: add L3 router legs
    https://git.kernel.org/netdev/net-next/c/00465eaa4f49
  - [net-next,v4,3/3] net: sparx5: keep router legs in sync with the bridge
    https://git.kernel.org/netdev/net-next/c/e955e3e7dca4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


