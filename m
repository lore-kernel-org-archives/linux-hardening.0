Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797959;
	b=F+98WLJymN3R/wDWg1oyXRmkn6M2XlnOSSXeX8TlsQ8OOlJhpZgNJ495bLRJ8ZjstOBk
	 SHQ10b8sdiCH2SHetFDlmNxwQJJ261uZebBZSo9E4Ulg8m+NThiDxDFA5os7wJczmFxRl
	 P69Dgn7RBFOQuiSWyV034glY+FTusQL/T0I8bdywm5XCFVh2WzwZYErVQNxcZxIVaiDur
	 SA2jWPP6aRfsxaCkeWKLkqqHEF9yQzufpB2hib5FuO9n/aHa6sor8cpXuIJv/16kY+Q7h
	 5RPZq2EmX27Yjt9JvJhpTvCAIrWm5/4SiMVgeUJf8cNtSimuT0gUaT6kBP2T7qlhQrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=3Ysrn+Y3Jo2eLxH2vTvsnW7NJwKaKRWqTXPBT0RdrvI=;
	b=0lX9YUhSJr1MXEA33sHL3XNZFHPXo+7AX3RPM91DPq/dSnz7NeWGLTBoRv7DZcLKb/qZ
	 XK4q3qBi+izKWyatTpgVgk/v43nDrg0Mu/fekAkszigKww5t7UKm2y0+DQYoSVuPHhaKI
	 I4cLR8WYFgN3D5zuXi8usPFtaPbWE/xS1eMi6yFzwtdf2gV0hL4HXPLcBRuj/lJSbRh02
	 XKDm73zqvH6isiP2tTpR5dltqcT4y2RC7ba7X4frxnkGseDpWAzNOwEe7n49RhSs+nzkP
	 v9WMf1xMTxGfWthOswaO/IvWjwlBseKaeDLRCmrtseZzX1B9Uck3zMj54aheygaaXDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=uTZWD9r9;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19297606A31D;
	Wed,  9 Dec 2026 06:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19297606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=uTZWD9r9
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B961Ob1830481;
	Wed, 9 Dec 2026 06:32:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=3
	Ysrn+Y3Jo2eLxH2vTvsnW7NJwKaKRWqTXPBT0RdrvI=; b=uTZWD9r9ZKUOf+GeT
	6YqF3Kqz6ZUqDMbSjpQ1B5BEl45Mdu+JSxDcvlFS3Oww/xZ5N6H1pOw/RXZyZSir
	EnxxjmzcVv8nHT+bLlHH5KY1vCFb5TuU92s9v+2BuHTzvbbrQnqxyVDdfIZVj6ev
	Ymj0gcdyvGT9S/KHqtw6l0jD03ECT8uL1tRwC/pa+BqLnBEoaVMK884cW4sBI4TO
	Ul2u7krkB3C3drwXtin8Z3YR9T+na1/BmLAKnogFRbOztNT3oy3l0Ii188ugHEul
	c4Z5XXY8vxwXQ825Va9bFmyclJRqWuqTtcNlOCXonGN3m+34It2K0iCsQlp9nmVB
	teDiQ==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff16bx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Wed, 09 Dec 2026 06:32:00 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 06:31:58 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Wed, 9 Dec 2026 08:31:20 +0200
Subject: [PATCH v5 4/6] drm/imagination: Release firmware after init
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
Message-ID: <20261209-b4-commonize-fw-segment-loading-v5-4-baa12b04ed20@imgtec.com>
References: <20261209-b4-commonize-fw-segment-loading-v5-0-baa12b04ed20@imgtec.com>
In-Reply-To: <20261209-b4-commonize-fw-segment-loading-v5-0-baa12b04ed20@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>,
        Luigi Santivetti
	<luigi.santivetti@imgtec.com>,
        Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Paul Walmsley <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>,
        Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva"
	<gustavoars@kernel.org>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
        <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
        <linux-hardening@vger.kernel.org>,
        Alexandru Dadu
	<alexandru.dadu@imgtec.com>,
        Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797910; l=15719;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=jxQdygv9HjSE/gdo/H97KjidML1kYGEvzaFcVOivDt0=;
 b=luDaKV3ngFqRNz+t/ozRM5aoCzqMY1ty7NhmcBkDnzqeh7IZxfZt9psStOzuk3pae35h761Zn
 PqYjQchSppgAbFt+7HpREJOt882T/qMHVIkcSwHWvI2pMGAZRo9zW7F
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b18f5e0 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=lS121WGtQZ6s-174XoMA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX88JNXXHI1KTt
 oyzZAmht4YS1OxWBla1FRZfOhpet2EFsQFP47yWt4msvCBxz0363T0Pigtj2Z+RDXB+9T8yglk+
 74L5kPAa8O89TT2FSXeRf9hlDlBJoa0IZuVpclwefF0J9NViR1DDvgzL+0I/9/uak/xoawFd8Yj
 DE0K3Dly9zmoGxlMxD2r0/7vIm6rHexH5Bm+TIuQUOVQ+lzua/F+hwQa8JUyCrZCyA92flp964E
 nAOsYpEEtHQZWvC3Gi+VEvbb8mP44qEPP5Fc7Alk1GixDRrvSiL/jOHAk7mqkZ15RudUxGu75GS
 77kSEG7GMGW/FsdTqcd/CBUI56y02J+Zt4V1BTBFUyoI5IhqmFT/MdZvxJPsLuHDo2LwvdxXFj7
 rfPQEqJsLc0Ha1Luis87iqF3road6ClC+/Areqqdvjldb1zWcfxB8SprQGR5aoZFKW3fjVIobNQ
 WIozzokiLO2jbh0G8cw==
X-Proofpoint-GUID: aoJlwE9Pdmg77SGQEd-Xm4v6rNW-qJDj
X-Proofpoint-ORIG-GUID: aoJlwE9Pdmg77SGQEd-Xm4v6rNW-qJDj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfXzbSh9wcxxGEc
 9imjsDS6rteGVA59kA0sI/nCy6Wed6/vJAJV/brwJFiMcXvu8y0A+FRawamQz8nSHArVlOq/K7M
 rIqbYNWRz/xS0DajAFZcbw9jr+9yltQ=

From: Matt Coster <matt.coster@imgtec.com>

There's no need to keep a struct firmware instance around after the
initial firmware load, as we've already copied everything we need out of
there during processing.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_device.c   | 61 ++++++++++++++++--------------
 drivers/gpu/drm/imagination/pvr_fw.c       | 11 +++---
 drivers/gpu/drm/imagination/pvr_fw.h       | 15 ++++----
 drivers/gpu/drm/imagination/pvr_fw_info.c  | 11 +++---
 drivers/gpu/drm/imagination/pvr_fw_meta.c  | 13 ++++---
 drivers/gpu/drm/imagination/pvr_fw_mips.c  |  5 ++-
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |  4 +-
 7 files changed, 66 insertions(+), 54 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/imagination/pvr_device.c
index 0c4832d2cce1..aa9a117c0038 100644
--- a/drivers/gpu/drm/imagination/pvr_device.c
+++ b/drivers/gpu/drm/imagination/pvr_device.c
@@ -350,14 +350,6 @@ pvr_build_firmware_filename(struct pvr_device *pvr_dev, const char *base,
 			 gpu_id->v, gpu_id->n, gpu_id->c, major);
 }
 
-static void
-pvr_release_firmware(void *data)
-{
-	struct pvr_device *pvr_dev = data;
-
-	release_firmware(pvr_dev->fw_dev.firmware);
-}
-
 /**
  * pvr_request_firmware() - Load firmware for a PowerVR device
  * @pvr_dev: Target PowerVR device.
@@ -365,11 +357,11 @@ pvr_release_firmware(void *data)
  * See pvr_build_firmware_filename() for details on firmware file naming.
  *
  * Return:
- *  * 0 on success,
+ *  * A pointer to the loaded firmware on success,
  *  * Any error returned by pvr_build_firmware_filename(), or
  *  * Any error returned by request_firmware().
  */
-static int
+static const struct firmware *
 pvr_request_firmware(struct pvr_device *pvr_dev)
 {
 	struct drm_device *drm_dev = &pvr_dev->base;
@@ -380,7 +372,7 @@ pvr_request_firmware(struct pvr_device *pvr_dev)
 	filename = pvr_build_firmware_filename(pvr_dev, "powervr/rogue",
 					       PVR_FW_VERSION_MAJOR);
 	if (!filename)
-		return -ENOMEM;
+		return ERR_PTR(-ENOMEM);
 
 	/*
 	 * This function takes a copy of &filename, meaning we can free our
@@ -396,14 +388,12 @@ pvr_request_firmware(struct pvr_device *pvr_dev)
 	drm_info(drm_dev, "loaded firmware %s\n", filename);
 	kfree(filename);
 
-	pvr_dev->fw_dev.firmware = fw;
-
-	return devm_add_action_or_reset(drm_dev->dev, pvr_release_firmware, pvr_dev);
+	return fw;
 
 err_free_filename:
 	kfree(filename);
 
-	return err;
+	return ERR_PTR(err);
 }
 
 /**
@@ -701,40 +691,55 @@ pvr_device_info_validate(struct pvr_device *pvr_dev)
 static int
 pvr_device_gpu_init(struct pvr_device *pvr_dev)
 {
+	const struct firmware *firmware;
 	int err;
 
 	err = pvr_load_gpu_id(pvr_dev);
 	if (err)
 		return err;
 
-	err = pvr_request_firmware(pvr_dev);
-	if (err)
-		return err;
+	firmware = pvr_request_firmware(pvr_dev);
+	if (IS_ERR(firmware))
+		return PTR_ERR(firmware);
 
-	err = pvr_fw_load_metadata_and_device_info(pvr_dev);
+	err = pvr_fw_load_metadata_and_device_info(pvr_dev, firmware);
 	if (err)
-		return err;
+		goto out_release_firmware;
 
-	if (PVR_HAS_FEATURE(pvr_dev, meta))
+	if (PVR_HAS_FEATURE(pvr_dev, meta)) {
 		pvr_dev->fw_dev.processor_type = PVR_FW_PROCESSOR_TYPE_META;
-	else if (PVR_HAS_FEATURE(pvr_dev, mips))
+	} else if (PVR_HAS_FEATURE(pvr_dev, mips)) {
 		pvr_dev->fw_dev.processor_type = PVR_FW_PROCESSOR_TYPE_MIPS;
-	else if (PVR_HAS_FEATURE(pvr_dev, riscv_fw_processor))
+	} else if (PVR_HAS_FEATURE(pvr_dev, riscv_fw_processor)) {
 		pvr_dev->fw_dev.processor_type = PVR_FW_PROCESSOR_TYPE_RISCV;
-	else
-		return -EINVAL;
+	} else {
+		err = -EINVAL;
+		goto out_release_firmware;
+	}
 
 	err = pvr_device_info_validate(pvr_dev);
 	if (err)
-		return err;
+		goto out_release_firmware;
 
 	pvr_stream_create_musthave_masks(pvr_dev);
 
 	err = pvr_set_dma_info(pvr_dev);
 	if (err)
-		return err;
+		goto out_release_firmware;
+
+	err = pvr_fw_init(pvr_dev, firmware);
+	if (err)
+		goto out_release_firmware;
+
+	err = 0;
+
+out_release_firmware:
+	if (err)
+		pvr_fw_free_metadata_and_device_info(pvr_dev);
+
+	release_firmware(firmware);
 
-	return pvr_fw_init(pvr_dev);
+	return err;
 }
 
 /**
diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagination/pvr_fw.c
index 2a5dcd9aeed7..4e082f83cff0 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -466,6 +466,7 @@ pvr_fw_destroy_structures(struct pvr_device *pvr_dev)
  * pvr_fw_process() - Process firmware image, allocate FW memory and create boot
  *                    arguments
  * @pvr_dev: Device pointer.
+ * @firmware: Firmware to process
  *
  * Returns:
  *  * 0 on success, or
@@ -473,11 +474,10 @@ pvr_fw_destroy_structures(struct pvr_device *pvr_dev)
  *  * Any error returned by pvr_fw_object_create_and_map().
  */
 static int
-pvr_fw_process(struct pvr_device *pvr_dev)
+pvr_fw_process(struct pvr_device *pvr_dev, const struct firmware *firmware)
 {
 	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
 	struct pvr_fw_mem *fw_mem = &pvr_dev->fw_dev.mem;
-	const u8 *fw = pvr_dev->fw_dev.firmware->data;
 	const struct pvr_fw_section_desc *private_data;
 	u8 *fw_code_ptr;
 	u8 *fw_data_ptr;
@@ -572,7 +572,7 @@ pvr_fw_process(struct pvr_device *pvr_dev)
 		goto err_free_kdata;
 	}
 
-	err = pvr_dev->fw_dev.defs->fw_process(pvr_dev, fw,
+	err = pvr_dev->fw_dev.defs->fw_process(pvr_dev, firmware,
 					       fw_mem->code, fw_mem->data, fw_mem->core_code,
 					       fw_mem->core_data, fw_mem->core_code_alloc_size);
 
@@ -743,6 +743,7 @@ pvr_fw_heap_info_init(struct pvr_device *pvr_dev, u32 log2_size, u32 reserved_si
 /**
  * pvr_fw_init() - Initialise and boot firmware
  * @pvr_dev: Target PowerVR device
+ * @firmware: Firmware to load
  *
  * On successful completion of the function the PowerVR device will be
  * initialised and ready to use.
@@ -754,7 +755,7 @@ pvr_fw_heap_info_init(struct pvr_device *pvr_dev, u32 log2_size, u32 reserved_si
  *  * -%ETIMEDOUT if firmware processor fails to boot or on register poll timeout.
  */
 int
-pvr_fw_init(struct pvr_device *pvr_dev)
+pvr_fw_init(struct pvr_device *pvr_dev, const struct firmware *firmware)
 {
 	static const struct pvr_fw_defs *fw_defs[PVR_FW_PROCESSOR_TYPE_COUNT] = {
 		[PVR_FW_PROCESSOR_TYPE_META] = &pvr_fw_defs_meta,
@@ -783,7 +784,7 @@ pvr_fw_init(struct pvr_device *pvr_dev)
 	if (err)
 		goto err_mm_takedown;
 
-	err = pvr_fw_process(pvr_dev);
+	err = pvr_fw_process(pvr_dev, firmware);
 	if (err)
 		goto err_mm_takedown;
 
diff --git a/drivers/gpu/drm/imagination/pvr_fw.h b/drivers/gpu/drm/imagination/pvr_fw.h
index 51acefde73ee..45b38d9072a1 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.h
+++ b/drivers/gpu/drm/imagination/pvr_fw.h
@@ -18,6 +18,9 @@ struct pvr_file;
 /* Forward declaration from "pvr_vm.h". */
 struct pvr_vm_context;
 
+/* Forward declaration from <linux/firmware.h> */
+struct firmware;
+
 #define ROGUE_FWIF_FWCCB_NUMCMDS_LOG2 5
 
 #define ROGUE_FWIF_KCCB_NUMCMDS_LOG2_DEFAULT 7
@@ -169,7 +172,7 @@ struct pvr_fw_defs {
 	 *
 	 * Load and process firmware image.
 	 * @pvr_dev: Target PowerVR device.
-	 * @fw: Pointer to firmware image.
+	 * @firmware: Pointer to firmware image.
 	 * @fw_code_ptr: Pointer to firmware code section.
 	 * @fw_data_ptr: Pointer to firmware data section.
 	 * @fw_core_code_ptr: Pointer to firmware core code section. May be %NULL.
@@ -182,7 +185,7 @@ struct pvr_fw_defs {
 	 *  * 0 on success, or
 	 *  * Any appropriate error on failure.
 	 */
-	int (*fw_process)(struct pvr_device *pvr_dev, const u8 *fw,
+	int (*fw_process)(struct pvr_device *pvr_dev, const struct firmware *firmware,
 			  u8 *fw_code_ptr, u8 *fw_data_ptr, u8 *fw_core_code_ptr,
 			  u8 *fw_core_data_ptr, u32 core_code_alloc_size);
 
@@ -357,9 +360,6 @@ struct pvr_fw_mem {
 };
 
 struct pvr_fw_device {
-	/** @firmware: Handle to the firmware loaded into the device. */
-	const struct firmware *firmware;
-
 	/** @metadata: Metadata loaded from firmware headers. */
 	const struct pvr_fw_metadata *metadata;
 
@@ -456,7 +456,7 @@ extern const struct pvr_fw_defs pvr_fw_defs_meta;
 extern const struct pvr_fw_defs pvr_fw_defs_mips;
 extern const struct pvr_fw_defs pvr_fw_defs_riscv;
 
-int pvr_fw_init(struct pvr_device *pvr_dev);
+int pvr_fw_init(struct pvr_device *pvr_dev, const struct firmware *firmware);
 void pvr_fw_fini(struct pvr_device *pvr_dev);
 
 int pvr_wait_for_fw_boot(struct pvr_device *pvr_dev);
@@ -560,7 +560,8 @@ pvr_fw_obj_get_object_size(struct pvr_fw_object *fw_obj)
  * between the types defined above (and in pvr_device_info.h) and the ABI types
  * defined in pvr_fw_info.h.
  */
-int pvr_fw_load_metadata_and_device_info(struct pvr_device *pvr_dev);
+int pvr_fw_load_metadata_and_device_info(struct pvr_device *pvr_dev,
+					 const struct firmware *firmware);
 void pvr_fw_free_metadata_and_device_info(struct pvr_device *pvr_dev);
 
 /* Util functions defined in pvr_fw_util.c. These are intended for use in pvr_fw_<arch>.c files. */
diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.c b/drivers/gpu/drm/imagination/pvr_fw_info.c
index 6a177548594b..06a9a8b78153 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_info.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_info.c
@@ -232,9 +232,9 @@ pvr_fw_info_header_validate(struct pvr_device *pvr_dev,
 }
 
 static const struct pvr_fw_metadata *
-pvr_fw_load_metadata(struct pvr_device *pvr_dev, size_t *device_info_offset_out)
+pvr_fw_load_metadata(struct pvr_device *pvr_dev, const struct firmware *firmware,
+		     size_t *device_info_offset_out)
 {
-	const struct firmware *firmware = pvr_dev->fw_dev.firmware;
 	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
 	const struct pvr_fw_layout_entry *layout_entries;
 	const struct pvr_fw_info_header *header;
@@ -317,6 +317,7 @@ pvr_fw_get_device_info(struct pvr_device *pvr_dev, const void *device_info_ptr)
  * pvr_fw_load_metadata_and_device_info() - Load firmware metadata and
  * initialise device information
  * @pvr_dev: Target PowerVR device.
+ * @firmware: Firmware to load from.
  *
  * This function must be called before querying device information.
  *
@@ -325,13 +326,13 @@ pvr_fw_get_device_info(struct pvr_device *pvr_dev, const void *device_info_ptr)
  *  * -%EINVAL if firmware validation fails.
  */
 int
-pvr_fw_load_metadata_and_device_info(struct pvr_device *pvr_dev)
+pvr_fw_load_metadata_and_device_info(struct pvr_device *pvr_dev,
+				     const struct firmware *firmware)
 {
-	const struct firmware *firmware = pvr_dev->fw_dev.firmware;
 	const struct pvr_fw_metadata *metadata;
 	size_t device_info_offset = 0;
 
-	metadata = pvr_fw_load_metadata(pvr_dev, &device_info_offset);
+	metadata = pvr_fw_load_metadata(pvr_dev, firmware, &device_info_offset);
 	if (IS_ERR(metadata))
 		return PTR_ERR(metadata);
 
diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 9cbeb226527a..8b231df27a60 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -239,7 +239,7 @@ meta_ldr_cmd_config(struct drm_device *drm_dev, const u8 *fw,
  * process_ldr_command_stream() - Process LDR firmware image and populate
  *                                firmware sections
  * @pvr_dev: Device pointer.
- * @fw: Pointer to firmware image.
+ * @firmware: Pointer to firmware image.
  * @fw_code_ptr: Pointer to FW code section.
  * @fw_data_ptr: Pointer to FW data section.
  * @fw_core_code_ptr: Pointer to FW coremem code section.
@@ -251,16 +251,18 @@ meta_ldr_cmd_config(struct drm_device *drm_dev, const u8 *fw,
  *  * -EINVAL on any error in LDR command stream.
  */
 static int
-process_ldr_command_stream(struct pvr_device *pvr_dev, const u8 *fw, u8 *fw_code_ptr,
+process_ldr_command_stream(struct pvr_device *pvr_dev,
+			   const struct firmware *firmware, u8 *fw_code_ptr,
 			   u8 *fw_data_ptr, u8 *fw_core_code_ptr,
 			   u8 *fw_core_data_ptr, u32 **boot_conf_ptr)
 {
 	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
+	const u8 *fw = firmware->data;
 	struct rogue_meta_ldr_block_hdr *ldr_header =
 		(struct rogue_meta_ldr_block_hdr *)fw;
 	struct rogue_meta_ldr_l1_data_blk *l1_data =
 		(struct rogue_meta_ldr_l1_data_blk *)(fw + ldr_header->sl_data);
-	const u32 fw_size = pvr_dev->fw_dev.firmware->size;
+	const u32 fw_size = firmware->size;
 	int err;
 
 	u32 *boot_conf = boot_conf_ptr ? *boot_conf_ptr : NULL;
@@ -438,7 +440,7 @@ configure_meta_caches(u32 **boot_conf_ptr)
 }
 
 static int
-pvr_meta_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
+pvr_meta_fw_process(struct pvr_device *pvr_dev, const struct firmware *firmware,
 		    u8 *fw_code_ptr, u8 *fw_data_ptr, u8 *fw_core_code_ptr, u8 *fw_core_data_ptr,
 		    u32 core_code_alloc_size)
 {
@@ -455,7 +457,8 @@ pvr_meta_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 	configure_seg_mmu(pvr_dev, &boot_conf);
 
 	/* Populate FW sections from LDR image. */
-	err = process_ldr_command_stream(pvr_dev, fw, fw_code_ptr, fw_data_ptr, fw_core_code_ptr,
+	err = process_ldr_command_stream(pvr_dev, firmware, fw_code_ptr,
+					 fw_data_ptr, fw_core_code_ptr,
 					 fw_core_data_ptr, &boot_conf);
 	if (err)
 		return err;
diff --git a/drivers/gpu/drm/imagination/pvr_fw_mips.c b/drivers/gpu/drm/imagination/pvr_fw_mips.c
index 619bc844447b..db89a9bc50a9 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_mips.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_mips.c
@@ -9,6 +9,7 @@
 #include "pvr_vm_mips.h"
 
 #include <linux/err.h>
+#include <linux/firmware.h>
 #include <linux/types.h>
 
 #define ROGUE_FW_HEAP_MIPS_BASE 0xC0000000
@@ -30,7 +31,7 @@ pvr_mips_fini(struct pvr_device *pvr_dev)
 }
 
 static int
-pvr_mips_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
+pvr_mips_fw_process(struct pvr_device *pvr_dev, const struct firmware *firmware,
 		    u8 *fw_code_ptr, u8 *fw_data_ptr, u8 *fw_core_code_ptr, u8 *fw_core_data_ptr,
 		    u32 core_code_alloc_size)
 {
@@ -44,7 +45,7 @@ pvr_mips_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 	dma_addr_t dma_addr;
 	int err;
 
-	err = pvr_fw_process_elf_command_stream(pvr_dev, fw, fw_code_ptr, fw_data_ptr,
+	err = pvr_fw_process_elf_command_stream(pvr_dev, firmware->data, fw_code_ptr, fw_data_ptr,
 						fw_core_code_ptr, fw_core_data_ptr);
 	if (err)
 		return err;
diff --git a/drivers/gpu/drm/imagination/pvr_fw_riscv.c b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
index c59716870677..a88a2b87f61e 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_riscv.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
@@ -69,7 +69,7 @@ struct rogue_riscv_fw_boot_data {
 };
 
 static int
-pvr_riscv_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
+pvr_riscv_fw_process(struct pvr_device *pvr_dev, const struct firmware *firmware,
 		     u8 *fw_code_ptr, u8 *fw_data_ptr, u8 *fw_core_code_ptr, u8 *fw_core_data_ptr,
 		     u32 core_code_alloc_size)
 {
@@ -78,7 +78,7 @@ pvr_riscv_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
 	struct rogue_riscv_fw_boot_data *boot_data;
 	int err;
 
-	err = pvr_fw_process_elf_command_stream(pvr_dev, fw, fw_code_ptr, fw_data_ptr,
+	err = pvr_fw_process_elf_command_stream(pvr_dev, firmware->data, fw_code_ptr, fw_data_ptr,
 						fw_core_code_ptr, fw_core_data_ptr);
 	if (err)
 		goto err_out;

-- 
2.43.0

