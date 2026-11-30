Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055559;
	b=FNKsU0EvvTYOfH4pdeSZbdaZoyx0ej6f4TLihSha7AZPJf+RyBxaCXWUULlg+D1y0VGl
	 xoWsOdBNa2zFe2Qca+WfWKguMPycmkbBxVXxaRjos1nxnmKuIeNawsSuQbtlUcZ0MlkJ3
	 a4Z5tuyWYLa0PY7M51WGiFInYbzOiXoz1aMnZD5UJ/sGqhL/2xMhzycqrO/rrCAJcvb+k
	 KCZ1eyfunz/iEqyjhMjDmt24l+u1FIQaUCwXZ/dZjnq4AyL15D1wBAJNoYYHPm7EOCiwD
	 ZJbJp0wfseyLMTw0KnhlHS0RqZ19dO7bslfnPEZ/ulZd5LW//v0xNXCG4/Xa3wmFISw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055559;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gWRXUw3iQDLXFNbwSFcAO6V2Q+4+T1xRGgorURdmF/s=;
	b=AHtZX69DwHfBSU+5/6RLyyDzYIbLDtxuR0DPblYYU4tZ1znCX5zD2/KjBZpsLRk51LQh
	 UxpIJJGwZI2mQQM2haoqVUASONAHBgOqts4BSkkiTLpW7RsLaepiHyq54h/OZBMyAqN9H
	 J6zUsNaDbUTZsfvorqzujJ5i4XDhaUk3beuAnc7PQqN+JTOZkNGz766UYjDqnOuGvRFmF
	 HcWrPm37W4Biy+O2n7qPdqwLeRGvVqg2hoGGBKbCO5qgwhVtN3s6GTymoNlBJOlsIlu6x
	 pMXrME1OyG74GR2qCdGETNPoRNOe1HPJ07QVf1+cy9AtFEMnFIgX8EyNDj6hwdACKqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX6NoRjC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA91606A32D
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 16:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX6NoRjC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B781F00925
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 16:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055559;
	bh=gWRXUw3iQDLXFNbwSFcAO6V2Q+4+T1xRGgorURdmF/s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FX6NoRjCu8knfkEPUFvnuRAYlwswNOWt9lefRzNTmXIFycJUgI4oScoRBysl6EB43
	 ELMivDrtXQCbDXW0YZrIVkl+GfrqfMiQRrRU6ghRMOG13tOeyEEQeqjLblCNI/VmIv
	 AcxvYNffAcsgJmePsW+qT8wxWW831bmiIVWq/4VmYasfaECPHpZeXpshHUnEV1z1e3
	 rgRzkE4cG2kVemUq9+08GwSofFdGLCFe6kjxTmdKjY0MYpPnsAUcB58f3Y4EYLAk9c
	 b36inOKRQQtup7dksZRiD9RVnGBXh03x7zmgmAmcVhqUQrRfSssFI88mZEgSjYKDnx
	 E/TnLnO5iZ29w==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a194350so631117566b.3
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 08:19:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH/NpERS/5L9pC5+oZFpnA2stNjpMM0OyBgn11ROjybsQYUyPi0LDEX+l0IlMf4CQof0nyjAHg108S036OZHHg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Iq3cVzul8KyU4JcnzH3/UhJ11P9WFt8/o1uFegOQ3S19JSVqb
	pZxlKy7PuNzU/a9xd3oKAH+eu/dQClR2chDhNEgpA+6JaqGiT5BewmdABXAf38BAlMF0fboj+EU
	9RQ/BK9rQqfVGMRhsFn+TQcol7mRiFxy/IPDL8Q+JdA==
X-Received: by 2002:a17:907:3ccb:b0:c3f:84aa:af0d with SMTP id
 a640c23a62f3a-c513a811d6amr2716967166b.18.1796055557860; Mon, 30 Nov 2026
 08:19:17 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795439990.git.lianux.mm@gmail.com> <7d2e42d489849716d6a4a3b906673959e6d9a28d.1795439990.git.lianux.mm@gmail.com>
In-Reply-To: <7d2e42d489849716d6a4a3b906673959e6d9a28d.1795439990.git.lianux.mm@gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Mon, 30 Nov 2026 08:19:06 -0800
X-Gmail-Original-Message-ID: <CACePvbV1RR7Y+PQaLkZW+b5VQ8f2=8He-j8101SZHnioP6BFXQ@mail.gmail.com>
X-Gm-Features: Aa3M54oFTd2cRGihV-t9MqGfphLEIdV6YNn267Oy7IdoCD-vd6ROJtHbbzh0FGg
Message-ID: <CACePvbV1RR7Y+PQaLkZW+b5VQ8f2=8He-j8101SZHnioP6BFXQ@mail.gmail.com>
Subject: Re: [PATCH v5 17/19] mm/swap: advance the global queue cursor
 directly between priority rings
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
> The allocation walk previously passed a total retry index to the selector=
.
> Each retry translated it back to a priority ring by scanning from the
> beginning of swap_queue. Keep the ring index and the number of attempted
> peers in the task-local cursor instead.
>
> Snapshot the starting device only on the first visit to each ring and
> advance each peer exactly once, including masked entries. Preserve the
> large-folio same-ring boundary and the stale reader-offset correction.
> The selector's complete walk is linear in the devices and priority groups=
;
> device cluster scanning and availability updates have their own costs.
>
> Keep the topology read lock and CPU migration protection across the walk.
> The global selector uses only existing priorities and adds no per-memcg
> device-selection state or ABI. Existing swap charging and limits remain
> in folio_alloc_swap(), whose failure path classifies allocation errors.
>
> The walk no longer returns an ignored internal error to that caller.

Again I did not review much of the rest of the change considering the
alternative idea might impact it.

I will comment on the idea in reply to the cover letter.

Chris
>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
>  mm/swapfile.c | 51 ++++++++++++++++++++++++---------------------------
>  1 file changed, 24 insertions(+), 27 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 0c4452fa53ae..5a8663e9f954 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -194,10 +194,10 @@ struct swap_queue_reader {
>  };
>
>  struct swap_queue_cursor {
> -       bool valid;
>         bool no_fallback; /* Do not descend to a lower priority ring. */
>         unsigned int ring_idx;
>         unsigned int offset;
> +       unsigned int nr_iter;
>  };
>
>  static __percpu struct swap_queue_reader *swap_queue_readers;
> @@ -307,37 +307,39 @@ static void swap_queue_install_readers(struct swap_=
queue_reader __percpu *reader
>         swap_queue_reset_readers();
>  }
>
> -static struct swap_info_struct *swap_queue_get_device(long nr_alloc, int=
 nr_iter,
> -                                                     struct swap_queue_c=
ursor *cursor)
> +static struct swap_info_struct *
> +swap_queue_get_device(long nr_alloc, struct swap_queue_cursor *cursor)
>  {
>         bool rotate =3D false;
>         struct swap_info_struct *si;
>         struct swap_queue_reader_head *head;
>         struct swap_prio_ring *ring;
> -       unsigned int dev_idx, queue_idx;
> +       unsigned int dev_idx, queue_idx, nr_iter;
>
> -       if (!swap_queue_len)
> +       queue_idx =3D cursor->ring_idx;
> +       if (queue_idx >=3D swap_queue_len)
>                 return ERR_PTR(-ENOENT);
>
> -       queue_idx =3D 0;
> -       while (nr_iter >=3D swap_queue[queue_idx]->size) {
> -               nr_iter -=3D swap_queue[queue_idx]->size;
> -               if (++queue_idx >=3D swap_queue_len)
> -                       return ERR_PTR(cursor->no_fallback ? -E2BIG : -EN=
OENT);
> -       }
> -       if (cursor->no_fallback && cursor->ring_idx !=3D queue_idx)
> -               return ERR_PTR(-E2BIG);
> -
>         ring =3D swap_queue[queue_idx];
> +       if (cursor->nr_iter >=3D ring->size) {
> +               if (cursor->no_fallback)
> +                       return ERR_PTR(-E2BIG);
> +               queue_idx =3D ++cursor->ring_idx;
> +               if (queue_idx >=3D swap_queue_len)
> +                       return ERR_PTR(-ENOENT);
> +               cursor->nr_iter =3D 0;
> +               ring =3D swap_queue[queue_idx];
> +       }
> +
> +       /* Consume masked peers too, so every walk remains bounded. */
> +       nr_iter =3D cursor->nr_iter++;
>         local_lock(&swap_queue_readers->lock);
>         head =3D this_cpu_ptr(&swap_queue_readers->heads[queue_idx]);
>         /*
>          * Snapshot the starting offset for this walk. Other allocations =
on
>          * this CPU can move the shared head between retries.
>          */
> -       if (!cursor->valid || cursor->ring_idx !=3D queue_idx) {
> -               cursor->valid =3D true;
> -               cursor->ring_idx =3D queue_idx;
> +       if (!nr_iter) {
>                 if (head->rr_counter < nr_alloc)
>                         rotate =3D true;
>                 else if (head->offset >=3D ring->size)
> @@ -1845,29 +1847,25 @@ static bool get_swap_device_info(struct swap_info=
_struct *si)
>         return true;
>  }
>
> -static int swap_alloc_entry(struct folio *folio)
> +static void swap_alloc_entry(struct folio *folio)
>  {
>         struct swap_queue_cursor cursor =3D {};
>         long nr_pages =3D folio_nr_pages(folio);
>         struct swap_info_struct *si;
> -       int nr_iter, ret;
>
>         percpu_down_read(&swapon_rwsem);
>         migrate_disable();
> -       for (nr_iter =3D 0;; nr_iter++) {
> -               si =3D swap_queue_get_device(nr_pages, nr_iter, &cursor);
> +       for (;;) {
> +               si =3D swap_queue_get_device(nr_pages, &cursor);
>                 if (IS_ERR(si)) {
> -                       ret =3D PTR_ERR(si);
> -                       if (ret =3D=3D -EBUSY)
> +                       if (PTR_ERR(si) =3D=3D -EBUSY)
>                                 continue;
>                         break;
>                 }
>                 cluster_alloc_swap_entry(si, folio);
>
> -               if (folio_test_swapcache(folio)) {
> -                       ret =3D 0;
> +               if (folio_test_swapcache(folio))
>                         break;
> -               }
>
>                 /*
>                  * For large allocations, try every device at the same pr=
iority,
> @@ -1882,7 +1880,6 @@ static int swap_alloc_entry(struct folio *folio)
>
>         migrate_enable();
>         percpu_up_read(&swapon_rwsem);
> -       return ret;
>  }
>
>  /*
