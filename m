Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721184;
	b=idBylMv16nmim/LZHbFfePaq9gk7zvq/EsOLWdldeLzulbvLwfS/gPjhPmM0BAzlLPuY
	 Sl8s91ORjdPOJCUq9pHvQ+Tmm9tFbjNf0M3aVWbNEk07skzC5CXa2ZfKKNtsEwN/bV77a
	 V2qD2HbsKYc72YqRpxqFvawUZGb0dJOpPQv3EX7OrrEqlpcUw2uo8c4JurR3qwpOacfzn
	 YwG0HYJjwOKTKdB10H2v1YQfNA4tAA5ka48BoE4MkFnax7Iga7XKFE/lca0xQMTJOaLxm
	 SDbKVJ5nH3g8ncbjVdL7hNiGJQrLmJzLU3sGf6SX71fZSw6XxEEn1zHVjF0DrqP7CNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VmCeGXogdxIl4npAa0yAUZBKfDZvneduW/01hjqpG4w=;
	b=hO08+pVIMjo0EiTjx2yZO/TAgjWZ/zA077IquuJZSTabzMbrxlmSp9lA8uZj8yxJNa4U
	 rKnirVLGyFmjchnPpT8JZOJ3OCPWfRjysCJyqux3bKcr7DjCJuZfgkhgLaAneLcffWf13
	 QIKAJiyh1+NfED1Lw5l/re4gAhTzrrhGEYAt21F1S76VZKhha5NCKAnRMlE9twXwR2Fq0
	 Vsbyx9QhjO/RHNjaEjp7hSQup8ypkkEW12Pr/xyQeZMcBawSNOqAvdu1+1HQh98QIzrXW
	 zdgovAfnMUMLTSdBpbqVFYot1LsAD7HRjgyGZcq8Xi20oWRNSytzFkGrFqq97RA/Pvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DxlRXbFS;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B37606A31F
	for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 12:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DxlRXbFS
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59f8a10782so910319966b.2
        for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 04:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721182; x=1799325982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VmCeGXogdxIl4npAa0yAUZBKfDZvneduW/01hjqpG4w=;
        b=DxlRXbFSDPR5En0BxWTMhAOHVAnTbddLFKW/yIl20h+YWkt1ebHBc3jv59toAdpWfH
         RI8HOukJsgRTK1a4qDg361mVxIQVtoialc8AWhuXkr+BUyrpGCCWMDVuKNsBb3XXVNub
         Pov6WJOxs/M3ahO51FEZgCpO06Qh71rOcxljgMFIGUlzLOhwR27bIs5Hg6SxOSKBefwm
         2Egmsm9BhLvOrEM0aWC0rytBPIZa4fizqO23MhSq+S6O9g8MMl9qZVkCQXeyzd3Yk8uJ
         RiVbx/7bWPdkwpBGD8dykG5TPga3Q4aHhqvn6romI6vXCai2fwiz7R0DhJGPlpsgsXTA
         O4Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721182; x=1799325982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmCeGXogdxIl4npAa0yAUZBKfDZvneduW/01hjqpG4w=;
        b=p31qxIOa7e0V8TCaNApXbhEGpu0GoEMA05XRVgPSd/zHtnzw3VuwZfJGk86KkgW4+K
         22Std74cbUiVHPNZddMOuOkIG4R0q8PaOActTbiiwv3wwYzU6nQ9LkyLjGac4YeBE3R5
         ewI2Lcrvy/pYIiQzE3rzQx2n2c8uBjzENyVZ7MEtiH2Rngfbp9+WgqFXSAjS0ZB09Bj2
         4WdKZ/1BqvX1iAwcI16siNqB++iVIsb0vHrhc41CknLh26rg33K+j84in1YF0RsujRj0
         BKhIOwusEGkoDwQUSwjHbQ5lR1wHMIj/pwm4D901VQFeae/BMUMKPGxV77WZUkxXJuj5
         m0Qg==
X-Forwarded-Encrypted: i=1; AL+hErG+FHKHojqh0cgrlbKS8WOWV9QPn3Lu8I4Yl+for+7M92MMNEg1/TxDL3aRynX9RNsmquB3P75CgRk/mqhip3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMNhn4wRgUpS0hKoE3Kq3A1NCnOEvWsJvmDHD/aQM6PKKtz3sA
	VB7Tw5KiefpX/D0xqLDy5oU18APLqIv2M4WEjTC+twt9JvTBXcaz00xA
X-Gm-Gg: AZFdTZeHA2OuJSwYfNTOtRksdR1945P2w3owKVksz4Oac3WqqNP7wT2EDJib75gJsQo
	i8UAcpTbtLw5ACPSrVis47DTU93O7wuTOB710wTMsgaW+XOn4fY/TtjwYjtrwdOks0mdZpBeogi
	HjB/7Chrvv7LKA+xRp8TekWvwaydGIatZleJilXOLUco/flBHjle9JaBVyu7kUHDGZd9WPoCG+u
	FT6elEbweT3uOzxGkIDaCbT5D7K4MNrXQEF4BxmsJ3rkRreuGGR2zYZfzmDe6lolX2wwLu7T/e6
	Hu+oqXam4+Mi42eeNIoOt21Wn38vTjEB2oG2Lor5zEj3SWJrNsS654QmvQq9pYTvVzOH/r9U1Ka
	NL9xqPiV1MNlcmydhK64GtV1PO4qqC+pZhQom1GJHZ2xxZ6crhvM1vU0gcwnLg015GKPyxvY4xc
	suyX6fNs4pRlmbL2KZDg78RqPa/DcGl+DupC0rgAFzQiYbkF/1ChXbKqGXOUHGepxtZ52z3FDUL
	Lg7Y5p8NTEv/z13N0P7b11Xx9JQgB/dRlZoGNFFgNZqSKWlkJsHmztZgr3GZSBFXhw4GAJzjp8u
	Ct3b9tqhWuiO0t0AoI/d0+pS6wxfeMkyekKvKH3n/F7SEwVN+zgzEcR3uBdky2F25SkiUhjnYcJ
	RlJOwFcy8m6ojI9lv
X-Received: by 2002:a17:907:9411:b0:c56:7fdc:e36c with SMTP id a640c23a62f3a-c59ea7f8d24mr1828174366b.25.1798721182235;
        Thu, 31 Dec 2026 04:46:22 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:21 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 0/8] alpha: fix strncat() and clear_user(), tune moves and fills
Date: Thu, 31 Dec 2026 13:45:22 +0100
Message-ID: <20261231124614.1639465-1-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Hi,

This series fixes strncat() on EV67 and __clear_user() on Alpha.
It also speeds up overlapping moves and large fills. The fixes can
be taken independently of the performance changes.

Patch 1 fixes strncat() on EV67. When the count runs out at the last
byte of a quadword, the result can be left unterminated and a byte
farther along can be cleared instead.

Patch 2 adds a KUnit test for this to lib/tests, because the strncat()
contract is the same on every architecture. It fails on EV67 without
patch 1. Kees and Andy, could you ack patch 2 so I can take both
patches through the Alpha tree?

Patch 3 addresses a case where generic C beat the Alpha memmove(). When
overlapping ranges differ in alignment, the old loop does a
read-modify-write for each byte. The new loop combines adjacent source
quadwords. Across 2,992 of these cases per machine, with hot buffers,
the median speedup over the old code was 7.98x on EV67 and 6.99x on
EV56. It costs 288 bytes of text.

Patch 4 moves the EV6 write hint from one to three cache lines ahead in
memset() and memset16(). On the ES40, median time for streaming fills
fell 33.2% at 4 KiB but rose 2.3% at 384 bytes and 7.0% at 448 bytes.
Hot-buffer medians barely changed. The AS4000 uses a different fill
routine, so results from another EV6-family machine would be welcome.

Patch 5 fixes a separate problem with the EV6 __clear_user() loop.
Near the end of a clear, the loop can issue wh64 for a line it has
already zeroed. The fix selects the line the next iteration will
clear. With each hint modeled as clobbering its line, the number of
failed clears fell from 4,872 to zero in 6,184 quadword-aligned tests.

Patch 6 fixes the handling of an unaligned destination in the same
routine. After a partial first quadword, the byte loop can start at
the wrong address. This also happens without write hints. The two
fixes touch separate parts of the routine and apply independently.

Patch 7 fixes the other Alpha __clear_user(), which GENERIC kernels
use on every CPU. The old code zeroes the byte count too early and
leaves the trailing bytes unchanged. Even a one-byte read from
/dev/zero can show the bug.

Patch 8 adds a KUnit test for clear_user(), again in lib/tests. It
fails on EV6 kernels without patch 6 and on GENERIC kernels without
patch 7. Kees, could you ack this one as well?

Using the generic C helpers would leave less assembly to maintain.
Commit 4cb5e246e65c ("alpha: Remove arch-specific strncpy()
implementation") did that for strncpy() once it had no callers left.
strncat() still has callers, and the choice depends on the CPU and
the size of the append.

For seven short strncat() calls modeled on UART and tg3 users, C was
faster in six on the ES40 and in one on the AS4000. For a hot 64-byte
append to a 16-byte prefix, C took 2.14 times as long as the fixed
EV67 code and 3.30 times as long as the EV56 code. The other ten
overrides also had cases where assembly was faster. This series
keeps all 11.

The timings come from user-space harnesses running the kernel routines
on an AlphaServer ES40 (EV67) and an AlphaServer 4000 (EV56). The
distribution of calls in real workloads is unknown.

I booted both machines with all eight patches applied. All 44 tests
in the memcpy, string, string_helpers and usercopy KUnit suites
passed on each machine. The new clear_user() test exercised
ev6-clear_user.S on the ES40 and clear_user.S on the AS4000.

In earlier runs on both machines, a separate /dev/zero test failed
before the fixes and passed afterwards. It checks the returned
count, the cleared range, the surrounding bytes and partial reads
across a page boundary.

All 44 tests also passed under QEMU on DP264 EV6, DP264 EV67 and
GENERIC. Each configuration was built UP and SMP and booted as both
vmlinux and a compressed vmlinuz, for 12 boots in all. The new
clear_user() test also passed on UML, i386 and x86_64.

I used OpenAI Codex to compare the C and assembly implementations,
diagnose the strncat() and __clear_user() bugs, prepare the patches,
write this cover letter, run tests and analyze the measurements.

Thanks,
Magnus

Magnus Lindholm (8):
  alpha: fix strncat() termination at quadword boundaries on EV67
  lib/string_kunit: check strncat() termination across word boundaries
  alpha: copy differently aligned memmove() overlaps a quadword at a
    time
  alpha: issue write hints earlier in the EV6 fill loops
  alpha: avoid hinting an already cleared line in __clear_user()
  alpha: fix unaligned clears in EV6 __clear_user()
  alpha: clear the trailing bytes in __clear_user()
  kunit/usercopy: check that clear_user() clears the exact range

 arch/alpha/lib/clear_user.S     |   2 +-
 arch/alpha/lib/ev6-clear_user.S |  19 +++---
 arch/alpha/lib/ev6-memset.S     |  32 +++++-----
 arch/alpha/lib/ev67-strncat.S   |   2 +-
 arch/alpha/lib/memmove.S        | 106 ++++++++++++++++++++++++++++++--
 lib/tests/string_kunit.c        |  18 ++++++
 lib/tests/usercopy_kunit.c      |  35 +++++++++++
 7 files changed, 178 insertions(+), 36 deletions(-)

base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
