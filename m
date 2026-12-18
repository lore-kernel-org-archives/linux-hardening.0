Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627421;
	b=cpXwavNmd8rSnii69NYqLSMTy8RExdoKlVt3vxsjqaue0N7etaxzTYqPAVeC58McoH5x
	 3wOZwv9YWEJb0SgEOdlpp8YaQOYP2BQOZkW7J4tO5a9QAEYnJ5Eq+UEOrvmkJs51EC1NG
	 KXD15lgp/V3F8XIxHVCvcRmy12KbapvcP6mRV7IK7mcemgclH88O3jP1ERG6qjBf9HHN5
	 qfq3gSqwzlmnapgly+9iW6qOVg3CuYoUX+4qx08dTXYBKF7vy13sFCNutvDuYnYicCDXN
	 aYym3PqphQMFjrt+/hJT/MBfnWC5xod9VfCUZ4Rwk6Tnqtpa064K42CpOKPQnxcDRvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
	b=c+cPuu73ZD7XFkfL3MCDJMbicMdqGDbRRh752KOVXK5Uy7wsfPE2oRDc4gcLP/JevmPT
	 EmzK16WXYiSzciFUST9NOnT9Q/4hZc4fAV7jYs8+I7GgLZaPukxDIhXhkScZ7lrAfYK6C
	 Oc/KmPQ/QjF3R+WV77OhqT/XqYx5KBlCOCwnJk+3YZBqSBG9cvwSh8D4jA9fjJdd0dNs0
	 DLaSs7F+VFupKQcGwXz5jdpRwg8yE/GPSwnA6ZDEdqsKXPU+2XeYvNyiRhH5NIryFJRYg
	 B2bVqsHNgcSgDGuCi6xACG+aVYZFVrPM23+uKxDy4kScs8t9ASfMJZPW0hjpVSkmVfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaUWpDeZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD2F606A32E
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 20:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD2F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaUWpDeZ
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-680956596cbso2082849d50.0
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 12:57:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797627420; cv=none;
        d=google.com; s=arc-20260327;
        b=ns1A7BZVfRTeUJnuYynD9Q0pq4YIhQ5UxpvQB6mm4wZumxzpjg7GxV51rF7QBjTUKM
         9Ny8zx/Refmdmblo7BSVAvJU7UvbRThnA6GUWvuzcaEQniz+s+LFHrePvFo1NKKrCXTf
         9wa+9yx75/9tc9S7lU+zBX9myDwUUcilGcUiNvjeWWTycwDba+m9MEFMDJshOppj0ffO
         RBYXFzf95Fe0gPsIWM7O0v35v+H+qZo7RFxN+/aEd9X/D3GRn5SwgVBkTTG42XBZRxgm
         GeWToRX7b2Eq4wridZi67Zwi3lXN0wngUlYdwOIJoAA4JguijKfYq4UxPfXOs+mamMYD
         epjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
        fh=jQgglHyJ/jlsIPdx3RlWEkSqQvKhsYBPnc65+VOe5Ao=;
        b=VwennzdvsnWJbvUBujvQueXNFz3CtFHH/XD7ucSeLPo/4XhFrYyFPyOjm7f4h4t13Y
         MUY7diGOlW3XqMv1rgrORbXx9rsPUVPndHIdQil2ycdsXQlmEWbua7+OghI7jIg03p8y
         mgKFOSvbOZJsr7Cr4+a9eAhpxbcRBfnA9FC1WKQ1bIF3JJOOFqjPN4iCFjxBe+a3s3pO
         yJd7cUA0RvTGNm2PVXV3ss7GS+voihsUQ/WTpjNviw1re/3dgf2tKEQkkRIbOccs/e5P
         xvdU/R1PbbSFbsIAa6gkfh99utBRQgQD5gCm0Lt/Qr4x1FXqVKPYTvSrykqdw+x5zeRy
         raSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797627420; x=1798232220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
        b=gaUWpDeZ7BRXd/GWMrennS+SellpMZxurQtdNESKPn8mzlwhI+eIabtHtzCCUVO1Wa
         Ra434KtbRnucdFYoCAPO5PgkpNByoNy8zE5+hFYrrhEkWvOpSWt+7OERcaQyJXo9Hb7V
         QLpF3b3dGt5xMU88f1lnVDwZB64N5ASmRlZtxzqJlM4nMR+eS1lI4mA8XnJn51JT2N1j
         xOetDNZyF/ETsutx7J7t3tGoNLaxMIqksM5HOUwy6IC8YBy0oj2ks3+K+BE0Y/JWk0S2
         VSBmvWq/apuSiftj7ucYB5fJacmQnmowXrp6fkIEj3+satKL5O4caqkd7KWTmrq3VTA1
         ZcLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627420; x=1798232220;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
        b=H+jJPx/hIlDvxDmaRvh0ptYW0x9S3KrIeSkk9MbFoyNGdhILAHstJqVAC21US5VuwQ
         RpNWoNFMuzoTPPMjJ32KRd0Kbwkv8NwirvBTa+fjoePGJnP/z/85WAgtaRjSuAkO7jXb
         tiYFjfHuKdSoY4sBbcG+MMu9ENauXjbl79pFeB2EBpDYYZjXTj07efdmMlvXIcJ1VUSq
         II1FiqoefJm4SvSsshOPuvxVcNaY7qLsb1nSL0GMSw08EtsY6FGTsv4BfSQuMHpEhv92
         s0yR14xscjZrvB5cCJk7ObuljrlGM5W/kdjChlT0K0yFw4gVxSsqcT6+NEvZBaNUmD+4
         5kYQ==
X-Forwarded-Encrypted: i=1; AL+hErHhQIeg0XeOtD0qEErz2G7lET4ddEN77ctEYa+joZWD0zgFOeR5rdRBQ+aN+BZgT+vh/a1HQmhjYKg1KH6+zVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3KkIze58KVuAOXxbn8YdMcHImuNz3EjNO3Ooucu+3/AJPDlQr
	jT6VLt2mgEt9ZEGPqV7pry3Ja4EvEqIOXg/T2SFJmFnw4yc+pWfWmAxJ4nB177/qYj6vPE+iLxj
	4lPygPjoNUCMWAW2yHhbHQ7+s+4moBKI=
X-Gm-Gg: AZFdTZcPaYvhNQp6INBv0XdyTH5r2PLHHDLOBSlBKcpzA+wQs2yYwS6N10qO56ej4/n
	hPNPo0p1pLTlOXQflqhcAZoPN7dJVXWCMnhrV/waF9FaflvaQbIAodN3RLkqByQ+awdx++o9ec2
	NsrbNjc/h/JaVChqs2obbv5vgq4XQohwZW+Kn72ta17VZJoInWcuuK/7whJAFNudnOMfREssf0z
	IWCyKLtNgEYEUtNzfMk1kxalBATEagoXVBSjoT49nQXmrOFhY/Vtbi/zSNROrLhokbsnl7zYEIK
	J3Y2Wn0lTsKqSfFTL1CwlGFisc3QMoeVl3u0CERMPj+q9lGzwW+yA1Pj1jUbmEW4pdiB8dLLxiS
	ea/QQoPqHf0sE7yCMGtMv6QFByXIfl9YmQxcZ4il4WIJdrl3DzE+QO/WAas2mrBBA3U+8y0n9Vh
	PlvhV7IvpH49UEBQbL3FjBe66jhlGVHWcGqnU3zlp5ETxG3WsdSsS0CkHEk9QWrPH9c/C2RbJsL
	Pa8KQ==
X-Received: by 2002:a05:690e:1189:b0:680:b867:8068 with SMTP id
 956f58d0204a3-680cfac53e7mr1941787d50.108.1797627419957; Fri, 18 Dec 2026
 12:56:59 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 18 Dec 2026 15:56:48 -0500
X-Gm-Features: Aa3M54rFxAz766GvZ-RbYlEb590jrftBMBrcfC8Nt6OR2sWs7p9f2DSSuOHxemo
Message-ID: <CABBYNZKz5Y12O2TCSz0EfSTGV9qA0YixbpF+KGxNvL73GMvKeg@mail.gmail.com>
Subject: Re: [RFC net-next v2 0/5] net: Typed peek and pull of linear skb headers
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, David Heidelberg <david@ixit.cz>, 
	oe-linux-nfc@lists.linux.dev, Marcel Holtmann <marcel@holtmann.org>, 
	linux-bluetooth@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 18, 2026 at 3:19=E2=80=AFPM Christian Sagstetter
<christian.sagstetter@gmail.com> wrote:
>
> Kees suggested adding a typed pull alongside the peek, with Bluetooth
> as the first user [1]. Both helpers derive the size and pointer type
> from one expression, as proposed in KSPP #140 [2].
>
> The NCI receive path can inspect a notification header with
>
>         ntf =3D skb_peek_linear_obj(skb, *ntf);
>
> and the Bluetooth HCI receive path can consume a data header with
>
>         hdr =3D skb_pull_linear_obj(skb, *hdr);
>
> Both return NULL and leave the skb unchanged if the complete object
> is unavailable in the linear head. A successful pull returns the
> original address and advances skb->data by sizeof(*hdr).
>
> The existing skb_pull_data() takes a byte count and checks skb->len.
> Patch 1 checks skb_headlen() there so that both the byte-count and
> typed interfaces enforce the same bound. Is that the right place for
> the check, and should that change go through net separately?
>
> Changes since v1 [4]
>
> - Add skb_pull_linear_obj() and use it for Bluetooth ACL, SCO and ISO
>   headers, as suggested by Kees.
> - Rename skb_peek_data() to skb_peek_linear_obj() to make the linear
>   restriction explicit after feedback from Sashiko [3]. Document how
>   callers can handle split headers.
> - Check the linear length in skb_pull_data() and extend the KUnit case
>   to cover the return value and skb state after a pull.
> - Rebase on net-next db491aea7cb9.
>
> All 32 net_core KUnit tests and all eight virtual NCI selftests passed
> on x86-64 User-Mode Linux. A virtual HCI controller exercised each
> receive handler with a one-byte-short and an exact-size header. Each
> handler rejected the short packet and decoded the expected handle
> from the complete header.
>
> With GCC 16.2 on UML, the .text of hci_core.o matched the explicit
> skb_pull_data(skb, sizeof(*hdr)) calls byte for byte. The same held
> for ntf.o compared with explicit skb_pointer_if_linear() calls. The
> comparison covers only the wrappers.
>
> The four affected objects built with W=3D1 on x86-64 under both
> allmodconfig and allyesconfig.
>
> I asked OpenAI Codex to extend the KSPP #140 RFC following Kees's
> review. It drafted the code, tests, documentation, changelogs and
> cover letter and ran the checks above.
>
> [1] https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org=
/
> [2] https://github.com/KSPP/linux/issues/140
> [3] https://sashiko.dev/#/patchset/20261217171114.1457818-1-christian.sag=
stetter%40gmail.com
> [4] https://lore.kernel.org/netdev/20261217171114.1457818-1-christian.sag=
stetter@gmail.com/
>
> Christian Sagstetter (5):
>   net: skbuff: Check the linear length in skb_pull_data()
>   net: skbuff: Add typed helpers to peek and pull linear objects
>   net: test: Check typed skb access at the linear data boundary
>   NFC: nci: Use skb_peek_linear_obj() for notification headers
>   Bluetooth: hci_core: Use skb_pull_linear_obj() for data headers
>
>  include/linux/skbuff.h   | 30 +++++++++++++++++++++++++
>  net/bluetooth/hci_core.c |  6 ++---
>  net/core/net_test.c      | 47 ++++++++++++++++++++++++++++++++++++++++
>  net/core/skbuff.c        | 12 +++++-----
>  net/nfc/nci/ntf.c        | 20 +++++++----------
>  5 files changed, 94 insertions(+), 21 deletions(-)
>
> base-commit: db491aea7cb921dce7a66e8442d50840eca041c9
> --
> 2.53.0

Looks like there is already something similar sent as an RFC.

--=20
Luiz Augusto von Dentz
