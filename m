Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798358876;
	b=wYA0zPUtqDt5ZLjEwp/vNT0M5SG+DgD10CdjN1bkClwgXGLUoecwdLJTFoasjqDNNHsA
	 EPGVWnOu5af4isp1KsK26Z56mevBT84HL+ck/yeRCRW3QiCFBuIfFhhaVYjYLzBuqm8Zt
	 5Hh4veVIocWWPLUsjQv8zvgR8/LLO7O8zpA/mHaPzYi7GitubImYkvhTNexuGxQvMo6Z2
	 aGV0iLqFTLmtffBywW8VqJ/k89Fkiu0vsqfPmea06QL/3mAsQeAN5pPwfSPzzSLs4dKKj
	 OOcdibTcD/+XQoN5cwHQZGv1WHM5lc/FmV7PTvmEYKj1UWyDIVJZ15czJVuor8Q7Zew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798358876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+bTyy9c+8BzW6Po0+qWll/CDwY2RoknoYQDa+Pqox6Q=;
	b=4Xeq3e0XEEnXTOZi0fLdfCO2k4n4vkBCuCXVi4LVxLLbJ75/96pO5LBRnvPrSEwzQ8e0
	 hlqhwhCARdjNCyYS9gHnrRzY4K5ZZgC9Fu4Wi4MxRN45D4PiXZI3CYygLBfs2oR2In27j
	 khr6Vgyc4ZOkLe7oxnz8+WiQr5efk3UNKCdL/Wjf07cld7wD31NyndJIAgltqpuKExRCE
	 0DZuMDRwMQMQToJSqe7Sm7b9dfTxi3yW15rFEMJZ8UEQwflTsSHUn79hU0Q7vcc2ZpXEk
	 BMsAXq2INJVjGJT+QNDqWvm5tbQf0iAwVbsXUI0tSLvKr1NF14ZbLSixWY7DH0u+EGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptd2WSPu;
	arc=none smtp.remote-ip=74.125.225.138
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com [74.125.225.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9030F606A31A
	for <linux-hardening@vger.kernel.org>; Sun, 27 Dec 2026 08:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9030F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptd2WSPu
Received: by mail-wm2-f10.google.com with SMTP id 5b1f17b1804b1-4bdb8f94074so10811355e9.1
        for <linux-hardening@vger.kernel.org>; Sun, 27 Dec 2026 00:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798358874; x=1798963674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+bTyy9c+8BzW6Po0+qWll/CDwY2RoknoYQDa+Pqox6Q=;
        b=ptd2WSPuIk68bQuRHAvOy7yHcTBkvQTnx00AGMKqJi/PLKpgpXCrAALdHrLtk6ivnI
         BrnTptJbT/N02yyDnuWQYxiNXSN0uzslV6kja+uSqSQoWA38aWkigyHdEaZvNrVgt0Vz
         gK5xrGQvuZFhzS3G8I0ER8F6G+ETYD8+b3zilXAg3E10lCyuXIVZZ2OfCffICkiIS3l1
         P3jicf59+E5uu2IA86OBCXKSci4yXxeolF/zp031mNs3se+H+eGxIwUE8obiI7thuMW6
         9W/nUoNVnIFty20LTSnjhkziRSE0ZfF/81pPNcmgjPu9NoLpyEe33YsZEkJx07AQ+AQx
         YVsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798358874; x=1798963674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+bTyy9c+8BzW6Po0+qWll/CDwY2RoknoYQDa+Pqox6Q=;
        b=tApQ/+19+XzdQE6KCdeskghhxXFi+rJHlv8EpEcW30eYYuQ6xXOs4pJ+Adgn2S7H7l
         gyxELgTY7qY8IDmfktZcJnrAoMgoDmUjcxnepUo76U8NpeQfs85fNzZtgWH3/oS9QnkJ
         mVy0Yo0/ru/nAU8z3i3RkzwMFt5qPekLtacfxcN/ooUOOFnwKG22nqifRgDQN0ojImO+
         9ehzObWAcKnIlUVMpYnjMFeS25L31lPzOyi+S7o9TCrV1MxGQFg2zNNgJFxjMOftrNk6
         SR2hN4qNMpWQg19Q3K7PIePbi7tt1Shb/BcE3TTZdvBQVscBFGoWn3V3Ibp7iz6cwLx9
         HtAQ==
X-Forwarded-Encrypted: i=1; AL+hErGlqR2FWwxnzqv6z6sXqmEdp08BEhRRD1orvb25xp25epcdTuD6HoAADdBjFAy5cvvRbPXPJSBl3kIggb0KDZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHREZ7zGdp+rG+ZzsC+XreNKtwIubqhsFxVMHz3gtsSCuECnHnn
	qO8KKcYEXfDRf5IydUMXgU77wdtWmW/o+jAYExMxNqDxfdYYzxqK4rHs
X-Gm-Gg: AZFdTZdXPQrSgUHBQyR0U7M6CsLQr9fB5gq02h1b3g7uhS0av+sU43UnWJIP0H/jJtv
	oo5IS4HT8FYMOqt16p0b1LU61zeYYa8aSyMNBhQbI3h982LY+YuLfVKx5Gdqz5wg8For68wVXft
	YU7xemm3aujPqzUs544jQNJWbNe1xwz5H5NKx/30+OgBv/Z9famqMmSOh5hxq5x9s8jyhL9rRTy
	cIqXypDL99HjqUYoFtTl2gMn9xrYoM5ovj8O2EzcYGRfl1rJFV/kPFyV0dEs3sF3Jh50X4scyUH
	hHHM8NIt2FXsk20Xf009kfLYudeGH+zLrTMnFfGJhL55QKB6VxKb7LdeZ13XSSunr3U6aEq3zWL
	11ku1QN6pxDWB6MHKiwj6mtaB3qy55bWCWK2O+laPxTUg+IJ8MvJijh/Z1MFYBbv0Z79CYkwYrv
	Ds04wy/qzIIqgxNIUE1lw0q180JEXmVE8b4zhwyhjcRU9v9Rjhtq5aI0NtrtmV6m3Frern4e28z
	47oM4aM3qdc1S6kcvhPbKlSQds83EpmOPYDi5lmcmLHaW7yVKTzhcLHEWwmiqV9jtWqMg8Mr7l5
	qH85UTckfaaEw6Yvu45EI+/1pl/qeJkQkBAtP1nMqGuZE75hO4Bu1awOW3dynR5BZ3Mphcd4rVt
	9Jk/4YAevz2xRovH9w2soINQB
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr275543735e9.29.1798358873752;
        Sun, 27 Dec 2026 00:07:53 -0800 (PST)
Received: from DESKTOP-6M0DCTC.localdomain ([187.52.242.65])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm567147755e9.15.2026.12.27.00.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:07:52 -0800 (PST)
From: Muhammad Abdullah Maaz <krnlbash@gmail.com>
To: Scott Branden <scott.branden@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: [PATCH] misc: bcm-vk: fix false fortify panic when appending inband SGL
Date: Sun, 27 Dec 2026 13:07:18 +0500
Message-ID: <20261227080718.350-1-krnlbash@gmail.com>
X-Mailer: git-send-email 2.53.0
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

bcm_vk_write() allocates room for the message plus ib_sgl_size extra
bytes, but sets to_v_blks to the size of the message only.
bcm_vk_append_ib_sgl() then copies the scatter lists to
to_v_msg[to_v_blks], and to_v_blks is only raised after it returns.

As to_v_msg[] is __counted_by(to_v_blks), the space left at that point
is computed as zero. With CONFIG_FORTIFY_SOURCE=y and a compiler which
tracks the count for this access (seen with GCC 16.2), the check in
memcpy() fails and the kernel hits a BUG() on a valid copy. Embedding is
enabled by default, so sending a buffer with a short enough scatter
list should be enough to hit this.

Raise to_v_blks before each copy. GCC reads the count where the array is
referenced, so compute the destination after the update instead of
keeping a pointer to the old end. The final count is the same as before,
so drop the update in the caller.

The problem was found by comparing the fortify checks which GCC and
Clang emit for __counted_by arrays, with the help of an AI assistant
(Claude), which also wrote the fix and this changelog.

Build tested with GCC 16.2 and Clang 23.1.7. The function was also run
in userspace with fortified string functions: the old code aborts with
GCC, the new code gives the expected buffer and count with both. It was
not tested on hardware.

Fixes: 3c69d52e3e12 ("misc: bcm-vk: Annotate struct bcm_vk_wkent with __counted_by")
Signed-off-by: Muhammad Abdullah Maaz <krnlbash@gmail.com>
---
 drivers/misc/bcm-vk/bcm_vk_msg.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/misc/bcm-vk/bcm_vk_msg.c b/drivers/misc/bcm-vk/bcm_vk_msg.c
index 17114092a284..bbc8ebfc8907 100644
--- a/drivers/misc/bcm-vk/bcm_vk_msg.c
+++ b/drivers/misc/bcm-vk/bcm_vk_msg.c
@@ -549,7 +549,7 @@ static u32 bcm_vk_append_ib_sgl(struct bcm_vk *vk,
 	struct bcm_vk_msgq __iomem *msgq;
 	struct bcm_vk_sync_qinfo *qinfo;
 	u32 ib_sgl_size = 0;
-	u8 *buf = (u8 *)&entry->to_v_msg[entry->to_v_blks];
+	u32 msg_blks = entry->to_v_blks;
 	u32 avail;
 	u32 q_num;
 
@@ -568,9 +568,16 @@ static u32 bcm_vk_append_ib_sgl(struct bcm_vk *vk,
 		if (data[i].address &&
 		    (ib_sgl_size + data[i].size) <= vk->ib_sgl_size) {
 			item_cnt++;
-			memcpy(buf, entry->dma[i].sglist, data[i].size);
+			/*
+			 * to_v_msg[] is counted by to_v_blks, so grow the
+			 * count before referencing the appended blocks.
+			 */
+			entry->to_v_blks = msg_blks +
+				DIV_ROUND_UP(ib_sgl_size + data[i].size,
+					     VK_MSGQ_BLK_SIZE);
+			memcpy((u8 *)&entry->to_v_msg[msg_blks] + ib_sgl_size,
+			       entry->dma[i].sglist, data[i].size);
 			ib_sgl_size += data[i].size;
-			buf += data[i].size;
 		}
 	}
 
@@ -1201,7 +1208,6 @@ ssize_t bcm_vk_write(struct file *p_file,
 		/* try to embed inband sgl */
 		sgl_extra_blks = bcm_vk_append_ib_sgl(vk, entry, data,
 						      num_planes);
-		entry->to_v_blks += sgl_extra_blks;
 		entry->to_v_msg[0].size += sgl_extra_blks;
 	} else if (entry->to_v_msg[0].function_id == VK_FID_INIT &&
 		   entry->to_v_msg[0].context_id == VK_NEW_CTX) {
-- 
2.53.0

