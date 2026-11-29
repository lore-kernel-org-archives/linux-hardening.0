Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952250;
	b=pM6i06eiao4PZjcIYER/ygeyp+CYgk9P+xTnmxtWcfHlBgL3Vm31xKQglyxYr33VVdla
	 vfeyqCKyQyKDAy2lVFCc+gpy6ukVURcX8ru/WH2AtuNDxH/MioZYVM6zQaS1rHmedCLIA
	 v+XlCLTrLjvwYqIhz0/9kfKsukuxp/lm+KWOS2x64LGPRz4bLnG3trnel9PDo8y1ZjHPC
	 n2M4JMgjygpJBBNSpbne67RTuEy0pns3l/cWXXHTMoxSxGecIB7xOCYvJT/4Ahv4Upa59
	 kskKs9c4tzGg+6Ah3UxZeZsSkTW6voSqB2H+5C6Vh0UVxRaMJjVUwdFTIW/yrtgmK8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=SXSL2hf6t+jtugQENq7Sm6QJp9Qefyf9tRfC//+OcWs=;
	b=X+Jms1ajZCoXvu4UUYhk7AokJCqveh6jYCtgH+IY6ecOq4x+fIz6kydleRpCQ/X76Pne
	 ITif7ntoR8cmnp/PvtGUT2YztAgHauPDvkjnnLuHsaI4fPjbAFg6vss+qfCEThq47YjpZ
	 C90kkra+xAiDUmtvXMombC0lWsFhnL1kBaLhzhX5lCNv8rNpw9LIvvkqFiq6FT24fn+dn
	 42ra9eZSuO197VFIrACJYzweu/G+J4gVV20UE3gigkELDWXMGMHLW+Qk38EtkrH9/2Ldh
	 N4h9AhF4uMijd9/WlezDddekIlypLgf0mTl6oizk6QKxe138U1n/KeiFo7YU8+PdQLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YJpBaI1l;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CB460A263D
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 11:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96CB460A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YJpBaI1l
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso90861625e9.3
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 03:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952238; x=1796557038; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SXSL2hf6t+jtugQENq7Sm6QJp9Qefyf9tRfC//+OcWs=;
        b=YJpBaI1lwH2BjCQamM45gaT1Pk3UH9Zaomx0D/E6oKuGYIVMXHdW/bhjx3C6YiszRg
         BFD5tGeTgP2+z1DXSwgTVW+Ia4iQIbxY4EKqP3OLgnyWcu0ZiFpZB/IjL+Tz324DCut2
         6xN/h0AfjM2r9FC8y+SA2eNG7JIJ84Q9VUP+afakE8bRFXnSrmkoO9FF4WspL8YLZSM1
         97tJmSDBgNd9XENwSVJXbKMq2fAnTbVvdL+wgPOakGdlikQZU5SiWngPr4sl5dzAeosI
         WbAo5MXQWQomVvKiB1ftrN4Fz5kmRMlma5bhRVFBdt4AbXY9zVwDm1ogGyOPF3UOY1Aj
         0VdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952238; x=1796557038;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SXSL2hf6t+jtugQENq7Sm6QJp9Qefyf9tRfC//+OcWs=;
        b=i4gp8bem0NafHJuPsuzDj9UZeiuWn7Dw46X8eEjNUhVKRyaRZv2mCHs81v+lRuq2x1
         b4QhEez48s7QN+uryNL0lONa3SU+4fu5T/4hJJ/Aw/3Mr8nbKX4jS/xfpueuaLgODrh0
         e8ncN8aVJyrZaohctMKgwk1cY4+GYQ4Cn8UpXZPELtv/Mr+tJ2zpq3ODgkuguyEYoYXd
         f/ta3/v+Cq1lXlWpWoHZfgzeolCq2Ysh306NlbQFfWC8SUfUrrjXiqhFAMwLDP/xP73N
         9RI+NrM4sfP6lCxWNTlk5vzsvdbO1GUjnqCtPIFp0kUSY9rZ0ta7P06I9aZ4saWZinob
         rEyQ==
X-Forwarded-Encrypted: i=1; AL+hErEZKsT558fegXNBzyVJU18Cf1BpHAbqJG/D2BM6msmw1UQrRMq3hpR0Tx6gQtz5i67Z+qch4BqVQ/rDMth1N1Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wNQNBhS3sB6pBMHxB5/nNEir6msY9QDQLf/dboD/dP8kOjTij
	3kMfjyNtWa9foUK9odvixqrt4MCkgoqatplaJpfQWcaemEQqj+xckCUZ1W4qcECEWYc=
X-Gm-Gg: AZFdTZcFKWZRtDTHkJpGum1oN75yCXwxEGLmWWrelfI6/FUuNdCD9VrR2L0UjE2Vz5H
	a84hyV4yU2FGduIYp+Tiss5WBjELCDLvQSUma1dYvp7QEtFByrXY8b7j09+SbqbxtKlW0RmOqn+
	jyzmIpAvIJ5XIGNIk69+gM0YZLxu61joSKGQJLZgt749iWkWrQAbUhrQZEJmz8A+GhXpx8Pp23m
	UMdMn88VcRgNV/b9KmmvPeBnAYm+yNO2Osn4Xwv467S+EAlBxyt5i1hN5e186UbrrcFf+XwgF+m
	r7gSkCnusqcKq6+OvFOKzq9IlQI3+HNaXA9fzVaw7CYiLZd1wKecyxJGjftf7PwiAE59EpKqj4v
	OLJ6af9sE3irb8j/cu6U4mr6sJtyRJt5tKv3zBuRNJtskec4V8+FcZn8B155ZsGQfuywC1SMmrP
	bnNJdIrBIxKhZaAd9lNsqKheeGV5hEsn4MajAJeuvx8wvjNNR0/XP1mRJl1MCGSjzkUl9P5caKM
	NSPvtNd+kpZBsZXVA9nMF0HeLdKfv6bTvifwoLuvviyFBDPM5Q/9LIh0A5kVvuplpPLdYiNeiDP
	sRMaz2g5M7PVqNvhQdBpYGRuwAjQ4J9B+k4N88FW2V39m599xfzE2l4rkupEUQbWPHDOXH/lT0h
	BFo886hLWeEevScWuzW4rV+hubSu7H/ddFfyYChqExbrt/0kFBA==
X-Received: by 2002:a05:600c:1d09:b0:4bb:6fd3:5ac0 with SMTP id 5b1f17b1804b1-4bb88816c7emr659665655e9.28.1795952237870;
        Sun, 29 Nov 2026 03:37:17 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:17 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:40 +0100
Subject: [PATCH v4 07/14] accel/thames: Add support for submitting DMA
 operations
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
Message-Id: <20261129-thames-v4-7-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

The C7x has a DMA engine (DRU, Data Routing Unit) that can be used to
asynchronously copy data around, while compute happens.

The DRU does not go through the MMU, so its records hold physical
addresses. To preserve isolation among clients, a record names the
Context's own DSP addresses; the kernel bounds each side of the
transfer, checks it against the Context's mappings, translates the two
addresses to physical once and keeps the translated records in memory no
Context reaches. A type 8 record walks both sides with the source's four
counts, so the destination is bounded by those counts and its own
strides, and a record whose reserved words are not zero is refused. The
next commit's job creation IOCTL is where the records enter.

The kernel driver also verifies that a malicious or defective client
cannot read or write memory other than its own.

A Job's translated records form a table in a pool inside the IPC memory,
where no Context reaches them, carved by a bitmap in 128-byte lines. A
Job carries up to 512 transfers, and no group may hold more transfers on
one channel than the DRU's queue depth, which the firmware reports. An
L2 side is kept as an offset into its aperture and rebased for the core
that runs the Job when the table is written, since the DRU walks
physical addresses and each core's L2 has its own. At attach the driver
checks that the pool holds a 512-transfer table and that the firmware's
DRU capabilities include type 8, and rewrites the tables of the Jobs it
keeps whenever it attaches to a core.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- Bound a type 8 record's destination by the source's counts and its own
  strides, and refuse a record whose reserved words are not zero.
- Size the transfer table pool's bitmap for any core at probe, and keep
  it as long as the DRM device.
- Write a new transfer table to every core under the pool's lock, before
  it is listed.
- The capability query names the accepted transfer types; the channel
  count and queue depth are keyed on the hardware ID.
- The uAPI comments state each errno.
---
 drivers/accel/thames/Makefile           |   3 +-
 drivers/accel/thames/thames_core.c      |  19 ++
 drivers/accel/thames/thames_device.h    |   9 +
 drivers/accel/thames/thames_drv.c       |  24 ++
 drivers/accel/thames/thames_transfers.c | 401 ++++++++++++++++++++++++++++++++
 drivers/accel/thames/thames_transfers.h |  52 +++++
 include/uapi/drm/thames_accel.h         |  63 +++++
 7 files changed, 570 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/thames/Makefile b/drivers/accel/thames/Makefile
index bb81fcd58927..143a829f24cf 100644
--- a/drivers/accel/thames/Makefile
+++ b/drivers/accel/thames/Makefile
@@ -5,4 +5,5 @@ obj-$(CONFIG_DRM_ACCEL_THAMES) := thames.o
 thames-y := \
 	thames_core.o \
 	thames_drv.o \
-	thames_gem.o
+	thames_gem.o \
+	thames_transfers.o
diff --git a/drivers/accel/thames/thames_core.c b/drivers/accel/thames/thames_core.c
index d1140a374bd6..63eabbfaf496 100644
--- a/drivers/accel/thames/thames_core.c
+++ b/drivers/accel/thames/thames_core.c
@@ -23,6 +23,7 @@
 #include "thames_core.h"
 #include "thames_device.h"
 #include "thames_gem.h"
+#include "thames_transfers.h"
 
 #define THAMES_RESTART_TIMEOUT_MS	5000
 
@@ -122,6 +123,22 @@ static int thames_core_read_caps(struct thames_core *core, struct thames_handsha
 		return -EINVAL;
 	}
 
+	if (THAMES_TRANSFER_TABLE_SIZE(THAMES_JOB_MAX_TRANSFERS, THAMES_JOB_MAX_TRANSFERS) >
+	    caps->transfer_table_pool_size) {
+		dev_err(core->dev,
+			"Firmware transfer table pool of 0x%x bytes is smaller than a %u-transfer table\n",
+			caps->transfer_table_pool_size, THAMES_JOB_MAX_TRANSFERS);
+		return -EINVAL;
+	}
+
+	if (caps->dru_capabilities &&
+	    (caps->dru_capabilities & THAMES_TRANSFER_TYPES) != THAMES_TRANSFER_TYPES) {
+		dev_err(core->dev,
+			"Firmware DRU capabilities 0x%llx lack the transfer types 0x%lx the driver accepts\n",
+			caps->dru_capabilities, THAMES_TRANSFER_TYPES);
+		return -EINVAL;
+	}
+
 	dru_kernel_offset = (u64)dru_kernel_channel_first * caps->dru_channel_stride;
 	dru_kernel_size = (u64)caps->dru_channel_count * caps->dru_channel_stride;
 	if (caps->dru_channel_count > THAMES_MAX_DRU_CHANNELS ||
@@ -420,6 +437,7 @@ static int thames_core_attach(struct thames_core *core)
 
 	core->ring_tail = head;
 	thames_context_rewrite_entries(core);
+	thames_transfers_rewrite(core);
 
 	core->suspended = false;
 
@@ -651,6 +669,7 @@ int thames_core_resume(struct thames_core *core)
 	core->ring_tail = head;
 
 	thames_context_rewrite_entries(core);
+	thames_transfers_rewrite(core);
 	goto restart;
 
 offline:
diff --git a/drivers/accel/thames/thames_device.h b/drivers/accel/thames/thames_device.h
index c91b6aff153d..6cb776e9499d 100644
--- a/drivers/accel/thames/thames_device.h
+++ b/drivers/accel/thames/thames_device.h
@@ -64,6 +64,15 @@ struct thames_device {
 	u32 asid_next;
 	struct mutex asid_lock;
 
+	/*
+	 * One map for every core: a transfer table sits at the same offset in
+	 * each core's pool.
+	 */
+	unsigned long *transfer_table_pool_map;
+	/* Protects the map and transfer_tables. */
+	struct mutex transfer_table_pool_lock;
+	struct list_head transfer_tables;
+
 	struct list_head contexts;
 	struct mutex contexts_lock;
 
diff --git a/drivers/accel/thames/thames_drv.c b/drivers/accel/thames/thames_drv.c
index bc6532473c21..429f70b52adb 100644
--- a/drivers/accel/thames/thames_drv.c
+++ b/drivers/accel/thames/thames_drv.c
@@ -23,6 +23,7 @@
 #include "thames_core.h"
 #include "thames_drv.h"
 #include "thames_gem.h"
+#include "thames_transfers.h"
 
 static struct platform_device *drm_dev;
 static struct thames_device *tdev;
@@ -159,6 +160,8 @@ static int thames_query_caps(struct drm_device *dev, struct drm_thames_dev_query
 	const struct thames_caps *reported = &tdev->caps;
 	struct drm_thames_caps caps = {
 		.hardware_id = reported->hardware_id,
+		.max_transfers = THAMES_JOB_MAX_TRANSFERS,
+		.transfer_types = THAMES_TRANSFER_TYPES,
 		.dsp_va_range.dsp_va = THAMES_BIND_VA_START,
 		.dsp_va_range.size = THAMES_BIND_VA_END - THAMES_BIND_VA_START,
 		.user_region.dsp_va = THAMES_USER_REGION_BASE,
@@ -275,6 +278,10 @@ static struct thames_device *thames_device_init(struct platform_device *pdev,
 	if (err)
 		return ERR_PTR(err);
 
+	err = drmm_mutex_init(&tdev->ddev, &tdev->transfer_table_pool_lock);
+	if (err)
+		return ERR_PTR(err);
+
 	err = drmm_mutex_init(&tdev->ddev, &tdev->asid_lock);
 	if (err)
 		return ERR_PTR(err);
@@ -287,6 +294,7 @@ static struct thames_device *thames_device_init(struct platform_device *pdev,
 	if (err)
 		return ERR_PTR(err);
 
+	INIT_LIST_HEAD(&tdev->transfer_tables);
 	INIT_LIST_HEAD(&tdev->contexts);
 
 	tdev->asid_next = 1;
@@ -308,6 +316,8 @@ static void thames_device_fini(struct thames_device *tdev)
 
 static int thames_platform_probe(struct platform_device *pdev)
 {
+	size_t pool_offset = offsetof(struct thames_ipc, transfer_table_pool);
+	size_t pool_size = 0;
 	struct device_node *np;
 	unsigned int core = 0;
 	int err;
@@ -346,6 +356,7 @@ static int thames_platform_probe(struct platform_device *pdev)
 		}
 
 		tdev->num_cores++;
+		pool_size = max(pool_size, tdev->cores[core].ipc_size - pool_offset);
 		thames_core_add_subdev(&tdev->cores[core]);
 		core++;
 	}
@@ -356,6 +367,19 @@ static int thames_platform_probe(struct platform_device *pdev)
 		goto err_fini_dev;
 	}
 
+	/*
+	 * A core may attach only after the probe, so the map is sized from the
+	 * largest IPC memory, which holds any pool thames_core_read_caps()
+	 * accepts.
+	 */
+	tdev->transfer_table_pool_map =
+		drmm_kcalloc(&tdev->ddev, BITS_TO_LONGS(pool_size / THAMES_ABI_LINE_SIZE),
+			     sizeof(unsigned long), GFP_KERNEL);
+	if (!tdev->transfer_table_pool_map) {
+		err = -ENOMEM;
+		goto err_fini_cores;
+	}
+
 	err = drm_dev_register(&tdev->ddev, 0);
 	if (err)
 		goto err_fini_cores;
diff --git a/drivers/accel/thames/thames_transfers.c b/drivers/accel/thames/thames_transfers.c
new file mode 100644
index 000000000000..113f0b73875c
--- /dev/null
+++ b/drivers/accel/thames/thames_transfers.c
@@ -0,0 +1,401 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright 2026 Texas Instruments Incorporated - https://www.ti.com/ */
+
+#include <linux/bitfield.h>
+#include <linux/bitmap.h>
+#include <linux/bits.h>
+#include <linux/mutex.h>
+#include <linux/slab.h>
+#include <linux/uaccess.h>
+
+#include <drm/drm_file.h>
+#include <drm/drm_gem.h>
+
+#include "thames_core.h"
+#include "thames_device.h"
+#include "thames_drv.h"
+#include "thames_gem.h"
+#include "thames_transfers.h"
+
+/* SPRUIL1D 10.4.3.3. */
+#define TR_FLAGS		0
+#define TR_ICNT01		1
+#define TR_ADDR_LO		2
+#define TR_ADDR_HI		3
+#define TR_DIM1			4
+#define TR_ICNT23		5
+#define TR_DIM2			6
+#define TR_DIM3			7
+#define TR_FMTFLAGS		8
+#define TR_DDIM1		9
+#define TR_DADDR_LO		10
+#define TR_DADDR_HI		11
+#define TR_DDIM2		12
+#define TR_DDIM3		13
+#define TR_DICNT01		14
+#define TR_DICNT23		15
+
+#define TR_FLAGS_TYPE		GENMASK(3, 0)
+#define TR_FLAGS_STATIC		BIT(4)
+#define TR_FLAGS_TRIGGER0	GENMASK(9, 8)
+#define TR_FLAGS_TRIGGER1	GENMASK(13, 12)
+#define TR_FLAGS_TRIGGER1_TYPE	GENMASK(15, 14)
+#define TR_FLAGS_CFG		GENMASK(31, 24)
+#define TR_FLAGS_SUPR_EVT	BIT(26)
+
+#define TR_TRIGGER_NONE		0
+#define TR_TRIGGER_GLOBAL0	1
+
+#define THAMES_TRANSFER_VA_LIMIT	BIT_ULL(48)
+
+/*
+ * Only global trigger 0 of the record's own channel: any other trigger lets a
+ * record wait on another channel's event; indirect addressing would fetch
+ * addresses never checked.
+ */
+static bool thames_transfer_flags_ok(u32 flags)
+{
+	if (!(THAMES_TRANSFER_TYPES & BIT(FIELD_GET(TR_FLAGS_TYPE, flags))))
+		return false;
+
+	if (flags & TR_FLAGS_STATIC)
+		return false;
+
+	if (FIELD_GET(TR_FLAGS_TRIGGER0, flags) != TR_TRIGGER_NONE &&
+	    FIELD_GET(TR_FLAGS_TRIGGER0, flags) != TR_TRIGGER_GLOBAL0)
+		return false;
+
+	if (flags & (TR_FLAGS_TRIGGER1 | TR_FLAGS_TRIGGER1_TYPE))
+		return false;
+
+	return !(flags & TR_FLAGS_CFG & ~TR_FLAGS_SUPR_EVT);
+}
+
+/* SPRUIL1D 10.4.3.3; the footprint includes the strides' gaps. */
+static int thames_transfer_span(u64 base, const u32 icnt[4], const s32 dim[4],
+				u64 *start, u64 *end)
+{
+	s64 lo = 0, hi = icnt[0];
+	int i;
+
+	for (i = 0; i < 4; i++)
+		if (!icnt[i])
+			return -EINVAL;
+
+	for (i = 1; i < 4; i++) {
+		s64 reach = (s64)(icnt[i] - 1) * dim[i];
+
+		if (reach < 0)
+			lo += reach;
+		else
+			hi += reach;
+	}
+
+	if (base >= THAMES_TRANSFER_VA_LIMIT || (s64)base + lo < 0)
+		return -EFAULT;
+
+	*start = base + lo;
+	*end = base + hi;
+	return 0;
+}
+
+static void thames_transfer_hold_bo(struct thames_transfer_table *table,
+				    struct thames_gem_object *bo)
+{
+	struct drm_gem_object *obj = &bo->base.base;
+	u32 i;
+
+	for (i = 0; i < table->bo_count; i++) {
+		if (table->bos[i] == obj) {
+			drm_gem_object_put(obj);
+			return;
+		}
+	}
+
+	table->bos[table->bo_count++] = obj;
+}
+
+/*
+ * An L2 side is kept as an offset into its aperture and rebased per core when
+ * the transfer table is written: the DRU walks physical addresses.
+ */
+static int thames_transfer_side(struct thames_file_priv *file_priv, u64 start, u64 end, bool dest,
+				struct thames_transfer_table *table, u8 *side, u64 *addr)
+{
+	static const enum thames_window l2[] = { THAMES_WINDOW_L2SRAM, THAMES_WINDOW_L2AUX };
+	struct thames_device *tdev = file_priv->tdev;
+	struct thames_gem_object *bo;
+	unsigned int w;
+	u64 offset;
+
+	for (w = 0; w < ARRAY_SIZE(l2); w++) {
+		u64 va = thames_window_va(tdev, l2[w]);
+
+		if (start >= va && end <= va + tdev->caps.window_sizes[l2[w]]) {
+			*side = l2[w];
+			*addr = start - va;
+			return 0;
+		}
+	}
+
+	bo = thames_context_find_bo(file_priv, start, end, &offset);
+	if (!bo)
+		return -EFAULT;
+
+	thames_transfer_hold_bo(table, bo);
+
+	if (dest && (bo->flags & (DRM_THAMES_BO_READ_ONLY | DRM_THAMES_BO_EXECUTABLE)))
+		return -EFAULT;
+
+	/*
+	 * The DRU walks physical addresses, so a transfer reaches only a
+	 * contiguous buffer, whose DMA address is its physical address as the
+	 * device has no IOMMU.
+	 */
+	if (!(bo->flags & DRM_THAMES_BO_CONTIGUOUS))
+		return -EFAULT;
+
+	*side = THAMES_TRANSFER_SIDE_DDR;
+	*addr = bo->base.dma_addr + offset;
+	return 0;
+}
+
+static int thames_transfer_translate(struct thames_file_priv *file_priv,
+				     const struct drm_thames_transfer *t,
+				     struct thames_transfer_table *table,
+				     struct thames_transfer *out)
+{
+	const u32 *w = t->words;
+	u32 icnt[4];
+	s32 dim[4] = { 0 }, ddim[4] = { 0 };
+	u64 src, dst, start, end, addr;
+	int ret;
+
+	/* Words 14 and 15 are reserved in a type 8 record. */
+	if (!thames_transfer_flags_ok(w[TR_FLAGS]) || w[TR_FMTFLAGS] || w[TR_DICNT01] ||
+	    w[TR_DICNT23])
+		return -EINVAL;
+
+	icnt[0] = w[TR_ICNT01] & 0xffff;
+	icnt[1] = w[TR_ICNT01] >> 16;
+	icnt[2] = w[TR_ICNT23] & 0xffff;
+	icnt[3] = w[TR_ICNT23] >> 16;
+	dim[1] = w[TR_DIM1];
+	dim[2] = w[TR_DIM2];
+	dim[3] = w[TR_DIM3];
+	src = (u64)w[TR_ADDR_HI] << 32 | w[TR_ADDR_LO];
+
+	ddim[1] = w[TR_DDIM1];
+	ddim[2] = w[TR_DDIM2];
+	ddim[3] = w[TR_DDIM3];
+	dst = (u64)w[TR_DADDR_HI] << 32 | w[TR_DADDR_LO];
+
+	memcpy(out->record.words, w, sizeof(out->record.words));
+	out->channel = t->channel;
+
+	ret = thames_transfer_span(src, icnt, dim, &start, &end);
+	if (ret)
+		return ret;
+	ret = thames_transfer_side(file_priv, start, end, false, table, &out->side[0], &addr);
+	if (ret)
+		return ret;
+	addr += src - start;
+	out->record.words[TR_ADDR_LO] = lower_32_bits(addr);
+	out->record.words[TR_ADDR_HI] = upper_32_bits(addr);
+
+	ret = thames_transfer_span(dst, icnt, ddim, &start, &end);
+	if (ret)
+		return ret;
+	ret = thames_transfer_side(file_priv, start, end, true, table, &out->side[1], &addr);
+	if (ret)
+		return ret;
+	addr += dst - start;
+	out->record.words[TR_DADDR_LO] = lower_32_bits(addr);
+	out->record.words[TR_DADDR_HI] = upper_32_bits(addr);
+
+	return 0;
+}
+
+void thames_transfers_free(struct thames_device *tdev, struct thames_transfer_table *table)
+{
+	u32 i;
+
+	for (i = 0; i < table->bo_count; i++)
+		drm_gem_object_put(table->bos[i]);
+	kvfree(table->bos);
+	table->bos = NULL;
+	table->bo_count = 0;
+
+	if (!table->size)
+		return;
+
+	scoped_guard(mutex, &tdev->transfer_table_pool_lock) {
+		bitmap_clear(tdev->transfer_table_pool_map, table->offset / THAMES_ABI_LINE_SIZE,
+			     table->size / THAMES_ABI_LINE_SIZE);
+		list_del(&table->node);
+	}
+
+	kvfree(table->records);
+	kvfree(table->group_counts);
+	table->records = NULL;
+	table->group_counts = NULL;
+	table->size = 0;
+}
+
+/*
+ * Written before the Job's handle reaches userspace and never changed while the
+ * Job lives.
+ */
+static void thames_transfers_write_table(struct thames_core *core,
+					 const struct thames_transfer_table *table)
+{
+	static const unsigned int addr_word[2] = { TR_ADDR_LO, TR_DADDR_LO };
+	const struct thames_transfer *records = table->records;
+	const u16 *group_counts = table->group_counts;
+	void *base = core->ipc->transfer_table_pool + table->offset;
+	struct thames_dru_record *out = base;
+	u8 *channels = base + THAMES_TRANSFER_TABLE_CHANNELS_OFFSET(table->count);
+	u32 i, s;
+
+	for (i = 0; i < table->count; i++) {
+		struct thames_dru_record record = records[i].record;
+
+		for (s = 0; s < 2; s++) {
+			u32 *lo = &record.words[addr_word[s]];
+			u64 addr;
+
+			if (records[i].side[s] == THAMES_TRANSFER_SIDE_DDR)
+				continue;
+
+			addr = ((u64)lo[1] << 32 | lo[0]) +
+			       thames_core_window(core, records[i].side[s])->start;
+			lo[0] = lower_32_bits(addr);
+			lo[1] = upper_32_bits(addr);
+		}
+
+		memcpy(&out[i], &record, sizeof(record));
+		channels[i] = records[i].channel;
+	}
+
+	memcpy(base + THAMES_TRANSFER_TABLE_GROUPS_OFFSET(table->count), group_counts,
+	       table->group_count * sizeof(u16));
+}
+
+/* Same offsets, so the Ring entries of the Jobs still queued stay valid. */
+void thames_transfers_rewrite(struct thames_core *core)
+{
+	struct thames_device *tdev = core->tdev;
+	struct thames_transfer_table *table;
+
+	guard(mutex)(&tdev->transfer_table_pool_lock);
+
+	list_for_each_entry(table, &tdev->transfer_tables, node)
+		thames_transfers_write_table(core, table);
+}
+
+static int thames_transfers_alloc_table(struct thames_device *tdev,
+					struct thames_transfer_table *table)
+{
+	const unsigned long lines = tdev->caps.transfer_table_pool_size / THAMES_ABI_LINE_SIZE;
+	unsigned long start, nr = table->size / THAMES_ABI_LINE_SIZE;
+	u32 i;
+
+	guard(mutex)(&tdev->transfer_table_pool_lock);
+
+	start = bitmap_find_next_zero_area(tdev->transfer_table_pool_map, lines, 0, nr, 0);
+	if (start + nr > lines)
+		return -ENOSPC;
+
+	bitmap_set(tdev->transfer_table_pool_map, start, nr);
+	table->offset = start * THAMES_ABI_LINE_SIZE;
+
+	for (i = 0; i < tdev->num_cores; i++)
+		thames_transfers_write_table(&tdev->cores[i], table);
+
+	list_add_tail(&table->node, &tdev->transfer_tables);
+	return 0;
+}
+
+int thames_transfers_build(struct drm_file *file, const struct drm_thames_obj_array *transfers,
+			   struct thames_transfer_table *table)
+{
+	struct thames_file_priv *file_priv = file->driver_priv;
+	struct thames_device *tdev = file_priv->tdev;
+	const struct thames_caps *caps = &tdev->caps;
+	u16 per_channel[THAMES_MAX_DRU_CHANNELS] = { 0 };
+	u16 *group_counts = NULL;
+	u16 *group = NULL;
+	struct drm_thames_transfer *in;
+	struct thames_transfer *out;
+	u32 i;
+	int ret;
+
+	memset(table, 0, sizeof(*table));
+
+	if (!transfers->count)
+		return 0;
+
+	if (transfers->count > THAMES_JOB_MAX_TRANSFERS)
+		return -EINVAL;
+
+	in = thames_get_uobj_array(transfers, offsetofend(struct drm_thames_transfer, words),
+				   sizeof(*in));
+	if (IS_ERR(in))
+		return PTR_ERR(in);
+
+	out = kvcalloc(transfers->count, sizeof(*out), GFP_KERNEL);
+	group_counts = kvcalloc(transfers->count, sizeof(u16), GFP_KERNEL);
+	table->bos = kvcalloc(2 * transfers->count, sizeof(*table->bos), GFP_KERNEL);
+	if (!out || !group_counts || !table->bos) {
+		ret = -ENOMEM;
+		goto err_free;
+	}
+
+	for (i = 0; i < transfers->count; i++) {
+		if (in[i].flags & DRM_THAMES_TRANSFER_GROUP) {
+			if (!group) {
+				ret = -EINVAL;
+				goto err_free;
+			}
+			memset(per_channel, 0, sizeof(per_channel));
+			group = NULL;
+		}
+
+		if ((in[i].flags & ~DRM_THAMES_TRANSFER_GROUP) ||
+		    in[i].channel >= caps->dru_channel_count ||
+		    ++per_channel[in[i].channel] > caps->dru_queue_depth) {
+			ret = -EINVAL;
+			goto err_free;
+		}
+
+		ret = thames_transfer_translate(file_priv, &in[i], table, &out[i]);
+		if (ret)
+			goto err_free;
+
+		if (!group)
+			group = &group_counts[table->group_count++];
+		(*group)++;
+	}
+
+	table->count = transfers->count;
+	table->size = THAMES_TRANSFER_TABLE_SIZE(table->count, table->group_count);
+	table->records = out;
+	table->group_counts = group_counts;
+
+	ret = thames_transfers_alloc_table(tdev, table);
+	if (ret) {
+		table->size = 0;
+		goto err_free;
+	}
+
+	kvfree(in);
+	return 0;
+
+err_free:
+	thames_transfers_free(tdev, table);
+	memset(table, 0, sizeof(*table));
+	kvfree(group_counts);
+	kvfree(out);
+	kvfree(in);
+	return ret;
+}
diff --git a/drivers/accel/thames/thames_transfers.h b/drivers/accel/thames/thames_transfers.h
new file mode 100644
index 000000000000..739e833f01a6
--- /dev/null
+++ b/drivers/accel/thames/thames_transfers.h
@@ -0,0 +1,52 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Copyright 2026 Texas Instruments Incorporated - https://www.ti.com/ */
+
+#ifndef __THAMES_TRANSFERS_H__
+#define __THAMES_TRANSFERS_H__
+
+#include <linux/bits.h>
+
+#include <drm/drm_gem.h>
+#include <drm/thames_accel.h>
+
+#include "thames_abi.h"
+
+struct drm_file;
+struct thames_core;
+struct thames_device;
+
+#define THAMES_TRANSFER_SIDE_DDR	0xff
+
+/*
+ * Type 8, the 4D block move (SPRUIL1D 10.4.3.3), the one type whose footprint
+ * thames_transfers_build() bounds.
+ */
+#define THAMES_TRANSFER_TYPES		BIT(8)
+#define THAMES_JOB_MAX_TRANSFERS	512
+
+struct thames_transfer {
+	u8 channel;
+	u8 side[2];
+	struct thames_dru_record record;
+};
+
+struct thames_transfer_table {
+	u32 offset;
+	u32 size;
+	u32 count;
+	u32 group_count;
+	struct drm_gem_object **bos;
+	u32 bo_count;
+	struct thames_transfer *records;
+	u16 *group_counts;
+	struct list_head node;
+};
+
+int thames_transfers_build(struct drm_file *file, const struct drm_thames_obj_array *transfers,
+			   struct thames_transfer_table *table);
+
+void thames_transfers_free(struct thames_device *tdev, struct thames_transfer_table *table);
+
+void thames_transfers_rewrite(struct thames_core *core);
+
+#endif
diff --git a/include/uapi/drm/thames_accel.h b/include/uapi/drm/thames_accel.h
index c8b9779749fd..86b77dee80bc 100644
--- a/include/uapi/drm/thames_accel.h
+++ b/include/uapi/drm/thames_accel.h
@@ -322,6 +322,69 @@ struct drm_thames_dev_query {
 	__u64 pointer;
 };
 
+/*
+ * Starts a new transfer group.  The transfers are cut into groups, in array
+ * order: the first group starts at the first transfer, each later group at a
+ * transfer carrying this flag, and a Job without the flag is one group.  The
+ * firmware submits the first group before it enters the Kernel, and each
+ * later group, whole, when the Kernel asks for it with system call 2.  The
+ * flag on the first transfer, or a group holding more transfers on one
+ * channel than the channel queue depth of &drm_thames_caps.hardware_id, is
+ * refused with -EINVAL.
+ */
+#define DRM_THAMES_TRANSFER_GROUP	(1 << 0)
+
+/**
+ * struct drm_thames_transfer - One DRU transfer of a Job
+ *
+ * @words is a K3 DMA transfer record as the DRU takes it (SPRUIL1D 10.4.3.3,
+ * Table 10-63 for type 15), with its source and destination address fields
+ * holding a dsp_va of the Context.  &drm_thames_caps.transfer_types names
+ * the record types the kernel accepts; type 8, the 4D block move, is the
+ * only one.  A type 8 record walks both sides with the same counts, each
+ * with its own strides; words 14 and 15 are reserved in it and must be
+ * zero.
+ *
+ * The kernel computes the byte footprint of each side from the counts and
+ * strides, and refuses with -EINVAL any type, flag or mode whose footprint
+ * it cannot bound: a trigger other than global trigger 0, a nonzero format
+ * word, a zero count, and the indirect-address flags, which would let a
+ * record fetch addresses the kernel never checked.  A Kernel raises global
+ * trigger 0 and polls its channels through the DRU's real-time page, which
+ * every Context maps user read-write at the address the hardware fixes and
+ * which reaches the channels of the core the Job runs on.  The record's own
+ * flags say which loop level the trigger advances; a record with no
+ * trigger runs to completion once submitted.
+ *
+ * A side addresses either a span of one buffer bound in the Context, or a
+ * span of the L2 main or auxiliary aperture at the addresses the hardware
+ * fixes, which reaches the L2 of the core the Job runs on.  The buffer must
+ * have been created DRM_THAMES_BO_CONTIGUOUS, as the DRU walks physical
+ * addresses linearly and only such a buffer is one physical run, and a
+ * destination buffer must not have been created DRM_THAMES_BO_READ_ONLY or
+ * DRM_THAMES_BO_EXECUTABLE.  A side that breaks either rule, or that is
+ * not wholly inside one buffer or aperture, is refused with -EFAULT.
+ *
+ * The kernel translates both addresses once, at Job creation.  The firmware
+ * submits the groups as DRM_THAMES_TRANSFER_GROUP describes, and waits for
+ * the channels to drain after the Kernel returns, before the Job's fence
+ * signals.  The Job holds a reference on each buffer a transfer resolves
+ * to until the Job is destroyed and its last submission has completed.
+ */
+struct drm_thames_transfer {
+	/**
+	 * @channel: The DRU channel this transfer queues on, below the DRU
+	 * channel count of &drm_thames_caps.hardware_id.
+	 */
+	__u32 channel;
+
+	/** @flags: DRM_THAMES_TRANSFER_* bits; others MBZ. */
+	__u32 flags;
+
+	/** @words: The transfer record, sixteen 32-bit words, flags first. */
+	__u32 words[16];
+};
+
 /**
  * DRM_IOCTL_THAMES() - Build a thames IOCTL number
  * @__access: Access type. Must be R, W or RW.

-- 
2.54.0

