Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893479;
	b=Mi3zW3yWBA0nvFranOTXBkGkPThKSBwMOUk56rBtgw4qQ9+Rb98TopFQWnr4DH6ch5Ez
	 +PIcb2Aq38NgNtGxCr8djpcZIAfeDxbfs+GpG2LIZN6BJw2rGuEqSoBwzlCq9F4Lqv931
	 5bcDED3KCROH30O7VP3jFjlGuukQeU5dNq09W7SSwVsmhbTktJ11tYnq/NphF2XemTDlC
	 O/4kKXV3urtb7tqqGiHoBOS2qAbIKMsxqjMQne4J1uk6ApIsk3xefSqHbevKyUMiuZkMb
	 DNLgxdHuFchE95ketjq41hyJ5cJbl12bzQGhc+wMjDMiOIPK8t9AqmeG33UTaW3x9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
	b=xTtzuTDg9OXDZet2GU3y6Uj1fDgLgGkKFAPEzTt0QKdEHYLSii92Tm0GYxtqFCbSq/aN
	 VOsgjKPi1+I50MM9ouCRtdzyn2FX5by0uYdPsTD1A4eai5YMBQ1cEWkfIgFRgYwA4FvrY
	 5IFPMVbIzZYOrUuqPvSssZMAQgxF3o1KQeYV59aOp7FSOIxl4W0/wzfFLjBJfEPQzwTfP
	 JSe0L3s5zkSNqKlqKeCF+75y5+9woyrTdfJoAyRiqHpzk+duNfrd0XgCYzjK7X0msIycK
	 DrkjLo7H57kFzHd5l24EgT2HIreIUHHBB7UXUE5bn2XXN1bPm4uA7YiYr7CP7b67s+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hntfa28e;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8B3606A683
	for <linux-hardening@vger.kernel.org>; Sat,  2 Jan 2027 12:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8B3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hntfa28e
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf4d6d11e4so6311465e9.2
        for <linux-hardening@vger.kernel.org>; Sat, 02 Jan 2027 04:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798893478; x=1799498278; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
        b=hntfa28e935QN10+WBdsNH8f1Qbvp7CgGrSddH99I0hXjJZrVGDL5HSxrYX7lSYW0u
         8gOqGtFXAIe4F+QCpLuvu71z60Ztm2X4h/ttpBQURLoB6DTdtgxVQEv5h2ink40WLGdh
         xdXD5Wfd2Ay5Nu8teiTqlRS7T07k5WmY9p+IkoTz+njQZJtYC5FbadptChGwC3ZnFMLM
         DuF6LRzPabJQs2X+Se4IFjVw2FB8ui5euDnF6jo7Dr33Iiw6CACMkGoWTZP5TYux1nFI
         DlBYRVfSSaHdbk2hnFdBOulQgv+j+s3QBdhHrgaQ/3CF9xp58DcBaT2gej1vdC6JnSHl
         OQUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893478; x=1799498278;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chigdwGFWhLuw28ifwuI318IppocR+HnSLMJ94g6brM=;
        b=yPHrqowcO7sf7RoV1Xv40VrcTO+EaQ6mAzWi7SyDYjmvL8RjIPpNPpKs9vYGUV67I3
         BGnBhfYBQV5tUxqW4kCHskz86vDojCLh8h/dNZ6jy7IhmAKnXlYECkipwv9wpYvR12Mn
         24/ZQ49jagzMnwx8SumgsXARqd9M/nj1OieGea1mIj1QzFwCgY/lxq52yJQDIIp7yPjF
         lm4XTonYWGb5ngCYIAgpOB8EkFB25qqBdkY1ZFe72YFiEe4XM+J1QK66p8bsI+2kJcWg
         cMRvw/PrFY3N9tkQI7vmNDS8rA/Y5zpkrYComyOPlSfSzTHpMKeMeAaomz/VcZqhckr+
         D1CQ==
X-Forwarded-Encrypted: i=1; AL+hErFYwl5WhjV1Yj3AIaWD11Lc/hjfv06ePyxncC9xPg/D3LqK9PZvDSAscpD4lxKOAvRL3XgDK7ikE62lwqBx6kI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUvbtYYYWWIIX31eA/0+9NtluLJSlf9+QJilGPDLO5DdFTk+7i
	PdCMhGz4wSkyoDcBOc5SJwKORoGgeZM6zIvnXSEIBsKjd8cjP5O1hNQN
X-Gm-Gg: AZFdTZe0XMs1ZiGSn4CC4OWd6Nwv5F80f9PI2HCdx39C7jdeSs456ZEGATyh7gV2Eqi
	t9CoTuhGdDLMgeNH8V+v1S9OLtZdSHbbTUUhYlhwyYUzndC2ELrSxXSBzqXJaPnXb/tZZVf+bGw
	1V0I+0VV0I0NIoilzJ7mIMQknkD2QyHHa8M4rogxvxKAZ8UxGjO+Mi9JfGrZfgW3V7Jrl5g1mLY
	H9Pu4i/KhFidVYxuUpZwJAC46WmsGh+HMM5rT8m2M8uiarjDQ1WtEfiKK0fKTTfsChwJEcsRieT
	16pqkhGkKsf9xl6cvSiyej2Fn0X2CJ6+eLPszxxALqqQgrYrBG6YEjyk+rlUiWJP5yLoJ4ecJDu
	GX+vOc//oVUXMgbEgwx+eVZQgAVYWgE6bswY2naacQ+WwKIYNifRtedhaMUTosolGE/Qm9NSAc4
	1cedCbB3c6zcpJOc0z7bO+xzaF+x3n9MX0iJG8Ck3V/PEBkLdCwmYypDEqdCqjIxdfDG1fV1q1i
	qd4DQCh3KJovngcrDHOqbuuNtwq5CeYZiyQfT4mOGpbrsievU44++IFhZ/JP38dMnAczU0PAc5F
	VcnpFSVzzBI7Ue0eFI7OH3/iHGmPNdF0kmy7xxZyvJLD0275ZZVriVBuR91AHT0LdBCBEtcwOlF
	asPBnE0JfiFITuFN0JKaO4Hsfbzq4YuUfDMC27vUGDbQO2lqNZR9EDGt0sv3nWH0Esg==
X-Received: by 2002:a05:600d:8492:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bdcf8b7aa5mr380114345e9.26.1798893477747;
        Sat, 02 Jan 2027 04:37:57 -0800 (PST)
Received: from [127.0.1.1] ([130.61.113.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf43731596sm174181825e9.3.2027.01.02.04.37.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:37:57 -0800 (PST)
From: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>
To: sashiko-reviews@lists.linux.dev, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Kees Cook <kees@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Daniel Micay <danielmicay@gmail.com>, linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: let stack randomization follow vm.mmap_rnd_bits
Date: Sat, 02 Jan 2027 12:37:57 -0000
Message-ID: <179889347702.3847910.17073204027531256879@gmail.com>
In-Reply-To: <sashiko-outbox-295342@kernel.org>
References: <20270101110511.2901389-1-ahmedsabri85@gmail.com> <sashiko-outbox-295342@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thanks. Both points are correct.

v2 will read the sysctl with READ_ONCE().

The double read is the case described under "Not addressed" in the patch.
Only root can write this sysctl. If it is raised during an exec, the stack
of that one program can start below the gap reserved for it, so it may have
less room to grow. It does not overlap another mapping.

Catalin, Will: is READ_ONCE() plus a comment enough for v2, or do you
prefer that arm64 saves the value once per exec in mm_context_t? That is a
small change inside arch/arm64.

An AI assistant (Claude) helped to write this reply.
