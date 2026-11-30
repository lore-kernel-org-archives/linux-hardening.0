Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053117;
	b=s8ZvQTXpXyk9DB6LAH2Z3uG1XasI6MWpR5267XraeF1TgkDrD4av5NlYI6lZyxE2zti7
	 9kCMQpgK06BalI8yXPVWjzjwvbZ7oNG6jPpdKt1WGJQa1NAJAWwd3L4MdXijR9ctLhjrG
	 u5MHORyMKxaU02hMNuiZuT5QE4ZdVFsSQgc9/S12XUsO+UtX+gAof8pGBBIzGBua/ZHCG
	 6y5D7TbT/2UJ1cRN63Q5Tynenah1RscLqj18bt9G0ZiUFGb6uV5mxOdt1OXEEKaTHCO10
	 AJjCe5JBv/uqrx0k4AWPND0Q5+QkeCQYSD9ZRqTZ5lO9GOKgjjwuXYxyxs04JRc0c1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053117;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3M3dZShW7+JTATXN0QSwpwjgOn+YnCWdPoYPq2ougnI=;
	b=WseF91sE2Gny6EQnxKd5RZFLzV1pOwQcbdLDb2pse72apguail8AG/d2/zMKLdX8MNkF
	 4aRCmWQqiPtSMj7mf4WcWgZw28S2ZeulwKbxppRbj8qxhRFOBuJoyqWPzKzkvDkOoh3xt
	 kONpOMB5Z8M9+hwzdlCxwRKtbnjq1RDFf24EvBqcbslDSX0DOHztKpjgocayeSDQKI5Gc
	 63MIkRHp2L/oiVdiPaLf650RdYRDnovyP3yw/mS2zuC1o1o9h2w+Wex0oIVXbCFVqNqVM
	 KpnD31tPVsVIpNoXHAyD+och7h8YsqoWzOAy4kHJwA9yJ1uSjzm0MEfvdtbLjfcWwsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vua8Qv4I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2450606A325
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 15:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vua8Qv4I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74F221F00931
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 15:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053117;
	bh=3M3dZShW7+JTATXN0QSwpwjgOn+YnCWdPoYPq2ougnI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Vua8Qv4IrTHqwypRCuQAQJnEtDslG6ivysuds+3j3hTfNcdzdQiK3cC3M9hLLxBUt
	 UNmW4Udb3H8NO3LejuNv88CcELNHdYKi8Fu3Jv1sz3z57k1AcoFm+ji3TxbRiU/l7v
	 y8DBtdtRFP2sovt8nLBnLRHm+EKE26PVobgtcMrVeocAi04XMSwuMo9DPWnZvCBth1
	 bW1TnNz6AsHJ0KO0eSwJ0hbxRFfVFD+HWOWmptB22l56znb2lkhXSa8Yd1Xwkr4wRj
	 KTyfCipW+JLikZZh/nU3SiXrdC1nLunSnAZqSDrE0nNBQFv9E1NPtiJslTc6BczI1O
	 4Zizg2SPWa/sw==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c40e30c26a4so2040498166b.0
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 07:38:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFw9aNuOoxgpol6+DwfW2bO80x30BzGXo4uP6IythR6bvFLh6v3hYdqVCqPrs47sZAziI4Fzo3V81XNrkHPR20=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6nCp73x75k1r4P5OWOp1KhQAUJzYHAVUF1j2hW2RGYcBZO1BX
	qrtCCvCd9Oygk+8n5zZ3jv6Je2pEsupUNv/cltcWJ2etsPkM6RFpNvX90u4QVTi5gE/tr2VV+Gh
	cJPC8oeGTuDzO3JGkynSy9qytguwiXiwSLOSL/KdLsA==
X-Received: by 2002:a17:907:9301:b0:c46:78af:6150 with SMTP id
 a640c23a62f3a-c5131585160mr3006855566b.2.1796053116102; Mon, 30 Nov 2026
 07:38:36 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795439990.git.lianux.mm@gmail.com> <7a2be9c40cc82bf1bc1036ae7879ddfa9ac9a015.1795439990.git.lianux.mm@gmail.com>
In-Reply-To: <7a2be9c40cc82bf1bc1036ae7879ddfa9ac9a015.1795439990.git.lianux.mm@gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Mon, 30 Nov 2026 07:38:24 -0800
X-Gmail-Original-Message-ID: <CACePvbWdFpAZTFfrNp=SGiBtppZhV+eG-iJ17LaBzv+Sfh2P6g@mail.gmail.com>
X-Gm-Features: Aa3M54ouP6_P1_Er55rWmdS01T7BX3heof3P5ldYn5MK-z7BHxh0ArzIYNYYx-U
Message-ID: <CACePvbWdFpAZTFfrNp=SGiBtppZhV+eG-iJ17LaBzv+Sfh2P6g@mail.gmail.com>
Subject: Re: [PATCH v5 12/19] mm/swap: remove available list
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
> The allocator now selects devices from the priority queue. Move the
> remaining block-cgroup throttle traversal from swap_avail_head to
> swap_active_head under swapon_rwsem. Check SWP_WRITEOK, the off-list
> state and the backing block device to retain priority-ordered target
> selection.
>
> Remove swap_avail_head, swap_avail_lock, the per-device avail_list field
> and their maintenance now that no consumer needs the available plist.
> Queue masking and the embedded availability state remain serialized by
> swap_queue_update_lock.

The key message is remove the swap avail list. Use the swap active
list and the off list bit to enumerate the available swap devices.

Acked-by: Chris Li <chrisl@kernmel.org>

>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
>  include/linux/swap.h |  1 -
>  mm/swapfile.c        | 33 ++++++---------------------------
>  2 files changed, 6 insertions(+), 28 deletions(-)
>
> diff --git a/include/linux/swap.h b/include/linux/swap.h
> index 6f32de173fb9..d31f3f023d36 100644
> --- a/include/linux/swap.h
> +++ b/include/linux/swap.h
> @@ -289,7 +289,6 @@ struct swap_info_struct {
>         struct work_struct discard_work; /* discard worker */
>         struct work_struct reclaim_work; /* reclaim worker */
>         struct list_head discard_clusters; /* discard clusters list */
> -       struct plist_node avail_list;   /* entry in swap_avail_head */
>         const struct swap_ops *ops;
>  };
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 1e5f88f516c1..1f31a3ae75d6 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -96,21 +96,6 @@ static const char Bad_offset[] =3D "Bad swap offset en=
try ";
>   */
>  static PLIST_HEAD(swap_active_head);
>
> -/*
> - * all available (active, not full) swap_info_structs
> - * protected with swap_avail_lock, ordered by priority.
> - * This is used by folio_alloc_swap() instead of swap_active_head
> - * because swap_active_head includes all swap_info_structs,
> - * but folio_alloc_swap() doesn't need to look at full ones.
> - * This uses its own lock instead of swapon_rwsem because when a
> - * swap_info_struct changes between not-full/full, it needs to
> - * add/remove itself to/from this list, but the swap_info_struct->lock
> - * is held and the locking order requires swapon_rwsem to be taken
> - * before any swap_info_struct->lock.
> - */
> -static PLIST_HEAD(swap_avail_head);
> -static DEFINE_SPINLOCK(swap_avail_lock);
> -
>  static inline struct swap_info_struct *__swap_iter(int *i, unsigned long=
 flag)
>  {
>         lockdep_assert_held(&swapon_rwsem);
> @@ -1711,7 +1696,6 @@ static void del_from_avail_list(struct swap_info_st=
ruct *si, bool swapoff)
>  {
>         unsigned long pages;
>
> -       spin_lock(&swap_avail_lock);
>         spin_lock(&swap_queue_update_lock);
>
>         /*
> @@ -1734,10 +1718,8 @@ static void del_from_avail_list(struct swap_info_s=
truct *si, bool swapoff)
>         }
>
>         swap_queue_mask(si);
> -       plist_del(&si->avail_list, &swap_avail_head);
>  skip:
>         spin_unlock(&swap_queue_update_lock);
> -       spin_unlock(&swap_avail_lock);
>  }
>
>  /* SWAP_USAGE_OFFLIST_BIT can only be cleared by this helper. */
> @@ -1746,7 +1728,6 @@ static void add_to_avail_list(struct swap_info_stru=
ct *si)
>         long val;
>         unsigned long pages;
>
> -       spin_lock(&swap_avail_lock);
>         spin_lock(&swap_queue_update_lock);
>
>         /*
> @@ -1777,10 +1758,8 @@ static void add_to_avail_list(struct swap_info_str=
uct *si)
>         }
>
>         swap_queue_unmask(si);
> -       plist_add(&si->avail_list, &swap_avail_head);
>  skip:
>         spin_unlock(&swap_queue_update_lock);
> -       spin_unlock(&swap_avail_lock);
>  }
>
>  /*
> @@ -3904,7 +3883,6 @@ static struct swap_info_struct *alloc_swap_info(voi=
d)
>         }
>         p->swap_extent_root =3D RB_ROOT;
>         plist_node_init(&p->list, 0);
> -       plist_node_init(&p->avail_list, 0);
>         p->flags =3D SWP_USED;
>         percpu_up_write(&swapon_rwsem);
>         if (defer) {
> @@ -4320,7 +4298,6 @@ SYSCALL_DEFINE2(swapon, const char __user *, specia=
lfile, int, swap_flags)
>          */
>         si->prio =3D prio;
>         si->list.prio =3D -si->prio;
> -       si->avail_list.prio =3D -si->prio;
>
>         /*
>          * Publish swap_file before making the percpu ref live, then add =
the device
> @@ -4471,14 +4448,16 @@ void __folio_throttle_swaprate(struct folio *foli=
o, gfp_t gfp)
>         if (current->throttle_disk)
>                 return;
>
> -       spin_lock(&swap_avail_lock);
> -       plist_for_each_entry(si, &swap_avail_head, avail_list) {
> -               if (si->bdev) {
> +       percpu_down_read(&swapon_rwsem);
> +       plist_for_each_entry(si, &swap_active_head, list) {
> +               if ((si->flags & SWP_WRITEOK) &&
> +                   !(atomic_long_read(&si->inuse_pages) &
> +                     SWAP_USAGE_OFFLIST_BIT) && si->bdev) {

This is where the enumeration changes to use the off list bits. The
rest of the patch is just deleting the available list.

Chris

>                         blkcg_schedule_throttle(si->bdev->bd_disk, true);
>                         break;
>                 }
>         }
> -       spin_unlock(&swap_avail_lock);
> +       percpu_up_read(&swapon_rwsem);
>  }
>  #endif
>
