Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999213;
	b=V81f4Ju/immI6frCDISZomhzUlLGA6OxcgwwaAObM4m+qQDfKBcbS0xDITV2yHxTkrna
	 ZQXJ92fvHwsLfVHsS/jsL0BQZ+ltcleWJkDQ6yRnrbtX+7HkCSjCl1DWI7ryBldLlS0lB
	 zs3syc+yRgb9WI2vLj1rx5tiqzc1nco96wyWSp+8PgCFX7/4iIqAhRF6yyMnO8LgWK+u9
	 TYJus2eBo95P2PepJmFLYfijUrnWvMSMJtFy8jyrnUOiWx92uyZo39g2J5fgTfMXQ/1FP
	 4b0yXX2CCrcvJHz40XFObUbRncHCRGCyKfPphOY+nmIFfUmAJyrsbigQ56cOzMIFApA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fT9RdGwYZCVnQ9PKBjTwh31PVjLHTaagA1l3lIqBUSs=;
	b=bOviqHheYwCroVhYJC3ujLVDKp3FcrjAQrervLrf5b8YdTLrGJ+pJbLlDufUQzetCEuA
	 EYyjVxHuE4ZJo+6uQXA0KcuJPYVwMWxYOIWTo0nMysW90oekqHCnylQBLY6r1S4pPyySn
	 qpWVTWNnM6HIlteH0MIIuMfmSPCi7XKG99XuLmSc4SqVrDW8atsRa6P228RpDWMCISQS0
	 FTVs+VEz7q3B92F0RYbyQmGUYQGpBD4xbxUNZuLs8x8ndfBAi8+WRbq2+J5ubrwziHgi9
	 jaYd3gkUKsuSQQgygnVYFhosqnyR+MPoNJIDy52d3OWlFYylx8WVI0WtlVXpOxVKFuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybHHxUFS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4145C606A334
	for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 14:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4145C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybHHxUFS
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67da69e7c31so989121d50.3
        for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 06:26:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999212; cv=none;
        d=google.com; s=arc-20260327;
        b=g/8QCMO176ab5WFojadnTiuK+2cxpz2nCYYO2HVDKZv1Yl1wTRBrg6COL2mYnbHqUy
         2VtbU6CphU59YDQGgl4J3gLJYRumPSW5DGkDV0ugFCWe57sa4RqecWpJob2svlDpDLn9
         IPGkRArCASqemaqH2/e1p2EJayFnV8LkME3tBNf9WWf76N0UwcQjsez3Ot5HMoi+n0N1
         LE3hhzOmYDgFxqPnvX+K3QUZcqdZwHEG45UTELUJIZJL1xuJ22lw9iKRdsB2IPYm4DFL
         z43dUSh5l51oxHOaToOuTPKOZE/G0O5i5Mco52KkGUr+KJMUXsB7obW/7YuisuYyuucj
         ng1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fT9RdGwYZCVnQ9PKBjTwh31PVjLHTaagA1l3lIqBUSs=;
        fh=MXm2EwL7fR7oHPi2mPkY2Wg8e3v7RNqF+ATQoio3DeQ=;
        b=lIME4+tW8z5BukvVmmFD7s85gDO3B2pLTQhwW6o22QvX8ldB/zHW8i7CT606R6Ur5T
         Wv7OKNCIERk4i9JNAxkn71Qv1JnQSN/icVB7x3Oi/sXsmQi19HsguuhthW0Xmq9UQSUr
         vBS5gJgLLwy+waQkefHoGYkPki5ZOghLl16SB+aH8h6bgBzJLvZD4RE/mUaGgMUAU051
         e1ZTfPUpLbEqYkYsdxy2HI8TiO7Kv5onc5l1KUorOKrRRfgJCH7N0GdN/Zxz29YfKsxu
         RLqHFouBJEUNS+KozWkU/PwQV6gRwRC9XnYP/oAe6oExUkvj+FnrpCl6ABuOTj70NSXI
         nNmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999212; x=1797604012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fT9RdGwYZCVnQ9PKBjTwh31PVjLHTaagA1l3lIqBUSs=;
        b=ybHHxUFS+a2B4NDNsmli9f0xEP1smutZB+CenP9Mc+uQ5xvsLNvFZg9TSnYx2APl6V
         Z7o6DZdBm3wTWptrXAHmDVaNPuqT73s0wdKLN7buto2qUc6VH96x6FvkvawlbxSYqsRo
         r0hdL7ZMsYlwkSWsMRCnC2biev7dbertI95dfQlMFVZUFdvQNhPTZz6/uFp0L7y1MFMa
         I8E7r+18pTxuZoSuPxuQ2s67GvS0T/p4nSWdaw0VgSRl9X5ha9Q6Mu04zqygfVaDvQ4X
         6od8ViVXsG9Y7hRM7uAC9v3YVp9beXM6L5OKs01pZPrdYY3hH3+jJK+5DT7hBO2RTTIK
         /T4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999212; x=1797604012;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fT9RdGwYZCVnQ9PKBjTwh31PVjLHTaagA1l3lIqBUSs=;
        b=X7yV9fMoszMpdB4Fbnxw4isBjXxnXM5ZqOOhbAmAUZixW9L6ily8eAteBYGMmiAYJy
         vYnFqGfen7ZpWWDGKqX9m/EZiW1gCH+U6JB+S3/fzkmrfucnsAmnSzLhAa+05ZPPjgK3
         scCYJ5Q65dxk93HNcv2b3geOfjaRJazNLjyIdXqRxzNobXdLPwnpDHQlrhrTqFEoCQcT
         nWADT1zurnsq4DSTak11d/tx5H/3UGB+XiZb4iPLEj56yfOrvZBjN06IpPwDtl6L82O8
         jmzRSfe06Lpv3W/JcBZQXxyOGf2C4sUzsaBcfVzPLrrdRnH8WSF1GpYuES6rtRx8jfj2
         JMGQ==
X-Forwarded-Encrypted: i=1; AL+hErGjw0Yfjhx0dRe10QD7ZZ+YCPQ17GqdkTFG2ELc0TTUplOYnypJhGodwrBQlQ4dQYf8awATgc5PEH2afJOAS1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uELY/e1fyf1PdHW9z3P3E2w23CSDl/FUL3VmvOmT3YkZ92Pj0I3
	DSDXb/d/jGFoiIYDVZ+Nt1nW3UP+24pIhYj+JkMXCCk2w84kgJSLll2GTlth7o1GQIBhWi1STB6
	X6bSh3r0q+0HJClqLgW2Sq6ydKpbTIyI=
X-Gm-Gg: AZFdTZfE45//N4rqjt4hNqP1m45eXWD6W6vyNqAS1ivSRecj7yFccSGPl4I03Xs182M
	6Inocj5SYAmLYSR9FoV0Ct/2os5CQSOjpwCSLQu6YUn3AXoRXw6EGivo7JvHVViC5xLKqXJGWB6
	0BGX58T729dki0SzW0j39ZvBDCIn/qPSZEaWZv9bn9CN8YD3B2f6UIUGugNuniuok+voroqfuMy
	N3ULB/SsD/W7VnhKYHhbStFc1UzOxieNJLI2qDmePehhGukNiQ7nwWMmeGxAO7doDx++fsixWCS
	2ZNYjom4m4naJylVosTrHspWjYcl29wtuoqDRBbODxciUNDPCOCbQ2fVLosHzUD+ti6hxBbwmSG
	bpxZhvt5EB6ylafjSDES0eYO7CwxFUBtHsBviVyby16Ciym9zL0mEhW1CJ5QpM1elO5cuEeZUHU
	Ug6lco1Wx/AGxogIx/P96F9GZjtsck2j4jDoZ/zPSsTrHN3DfJTqbW75u74O6JQXzzW8a1GcXIR
	l6H1LQtIqSaZVg7yDUdTsynLmmNxnksUHITl1qQMzo4kJ5e5zpB+Tltx+mXYw==
X-Received: by 2002:a05:690e:13cf:b0:67d:b34d:1315 with SMTP id
 956f58d0204a3-680500d6327mr1803211d50.51.1796999212232; Fri, 11 Dec 2026
 06:26:52 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210183019.17580-1-daspreetam4@gmail.com>
In-Reply-To: <20261210183019.17580-1-daspreetam4@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Fri, 11 Dec 2026 16:26:15 +0200
X-Gm-Features: Aa3M54qWkgD8Ym2oYRKDDg_CZnMBWTXvNgtMyBqvU_b14NNIBuvexQ5Kgwo8CcQ
Message-ID: <CAHp75Veym6_e6eSzsrG0tdx+rEjwu7POvZfbu-=WR+Y_nmpvhQ@mail.gmail.com>
Subject: Re: [PATCH v2] lib: add KUnit tests for parse_int_array()
To: Preetam Sundar Das <daspreetam4@gmail.com>
Cc: kees@kernel.org, andy@kernel.org, andriy.shevchenko@intel.com, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:30=E2=80=AFPM Preetam Sundar Das
<daspreetam4@gmail.com> wrote:
>
> Add table-driven KUnit coverage for parse_int_array()
> in lib/tests/string_helpers_kunit.c.
>
> Test comma-separated integer lists, range expressions,
> empty input, and invalid input.
>
> Signed-off-by: Preetam Sundar Das <daspreetam4@gmail.com>
> ---

It's marked as v2. You forgot a changelog here.

>  lib/tests/string_helpers_kunit.c | 58 ++++++++++++++++++++++++++++++++
>  1 file changed, 58 insertions(+)

...

> +static void test_parse_int_array(struct kunit *test)
> +{
> +       struct parse_int_array_test {

const? static?

> +               const char *in;
> +               size_t inlen;
> +               int out_ret;
> +               int out[5];
> +               size_t out_count;
> +       } test_cases[] =3D {
> +               {
> +                       .in =3D "1,2,3",
> +                       .inlen =3D strlen("1,2,3"),
> +                       .out_ret =3D 0,
> +                       .out =3D { 3, 1, 2, 3 },
> +                       .out_count =3D 4,
> +               },
> +               {
> +                       .in =3D "2-4,7",
> +                       .inlen =3D strlen("2-4,7"),
> +                       .out_ret =3D 0,
> +                       .out =3D { 4, 2, 3, 4, 7 },
> +                       .out_count =3D 5,
> +               },
> +               {
> +                       .in =3D "",
> +                       .inlen =3D 0,
> +                       .out_ret =3D -ENOENT,
> +               },
> +               {
> +                       .in =3D "not-a-number",
> +                       .inlen =3D strlen("not-a-number"),
> +                       .out_ret =3D -ENOENT,
> +               },
> +       };
> +       int i;

Why signed?

> +       for (i =3D 0; i < ARRAY_SIZE(test_cases); i++) {

The 'i' is local to the loop

  for (unsigned int i =3D 0; ...

> +               int *array =3D NULL;
> +               int ret;
> +
> +               ret =3D parse_int_array(test_cases[i].in,
> +                                     test_cases[i].inlen, &array);
> +               KUNIT_EXPECT_EQ(test, ret, test_cases[i].out_ret);
> +
> +               if (test_cases[i].out_ret) {
> +                       KUNIT_EXPECT_PTR_EQ(test, array, NULL);
> +                       continue;
> +               }
> +
> +               KUNIT_ASSERT_EQ(test, ret, 0);
> +               KUNIT_ASSERT_NOT_NULL(test, array);
> +               KUNIT_EXPECT_MEMEQ(test, array, test_cases[i].out,
> +                                  test_cases[i].out_count * sizeof(int))=
;
> +               kfree(array);
> +       }
> +}

...

>  static struct kunit_case string_helpers_test_cases[] =3D {
> +       KUNIT_CASE(test_parse_int_array),

In the code (string_helpers.c) it goes after get_size, so I would
expect to have some correlations here as well.

>         KUNIT_CASE(test_get_size),
>         KUNIT_CASE(test_upper_lower),
>         KUNIT_CASE(test_unescape),

--=20
With Best Regards,
Andy Shevchenko
