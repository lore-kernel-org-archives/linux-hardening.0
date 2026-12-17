Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485359;
	b=Drx+r9FI/zTJFnMiYctyRVtCc7ZJpbyibhLhSUbi8o/+7WZerufZqJWItEgpOxPe6wC4
	 kdgzw1FYyKlq0ztupKr+Gs5LMThql2E52QZegyw1RrsqKqCIgcxjRc/leiNfetnqxLB7x
	 jSXEszMJOBtte6Ozb5IDixmRYOQJsSetkGx4oyAoVCgK5PUYNngU5SC+Isn4msHDjm5WZ
	 2j9Eghr6UMctefHyV2kRuMxuUiHlhSbvSOT0MPGqjBby7Vqpr3Y4ONcL78uOM5PdxC3nE
	 RzXZwxdIH4jcoKK3arX9aDuU94x0doNI8waDipzWWUpWuAYlmY0IlnWGyAiWH5rirXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=OhMd6Vb7lcLq2ZdNMtn05Q74rb6lxxqabXU8MjyUzBk=;
	b=rfJ8brmxrRggcBoTPxd6A8xBNcr8zYrw5GMlj3URhj+t7jdIPqAFu7/PzXhyf179ctwt
	 dKO2nQA8rfqhoWm9kUcNTUogBwNuAujLtO8RVc4ue6qLiKY4hYD2VgIOOH3e2Ui0FUg7n
	 VR4o+0D/so/a/VmJ7rzAU0Ino6c77y88FLT2dV817yJl2PZ6AyrY/FuiPivL+M8sBT/Fb
	 GCInoPo8seita6x9Bn1JPYZ1HdzL7lG8We4/l8IhGsWvhl6OirqpzG6PgLV82zXiLAX+i
	 VX5+sRByTE3+eP92/LpB5QKx5TV6Mh+LdlbXZuE4rrUB4905ss+xRMa8ds0oUHWeatg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=wUHetyzi;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB90606A33B;
	Thu, 17 Dec 2026 05:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB90606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=wUHetyzi
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BH5ECdQ962246;
	Thu, 17 Dec 2026 05:29:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=O
	hMd6Vb7lcLq2ZdNMtn05Q74rb6lxxqabXU8MjyUzBk=; b=wUHetyzis+AG9ppdq
	XTtHNnDjE/CeJKW0KKwsP+w4ZfcJV2D8BUFDjTeB+fDbx2s1of/ZhWSn6srskOXL
	wFP5V2OZ/F1k5KbiToN43OTXWlXW7Gv7bo0B3S7HAfo3z04FyA/aVC6GjMdAgepd
	oom7Y73paKWHXyqS55GP0j1Jg9Evn+1YKiITk/rKwne868SLrX8xH15NFtFEyn/t
	ec4I6Uy3LOmhoNlMV9ChTdluKIWkYFG/fl0opUDZ6q9sPGiECnY6rD548XCQoYRX
	bSk1yNa7P108e79jHt9qx7M0FbZAHKlGlQ3AUoMuJZza7wJlRmfeFkqHKIA/wsD8
	KR7eg==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwkx4f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Thu, 17 Dec 2026 05:29:00 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 05:28:58 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Thu, 17 Dec 2026 07:28:37 +0200
Subject: [PATCH v7 6/6] drm/imagination: Avoid loop in configure_seg_mmu()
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
Message-ID: <20261217-b4-commonize-fw-segment-loading-v7-6-c114f4b61724@imgtec.com>
References: <20261217-b4-commonize-fw-segment-loading-v7-0-c114f4b61724@imgtec.com>
In-Reply-To: <20261217-b4-commonize-fw-segment-loading-v7-0-c114f4b61724@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797485328; l=2609;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=RGa1WZPFTIO8ENUNDbL3DSYmL185VgbJ3J7saMqf05c=;
 b=Sp5TGkzXyLcypDeLqMf7Ok1FObmsF7RXWsSqg8k08dJjqSLmmWgSqs7gMspDLmb5lv+tlgNVP
 CylttysaRm0DkxZxcpoxk0g07hr+RV8vwBUM/+q8Itnc5RhUbS20DIe
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b23731c cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=QCQhwHkl_peZ8KiaWgYA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: oh7pIm0Y0YEH3UEcrUvCguQdiu4atr8n
X-Proofpoint-GUID: oh7pIm0Y0YEH3UEcrUvCguQdiu4atr8n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfX/DHJXTRDV7Jv
 J6mddWl2eVCYCI2MBCZFfjV0ZPimV/U2bMvObE7Xh3EWiSSHcui0CFvyv8NZIvPhirG1ALNFnkI
 P1xaRiy+HDrBpmIBiC38wgyFL4KmwoGZr62v8r+j7+wxaMSmyabwVR8+yjNvT9dnV7WskUovdIm
 aqmCq+OezENctbweCm6bi2eguEUwoGXW8fBvYaDYske4OsTRLzrHtnhBqFSMDbRZeXA75Sq52jd
 OLjjjXtfFTG0qDr+KRDmkYsJB9zCAV12ORspAQyYbUbAeceRup/1IjvVwn1NWoRWlocVJW9LyWa
 U3zv5W/HI8pZ7eTRPM5O9tIpKcFhD6iN5/QtWv34OB8Vq0oY6badOBtNNvWn1kfsGjroK9IT8yi
 iIvae8JhJQgZ9U3FjSwKEPXct6/k0UD26jHvEsWPR9snMj1R6T5GPHs7iP0VOGFimd4PuFk2SNZ
 cwBj7yiVRBwFjEsk2eQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfXxcBDuAwdCsP8
 TaImtZ6hD22QkCiYAYZlNntuhHo3xV8Vy5FP/qYVSq+zHEC+c2GTWeliuGkwC3MKD4vq11dox1B
 Le0t6XKDBCHmhHiJcoFXFGqwfmrsCpE=

From: Alessio Belle <alessio.belle@imgtec.com>

Use recently added API to directly find the one section the code is
looking for.

Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_meta.c | 44 +++++++++++++++----------------
 1 file changed, 21 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index a91456078331..68973ea53b02 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -353,32 +353,30 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u32 seg_limit, u32 seg_id,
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

