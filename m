Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721192;
	b=JfuLALf6gusBWZ7u0RgiWODPRm2FQ6IMihsWLb02wV3w8MzOA218rrTQrAUavvDNMcha
	 lfhvVNivwWTn4uH1sKnZ5ijVni/FhsZ4E9+375cC0Y9wAytPcbDdLwyX0bOvPSbEEKNIX
	 sm5xYdl5uJfpasx/k4hPSynrA+go/MSoroVdGdBc4c3/YxXQ89y3lSnp3b4jE3ccm2ypS
	 Xjj/d5pej+2/R2P3RrWKU7A3XPvSgedXT5dCzZMp70j0QsyPoISOLYUleileZkuKKe/2m
	 dyYEnRy2U/vWVoPtSteBNaFGFcAWtJwwEhBhbk8o3qsKop6HaR6GoQkFU8eoq+sI+ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4onybvXs4hJFcTXGoGKR7SdbazLcQwQ/M4gg3cmETLM=;
	b=XjF+zgKPC87zI28Xm+BiOaOVsMjvmNYfrXPbnoPzOICgmieml3tyqnRZJSTXDb2rbcH0
	 Cr3shBlPXEmP1Cd4p1+aUtEuNRV2JP5fAH3wKjdVaORChCM8HhRuKCb7DTVtIBlnMZssP
	 TXTp0OkGLpioDGI5RyB6abRBx59U0e5Tw2oQeVt3wPvwv6zMcC1AOiqpzgbPVVwCjYcAP
	 njmb99W5cECeattpisW9vkn1kthJUaFZLa/FBCkmZFTEzT7zHKfRiObQXRv5FDHJJ5rDg
	 J0GadAplgoHlTyUfFFX8Y+TV2LLQaNdZIQDLlTRGunkJ/3vYXKuVKvQHsoRZfIH0EXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1D8gUWB;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE56F606A6A7
	for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 12:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE56F606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1D8gUWB
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5a81651150so306605066b.1
        for <linux-hardening@vger.kernel.org>; Thu, 31 Dec 2026 04:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721190; x=1799325990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4onybvXs4hJFcTXGoGKR7SdbazLcQwQ/M4gg3cmETLM=;
        b=j1D8gUWB1lmwG4RAfIPf7Bz5xFjhob1cUt8mpTiK1MA6w5PN7vvkm0dBcfikaTVICk
         AxtVRQMsm4pknNfWdAdWxZJA9XKP3Xhn788xSPFCKxKKe3NcEVCGmagsZZnJtHYG3Vkk
         AjCB1JJgrQTDyD893ARRAr7DozGyrJ2VeDTZqeAyveOd5n+OPa4x1Vs+KYyhT2jDsiGK
         odOCLdC+boWtMFIwDP1i9ISLqcndasH20zTOW/AfmA60XG+8EZgrm3sLXdNC/YOY6g6g
         0QQzxKdyQ7xQDXSzr/EypWBXfETZtamen8niODbMIeUvK5Ij9OoSFRjxgzMIDkl1Fl55
         nrjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721190; x=1799325990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4onybvXs4hJFcTXGoGKR7SdbazLcQwQ/M4gg3cmETLM=;
        b=R0FH7rb1gz4tSXTHjLB62qAdnu3RgEjMIYtcnKx0X8kJGECw/mUxze/d/uE3O7hhQf
         hnfV0g9op5j9P6g9C1sQjmnuJv7RmVxFL4Llo0ygPLkYVF6EV43Xpbcg/vaUalOfT6Xh
         ZbDGWtdWDESrsEyLWuxlJE46WEsCdTAcAQScNzJR+1GpHjB5aqeYnuWs7omt6681GO7r
         mIlQxhIuTNurNaFbpOUs42AqIEbyJFZWPoTYO8eR8vMjz9d+L7o+SOnEf0GX1VWFNOKC
         LFxPfFDEd7kJdWT7SuURn3JWIcCVhedNZ0W2fegUExeAZNl0BZsP6wAYI0afP0/zrJIe
         pgMA==
X-Forwarded-Encrypted: i=1; AL+hErH8DXbrNv6BC4YvGl4nIW1pbTe3Umkq040wIbb97MXShXgjN2a5AB3cE+G90n8IXnt8TaBW8y2IdhmaIkxtsOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZtTs/i3RaCBwN95Qw8umvcOPj0HNugzypxDuI4dx2whlvPlBh
	Tm8gpqqIRu82n80Udv2/Q7ggM9+r1t+7Sr+MG1y46nGaAdQdgXLZjWwm
X-Gm-Gg: AZFdTZffPm2H4SKgsN6zpxRv2oi8syY81zqC5rerFqfB4Zi7kr1M1HEIB/1SuJsZXm6
	bBnjHykQe3iboG+fOw9F8i/Ny8XifLxzB6zeWm8lEYC5na591D4YruTyBgRp6VCS4pubhgQmxLX
	8nL+XSeg59+3PrZEwx0hd6Js/oCaKlu4pC3CRCHD5F4eSGlNQ/OQw7EDXjuLtCYV6eAyvJUHgHd
	FR9rtboF2saF8xhnWUrgmfLX180+jSSiezQPrwBkY1fTvq9/PwF89r7Og0JVxIElS1zhvneFEqB
	7fixI7k86B/b2vSJ8JY3zBy48MKSLlBqtsg0tRF2zACs1C8OsDhIbq9IlsE7MdzSv9PJwglI6bO
	5aWVmzbOddfRHY6KSmvjxeJySVwrvNJ+I5dZf6OUbtIfDjsZIVsvUitd4F9EmHbqj85D6cOZq83
	QmYMYgxk76WZTcSrXY6Kzj7zOgTVGHwfxhl7D5oGXzqyGcI8sbmvEdCeIAYlZueX7EnxZ8B6j5Q
	bLuaY4TjgCqPB1RvpT+tFSOyPzjuyJqsNg960QryB4Is1B47JUhFhEnzyyqKuxRmaLv605QAUay
	RY2sR0PyYz+aYplsdYAzntA9wEukilxyaIwqSPVEDYhi0eUvASOgF4oai6F8AEef/B4cXbIPwIv
	DRhkfY9WbMwBywBjM
X-Received: by 2002:a17:906:a49d:b0:c27:420b:7c79 with SMTP id a640c23a62f3a-c59ea957a55mr1676531266b.48.1798721189980;
        Thu, 31 Dec 2026 04:46:29 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:29 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 7/8] alpha: clear the trailing bytes in __clear_user()
Date: Thu, 31 Dec 2026 13:45:29 +0100
Message-ID: <20261231124614.1639465-8-linmag7@gmail.com>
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

The non-EV6 version of __clear_user() clears $0 before using it
as the byte count for mskqh. With a count of zero, mskqh leaves
the loaded quadword unchanged. Even a one-byte read from /dev/zero
into an aligned buffer can report success without clearing the byte.
inotify terminates names with clear_user(), so a reader whose buffer
is only 4-byte aligned can get a name without its NUL. GENERIC
kernels use this version on every CPU.

Move the clr past the final store. This gives mskqh the remaining
byte count and preserves it for the exception handler if the store
faults. The separate EV6 implementation is unaffected.

An AlphaServer 4000 (EV56) reproduced the failure with /dev/zero.
A user-space test of the assembly found 63,448 mismatches in 72,768
calls before the change and none afterwards.

OpenAI Codex found the problem and assisted with testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/clear_user.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/alpha/lib/clear_user.S b/arch/alpha/lib/clear_user.S
index 848eb60a0010..c0edd86de244 100644
--- a/arch/alpha/lib/clear_user.S
+++ b/arch/alpha/lib/clear_user.S
@@ -60,10 +60,10 @@ $tail:
 	ret	$31, ($26), 1	# .. e1 :
 
 1:	EX( ldq_u $5, 0($16) )	# e0    :
-	clr	$0		# .. e1 :
 	nop			# e1    :
 	mskqh	$5, $0, $5	# e0    :
 	EX( stq_u $5, 0($16) )	# e0    :
+	clr	$0		# .. e1 :
 	ret	$31, ($26), 1	# .. e1 :
 
 __clear_user:
