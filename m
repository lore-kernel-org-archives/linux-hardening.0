Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617694;
	b=CaFX1Nav5SgU2YEj0DcQwpGvoQIjrjkYtIfTDjgqg/AqPHe3Cue4zyJkjyGLh5ZVuaLW
	 3myd84retTt1SCcsuelvlV+0OAhc3/I6SzDBF0x5zoqWEZlAKxexZacHy/rIwgNwilt9H
	 RGIs3PV6HrcYNwNlmjJsqhazYz+QKlu1Gt7QsrZZRn22CafSgK63oFMQoPUXXoXSGvb3A
	 57dWRKxamWfijSUxladdXL/2NN02HL/DLCLMOQHeUlnjD6v4N7+i/5s5pewjFcana7iLj
	 5wQu6ytdhiyU1cZCXVmmQuMoOS1114nDdioEZDVWC3EjXWhRfYOL3rhJrjM6hIYHM2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617694;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=sqnor/r/XpRsTHgHPWtlop0igk3JiIOZNYpr+gA4B/c=;
	b=fB1EDyBqyC/aoKQ4Uds0zdDylJ/cLWVpA4kcQ7e3zzKOkjXcl3VjaEI756Lur0D5yYID
	 RtwukdYK26U5gItxRG90ZK1D+iOOstChBAjy2Yh38NTLAr4SFABhxIR7sNyiy8+oka79X
	 vCocJWq7cJOZVIwVsQpTXXKNGqJRBpCT4ojeJOWLVUPFu0hNAkUn4S7CzsINyPnMEPiMU
	 Mqyv5xGe6mAioxs6dWjg4jsFP2ldAYWh9VeNNSTkW5MAWUDpaJYXXFnjeh694Ywaz1ZsD
	 7UYT8DmOfhNCuNg1bJczepCVUAsXPd9izlai8DiJL/FjM8XW1T2hbDwx9Tae9f6yvcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsPIzHX0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A839606A32E;
	Fri, 18 Dec 2026 18:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsPIzHX0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4D511F000DB;
	Fri, 18 Dec 2026 18:14:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617693;
	bh=sqnor/r/XpRsTHgHPWtlop0igk3JiIOZNYpr+gA4B/c=;
	h=Date:From:To:Cc:Subject;
	b=nsPIzHX0SC2J3Q4CFlRRae709YPhLoeyTMbakW8sdBMjFAamE4HtklhFZMGL8p0kK
	 VixtPiwqm8JraNRh/lmssYcaXfHtDG0nfuyd8MMcZJDJRbV4sklaBpohgKAhrxYIwP
	 O+tkyQuLGxGYYzN2F++stfzluScZkIa0+MgLY0hpNAToKDpd6gtDKcSJkzdlmYFt5Q
	 uMgMnsFuDiXVIYgVZksD5A+Y+y4fCYYd/trSTgrGNHvPdtwQHLduAa28nmAZ8pFcCx
	 6vYYAnUnF7KesPJT0y6VbeSwObkEw28cXtoTxz3fPVKOZs6IArmwaEsYB9n5PcyL+3
	 xOFWQBs7twj3A==
Date: Fri, 18 Dec 2026 10:14:53 -0800
From: Kees Cook <kees@kernel.org>
To: Erhard Furtner <erhard_f@mailbox.org>
Cc: Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org,
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] kunit/fortify: Fix the known sizes test on big-endian
Message-ID: <20261217103148.2607681-1-kees@kernel.org>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

fortify_test_known_sizes() always fails on big-endian with GCC 10 and
later, because __compiletime_strlen(stack) is SIZE_MAX instead of 5.
There, GCC finds a byte of an initialized array at compile time only if
fewer than 64 bytes follow it, so __builtin_constant_p() is false for
the first byte of this 80-byte array. Fortify still checks strings in
such arrays at run time.

Reduce the array to 64 bytes, the largest size that works.

Tested under QEMU on 32-bit PowerPC with GCC 14.2 and on s390 with
GCC 13.3: the test fails without this change, and passes with it.

Diagnosed and fixed with an LLM's help.

Reported-by: Erhard Furtner <erhard_f@mailbox.org>
Closes: https://lore.kernel.org/all/f45fd960-335c-4761-9590-ff8eccb62e9a@mailbox.org/
Fixes: 416cf1f4d91bf ("kunit/fortify: Expand testing of __compiletime_strlen()")
Signed-off-by: Kees Cook <kees@kernel.org>
---
For whoever wants to look at GCC's side, this is enough:

  void g(int, unsigned long);
  void f(void)
  {
	char s[65] = "Test!";
	g(__builtin_constant_p(s[0]), __builtin_strlen(s));
  }

At -O2, the first argument is 0 on big-endian, and 1 on little-endian or
with s[64]. vn_reference_lookup_3() only encodes 64 bytes of the string.

 lib/tests/fortify_kunit.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/tests/fortify_kunit.c b/lib/tests/fortify_kunit.c
index 413cdbf3dc0da..c9a9a08f79844 100644
--- a/lib/tests/fortify_kunit.c
+++ b/lib/tests/fortify_kunit.c
@@ -84,7 +84,11 @@ void fortify_add_kunit_error(int write)
 
 static void fortify_test_known_sizes(struct kunit *test)
 {
-	char stack[80] = "Test!";
+	/*
+	 * On big-endian, GCC 10 and later can't find the string's length
+	 * at compile time if the array is larger than 64 bytes.
+	 */
+	char stack[64] = "Test!";
 
 	KUNIT_EXPECT_FALSE(test, __is_constexpr(__builtin_strlen(stack)));
 	KUNIT_EXPECT_EQ(test, __compiletime_strlen(stack), 5);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
