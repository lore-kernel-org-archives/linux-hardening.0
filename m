Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797484286;
	b=udvrTz8WU1+DkRc7KZ3wGcX4LWIRA2vdaAOCcOcBZs+fgJuzoP5bw9TwEk8bpjPkwVPM
	 72XeWQ+Yw7OusMUXI0IqH9I1zOh3LrqKV4k/6J3+etQLydnlg5JSUgycy+AsjjpxhKjPC
	 Ncdfj5PaQy34eOuhrD9iGswiBon5XAbsQWb5eWiEQyDphzqVyQ841BfPvJsXFblXvjMb2
	 kcSOg2iIgF4hIw7OOE+nP9Y6Yyw+/cJOLtqPAl10Rn4aG06xPJIhRaEEe1r2sJj39Z5HQ
	 FhYW9LUWRwpEQ3Opkm7HFoe31v2qV4Z47weOq4pqjHuiXUo+ChYp72n+C1WMTtOsN0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
	b=I5SBRk8hXPvXHOV+xyMoWlMuDlrxWyXspasJjWodfY8zbQP8eyseAA+PIAVv1mk/er3e
	 9qFX3AuAY/IU+BH9YbAfk+3ReeyWKhPCCpkD/C0AnIW+m5acM6brMOAcof1ifSkoOW5Fg
	 7c8ZPtTAzUf5lLBuVYkew++jJdsXYbU8L51bLPYb024R9pbRqzfpbgkUC3mSwILZ2loUS
	 VhDsPLiYzAV48oZUvrMl6kHkWlwG8SolrS3+3NyyyD+zaWvf+IVGN16+7GEXFKVlUtjS2
	 9MtutCSbfk0d1+9NlsDxTsGt+VskDvzJckr70j48yWO27a3IT0i/XFQW4GbWrbi1RbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKHlHLUL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832EC606A322
	for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 05:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 832EC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKHlHLUL
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso289468a12.2
        for <linux-hardening@vger.kernel.org>; Wed, 16 Dec 2026 21:11:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797484285; cv=none;
        d=google.com; s=arc-20260327;
        b=ilwnxyyy4ihnXnSfk5cA/wbR8ZKRW6tBWvlcjmNlYGL6HwdUhIgBGOEKmOhG80Uwj/
         t3ZgXzyPOXrJWn0euRiOFhDO0gN7YSu3E89fhPq2AyCKvsQLNcW0CFfltr6w7Dg9KSRq
         mvVQdoKgY44LzUrIWgSRp70mSVulXqHiM8o96Bqg+okippI7zqRVB10nbSexFuSz3Yll
         WLezhUKlcGpbbLjpv7g+cAGl0i9jtIJRwy3NUPrj7xw2cohVdJT2ZKEa4llhXwsfAQUo
         oku0ntJ1e6fVazduoQzPN4I8YcFlO40khNW8zflcjj4iGtmCYHoysmqbzPOg9CY6KIis
         0H5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
        fh=Zbsknof7hpWCJTkUzXLZI1YDzVrCegq00IDEZNlf/Z0=;
        b=gKwrJXMxEPQBUlAGZ8qUiXwXk276/RlzFoF8nXc2JyOiWFHa9tvJBr1GMNmU+Y5Zne
         6nV6chhianIgW/sbnwjgl2w9j6sixODUh6Yfh+S5E8bayDWdKw1BqqvxrA3gnanl1/0K
         yEYrgztKLIol2qF3n7IVABxwuHhGffCYhMRznJhG3vZdBDDO58DmCbQGOndH0+BfyJHq
         t38IMc00x8cU4ChT2Oscko1oSwwgT7Js0d1VkPCHDMkJ8ztW8PV+Fv783b/HUog/xaaB
         w7Qm7FTKyhF6Fze/Qv8AuPJ2upHyWtZvQbg4+3NiK5rVPsZ5nMNjFB9uxOUvrrA5denF
         /4aA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797484285; x=1798089085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
        b=iKHlHLUL/W5NDkFJR+V0nFbBPGgLB9P59EMiso3/yOi5sX1WNQokFkK2dcg/FcC9iY
         gp5j9FUZLVo/IA5tlZZxjsKIEW28028weJ+tLNn2uJEz3dOmeNRNAyr3wbcS3YSdHTcd
         77htoFg/US7UfG7hCDIJJAKGdtVycPPzMNu6Zhk5AExmf7aMWI9eNplbKR5SBJHg1zGk
         kU9owaRn8vdEWRNoHP7eNQOt1qk1GrcQ4ZzLKJPznldWlq6d/mzCslaLjpaqu2lWlR30
         O3JLv61NlKIlK2kg4RVcvr2h+go6AG7Poj9GfKKMQeMyRBNn9RPgO3OxjddSTeTQOKIP
         rcHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484285; x=1798089085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
        b=o1GIuMa5+HmlmEx2RBbnsL6zi8ErOnVtydFAIIhmyLljA3JZpInPSUWfKaLKllTMKG
         SHxi0S0vSedf4VKphHU0oxvzzWnstZa5cdTe6Wo3EjLbTwQjMfjLiN5q9deU4ZdF/4qE
         LD9lv8ZTwvY1vIpt/JPI9lFj3JUN5GAxU5Vr5D0KFu2Tt7yi1VMnADGHZjQiW+RLWYPP
         9GE/dleN2IXBhsVfLa4OC3Qsel2TAxkWIrSOKmaX98hR3KY7sXdpZ4kUUEGAaOHvJfO4
         FF3DWbW2gQ8LPUFvMHnw+lfNgi3FKqcDL2t6zIQiSjEkIxgxS8cVwXOzu818n4HBWbD0
         9zuQ==
X-Forwarded-Encrypted: i=1; AL+hErF0tL/yCi/hixRAbxyC4O3PY/4SotwIZCVODRYvQzeZNSY0TTvOjWJ57sjGmUNVaiNG9/ht93TBea/22TCSuXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpETgyZhr7SHeomWOYUFUg71a78rkwY5qs20djvzmDWOY51pFt
	Zm1lofVaXk0qy5trvYNiThNYQOXbzuO3+9eA+6NH1hZEls08TNHf5Z9sQlvKLEn0N1JPGnXTJKd
	D1w7vycWOyMrWYrri9b36JbOix8aiY00KSA==
X-Gm-Gg: AZFdTZfqv0F4XQZEVIJjXLdoAwDpg0DKDuL5n7UmfaASVZFSY1SyABoF9BxieO6Wgm9
	VD1hXK/5hWnJmZL9MopjqJO113X0yVM7AMChN54Vmaz39zUaAX0fuMp8WgC5/q+fSEm7tSA2GgL
	AI+0QbYVS7PFK5QH2RbKz5CYJybFFqMzIJiIfuc4iyU7yNFuXoFZJ8N/XOKLSZC/MowfsIfC66f
	szzWdxQWTUUDpAkC5bylpK9xNdkzag5YjEguGo2tOw+0Xd3f4UW6HpT+fduZZvamU2qdZhMm9uj
	4435dntqxJvjVLabPESBXJRG9PtUmfig+wWu/yvnn+4phSsoDvvPxU5kVZkKtKDtZiU3cbI9n2M
	0mwI+wQf1QUziHKq6RObP1wa2FIRjhzubTixa+v5MY/a32UmRMpH19vmB9jTK/Gxga+tPlKjm6Z
	MtI+4XdXb1wv7YcQmhFHuLecMxffbsm9FSGxLdoHVL34g5VD8kpbtutu2CnpoVLSyIwe5dj+uEf
	RHRAyGgc/0zVAV9QsimEXboNBwBV5ePUTmnSu6cPm6TlBrRlgkOVdTX3E70fCgVmrqKDq/cGViV
	01C5KL7kq7sM/dyos3i0+Dq0y+Bz5iw=
X-Received: by 2002:a05:6402:450b:b0:6c4:4384:49f0 with SMTP id
 4fb4d7f45d1cf-6cb349b2505mr378095a12.13.1797484284815; Wed, 16 Dec 2026
 21:11:24 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260312193717.12221-1-rosenp@gmail.com> <7jwgbrijeldghk44tdg2be5q7o7vuj5np3nlbl2pxuln6c7ll7@ntuquxxdnfmm>
 <CAD++jLnTJGt2YXo6ASXEjPPsMbrr+Mz3RKcCVeUpaWEMPm6DOQ@mail.gmail.com>
In-Reply-To: <CAD++jLnTJGt2YXo6ASXEjPPsMbrr+Mz3RKcCVeUpaWEMPm6DOQ@mail.gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 16 Dec 2026 21:11:13 -0800
X-Gm-Features: Aa3M54og8V2MOI7wnOTfK4a4tCVxVilSVGgdmGodprgqTdqXnivP7TJ0Lbf5RaE
Message-ID: <CAKxU2N8ysWykVBcrwJ3s3vkKgv3M3b4THg1ihrfsA3pr1E8zdQ@mail.gmail.com>
Subject: Re: [PATCHv3] gpio: virtio: remove one kcalloc
To: Linus Walleij <linusw@kernel.org>
Cc: Viresh Kumar <viresh.kumar@linaro.org>, linux-gpio@vger.kernel.org, 
	"Enrico Weigelt, metux IT consult" <info@metux.net>, Viresh Kumar <vireshk@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"open list:VIRTIO GPIO DRIVER" <virtualization@lists.linux.dev>, open list <linux-kernel@vger.kernel.org>, 
	"open list:KERNEL HARDENING (not covered by other areas):Keyword:b__counted_by(_le|_be)?b" <linux-hardening@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Mar 16, 2026 at 7:01=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Mar 13, 2026 at 7:09=E2=80=AFAM Viresh Kumar <viresh.kumar@linaro=
.org> wrote:
>
> > I wonder if it is worth it anymore. Why combining allocations is better=
 when we
> > are ending up using more memory ?
>
> For the same reason we are starting to use Rust in the kernel, despite
> it sometimes will take more memory essentially. __counted_by() enforce
> the same type of runtime size checks as Rust do on arrays.
There's no runtime checking of this. The variable is unused.
>
> Yours,
> Linus Walleij
