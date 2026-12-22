Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966378;
	b=qDjyi2SoPFr6OvXPAxYrbuXk0yJgDqAp7hklSE/CNlgzXQb4UTAbdpVVJ4ZlojeG7CzG
	 rm2zWxi9qUwuyO8K4AYnQyFtIETS1SFFvr1++vPmXqXSBWkhPpLuh8ks/loAOwf5d2wWI
	 m1AZy6os0pWAqpmqHcSDPOjgEe87iszgSUDyE3ofsKdwJkPUDhNhOI90gb9QVbJ2uhP1H
	 juxUcOKRM/9a5llpBmu+HPFh+n6byQiCj+QmZsfeGPFvb3i7DgX3BCQtYrw1XPyw6C9MA
	 vV07leikBH1BYg/cC7eZNIsHAZNInCfm8Vgb4XtGt2g2HlyDI95caQ1tLbI9EMRp64g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dQ2sXXulVae0+inDxydBg0wSiXH5gq7+lN2RgblKqHE=;
	b=LpItekuN1KSgjgV06wkSZNOp9cCqfeDZChCiOwjOCnVWTJOG+FSUbrEPCMgZQXR63XOc
	 dsyWK/POGlr3ruP+3+BPBImoP3NCrAgiLS2No8lJILqTz7ax+C4ngtpg4cpBQpb050Ryz
	 ABcXgyw6TNqGkxSPzF8FjWIQJcFz26fItSNzwHfezExi4PxxnpE2qTtc0qxlaZXT7d//z
	 0Sq2X+yMpkgi89koSes2q7n/sH9gWusYy2WnCkGeIffobZpQP+vS7aVCMEc1kQ6ZZZB0F
	 vUzkgI55iNvppCMLSDVK4Me/ViOpPtmvKQMzetzUJMKbAmn8EZzwbt0pPejfqO3L4rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3q535St;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23E4606A336
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 19:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B23E4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3q535St
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38adaf3b69aso1172195eec.0
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 11:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966377; x=1798571177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dQ2sXXulVae0+inDxydBg0wSiXH5gq7+lN2RgblKqHE=;
        b=t3q535StB26MsM70bfOyOxr2njIEFsXy2+JiI9kc0x5vWLYUMzT8eLkQ/5p9aegOIl
         CEQDSGngl4s3kOVDL5OZfehnlf70w91MWG88A1xPjM6mmkZpGbaWk6cp4ci7bpnm9exH
         /25NK9Trq9RqqTgo0CBIbVLlc53xdYf0HpLr5ZnP3aeDawdzwjet7RRXZZ/zs7m4eWou
         81eqmfrr5kk+AAOf1H5JNcX2szBJBxGLc2Egn4oFm7/eEToNMeijCaDEqeAp9dMUEVac
         YLN0E7QoX9o3p9Le/xlT+Ngq5zJnOjx/H4m1JhTn0Ri0tPlXI6jCdvAvLknV8hVdV8Ee
         wi6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966377; x=1798571177;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQ2sXXulVae0+inDxydBg0wSiXH5gq7+lN2RgblKqHE=;
        b=zE6SLHWUsCrUk23WUvn0NomRSlP+G35DKLTgufVv09WzkDH1qQWI/YWx0xsww844qy
         skZV6ennsKmzd/sb99dnpKpiXTLOquwc4M7zerQubJSf7YcE/+fGdk0/gJ0AmCa/96nH
         peusQF9ou4K1066Ht/7VbIm1HJXhmx45dTG4u3tphDGd7BMVaG1Yl9Dr1m4g+van1/mb
         2iBJHq3VwiRr1turewAgpB/rVskJq85JaJ8GRdTqTAIb057v/HCI55NRjQKn1dOR/iRh
         ceHiXO+evx/KeIj18px/wjJMZ+m+5xwdORNssrxClw1f+JNJR1sacoWpTAvUsEEJuSRo
         Y01Q==
X-Forwarded-Encrypted: i=1; AL+hErG1umum/SdOPfNo5FYB4KEkiaPGu//qeO9EWCJvei+pwT4ddyk945ihLBlBlCw4V/G2q9IirN9d9a6HXOq/IU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbBvOTWr19+aAQr/eD+ywclRl+uAcwRdwdSgCu7kv1E7XLXoQR
	EuECKVSFuoB3e7sOd+08L2b9x2Wm6YEqjkH0oTA5gWz3mzrgUScvNJ9C
X-Gm-Gg: AZFdTZdMX/9VYZv6zCTaitUZjt1pLYcyPToZ+xHbSRGtHvkzn/RMjxJSOX1mRMiGYF/
	JL+m48WWh9Ara/b9tAIMYK0w25xZh62Kk1bhuWpsBpkJRIEHlUaqLVKx8bEyWAj3SdpmjOv+wbO
	9tljwckhJTM1UQ9LFZcqKvitFAmk0Cw3J74MzL/1E5gU4ZiVKGBVHmPPBN7ZKlU0FOs4EiMC+En
	y1N5BVKm6hwN2/t6D3C7nNOWQfn3fKGyyuSylPjXV7OefqZuNJmx2FRbIF2XcZL93uGxmeOimYk
	aahHGhN5EN5eKLF+P29OYwPVqFtH/JCyoRs80Zh/islqqMDuiB7lqLctq8g+sDvsud18dWY6AxS
	/LG8BFr7VwLPIACrWa5MbtogK2dbPJLcyCZMdfwAtyHZPJAZgbarLnWixpI8+szcwY9ilMVi6Nq
	bg+f76XQVSIVpaD0R/bIdKWJzWKKoqdPjhkGTG2cFtfovuK0APkImskRXm0gvpXBY/XR9ehpylX
	RYM6bpvnUkc5Gugn598HrpsOKuRdPCDD2VOaaGNOr9KP5W2hH/7kCGnKwyHsk4WW3ccDcZRIPmD
	6zSFs1U14VFFloA7FDflox7edQNf6x3MUw+p0B7okCoQhaFasaxIxWRCmGfVfXrRqD8oUV5ADS2
	/gGKvnoh9oB/erezN06blVZ8=
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id 5a478bee46e88-38b1830dd23mr3577069eec.24.1797966376620;
        Tue, 22 Dec 2026 11:06:16 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm9843551eec.15.2026.12.22.11.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:06:16 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+beaa1ed2d7aaec16@bugs.sh,
	Ido Schimmel <idosch@idosch.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: initialize ICMP error queue opt_stats
Date: Tue, 22 Dec 2026 11:00:15 -0800
Message-ID: <20261222190014.1231546-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

ip_icmp_error() and ipv6_icmp_error() clone a received ICMP skb before
building its error queue entry.  skb_clone() preserves the complete control
buffer, while the IP receive paths initialize only the portion aliased by
sock_exterr_skb::header.  The two functions initialize ee, addr_offset, and
port, but leave the final byte containing opt_stats and unused untouched.
A TCX classifier can leave bpf_skb_data_end::data_end across that byte,
forging opt_stats and making __sock_recv_timestamp() pass skb->len bytes
from skb->data to put_cmsg().  For a non-linear ICMP skb, this reads beyond
its linear head.

Use memset_after(serr, 0, header) in both functions to zero everything
after the saved IP control-buffer header, and drop the now-redundant
zeroing of ee_pad and ee_data.

  usercopy: Kernel memory exposure attempt detected from SLUB object
            'skbuff_small_head' (offset 72, size 59964)!
  kernel BUG at mm/usercopy.c:102!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: usercopy_abort (mm/usercopy.c:102)
  Call Trace:
   __check_heap_object (mm/slub.c:8146)
   __check_object_size (mm/usercopy.c:258)
   put_cmsg (net/core/scm.c:276)
   __sock_recv_timestamp (net/socket.c:1061)
   ip_recv_error (net/ipv4/ip_sockglue.c:550)
   udp_recvmsg (net/ipv4/udp.c:2034)
   inet_recvmsg (net/ipv4/af_inet.c:896)
   sock_recvmsg (net/socket.c:1159)
   ____sys_recvmsg (net/socket.c:2918)
   ___sys_recvmsg (net/socket.c:2961)
   __sys_recvmsg (net/socket.c:2993)
   do_syscall_64 (arch/x86/entry/syscall_64.c:94)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
  Kernel panic - not syncing: Fatal exception

With HARDENED_USERCOPY enabled, the reproducer aborted the unpatched kernel
on its first packet.  With runtime usercopy checks disabled and KASAN left
in report mode, the same recvmsg() returned 59,964 control-message data
bytes sourced past a 704-byte skb head.  Beyond offset 1,024, 58,932 bytes
differed from the prefilled userspace marker, including 6,288 nonzero
bytes.  The patched build completed 2,000 packets under both configurations
without a forged SCM_TIMESTAMPING_OPT_STATS message or sanitizer report.
Networking selftests were not run.

Fixes: 4ef1b2869447 ("tcp: mark skbs with SCM_TIMESTAMPING_OPT_STATS")
Cc: stable@vger.kernel.org
Reported-by: <co+beaa1ed2d7aaec16@bugs.sh>
Suggested-by: Ido Schimmel <idosch@idosch.org>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Use memset_after(serr, 0, header) and drop the redundant ee_pad and
    ee_data zeroing (Ido Schimmel).
v1: https://lore.kernel.org/bpf/20261111170528.495116-3-bestswngs@gmail.com/

 net/ipv4/ip_sockglue.c | 3 +--
 net/ipv6/datagram.c    | 3 +--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/ip_sockglue.c b/net/ipv4/ip_sockglue.c
index 90d0b5bee68b..baf90e063ae0 100644
--- a/net/ipv4/ip_sockglue.c
+++ b/net/ipv4/ip_sockglue.c
@@ -419,13 +419,12 @@ void ip_icmp_error(struct sock *sk, struct sk_buff *skb, int err,
 		return;
 
 	serr = SKB_EXT_ERR(skb);
+	memset_after(serr, 0, header);
 	serr->ee.ee_errno = err;
 	serr->ee.ee_origin = SO_EE_ORIGIN_ICMP;
 	serr->ee.ee_type = icmp_hdr(skb)->type;
 	serr->ee.ee_code = icmp_hdr(skb)->code;
-	serr->ee.ee_pad = 0;
 	serr->ee.ee_info = info;
-	serr->ee.ee_data = 0;
 	serr->addr_offset = (u8 *)&(((struct iphdr *)(icmp_hdr(skb) + 1))->daddr) -
 				   skb_network_header(skb);
 	serr->port = port;
diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
index a6fd6bafe9dc..524e8da31db4 100644
--- a/net/ipv6/datagram.c
+++ b/net/ipv6/datagram.c
@@ -330,13 +330,12 @@ void ipv6_icmp_error(struct sock *sk, struct sk_buff *skb, int err,
 	skb->protocol = htons(ETH_P_IPV6);
 
 	serr = SKB_EXT_ERR(skb);
+	memset_after(serr, 0, header);
 	serr->ee.ee_errno = err;
 	serr->ee.ee_origin = SO_EE_ORIGIN_ICMP6;
 	serr->ee.ee_type = icmph->icmp6_type;
 	serr->ee.ee_code = icmph->icmp6_code;
-	serr->ee.ee_pad = 0;
 	serr->ee.ee_info = info;
-	serr->ee.ee_data = 0;
 	serr->addr_offset = (u8 *)&(((struct ipv6hdr *)(icmph + 1))->daddr) -
 				  skb_network_header(skb);
 	serr->port = port;
-- 
2.56.1

