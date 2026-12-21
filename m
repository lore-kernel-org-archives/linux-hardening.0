Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877025;
	b=KnzRmBUPSc6dh8YlnPfwFeCX7mlb9JRDMGIfV6NDuY6DPuRlLeGX3tJU/pIFai/SDnyw
	 pzwaFUwRb7kYUr41ZewrqDfdQf8L7siA7ALTP2oZznJ8DdbOFNzmjrkJVdiQaeq9GMHYu
	 B1at2jMU697DD48/xKiFU9b0XWZEBUvjsf+qYj1TJ/dRqo1F8k3ZKG791mGbYMFJ89piG
	 pS9A0xaZaHI1JEFmGCxf8PgTwDQVr9QSKgnHucP2rjVq3RX8LlthxjrUKCMDi1ZtTuJPI
	 PPIBjLx3iCA0x95jMFIJIk4rbA38YgyMX0GCW5Z2wZY0+vfJsu1t+IM/WknbGfnL8Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2hSz4zXPgrb3+uYRb91Zg9RJgU0kpBc28eMuHaPSVtk=;
	b=BbU0yWtJoZ/7mBqLKCeY0mq2h40QhBJ+3TJQpUiz52NZj/w5smkZreAs+Ls/IaIfOCas
	 tZKvwDCpKNDcfgQm4GRM4ziVcwsdLbQls8rPcp7W2RFPBOZA+J9Oya9nXQzKlYw0FpdMx
	 MWSPQrfyJxa0yeWbFYmKVfZuVeluf2EmJr8mhWLl1K7yiN7iKp9mootB7AWdOL880ZEKZ
	 4ULrT/iG9lItZfj7hENVUxVJPBuTkGAsK2vN9FgqZup79/463UJgT/fYyJM1SagZfy0T9
	 L7gi0jERm0Drp9WNfR5YiH8pzO07CUqqTOo8tLXxhs6YjoqSU7SrrHbdSYHad5Ngq6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ex/Kiigc";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F357606EB32
	for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 18:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F357606EB32
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ex/Kiigc
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so617435e9.0
        for <linux-hardening@vger.kernel.org>; Mon, 21 Dec 2026 10:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877023; x=1798481823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2hSz4zXPgrb3+uYRb91Zg9RJgU0kpBc28eMuHaPSVtk=;
        b=Ex/KiigcrluR1CAbO0xhHnPMmQQAnsDB54ReUu83KJVBQT+K1HzF89fH4QZYVANPpo
         ORGKWsY5/l77qqyO9Z5nh014pPoCM8K4zdjwJLeVgk5IjuF8b4SQ7YbqxjSSFL9gTgdX
         ZC5gBKvoqWNOTPjpTFi6BAjPkcf5BGcuIYF+c1WPS63rHorro8ZqpHU8jMkHVEhJPpLB
         99hv8C7hqR/89wznSJIoCBHBp4COyS773Oj9zG9DVWD8ZaiaKXOPfbfAOho03qg8qXI5
         5fcPdBR7HAa40fzcsWUOFgOw7FHLWFxa3pM7kyIT3g07VNcYgID7JlowgjM5WLRluoSh
         F8Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877023; x=1798481823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2hSz4zXPgrb3+uYRb91Zg9RJgU0kpBc28eMuHaPSVtk=;
        b=VoFx/SYqhy+JlkDOnIOmP8x+VVyevCDmF0mUW0a8wAf/Ag1OXDobzi2+Ok3CkJL/vX
         9j8x9wxVDnWfrgLoB9wmRJNwMeE4Q+OYLjY6k3SzDWI2eVJf97a93PmwscrfCid7IeD2
         wLQuejJV56DMM7dRkr2by5fSkiJdRe8rikB2ZUJEWGUssdW37y2uOkT5RA3LMvgpGfSc
         KSwUPoavD25ypuVkzwKxr5yde6UUfjScoMoCbTofjueaG4IX4MShnarRFY2IBfFXva31
         CwGE6YnJUMj+BCp062Cggq+YlWe4yecxq6deiDaUn8QwAK7zn5hgHxYlJTTAA4QHbuTv
         uU+w==
X-Forwarded-Encrypted: i=1; AL+hErG4AwPK/0T17YSdf7UoW9yyW8PRv+igoBXXdaiOG8oVUsdTGm+JFmuP88MTNqgjiQO52UAd8+nHu2cqO2zrSWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHO9fMD00S/rcI7wge6vtcDx5pMfs1UpqZTocGEJJ9nAc2pc97S
	H+mVchsgWBm3TmaJL5ChZdhODq2kU4BIFmaFgjqmRODjLexKH0e3cL7o
X-Gm-Gg: AZFdTZfqO4AMJVWBUXHpOK59CDuCoxk6hxkMx/nUPGpgEHtfeK5x8T3h74vWnTVejdP
	3x4Madw/8F+hV+ztQER4IJnieYWQGvjsA6742gk31ttOFyRK6cLa2k8EqxRchRYZ4Rt8ILYruIO
	Yg9/uSRmmz8NQ16djat4vEWsapnjEfSFJVhQlztaROca0Kj9a7agfTNEZBfn7IJ9P2y+AXt+zTy
	xYWJ4Z/SVNU2en0cs3OpgMwxS94N9fv+UEzwsz2rtcz3bGV1HXpfBWULKGRrAkHxf+pNT2xHcPN
	yZ2snDt4QGqJf5rTEd3H4K8uv+xNWHuAR2kIgLVqhNJKPeWKqxdjXeAISIRlIdcV0kiCGnfRXSf
	0FO3HyEKptYpWmeiBi0SMdZrNT3qQZLNlU1pQhX71rmAzrQU2TKFPM3N53V5OIBP9D3rf6if+Qn
	ugQ11bH1UhGjpshHs9Mw2HoSUcAklpBTqpybI0UzKWMvOA7aCwgiliFoELOQqTyd5dWXv+pTK+5
	Et98NMHeIjE+uHzsPx+KYioUYRvPz/+r2bQagKnXE/b8N17KVqEwPp+jCuRo7e3eFhQEpzySIth
	N6P2BdH8CYqfx3phL5eJVcQHPsZLwKRHBB5QN8bqRlwb7veYw8vKKddRd28aL+a8hWz4w13A4R+
	Yghkr6STzfHY4BXOH8JfLioLonE/K1umi5Rok9ZAxPI5yGz4gPt84MOCuZEtpSIjyWiBvqOCDYf
	ykUgZde8M/tG8J2ivaXaM7HNPP8QzG7VhBnF/MeediudGJR785Z6/qloxbkI42YbH/IF3MK69R0
	A==
X-Received: by 2002:a05:600c:83c8:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdb28a92d4mr136806955e9.11.1797877022636;
        Mon, 21 Dec 2026 10:17:02 -0800 (PST)
Received: from wael-Vivobook-ASUSLaptop-M1502IA-M1502IA.. ([2c0f:f3a0:124:8b99:8be:3e39:3fff:83d2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm221762075e9.5.2026.12.21.10.17.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:17:02 -0800 (PST)
From: Wael Hechmi <waelhechmi100@gmail.com>
To: parthiban.veerasooran@microchip.com,
	christian.gromm@microchip.com
Cc: linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Wael Hechmi <waelhechmi100@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] most: configfs: reject link names that do not fit in mdev_link->name
Date: Mon, 21 Dec 2026 19:16:53 +0100
Message-Id: <20261221181653.12103-1-waelhechmi100@gmail.com>
X-Mailer: git-send-email 2.34.1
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

most_common_make_item() and most_snd_grp_make_item() copy the configfs
item name into the fixed 80-byte mdev_link->name buffer with strcpy().
The name comes straight from mkdir(2) and may be up to NAME_MAX (255)
characters long, and its length is never checked. Any name of 80
characters or more therefore overflows the buffer and corrupts the
following fields of struct mdev_link (device, channel, comp, ...).

With CONFIG_FORTIFY_SOURCE=y the overflow is caught at runtime and the
mkdir() call ends in a kernel BUG:

  # mkdir /sys/kernel/config/most_cdev/$(printf 'c%.0s' $(seq 80))
  strcpy: detected buffer overflow: 81 byte write of buffer size 80
  kernel BUG at lib/string_helpers.c:1044!
  Oops: invalid opcode: 0000 [#1]
  Call Trace:
   __fortify_panic+0xd/0xf
   most_common_make_item+0xe1/0xfc
   configfs_mkdir+0x126/0x264
   vfs_mkdir+0x73/0xb3
   filename_mkdirat+0x76/0xb2
   __x64_sys_mkdir+0x26/0x36
   do_syscall_64+0x6d/0x1ab

Reject names that do not fit with -ENAMETOOLONG before allocating
anything, and use strscpy() for the copy so the destination stays
bounded.

The other strcpy() calls in this file copy either short string literals
or input that has already been validated against a fixed list of
values, so they are left unchanged.

This bug was found and the fix was written with the help of an AI
coding assistant (Claude, by Anthropic), while reviewing the remaining
strcpy() users listed in KSPP issue #88. The assistant reproduced the
overflow under QEMU on x86_64 with a minimal kernel
(CONFIG_MOST_CDEV=y, CONFIG_FORTIFY_SOURCE=y) before and after the
change. I reviewed the change and re-ran the same reproducer myself:
without the patch, mkdir with an 80-character name triggers the BUG
above; with it, mkdir fails cleanly with -ENAMETOOLONG and shorter
names still work. The most_snd_grp_make_item() path is only
compile-tested.

Fixes: 2bfde348879a ("staging: most: add new file configfs.c")
Cc: stable@vger.kernel.org
Signed-off-by: Wael Hechmi <waelhechmi100@gmail.com>
---
 drivers/most/configfs.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/most/configfs.c b/drivers/most/configfs.c
index 8f5158d95..45012f285 100644
--- a/drivers/most/configfs.c
+++ b/drivers/most/configfs.c
@@ -426,6 +426,9 @@ static struct config_item *most_common_make_item(struct config_group *group,
 	struct mdev_link *mdev_link;
 	struct most_common *mc = to_most_common(group->cg_subsys);
 
+	if (strlen(name) >= MAX_STRING_SIZE)
+		return ERR_PTR(-ENAMETOOLONG);
+
 	mdev_link = kzalloc_obj(*mdev_link);
 	if (!mdev_link)
 		return ERR_PTR(-ENOMEM);
@@ -443,7 +446,7 @@ static struct config_item *most_common_make_item(struct config_group *group,
 		strcpy(mdev_link->comp, "net");
 	else if (!strcmp(group->cg_item.ci_namebuf, "most_video"))
 		strcpy(mdev_link->comp, "video");
-	strcpy(mdev_link->name, name);
+	strscpy(mdev_link->name, name);
 	return &mdev_link->item;
 }
 
@@ -526,13 +529,16 @@ static struct config_item *most_snd_grp_make_item(struct config_group *group,
 {
 	struct mdev_link *mdev_link;
 
+	if (strlen(name) >= MAX_STRING_SIZE)
+		return ERR_PTR(-ENAMETOOLONG);
+
 	mdev_link = kzalloc_obj(*mdev_link);
 	if (!mdev_link)
 		return ERR_PTR(-ENOMEM);
 
 	config_item_init_type_name(&mdev_link->item, name, &mdev_link_type);
 	mdev_link->create_link = false;
-	strcpy(mdev_link->name, name);
+	strscpy(mdev_link->name, name);
 	strcpy(mdev_link->comp, "sound");
 	return &mdev_link->item;
 }
-- 
2.34.1

