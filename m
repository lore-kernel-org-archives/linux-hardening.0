Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797887014;
	b=jfPHcADns7hbw16PVZs5VWi6f6570ad6gt3MRm/WUtm/GXf8Cs7je2vuigCrhJcyLNI9
	 NM+g/lkSqPygFm3NXm4CIxJQVvWTtFuucOdt6I1toFdqTG9MhIfZvjSr3/LGo0pcMRs88
	 abcfDqnE+/XzkWNfMD6t5Uq6rya9WQQALOx6Rg7oy7KpT6xIb/lrx0T2znXEcVDPLl+1k
	 6P+bAMmw4nXq2x18YJPZbYAehtwsQEqbuX35wEdaGYjVbiHT3oJW5oCfobI7Qc4d5/WdD
	 uySvsYKWONMUcDK0HJ7rY8SKU4BzxcTdfqDcIRj7pHUH36hNhfsI27iGWDjHmTLVYtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yuzIRbOi17hiiXNmz52sinWAXzaI57oklMIPCW4AgRo=;
	b=kx8NtD/Azh1aymYWW+cBWcJz+rUYbucAXrR0TkExCM3a7YrJQjazZbL8sxXR9BDUu60G
	 aHuZ8PlYci00YVQP1+VbvrMqGDvsmrCg1+mwBTp7ezcKIAh1ms+DH5AqdsPb2IwiNWYL5
	 EU1uW8ESkZnzxwamBRshtHM8hKwFAEJWTjwNaNjsMRzkhAGvDOXeBQc1fvOOVwYWRlsnT
	 NeaL/rvl7EHKcODzMnXVpvJ6kFAsl44V3b9DIUv0ULngEKoeVYokzn9WfnfChfeMERkbI
	 uDDCZLHBGVfcX51p0vBtnmqvPlE48ENLHId3GydFXsy7DZtiIn+PsD/mWKSfABuOR+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh7Ip8Cb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E0A606A31A
	for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 21:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh7Ip8Cb
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-9a19d36d2caso15041241.0
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 13:03:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797887012; cv=none;
        d=google.com; s=arc-20260327;
        b=Vp+PuKpxDNmRuo+lfWUPxgExAFkQZ6B5S7Mqqo8UdeXAYoam60HlXGrphO/whddPVP
         UntkHWy5dWode8XIJ8KZtsXqnkXdfb6zgQMA8yqSCQj2bx0apvY99bU/+J/DLhSESPVF
         wX/DUtk0rKthzWB9y0qxdvKSPY7tLpeTxYN9JG5APulL2LzoV6tUvHlio0ZOroeCS5Nm
         K9fg99Akgtizx7azcMl4x141CJ8HhWy/82tyd8KUeW2DAM8B0iGjcy5eKynjte1L+VzC
         iGVZooYUITDFffD3SZMxdikCHibfeOx9sjDAEWEi9IA0CwIA0IeBXS6Kw9w5KUd8pa1x
         F5lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yuzIRbOi17hiiXNmz52sinWAXzaI57oklMIPCW4AgRo=;
        fh=xu+8lKfhkinmCtQm4R4hMRbcRD7pPUs0fjNNaZzptYo=;
        b=CvYtntaC+TEKCPuHoE0BJOCcuHTf+7+UbqQ0cWAgolhRaLkkaKT0s7HF9l2oS/eASe
         rdVd0M5u8fL6ujQdIFHOpWFblhYCy409fb6YQJ8Xs33LXS0ClEEGHaJHfWLgJh7usvx0
         43mokws/jMGggCo4rRcK2ev2GhM9fgeWGcsRqCdTDGPteKMZsQWklbk33fHRO1SV3ty/
         dmTB8sj4S0F6NS4Yrat+JLCrGcv43GRimHKsf39dDTDXEuPSW85Xb2ihkLziiLB0SxMW
         B3PNkZX4+P0Z08lDuze2quR3ZKnoWivj4jk9m26y9s/Kh98KMVjwyFPUhkLe8uedRkxe
         EHKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797887012; x=1798491812; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yuzIRbOi17hiiXNmz52sinWAXzaI57oklMIPCW4AgRo=;
        b=Fh7Ip8CbprlNrJAjux4x7pQbDpog+QOBngIXa7RP1nC3/LkC4yDn+h9DZ78Ez1S/Ti
         scYF/dMt8537i4NCqCb0/GbcCZmXz1mR28MdxN+LGdqqjkCsTW2jsQtdxRiOYQrmXvB6
         jC0nPCi8UWiMq0mzSaGs9JaooLP//3DsVj/56p+AOy0HpVr6fvbNT0h4o1t7QuWiqGMl
         yx507I9t9FLeurJkWC04nSWgbmOX0LzB8WlXQIurLsxraQ03t8cF03J52qoSbeFOoL9I
         DmgealTOkotFMz7UYlD7G5PdfXuJcbRJR8dlQPLjxUm7WumIfBHC2F+XkFQM6EgEHmZS
         62cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887012; x=1798491812;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yuzIRbOi17hiiXNmz52sinWAXzaI57oklMIPCW4AgRo=;
        b=GIWhmk73EOOtKu/++cCmPNt9Rbgz8UQSX1OL7vCAg1FDAMiAPue6BGswnI0hgqsALz
         zUgwe2Wj5egGO/8Rp+J3+uhxWM7lXg0oy464nrDqQyw1zBxRlVJ5Po09e6Q+pGobuuKu
         DguryaW38SkfgBTKhEGWP0IORd7348ORxPYevMkajezqGpYLMhfizSz5ligU6NKQHKoL
         8JHSQCV+e+0alAHC1gzT0ecoNN5eKfl4b67yptmkCqvT07M9Y33QvHBR+PoKs5IlSmN3
         djORme+gOQ+slHbOt37NXatWodu6r66aNSXzg5WTmG+mtkrGNw5YwqYD5fU+B+LiEUlo
         nzPA==
X-Forwarded-Encrypted: i=1; AL+hErH7AM0lj+16HfzO9BPa1zMAQ/PI06Buxd1yqczKypwxzE+sm7dpMM59tOARyD6UYrwzLW6h4qaQQ3OzZ2wlG5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtubvmAVvM11qqS9EFLRi/OJtdBbuyhGZShgnm9x+MVhmJQICi
	DrzpHkSRi9Ijk96J4Ab3LTSUIZyERA2+/thfBBycAuDeinJokJpkc2QNODvI4WIQTY3g4Fpjl8V
	XXLHFBZUAneVz6GXpsEiLVyyCbEchor5EvYe/BPqp
X-Gm-Gg: AZFdTZeJdS3A+ctihZy2/pG94yYc/L5fbmW+dZcQ075VTHGW11AfNYocb9lx/K4MR32
	YEr2QWzwOpiX0bAchDU+G2R58yjiKnWSsFIv7d5yLYQ0qP6N5lkWVsHLFXEy533sNYEO4WC2WAU
	eS4anmhjQopGfH44Z2ZzRcG1hjE0OVB3NhWkhzkXZcpnOIMDlzKWux6w2RXCUYpqk9e2ERT7O/U
	HJmo+SxiVpb7/ENXh9Bxg5AuqO/t/Fnc+XZ9cngoxpu3ByH9MdlxXliyMLtYoyHD2Fs6wHEw7DA
	fo5ypAUFrsnTAbcBSK7+37hw9ZrSduwN2mdlsl3t9/DTUwkNgXLpMRr8ohCRXk3pkk8Lg6ecsZY
	LvpjkTa+DJpF9blquAecAnOqtctlxvN0I9/H7I5ZBhpyfhx9F0BPlzdlqIIZYHkchdAcxeU8P8y
	Ik7dwLqHmRehyiUeRAqKrObXcPkSmHGTRw8dCu
X-Received: by 2002:a05:6122:3d04:b0:5f1:9e8e:f117 with SMTP id
 71dfb90a1353d-5f1d89440c8mr2918676e0c.9.1797887011735; Mon, 21 Dec 2026
 13:03:31 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219013417.3965790-1-kees@kernel.org>
In-Reply-To: <20261219013417.3965790-1-kees@kernel.org>
From: Justin Stitt <justinstitt@google.com>
Date: Mon, 21 Dec 2026 13:03:20 -0800
X-Gm-Features: Aa3M54pPM5XiDXUrfAor8tTPhMYJrdI0b4LhOUSOBU2WiLVjcELhp-ymtREwMog
Message-ID: <CAFhGd8pxc0-T1_g52x+wY+B5tUkCCpEkyJ2o4kubimGJtb=fOA@mail.gmail.com>
Subject: Re: [PATCH v2] ubsan: Allow individual sanitizers to trap
To: Kees Cook <kees@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nicolas Schier <nsc@kernel.org>, 
	Marco Elver <elver@google.com>, llvm@lists.linux.dev, linux-hardening@vger.kernel.org, 
	Mark Rutland <mark.rutland@arm.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	kasan-dev@googlegroups.com, linux-kbuild@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 18, 2026 at 8:56=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
>
> Enabling sanitizers for a given workload tends to be a progressive
> effort across each kind of misbehavior, and have different coverage
> properties. In particular, I'd like to have bounds checks trap without
> losing the warnings about shifts, but the only choices are to trap on
> shifts too, or not to enforce neither.
>
> Add UBSAN_BOUNDS_TRAP, UBSAN_SHIFT_TRAP, UBSAN_DIV_ZERO_TRAP,
> UBSAN_BOOL_TRAP, and UBSAN_ENUM_TRAP, which each make one sanitizer trap
> while the others keep warning:
>
>         # CONFIG_UBSAN_TRAP is not set
>         CONFIG_UBSAN_BOUNDS=3Dy
>         CONFIG_UBSAN_BOUNDS_TRAP=3Dy
>         CONFIG_UBSAN_SHIFT=3Dy
>
> UBSAN_TRAP=3Dy still means that everything traps, and hides the new
> options, as WERROR hides DRM_WERROR. Like UBSAN_TRAP, they are
> unavailable with COMPILE_TEST, so allmodconfig is built as before. They
> need -fsanitize-trap=3D, which means Clang, or GCC 13 or later.
>
> The other sanitizers get no such option: UBSAN_UNREACHABLE already
> panics, UBSAN_ALIGNMENT is deliberately kept from trapping, and
> UBSAN_INTEGER_WRAP is still marked BROKEN.
>
> Have the new options and UBSAN_TRAP select a hidden UBSAN_ANY_TRAP,
> which enables the decoding of Clang's traps on x86 and arm64. Enable the
> trap-only UBSAN_LOCAL_BOUNDS with UBSAN_BOUNDS_TRAP too, teach LKDTM
> about that option, and keep debug.config from trapping.
>
> Tested in QEMU on x86_64 and arm64, with Clang 23 and GCC 16, using
> lib/test_ubsan.c, LKDTM's ARRAY_BOUNDS, FAM_BOUNDS, and PTR_BOUNDS, and
> a module that trips one sanitizer at a time. Each option makes only its
> own sanitizer trap. (Only Clang emitted an enum check, and
> UBSAN_DIV_ZERO needs GCC.) With UBSAN_TRAP=3Dy, vmlinux is unchanged apar=
t
> from LKDTM.
>
> Written with an LLM's help.
>
> Suggested-by: Nathan Chancellor <nathan@kernel.org>
> Link: https://lore.kernel.org/all/20261219000602.GB1622007@ax162/
> Signed-off-by: Kees Cook <kees@kernel.org>

Reviewed-by: Justin Stitt <justinstitt@google.com>

> ---
> v2:
> - Give each sanitizer an option to trap, instead of one to warn despite
>   UBSAN_TRAP (Nathan Chancellor)
> - Say who wants this (me), and why :)
> v1: https://lore.kernel.org/all/20261217110524.2799846-1-kees@kernel.org/
>
>  arch/arm64/kernel/debug-monitors.c |  2 +-
>  arch/arm64/kernel/traps.c          |  2 +-
>  arch/x86/kernel/traps.c            |  2 +-
>  drivers/misc/lkdtm/bugs.c          | 24 ++++++-----
>  include/linux/ubsan.h              |  2 +-
>  kernel/configs/debug.config        |  4 ++
>  lib/Kconfig.ubsan                  | 67 +++++++++++++++++++++++++++++-
>  lib/ubsan.c                        |  2 +-
>  scripts/Makefile.ubsan             |  7 ++++
>  9 files changed, 95 insertions(+), 17 deletions(-)
>
> diff --git a/arch/arm64/kernel/debug-monitors.c b/arch/arm64/kernel/debug=
-monitors.c
> index e271fbac5f827..e6fe7ee6645ed 100644
> --- a/arch/arm64/kernel/debug-monitors.c
> +++ b/arch/arm64/kernel/debug-monitors.c
> @@ -219,7 +219,7 @@ static int call_el1_break_hook(struct pt_regs *regs, =
unsigned long esr)
>                 (esr_brk_comment(esr) & ~KASAN_BRK_MASK) =3D=3D KASAN_BRK=
_IMM)
>                 return kasan_brk_handler(regs, esr);
>
> -       if (IS_ENABLED(CONFIG_UBSAN_TRAP) && esr_is_ubsan_brk(esr))
> +       if (IS_ENABLED(CONFIG_UBSAN_ANY_TRAP) && esr_is_ubsan_brk(esr))
>                 return ubsan_brk_handler(regs, esr);
>
>         if (IS_ENABLED(CONFIG_KGDB)) {
> diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
> index d6391ab20db38..05519f75606ee 100644
> --- a/arch/arm64/kernel/traps.c
> +++ b/arch/arm64/kernel/traps.c
> @@ -1096,7 +1096,7 @@ int kasan_brk_handler(struct pt_regs *regs, unsigne=
d long esr)
>  }
>  #endif
>
> -#ifdef CONFIG_UBSAN_TRAP
> +#ifdef CONFIG_UBSAN_ANY_TRAP
>  int ubsan_brk_handler(struct pt_regs *regs, unsigned long esr)
>  {
>         die(report_ubsan_failure(esr & UBSAN_BRK_MASK), regs, esr);
> diff --git a/arch/x86/kernel/traps.c b/arch/x86/kernel/traps.c
> index 30aa8369957e9..c25e04b71bcba 100644
> --- a/arch/x86/kernel/traps.c
> +++ b/arch/x86/kernel/traps.c
> @@ -448,7 +448,7 @@ noinstr bool handle_bug(struct pt_regs *regs)
>                 break;
>
>         case BUG_UD1_UBSAN:
> -               if (IS_ENABLED(CONFIG_UBSAN_TRAP)) {
> +               if (IS_ENABLED(CONFIG_UBSAN_ANY_TRAP)) {
>                         pr_crit("%s at %pS\n",
>                                 report_ubsan_failure(ud_imm),
>                                 (void *)regs->ip);
> diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
> index 7c799fef89a89..fc0d162dda1f8 100644
> --- a/drivers/misc/lkdtm/bugs.c
> +++ b/drivers/misc/lkdtm/bugs.c
> @@ -414,6 +414,17 @@ static void lkdtm_OVERFLOW_UNSIGNED(void)
>         ignored =3D value;
>  }
>
> +static void pr_expected_bounds_config(void)
> +{
> +       if (!IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> +               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +       else if (IS_ENABLED(CONFIG_UBSAN_TRAP) ||
> +                !IS_ENABLED(CONFIG_CC_HAS_SANITIZE_TRAP))
> +               pr_expected_config(CONFIG_UBSAN_TRAP);
> +       else
> +               pr_expected_config(CONFIG_UBSAN_BOUNDS_TRAP);
> +}
> +
>  /* Intentionally using unannotated flex array definition. */
>  struct array_bounds_flex_array {
>         int one;
> @@ -460,10 +471,7 @@ static void lkdtm_ARRAY_BOUNDS(void)
>         kfree(not_checked);
>         kfree(checked);
>         pr_err("FAIL: survived array bounds overflow!\n");
> -       if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> -               pr_expected_config(CONFIG_UBSAN_TRAP);
> -       else
> -               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +       pr_expected_bounds_config();
>  }
>
>  struct lkdtm_cb_fam {
> @@ -502,10 +510,8 @@ static void lkdtm_FAM_BOUNDS(void)
>         if (!IS_ENABLED(CONFIG_CC_HAS_COUNTED_BY))
>                 pr_warn("This is expected since this %s was built with a =
compiler that does not support __counted_by\n",
>                         lkdtm_kernel_info);
> -       else if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> -               pr_expected_config(CONFIG_UBSAN_TRAP);
>         else
> -               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +               pr_expected_bounds_config();
>  }
>
>  struct lkdtm_extra {
> @@ -577,10 +583,8 @@ static void lkdtm_PTR_BOUNDS(void)
>         if (!IS_ENABLED(CONFIG_CC_HAS_COUNTED_BY_PTR))
>                 pr_warn("This is expected since this %s was built with a =
compiler that does not support __counted_by_ptr\n",
>                         lkdtm_kernel_info);
> -       else if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> -               pr_expected_config(CONFIG_UBSAN_TRAP);
>         else
> -               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +               pr_expected_bounds_config();
>  }
>
>  static void lkdtm_CORRUPT_LIST_ADD(void)
> diff --git a/include/linux/ubsan.h b/include/linux/ubsan.h
> index 3ab8d38aedb8d..e0c787b226930 100644
> --- a/include/linux/ubsan.h
> +++ b/include/linux/ubsan.h
> @@ -2,7 +2,7 @@
>  #ifndef _LINUX_UBSAN_H
>  #define _LINUX_UBSAN_H
>
> -#if defined(CONFIG_UBSAN_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
> +#if defined(CONFIG_UBSAN_ANY_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
>  const char *report_ubsan_failure(u32 check_type);
>  #else
>  static inline const char *report_ubsan_failure(u32 check_type)
> diff --git a/kernel/configs/debug.config b/kernel/configs/debug.config
> index ac878669c1936..7ec68d2cfefed 100644
> --- a/kernel/configs/debug.config
> +++ b/kernel/configs/debug.config
> @@ -27,7 +27,11 @@ CONFIG_SECTION_MISMATCH_WARN_ONLY=3Dy
>  # Generic Kernel Debugging Instruments
>  #
>  # CONFIG_UBSAN_ALIGNMENT is not set
> +# CONFIG_UBSAN_BOOL_TRAP is not set
> +# CONFIG_UBSAN_BOUNDS_TRAP is not set
>  # CONFIG_UBSAN_DIV_ZERO is not set
> +# CONFIG_UBSAN_ENUM_TRAP is not set
> +# CONFIG_UBSAN_SHIFT_TRAP is not set
>  # CONFIG_UBSAN_TRAP is not set
>  CONFIG_DEBUG_FS=3Dy
>  CONFIG_DEBUG_FS_ALLOW_ALL=3Dy
> diff --git a/lib/Kconfig.ubsan b/lib/Kconfig.ubsan
> index 1ecaae7064d2a..d20084927943e 100644
> --- a/lib/Kconfig.ubsan
> +++ b/lib/Kconfig.ubsan
> @@ -13,9 +13,16 @@ menuconfig UBSAN
>
>  if UBSAN
>
> +config UBSAN_ANY_TRAP
> +       bool
> +       help
> +         Selected by UBSAN_TRAP and by the options that make a single
> +         Sanitizer trap, to build the code that reports which one failed=
.
> +
>  config UBSAN_TRAP
>         bool "Abort on Sanitizer warnings (smaller kernel but less verbos=
e)"
>         depends on !COMPILE_TEST
> +       select UBSAN_ANY_TRAP
>         help
>           Building kernels with Sanitizer features enabled tends to grow
>           the kernel size by around 5%, due to adding all the debugging
> @@ -35,6 +42,16 @@ config UBSAN_TRAP
>           out the details of a UBSAN violation. It makes the kernel log
>           output less useful for bug reports.
>
> +         This option makes every enabled Sanitizer trap. To have only so=
me
> +         of them trap, say N here and enable their own options, such as
> +         UBSAN_BOUNDS_TRAP. Those need Clang, or GCC 13 or later.
> +
> +config CC_HAS_SANITIZE_TRAP
> +       def_bool $(cc-option,-fsanitize-trap=3Dundefined)
> +       help
> +         The -fsanitize-trap=3D option chooses which Sanitizers trap. GC=
C
> +         before version 13 can only make all of them trap, or none.
> +
>  config CC_HAS_UBSAN_BOUNDS_STRICT
>         def_bool $(cc-option,-fsanitize=3Dbounds-strict)
>         help
> @@ -78,13 +95,14 @@ config UBSAN_ARRAY_BOUNDS
>           the correct options in Makefile.ubsan.
>
>  config UBSAN_LOCAL_BOUNDS
> -       def_bool UBSAN_ARRAY_BOUNDS && UBSAN_TRAP
> +       def_bool UBSAN_ARRAY_BOUNDS && (UBSAN_TRAP || UBSAN_BOUNDS_TRAP)
>         help
>           This option enables Clang's -fsanitize=3Dlocal-bounds which tra=
ps
>           when an access through a pointer that is derived from an object
>           of a statically-known size, where an added offset (which may no=
t
>           be known statically) is out-of-bounds. Since this option is
> -         trap-only, it depends on CONFIG_UBSAN_TRAP.
> +         trap-only, it depends on CONFIG_UBSAN_TRAP or
> +         CONFIG_UBSAN_BOUNDS_TRAP.
>
>  config UBSAN_SHIFT
>         bool "Perform checking for bit-shift overflows"
> @@ -160,6 +178,51 @@ config UBSAN_ALIGNMENT
>           Enabling this option on architectures that support unaligned
>           accesses may produce a lot of false positives.
>
> +if CC_HAS_SANITIZE_TRAP && !UBSAN_TRAP && !COMPILE_TEST
> +
> +config UBSAN_BOUNDS_TRAP
> +       bool "Abort on out of bounds array indexes"
> +       depends on UBSAN_BOUNDS
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on an out of bounds array index, instead of warning and th=
en
> +         performing the access. With Clang, this also enables
> +         UBSAN_LOCAL_BOUNDS. See UBSAN_TRAP for the trade-offs.
> +
> +config UBSAN_SHIFT_TRAP
> +       bool "Abort on bit-shift overflows"
> +       depends on UBSAN_SHIFT
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on a bit-shift overflow, instead of warning. See UBSAN_TRA=
P
> +         for the trade-offs.
> +
> +config UBSAN_DIV_ZERO_TRAP
> +       bool "Abort on integer divide-by-zero"
> +       depends on UBSAN_DIV_ZERO
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on an integer division by zero, instead of warning. See
> +         UBSAN_TRAP for the trade-offs.
> +
> +config UBSAN_BOOL_TRAP
> +       bool "Abort on non-boolean values used as boolean"
> +       depends on UBSAN_BOOL
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on loading a boolean that is neither 0 nor 1, instead of
> +         warning. See UBSAN_TRAP for the trade-offs.
> +
> +config UBSAN_ENUM_TRAP
> +       bool "Abort on out of bounds enum values"
> +       depends on UBSAN_ENUM
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on loading a value outside the range of its enum, instead =
of
> +         warning. See UBSAN_TRAP for the trade-offs.
> +
> +endif  # if CC_HAS_SANITIZE_TRAP && !UBSAN_TRAP && !COMPILE_TEST
> +
>  config TEST_UBSAN
>         tristate "Module for testing for undefined behavior detection"
>         depends on m
> diff --git a/lib/ubsan.c b/lib/ubsan.c
> index 456e3dd8f4ea8..05bbc0ad795dc 100644
> --- a/lib/ubsan.c
> +++ b/lib/ubsan.c
> @@ -19,7 +19,7 @@
>
>  #include "ubsan.h"
>
> -#if defined(CONFIG_UBSAN_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
> +#if defined(CONFIG_UBSAN_ANY_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
>  /*
>   * Only include matches for UBSAN checks that are actually compiled in.
>   * The mappings of struct SanitizerKind (the -fsanitize=3Dxxx args) to
> diff --git a/scripts/Makefile.ubsan b/scripts/Makefile.ubsan
> index 734a102e6b561..de8cdd69920ac 100644
> --- a/scripts/Makefile.ubsan
> +++ b/scripts/Makefile.ubsan
> @@ -15,6 +15,13 @@ ubsan-cflags-$(CONFIG_UBSAN_BOOL)            +=3D -fsa=
nitize=3Dbool
>  ubsan-cflags-$(CONFIG_UBSAN_ENUM)              +=3D -fsanitize=3Denum
>  ubsan-cflags-$(CONFIG_UBSAN_TRAP)              +=3D $(CFLAGS_UBSAN_TRAP)
>
> +# Without UBSAN_TRAP, each sanitizer can be made to trap on its own.
> +ubsan-cflags-$(CONFIG_UBSAN_BOUNDS_TRAP)       +=3D -fsanitize-trap=3Dbo=
unds
> +ubsan-cflags-$(CONFIG_UBSAN_SHIFT_TRAP)                +=3D -fsanitize-t=
rap=3Dshift
> +ubsan-cflags-$(CONFIG_UBSAN_DIV_ZERO_TRAP)     +=3D -fsanitize-trap=3Din=
teger-divide-by-zero
> +ubsan-cflags-$(CONFIG_UBSAN_BOOL_TRAP)         +=3D -fsanitize-trap=3Dbo=
ol
> +ubsan-cflags-$(CONFIG_UBSAN_ENUM_TRAP)         +=3D -fsanitize-trap=3Den=
um
> +
>  export CFLAGS_UBSAN :=3D $(ubsan-cflags-y)
>
>  ubsan-integer-wrap-cflags-$(CONFIG_UBSAN_INTEGER_WRAP)     +=3D  \
>
> base-commit: f9a8dc781b306222ea9e46d9128d067befdded7b

Thanks
Justin
