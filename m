Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479845;
	b=EAdnMUHjI1iMSu1dJsamIFsu6LJhW8s+oI8op3ZNgIl8Vhd/JItpvKtRg5MAmZiy9abU
	 fpxMGUkk6oEhGgJmP5UlQS5YVL6/bZuGVqdwRBlF6JAOLwgEWePWcYZo+7O7Vwrj12p2T
	 D5MlmRx5xCRSLiCozyHPC4CMRQ1RUFIofMOmNzAuiSqNhhAzV4w8hwES5BdQJvZwwMFgA
	 VWRe7Kmf2qDn8NUpETDpm7DhDPRvrMkwdPxwT35rY/ebRmD6m4TrZs5QcajCjbVfx5uld
	 WRYevLtm7txCtOg7xJb03pn9eWIJ8hA7M7tyNfxEC5ebf+LpkrPqgHEgz40kr3dx57A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=7gsr6bx95uAiVNHXbA47Rg0fWOWXHQ7vFbEsLNMm1PQ=;
	b=b8WRTiXodD43tXhegQdfOj2XxkKa6YBZ/nMiKnYFIPVeGd3Xji6TSOKhhjVCavczQJuz
	 dpqjiC5pcfFiQ6k+2mp0jEQspIAWnDOKUoVVnd9SXKCs2ijclusahpagoFAghiF8Yfbqa
	 aQ9YUCNa0v8I3r3519oG8Lxu/Xs1kiHHdBfExPyZiTJZDmlfuWuB9FZJ/IONmyK9fNk5m
	 LNaogGZZogNVYuI1TNlB9yFjSQPkugLFBzRqFCgaIgdAXg557AXCsHvZVVST/OG0asiPN
	 Avg/Z4kuujNic2tX3EW+vKwSxZvZXrpkLuROMIYpLunbTwWBBeDiEBXy1yjYUX95rew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TM4S1Ou3;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CAF606A335
	for <linux-hardening@vger.kernel.org>; Mon, 28 Dec 2026 17:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31CAF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TM4S1Ou3
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1c00498b978so2993967c88.0
        for <linux-hardening@vger.kernel.org>; Mon, 28 Dec 2026 09:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798479844; x=1799084644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7gsr6bx95uAiVNHXbA47Rg0fWOWXHQ7vFbEsLNMm1PQ=;
        b=TM4S1Ou3euqBgUM0nudee+aAuxXhw8tVxgl4atG2gDTliuuANIv6USla+/BeTk06a/
         UeH2e8eh0QGuOsQfPY2BgznJPQMMsjOcV4Er7DsxD3ssyZ6cv2A4SY8FEGtc/rcaC7Pi
         QpGZ1Z0asxs5bvSyg4jWcBLU5n8GgU7i+HUawyahRgRqQIJ/zCAI8aIX+DASBWDb0cu+
         Tr45LTVecldTEf5VZkzjT0mw7LbZgKfWeFe+1ETgSY/typSXUnqrEDZ5WkbK17GBIssL
         NPTCPVfb98grlqMGAuBGVsz8wu6+nfuD1ZmAdJDsaE8y5wrJvpznKkqd/G98AowtL7ud
         gedQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479844; x=1799084644;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7gsr6bx95uAiVNHXbA47Rg0fWOWXHQ7vFbEsLNMm1PQ=;
        b=O/xLTjhhGfvHIQgnNLPrN5tEeKt6x109JBH3EgG+f/snODfz116DtwiN869XOEgRwi
         LMlSpe7/SZxy4FmAAMgZdoErZdFhjmnS9+MlFga3Jxy6pijtJURzSMA/v598nbsETOJu
         bW9YfADiUIYOGew9EGH1pa+3XkPuNfSxxh3D241WyPIjTFgm6/EZgiQUHs4OlvUKop6x
         SjaeW5YnjI/Zdt48YsHEqQWKBkWpq/RyV+fi+l5hc23r8uGbgkawuSvw/gFSRP0rLtIC
         gqy1yGr5SNcjBhoN5gCGj5kyWUV4hE73SsEZAoXrLiyFKMaZ2W7UniAxe7789HWuVhbV
         Jwrg==
X-Forwarded-Encrypted: i=1; AL+hErHATsSNtMK1nY3D2mTLMFG0EyKAvFmHR6Oue88FV2hsXKaTkE8o9py/onRUPx93gs0tyRMODtEi1hr8zRiBWqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+fmUGuAN2Yq91X5vkouPEdVXesTi44ETnLqisSGAKhYz3ocbp
	04we2PCpcx5Vj0Fz7gMRqC06MEPU2NZZ3+hOG8ccH57WhGmx/rKU07BQ7tGIoLQKc0s=
X-Gm-Gg: AZFdTZcNu9mwvKJmA1IuMe2rUg5NqEei3+jLYaOobN6BXWOqKb6Shvwjs8kMfBQLAhn
	y5kSjjkt9WPs7tiXV+d+DFeiGUdPk4bDUuDdUTEom7fw1pNqO0bIRKbNZNMQFDr0ZdU4FiwxG98
	HdP8Ur3Hs71vwLkwk96o9d7FhuxgbHqGfJh4wmtv0gATFk/t/C198GNYR59MlGEDKR93smgiMwL
	skc4J22I+TfSkJn0to+hF1lg8tg9JtuusbzFmDNCXdLmy61bbDSahmyo4vna3EAjsyYWRB/npTM
	2RsdY8fy4LqLOCBM1txWusIdpwMXmjrlfd5w+tc3VFErA+QC0ByH5DHKt/QjrRMU2w99DUwQydN
	hX203v5Sn5P1yDM1EJ4ghe5GAJWXVAbgDc5gFUC4TqPOSHnxORC0v5iw8gY6rDjSRAM5fBcDtk0
	xN9SerUaaagLTjez9WIsMm3tdWiD7kYyoO1FzrtS59dKgOPlgDKtXiccGQbzGna71/2i9w5aAuB
	Fi8T8r/lpdoeWJzZAqfR+UTP+12qyY7oCuR4o4VUrINrPYj7Ll+g2P8kxLIUdEuyITFgn7B1okz
	d79D2XGxN9maNxkD/Zsr5dR9mmrh1WBbLco6ySRDwiej/+Vm79UgTgVuMSMhT+WIhvrvY2aP7iW
	NELHynUOTyUHZhi9PNSXkg+NmcF7CfP+ZKqMP+UxFEXWYoM2Q7/Duz8BaRQKkpvQ2KJoq79IrjA
	==
X-Received: by 2002:a05:701a:cc19:10b0:1c5:d0d1:4e0b with SMTP id a92af1059eb24-1c9bbc5ba08mr20378779c88.14.1798479844199;
        Mon, 28 Dec 2026 09:44:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm96555423c88.11.2026.12.28.09.44.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:44:03 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Dmitry Antipov <dmantipov@yandex.ru>
Cc: Kees Cook <kees@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
 linux-block@vger.kernel.org, linux-hardening@vger.kernel.org
In-Reply-To: <20261228154823.912265-1-dmantipov@yandex.ru>
References: <20261228154823.912265-1-dmantipov@yandex.ru>
Subject: Re: [PATCH] block: ia-ranges: annotate flexible array member with
 __counted_by()
Message-Id: <179847984355.34787.15817425192975112404.b4-ty@b4>
Date: Mon, 28 Dec 2026 10:44:03 -0700
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Mon, 28 Dec 2026 18:48:23 +0300, Dmitry Antipov wrote:
> Annotate flexible array member of 'struct blk_independent_access_ranges'
> with '__counted_by()' attribute to improve array bounds checking when
> CONFIG_UBSAN_BOUNDS is enabled.

Applied to block-7.5, thanks!

[1/1] block: ia-ranges: annotate flexible array member with __counted_by()
      commit: b86f0e95a464256b19fb5616f5dd6957dad63420

Best regards,
-- 
Jens Axboe



