Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027024;
	b=dJrH5UxmjIcVAA3xXpR4dg4pdlikIVepj9eidWjjaJOGwUftFFi3NroJJHltxn0XdwQr
	 zft/KCPhEtwb2ena9Hzf7PnBOeifYG5aEfgGEANMCGOn1S4CZd1dRVAaipPah+nDB1ul7
	 NRp8q27gvffjhPwxTJDTtk6rSQszM8xch0eksRr3EvgF1p4MBq+BFyHww/K3qiiM5qDxz
	 ztIjCMtsu0EiDuA3P8FdOGCfzS+SPpnHmuDJgVr5YemTFi3Q73BhJfv9KJUKFpWlZu5rI
	 vcc0itWEi3BxLI+BXp8aclLB/yc6ToYM8ckru0JHQwBvnR0btbL/sRRCklO8JXamlhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027024;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=j25eKlXX7wHM4Fxt1CVRcqcznz3fHJxL38cd0VBf8xA=;
	b=a3NQhKACSfnlC4Ka98sU+ORK7b0gH7fg2nV5IYWjArkr3/B7FniLPpZ5PSGTlUQEoz1A
	 hMrilU2U2hT3ZNTTwmuDCAv/2zmKVaoya6oqTMoDoFhIGnddxUTCTdg1C16HLXn9t53sD
	 qo49WMXXP2AdC3NEwnXDce5etmiL6/nJoaVh/7bTOYIp+r2SgsI13UaZugGvmbUU3rg6H
	 VzK6j15oDHMfcwHyBlNoOSu8df27MF1iaVioPIGOmR3WCnE6nRkiSPseln0RczR83S+Wx
	 tr8fixzIFa2Kqsp9BvhnRbSG1kNl7uHT568p2gfo8v9SH02BSfNafmak5ZNAsCRGAYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wd7gJP4x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449D4606A32D;
	Fri, 11 Dec 2026 22:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wd7gJP4x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDAB61F01563;
	Fri, 11 Dec 2026 22:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027023;
	bh=j25eKlXX7wHM4Fxt1CVRcqcznz3fHJxL38cd0VBf8xA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Wd7gJP4xKWGFZj/lLHydPaJRGo2v5tkPAcq2Tlr0N3XDU49MpG+wds/c33GmMSW1J
	 XfUhPbbc5IDELtcbp0NMmbpPNZ8RetL6IS9sxwdtz5KpdRKBxBWiqsCEi/UpvSPlSC
	 9VLcPbhNAoc2II8cnPLvqq83CSXesag2uCgXf6YMbWUJaMrxMjnTDNMOwI+GDJ+leX
	 B8+QNgMc1JUIpWlcJvo97R/RvSoZECeu8zXxHn9UybrHrS1UjlJGzEwG8mHMMva+3n
	 b6cqBsrVhleKxVBC8DkhcLlRG5gVEiRPBPLCSbyN/GjzLoyM5NkG8n+Hl5JtiEa9E3
	 lWGCepO7tC5Iw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BC53808236;
	Fri, 11 Dec 2026 22:10:23 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 RESEND] net: tcp: Mark TCP-AO key derivation
 labels as nonstrings
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702702241.976783.1687667845574769904.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:10:22 +0000
References: 
 <CALo22m2RcSLLg7iB6F_07SdgGZ10uuXSL_pGKs1crM3VMEW+MA@mail.gmail.com>
In-Reply-To: 
 <CALo22m2RcSLLg7iB6F_07SdgGZ10uuXSL_pGKs1crM3VMEW+MA@mail.gmail.com>
To: Anggara Putra <anggaraputra87.ap@gmail.com>
Cc: netdev@vger.kernel.org, linux-hardening@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 6 Dec 2026 05:22:38 -0800 you wrote:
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
> [...]

Here is the summary with links:
  - [net-next,v2,RESEND] net: tcp: Mark TCP-AO key derivation labels as nonstrings
    https://git.kernel.org/netdev/net-next/c/42ea00fc1e21

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


