Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634604;
	b=xeypylTaJuEK++DNZkaX8qtQeEnFjWkCzE0dtjP9slWqT48FrB9w+PMKUJrGb64axwxp
	 XkLNXDpQ7R7IRb5+48nBCXENEXYlnjTIk50VWbBNj/XdLm696LpmzqJPFXNJI5+BaUr3O
	 10jtAZN3Ou4He+KERVYqVXutaxsZStD+kOD9orUYPpwy4eEupzGtJSjR0C/bsHU5mQH0w
	 J62FuI/je1qlU/Id2gOuOXtteo5M0IGv+ZrCjFpMx9ig7G1Y8SGIEFe6R8WD72TVuAbVU
	 JFdZfi35BpvCN+dM7DPZK5v7qgelPIByz7SndFv3Iy/Y9KzfESLW1DOxQqjOKpg7alw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis;
	bh=4CfRCISKaUfvlxADLmdA9mSe+FQm0MkTvyy26GOlOBg=;
	b=yPb5E39g4NLgK4jJaIWHWIfIZhlkqHeMeAxXjix1heQjjm6X5WNZT3mlwpzdFQeDyHtO
	 1v5MpIE0n2CXd3vuFYrgHUzmjt1U/GoRg4x7/FBQ3QGNAlxWQF4UeOaiMpRCvskKUbxvA
	 NtDB+/OPM5akoSCFIqG6m2Vj0ziazKxslEUtqf3x7khMCAYfe9lrpsRcYgJ8u8KagQnyn
	 KS5tWshPY+6GSo0viEsFe+gmdo3uBIqgOADkzOlAp/6ipzuUx5aKPhczfIsr4MbKS6DKI
	 vStLrTWTcQn+4awo32AlWxJODOJzDYjam8EU63ZwwKTr1ESAb+fAWQY/ZHGnfbwFwnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=OxKErkcL;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A912606A330;
	Mon,  7 Dec 2026 09:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A912606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=OxKErkcL
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B76nCxv4107841;
	Mon, 7 Dec 2026 09:09:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=4
	CfRCISKaUfvlxADLmdA9mSe+FQm0MkTvyy26GOlOBg=; b=OxKErkcLe5uu1XDrU
	rQC6xrmYSwY6QGWMTOgqdjZVxXIzFjyYfJ5OK1JmLrioVquWCV1fgRBwQxOJD06Z
	zSXFOId38CVylU7dpcY9/seQzBCspQZwK4WzLethS2DElC8nzZerWW34JGRc+/1n
	KDr5TmwnEEYcPz/geruSje25VeXFnggpY/PN+/E1zLyJaAWlfbfvGvz/Tsct+XlT
	KGrrCL0G0gjiT9oD09Ppfr7e2EbBRP7T8o+a+f1ln1C3eERyCHrgIbevFw8X4nAV
	/0cAOq95GbzkXSUwA5pe5DUZoD3jCtOIiqKufogW1gJ2eoOWX3s5tpZJfaC3yYwD
	f5HKg==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jcbjy1c22-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Mon, 07 Dec 2026 09:09:33 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 09:09:31 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Mon, 7 Dec 2026 11:09:06 +0200
Subject: [PATCH v4 6/6] drm/imagination: Avoid loop in configure_seg_mmu()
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
Message-ID: <20261207-b4-commonize-fw-segment-loading-v4-6-54f2b4e114f2@imgtec.com>
References: <20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com>
In-Reply-To: <20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796634557; l=2620;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=mH864ocXZNC25WYs2lKkZEbtfIlEtPaodCWW6jSS8bw=;
 b=iGPMoE0RUp2um17Tw6kthLdGkAqk2RBMBcYixG9nZMpbrE+bPs/ChAwHxnj9xsYXevfDUEEqE
 NGprbFy/fU9Af2mq2FpLXPkVKQYmOfSXcwSSbgmk0Z6QlN31nDaga6F
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-GUID: sK209_ObOKanUHLQZ1YzJ8_Sj32Ct6M3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX+o0v7jmva+e2
 I6UuH6+lGRO0E+hA/I+pALSkGlh7iO4Xe6Zp88CvZ8fHZC8mC6WF5O8osw7ibBM8hmdZhKMEXFN
 y5zkTNO0WfOs0TAW5B5Pm6DJe2jz6VPjnaHDtBfYsHgGx+6VsxdcdfI9D8N4c5hrI3lSfAwsppf
 cS7NZdUz4WMAHlIb59vh6/zWqqpqs3ySg5oCwjUOOyaiwSkW9BhfIhlgqAfFpjbdKnxJ/vexXnD
 gGpjx3M0scFLppQTopEDq9/5O1sUz+heAinyjPM4fEsXvteNR1HAHM8rK4o7VNhZMS4OIaG1C7R
 Zs3HlJvK87dkDcp/kGrgmqsIN7sTCtHhzurqrV/m+a+YFF72saC18l6b/uimXyLMIfg9+KBOeAR
 ms/DDtlkmV2KN/q6TgbiVplbKnQkwUgTxTLRAqaQ41CywhCdP9qsolPCBc1lyuNLaTk0tvBwICJ
 PrsV2QiELOvfjVc+FwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX7SAALIk6XQJF
 Ujin530st2YydRqjElVc0sv8EhFQ13pIrSHv9Cecx5bNdQE+WzfFB/6DORdE8t7jvDCZ9tFi2G9
 E4iE90YzMth/jlkOhxsUrgbc7IvITGw=
X-Proofpoint-ORIG-GUID: sK209_ObOKanUHLQZ1YzJ8_Sj32Ct6M3
X-Authority-Analysis: v=2.4 cv=GpfXaU1C c=1 sm=1 tr=0 ts=6b1677cd cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=RsU-mexvXcnqIS9unQEA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22

From: Alessio Belle <alessio.belle@imgtec.com>

Use recently added API to directly find the one section the code is
looking for.

Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_meta.c | 50 +++++++++++++++----------------
 1 file changed, 24 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 53143a6ad2ca..92f54c846169 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -353,32 +353,30 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u32 seg_limit, u32 seg_id,
 static void
 configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 {
-	u64 data_seg_gpu_addr =
-		pvr_fw_obj_get_gpu_addr(pvr_dev->fw_dev.mem.segments[PVR_FW_SEGMENT_DATA].obj);
-	u64 seg_out_addr_top =
-		ROGUE_FW_SEGMMU_OUTADDR_TOP_SLC(MMU_CONTEXT_MAPPING_FWPRIV,
-						ROGUE_FW_SEGMMU_META_BIFDM_ID);
-
-	pvr_for_each_fw_section_desc(pvr_dev->fw_dev.metadata, desc) {
-		/*
-		 * FW code is using the bootloader segment which is already
-		 * configured on boot. FW coremem code and data don't use the
-		 * segment MMU. Only the FW data segment needs to be configured.
-		 */
-		if (desc->segment == PVR_FW_SEGMENT_DATA) {
-			u32 seg_id = ROGUE_FW_SEGMMU_DATA_ID;
-			u64 seg_out_addr = data_seg_gpu_addr;
-
-			seg_out_addr += desc->alloc_offset;
-			seg_out_addr |= seg_out_addr_top;
-
-			/* Write the sequence to the bootldr. */
-			configure_seg_id(seg_out_addr, desc->base_addr,
-					 desc->size, seg_id, boot_conf_ptr);
-
-			break;
-		}
-	}
+	const struct pvr_fw_section_desc *data =
+		pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_PRIVATE_DATA);
+	struct pvr_fw_object *data_obj =
+		pvr_dev->fw_dev.mem.segments[PVR_FW_SEGMENT_DATA].obj;
+	u64 data_gpu_addr = pvr_fw_obj_get_gpu_addr(data_obj);
+	u64 seg_out_addr = data_gpu_addr + data->alloc_offset;
+	u32 data_base_addr = data->base_addr;
+	u32 data_size = data->size;
+
+	/*
+	 * FW code is using the bootloader segment which is already configured on boot.
+	 * FW coremem code and data don't use the segment MMU. Only the FW data segment
+	 * needs to be configured.
+	 */
+
+	seg_out_addr |= ROGUE_FW_SEGMMU_OUTADDR_TOP_SLC(MMU_CONTEXT_MAPPING_FWPRIV,
+							ROGUE_FW_SEGMMU_META_BIFDM_ID);
+
+	/* Write the sequence to the bootloader. */
+	configure_seg_id(seg_out_addr,
+			 data_base_addr,
+			 data_size,
+			 ROGUE_FW_SEGMMU_DATA_ID,
+			 boot_conf_ptr);
 }
 
 static void

-- 
2.43.0

