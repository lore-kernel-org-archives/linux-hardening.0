Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054984;
	b=BK02vwksUVv2VturcLphixi81dkyDA84xe/cOZ54mzNV6Oiua4M0NC5n+Z1KlUmV6kmr
	 0+kAr462kBCvFvYEYwt4Q2TprsdhpejTfMDyGAwT22bxFw8OGeypZJTGhQ20S+aQbHpFG
	 VmvCkmPNDIVWagciJdk188PQZvV0omo9pc8TuNtqUsMOF+0X0dxFopnfosCnbPK4hTdUf
	 ofKTKM2fa62ufT0LJ5t7lcUDwt2UU/+wYVB29RPduswcIVUGNEzeiEYy2GBZeolq9JhJk
	 rwZPdxsDhVaZznHRt1Y8XjOuz/Q4Ey+46wGksB4UXWoasIrkcxd5Ke+bV7TUkNgsK+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054984;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8MO4qtXkR0JX57RA3ECj1zOCJBsZx4iwtUYk83f0ynA=;
	b=Yojxs40hyFWxqeXuMbcDPKzqiiI2zAr7A9MeCQQmd5+ScPo5yjWUDaGMsaUBqb60DL5T
	 p5nGvlLxoXzfTPId87biV3nHlJhcXnYoNdAqjCh++vWCxSJaIZJHzFZLyEAghRbPpFliF
	 cYqEUBGoM5chEFDGq9Clq/q0TAIs9sQfGck6yu++I4wWNnmEKsyYwKOwIcvsaX/G/dper
	 RebhfNoxlD5ngN+Fpjawt8Jp80a1kGiRj61RZxuS4SbIHkMGeayIxPoxeiAnlm/4/apXy
	 sElnLbjrhBWAJFIuwi6tbpNxzfAaoxZmtmTedzsaG79cqt/ciSZOgMOFRpnaK+/1irA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ihai4xMf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE672606A32E
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 16:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ihai4xMf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 310161F0089B
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 16:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054984;
	bh=8MO4qtXkR0JX57RA3ECj1zOCJBsZx4iwtUYk83f0ynA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ihai4xMfCoXRrJZhF6DAjbNWUS67jgncQgR3PsQ07LZd9osKXdRiZRWsjr4ynDCi6
	 2VCxnu4To3RE7YjbLLu7I7Sh9OqllEiW1p3CqOq0vxqu+MXRg7pmjW42lch9ChkYxS
	 UH463eHS8bIE/G+k3BNVkIdNFgviZyn/JQ6WfATluo617SNtfR3XrpZE2wPgbX0brt
	 HqR9rlwWmuojzYI0zxhq5rsHY6QjLP/I/a03wmabrchNdgK4GMohT6bpiKxkZmSE0b
	 UMqLbuulBRLmSO++wczH67iblUNSbdy3BAIML/E2M9j7JBcQ3eEVIhR6YliLIARktX
	 2pnq3DS4pALJQ==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5188e17487so765848166b.2
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 08:09:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHa+8rF3jD909JmhMXm4rfQ+j/LNDKm8xD7/rez+2J0/yFK22a56FBdIOlUi0jHSUsPsdI6+Qo1l16cs88XhSk=@vger.kernel.org
X-Gm-Message-State: APuU4Z80d13l8E54DMTYqAwZNEgI/6AKcJepXb4+gK+HMN8TvCsSqF1s
	5sXXddaTaX8zQIwsAh2Hbs2ytq/hDjVeAzny2grW7Nz6jZnapR3RfWZ87X9ZpWwW9BNIxcq1zoj
	clTe20i3BB0rrR8MhC8Yi1WOf/4zexMA7SwL3/OyvHg==
X-Received: by 2002:a17:907:3d10:b0:c2e:3a72:ffbd with SMTP id
 a640c23a62f3a-c513ac8d785mr2798393466b.41.1796054982974; Mon, 30 Nov 2026
 08:09:42 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795439990.git.lianux.mm@gmail.com> <31eee155bb6d4100e78a071cc101b6afd48feb17.1795439990.git.lianux.mm@gmail.com>
In-Reply-To: <31eee155bb6d4100e78a071cc101b6afd48feb17.1795439990.git.lianux.mm@gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Mon, 30 Nov 2026 08:09:30 -0800
X-Gmail-Original-Message-ID: <CACePvbV=CFMZ0T47nQr7+c=CNMC2U2ugGEr2KTEQGD_FauejFg@mail.gmail.com>
X-Gm-Features: Aa3M54oi0H-A7nt_gyRNQsUTibk6diTEIjfYgCyNWXoFsHZfnylXhO7Qn-IepdQ
Message-ID: <CACePvbV=CFMZ0T47nQr7+c=CNMC2U2ugGEr2KTEQGD_FauejFg@mail.gmail.com>
Subject: Re: [PATCH v5 14/19] mm/swap: drop swap active plist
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

On Mon, Nov 23, 2026 at 6:19=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> From: Kairui Song <kasong@tencent.com>
>
> Remove swap_active_head and the associated plist_node. Device identity
> lookups can use the writable swap_info iterator without ordering.
>
> Keep priority ordering for the block-cgroup swap throttle target by
> walking the priority queue under the topology reader. Choose the first
> unmasked, writable, non-offlist device with a backing block device.
> Check OFFLIST as well as the pointer tag because full transitions can
> temporarily leave an unmasked entry, and keep the explicit WRITEOK
> check. The disable transition already publishes its mask before
> releasing the topology writer.
>
> This read-only lookup does not consume per-CPU allocation quotas or
> change retry cursors. It avoids making the throttle disk depend on
> swapon's swap-type assignment order when devices have different
> priorities.
>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
>  include/linux/swap.h |  1 -
>  mm/swapfile.c        | 60 +++++++++++++++++++++++---------------------
>  2 files changed, 32 insertions(+), 29 deletions(-)
>
> diff --git a/include/linux/swap.h b/include/linux/swap.h
> index d31f3f023d36..ce8a800751ca 100644
> --- a/include/linux/swap.h
> +++ b/include/linux/swap.h
> @@ -263,7 +263,6 @@ struct swap_info_struct {
>         struct percpu_ref users;        /* indicate and keep swap device =
valid. */
>         unsigned long   flags;          /* SWP_USED etc: see above */
>         signed short    prio;           /* swap priority of this type */
> -       struct plist_node list;         /* entry in swap_active_head */
>         signed char     type;           /* strange name for an index */
>         unsigned int    max;            /* size of this swap device */
>         struct swap_cluster_info *cluster_info; /* array, one entry per c=
luster */
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index d28dd10c92cc..7d932035c961 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -42,7 +42,6 @@
>  #include <linux/completion.h>
>  #include <linux/suspend.h>
>  #include <linux/zswap.h>
> -#include <linux/plist.h>
>
>  #include <asm/tlbflush.h>
>  #include <linux/leafops.h>
> @@ -91,12 +90,6 @@ bool swap_migration_ad_supported;
>  static const char Bad_file[] =3D "Bad swap file entry ";
>  static const char Bad_offset[] =3D "Bad swap offset entry ";
>
> -/*
> - * all active swap_info_structs
> - * protected with swapon_rwsem, and ordered by priority.
> - */
> -static PLIST_HEAD(swap_active_head);
> -
>  static inline struct swap_info_struct *__swap_iter(int *i, unsigned long=
 flag)
>  {
>         lockdep_assert_held(&swapon_rwsem);
> @@ -3533,7 +3526,6 @@ static void __swap_device_enable(struct swap_info_s=
truct *si)
>         spin_unlock(&si->lock);
>         atomic_long_add(si->pages, &nr_swap_pages);
>         total_swap_pages +=3D si->pages;
> -       plist_add(&si->list, &swap_active_head);
>         add_to_avail_list(si);
>  }
>
> @@ -3553,9 +3545,8 @@ static int swap_device_disable(struct address_space=
 *mapping,
>         int err =3D -EINVAL;
>
>         percpu_down_write(&swapon_rwsem);
> -       plist_for_each_entry(si, &swap_active_head, list) {
> -               if ((si->flags & SWP_WRITEOK) &&
> -                   si->swap_file->f_mapping =3D=3D mapping) {
> +       for_each_avail_swap(si) {
> +               if (si->swap_file->f_mapping =3D=3D mapping) {
>                         err =3D 0;
>                         break;
>                 }
> @@ -3581,8 +3572,6 @@ static int swap_device_disable(struct address_space=
 *mapping,
>         spin_lock(&si->lock);
>         del_from_avail_list(si, true);
>         spin_unlock(&si->lock);
> -
> -       plist_del(&si->list, &swap_active_head);
>         total_swap_pages -=3D si->pages;
>         atomic_long_sub(si->pages, &nr_swap_pages);
>
> @@ -3907,7 +3896,6 @@ static struct swap_info_struct *alloc_swap_info(voi=
d)
>                  */
>         }
>         p->swap_extent_root =3D RB_ROOT;
> -       plist_node_init(&p->list, 0);
>         p->flags =3D SWP_USED;
>         percpu_up_write(&swapon_rwsem);
>         if (defer) {
> @@ -4317,12 +4305,7 @@ SYSCALL_DEFINE2(swapon, const char __user *, speci=
alfile, int, swap_flags)
>         if (swap_flags & SWAP_FLAG_PREFER)
>                 prio =3D swap_flags & SWAP_FLAG_PRIO_MASK;
>
> -       /*
> -        * The plist prio is negated because plist ordering is
> -        * low-to-high, while swap ordering is high-to-low
> -        */
>         si->prio =3D prio;
> -       si->list.prio =3D -si->prio;
>
>         /*
>          * Publish swap_file before making the percpu ref live, then add =
the device
> @@ -4450,7 +4433,33 @@ int swap_dup_entry_direct(swp_entry_t entry)
>  #if defined(CONFIG_MEMCG) && defined(CONFIG_BLK_CGROUP)
>  static bool __has_usable_swap(void)
>  {
> -       return !plist_head_empty(&swap_active_head);
> +       return READ_ONCE(total_swap_pages) > 0;
> +}
> +
> +static struct swap_info_struct *swap_queue_first_usable_bdev(void)
> +{
> +       struct swap_prio_ring *ring;
> +       struct swap_info_struct *si;
> +       unsigned int ring_idx, dev_idx;
> +
> +       lockdep_assert_held(&swapon_rwsem);
> +       for (ring_idx =3D 0; ring_idx < swap_queue_len; ring_idx++) {
> +               ring =3D swap_queue[ring_idx];
> +               for (dev_idx =3D 0; dev_idx < ring->size; dev_idx++) {

It seems this pattern is repeat a lot. Maybe consider create a
for_each macro to does the two level of loop. You will need an
end_for_each macro to terminate the two levels of looping.

> +                       si =3D READ_ONCE(ring->dev[dev_idx]);
> +                       if (swap_device_masked(si))
> +                               continue;
> +                       si =3D swap_device_unmask_ptr(si);
> +                       if (!(READ_ONCE(si->flags) & SWP_WRITEOK))
> +                               continue;
> +                       if (atomic_long_read(&si->inuse_pages) &
> +                           SWAP_USAGE_OFFLIST_BIT)
> +                               continue;
A lot of this test logic should be part of the for each macro as well.

> +                       if (si->bdev)
> +                               return si;
> +               }
> +       }
> +       return NULL;
>  }
>
>  void __folio_throttle_swaprate(struct folio *folio, gfp_t gfp)
> @@ -4474,14 +4483,9 @@ void __folio_throttle_swaprate(struct folio *folio=
, gfp_t gfp)
>                 return;
>
>         percpu_down_read(&swapon_rwsem);
> -       plist_for_each_entry(si, &swap_active_head, list) {
> -               if ((si->flags & SWP_WRITEOK) &&
> -                   !(atomic_long_read(&si->inuse_pages) &
> -                     SWAP_USAGE_OFFLIST_BIT) && si->bdev) {
> -                       blkcg_schedule_throttle(si->bdev->bd_disk, true);
> -                       break;
> -               }
> -       }

I think if you create the new for each loop macro using the swap
queue. That will match to the orighnal plist_for_each_entry pretty
well. The code diff will be smaller and easier to review.

Chris

> +       si =3D swap_queue_first_usable_bdev();
> +       if (si)
> +               blkcg_schedule_throttle(si->bdev->bd_disk, true);
>         percpu_up_read(&swapon_rwsem);
>  }
>  #endif
