Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067636;
	b=2WzRUU1bKAGHO3AYfXrRyJxL5i7K2JVhXUHl7AhL8aVSDm8KF4KRcA20K/JdoS1eikeW
	 gIsYdKXEbgB1whGRKFWsFsTYkxafTm6sV64WZxijLBM9Y8dJkP3igRLS0TyRnY0+02BHr
	 CDHRcSKC/p6BkEDNOxy0bSteXLqf4SXGCyD+YprdRrC7q7PhT+b+s2I5TTiJuEnLLxMw2
	 vveO8qWe5R1kk1OSNOH+SggByv7yM5NVbeESIm5cJfUClYQf+kCQXOwI7b5PCtJgROGvQ
	 KhPSylbT/sjwzGF5C8PByebgCFpjQkkzuiW6UUguPbApp7mgtBaMeQNJ760eYkGeCHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4lIseXWjd9JAzz9yQc5OgAf0J7vGzwUDdcbAotZ1lnE=;
	b=Pm/+PUObfVAg944X4vTyGW3uQKRnaHw2MCB1DpZo3sRoZoG6q8IgLsdUiQYoShcxr47j
	 CWPrKGSNbtfIw4YGRdg/zEPjrlxMVna0zDF3WDGElurw+mGKdVUMmfUIvw0HiBvCxRLDl
	 6XM5sExAxKw31Gz2mZtqZXbPirnwjXm1AqIvsS23TVdvNS+Gvu9ZIFyZWN1lVJgdOJqJX
	 BQ/OK66Ahhc/WqdqpmVmeWTOB2zjZ5h/g+AHJLIdEO9+nfJHQolKLZ4UdhEiWCxn98L7c
	 bXZs3HEDEZ8bhwEqHm1fXupsbdwcIM/Bh7t8ucqQJgdRNeqNFlB7SNJhIs476aSO3fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naIPpCLW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0AB606A325
	for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 19:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0AB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naIPpCLW
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-74ab99038afso7028387137.3
        for <linux-hardening@vger.kernel.org>; Mon, 30 Nov 2026 11:40:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067634; cv=none;
        d=google.com; s=arc-20260327;
        b=gB8PXWdUwVyYWuL6Md43PvUJutOudIp2KyDGkr4RaXZ0CGuH5J3lK7x3UrPUxlH6St
         K8cX5SZ5XjnqgsgQm8BunQ+g7h95ReDqVjhTnIKjwVhE1jMVhmuUt2aXErF7GTJ+kNar
         FMnyfGJE2PyPjjwJ0GEz1EgSvjSD3+0I5YlWf+w3590TLgHrgE4P4a5JC9AwIxfo+JZE
         ZLe9E0FCYVnI/f+CaNHbzIXDb/RLSvB56/sLRuonlVqKLO7sO9lqsFm9nYikPbHouEgn
         D0SWGMUXH0pp+0mXiI0XXHqEP8GfIsLrHLOdY4T4jg4GT6NF0xqSPLIwVM86iXnw94HH
         qwRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4lIseXWjd9JAzz9yQc5OgAf0J7vGzwUDdcbAotZ1lnE=;
        fh=0GUbKAMakHK+z+7bb+8c4L4tkcRvTf1CrqSLEqM2458=;
        b=JpN9PR7DuYWV32UUDyTZSAV5+Jy6N/74cWPJEstpdCxabMUwWgIKzysUpnH4Y/Zxxv
         xExkrDFgNgzzTCUjjGNX2trs88Va5Jk1VbwCUrYYsKkWwb+uk+Y1emV/uKmvCr/4YbOn
         dMD2Ufqa997TBepOJGkQf7wT9QZ2G6CEE1F89oy3uT0ISX5lcnWlFxnZ8g+haufO7QBI
         D0VWe1OE4A8Gxz2TO8XA5xFuuQGCs0XXu9/h21w2zEue8OKR4WRvSTuAqSXl9OavAspf
         sMUIrYIAlQ4VpbZizKuRl/DN0jC0qs6kAejIOJQ5KuRxpqUbUU3UJN+uH1ooXXbk1lEa
         ngXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067634; x=1796672434; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lIseXWjd9JAzz9yQc5OgAf0J7vGzwUDdcbAotZ1lnE=;
        b=naIPpCLW4/4KHEZV2XClRQB7v6EkrmGAbQj0DUKuaWdiTwcp4aziMHExfU7zQHjOw/
         zQ15LRV21nuevAfL65E0KVCdeVwPPhpVo5uckhd1cIIoYb1R3mpVCPhvFgNZAHv8OQ8x
         nbr6MEwnZlTq1ocUsGG0Q8W3Tllgk9VPwe74yMwYSMaG48MSQg0U9dfSFRRPxJvr2751
         YuzkAurYk5AIB6TpklJizSnpWV1iIjXwuZRPUBdinVyZRYd9T/g5uyYdeIbUo9PeRL/l
         G4heP//VgleJNYEzE6JKA3/YnyV4EeuPYNSdFMX03C6T7zZ3+1sApohED93zifEtSvjX
         YHZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067634; x=1796672434;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4lIseXWjd9JAzz9yQc5OgAf0J7vGzwUDdcbAotZ1lnE=;
        b=hNdNliTqzzRIMSNynQIWEoI9WpZ4jhY+YKpg3nBQVebSM5suwMsnN279Qy73Vsij0g
         Qj2fIiQQv9PgfkiuDYwx0Zq47LQJU5rdEtLAocqrB7nr1UEDA89hfcngKvSi0QFmqrhR
         g8vCQgE29XmviC4wRwLx3TKmhy1Le1esEYiXQcPPXspxWgvD6TMnJrFg06agFa4H+THH
         9Kp4tzrAzWWGDh0OHBbgzQMTCqH6Ih7XusfJFd+OG4DamSNWWx7gG86R12fNEuQ2DrG1
         WnjsBCuhiiDWMwIFPX/o6BajbnHKggs1C1DGJzlvhq0+M1MQUtRehlYVatmNNxn1tQ0F
         +ePw==
X-Forwarded-Encrypted: i=1; AL+hErEsfIJA1NKN5MdeLRt+IGa1GDyVA/j+Qh+Vldksb8Uo4kt3Ud1QXYbyYH5ltCpGrY/2s7JPYV3PiRwxOeKX+xY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+espVWTKLa1u+6+QBmrKpssckCqdZYdoLj2or5ytF/q4bpPSjn
	p3HyhD6vODPOd6GSh1QTLWM3m7diQ5yeZurpF9sPb9OGVKHHBhkWFPHyw83Y1mSb0XUV10K3Rvo
	KKH6OU18ohAAIS+225+cor8ZRUSuXX1I=
X-Gm-Gg: AZFdTZczQMsRdkIj/VktnRpe6/1Xk0RuC+uP0912nHHKu36LObeSECozjzygI3jzvt1
	Q4iiZmOeCRhicrv3nUNny5paO+fqYaBngnztgRzhx6GLqmXSNKZ+B6oVe8h3qddQ5gqjpchXa6S
	4ljGaxyTkkgaf0+xl0a1OYB8kUfUK0wiHrlfpunm2010QTK7NWqgwkqIq95axlV0BPbQOzbXaxm
	jwncDZTxMw5N1Tu2tZZIxn9WZJQNa6H6G5Om+9oER/KfiuViKEzN6saOoX2U7pzIn+LXTlacXJ6
	2cYJccpwuztfjrEK2OM1V6WYaX+v812LO+Z/0xrhx9m802pW6qOgWERyp8KKprlxeAWlcY0zIUJ
	jhNlGb0mSKmtBCOFbe8eXy9WrdLAN0n/h1NyyQZkZ5VHBMpeFKG6salw/MwADuPxfXyEZMuIOfV
	NcyoWz+mq15Wl28FC86IacidYRKYXWmS5/iEjgofr2f7fEwadfmcAGwxe3SaqPIjVNR/Ne7LG/T
	rbZharfn0pdG//AA2Md3XObrBSPA6E=
X-Received: by 2002:a05:6102:4245:b0:7ce:62a0:6a14 with SMTP id
 ada2fe7eead31-7d7393908e2mr22252951137.9.1796067634360; Mon, 30 Nov 2026
 11:40:34 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129085612.22266-1-jackwallner@gmail.com> <20261129085612.22266-8-jackwallner@gmail.com>
 <20261129173816.1e27aa56@pumpkin> <CAPtfcKhoDEWA=xXQEQEkPJY3Fo-bfy6La0TD8NC9Rhs4k3ZNtQ@mail.gmail.com>
 <20261130104605.52646f5e@pumpkin>
In-Reply-To: <20261130104605.52646f5e@pumpkin>
From: Jack Wallner <jackwallner@gmail.com>
Date: Mon, 30 Nov 2026 11:40:22 -0800
X-Gm-Features: Aa3M54ra8hldZUc59UgeqCe9nFSmHkMU2dCKPnfI0rP01ltD5qt-YZQF-4xwfL0
Message-ID: <CAPtfcKhiEjr4UG3EuB5W28yMdchtoejzo0b3+pScw8R99OX5ZA@mail.gmail.com>
Subject: Re: [PATCH 7/8] vdso/align: Preserve object size through PTR_ALIGN()
To: David Laight <david.laight.linux@gmail.com>
Cc: Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Andy Lutomirski <luto@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Content-Type: text/plain; charset="UTF-8"

Hi David,

On Mon, 30 Nov 2026, David Laight wrote:
> In a quick check (x - (x & 3)) seems to get compiled as (x & ~3).
> That might be enough to keep builtin_dynamic_object_size still
> returning a value while stopping the bloat.

I built it, as

        p + (a) - 1 - (((unsigned long)p + (a) - 1) & ((a) - 1))

with the pointer arithmetic done left to right. In a userspace test it
keeps the object size. On its own it compiles to as many instructions
as the old macro with Clang (3 on x86-64, arm, arm64, riscv and
powerpc, 4 on i386), but not with GCC (5 instead of 3 on x86-64, 6
instead of 5 on i386). In the kernel build it is larger than the
current form on every target, though. I also tried the mask form
p + (-(unsigned long)p & ((a) - 1)).

First, a correction to my last mail: its Clang numbers were wrong.
allmodconfig enables RANDSTRUCT_FULL with Clang, and my before and
after build directories each generated their own seed, so the two sides
had different struct layouts. That changed code in hundreds of
functions on arm and riscv (834 and 351 grew; with the same seed, 28
each). On arm, for example, the stack canary's offset in task_struct
went from 0xc84 to 0x1f7c, which no longer fits in one load.

Below, every build is the series with Alex's changes, and the Clang
builds reuse the base build's seed. The GCC builds have no randstruct.
Function text growth over the objects that use PTR_ALIGN():

                  current   your form   -p & mask
  x86-64 GCC       +1394      +2330      +1941
  i386 GCC          +980      +1802      +1761
  x86-64 Clang      +695      +1686      +2485
  arm64 Clang       +760      +2036      +1700
  powerpc Clang    +1476      +1688      +1456
  arm Clang        +1140      +1468      +1832
  riscv Clang       +704      +1800      +1788

That is at most 0.07% of the text in those objects for the current
form, 0.11% for yours and 0.12% for the mask form. Both alternatives
also lose some of the new checks: 6 of the 18 on powerpc (5 of them in
p10_aes_gcm_crypt()) and one each on x86-64 GCC, arm and arm64. The
current form compiles to the same code as the old macro on its own, on
all eight compiler and target pairs I tried. So I'll keep it.

On x86, arm64 and powerpc most of the current form's growth is in
functions that gained a check; on arm a bit under half (I could not
count the checks reliably on riscv). The two x86-64 GCC functions I
could not explain last time: ismt_access() gains three FORTIFY
"field-spanning write" WARNs from its memcpy() calls (my first count
only looked for __fortify_panic()), and the copies fit, as the
changelog says. ath12k_dp_reoq_lut_setup() is no longer inlined into
ath12k_dp_setup(), which shrinks by 335 bytes, so the function text of
dp.o grows by 86 in total. On Clang the largest growth in a function
with no new check is gf128mul_lle() on arm, at 176 bytes: Clang
addresses the table as array + padding instead of through the aligned
pointer, and the stack frame grows by 80 bytes.

> Although I'd have thought that the compiler could only track the
> size when it already knows the pointer in aligned.

__builtin_dynamic_object_size() does not need to know. Its result is
the size left at p minus the padding, computed at run time. The new
KUnit test hides the starting offset with OPTIMIZER_HIDE_VAR() and
checks the object size exactly, for a heap object and for a struct on
the stack (the member size there is only bounded, since GCC and Clang
differ on it).

> > I'd rather keep that out of this series, but I can send it as a
> > separate patch if you think it is worth doing.
>
> It is definitely unrelated.

Agreed, I'll leave it out.

> Still long, maybe just:
> /* Add padding so the the compiler still knows the the size of @p */

Taken, as:

/* Add padding so the compiler still knows the size of @p */

All of this will be in v2, with the changelog's size numbers and their
explanation corrected.

Thanks,
Jack
