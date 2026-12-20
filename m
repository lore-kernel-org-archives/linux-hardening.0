Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805009;
	b=ElNSCQmNeNbHayx8ZnNmY7/Y7JbfizjraS1a58E8O3Q3/hmuotZflhJjpHHqSZ2Tf1CT
	 nu5XOCeXPOUjG3USAH5lNZoRPFfkj3EkAv4ybdn4p8zWNNlp8pOgKrv7grlrZjVoSpDuN
	 zszVmIWltyOIVYapfMIYvtTZsBaSbkt2ZTtLSOO0ZEeL2kbAZDVhFhaBYLmX/pMIe0lT7
	 VUZ37dJEGhuOlre2Fsv02hJt3cV5VV2S2rwdSPuquQ1+Wlw3u+0JrgyEKT1s6UjAwpIl5
	 kbnI1QigdpQ3abS1aXZY0B8t4iPk+c3edQoT1uLmIWWhqOEaeliMVn2Jwq9h8aoOqdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805009;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=wKCnBArGTzvkJiOU/2YbNrLsXrUqp96aQFOcQRBJU3Y=;
	b=Wr+FkJDy7bBy+air6B/I5zZF1kXCTnuQtr7Ki2d3Ac4BZ/wYvXiuzm5/XIlWUEfAa/i0
	 lq58dlXzGgS47oZsdzwaeTz3sE1TilDHWG/Xqg/mL+t2CuxLy4X1O8tkxyTmDRjMpo+ar
	 Un+7P6+5OvkTQtkSTzZ4/3LjbrdQYXbsg3RuQ2wb12Zs/08ilYGYwmaN2CXQZ8rayOLMa
	 Nwax+rHGAy6KqpY57/jHRoX/lS/wkWxYORyUUZ6clZTmkfkiZ8sI5hFVn3fTY/HgeYdaA
	 s0GK2knGH04p7nvLrIxbr1nPoKBSqHd8OvSFil8IXZlPRfuRFSBaagyI0QnGAlxR19w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DcyrAYkt;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B713606A31A;
	Sun, 20 Dec 2026 22:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B713606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DcyrAYkt
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jswj82W3JzKs5l;
	Sun, 20 Dec 2026 23:16:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797805004;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wKCnBArGTzvkJiOU/2YbNrLsXrUqp96aQFOcQRBJU3Y=;
	b=DcyrAYktqbMNljVXuBFsn5NHMDUQXYAIYU0aanixjij3wXBcyBU/RXRsxEOyBtrW+eS9FW
	XwoQqc0OAzJ4/hUOC2oNe8ukPVcpJwLOiNHRvk02bcvE2Dkt1pJdWFou/q6dhOMdPBYwxX
	568AtSjdNLpP3V1jKYU5+bm1QAtpUAydjPvcRygOpCSm5i9nNjZtV6DONI1ECX7AJbNkaO
	pGpehMWBKpRjQI+j7783v/VUJTkXZyCBwpZhAzEAHTOlTbCL4R+A2Kx0z2mHX9j84kly/I
	1lVwvesccUp06Q7JlnQvaSKGZrB5dDFxlz5XHyyWK9uLD61vHsu7RG2PtyZ9AA==
Message-ID: <70ea925f-2f64-44c9-81ec-5847253b6148@mailbox.org>
Date: Sun, 20 Dec 2026 23:16:42 +0100
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] kunit/fortify: Fix the known sizes test on big-endian
To: Kees Cook <kees@kernel.org>
Cc: Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org,
 linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217103148.2607681-1-kees@kernel.org>
Content-Language: en-US, de-DE
From: Erhard Furtner <erhard_f@mailbox.org>
In-Reply-To: <20261217103148.2607681-1-kees@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: ajsayd53prd6wn41bgkfcupz9ihic38r
X-MBO-RS-ID: 1822070f042cbf00bcd

On 12/18/26 19:14, Kees Cook wrote:
> fortify_test_known_sizes() always fails on big-endian with GCC 10 and
> later, because __compiletime_strlen(stack) is SIZE_MAX instead of 5.
> There, GCC finds a byte of an initialized array at compile time only if
> fewer than 64 bytes follow it, so __builtin_constant_p() is false for
> the first byte of this 80-byte array. Fortify still checks strings in
> such arrays at run time.
> 
> Reduce the array to 64 bytes, the largest size that works.
> 
> Tested under QEMU on 32-bit PowerPC with GCC 14.2 and on s390 with
> GCC 13.3: the test fails without this change, and passes with it.
> 
> Diagnosed and fixed with an LLM's help.
> 
> Reported-by: Erhard Furtner <erhard_f@mailbox.org>
> Closes: https://lore.kernel.org/all/f45fd960-335c-4761-9590-ff8eccb62e9a@mailbox.org/
> Fixes: 416cf1f4d91bf ("kunit/fortify: Expand testing of __compiletime_strlen()")
> Signed-off-by: Kees Cook <kees@kernel.org>
> ---
> For whoever wants to look at GCC's side, this is enough:
> 
>    void g(int, unsigned long);
>    void f(void)
>    {
> 	char s[65] = "Test!";
> 	g(__builtin_constant_p(s[0]), __builtin_strlen(s));
>    }
> 
> At -O2, the first argument is 0 on big-endian, and 1 on little-endian or
> with s[64]. vn_reference_lookup_3() only encodes 64 bytes of the string.
> 
>   lib/tests/fortify_kunit.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/lib/tests/fortify_kunit.c b/lib/tests/fortify_kunit.c
> index 413cdbf3dc0da..c9a9a08f79844 100644
> --- a/lib/tests/fortify_kunit.c
> +++ b/lib/tests/fortify_kunit.c
> @@ -84,7 +84,11 @@ void fortify_add_kunit_error(int write)
>   
>   static void fortify_test_known_sizes(struct kunit *test)
>   {
> -	char stack[80] = "Test!";
> +	/*
> +	 * On big-endian, GCC 10 and later can't find the string's length
> +	 * at compile time if the array is larger than 64 bytes.
> +	 */
> +	char stack[64] = "Test!";
>   
>   	KUNIT_EXPECT_FALSE(test, __is_constexpr(__builtin_strlen(stack)));
>   	KUNIT_EXPECT_EQ(test, __compiletime_strlen(stack), 5);
> 
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2

Patch applied on top of v7.4 fixes the issue on my G4 (Gentoo Linux, GCC 
16.2). Thanks!

The issue does not show up when the kernel is built with CLANG 23.1.

Regards,
Erhard
