Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607552;
	b=vkXeqtkTcneIdzwMQKSGULTcUx205wddNgRugtWfB+SLfszoATs4qnuWJklep4BzZOjT
	 26GG61LqGLmjVI7kNTBomcGn/SoNuPQh6+zNe54lzTyx9N0k7rGDsA4465JV0vmLDe7f3
	 eYhObjz+qcl/Os37ASDmoT2g0mdqnaR9lrqmTeNZbh4JnH1RUJREEipdZReGfHY9yDgv2
	 JKVFuT6yH+BnyMbXvVJ8Id6Yv53gUetytf1mpTwROqwf1Z2J4GMFNRTgi7pvj2zQE5TBu
	 +2nPbBJ7Lsla6RmUbOzvUyohp42RYrDeH8ApdflZEfV8FgmVz3QO+P/zG5wR6tVLZJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607552;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=OhMd6Vb7lcLq2ZdNMtn05Q74rb6lxxqabXU8MjyUzBk=;
	b=ia+/yLePp+UtIZlg2Y7aHBAGgkmoLenldZJkTM0+YV3/77gs1CWpyDv3fFgB8kVCDAlV
	 OSRv6yBHGu0gYq7DSV3FTKvPOlzWxczIRGNQkivYf1hZ/0bWlIuEdiMSa/ioDIY3asFWc
	 Rd9ZP90V2villh6YGw4F5C7rI1gvcL+qBUHFofLrud++VLTL8ZV11Rn0kT/HrfOpH6uSu
	 lYWEr/RH+Wn7VJzsUqE9dnZXz7nhgF8ZdlwadZclzafrYwWc1Vwk1rv3r0sdvh5ZABxpp
	 dkYJaOIx8piiJ1PIs1qU78UbFVaEKK8lHFO2OCsJUQQjmyonDznK3BCshrXtHE8D99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=kWnzlSIN;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A20606A6A8;
	Fri, 18 Dec 2026 15:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A20606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=kWnzlSIN
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BIDfBQ7510573;
	Fri, 18 Dec 2026 15:25:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=O
	hMd6Vb7lcLq2ZdNMtn05Q74rb6lxxqabXU8MjyUzBk=; b=kWnzlSINfM7xxoAtc
	OgvhD0Zk8qwnB98V8f5RDnbvmB3I8Jt0WGIgLcfQ7bXC/bGKYd5ehQpTkhL2UVCA
	YRRsKxzDo9Aahls8KU1SzLH+NKCko7jfNFUa1pdijF0tJZsAooDHzSfu98IysuUJ
	s0MPDfJnm59PCzRJSGjYXEHvhwpL7YZrd2jBF3ZFmaYx1waWyZene87CNftKh65j
	Yl+lixkqT+WRBdb7U3LpwKX8Y+cWMX8BlhxnWBUKJ9nhDvVIOmYKwfX7d1JKRRXm
	wDyZxS64W/YTkYek0Cdo4GIMjIBowvIoOzmkxlKSn4f1QzI8ela7QNh+XfwJeH9m
	gc3wA==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80dpqj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Fri, 18 Dec 2026 15:25:21 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 15:25:19 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Fri, 18 Dec 2026 17:25:00 +0200
Subject: [PATCH v8 6/6] drm/imagination: Avoid loop in configure_seg_mmu()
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
Message-ID: <20261218-b4-commonize-fw-segment-loading-v8-6-bbb8791b2dfb@imgtec.com>
References: <20261218-b4-commonize-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com>
In-Reply-To: <20261218-b4-commonize-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797607506; l=2609;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=RGa1WZPFTIO8ENUNDbL3DSYmL185VgbJ3J7saMqf05c=;
 b=COy23cyIOTwFGEBN0dy6rfCdH+lN3y9zdDORpkeCu90huDARQ6pGR0atdaHwU0k5EJB2gOAV8
 o9JLdhvd2maAbxkKBM1agk2LT6eBcXnpQXjFglSHhlNJaKfAoYNFThx
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b255061 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=QCQhwHkl_peZ8KiaWgYA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: W5OpqsxjDXdJ-pSZobsfZR8G-nf_Fcnc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfX7b8FIfxS9zw5
 a15QYQ4GLPglN1CaV/lxAOM5182KmwWVSK6IaJ7ZNcKCjJh1agKwQTYoq1zFu0bo3fXPCFItClt
 x5whOlUpEloe2IVC5x6CeuW0iQ0Hk8eBhT7wG5BdvQbDngJtqnJk2ydl/k7ibXv9q+c4frf8BaB
 vgbKcqe9o7KKEbNsBY7xTqeroTcX03ExSXp5GEQ7JrsIegO3owEfo5WCd8Mpj2ILyHpAJai+SS7
 35YERJu8lUWmID9J9tteTOhBYo4FS3ZiFZkUBWCBzp4e67HBiNOlK0NXdgEV04JPPQIw3H2FBNN
 BG6Vdp+JLdAHdcF3gWNL44jm2u5DaDpC25D2eJaYFBzG4FEqHXVXw8XlDO+PL014FGcrxRA/jTt
 OBf1GWcGN2zV2WszjDGaaYTSEilS9HM+Hf4KQcC93bzBmLWHemiwoWWmx9m8X5qeboCHF8kwOyr
 AkblaV0d6gnLmx792dA==
X-Proofpoint-ORIG-GUID: W5OpqsxjDXdJ-pSZobsfZR8G-nf_Fcnc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfX5Nsyp3EalEbr
 2qg+9h4x0GKdvbu3YQAIvEMqamHdU7eN3Lnnb5M2etJnHN1UuP2D+KyTfcoHYlzg9zpZyk6f0Wi
 fcTiA+lQKICzfgw8qQlgaQ4+kbuCbCQ=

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

