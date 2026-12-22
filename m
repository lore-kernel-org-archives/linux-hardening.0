Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907879;
	b=d+pefQG8SdYh/WeIWnrWdDbrmWKorVk3EoOMpb30VXwzOARTIE2JQ6LTGPr1iquQOZqF
	 LtHC1pu6wBe75WqCV+1ctbBRSFJorNSHArpwzkHskQlaLk7D9y/1LIOLu3HcbfLrz7XJJ
	 5++UxfroKQX5DMY+milW1aHqa5weRDoUyqKv7xnOXt5oqHzRUEiDz3qzs7pI9FLeSenrb
	 aupfHLAzR47SVZrdc46uQvy0etw9QpE1X3tUCi4s0+Kl5uW/1nuhYyplPmarcwvWc0btj
	 zO7dTAGz0TNCHlLNM08/3ToEYaZXna8u/KjUoRCcklqx0t8skwj0VFQTxilVTZ8t3cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lcaUg6Skf+RPnkSF37SPDsSPHjPH39HxjAuXM053nUc=;
	b=urei1+H2qo2uV0FFdU+XE/j6NzzGPauxmeLimgvUByQbgVXfzlsAut3RPC1XfEuhNYhv
	 htIR4mUpkHa6NX5DWvo4Z/5ttP6pjXIYBbKLs5RTMbm+UU72Q7A5CywBrYY4yC7Sz3NKj
	 zvKcr8XDbvCA5Xu9rwmfi0GxhWQeyaOJu1Vnda+kN3TAyYWEOnOy0iGcUo7C1JwQI2XJA
	 +NOhKEpDR3MKzzQnu0RDxaoceBknqElvV5gQyE+fnvns9pVj49zUu+nZHHN1rPWrjFsJV
	 6fMYCoJO0UIn1IxoNj3cJHaJPkZu1TOuUWGYI1Ih8zt5875yMEHtrncIj4eQ/O7uxIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfQ4pIlH;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08124606A31A
	for <linux-hardening@vger.kernel.org>; Tue, 22 Dec 2026 02:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08124606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfQ4pIlH
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so111121a91.0
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907878; x=1798512678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lcaUg6Skf+RPnkSF37SPDsSPHjPH39HxjAuXM053nUc=;
        b=TfQ4pIlHkd6xYIfmUt93m0Q1OAM0PpzqzF0sT7MUUEo99CRymXDjamNzr45FBHu/lW
         Rh7iWJT5n9WCaQ/nJYIra5LvgBvUlHBSAQsYd4LIc0xVgul79LG32xhaOaOV5cJL1IzZ
         W4txEWKboOTzW7saNx5pof+GBh+bu2mFs96ZK9l5E9i5BVvm9Zn7oClvbjfa4TmBrL/7
         B8zQMj/SzBGJ3eeR7+iAKzoHKdpGsXGSQHGKRG6qSAoN/OY3yS7VRQusJbaNnNJqKtfD
         0/LWr90xvUK+9+OgnuOaoZofp9Rn2ASfGmYtjus1nFjBzwAjRt0DcM1KjYR990RmbYPH
         Azrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907878; x=1798512678;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lcaUg6Skf+RPnkSF37SPDsSPHjPH39HxjAuXM053nUc=;
        b=a0XG653BII3MTGpaYKLxUQL48VgDBa2Ucnba33xuoA15TqrwWqUvz+SK5nEIlegdR2
         w3NGOLWkruJ0zeBxaPH9bdENRWQHaLVdI5VEDmONRHN/uwm36r/1RVFKir8tcz/sltcH
         YJJr+n2O4/Wy5H3X+51w1luvg4Vhi5uFAPr22K6MvLDbGG1FVcdej1qykH92BqV5tXuN
         sCqVlcCWP0FExIksHajnGvsyhDiCebOQAY7Ypg0Bni0VxeBJy6UG57I3qtV/qOrmjerW
         blp8g0ijD5/O43mzJO1OzP1wI2dBkTJGYn025urRh6Iy8xTp0gWjY5DNBAGVNBg01+nb
         OC9w==
X-Forwarded-Encrypted: i=1; AL+hErEX52NKN0FP9tnpFLboU8usN+o3UU5uifCs24XeNu9YUFkQlFW8uIggtFTFBGnaFLl2WYuyJG8Fh06SCvQke4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw1+yZYmXEIxOtumx68OsW4V6Cz7aGEjvzATfQPv+iw0bM4rK4
	eN9ZiswWoHLo540hv81GH3C2rMZ5/RlVqW+P9DrXBjQ/B3a/UIC7BfCv
X-Gm-Gg: AZFdTZdixleFkEOCTGiic+LnKVMtKFzGcgQJnEbpzmBqZDjff2/B2HJ0BVB9YY2xcTx
	7am+Olh+egF0rtghKU2wkX3sqZlcSDFLqdmb8jNLNTsezmwTNbQBTLs8JkLVd/uvu/hhNve1mWm
	VQY0R+Lup7z7vG9gQeAu6o4y4T7oLFkYo5+aW8hjmRNic3WpEbW7SNmUJKBDt5w+DY+72bgg6LY
	7AzR4xuWmLYQn52DPCPY0HbxEVmy/ucSbpaRGDpTayErx9FxOto81o/sqU6Kstr8sVyejMAjSfZ
	tYFesbufmvW/XpILxDpB5+C2OirA3Zp+um6yaQ87b3JdFRieRdTVNbGczVz3PclWvZwWrisnA23
	AAPY9PfjKh99U56YgHXBenftdWMhIs4rBk7nL3PIrcXBCnqdQLKReqQKVt/Y0m1Vu9Xwx8KIiVp
	gIBJQRTJxsDzYUaxRJMRSfQpHG1/FsEkq000YQE6aP6pR8KPGuguGHp9cZ3jOthJDV6FKXyoO1t
	sKvdnhAMaBmJ19zMc8utlqlUrX8efVRjifkcHt9PTjXJMAs/+VZM6b8dM0vRAML8vzejqmr1+0P
	fVlwmEW0mAr0QhAhZbLAU4nckWQRpxUYT0jJ7MTCGOEYH4EG5BGYlNLtEZBXHNQXkoD93epy1zN
	bFzH1RBQ=
X-Received: by 2002:a17:90b:3b46:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3bbbb7e3741mr619375a91.46.1797907878165;
        Mon, 21 Dec 2026 18:51:18 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:17 -0800 (PST)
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
Subject: [PATCH v6 02/15] mm/swap: clean up hibernation error handling
Date: Tue, 22 Dec 2026 10:50:42 +0800
Message-ID: <20261222102026.16f384397572-3-lianux.mm@gmail.com>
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

Restructure the error paths in pin_hibernation_swap_type() using a
goto unlock pattern to avoid repeated spin_unlock() calls and simplify
the return flow. Also simplify unpin_hibernation_swap_type() by
making the si NULL check inline, and clean up find_first_swap() to
avoid an early return inside the loop.

No functional change.

Signed-off-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 mm/swapfile.c | 39 +++++++++++++++++----------------------
 1 file changed, 17 insertions(+), 22 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 6139f90d481f..940ec5e4ef9a 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2332,21 +2332,18 @@ static int __find_hibernation_swap_type(dev_t device, sector_t offset)
  */
 int pin_hibernation_swap_type(dev_t device, sector_t offset)
 {
-	int type;
+	int ret;
 	struct swap_info_struct *si;
 
 	spin_lock(&swap_lock);
+	ret = __find_hibernation_swap_type(device, offset);
+	if (ret < 0)
+		goto unlock;
 
-	type = __find_hibernation_swap_type(device, offset);
-	if (type < 0) {
-		spin_unlock(&swap_lock);
-		return type;
-	}
-
-	si = swap_type_to_info(type);
+	si = swap_type_to_info(ret);
 	if (WARN_ON_ONCE(!si)) {
-		spin_unlock(&swap_lock);
-		return -ENODEV;
+		ret = -ENODEV;
+		goto unlock;
 	}
 
 	/*
@@ -2355,14 +2352,15 @@ int pin_hibernation_swap_type(dev_t device, sector_t offset)
 	 * the same session.
 	 */
 	if (WARN_ON_ONCE(si->flags & SWP_HIBERNATION)) {
-		spin_unlock(&swap_lock);
-		return -EBUSY;
+		ret = -EBUSY;
+		goto unlock;
 	}
 
 	si->flags |= SWP_HIBERNATION;
 
+unlock:
 	spin_unlock(&swap_lock);
-	return type;
+	return ret;
 }
 
 /**
@@ -2442,11 +2440,8 @@ void unpin_hibernation_swap_type(int type)
 
 	spin_lock(&swap_lock);
 	si = swap_type_to_info(type);
-	if (!si) {
-		spin_unlock(&swap_lock);
-		return;
-	}
-	si->flags &= ~SWP_HIBERNATION;
+	if (si)
+		si->flags &= ~SWP_HIBERNATION;
 	spin_unlock(&swap_lock);
 }
 
@@ -2481,7 +2476,7 @@ int find_hibernation_swap_type(dev_t device, sector_t offset)
 
 int find_first_swap(dev_t *device)
 {
-	int type;
+	int type, ret = -ENODEV;
 
 	spin_lock(&swap_lock);
 	for (type = 0; type < nr_swapfiles; type++) {
@@ -2490,11 +2485,11 @@ int find_first_swap(dev_t *device)
 		if (!(sis->flags & SWP_WRITEOK))
 			continue;
 		*device = sis->bdev->bd_dev;
-		spin_unlock(&swap_lock);
-		return type;
+		ret = type;
+		break;
 	}
 	spin_unlock(&swap_lock);
-	return -ENODEV;
+	return ret;
 }
 
 /*

