Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944174;
	b=wd85EoqHQb+sry7Gnh/XETNRa/aHw2fg9D+BTXiapFYeRIoGNO1uc9q/20JNJUmrlQZT
	 1/5wPbG7L8e7tho+PmHxt1CZObkGoFDSGPUbIH5z6kTjdxsxMGh+zfXVmmIuWVSTVTPvT
	 vUsxGR4IAQtsMzy6AB3KjfOqs8d4X6RfLD6PygR6aOxxYS8zDVzNt3R7Sw14R91mviyPJ
	 duXx54NphLdaF0XGm1GxLyD5AJc3oqsAX72y7cyedfx0NLuMKqc8RPicVZpsO7NX6pPb6
	 q784BWniD9annbJ21IPaP4tQVC29msxP13z78WyYoclrmd1m3FQk/pyL32glsPAdAVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID;
	bh=ryVyrgs46cRmEBSahxEusRpNEuxCxU3rUbHMFlTtitM=;
	b=h5H/qps0joy/4W5XcpigT//lf6JTn/G6GmYf/k3GYo1W9kDieidkU+1W3HNiKzcJviBY
	 QnAw7jLdimwaqUZ5jSFL0SRdebUvaZ747q3N9m7v+Cx5TKxdFq0F26Wg7l9OFjyuFxobT
	 GgdhuV5Tys+7sVwwU+hjwluMHaJ7LCKKUkxjD/NpBcF+0NRgjxBtbHOD5BPIDLbrrxz5s
	 oojKSOeJl4R/STDzMf4i7c7a1RAHMma351sQipFut85iST3X+RgThme24NhFXFxat0Rub
	 1kM4zqJCf2i2XmKQ6tIoeaEQd9Kf5qjZVu//UTBqyECn+SEprBp4WDurC19Hncan1zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=UfPWXAjU;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8E2606A338;
	Tue, 22 Dec 2026 12:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8E2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=UfPWXAjU
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BMCeo7g2542816;
	Tue, 22 Dec 2026 12:55:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=r
	yVyrgs46cRmEBSahxEusRpNEuxCxU3rUbHMFlTtitM=; b=UfPWXAjUgxQRyJr0w
	lKW5Qgat3lNBgZWNcO/a/LRaKpAbeFr71AmCkNwXjg3vFv7gEPcBR4PTjtihIPBt
	NR79g5qZHJb9b0u6nWCQsyKBvvm+v1IA9meUOQfkjkctu0oXURBI7qfSuASbNu+D
	KIw3GigPQVrFxqbH3RO9SGYg5YefiNhe5cJJAxiKHzzAEnXuc4aXPDZjmmuSRSR7
	QEh+WCP/jtg+Vlx5uJtGDCXaW+2EHuF6Z4KFL2VVRa/YtO2ZH5GaRHPSvJtphDMs
	9R6ZzYUN0Wl1Tu5SNPEfr2SL533s0a8kZNg88GPPfeTorWjnLlyYcu3BGsJm1tcP
	ZgeaQ==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jnjw129cy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 22 Dec 2026 12:55:49 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 12:55:45 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Tue, 22 Dec 2026 14:55:10 +0200
Subject: [PATCH v10 6/6] drm/imagination: Avoid loop in configure_seg_mmu()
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
Message-ID: <20261222-b4-commonize-fw-segment-loading-v10-6-75e4b50c48e6@imgtec.com>
References: <20261222-b4-commonize-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com>
In-Reply-To: <20261222-b4-commonize-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com>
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
        Alexandru Dadu <alexandru.dadu@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797944120; l=2609;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=F5I7RqNs7wJl3cxjhBm2V/H63hiR40S+Q9GGGY4aKRY=;
 b=3naJLVgNcEJOLbkOUPmbym2KBGF7DKoiV4qBODqsnZkWRAKb2xdegvvaIVycIE5m/+MJP2tLB
 nyr7i+PFVY5B1qdlHTj04+nSR9ygpODspP56rY9gj4YIqll07isGWuU
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfXzMBOlqxrgmZj
 k+BvlOQzjaPE1rJAGXvgpsvORmr/Rw3Np7V19PyOo1HSYIjAye4xiVnQO3qZ3ZvLysL8MqglCV1
 OqOMXcF01/U0Bu0JbJnIjcTRsYIppbKEENHrjCUpPg3PMYoCKnh2cB1d1xcb8jLgpPbsFDP3E7m
 NCVz243P91SMLa0Qvu+HvC/baGcfz1YKG9qk0/SaSuiUUPa98Z+OUoQPo78MMGfjYaz9MgNZMER
 VM745U+6fTocc1V3N4dXp951hUfrLdNFjrW/CFdieSkf3/9mLVf7p/2txrDIS+J7foqSVAEJNuO
 yIzhSed98iJMaGrHG51wc54FnbZpK6hFlbgyOMDoPC1lNrHF9O0Tzm1o/6fqaVa59tdLatsJfzq
 MFkk+tA0M9xTz4asD/MPtMcHiwXyQnsO0wy0/RRbDP64Sa0nFZZRLXqH08Da8ZOWtlQI0sr5gvl
 XZmz0U22WAx6rCaKnng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX36DGp/AUIknv
 QHLVSox8y6v8cP9oixTSIAK13iauoXNNfA73zuyJs3eNGgsO8b37OxHIJWoeg9bqGp3k5WVAW1q
 5/wVZqmoy5UbHqDCIgQriKA9eM6bXKk=
X-Proofpoint-GUID: Ceb-CzuBWuyhXa8ZkfmdRDaj5wxGQXZy
X-Authority-Analysis: v=2.4 cv=Uuv2pOwB c=1 sm=1 tr=0 ts=6b2a7356 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=QCQhwHkl_peZ8KiaWgYA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: Ceb-CzuBWuyhXa8ZkfmdRDaj5wxGQXZy

From: Alessio Belle <alessio.belle@imgtec.com>

Use recently added API to directly find the one section the code is
looking for.

Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_meta.c | 44 +++++++++++++++----------------
 1 file changed, 21 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 2987076d52ce..7955277c99fa 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -352,32 +352,30 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u32 seg_limit, u32 seg_id,
 static void
 configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 {
-	u64 data_seg_gpu_addr =
-		pvr_fw_obj_get_gpu_addr(pvr_dev->fw_dev.mem.segments[PVR_FW_SEGMENT_DATA].obj);
-	u64 seg_out_addr_top =
-		PVR_FW_SEGMMU_OUTADDR_TOP_SLC(MMU_CONTEXT_MAPPING_FWPRIV,
-					      PVR_FW_SEGMMU_META_BIFDM_ID);
+	const struct pvr_fw_section_desc *data =
+		pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_PRIVATE_DATA);
+	struct pvr_fw_object *data_obj =
+		pvr_dev->fw_dev.mem.segments[PVR_FW_SEGMENT_DATA].obj;
+	u64 data_gpu_addr = pvr_fw_obj_get_gpu_addr(data_obj);
+	u64 seg_out_addr = data_gpu_addr + data->alloc_offset;
+	u32 data_base_addr = data->base_addr;
+	u32 data_size = data->size;
 
-	pvr_for_each_fw_section_desc(pvr_dev->fw_dev.metadata, desc) {
-		/*
-		 * FW code is using the bootloader segment which is already
-		 * configured on boot. FW coremem code and data don't use the
-		 * segment MMU. Only the FW data segment needs to be configured.
-		 */
-		if (desc->segment == PVR_FW_SEGMENT_DATA) {
-			u32 seg_id = PVR_FW_SEGMMU_DATA_ID;
-			u64 seg_out_addr = data_seg_gpu_addr;
-
-			seg_out_addr += desc->alloc_offset;
-			seg_out_addr |= seg_out_addr_top;
+	/*
+	 * FW code is using the bootloader segment which is already configured on boot.
+	 * FW coremem code and data don't use the segment MMU. Only the FW data segment
+	 * needs to be configured.
+	 */
 
-			/* Write the sequence to the bootldr. */
-			configure_seg_id(seg_out_addr, desc->base_addr,
-					 desc->size, seg_id, boot_conf_ptr);
+	seg_out_addr |= PVR_FW_SEGMMU_OUTADDR_TOP_SLC(MMU_CONTEXT_MAPPING_FWPRIV,
+						      PVR_FW_SEGMMU_META_BIFDM_ID);
 
-			break;
-		}
-	}
+	/* Write the sequence to the bootloader. */
+	configure_seg_id(seg_out_addr,
+			 data_base_addr,
+			 data_size,
+			 PVR_FW_SEGMMU_DATA_ID,
+			 boot_conf_ptr);
 }
 
 static void

-- 
2.43.0

