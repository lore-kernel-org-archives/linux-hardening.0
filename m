Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721188;
	b=Jvmzn4zBLeK8IEuOjT6GxLnyBUPLnTqubNPw2Qfl0lfb/VRcb40sKZTyKDy4S8jS3+bf
	 0/WloA8ulHun8LR/uwd2hpO4m3qcHq/28j2FAKoJnuxYKQWmmskhgixKOS8V0X2MG1Uwa
	 V2oC1GfXvf6iokT6/aqWVmNvxBg4GBgFXwKf9Lq0WHlkh7hcMpn4g4A3Fv+dwzyACImfS
	 IgEFiE1m7gX/oy53XJ6CXgxz5GXK3Q468GzccAKtl548IxlfRHi7dzNwI67KzEa9oIfEV
	 IlMlsqZvFw4gfNxkzrDUwbXNizhzBv9l+DmoFdWeiBNvNSn07LG04kKbZc5Wd2OfuWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kzIJc9iLx3gCtsR7JbyjQlw2kfRgHNA2raQBUSB+EPQ=;
	b=vmAd8SlDXofL8UIIM3NSvVca+3Mwpk8HmPX6ICYLmU3/QG9PXK4Trf1cljNYrzUGHKxh
	 dgsZuk5Y/a11ZMWyilzb6CNw5YLTOCDqJUzimUyNA/ifAjuDgouLuULVzWkUrdxV95kxv
	 eTqZoq+l2SLlBu1bZatUZNGp3L+7RRdyU2JNX2lw5tJC07YWG9ZPPWl+Y2E0grWP7l2+J
	 vdWiaJkzE8wbDWNRryWA0GDEI/lwqimxtQwUqnxWG/ZBWUWqChv9yWbnMlUd7ihML93nE
	 1xU0yN375aeq/hHljavXmGXerRaNJYefQ2H0fKfvff2TAjCyov14jEIZsEUnrdQRP8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPXme9+d;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3505C606A690
	for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 12:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3505C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPXme9+d
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so558230466b.0
        for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 04:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721186; x=1799325986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzIJc9iLx3gCtsR7JbyjQlw2kfRgHNA2raQBUSB+EPQ=;
        b=qPXme9+deBZ7WSPGAvRcCHZjBFaxxQ//I5UEeQP8T3NTAPK8D87bSoOnXRlibOkQzb
         L9NvLR3wQMQtthdgMlls+At0fEnsniD2VBPvykvjjc/1uQxXicypnpV+dOsSwxKgPvg4
         WA33NRzxNzJeEoxaWb0clz1ZV1NZgjcBiSHMQKsfDO0mXFDoK7P/mqKk79Z8Qhs9QeA0
         OJIP8eXmJVytli9eGMuB1RWAC4yROrP6lo5M//rLv9Yv1EV+GV+luwwcDfe+xp6FtrfY
         kLyKze5CVlUIUwjegGR/MjENK3KmjoCqQ+5owsyV+vayJSAuE3A85gfaGr7p3PF6Vpjp
         CynA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721186; x=1799325986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzIJc9iLx3gCtsR7JbyjQlw2kfRgHNA2raQBUSB+EPQ=;
        b=AQDx/kfCENM1feFf5j+dPJ1wKXugdtRoeU/4HtdBuUmtTl2YdFkB5Ch3sc9nQxxnB3
         V3DTslD8FQR9Aeqc+xT4FHRzxzPReHY8BuxcL9Q9zVNRd+CVyjB29iPs/s+ApKPzh5OM
         nA6uIsdJs/6antUzTcPCe1aCRcWRxEy6vW22WK482pWah+EVFd2/EdBSfQvXl1hS/Oud
         XncShBQonWLGkvxAvExoXp3yE9JSvgx3pQky80JnkpzppkK09p7f8uvXnF+L9lumXPR+
         hhnIgWNA68veut1cNfRickkq5BueP9ggPJ/MNFvICCulx/o0JV2FmzZnuU/N3aD4FAlK
         ii0A==
X-Forwarded-Encrypted: i=1; AL+hErFirGudlDDRG8LMB3kYyR62nirgo2oCeSdgP2Fmu9F66528Q3y4W4vtNjBqySLMbXI+lgvJ3JY46c5M+u4ANkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAbEibjJgRMX7e3H5k2uIPO+fKIm8O7HXTw3pIpL1LN+shNklu
	RNjJ9Re7/xndJQGpzTd/btTmuLQ4bRJWGdFKcTlgKIQiBvvHHLf0OyHg
X-Gm-Gg: AZFdTZeeT/pDnUw5p+CKgx4K5U3AoOn4XxJdQX38cLr0K7AKiwGCAfb8lOK6a//vuki
	1TC5xntYmQ39oygOuDl6wjCzFKo0HTiumBOj4NH+YbxT+QIo9Ou5ishYALVsZPLpGzxQy4PcBh4
	l0/ZP2WoJ3XmilzIEPTS8fEkrt+U7cSmZN2ry02jzY9lKNXrJSl0PLkkKh/n8Qm3wRw9WfwNKCw
	cZmLLR0uqfZ8NYl+m7f8slrqRE7cTVr5aykLe8ndNkcBW88q0oNqe/Xdmqdc998suuszoqBYowY
	hXx368pcCK8MsK3xY1Mzz5ePNQuXK+UOV7QbgtUh5ft4P53SRcASC/AopOyi1A4WBZKXLke/vz0
	ZGlyCGD0QRe6YyZeGOhJIho+5/P1KvQgc3KlZHyu8VDE0eHKdBzLkSYhuqpaxRELDtRpHskAUkX
	IejgDftLydwhYNyG7SjutzAUtbPyq+XJKm4RwRzSppB4QYjp5gJCnujrLuYoaM/6iD1TUt0RHSv
	us36k+kt441l1c7P+PmMb6+G5/8TiaKgiv7jH0oEB6Pd03RiIT8EuCFlmrgzkk0h2lpVuxUkmWU
	UgHQOnO6ZDD1wawC/FNw0NR6vEhOuakvblqxQOf3F8gxx10Ekt/UL0dSsC/FDXevdrAXQkykibN
	Dlc/0deifttqrEzhaj1p9T3CB5MA+zRvSj/ag1w==
X-Received: by 2002:a17:906:4788:b0:c50:521f:13de with SMTP id a640c23a62f3a-c59ea82a2a3mr1958861066b.35.1798721186488;
        Thu, 31 Dec 2026 04:46:26 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:25 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 4/8] alpha: issue write hints earlier in the EV6 fill loops
Date: Thu, 31 Dec 2026 13:45:26 +0100
Message-ID: <20261231124614.1639465-5-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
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

The EV6 fill loops prepare the next wh64 address two cache lines
beyond the current store. The hint issues one iteration later, so
it leads the stores by one line. Increase that lead to three lines
for memset, __memset16 and __constant_c_memset, the same lead that
ev6-clear_page.S uses.

wh64 leaves its whole 64-byte block UNPREDICTABLE (Alpha Architecture
Reference Manual, 4.11.11), so only hint a line that the loop will
overwrite completely. Use lda to compute the address four lines from
the current pointer. Require 40 quadwords, including the eight in the
target line, before selecting it. Otherwise keep hinting the next
iteration's own line. Keep the initial hint and the existing loop
layout. Only two instructions per entry point change.

To check the limit, the fill tests were also run under QEMU with each
wh64 replaced by stores that trash the hinted line. They pass, and
fail if the limit is lowered to 39 quadwords.

On an AlphaServer ES40 (EV67), the kernel routines in a userspace
harness took about 34% less time for aligned 4 KiB streaming fills
on each of two CPUs. Across four fill patterns and five offsets,
median time fell 23% at 1 KiB and 35% at 8 KiB. Hot buffer medians
were essentially unchanged.

There is a trade-off for medium streaming fills. Median time rose
2% at 384 bytes and 7% at 448 bytes. Choosing the distance by size
avoided that slowdown but cost about 3% on hot 128-640 byte fills.

OpenAI Codex assisted with the patch, testing and analysis.

Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/ev6-memset.S | 32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/arch/alpha/lib/ev6-memset.S b/arch/alpha/lib/ev6-memset.S
index 89d7809da4cc..2e784a4673c8 100644
--- a/arch/alpha/lib/ev6-memset.S
+++ b/arch/alpha/lib/ev6-memset.S
@@ -28,6 +28,14 @@
  * is worth it.
  */
 #include <linux/export.h>
+
+/*
+ * Computed one iteration early, so the hint leads the stores by 192 bytes.
+ * wh64 may trash the line, so all of it must be inside the fill.
+ */
+#define WH64_OFFSET	256
+#define WH64_QUADS	((WH64_OFFSET + 64) / 8)
+
 	.set noat
 	.set noreorder
 .text
@@ -151,19 +159,15 @@ $bigalign_b:
 	 * Scratch registers available: $7, $2, $4, $1
 	 * we know that we'll be taking a minimum of one trip through
  	 * CWG Section 3.7.6: do not expect a sustained store rate of > 1/cycle
-	 * Assumes the wh64 needs to be for 2 trips through the loop in the future
-	 * The wh64 is issued on for the starting destination address for trip +2
-	 * through the loop, and if there are less than two trips left, the target
-	 * address will be for the current trip.
 	 */
 
 $do_wh64_b:
 	wh64	($4)		# L1 : memory subsystem write hint
-	subq	$3, 24, $2	# E : For determining future wh64 addresses
+	subq	$3, WH64_QUADS, $2 # E : Entire target line in range?
 	stq	$17, 0($5)	# L :
 	nop			# E :
 
-	addq	$5, 128, $4	# E : speculative target of next wh64
+	lda	$4, WH64_OFFSET($5) # E : Target of next wh64
 	stq	$17, 8($5)	# L :
 	stq	$17, 16($5)	# L :
 	addq	$5, 64, $7	# E : Fallback address for wh64 (== next trip addr)
@@ -329,19 +333,15 @@ $bigalign:
 	 * Scratch registers available: $7, $2, $4, $1
 	 * we know that we'll be taking a minimum of one trip through
  	 * CWG Section 3.7.6: do not expect a sustained store rate of > 1/cycle
-	 * Assumes the wh64 needs to be for 2 trips through the loop in the future
-	 * The wh64 is issued on for the starting destination address for trip +2
-	 * through the loop, and if there are less than two trips left, the target
-	 * address will be for the current trip.
 	 */
 
 $do_wh64:
 	wh64	($4)		# L1 : memory subsystem write hint
-	subq	$3, 24, $2	# E : For determining future wh64 addresses
+	subq	$3, WH64_QUADS, $2 # E : Entire target line in range?
 	stq	$17, 0($5)	# L :
 	nop			# E :
 
-	addq	$5, 128, $4	# E : speculative target of next wh64
+	lda	$4, WH64_OFFSET($5) # E : Target of next wh64
 	stq	$17, 8($5)	# L :
 	stq	$17, 16($5)	# L :
 	addq	$5, 64, $7	# E : Fallback address for wh64 (== next trip addr)
@@ -517,19 +517,15 @@ $bigalign_w:
 	 * Scratch registers available: $7, $2, $4, $1
 	 * we know that we'll be taking a minimum of one trip through
  	 * CWG Section 3.7.6: do not expect a sustained store rate of > 1/cycle
-	 * Assumes the wh64 needs to be for 2 trips through the loop in the future
-	 * The wh64 is issued on for the starting destination address for trip +2
-	 * through the loop, and if there are less than two trips left, the target
-	 * address will be for the current trip.
 	 */
 
 $do_wh64_w:
 	wh64	($4)		# L1 : memory subsystem write hint
-	subq	$3, 24, $2	# E : For determining future wh64 addresses
+	subq	$3, WH64_QUADS, $2 # E : Entire target line in range?
 	stq	$17, 0($5)	# L :
 	nop			# E :
 
-	addq	$5, 128, $4	# E : speculative target of next wh64
+	lda	$4, WH64_OFFSET($5) # E : Target of next wh64
 	stq	$17, 8($5)	# L :
 	stq	$17, 16($5)	# L :
 	addq	$5, 64, $7	# E : Fallback address for wh64 (== next trip addr)
