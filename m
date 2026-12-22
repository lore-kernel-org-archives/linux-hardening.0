Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797966206;
	b=PnXzQe3HM3T3x5TlweGfyHm7DmfhjrCWiYFQ3jijZHm9yyhsIh4WV1iA3YAJhuIHr0MI
	 N1HS3Am2HyRhzLS9ukJh0yKS4bh5X+dGyydS1cKfBSkh6uH29xJYM54b3G6o4qZ4RIFLW
	 1Y2LaNvzAagYVJpW49oqMsODCXsU6VbnuTCRETuLs9pQ50orIhZ/fpUb6Ujda9N1Xtiw8
	 cuvEQTfyiYOL6aDg3uLnaz94ewOdL5zmi4CNEjume0V2Kz06Fu8gp4vfe/kf2VF3wyAOj
	 iY9SDhBo18GnhRhTRO7cksXICrjOzSjCAXWDjOe9Of1D1FWhlBLCYz1Jpk194MuKWAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z2r47HpYTx4Nx7XzMO5qdAbcujhZviheFciOkgnDU7c=;
	b=3S27v0SSoiMGCa6CA6IBA9142wtN8xRm9GJXIIVZPl6JTwMByI3yr5JCKCBn+FN+Igx9
	 NwnQ/yVF420hIUk/exPITJn41GwiqoJyXmbn/PpFc5bJb8lK1+XGVIQIq3ScFz54qNNhk
	 0n0gI69+yEgrdqUCWQfGjopSwlC/T4yWkLw4wZ4xHkBJyubKYVzusuqNCE/yLZnaHwcz/
	 c5QvwAlngia15myFWtimdk8wLm6I7yd+iGrUZsbF0ppPmEsUbN1xrx2jG3FLzQPYDFs7c
	 ZwsXct4UAL5qsqnDzlEKH1M0fNpnfC2Vb8qZ6Z87KAMoPJCf8hW4CfVCf6f98/QIiNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgHGHetM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A257606A337
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 19:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A257606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgHGHetM
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681ea3db2b7so1032295d50.3
        for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 11:03:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797966204; cv=none;
        d=google.com; s=arc-20260327;
        b=ZFNhX8mWe9YeIvfUYp5AYiu8wDChBXxW989eoY6TSn+iU2n7GeSNVmWfbRx0FbTnkZ
         HNfobEfyV64wgBu+X+kpHTu7qGCVDbgQWsSf3gAJMzgZdAJJ/Zy6W68ZO1BSK57ioFmn
         P0LsqnAn6F5vAMqfbbhtAPCMH+tTzYDkNU03LOlsNW5nKmX3FxwPJt4+AsQW5uNliZQy
         kbJlGq21iggEB9rCrmm8aTH2v0Ofz+vtVQMddjZOOQxhyu+MzMLSdy9Vew/uDnTLlZVP
         XIyXmwgGacWxTwtg+OMCqp1mgWhGf8WV2/KnOJ1CmpnEtCOxQX5QZaP/U8GU5vZOss/Q
         FMLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z2r47HpYTx4Nx7XzMO5qdAbcujhZviheFciOkgnDU7c=;
        fh=z7fXC/ZYUGIxU81ofDqHGrwSAuuoQ6LRhbYGo6ogjy8=;
        b=jQQEM5r8cfxNKVo0oKZcwfJCi91tlfdlTzv5q4EtkFEIW2jZkYeKBQicSop5zN1p6T
         WV1HikTvDKgYRXdpZE/nZ16QiRNsutJuj6fFw2PhDRFWWe/v6fbJy7qJPRuLSz2vDrpS
         y4w0U21puaGSreE3reuX/hbPkzdnOnUMXqIfmwEqUGkWKXWDSZfOJ9iXNXq3akQQqnbq
         HNlhyxESK/Sl0zFjldD7D9C/fOEfAXuKyAbB9KNDWzW/bsBgfOyiplh0GOEfqk+qYpbe
         Os9OgdiHRMjR6WHmGMQ499b+fU02dnhlEi3N8m2ToaUExE2rNK3gyp3wXKOtoehNx0fl
         fW1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966204; x=1798571004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z2r47HpYTx4Nx7XzMO5qdAbcujhZviheFciOkgnDU7c=;
        b=GgHGHetMn7cD4D35iEqGLtClBry5y05gusMHc6qM2b8lzgJALt3TJyDwCaFvIROWM2
         05vKJxukBGOz0AU5YL02tsMCK2BKgYwDw/FUnueCrYZoDzhkw7FHhJFI0ihQCq5X164d
         XBgtOqkpT6O9sMISQMBNqTeZw8FjkqOhSrcZQUOtiC18e9vQtsaI2FOH1uiq3sP2uT2O
         fKUcHMF8Wp0XVyEh5EFqoCBtLV9r+cG3UuvYPJBILz74LSWX5rr4RODZQ3DN8e6wVD1D
         8RNS1YelHMuwrrsgNheR+BrhiCB5UOOCzYiNO7Kd3gAE+jZN4ObJLaLymr4bfe+3KU1a
         OecQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966204; x=1798571004;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2r47HpYTx4Nx7XzMO5qdAbcujhZviheFciOkgnDU7c=;
        b=DcVTPlE7IpDcBON+DN8Z8+qWeSvVPgfNBVXL6NbGVSfHG12JA0UEN9OcVnWG5o831C
         dqMylECylAj2nziwrRP5KDOqPyc3iCskS2HY4NyFePN+Fq7q7lMvJPgrqzmW94FS5mCG
         xUiWHtR3bQgloAlW5tJ5+4XQGIikrqi2hvkwh604zhtg49ENsXAeg3KppAl8fEp270An
         HScp7Wm0ciWSRUHs58PWPmf6fiJ3ooLohS0pQmVRLF5vSZu5nBz57mS23X20U5ckLa9y
         w/qhik/skCGWSEA0sVRZMJH0EsZCC04NeMwAmQQENBpji2rAfbT8CX85BLPgxHP+iYiw
         0K9g==
X-Forwarded-Encrypted: i=1; AL+hErGwKjqYhuPxxoWnsdKze4eo6GZWgg2NOV0zjFeD1Fjc6bq7Dept0RLhhEGh68npaftAVvZJuI+JElVg6c9Jl8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOOQfhod8sISnaMpbhhh2OWf4BGUpS3Ba+0VwgIj8TOphJ761g
	Xna2xXvViBJ5EIc4bneuBNmEHV4TezdEwbXcwUWwrbvYJGpKLN//deFW3lnsTwBXRp15ad1fq5k
	13fFFPhyEdUtX+41R89HB7R+m8vg/F2k=
X-Gm-Gg: AZFdTZeYlAyxppkdqiXit7x+Voct5/qOe37TjTkjpOqIwaH0ALAZ2JYbqYz6EyQ7Nfz
	2EQi5AtPk+rNtPC8ogAtkixE1nCW9oquFEvuBBmOqM1aqWTOF4dVgA58DY7wi8vwqtKK2zQKGEU
	yNvWHxvI0eorsVmFYzJtZpkeDf8q4CHW/srvZTpF439Y6rZJVi1Drwi4enBYoJNq2NAEneYrmUz
	jU20tKfkZWKSIhhE6ORHbdVns9KWwdASQVTc5Yfsfj5pLipqkSZBDCX4uv/8CjAYG48eQ2dHJkq
	mX0Rq95/o98OVam/p+BtN6QbtqmdvZcEpRzCFmawMknYt/1LDAoGTHfMUvsyRyyCxnl+WiwpdnA
	floePtzSpSuGUZ4qq0W7J2HfSbD+lo8XDuxdM/g2CGVjxzh0Gh2YpW3pLsoxMBsHV8O3wsfvxq2
	3SyZbeKx85t5ci
X-Received: by 2002:a05:690e:138e:b0:680:abd7:d4ae with SMTP id
 956f58d0204a3-6820eb9e6e0mr1017911d50.94.1797966204077; Tue, 22 Dec 2026
 11:03:24 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111170528.495116-3-bestswngs@gmail.com> <20261115112058.GA3951124@shredder>
In-Reply-To: <20261115112058.GA3951124@shredder>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 23 Dec 2026 03:02:47 +0800
X-Gm-Features: Aa3M54qb3cY0ZuFwiwzFGVL0qZ8OEGrJQ4V65J7l3axEg6G7Ms2qILnvRNm-mPc
Message-ID: <CANgPUi3ntQ=ni1kbr-krNw7C=UO2GxifQD1JwPYx1obfOybPnw@mail.gmail.com>
Subject: Re: [PATCH net] net: initialize ICMP error queue opt_stats
To: Ido Schimmel <idosch@idosch.org>
Cc: "David S . Miller" <davem@davemloft.net>, David Ahern <dsahern@kernel.org>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A . R . Silva" <gustavoars@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	bpf@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org, 
	co+beaa1ed2d7aaec16@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 15, 2026 at 7:21=E2=80=AFPM Ido Schimmel <idosch@idosch.org> wr=
ote:
>
> On Wed, Nov 11, 2026 at 09:05:30AM -0800, Weiming Shi wrote:
> > ip_icmp_error() and ipv6_icmp_error() clone a received ICMP skb before
> > building its error queue entry.  skb_clone() preserves the complete con=
trol
> > buffer, while the IP receive paths initialize only the portion aliased =
by
> > sock_exterr_skb::header.  The two functions initialize ee, addr_offset,=
 and
> > port, but leave the final byte containing opt_stats and unused untouche=
d.
> > A TCX classifier can leave bpf_skb_data_end::data_end across that byte,
> > forging opt_stats and making __sock_recv_timestamp() pass skb->len byte=
s
> > from skb->data to put_cmsg().  For a non-linear ICMP skb, this reads be=
yond
> > its linear head.
> >
> > Initialize both bitfields in the two clone-based producers.  Do not cle=
ar
> > the whole sock_exterr_skb because the error receive paths consume the s=
aved
> > IP control-buffer header.
> >
> >   usercopy: Kernel memory exposure attempt detected from SLUB object
> >             'skbuff_small_head' (offset 72, size 59964)!
> >   kernel BUG at mm/usercopy.c:102!
> >   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
> >   RIP: usercopy_abort (mm/usercopy.c:102)
> >   Call Trace:
> >    __check_heap_object (mm/slub.c:8146)
> >    __check_object_size (mm/usercopy.c:258)
> >    put_cmsg (net/core/scm.c:276)
> >    __sock_recv_timestamp (net/socket.c:1061)
> >    ip_recv_error (net/ipv4/ip_sockglue.c:550)
> >    udp_recvmsg (net/ipv4/udp.c:2034)
> >    inet_recvmsg (net/ipv4/af_inet.c:896)
> >    sock_recvmsg (net/socket.c:1159)
> >    ____sys_recvmsg (net/socket.c:2918)
> >    ___sys_recvmsg (net/socket.c:2961)
> >    __sys_recvmsg (net/socket.c:2993)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:94)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
> >   Kernel panic - not syncing: Fatal exception
> >
> > With HARDENED_USERCOPY enabled, the reproducer aborted the unpatched ke=
rnel
> > on its first packet.  With runtime usercopy checks disabled and KASAN l=
eft
> > in report mode, the same recvmsg() returned 59,964 control-message data
> > bytes sourced past a 704-byte skb head.  Beyond offset 1,024, 58,932 by=
tes
> > differed from the prefilled userspace marker, including 6,288 nonzero
> > bytes.  The patched build completed 2,000 packets under both configurat=
ions
> > without a forged SCM_TIMESTAMPING_OPT_STATS message or sanitizer report=
.
> > Networking selftests were not run.
> >
> > Fixes: 4ef1b2869447 ("tcp: mark skbs with SCM_TIMESTAMPING_OPT_STATS")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+beaa1ed2d7aaec16@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> >
> > ---
> >  net/ipv4/ip_sockglue.c | 2 ++
> >  net/ipv6/datagram.c    | 2 ++
> >  2 files changed, 4 insertions(+)
> >
> > diff --git a/net/ipv4/ip_sockglue.c b/net/ipv4/ip_sockglue.c
> > index a55ef327ec93..3ab84a4c31e5 100644
> > --- a/net/ipv4/ip_sockglue.c
> > +++ b/net/ipv4/ip_sockglue.c
> > @@ -429,6 +429,8 @@ void ip_icmp_error(struct sock *sk, struct sk_buff =
*skb, int err,
> >       serr->addr_offset =3D (u8 *)&(((struct iphdr *)(icmp_hdr(skb) + 1=
))->daddr) -
> >                                  skb_network_header(skb);
> >       serr->port =3D port;
> > +     serr->opt_stats =3D 0;
> > +     serr->unused =3D 0;
> >
> >       if (skb_pull(skb, payload - skb->data)) {
> >               if (inet_test_bit(RECVERR_RFC4884, sk))
> > diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
> > index ca3605acb433..85f646f8d059 100644
> > --- a/net/ipv6/datagram.c
> > +++ b/net/ipv6/datagram.c
> > @@ -330,6 +330,8 @@ void ipv6_icmp_error(struct sock *sk, struct sk_buf=
f *skb, int err,
> >       serr->addr_offset =3D (u8 *)&(((struct ipv6hdr *)(icmph + 1))->da=
ddr) -
> >                                 skb_network_header(skb);
> >       serr->port =3D port;
> > +     serr->opt_stats =3D 0;
> > +     serr->unused =3D 0;
> >
> >       __skb_pull(skb, payload - skb->data);
>
> How about [1] instead?
>
> Allows us to avoid potential issues in the future.
>
> [1]
> diff --git a/net/ipv4/ip_sockglue.c b/net/ipv4/ip_sockglue.c
> index e06c1f48ecad..096546727c3d 100644
> --- a/net/ipv4/ip_sockglue.c
> +++ b/net/ipv4/ip_sockglue.c
> @@ -419,13 +419,12 @@ void ip_icmp_error(struct sock *sk, struct sk_buff =
*skb, int err,
>                 return;
>
>         serr =3D SKB_EXT_ERR(skb);
> +       memset_after(serr, 0, header);
>         serr->ee.ee_errno =3D err;
>         serr->ee.ee_origin =3D SO_EE_ORIGIN_ICMP;
>         serr->ee.ee_type =3D icmp_hdr(skb)->type;
>         serr->ee.ee_code =3D icmp_hdr(skb)->code;
> -       serr->ee.ee_pad =3D 0;
>         serr->ee.ee_info =3D info;
> -       serr->ee.ee_data =3D 0;
>         serr->addr_offset =3D (u8 *)&(((struct iphdr *)(icmp_hdr(skb) + 1=
))->daddr) -
>                                    skb_network_header(skb);
>         serr->port =3D port;
> diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
> index ff7a7ffbf983..f932d5a0d618 100644
> --- a/net/ipv6/datagram.c
> +++ b/net/ipv6/datagram.c
> @@ -324,13 +324,12 @@ void ipv6_icmp_error(struct sock *sk, struct sk_buf=
f *skb, int err,
>         skb->protocol =3D htons(ETH_P_IPV6);
>
>         serr =3D SKB_EXT_ERR(skb);
> +       memset_after(serr, 0, header);
>         serr->ee.ee_errno =3D err;
>         serr->ee.ee_origin =3D SO_EE_ORIGIN_ICMP6;
>         serr->ee.ee_type =3D icmph->icmp6_type;
>         serr->ee.ee_code =3D icmph->icmp6_code;
> -       serr->ee.ee_pad =3D 0;
>         serr->ee.ee_info =3D info;
> -       serr->ee.ee_data =3D 0;
>         serr->addr_offset =3D (u8 *)&(((struct ipv6hdr *)(icmph + 1))->da=
ddr) -
>                                   skb_network_header(skb);
>         serr->port =3D port;
>

Hi Ido,

Sorry for the late reply. Using memset_after() looks good to me.
I will send a v2 shortly.

Thanks,
Weiming
