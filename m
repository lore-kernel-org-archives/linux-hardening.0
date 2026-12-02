Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796221836;
	b=z2EiG0FN0IIUF1hSdccboC3qTbfc8dGrzl39wxeA0ipMY8W7appN05+tYPiIGh4arpZV
	 97w5T/Fu+/EWqaGYVsub83iuL+bRRrk7inHn00IDLKour5j3/qqmYnHf5/VKjKiN710Va
	 KDM9NgQJdRF60/RseS6oYBX8SJT3IacNBXvYYIE6YBCWlxDhRs9rC0xC7cWuB1av8Horg
	 rjhcPzIz1lNefclxRj4p2CrrLozddhPlSzU/U6NllZE8SWZC5a6z//2nhG6Zd7ooJSRst
	 PEkwRo9BY0qW8XfIigiq73AZ6OKKhyovfEf29jQ+8XR1zfPcBDa4FiWkJs+nYoFIfOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
	b=EAnTFnhr0CUyGoW6aToJtiz0gmuM3b+WcNqg3OAqjfLxhogltdUX32QYsm2DAHBsUG++
	 luzfZXa6bC9L3HAgWfhJQ3nqiczqNagpUr2hMuEf8zjtHcvSLWEGh5U9yca5mbF/+1Z5U
	 7qmnL1D75rTERbeh2cWeY4Nun/z8YsRzNPVish82+fiApKUc1Hobew/Tw+Eki8BodeeGD
	 XrmnpxcObOgZcfJsVpVrwbMikyo8KfDXHXrR5PhOLNOchLL32gYeGWxuHLGXs+EKqkMQi
	 6B2LbkL3llkABla5hlBCeePMyWvGj+OQZzUN6xgLWrqgVg11txLJNjq9hb1RNADwqtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1fpv+Dn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D84606A332
	for <linux-hardening@vger.kernel.org>; Wed,  2 Dec 2026 14:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D84606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1fpv+Dn
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4fb5d96b3so202336547b3.1
        for <linux-hardening@vger.kernel.org>; Wed, 02 Dec 2026 06:30:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796221835; cv=none;
        d=google.com; s=arc-20260327;
        b=E52p4EA907MPcK8XDvZbE6kW5TG2p18xMFw/XOnhDkhiOCZpYd67iHkhrTb/2pGKq5
         0Foy+0nClsDQt7oDuRmLfnwrfkspSSnzIbYMmyBTp/tL5puOm+rW5D/yfwD0JRQ40FiI
         2qgayqAxWgbYzpC6iaMb6KkMEGQ1CBf4EvqW/+ktCE6wO9xLQsSSXRxEH7dsRjgKfZXS
         FEaPGD7nPhMlqQV2EjwnrEWhZwO8tNiru86Qv/+5Q0ls9hcAjmJuv7Eha6J/mMFyLY7D
         qOsZu1RnhhGjd/Fln9ryKgxJdL/zrgISqNz38p0rxvinljKdiJ/sKidYV6Tx1zu2Hthn
         qMYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        fh=Ocv4d/DnfqHhSUNDF0aHcdmMTTOb28KdGtMChYD0q7Y=;
        b=dJ9lxChLo4v+cBt/zijGQls6scqhU5ZhHywJ1jukbkCp0FG9EUbMAcp3I8ir777N15
         1F89X/2Rn5twRjoTe4FJPtgiCaQ/p1EG9wg3x81QlgusISNe7Nlg+xMH0AUQ4filoTeE
         chLwooUNGsLH4fkAYwuxSBzIu1NoINzNt3YBn7hYGWQvAOpTZuxvgdbrlNMcJVvvDz8z
         o1CPZzCyJ48JsnSF39gB/4h1NzN38zJwwt81DEsA347N48aRzXaMlnwGK4ytGtA4Cowb
         fh42mfo+6a2L6P2G5TIsyShvqsLhl7bAJUjjrSgFN8J9lqSjmBqUBaJyrJ/Qf451eozr
         0BjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221835; x=1796826635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=J1fpv+Dnf8p63lqAgQIQz+xk7QaQm24ikQ9laP39tFOMy7wvsx2X1rj72HO7KLbhfA
         HMTNXPq2Dsl8Gva7Aqr42r+X+gl894J2H6ZZA/PjQImyAlxW3H9a5ZIoOYlmUQnVN5GI
         xOjpmbF+DY7+sM94sjpfeoSmnm7p3voAv/9iyYY9bUB9RkLhpHvVQzRtToObx5N+HrDA
         nCxDjSYx9TgeHFlYjOt1jppI1ksAomJng/bylSWs9Uvng4WR++SkH/S5ii4qhmCFRHP5
         aRqDz2X0scmi7bOBlpBRHqxCp5s9PuW0tbY6k10XH6bTBH4DXkeebieK5HkNbRriEvYG
         cVyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221835; x=1796826635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=mBTv4cd7NrQutrSM+qEBbwL9YdH0UXNC0wsRtmG6NwSj+s8wzhAPm/32Bf1GR5veMR
         vbxZRMpGUUqmwoER3d0ernO5RQRn2xuBDvdVE3WU7O4oqjLRfW1dOevZ7VVgHyv9eIlC
         0Z9zhzEnCCK4GlYjvBHIUeESBvF0T1vTBUITzfR67mB42IX9M5uDdi853q+9XFnJ/Sgb
         cbhiFg/wFHtofP6QhaW19rynViDJi0Jb2sYJAH/idr+zyXqxWWHaDK/tEeGTea2Dw7rw
         WKEf/QTk73lesd0P7qmnuiK6XXhL61PSonNQBv+WSolUT/m76ogGtIhu+VLfugb3DrV1
         PfZA==
X-Forwarded-Encrypted: i=1; AL+hErHwD6I3p+0vOesxqY+fUX2Z2mK5/I3Nf/NSdvv+fln0hzT+ln35nj6BG1Cz6fAHRbEQpoh2pQ7Cuqc2ex+roNc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hFRh6WGWn/aTzEUqisfgggCNFBO2dD1KpeNYxKUk50Tcp4Yw8
	XR5kCmnJ4n60bQgNxt9qvr5necG8EQAA3myylS7td+2i1LSC/dB9fbrNhu7FvSN8gI03ay89rZD
	eEKaNrCaFrA1o9iJ2yxiuVLcipqF4VxM=
X-Gm-Gg: AZFdTZebKLnsb49vygOx28IgCqQrOTYT8oI18oWgNqrMTRwBkMU7JtK/WahqUkX4Sk3
	lQUjblaEwnKJp2JZe5MaDp5C7oyKUpGib/DFJF4TZHgAja8XRcr0CaldJPqcRiZBykPTnOxF7Yd
	q6d63BwjINcDc6bLY+qkV6sdkog/rTCn0oP7MfClfRb57cyoanr4idALYmj1ITpu+JMwRwhZ9mS
	d0ikkVSsuYzBQ41fZn1V6/42dcaYr2aA9/FwQNNoy2Y9rdv2rLlG60jzfCXKy0UyiGcMNEhKxM7
	3+tZnSZuwzji4GeP+pMoF2og56A6/hvnrTmyYI4ANWeTGPnIt8lvs89iPUi6EBNggSA5HcC2hOu
	DUzjHwv0SBYFqEhob+E4fmgTJHhVPEvgHGZMwVp0=
X-Received: by 2002:a05:690c:f16:b0:8b0:a01e:2ce2 with SMTP id
 00721157ae682-8b518ec3105mr168389917b3.15.1796221835276; Wed, 02 Dec 2026
 06:30:35 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net> <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Wed, 2 Dec 2026 23:30:23 +0900
X-Gm-Features: Aa3M54q4BeEZvjWvSPE9yEbjNHP0kNFQ_mcRgxaAYV9r1pD-6MABm-BzD4Iqhc0
Message-ID: <CAKbEznuB_nMQPvFM3surM8+0gaJGYypW6BNrmfqWc--piG9Kug@mail.gmail.com>
Subject: Re: [PATCH v4 08/14] accel/thames: Add IOCTLs for job creation and submission
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, Randolph Sapp <rs@ti.com>, 
	Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, Tero Kristo <kristo@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, linux-remoteproc@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tomeu,

On Sun, Nov 29, 2026 at 8:37=E2=80=AFPM Tomeu Vizoso <tomeu@tomeuvizoso.net=
> wrote:

> +/**
> + * struct drm_thames_job_submit - Arguments passed to DRM_IOCTL_THAMES_J=
OB_SUBMIT
> + *
> + * A submission is an ordered array of Jobs, so a sequence of Dispatches=
 is
> + * one call.  The Jobs a client submits run in the order it submits them=
,
> + * across calls, and a Job submitted again while an earlier submission o=
f
> + * it is in flight runs after that one.  Jobs of different clients have =
no
> + * order between them.

IIUC, as all jobs of a client run in submission order, even across
calls, its independent jobs can't run concurrently on the two C7x cores
of the J722S: each one still waits for the job submitted before it. Is
this intended?

I sent a patch for rocket that runs such jobs in parallel. It takes the
dependencies from the BOs each job reads and writes, and runs the
independent branches of models such as inception on different cores:

    https://lore.kernel.org/dri-devel/20261202100555.3122236-1-gye976@gmail=
.com/

If it isn't intended, how about giving each job a list of syncs to wait
on (like panthor's queue submit), and ordering the jobs by those
dependencies instead of by submission order?

--=20
Thanks,
Gyeyoung
