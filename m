Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907873;
	b=1KXhZPkYB72S+rkUPo9z19j/GDvkjFzLYpzRaL6kQBpyZfr0JWMczEEg7lQwLaFg6P/4
	 irT2eh2EArAVhj96210w5aaaoCBn8Yc6zw7ymgjb54chgqixoGdYOmflWvpWYcS1fUPk+
	 GtpQceYJcdyC7q6GKG9JAWA7J6grCULHh3V5C44Op0Utdbx70DkhLhkIitGoDGeCwrTwN
	 NhZ/UQq6OqkuOZYOYkP+Nq2mV8AEKyg0WNQJslRK1v1awTU30Lm5oI3aEUpLXAxCTTAiJ
	 D6XO+tjDEoCmpjd25mKKWQrPfGirYgBDqxEE85F9hPk1XzM3P9aIkK9izekoIFp2bMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=asSCMC+oHLkKhSPH/D80tZ3G0NAOr+NAkyiikSRYFVk=;
	b=wKX//UpX8NjsWo8XUCJSYSkovNw8FMVswn0LaiO5PiI38eDB8mWSe9Wzo7ce6oFhHNWm
	 QAuilL/1FlxvjzrRmHdnpPiU1tT/XPjx2r9I2iOIIvlIKToeo8jTwaE+OdvXL0wNG5/6L
	 iSetEJjdS8Y2Zz5cUWzqhDwCPmgfjh+YX1rBglyGP3GrsbBJlVjne5+7nUGVR4BKvspBJ
	 1qSypfN5yCbBFuTxVg7mYErNIQoIwJ0sXNHFlHR0f71gNq1/45BmNibyyrZeorYE3Ulu4
	 w/nMVUkOgjq0otHkDI8mH4VEyGU2omzx1946P7Z6nc/TuO7CpXXQ+zxHMZqFf8RYahA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suqB0+hK;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB73E606A31A
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB73E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suqB0+hK
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so165974b3a.1
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907872; x=1798512672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=asSCMC+oHLkKhSPH/D80tZ3G0NAOr+NAkyiikSRYFVk=;
        b=suqB0+hK63NdbodQcay4Vz0wv1bVbXyRXTY/qTioHsEFPHx1N7Wj3suxzeGka5Bsmj
         6At78HLqs2hG1Arm0ZF7wcnFynozVsZBc5vvgbE781XcCacKUco72pqpsNFycGK3spbu
         SNR4zas6S7vIef9+lF63JjQ+Dws7mBYDB0ynSC6eQagmawZM3ZlVdFfBSTEqevGOZK4H
         TrSArxK3/ed9BQXxRz9vDfHBCbWJtN9eMPL4VDFywD4YzmYx4mfBLPZhqpUbXk32szHY
         +MLZGMRznRsuONy3NdYN1sCxbWQcDbrWQFxX5auSOVbyF27CXdtzLl8CELvIrR1TA51w
         CS+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907872; x=1798512672;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=asSCMC+oHLkKhSPH/D80tZ3G0NAOr+NAkyiikSRYFVk=;
        b=Aed9pKMj7lJ3lGPG7/POu3jgy7kJfxMPpp9jIYdcXYvAec3Z0RMe1sjhCPtKP+LLeO
         2VrDngGRWqHDhGl8MOyt9sd9vH0FLhQawC5ezaGTxs5REHZGuDgiQJXpH+tIuMDZu9/L
         Ct/tfjE5VO1R1w9yFxc0ecILVgGCbb+DbY5pavrjKMGPsRld6j/Us649dBn2i58bsZAy
         z8JDTxfaeXfwBGRBKfA7YRO8YJQOsYRWi4Bfio1/YPvhY35RkH5EKKXPi2dESw3Wh0yf
         mM91PhoxXK9qF1COE9avJjuWI0/ROhvvm699atQtYBWDq4hTHChfSwi/JHS1iMckTkxK
         lnsg==
X-Forwarded-Encrypted: i=1; AL+hErEGa6JiGbFH2zlDI9rvFIiSFXVoEnWl6YrPqlLCX4fQnK3uZIWvWh/yMLmc0PGky3pkr4w+LnOcIXMMGzAjfmI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpWxlbpvrefDURR6MaUGFxuNQlCba7DGP60b3ujqQAZKXN0FQM
	QOvFdTupKeoZom5XWSA1Ou9TRmhnAcrsPYfmqv3J2olosBM5inLMzMcA
X-Gm-Gg: AZFdTZfApM329Gxhm3vBrlpn+hg5FvQT6ajHLn/Dy/1IguHhZRHjANVsOHxxSHSnZYo
	85Z/79Zw2m2JM0274SB+RL6zfPjEnw6tzAYH5SC1YCLay2upfueDcG3MTYFxdeiP/dke5iTtFA0
	gFiEB9agfT7RxTqvl0TQP0VkFyWXFiUkUBkSveLa2rpXNmoWic7cevg4GYpc4/xfy5U2nTZ120i
	pdV3gwmrvRFYA8pI20G3R/6iVB1iVReO0+5D7PL0SpOzt0KV5Nycrr2IoIoG/0vt2xxliwZcbYa
	y3BlWvzbGLK+kakMD6kQvHq5X81g/2D+lIEv+8JtJeBaE/d6ZypnBTFiYspgKHIGWOANoFb7h8G
	/7aGRI2ffs3Fj0hQy3sYfOaJaudeM77M9Z9+IC/WJG99piY8WogGe+AJycP2+2aTBEMhvZhY/e6
	TmZy5lfYQAgTa8K5ZRii7ELFeQTymZPuE35T1uKqgVoLL0JyMHpKq4zAtGNuIqqetfu7L0ktlJ4
	V0XvYnhnQChmEdJ1ZgdCpPzWW1RY2yqS6RLZK3y8avbZW9Eb3sJb29Eg5mNvx4peAG9yE9qjm+e
	g0F5RnmieTBPftDbwei3oSq+moUUUPApuVZif7xnyl6ZWygwDKn3uQ7mHElqKo6TPeOO2w8qCaX
	KI5oorZk=
X-Received: by 2002:aa7:8886:0:b0:8f2:3438:5b3d with SMTP id d2e1a72fcca58-8f274dc5ef0mr601742b3a.43.1797907872052;
        Mon, 21 Dec 2026 18:51:12 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:11 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 01/15] mm/swap: remove unused parameter for reading swap header
Date: Tue, 22 Dec 2026 10:50:41 +0800
Message-ID: <20261222102026.16f384397572-2-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

The swap_info_struct argument to read_swap_header() is unused. Remove it
and update the swapon() call site.

No functional change.

Signed-off-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 mm/swapfile.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 3c79ff7f53ff..6139f90d481f 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -3631,9 +3631,8 @@ __weak unsigned long arch_max_swapfile_size(void)
 	return generic_max_swapfile_size();
 }
 
-static unsigned long read_swap_header(struct swap_info_struct *si,
-					union swap_header *swap_header,
-					struct inode *inode)
+static unsigned long read_swap_header(union swap_header *swap_header,
+				      struct inode *inode)
 {
 	int i;
 	unsigned long maxpages;
@@ -3864,7 +3863,7 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	}
 	swap_header = kmap_local_folio(folio, 0);
 
-	maxpages = read_swap_header(si, swap_header, inode);
+	maxpages = read_swap_header(swap_header, inode);
 	if (unlikely(!maxpages)) {
 		error = -EINVAL;
 		goto bad_swap_unlock_inode;

