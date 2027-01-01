Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827808;
	b=d1aatDN6LgAuhUNG7IMRKcEtUccu3ZgQ4JDJOpH1iUKt2JVPxX8i1epui2GYmb6dfLRz
	 WEcIj14NcHh1Yzw+QEKFp6M/3Rdfp3Xgf+WI5qOHRlFdnIgHcwUCTxfV2gWL9pYJHOXES
	 2T3Kze0yVnq6BdlODXoafyvej+J4n8vwUB5tOODXdqnQXRQbvUSsIfg4Y0c8o4V9YtE0r
	 SVXiAhzd9WN3gIeG7WAOf5eBe2KjZ1X2kGsvbj8GU/y1MoH/hsFp+W9bbPFXtINFm7b+d
	 ZWoP7k23oecp5qvrLyppcNoHTQlCd42q66jyvl1HUFn4V13QWUVdhPALN6TwQY9ubvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wPoISI5E6UapQd7WaXydBRVQ5dNvRtnVP7BscjA1iO8=;
	b=Nd78dLc7/ngQWYLRdrbz8MIxQ+crawOHALb0Q9mtDm4eSDCcjoVYo/g9Rp8W+opxwUrF
	 s7vtqVFqR/+6UbY/mKtRPvDek9GEXcJPAfxoRdlJEFSlHNfzBeAB7qF+A4J6UngLn5Ens
	 9bXaJ7JAn9xkkxxWE2QLKInggw2IfBGVCe+i0koMguY07OojJQdEbuW5ZusCT5bb/CZ3C
	 DQnt4ExE/H7jPfycKj4KIbtlAxNBRJvecyqM4SfVRNhBIG2rS8Tvsx3OhLBKgeq4E1Fed
	 CLiiEEQrhNAhW7oMWLfz0Q+jhNWNM+fAYOnis8nk4vfeHXGKE89UMW2UWkjxe9iqXlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXTkMOTN;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92B5606A683
	for <linux-hardening@vger.kernel.org>; Fri,  1 Jan 2027 18:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B92B5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXTkMOTN
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38adbe81e8dso10522496eec.1
        for <linux-hardening@vger.kernel.org>; Fri, 01 Jan 2027 10:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827807; x=1799432607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPoISI5E6UapQd7WaXydBRVQ5dNvRtnVP7BscjA1iO8=;
        b=qXTkMOTNyUudb6pU66AnNGGyGEFhoRsJnvhBCdB5Ebiob/tJ29p/qv6z4GwvoxjVUj
         UWs7AELLyWbt/LQQDd5gzp5kFB0uPNogbG+jFvwPcNMneqhIgJkzBaJrhccuR0tuYPDF
         6L89XX4l5DpsMqyoY2A1A0BC63pZ6uVOFXxT9lOe0uYK10tYu5QIhojtcYaqDYMg0wcj
         tdsGA99I+Hdh4p2FzJcntdJ7i2asg6wkfbEY7Xmx6uQybo3zQPNI+qRrBUyvHmaY2XjW
         D0qIAVqxwJfKuwaAAEdAVhkX4SIxzheR+SZQHAR7LlO2jOL/1kXgj+A7sIuJCFacLIS4
         +L/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827807; x=1799432607;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPoISI5E6UapQd7WaXydBRVQ5dNvRtnVP7BscjA1iO8=;
        b=juVLZSlUnCtS94yJuYYbY1Pp8GK1V3E/j/2xwkvAZ60U4K7zgU8AeBpr0uIh4hNmXk
         iD3HCF1uBM2eGcYvdCkb09AeyFMZ3nIGooEc9hagFXjDujbqWi+Ov5+vaHQqqdhJGvL3
         uAhVHQcNfjIHx77Cjh5qsXP+i4J/6DQtQ/t7l9IanWV2JC49RDZILEecnjMQ1fv83ek6
         uMty35ptSJQA4xkxfdg49OJ/D5uVdsIJ95ReZLzQqkyC0ztSb26rPXW5JHvCBpi4LBLP
         uvhdjpeXrkMQ+1jUatKgAdLHDxbxxUU5MMTUX0WYnvASP4f6j4ULlF2XyKTFFcsoCvya
         UX2Q==
X-Forwarded-Encrypted: i=1; AL+hErG5lZ1+yDTC0CKeH9oHPjEKdDut4xGQ0ayyC/PYYapcphYKgWIGkBcY35PQ5bNFNeirjgwErPAb/tABrLP5R9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLXhVQ26E8p6N7dPHT3XsO4+sRjmAdwqkV+js36vVv1HMFmty/
	o8YGwrSGry+/9UAvB/kbZjRKTCFMNQWUMl+N70g9qr1OqmfcmIY1y5ebmNksvEbv/Q4=
X-Gm-Gg: AZFdTZeGSTvoCbS+/ipJhnWO/NllfD8jdvsP1cUgVcaj2Uh+qeTptDkGbBG8/0Zsk8T
	Ga2Kmls7KN21cbnYIDyNr/n2qZi7/L2NuJmyDnURomVyXYAu4XAImRqUcFjyb0xL5Nz5S1Msspq
	u7PNA7ZS555rqB13y+BSm4rPYFCYcdZskvP+emc7s3nR5FEhoOtmRhIn0zLr5OyDnnsLlxk7I16
	zulRq+0OfnZG0y3M6mxm1CucNntikWBI2kR95n/eZw2arF6ZmkM/U8s2LkPiZujZxAv1Ajrvksi
	PQVV6SnW2g/nY4h9beEXl12KYpHc8jds1snO2P6HssHcofwDTZg124u6toVC6SJT/VavhroWwsc
	w2MzmDlPeVDKlIVofpPhs5thkSTTNDF/nIG6IiSzRbEpfhBXCMziNHGQT3Duw3BfGTxZQ04Tchk
	qEMVgte2nXoOYzLId2/7dpAK1RgH5ShiIA89cM/6F8OtFR6/GJsAxw6Ftur5kbLy6Z+IPh7mwoI
	oeyKCelNTMYMHv/9VKe5Vg6Zy/QMkEbmc5ltlnMlpBR5/GBMmpleq+o5Kd1VYcBFJybcjhJayXq
	u0B0XhjAmo5Ef2cOCWKXWnRfeY832sZfNUp886CEOGryRvJvj/gR96OzgzIeQedTEkkfe0afX09
	TdCtaSrsDcJCNoT6VX6blJjAGBkyfVHeGRRCaELzwVwdBiFGu+ziYzipSWwEMPvf4TPDlqhMKW3
	E13i8mZXs8Z7FAaHbDHxYXKOcnhnSgBPE9XxC9zHmz0m65rG2Lw8Ks6vHhw/icdKNN+9uF2Dnzt
	ugvljzNiqmO5yLuarw9mQ==
X-Received: by 2002:a05:7300:3210:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38b2787ba02mr48973157eec.27.1798827806686;
        Fri, 01 Jan 2027 10:23:26 -0800 (PST)
Received: from JB-DELL ([70.9.97.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm81895974eec.27.2027.01.01.10.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:23:26 -0800 (PST)
From: Ievgen Bondarenko <sactransport2000@gmail.com>
To: Kees Cook <kees@kernel.org>,
	Marco Elver <elver@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Will Deacon <will@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-hardening@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] list: Extend CONFIG_LIST_HARDENED to hlists
Date: Fri,  1 Jan 2027 10:22:42 -0800
Message-ID: <20270101182245.1976-1-sactransport2000@gmail.com>
X-Mailer: git-send-email 2.51.2.windows.1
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

From: Ievgen Bondarenko <hi@ibondarenko.com>

CONFIG_LIST_HARDENED catches corrupted neighbours in list_add() and
list_del(). But hlist_add_*() and hlist_del() have no checks, although a
deletion from a corrupted hlist is an arbitrary write, too: it writes
n->next to *n->pprev. This series adds the checks for hlist and
hlist_nulls, and two LKDTM tests.

Without patch 1, but with CONFIG_LIST_HARDENED=y, the new tests say:

  lkdtm: hlist_add_head() corruption not detected!
  lkdtm: hlist_del() corruption not detected!

With it:

  hlist_add corruption. next->pprev should be pprev (...), but was 0000000000000000. (next=...).
  hlist_del corruption. *pprev should be ..., but was 0000000000000000. (pprev=...)

Cost: instructions per operation, counted with QEMU on x86_64, median of 16
runs with some thousand operations each:

                               LIST_HARDENED=n     =y    =y with this series
  TCP connect, accept, close             39592  39652                  39868
  TCP ping-pong, 1 byte                  14624  14713                  14714
  UDP socket, bind, close                 6471   6474                   6489
  create and unlink on tmpfs              9458   9455                   9500

For fork() and exit() the difference is below the noise. The text of this
small kernel grows by 16 kB (0.3%), CONFIG_LIST_HARDENED alone costs 39 kB.

False positives would be the biggest problem of such checks, since an entry
is not added or removed then. So the code which changes ->first or ->pprev
by hand was checked, and the patched kernel ran with an Ubuntu user space:

  - network namespaces with veth, bridge, vxlan, wireguard, tc, xfrm states
    and policies, nftables with NAT, and conntrack including a resize of
    its hash table, with TCP and UDP traffic
  - ext4, xfs and btrfs on loop devices, and overlayfs
  - kprobes and ftrace
  - 73 different stressors of stress-ng

There was no report, also not with CONFIG_DEBUG_OBJECTS=y and
CONFIG_LRU_GEN=y, which both use ->pprev directly. With KCSAN I only ran
the network part, and it found no data race.

I also tested CONFIG_DEBUG_LIST=y with CONFIG_BUG_ON_DATA_CORRUPTION=y, a
build with clang, and arm64 including protected KVM. The KUnit tests for
lists pass on x86_64 and arm64.

hlist_bl, which the dentry cache uses, is not part of this series. I have a
similar patch for it and can send it next, if this is the right way.

Use of tools: I worked on this with Claude Code, an AI coding assistant
(model Claude Opus 5.6). I asked it to look for useful hardening work in
the kernel, and to test the result in QEMU. It found this gap, and wrote
the code, the test programs and the first version of the texts. I read all
patches before sending them.

Ievgen Bondarenko (3):
  list: Check hlists with CONFIG_LIST_HARDENED
  list_nulls: Check hlist_nulls with CONFIG_LIST_HARDENED
  lkdtm: Add tests for corrupted hlists

 drivers/misc/lkdtm/bugs.c               |  56 ++++++++++++
 include/linux/list.h                    |  88 +++++++++++++++++++
 include/linux/list_nulls.h              |  63 ++++++++++++++
 include/linux/rculist.h                 |  12 +++
 include/linux/rculist_nulls.h           |   6 ++
 lib/list_debug.c                        | 111 ++++++++++++++++++++++++
 tools/testing/selftests/lkdtm/tests.txt |   2 +
 7 files changed, 338 insertions(+)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.43.0

