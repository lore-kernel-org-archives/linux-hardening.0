Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336578;
	b=lpJBk4eGh5eCjXDG7HKJQp8HSOc09Wq4MCl4fZ56ubo8KoyFcfdbmxUW4q70LvXWImCh
	 lFwsiaEXTAbhA0czhtT/071mJrES/V0HfuqYcmaKHOuBKWnBXU8rEehrHclr8Ra9zpGsw
	 7pzt9Dp9vZ9N5/rA+c7Yt55SrtyWA8rtmEglqR8dPGHgUY8tWpLbly8QPJm3bhEeelJkc
	 DI7aOtYw02rUTFbFrncfFrVTq7cDB8vnyNmhkIALB5+/H0UaOqhE0bcfbyTY/06EvB++u
	 4f3rN7cMSo3pirSGdIoD2wRnTC7ol0+30DgqiZNdXGx8qxfEwZhVB0EIDCJyhbjumsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6SKRrZ7NfcLE7Sn6vOPMY9QPUgEKwRKiAFxT5H1s3bU=;
	b=ghejJTh1bRAeVKomXh9MtI1WgvOypn5pCfn91d1RztUbKCkschHry+mXebpSIfOoLs3e
	 dJhTHv37MS3iPNgJkHfwvzWWqCJivq5Ca32BUU4r2QhbiM8vMJNnVTsnfRrkYQ3v5OQK5
	 fcW8oG/iAsi61k/L0vBBD0PPgkMtIYs0c9+2Cw4S36ORPJT96LMIEfdtTjgZX/B9lzL9K
	 szTQbaj4wzxLKhQX5JqBFHHYukJ1ULAGqOMu0spn/Iz3X7X4GetdCV9BPzOscph1id267
	 UKSe2xwq9DfYp6AXFEFlNLTlB22x5qsl7lPw4i2FHhn9Qyz0MIJJdFtbMjiN1Tov+5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GQdEF74;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F81606A320
	for <linux-hardening@vger.kernel.org>; Sun, 27 Dec 2026 01:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F81606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GQdEF74
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-95275a6db79so455569685a.0
        for <linux-hardening@vger.kernel.org>; Sat, 26 Dec 2026 17:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798336577; x=1798941377; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6SKRrZ7NfcLE7Sn6vOPMY9QPUgEKwRKiAFxT5H1s3bU=;
        b=0GQdEF74EdixwVEt4+zqPckqIe9iR10gahn94wD7YASeb38JnnzrTuqjbgLJgu0mZ/
         vNRK46heWEpWOoXTCHMZuUN+0hKB18u2PNVtfr1XDOFd2MwQC0Ti8kox1aq2AlE63o7w
         8YB0NI/qNwzZVivKU3T1lWWXpMyU8mCGNo6XeOvDwQrckCgRAzP3CzBGHD76wxmwIgHt
         tnIFb5UTI5JBWYOkOEmdaytB3jBfSYUTvuRrIhZrnWWKw4n+QrctUb192m2/klaWeq+0
         C8PK2l3Qfi1siGvAnsKvOX0O4boByUdv9koGydy4hFNe1nxB6ft2aK7jewiPjN+clj3e
         y9/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336577; x=1798941377;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6SKRrZ7NfcLE7Sn6vOPMY9QPUgEKwRKiAFxT5H1s3bU=;
        b=WxiGe822hwyvz9aqxJBX6wDo1Dm2ll/zjP53EWrVrw8V8dOpCfCaiCeqbUpCGi1waw
         AeST9rscQv9YsvHHoxtoH3Jc/44xrsA+uobcVN7AWqXEHBHsYU8qVS6Mj8zfcaNOnbx0
         qHZ4oYPjEBtb9xWv+naFjK8885UhZavuE8eBfMyHR/bXb1g26fLpfwH4mUQI/dgxWuYu
         sBtsOHf4WKYP990BM96nUIXmfcBWVRaSqkfdWBgCs/htJBDaY8KcMXX/B6BPyiR3u4oK
         uDWgJC8CYVeRZmLljpy9KwTw7xXI0sqcCi0Gd8jUHhMK7MFwCBBxy9tMLXQJ0tD27e63
         Sjpw==
X-Forwarded-Encrypted: i=1; AL+hErHt/MSWHysCykFH+902LXT/MRxcCNEwLkY4tELgHbB+6KuE7iO/i6caGMfXwOZyKZKoMieVns1HG3JKyEFL+Z8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxi2YaW9krBcL/kr5nCvspcjmF6fys2vi4+9thpXq0AJIRp0ae
	T6GJGttmhwjvTGIjdeWz75VgIu/5i9YKqK5nVw58wBJW706rqoL1RPR2
X-Gm-Gg: AZFdTZcR3iItdU+b7MBBK+pO/RAVwYVD5rGYYtK3WJrZeCaLKTua4YKSKD+22rzJ5No
	KjT7DEfEzAC+5OWvBJzOhgE2GmQxLVb/blclp2IVgkf4l5rACXGViaX2V5BgEx0kDo0rOQUzhfT
	+D66kELFhAUVR+x3bmcNZTIwrvXfiGYNA30PbHoyaXlhm0qP5OWJhrRv4DqcpVh5BBxgIIhK3oH
	ynSBkmi6OHmvNKm9h/dO3LHbgtSvPz+CkgnA21NSGGzkMNKSO1B8RlSs2p/68g/M5asCoT0UMKQ
	ookr+sqyZXx+X0xXNvXatrAF1Ko6Sd+A8doBRA9J0LJCIs40VMVn9NeTOBS7LDj8hlrGmioICEW
	msZOSdbEpOajEsksMFh81KM6vrNHLP9tanMAYA6PCwLXC0j1T2/jSsQazctAiYSxMNzQ5xfnH85
	n41jd2Qk8dsWYEQCzwQk7QeAwMpJ2dRGNHO8FiOsXM06XLikg6m/fcyTCaSz3c9l1nKyB29R/AA
	nKtV4CWztY6Wn4Cwl8YLiv2fKU0UDGbTGoF6J/gUwD36Hnjn4pA1Q0mQ58A8A7fT6sI+cZ+UXqF
	oerFSbgCUFN5bEylThHY3oreI80bkbGp1OYRIG97TAKSKhEz3gBCHI9g9WmdFxVDVQ9YhknkR1k
	BwFG+NrSay9jyTCcgbqfFKGFZ
X-Received: by 2002:a05:620a:3725:b0:93c:5f3c:f485 with SMTP id af79cd13be357-9562cca5903mr3168197185a.53.1798336576833;
        Sat, 26 Dec 2026 17:56:16 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01cd18asm1863296385a.41.2026.12.26.17.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:56:16 -0800 (PST)
Date: Sat, 26 Dec 2026 20:56:14 -0500
From: Felix Huang <akafelixab@gmail.com>
To: Taiqi Ding <yinshibai114@gmail.com>
Cc: Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Brendan Higgins <brendan.higgins@linux.dev>, 
	David Gow <david@davidgow.net>, Rae Moar <raemoar63@gmail.com>, linux-hardening@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] lib/tests: string_helpers: Test sysfs string matching
 boundaries
Message-ID: <azBvzn3c8qHeF8is@fe-arch-pc.localdomain>
References: <179829001994.15208.2866272516152050934@gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179829001994.15208.2866272516152050934@gmail.com>

Ran the string_helpers KUnit suite locally, all tests pass.

Tested-by: Felix Huang <akafelixab@gmail.com>

