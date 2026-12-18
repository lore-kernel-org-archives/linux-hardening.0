Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591970;
	b=irLEVbld0pU9aTCqBCd6Rv33MgGJi8A4Va0gso2roiT5CZb0FVWyzvs46OIbPRGm1G1R
	 hgw2EMLy6XqaqxMK6y/jL7CkdhW0ddVDCkhahd2VMtJ7w9xwh6e4Iki93/IRd7FfgESay
	 ax4r/KAE5ccz529dUvVl1KY9bWLozFGRZZEcTg246HXH5tmh9S1QNnVaqWfg4fWDLp9oX
	 khgFgfZ1JJUFPrYa9gTSuwUKbW4Sog6teLChTbAVrgmC8xVE9waD3mfxVfJtUPVL2KMgP
	 i3ZBCUeEfIgs5pHlR5hbQEAzWh14qQUTN89Wphmfb58btNhlqc32riGp6c2m3VnB09g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591970;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=cA5jEPXnKfw89Q1JQexxj2MrqaNcdpBPrZdGHYAn38M=;
	b=Il2NyDrG7RyRtsT0h9ZD7/FAHLWujvzJ6A16HLS9wNDpZKxGMsUkesyZ1WDwZjq/Mk4P
	 D5wmIu79hIiRMeWSkEiOz6Pwl3BWpCnjZaTBGqA95unIR5owh6WtBNN7GCvS6uW9+8Pol
	 ng8FW0gz1I87t/dioATbbDT9ydPovJt1VvFFTgNLJagzLgwCti64Qb/QUPE/7hrq6+7Vq
	 /R7eZiPU669DHUSFaPMB/GC5eu8Xeaa8Rwypc+qERxqAAQhMn924QC+wJtONVcs7cRcR7
	 ROp+rCRLSZU2uaWQs6DkhH9BIokyNv0dXa7Vyfw2l6/L/f5L1Xg1ZFhFBBUqvwI4oJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cprsdUob;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B6E606A32F;
	Fri, 18 Dec 2026 11:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B6E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cprsdUob
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=cA
	5jEPXnKfw89Q1JQexxj2MrqaNcdpBPrZdGHYAn38M=; b=cprsdUobZ8h6l2qhrj
	H6MTEwXG9eTIl7u6pIfOKJ7kE9jbf+OGlOcBdZDO3nKdvzBPPIVn0Dtc2lzqqObp
	2OJfQIfLuP5JrveI7XYYWZD5kxfID9Fatq/KdWeHG+1QMMoO51Y52DZrjK+fZXmT
	hs8bh+XLB0CxcqnfGuu1qv0UE=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wAn7s10EyVre7pmPQ--.2046S2;
	Fri, 18 Dec 2026 19:05:29 +0800 (CST)
From: Ziyue Luo <yyymoon3@163.com>
To: mamin506@gmail.com,
	lizhi.hou@amd.com,
	ogabbay@kernel.org
Cc: kees@kernel.org,
	gustavoars@kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Ziyue Luo <yyymoon3@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] accel/amdxdna: Fix GEM lookup use-after-free in aie2_config_cu()
Date: Fri, 18 Dec 2026 19:05:16 +0800
Message-ID: <20261218110517.39666-1-yyymoon3@163.com>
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
X-CM-TRANSID:_____wAn7s10EyVre7pmPQ--.2046S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3XFW7Jryrtw4UJrW5urykZrb_yoWxtrW5pF
	srAry3GrZ8X347WF4jqw1kuF4ayFyfK345WwnxJw4a9Fy5uFyUuFy5AryxJF4UKas7ZrnF
	yrZ5KFy5WFyqyFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUj4EtUUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC9RoHKWslE3rxtwAA3g

aie2_hwctx_cu_config() saves the raw userspace CU configuration
(containing GEM handles cu->cu_bo) in hwctx->cus. Later, aie2_config_cu()
resolves each handle via drm_gem_object_lookup(hwctx->client->filp,
cu->cu_bo).

While the initial call from aie2_hwctx_cu_config() runs synchronously
inside DRM_IOCTL_AMDXDNA_CONFIG_HWCTX, aie2_config_cu() is also invoked
asynchronously via aie2_hwctx_restart() from the DRM scheduler timeout
worker (aie2_sched_job_timedout()) and from device resume
(aie2_hw_resume() -> aie2_hwctx_resume()), both while holding
xdna->dev_lock.

When userspace closes the DRM file concurrently, drm_file_free() calls
drm_gem_release() before dev->driver->postclose (amdxdna_drm_close()).
drm_gem_release() walks file->object_idr, drops GEM references, and
calls idr_destroy(&file->object_idr) without holding file->table_lock,
and amdxdna_drm_close() then blocks waiting for xdna->dev_lock. As a
result, aie2_config_cu() can call drm_gem_object_lookup() on a
client->filp whose object_idr is concurrently being destroyed or has
already been destroyed, causing a use-after-free.

Validate the CU configuration and resolve each CU BO's device address
synchronously in aie2_hwctx_cu_config() using amdxdna_gem_get_obj(),
store only the resolved device addresses and CU functions in an internal
struct amdxdna_hwctx_cus, and use them directly in aie2_config_cu()
without accessing client->filp.

Fixes: aac243092b70 ("accel/amdxdna: Add command execution")
Cc: stable@vger.kernel.org
Signed-off-by: Ziyue Luo <yyymoon3@163.com>
---
Note: This issue was identified during an AI-assisted static code audit.
The full call chains and preconditions (including drm_file_free() calling
drm_gem_release() without file->table_lock before postclose,
amdxdna_drm_close() blocking on xdna->dev_lock held by
aie2_sched_job_timedout() and aie2_hw_resume(), and AMDXDNA_BO_DEV
backing heaps remaining held by client->dev_heap_xa until after
amdxdna_hwctx_remove_all()) were manually traced and verified against
drm-misc-fixes and drm-misc-next. Compile-tested on x86_64 with W=1 and
checked with Sparse (C=2); no hardware runtime testing was performed.

 drivers/accel/amdxdna/aie2_ctx.c     | 42 ++++++++++++++++++++++++----
 drivers/accel/amdxdna/aie2_message.c | 29 ++++---------------
 drivers/accel/amdxdna/amdxdna_ctx.h  | 12 +++++++-
 3 files changed, 52 insertions(+), 31 deletions(-)

diff --git a/drivers/accel/amdxdna/aie2_ctx.c b/drivers/accel/amdxdna/aie2_ctx.c
index 9c6b7353c..b474c156c 100644
--- a/drivers/accel/amdxdna/aie2_ctx.c
+++ b/drivers/accel/amdxdna/aie2_ctx.c
@@ -931,7 +931,8 @@ static int aie2_hwctx_cu_config(struct amdxdna_hwctx *hwctx, void *buf, u32 size
 {
 	struct amdxdna_hwctx_param_config_cu *config = buf;
 	struct amdxdna_dev *xdna = hwctx->client->xdna;
-	u32 total_size;
+	struct amdxdna_hwctx_cus *cus;
+	u32 total_size, i;
 	int ret;
 
 	XDNA_DBG(xdna, "Config %d CU to %s", config->num_cus, hwctx->name);
@@ -954,13 +955,41 @@ static int aie2_hwctx_cu_config(struct amdxdna_hwctx *hwctx, void *buf, u32 size
 		return -EINVAL;
 	}
 
-	hwctx->cus = kmemdup(config, total_size, GFP_KERNEL);
-	if (!hwctx->cus)
+	if (config->num_cus > MAX_NUM_CUS) {
+		XDNA_DBG(xdna, "Exceed maximum CU %d", MAX_NUM_CUS);
+		return -EINVAL;
+	}
+
+	cus = kzalloc_flex(*cus, cfgs, config->num_cus);
+	if (!cus)
 		return -ENOMEM;
 
+	cus->num_cus = config->num_cus;
+	for (i = 0; i < config->num_cus; i++) {
+		struct amdxdna_cu_config *cu = &config->cu_configs[i];
+		struct amdxdna_gem_obj *abo;
+
+		if (XDNA_MBZ_DBG(xdna, cu->pad, sizeof(cu->pad))) {
+			ret = -EINVAL;
+			goto free_cus;
+		}
+
+		abo = amdxdna_gem_get_obj(hwctx->client, cu->cu_bo, AMDXDNA_BO_DEV);
+		if (!abo) {
+			XDNA_DBG(xdna, "Invalid CU BO handle %d", cu->cu_bo);
+			ret = -EINVAL;
+			goto free_cus;
+		}
+
+		cus->cfgs[i].dev_addr = amdxdna_gem_dev_addr(abo);
+		cus->cfgs[i].func = cu->cu_func;
+		amdxdna_gem_put_obj(abo);
+	}
+
+	hwctx->cus = cus;
 	ret = amdxdna_pm_resume_get(xdna);
 	if (ret)
-		goto free_cus;
+		goto clear_cus;
 
 	ret = aie2_config_cu(hwctx, aie2_config_cu_resp_handler);
 	if (ret) {
@@ -974,9 +1003,10 @@ static int aie2_hwctx_cu_config(struct amdxdna_hwctx *hwctx, void *buf, u32 size
 
 pm_suspend_put:
 	amdxdna_pm_suspend_put(xdna);
-free_cus:
-	kfree(hwctx->cus);
+clear_cus:
 	hwctx->cus = NULL;
+free_cus:
+	kfree(cus);
 	return ret;
 }
 
diff --git a/drivers/accel/amdxdna/aie2_message.c b/drivers/accel/amdxdna/aie2_message.c
index 56b919b35..a0d637538 100644
--- a/drivers/accel/amdxdna/aie2_message.c
+++ b/drivers/accel/amdxdna/aie2_message.c
@@ -498,9 +498,7 @@ int aie2_config_cu(struct amdxdna_hwctx *hwctx,
 	u32 shift = xdna->dev_info->dev_mem_buf_shift;
 	struct config_cu_req req = { 0 };
 	struct xdna_mailbox_msg msg;
-	struct drm_gem_object *gobj;
-	struct amdxdna_gem_obj *abo;
-	int i;
+	u32 i;
 
 	if (!chann)
 		return -ENODEV;
@@ -514,30 +512,13 @@ int aie2_config_cu(struct amdxdna_hwctx *hwctx,
 	}
 
 	for (i = 0; i < hwctx->cus->num_cus; i++) {
-		struct amdxdna_cu_config *cu = &hwctx->cus->cu_configs[i];
-
-		if (XDNA_MBZ_DBG(xdna, cu->pad, sizeof(cu->pad)))
-			return -EINVAL;
-
-		gobj = drm_gem_object_lookup(hwctx->client->filp, cu->cu_bo);
-		if (!gobj) {
-			XDNA_ERR(xdna, "Lookup GEM object failed");
-			return -EINVAL;
-		}
-		abo = to_xdna_obj(gobj);
-
-		if (abo->type != AMDXDNA_BO_DEV) {
-			drm_gem_object_put(gobj);
-			XDNA_ERR(xdna, "Invalid BO type");
-			return -EINVAL;
-		}
+		struct amdxdna_cu_cfg *cu = &hwctx->cus->cfgs[i];
 
 		req.cfgs[i] = FIELD_PREP(AIE2_MSG_CFG_CU_PDI_ADDR,
-					 amdxdna_gem_dev_addr(abo) >> shift);
-		req.cfgs[i] |= FIELD_PREP(AIE2_MSG_CFG_CU_FUNC, cu->cu_func);
+					 cu->dev_addr >> shift);
+		req.cfgs[i] |= FIELD_PREP(AIE2_MSG_CFG_CU_FUNC, cu->func);
 		XDNA_DBG(xdna, "CU %d full addr 0x%llx, cfg 0x%x", i,
-			 amdxdna_gem_dev_addr(abo), req.cfgs[i]);
-		drm_gem_object_put(gobj);
+			 cu->dev_addr, req.cfgs[i]);
 	}
 	req.num_cus = hwctx->cus->num_cus;
 
diff --git a/drivers/accel/amdxdna/amdxdna_ctx.h b/drivers/accel/amdxdna/amdxdna_ctx.h
index 6e78bab8a..0ae1d9693 100644
--- a/drivers/accel/amdxdna/amdxdna_ctx.h
+++ b/drivers/accel/amdxdna/amdxdna_ctx.h
@@ -92,6 +92,16 @@ struct amdxdna_cmd {
 
 #define INVALID_CU_IDX		(~0U)
 
+struct amdxdna_cu_cfg {
+	u64				dev_addr;
+	u8				func;
+};
+
+struct amdxdna_hwctx_cus {
+	u32				num_cus;
+	struct amdxdna_cu_cfg		cfgs[] __counted_by(num_cus);
+};
+
 struct amdxdna_hwctx {
 	struct amdxdna_client		*client;
 	struct amdxdna_hwctx_priv	*priv;
@@ -112,7 +122,7 @@ struct amdxdna_hwctx {
 	u32				last_attached_heap;
 
 	struct amdxdna_qos_info		     qos;
-	struct amdxdna_hwctx_param_config_cu *cus;
+	struct amdxdna_hwctx_cus	*cus;
 	u32				syncobj_hdl;
 
 	atomic64_t			job_submit_cnt;
-- 
2.53.0

