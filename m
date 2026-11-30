Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055352;
	b=kRG1zorXFYx/rD6zHArExSdCtwRD7zgp9Ud7PI9MH400FRVNVPfbm0cYh+0XEV5omJk+
	 e144Ic2UL2XEWDCKRXkbPdaa/lzMADodvOLdnHVzKCCGoQlA4Nr39ZtX2X0N0Yw5T9+Sp
	 +Iz5nck0bLnAv1goKd4/FcEkoshV3dDqDmZbWdqcG5E10oK+7VZ/jrl/ZgxKv5giQrm9A
	 yN8/rwmVCgP86dwTOuyKmWN0CY3ijDcBDU8xztZ2+dmt8Coc8Y+aZks80EYJKZ5RiLp2+
	 CnK596HwEvMzmT9LxDJLqQTDFalLs70BAiksu/B5VVdOwmPnyeq+mPowRq+Rt9XPTpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055352;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AH89oo5cI1RclbtBTjnKu/NYeJ2Nb6ZvSemQKppNlv0=;
	b=jBjascESsjLXEevqvYybrkW6/0qFxq5X6a+crNUCvkd7oqTK40Mt4PEK//q5j4n7on5/
	 lOdvdviB0TDAd0zKq+TleqF2zBBZHEwcNIM/jnE9DpVmXmqv9b1CAKIJ4S0kdQCbX6h5h
	 xMbDgp7edN0tg52KZlExD3D+phu4+qFdAnhlz57sNMTLcNdrgf795VVmPufUxRPuUAbbc
	 vtEDWWjgtUZ5u4rJ2HCm0ddyRfBJ8XmnlaSC2IbchZ164ZF3ishTDRZ4K7B0o4yrPXH44
	 4beqWWo/7u54iaNSb3HHz0EVeZyudPbfdwChBjzNNSW8gKb8sMVi9HvHEq7FRaOU6nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvpP699p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134C7606A325
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 16:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvpP699p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEF4A1F0092C
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 16:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055351;
	bh=AH89oo5cI1RclbtBTjnKu/NYeJ2Nb6ZvSemQKppNlv0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KvpP699pb478bmhHLMD+LeCzztt+5nPGUOgGgZtH1uPXjF1LnA2PkY/+0uhTXsl4x
	 +Z9t+ZuKhKXWgbMo2gknIGsjvlpA+3DQvZewQkV9B0I9G0II9sMPSDGjCFQkRNUicb
	 aBr+UtfXQmGRH4OOpuNg3xPIM80fh7lhu70vSkQX3HFFXFg4B+gTl4JeZIBuTMUwC4
	 D9xOQxEKmj+wEyN12VJrYYPmrrMAx4ula2XMow4PNelMlSYkh3kyO3+qxQ8NrcH6pQ
	 h2yrezFSXOKgdha+GiqcEuT+gThLNNU6x1ddWd6/y7Bst/JdcT1CaSIrFOCltrdoqC
	 VGohmp/VFSAWQ==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5133831027so1484178466b.2
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 08:15:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFaiGksvGiKJqe+TttQfQW58QAEILs8Bvre+p8VESyrTFsITiirW3AW3qVYec23fls8cYaMmq2zngBQY2je0nE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XdxpFIPpkBGqViIBVT/qx4rF0pf6xnGI0J9KGzabpgZjSlxII
	tv+eoUtcR3f2ReEZEuU47zfFpCnb4K8XcU8IVZy08HKTh7qQRCfkTJSvj0zMRUMe6Gbd3EiUKir
	Zju39dE5BE+vTrJA8f8cEP/q2ozqYHMVgXgSggZasOQ==
X-Received: by 2002:a17:906:cb83:b0:c46:645f:cedc with SMTP id
 a640c23a62f3a-c513aada3bcmr2146930266b.46.1796055350646; Mon, 30 Nov 2026
 08:15:50 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795439990.git.lianux.mm@gmail.com> <227a1e9b7213652ee5eca947d2f1c3da88462dde.1795439990.git.lianux.mm@gmail.com>
In-Reply-To: <227a1e9b7213652ee5eca947d2f1c3da88462dde.1795439990.git.lianux.mm@gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Mon, 30 Nov 2026 08:15:38 -0800
X-Gmail-Original-Message-ID: <CACePvbU+rUmogkPu0VXihaS_7dovftuto8wGYad8RvPXCDCo=g@mail.gmail.com>
X-Gm-Features: Aa3M54olEE8-c7mW1si96jVBgzN32bXsF8TAE6WhxAOUbmfkK5535YfoIg8loxc
Message-ID: <CACePvbU+rUmogkPu0VXihaS_7dovftuto8wGYad8RvPXCDCo=g@mail.gmail.com>
Subject: Re: [PATCH v5 16/19] mm/swap: reuse per-CPU queue readers across
 priority changes
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Kairui Song <kasong@tencent.com>, Jihan LIN <linjh22s@gmail.com>, 
	Kunwu Chan <kunwu.chan@linux.dev>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Thomas Gleixner <tglx@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 6:20=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> Inserting a new priority allocates a replacement per-CPU reader array
> even when earlier ring removal left enough storage. An unnecessary
> allocation can add swapon work or fail despite sufficient capacity.

Yes I noticed that problem as well. I am not a big fan of the always
allocate when change topology.

>
> Track the installed reader capacity and retain its high-water mark
> until the queue becomes empty. Reuse existing storage when the new ring
> fits, initializing every valid ring index for the new topology. Prepare
> larger storage outside the writer only when growth is required and
> recheck capacity under the writer before publishing.
>
> Preserve the existing prepare/install ownership and failure rollback
> protocol. Device removal continues to avoid per-CPU shrinking allocation
> under the writer.

I did not review this patch very deeply mostly due to considering an
alternative approach to simplify the current swap queue that does not
involve dynamic allocation of swap queue structures.

I will discuss that idea later. If that works, this patch will most
likely change a lot.

Chris

>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
>  mm/swapfile.c | 28 ++++++++++++++++++----------
>  1 file changed, 18 insertions(+), 10 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 7d932035c961..0c4452fa53ae 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -201,6 +201,8 @@ struct swap_queue_cursor {
>  };
>
>  static __percpu struct swap_queue_reader *swap_queue_readers;
> +/* Keep the high-water capacity until the last priority ring is removed.=
 */
> +static unsigned int swap_queue_readers_capacity;
>
>  static inline bool swap_device_masked(struct swap_info_struct *si)
>  {
> @@ -240,7 +242,7 @@ static bool swap_queue_needs_readers(int prio)
>                         return false;
>         }
>
> -       return true;
> +       return swap_queue_len >=3D swap_queue_readers_capacity;
>  }
>
>  /*
> @@ -288,13 +290,15 @@ static void swap_queue_reset_readers(void)
>         }
>  }
>
> -static void swap_queue_install_readers(struct swap_queue_reader __percpu=
 *readers)
> +static void swap_queue_install_readers(struct swap_queue_reader __percpu=
 *readers,
> +                                      unsigned int capacity)
>  {
>         int cpu;
>
>         lockdep_assert_held_write(&swapon_rwsem);
>         free_percpu(swap_queue_readers);
>         swap_queue_readers =3D readers;
> +       swap_queue_readers_capacity =3D capacity;
>         if (!readers)
>                 return;
>
> @@ -430,7 +434,8 @@ static int swap_queue_add(struct swap_info_struct *si=
,
>         }
>
>         /* No ring at this priority: insert a new one at pos. */
> -       if (!*readers || nr_readers <=3D swap_queue_len)
> +       if (swap_queue_len >=3D swap_queue_readers_capacity &&
> +           (!*readers || nr_readers <=3D swap_queue_len))
>                 goto failed;
>         new_queue =3D kmalloc_array(swap_queue_len + 1, sizeof(*swap_queu=
e), gfp);
>         if (!new_queue)
> @@ -458,8 +463,12 @@ static int swap_queue_add(struct swap_info_struct *s=
i,
>         memalloc_noreclaim_restore(noreclaim_flag);
>         kfree(old_queue);
>
> -       swap_queue_install_readers(*readers);
> -       *readers =3D NULL;
> +       if (swap_queue_len > swap_queue_readers_capacity) {
> +               swap_queue_install_readers(*readers, nr_readers);
> +               *readers =3D NULL;
> +       } else {
> +               swap_queue_reset_readers();
> +       }
>         return 0;
>
>  add_to_ring:
> @@ -502,10 +511,9 @@ static void swap_queue_del(struct swap_info_struct *=
si)
>         }
>
>         /*
> -        * Shrinking the small topology arrays is optional. Keep reader s=
torage
> -        * until a new priority is inserted or the queue is empty: per-CP=
U
> -        * allocation must not run under this writer's noreclaim scope, w=
hich
> -        * can grant backing pages reserve access.
> +        * Shrinking the small topology arrays is optional. Keep reader c=
apacity
> +        * until the queue is empty: per-CPU allocation must not run unde=
r this
> +        * writer's noreclaim scope, which can grant backing pages reserv=
e access.
>          */
>         gfp =3D GFP_NOIO | __GFP_HIGH | __GFP_NOMEMALLOC;
>         noreclaim_flag =3D memalloc_noreclaim_save();
> @@ -548,7 +556,7 @@ static void swap_queue_del(struct swap_info_struct *s=
i)
>                         swap_queue =3D NULL;
>                 }
>                 if (!swap_queue_len)
> -                       swap_queue_install_readers(NULL);
> +                       swap_queue_install_readers(NULL, 0);
>         }
>         spin_unlock(&swap_queue_update_lock);
>
