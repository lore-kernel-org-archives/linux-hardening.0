Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.211.166.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849724;
	b=4CaRijY2EfMBgGOUMGk9NST/Wu07lE8hulMiiwI1QpQ/nkmhh/dCSySxoDgrBQqVE5hw
	 w8muhuB/goqmH8z4XoT8ZjSmT/t0wr2QENLyBX46cCPqGEWAo2kAw4E464zAZWLWuh02Y
	 GOmY33Oi/OeYQHY7+dS3OIIafaNUf9Y6FF9GvfQVBWac0QeB9PDX7QorUaGrWSGCIGiGz
	 1//DAIFkGbQYjE0b5yvY77pk1gRH3EruslhKGM1vndTlGnfEJRmNnS8k+N961CdGsjc41
	 0TCYvwzGTzUb4yqxacY2qEb/oE+n72zFQ8qgrYqdc3rGfv8+skzxItSZmFDgQgx+Ugw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849724;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZTh81cuj37Kuf/mMBiMPsCWrJlekkEzPbr40LAf7DX0=;
	b=33GaS5MiOqO1OhrXXBpyrCa1jnbnt2dx2fRX+5oLpN8kLpNJa4rjPeBS2Y1SV/DbHo8S
	 49I82BXfRoPWltWLTsmBST08Cp7ITyzyJvuUcVtPIkyNcLvm3VNjdW/oDG8LydRXtXPDf
	 SQBLzptwaPeLFjoz8q8ek/qovd6j3BRk94w1fa6wsBD/7lPBkE51M9WBK0TEzNiMftGmD
	 T7h+kidHCLW/uCQ5GQrJPI8pwkndJ+2l7dkQnUvBKXQGOA1Ewves/8yxEYRORg5w4gCSe
	 kmXDVeMQfNP6/xRlvNSac1SAd2v9uGOuWd5/65V5gWZqBZeifoo+S0zACerKNhXDbDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gentoo.org;
	spf=pass smtp.mailfrom=gentoo.org;
	arc=none smtp.remote-ip=140.211.166.183
Received: from smtp.gentoo.org (woodpecker.gentoo.org [140.211.166.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4592F606A31A;
	Mon, 21 Dec 2026 10:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4592F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gentoo.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gentoo.org
Received: from mop (unknown [IPv6:2001:8b0:19dc:dc5a::a1c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sam@gentoo.org)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 57DF234143F;
	Mon, 21 Dec 2026 10:41:40 +0000 (UTC)
From: Sam James <sam@gentoo.org>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Jakub Jelinek <jakub@redhat.com>,
	Filip Kastl <fkastl@suse.cz>,
	linux-toolchains@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Sam James <sam@gentoo.org>,
	linux-kbuild@vger.kernel.org
Subject: [PATCH] kbuild: use -fno-builtin-sprintf to avoid libcalls to helpers
Date: Mon, 21 Dec 2026 10:41:22 +0000
Message-ID: <d2d84c32a4897b4ac673a9012c0ca5fc4216b7e5.1797849682.git.sam@gentoo.org>
X-Mailer: git-send-email 2.56.1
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

GCC 17 (current trunk) since b53c6e8de5ee79248a14246f13fa27dc65e08949 may
transform sprintf calls using certain directives such that their expansion
uses new helpers in libgcc (__gcc_ltoa, __gcc_ultoa).

Pass -fno-builtin-sprintf to avoid that as the kernel doesn't provide
substitutes for those.

The kernel doesn't use -fno-builtin in general or -ffreestanding
(e.g. 1e1b6d63d634 ("lib/string.c: implement stpcpy"), or 3f301dc292eb
("LoongArch: Replace -ffreestanding with finer-grained -fno-builtin's"))
so this seems to be the best option.

Link: https://gcc.gnu.org/PR129703
Signed-off-by: Sam James <sam@gentoo.org>
---
 Makefile | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Makefile b/Makefile
index 18847727059f..aab4f8967bfd 100644
--- a/Makefile
+++ b/Makefile
@@ -1187,6 +1187,9 @@ endif
 # Ensure compilers do not transform certain loops into calls to wcslen()
 KBUILD_CFLAGS += -fno-builtin-wcslen
 
+# Avoid libcalls to helpers
+KBUILD_CFLAGS += -fno-builtin-sprintf
+
 # change __FILE__ to the relative path to the source directory
 ifdef building_out_of_srctree
 CFLAGS_PREFIX_MAP := -fmacro-prefix-map=$(srcroot)/=
-- 
2.56.1

