Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801514;
	b=YKNLmkwyNdAVpZBXo+ljx7QkAnYYfQXUnwrhU/zZPIs/5mDlAetMnkulv4zJTmVRMFuP
	 hWi+M9qawN0FrZCEfyOGw0c9TBYp0tjjGY6E8TnKSA6aSQaMee2guVYA7R5ImJwpORCA4
	 2eNtMDNc9X/U0rdUchq+HHK8jeefx1rW22qQePh39uz/mmvIyEPXc6A1pXZ5lGEoovzSy
	 HTRMfcI90QWkYUb3Xxq3wSohNW1Wd9pnN5nd5rKgXR9fyk6L10vRlI8wVq8FUqP1hAKxa
	 9JYFFG+ulK6m6JuDIq/GMV63d/3iwq/hPBkwkIoz8XGCac3w8YElcQtWKl2J+8b2JjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q5upaRT71hnlE6clwzEnQtJ7bozDkQC+zBImBf9UOs8=;
	b=N9MqjnerqTCN6oByWKEscno73QRBjnPcICWrf4Frop2+nufagwrV+QjIUKAFTIy8DGxb
	 Hy0SNAshvmGaqj4zaQT0mgdpKuEd0BNTujpkFoA/Vw2q62cQh2TFQgfJt2KQ3rFYAWzX4
	 AoapuiBbd47TXGbh8+WFDIDV752NT3ecC39HgkDlaiU/ZPbhRQnWP/qXhv7WkPzreN43H
	 RvguSUJKSPuOiJh66+bOYh/lbDwkAK10TG2g1MpRZTF8vNqg17m1tX3VRxycaO3EmyS7M
	 7EzNeCSGNEVXz4h5QyzRsBfA1Wj8VVmB5r3HU7d2KZ7nZYHMMiF4jS/iISO6yW3dyZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEBh2Oqx;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB61606A31F
	for <linux-hardening@vger.kernel.org>; Fri,  1 Jan 2027 11:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEBh2Oqx
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so73730705e9.2
        for <linux-hardening@vger.kernel.org>; Fri, 01 Jan 2027 03:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798801512; x=1799406312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q5upaRT71hnlE6clwzEnQtJ7bozDkQC+zBImBf9UOs8=;
        b=oEBh2OqxnMLIKu4zRh7EneqmzXfrFD8lV30wSGqJDaYEiZwi6rVmeMikth4yUNBITA
         x6hs8sqvd30k7c0Bt6slyfaHNUB4ogTr+2hpDr8VKK7VQjD0JxLjiMgM+NGsQFb7p+ys
         ha+S9n7GwD1w4fFclQ/qRYj5sPASmmS4mJdWmuI19CHMEs+PX4VkHT5nyBPGe3h4oixx
         vnN3r2ypCyzbX+C8NcevGKVBdiLcJkbuOPPuTNoFYcOsY/WpbcgMbOh7sl+cN3JWWNcZ
         GjlKfHg/WQW4sHLuOu4kLGbywqw5tLYza8XV8ooXLVTi1HQJilSTWbtvJfv++jPypV4f
         ChZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798801512; x=1799406312;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5upaRT71hnlE6clwzEnQtJ7bozDkQC+zBImBf9UOs8=;
        b=rF9uex+8JdLUj1vnkqWKE3TReTL3u26WLZm1UZm5xwR75qFM5hRgkm5rtjRBAmHywO
         aGQV4zWgLfwG7RJ3OEbQt1GQkFyqWq9cZ0AnM6Q2xt+x+KVh8/9CYzjm7nbM/euwUVIX
         bfK8Fm8/SCua4T9zczViUVZSHM6gVFu48O6aa2ILeWzvNzFP9DL4Lk8BUgNq0v8ZHmA+
         wCeGJ7vTwEtt/GOUbm3LBbqsEOPIxMuJnxz0TIYoQxJo2ILlEGf8n5JqwDZLbhgoFO/7
         /iLrxvPrWp5cCj409IF3QzXuJ3gSOevDASqWYZAPBimx6qQPtpRm6WFkB2i5DCB7BvaS
         u6rg==
X-Forwarded-Encrypted: i=1; AL+hErF0A5GQggTHpp/l5MpIMcWVHOBR31M+8PBqtvfI21676yc+kxqvixK9dX8DgKfDffnodr2n80m9SzzQ/3nud6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9nwoi+1uiN+boFubwEaJgrRNUo8z15N03W9ap3YMNo8abb5mS
	e38IcIJRNmXWQ9wG1RI0RV+ojNmx+/61fSBJQWLDkhznSLUbatRkbKmf
X-Gm-Gg: AZFdTZeW3lxMzWIJ7XGVvShHtcpDw4uvcsShuurGrrzZ3yz404Yk7OkE6XcBQ5t14TC
	FmXW0VtKoMefQ0p020dXMuBdVlr5PjC0tnMTVtQLwhr70QDN9xFKz+OfljLcXCitxouXy4GrwXO
	UJFCclOjofEbN8NBTjhjEB/FHkA1UtnF5r+8RuFM/zYuuxZSFADuhyDTPvTFfbaetknTpZXRwAl
	DZGlTYssk6BAWyeiFJjIBV8BhC/t6t35E046kkKBLOEHNl9PIHS7XD3MhbnZ3jrJ+YszBWhKGux
	IU0f04zIyxxMdbR1Lr3CY3LHAz/lC04skdMVmJWhhXorZEHAbXZvaoWlvu3BZHuJb1U0CKkluo+
	kySUsE2nAmgPsfYFo8siBlCILND6ThBBQIka4VudZ/hKTERI31wiu+1E926npBGBa8xQe1OIsoJ
	POVFj8Hn17t65L8L/zs62oZNqivuICP+MJO8S836Aaf2iQATi3Bn1QZZy0DIa6heRV9/AlP0mey
	sDH1pO3T/XMMW/618hnHqwfgI/k4w9Y9ZpyLosPHO9zDhwo5Zixm/OYO5ZgiKKWZ1KjGSyquKTG
	k0mWiMF1crznIjgMbLdGdVoimIHG60KHnddV2AyW1d6OyziYB/YbEybFO+F+F/SJqLHDY0CwrOn
	sHddatHY95zYjVmsGTsidfKSNkpjlVKPN138VYx8PqAxrrL+aKK7nqanee0pXdifHoGd4zQ83X6
	ENfzB7UuKdoQh+AvNw+0K+HztFeX+vlMk=
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr310939865e9.7.1798801512231;
        Fri, 01 Jan 2027 03:05:12 -0800 (PST)
Received: from expensify-bounty-vm.epromvcn.oraclevcn.com ([130.61.113.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1196072695e9.3.2027.01.01.03.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:05:12 -0800 (PST)
From: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Kees Cook <kees@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Daniel Micay <danielmicay@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: let stack randomization follow vm.mmap_rnd_bits
Date: Fri,  1 Jan 2027 11:05:11 +0000
Message-ID: <20270101110511.2901389-1-ahmedsabri85@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The top of the user stack is randomized by a fixed 18 bits of 4K pages
(1GB), while the mmap base and the PIE load address follow
vm.mmap_rnd_bits. With 48-bit and 52-bit VA that is 28 bits of 4K pages by
default since commit ac9de62b1902 ("arm64: raise default
ARCH_MMAP_RND_BITS for 48-bit and 52-bit VA"), so the stack has 1024 times
fewer possible positions than the mappings around it, and raising the
sysctl does not help.

Use mmap_rnd_bits for native tasks. Its minimum is 18, 16 or 14 bits for
4K, 16K and 64K pages, the same as the fixed mask, so no configuration
loses entropy.

mmap_base() reserves the whole stack range. At the maximum value the stack
and mmap would each take one eighth of the address space, and mmap_base()
could fall below the highest PIE load address and leave brk() no room.
Stay two bits below the maximum to keep mmap_base() above PIE. One bit
would also do, but leaves only 1.3GB between them with 36-bit VA; two
leave 3.3GB. The one exception is 16K pages with 52-bit VA, where the two
ranges already overlap at the maximum today. The defaults are not affected
by this limit.

The cost is address space: mmap_base() is about 1TB lower at 28 bits and
8TB lower at the maximum, out of 256TB. With 39-bit VA it is at most 16GB
out of 512GB. Compat tasks keep the fixed 8MB, because their address
space is small.

Daniel Micay wrote a similar change for linux-hardened in 2017, linked in
the issue below. It has no limit at the maximum and also covers compat
tasks.

Tested with 4K pages under QEMU, by reading the [stack] line of
/proc/self/maps in 250 (48-bit VA) and 120 (39-bit VA) new processes per
setting. Random stack bits:

                            before   after
  48-bit VA, 18 bits        18       18
  48-bit VA, 28 (default)   18       28
  48-bit VA, 33 (maximum)   18       31
  39-bit VA, 18 (default)   18       18
  39-bit VA, 24 (maximum)   18       22

32-bit programs keep 11 bits, and no stack randomization is done with
randomize_va_space=0. A program that uses brk, large mmaps, a deep stack
and threads still works, also when built with AddressSanitizer or
ThreadSanitizer on 48-bit VA at the default. ThreadSanitizer from GCC 13
fails at 33 bits with and without this patch. Other page sizes were only
compiled.

An AI assistant (Claude) wrote the patch, this text and the tests, working
from the KSPP issue.

Suggested-by: Daniel Micay <danielmicay@gmail.com>
Link: https://github.com/KSPP/linux/issues/279
Signed-off-by: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>
---
Not addressed: mmap_base() and randomize_stack_top() each read the
sysctl. If root raises it during an exec, the stack of that one program
can end up below the gap that mmap_base() reserved for it.
arch_mmap_rnd() reads the sysctl the same way.

KSPP #279 also asks for x86_64. This patch is arm64 only.

 Documentation/admin-guide/sysctl/vm.rst |  3 +++
 arch/arm64/include/asm/elf.h            | 13 ++++++++++---
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 18dd0ac9e..a2dc844c6 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -610,6 +610,9 @@ resulting from mmap allocations on architectures which support
 tuning address space randomization.  This value will be bounded
 by the architecture's minimum and maximum supported values.
 
+On arm64, this value also selects the number of bits used to randomize
+the stack of native tasks, up to two bits below the maximum.
+
 This value can be changed after boot using the
 /proc/sys/vm/mmap_rnd_bits tunable
 
diff --git a/arch/arm64/include/asm/elf.h b/arch/arm64/include/asm/elf.h
index 5a0bd3d38..fe78c38ed 100644
--- a/arch/arm64/include/asm/elf.h
+++ b/arch/arm64/include/asm/elf.h
@@ -131,6 +131,7 @@
 #include <linux/bug.h>
 #include <linux/errno.h>
 #include <linux/fs.h>
+#include <linux/minmax.h>
 #include <linux/types.h>
 #include <asm/processor.h> /* for signal_minsigstksz, used by ARCH_DLINFO */
 
@@ -178,13 +179,19 @@ struct linux_binprm;
 extern int arch_setup_additional_pages(struct linux_binprm *bprm,
 				       int uses_interp);
 
-/* 1GB of VA */
+/*
+ * Native tasks follow vm.mmap_rnd_bits, whose minimum gives 1GB of VA. Stay two
+ * bits below its maximum, so that mmap_base() remains above the highest PIE
+ * load address (except at the maximum with 16K pages and 52-bit VA).
+ */
+#define STACK_RND_BITS			min(mmap_rnd_bits, mmap_rnd_bits_max - 2)
+
 #ifdef CONFIG_COMPAT
 #define STACK_RND_MASK			(test_thread_flag(TIF_32BIT) ? \
 						0x7ff >> (PAGE_SHIFT - 12) : \
-						0x3ffff >> (PAGE_SHIFT - 12))
+						(1UL << STACK_RND_BITS) - 1)
 #else
-#define STACK_RND_MASK			(0x3ffff >> (PAGE_SHIFT - 12))
+#define STACK_RND_MASK			((1UL << STACK_RND_BITS) - 1)
 #endif
 
 #define COMPAT_ELF_PLATFORM		("v8l")

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.43.0

