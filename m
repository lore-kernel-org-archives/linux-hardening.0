Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797057953;
	b=NfdUodDoSAAKdhdxWWSxdcjuP+mAHK4W+tppfN+BE3MK8pjUiasZKWmMkgWtUvY4LxMl
	 BCH+fbZB7zVHbke5FNxJbbAzOT1dQKOvqCqyoIPaqOeVKn2M34Ts2Q16q4BpMplIvR3Ic
	 KOCE9Rp3d4nlmuySzQ7gEU+LDU8iTDSGU+ZVn9bZVbTKVMM6UWASkKlYpyD+PS0XNZ6Dt
	 zZAlPQ/IHTyxZxlAxG7AX/LoryvaBd23eaAxS4s3IUnaNL5P5oSo3tEvT4HIbxyVThfE6
	 xmHsnToGbVqKmfs4LEn9L5sFoF/98bbHOLqufTl8velU/qeflgDMhpCGnaxAy0t+U9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KuomU997ETf8zY8wDfk3krjPrJQjb/zbO1iFIhcAs7A=;
	b=FOoxrz2H5O3xwgc3jobXkReZZEWHUonxnSsPTn92wmX68dLqSEEuE6+T0QIU9wezTOo3
	 glm09o5zfHYwqUY12hD1zRW4QuiUGwgOPgErAgMmKrcY/u/UzygDZ5fpQO8AuqF2cgGtw
	 97TzP/kMbXEf559Ni8m6EofsqgJVoRgT3k5CuTpioGMqPsoT4w5OX5tMwUSYmAsLYSkTW
	 pwPwm7iPjPaSB1zzwr4NW40ZT3QzgodgM0ZOVLl1+f+tcxOj6L24V1DkeLwTXkf/Pi618
	 V8JfVCjykCEHFmSryfEhRCgBfVwVw3pAriNrL25nlRu/ZiG4vJlMkTaGDu1tolcq+NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLw6Cqmv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F1B606A31D
	for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 06:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLw6Cqmv
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso1663628d50.2
        for <linux-hardening@vger.kernel.org>; Fri, 11 Dec 2026 22:45:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797057952; cv=none;
        d=google.com; s=arc-20260327;
        b=E5TLv5voJUCrSKiwvsC2dkvTpXm3KSjvgRsUG317Jg5w3eKzBsi6WwPfXdgJpoNkLH
         JblwtP0x5fjXLVNMt+a0MCReiqai1kqwbdMQ11KN7Xjv3NnDW7LMohKTVTlQKC8tWEjB
         S6qLiWABqIk/i5coL3iQr+dCvZd4pXcxHD5xH01vij+2RtYNrclFY0C5SMzVS/LkFeyd
         3jd4mOxuGVHfSaCbELuw7fQKOA3tQ6NRXZWSrrId9FbK/AoBLLKaNAPAMHeYznJkjK3T
         w4eL/1ACprBCv84ZH4oD8QZ7JLRwFzgHeiCsff85Lr7CwU7NukB+E8lu3XI1Eq4LU4LC
         bWuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KuomU997ETf8zY8wDfk3krjPrJQjb/zbO1iFIhcAs7A=;
        fh=vZX84zWE3vCUqVzgiCV7V0McSpIA+eOXnPl7+zWZ/+k=;
        b=cnS9fpmYKZtN+LyJ8mwV55BafFx6dbHRpjc1Vhx7oMh+bEBjfSIkwWXCNmqLgCZP7c
         pofxDWXl1mwRma1W7lm6DDYlJsiE+/TK+oAG8FSsnoq3sTD76PadY/PofOCguqav0q+Y
         JM9qQ94L42XGeDmvYFDZY7NYSZW64BPRKCwkQozXv7LT/0UWVsmM6c3rz+mDmGLT6SLZ
         7K3dQvUNa2vDW7peHG3DMp3TfFgwl/J7suK0dM9qIgulSXIL3jOd4a9+k3SUVPs9noKd
         FHvJUQCKVxZyOELBew9RYceiGlTOxZINr9ZbTpg5p0y5f6W5NqVfSt5UxkhyiwD8u4ip
         JtPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797057952; x=1797662752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KuomU997ETf8zY8wDfk3krjPrJQjb/zbO1iFIhcAs7A=;
        b=xLw6CqmvHJd8aQ9b9QIBXj/j6P/mS8JHAx/SryD6zvHCA7aPEWNcJRAu+KGlc7qP4j
         UN2p7GFLEyk/wRoNixO9OOv0U3Wvq5YHqmv7fine0KgrLRgcBbEm86aeaJWwG+yrEdqf
         EQ2aWIcZBJVDCi6LIqJQk9UVsh5w+SainYCa3dNWGIcyA8ajohGifk3i2g7WlQC9Pfqv
         /o6vunATmwDc5/cXtGH55D7S83vuH/b6rZsj5Lrb4XEJuYBzHlWowmcX4TGkjQzwPqgW
         qGJO0wwaADQexPLvhUBy1eeMMtevhhIY6vYIKAAEDT03QYH1kig5mM5vIhv2BddPJniH
         XQYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797057952; x=1797662752;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KuomU997ETf8zY8wDfk3krjPrJQjb/zbO1iFIhcAs7A=;
        b=WWP0rHrbRZFBg6VZ7ZfpQr6y0psfxfpilh+t/ZXZKiYfe9jGzqm5EdeDIn0a1iu2gd
         yXgW4OBwRbqljWJA6deO3eb3AfxiZN/e4OGM5oAVC9Q1S55HIu380JSfU8M2lpw1Ia0R
         p4TOUnOLxb/tcQVTwwjDBvHHi5Ex/feGKMAf8XY8V4Qfs4DBI+chrkQDtAgUw7+YjmJZ
         PixfSZ6sKg+XjhyUQO16GpxHG2T6MlF9NQnXdwTcvLdCD2e1JdBSRQiptd5l9mlxEq9g
         6URynXqkPkqj93sO2bWr6ioCfQtcMx67bZ38b3t+yTff6RqmzyOJzMaZC5qX3LNQBPJn
         1eQA==
X-Forwarded-Encrypted: i=1; AL+hErGvtnGaiU12M3/fTCdSv/2LrIAYccjDMkNWATVBaxYjxcaQ0VEav/EdAMpfKtHdgDGiWsqywwYkm6KH3ffCj0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6RZWlnGSHcCpfsAx+SY3lsqKZLWnpWbjnObp/4S6MH/CmdYh0
	FFkBRkTheYt76rLnqFajZkVXBhy8j/RHJVY1ZG3cN5Z5491/Th/MkRw8S1ZSdBL4sGW9IY1o0hO
	izNZV41oTYbSI7YR5xXgbw1qSQM8UbSY=
X-Gm-Gg: AZFdTZcFiIs8aw0DJ8SwB9BWj8r46ssV8GpNnDHFyvLjrxFd0iQECj6DjnVpovKtQB7
	hXWuZQC/Nnjb0qnfRijCevwslK7ufNTMjc+B+ARK78dt7Nk0abaywXOWzPz7wXavVf7Vljb0bhw
	wdnXHK2qMhBJtjdmXTMSxGKXAjGSu3HIec2xKvrEZPFzEoukfehLuh8DEcm5YnQXuDa6Y/H5lRw
	NBDiumCXDaBnnO1VL9d4hTYL4dleAKHqm82FDJZV5QuMvqhEcouw7CSQ3l26fGOfDkGLQc9LVlm
	GFzGS/Ar4Ho7bF8yI9Afvw8OhL0Nv732LLwMBkAzHb5sj2ksQLpm0nOQ9WePdHuWgerVjRKkR8m
	fAH8ubkZ7iZhacWYEPW9Anvzp2kyM1LRvL5nmm3FxIuvQ4Xp8p2TeOD6FOkDCgGgqXo/E8cEwAf
	iJM4Di3zLrKUWMcrH3q9ZvRxRnUog=
X-Received: by 2002:a05:690e:1914:b0:680:3e15:f1ae with SMTP id
 956f58d0204a3-68067dc64f7mr12889d50.42.1797057952409; Fri, 11 Dec 2026
 22:45:52 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210183019.17580-1-daspreetam4@gmail.com> <CAHp75Veym6_e6eSzsrG0tdx+rEjwu7POvZfbu-=WR+Y_nmpvhQ@mail.gmail.com>
 <axwM57uscBuyKHts@devuan> <CAHp75VfZt_5Bk6iRjRok8BuJ5r=2X5hcMjgAF3Kxc6KQbNkAGA@mail.gmail.com>
 <axxfK7IHwqdu3hCA@devuan>
In-Reply-To: <axxfK7IHwqdu3hCA@devuan>
From: Preetam Sundar Das <daspreetam4@gmail.com>
Date: Sat, 12 Dec 2026 12:15:40 +0530
X-Gm-Features: Aa3M54q7PGSW-IKeZA-y_nf5s4dhH1izVGV7kdp_KFguAqtL0TYxxoUL7jYZRbM
Message-ID: <CAJK7woMpH08GdkVAu_mz9bV==05id_veTEAkEsvYMBASWsbfMg@mail.gmail.com>
Subject: Re: [PATCH v2] lib: add KUnit tests for parse_int_array()
To: Alejandro Colomar <alx+linux-hardening@kernel.org>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>, kees@kernel.org, andy@kernel.org, 
	andriy.shevchenko@intel.com, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for the review!

The following changes will be made in the next revision:

1. Add a changelog.
2. Make the test case table static const "static const struct
parse_int_array_test test_cases"
3. Use a local size_t variable for the loop:
   for (size_t i =3D 0; i < ARRAY_SIZE(test_cases); i++)
4. Adjust the KUnit case registration order to place
test_parse_int_array after test_get_size.


On Sat, Dec 12, 2026 at 2:11=E2=80=AFAM Alejandro Colomar
<alx+linux-hardening@kernel.org> wrote:
>
> Hi Andy,
>
> > Date: 2026-12-11 19:08:39+0200
> > From: Andy Shevchenko <andy.shevchenko@gmail.com>
> >
> > On Fri, Dec 11, 2026 at 4:55=E2=80=AFPM Alejandro Colomar
> > <alx+linux-hardening@kernel.org> wrote:
> > > > Date: 2026-12-11 16:26:15+0200
> > > > From: Andy Shevchenko <andy.shevchenko@gmail.com>
> >
> > [...]
> >
> > > > > +       int i;
> > > >
> > > > Why signed?
> > > >
> > > > > +       for (i =3D 0; i < ARRAY_SIZE(test_cases); i++) {
> > > >
> > > > The 'i' is local to the loop
> > > >
> > > >   for (unsigned int i =3D 0; ...
> > >
> > > Conversely, why unsigned?  Unsigned integers are generally less safe,=
 as
> > > the sanitizers and static analyzers can't detect wraparound, so logic
> > > bugs stay hidden.
> >
> > The above compares to the size_t value which can never be negative. So.=
..
> > Do you see a problem here or is it just a bikeshedding session?
>
> Given ARRAY_SIZE() is a size_t, i should indeed be of the same
> signedness, and preferably of the same exact type, size_t.  My bad
> (I hadn't seen that).
>
> >
> > > I remember Kees has been working on improving this, but I don't know =
how
> > > much that work has advanced.
> >
> > > BTW, instead of unsigned int, size_t would be more appropriate, as th=
e
> > > wraparound becomes less likely.  But int should be fine for a test, I=
MO.
> >
> > IMO (in this case) this discussion has 0 value.
>
> I was worried about the comment questioning signed integers, which
> seemed to me a general one.  Being just about using the same signedness
> as the other side of the comparison in this specific case, I agree it
> was appropriate, and I was wrong.
>
>
> Have a lovely night!
> Alex
>
> >
> > --
> > With Best Regards,
> > Andy Shevchenko
> >
>
> --
> <https://www.alejandro-colomar.es>
