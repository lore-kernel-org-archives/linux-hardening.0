Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165696;
	b=3CO/3pHopQJoUNXI200mu8U0Jz4gI5o7KSvpza51PbWzYHEgGR5JIeUNvrbVQNf86akB
	 miz4YxG9hRZzcJ1gS697Hj7VDfzd6td3GPPF32ydFqjGKqa+ft7cS5LcpI3+gO+cMwsUL
	 YvWy7mKHaXOAsp+jNECXeg5CId0DE2eL+2WiwbEMGFfA6429b61B8myvh+Y8KEHOrToLr
	 9BoZF5uTStRxQJtrNgs2Ojl1CiT4KaqrpAx+8phPqFRppNgh5IdVTf9GPqxkMqHAUWRV7
	 vYVdtjD4tp5dtpqJs2vi+0WpGjFT2Wsbmoix+jaB6xF8l6pE/KNq6dwpnE2W0cPvFkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165696;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ipEFaqp8+OfnMcUwGZhTzGjMMrkK/gPe+ZJMiUdmx/M=;
	b=vhuC/m07d4FtjdGdy8w29pCd0Ey4nXHel7TEewan9cQi7mjezzZrgvphkQuZc9Cy25Xc
	 Zhl4vFGDbnakuFJK3uFk8ZapNcVZbxjKt6littGxtmdPziawMDv6wZufOGg6Zx0sB0E7W
	 OgBXQc1ljJZTgx090lQ/JdMdACE2Ugn7KiGD4f0cu8Og++j+VvcMkvZrb1rUuphQiqzTU
	 t9F5QJfNOM2HkrCfxaOm7ObOwASUorCuT0oYuw33UlE1kx0SIpnf3LAg1aRNxemiIvr0i
	 cg///ppaBYjT5ACehvkJz1MYFuBJ4h6S2gv+7OMiYBiaSoXCZwYAzkf71ySCIuPOUKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KaYkU6uv;
	arc=none smtp.remote-ip=95.215.58.101
Received: from out-101.mta1.migadu.com (out-101.mta1.migadu.com [95.215.58.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDE3606A321
	for <linux-hardening@vger.kernel.org>; Fri, 25 Dec 2026 02:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDE3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KaYkU6uv
X-Envelope-To: linux-hardening@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fbTZozX2she3xAGPlluAzU5uL3IwH5JwuLR3qtkI/Dc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798165694; v=1; x=1798770494;
 b=KaYkU6uvjCpsiXaJuOTyfWifzfSznwhyDb+F0VH+Ux7GUVEI3NDx1XyndAvrG4/OzPC2N8Cg
 f+fFhD70/lHwcatD/LFZkUy4ewvtGn9eJsoG8eG+/V1KAPjV7F0ZrYxPsaaCA8zYgtBcx0gdWJo
 Caaa8Hgw/y9BK5Jkq//AlnnA=
X-Envelope-To: linux-hardening@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a84e41471de603d6;
	Fri, 25 Dec 2026 02:28:13 +0000
X-Mizu-Trace-ID: a84e41471de603d6
X-Migadu-Flow: FLOW_OUT
Message-ID: <e665cd56-11e4-4f52-9b3c-33f5f95ffbab@linux.dev>
Date: Fri, 25 Dec 2026 10:28:05 +0800
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] net: initialize ICMP error queue opt_stats
To: Weiming Shi <bestswngs@gmail.com>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A . R . Silva" <gustavoars@kernel.org>
Cc: netdev@vger.kernel.org, linux-hardening@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 co+beaa1ed2d7aaec16@bugs.sh, Ido Schimmel <idosch@idosch.org>,
 Hangbin Liu <hangbin.liu@linux.dev>, Xiang Mei <xmei5@asu.edu>,
 stable@vger.kernel.org
References: <20261222190014.1231546-2-bestswngs@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261222190014.1231546-2-bestswngs@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/23/26 3:00 AM, Weiming Shi wrote:
> ip_icmp_error() and ipv6_icmp_error() clone a received ICMP skb before
> building its error queue entry.  skb_clone() preserves the complete control
> buffer, while the IP receive paths initialize only the portion aliased by
> sock_exterr_skb::header.  The two functions initialize ee, addr_offset, and
> port, but leave the final byte containing opt_stats and unused untouched.
> A TCX classifier can leave bpf_skb_data_end::data_end across that byte,
> forging opt_stats and making __sock_recv_timestamp() pass skb->len bytes
> from skb->data to put_cmsg().  For a non-linear ICMP skb, this reads beyond
> its linear head.
> 
> Use memset_after(serr, 0, header) in both functions to zero everything
> after the saved IP control-buffer header, and drop the now-redundant
> zeroing of ee_pad and ee_data.
> 
>   usercopy: Kernel memory exposure attempt detected from SLUB object
>             'skbuff_small_head' (offset 72, size 59964)!
>   kernel BUG at mm/usercopy.c:102!
>   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
>   RIP: usercopy_abort (mm/usercopy.c:102)
>   Call Trace:
>    __check_heap_object (mm/slub.c:8146)
>    __check_object_size (mm/usercopy.c:258)
>    put_cmsg (net/core/scm.c:276)
>    __sock_recv_timestamp (net/socket.c:1061)
>    ip_recv_error (net/ipv4/ip_sockglue.c:550)
>    udp_recvmsg (net/ipv4/udp.c:2034)
>    inet_recvmsg (net/ipv4/af_inet.c:896)
>    sock_recvmsg (net/socket.c:1159)
>    ____sys_recvmsg (net/socket.c:2918)
>    ___sys_recvmsg (net/socket.c:2961)
>    __sys_recvmsg (net/socket.c:2993)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:94)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
>   Kernel panic - not syncing: Fatal exception
> 
> With HARDENED_USERCOPY enabled, the reproducer aborted the unpatched kernel
> on its first packet.  With runtime usercopy checks disabled and KASAN left
> in report mode, the same recvmsg() returned 59,964 control-message data
> bytes sourced past a 704-byte skb head.  Beyond offset 1,024, 58,932 bytes
> differed from the prefilled userspace marker, including 6,288 nonzero
> bytes.  The patched build completed 2,000 packets under both configurations
> without a forged SCM_TIMESTAMPING_OPT_STATS message or sanitizer report.
> Networking selftests were not run.
> 
> Fixes: 4ef1b2869447 ("tcp: mark skbs with SCM_TIMESTAMPING_OPT_STATS")
> Cc: stable@vger.kernel.org
> Reported-by: <co+beaa1ed2d7aaec16@bugs.sh>
> Suggested-by: Ido Schimmel <idosch@idosch.org>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>

