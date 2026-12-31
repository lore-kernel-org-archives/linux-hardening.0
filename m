Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721189;
	b=Gv5X4J8eFFQ3Y7VMzUnOwl6KA63CCw48ieSEyQ1zqR7fS0T/O9Bdk/pLYvOseIRYcCQG
	 lqKmr0IDLNTT3XqbmGgtrhhyMlnu4QpFBt5bI+wiekbJyv1OGY2XC9OvfWzcexoWyB/Ed
	 OHjJvn0tfCUmy1ifN7eVbvOwx02GWFm4SLWedNHSRgPqwJHo0s0EeCHPez828ecBAN5T3
	 DRWgSAVxKlBla0+Ka+48u0j4yKmymVXnrDtsRwu0KWsSwircYpSUfl9td20uclTdwMSgY
	 YaERhQ2Gnibkt7B1IuJZhNjAOb+lxVFBg92yaMt7sGX8j2g2l2qDrVz8SDkw+izkWFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=31PLra2GzzsAvb8Z6YukJWKKI42J4gFOsNCL4v1z7Dg=;
	b=ddJZQG+jyg/y/8EyJKN30/rBDxWMLvIy4xQzEGd+fGz7T8tOLd6tKk/D3mXfxEop0W4D
	 Q7FrW4Cf+fuiRWLZ1fg1XOPIEo+V6U44eEaYJGKV5IzjBPTO2FRoc731oz2PoyK9Ix2Z2
	 t45+hF8ON97y3qVv3N39uIv0MBdeGqE7wf45rWpw7LT9xelpBMLoLm8Vv9qo9SbJwA2gB
	 poF+6cEOfzvpOsQtwmFKoRn2+Y06MoDtjKhCzyyrOdwXWGAnXjucE+s/OocONkVRiQC4Z
	 FD4NpjOfou54wjUbRZ6RqpW/sxtebNvCGj+9qDKS9cQIxbTAqkhHPnQ7jPgoqtH4bGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMhT9FGA;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68143606A69C
	for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 12:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68143606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMhT9FGA
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so5940187a12.0
        for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 04:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721188; x=1799325988; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31PLra2GzzsAvb8Z6YukJWKKI42J4gFOsNCL4v1z7Dg=;
        b=iMhT9FGAGBXVTLVauTbBMdLWaclvk7nmnsXUW9nAUJRKCsncUHWQ0hPAtYiBYQ77fN
         uuJ68a+czZKJoCO/bvEJbyE9EKPdePtOPQu7k40ELzbJ8s49mRjUlzGNv54e84SZeQdR
         OI4Uu0FG3CN6ZsCFrdlpvlFY6pibQxBY6iBP+PPrqgipto+zsPW4GsIHHTgqvrAhFLT6
         L2cXd6duNPetEsbDekCNVNLbh1x8CNup3OtqYOd284q1pZowrclJ9ZtaJNO9zxEq51Iu
         YoVbF/qGEBkedtfM3h0+swCrvz27YZDLD1hqpSN9CyGjq0JLkgM6xSY3jL8xjXZxoLay
         R+dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721188; x=1799325988;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=31PLra2GzzsAvb8Z6YukJWKKI42J4gFOsNCL4v1z7Dg=;
        b=FKzV30iBnSJyV/+M0MNOPiAB0wtuKICtOTW45IL6ZltQdwrkdA/f743jRAz7NsNfj8
         ctr4lg9jnVkOr4vRhbqaLYZuW3AnbDkZ5Z1nTYH618OjCxZC0gdRh7QrdiErHa/DolEP
         0Zz/bM9wmW/V1v+BN66LGlKVhbnbxK6bc/GlzGg7z/F/Hmgn4j3NVDfxUS8Qe8gkqapv
         ixDwaRzGfG/xyTa7QEpH/aDvX2Z0P6mRIKdPhGXs/O+WZl/PgXUAquY8akt0pT8LeDCn
         czDZo5gc4ggAG6PGHBzIGtk00BOx/SHxIq3hl1/x1vTk6sddk/JR6z063dfHe5695CFW
         8o/Q==
X-Forwarded-Encrypted: i=1; AL+hErHUi3jb/nt5ZSqMdydEcVaD/k+eoKJ+E4bhc06+7yObArrPJhMdw1CN6T+ya9nq0ddfZDyuon9jsak6aoGrUzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHvENKXWhjBzvEUL3rliz+NL0lLLW4akXGKkY93ZWmNOtwvVjh
	eA9fAxhwQ5+MvuTryVUs9bPXtSV6r93pGNYvW/TSsLP5gZ/5lPjoU+2L
X-Gm-Gg: AZFdTZf/MJ/YKnti0KpNmLCAymCHqSyo6Qxf6XJmLUjdR0+3Y1O5/HQK5B06IvUqBl2
	xzi+PMF/S84lG5ym/mUYFm5KwpqoTY28gLGELxSK4tfGddQFIzSjev5lDC6LO6eSwkhojj/qdQf
	i8xcmAHRCO/gxHLfBW5QNBsZj1KIeTRs75ywdStoh5v/dr1h82nrLUAy5RQ6FNaUiCw4OTQQDNW
	cx85KcLYdzOP0bDBYmDBH/1IcWZFZHcqF+b9+meCIBqlYxCYcsTadZy2S85eABZpM7ELdycaFwQ
	pt+nQ5h43J6vdEngwLpEtAZYKe95GDF337Wys23Auzr1i639SNW/QADLBInXKp0KYYoixCQLiHA
	EyIBl2PAlqZn2PLeny4vZc8DZ8BDTMxo2em68Pa2sCsZE38IyEzE+c9UgJebfI9RzAJSGqb0wHZ
	xMS01v/pgJxJzXA3g0m5FNTCBqruw/sdlzXH713AIQC9yHVt0vel41j8cnLkRFJmDgkB5nQHimw
	7+zRMgJ6a6BCEJbHph+18wFSycOJ9K2iVCGWDQUNOm2K86MfrMHnTjF1dRozr2VziYHjC9EKSqI
	JVQl+U72JqvDOisWEOFxFVt/QxW2f8ldmeJ7Pd2rSRAtbcHVSzM5n9lGflGCIfgMLybJ6lJ3qMN
	Psp0b6NRXcAzy8gkDqRQ+8BABpraQJbUQpsa7og==
X-Received: by 2002:a17:906:730e:b0:c56:cc8e:ea46 with SMTP id a640c23a62f3a-c59ea5fc95dmr1893026966b.1.1798721187749;
        Thu, 31 Dec 2026 04:46:27 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:27 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 5/8] alpha: avoid hinting an already cleared line in __clear_user()
Date: Thu, 31 Dec 2026 13:45:27 +0100
Message-ID: <20261231124614.1639465-6-linmag7@gmail.com>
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

The EV6 clear loop computes the address for the next iteration's
wh64. With fewer than three full lines left, it selects the
current line as the fallback. By the time the hint issues, the
loop has already zeroed that line and moved on to the next one.

WH64 can leave the contents of the entire 64-byte block
UNPREDICTABLE (Alpha Architecture Reference Manual, section
4.11.11). The loop must overwrite the line after issuing the hint.

Use the next line as the fallback, as the EV6 memset loops do.
The loop repeats only when at least two full lines remain, so the
next line is always in range when the hint issues. Compute its
address in a spare nop slot and keep the store order and exception
handling unchanged.

A user-space test on an ES40 and under QEMU replaced wh64 with
stores that clobber the hinted line. Of 6,184 quadword-aligned
clears, 4,872 failed before the change and none failed afterwards.
With real wh64 instructions, both versions passed those cases.

Claude found the problem and proposed the fix. OpenAI Codex
assisted with the patch and testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/ev6-clear_user.S | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/alpha/lib/ev6-clear_user.S b/arch/alpha/lib/ev6-clear_user.S
index af776cc45f91..35f8f8b58055 100644
--- a/arch/alpha/lib/ev6-clear_user.S
+++ b/arch/alpha/lib/ev6-clear_user.S
@@ -124,10 +124,10 @@ $bigalign:
  * staggered fashion, we can still do this loop in 5 fetches
  * The worse case will be doing two extra quads in some future execution,
  * in the event of an interrupted clear.
- * Assumes the wh64 needs to be for 2 trips through the loop in the future
- * The wh64 is issued on for the starting destination address for trip +2
- * through the loop, and if there are less than two trips left, the target
- * address will be for the current trip.
+ *
+ * The next iteration issues the hint computed here.  Hint two lines
+ * ahead if both remain to be cleared, otherwise hint the next line.
+ * Never hint a line we have already cleared.
  */
 	nop			# E :
 	nop			# E :
@@ -146,7 +146,7 @@ $do_wh64:
 	EX( stq_u $31, 16($16) )	# L :
 	subq	$0, 16, $0	# E : U L L U
 
-	nop			# E :
+	addq	$16, 64, $6	# E : Fallback address for next wh64
 	EX( stq_u $31, 24($16) )	# L :
 	EX( stq_u $31, 32($16) )	# L :
 	subq	$0, 168, $5	# E : U L L U : two trips through the loop left?
@@ -155,7 +155,7 @@ $do_wh64:
 	subq	$0, 16, $0	# E :
 	EX( stq_u $31, 40($16) )	# L :
 	EX( stq_u $31, 48($16) )	# L :
-	cmovlt	$5, $16, $3	# E : U L L U : Latency 2, extra mapping cycle
+	cmovlt	$5, $6, $3	# E : U L L U : Latency 2, extra mapping cycle
 
 	subq	$1, 8, $1	# E :
 	subq	$0, 16, $0	# E :
