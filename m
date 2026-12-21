Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861518;
	b=waXESAlK18odOndaj8/BOnlyEXF6mOuPotSN6cutLaURwj6L5dLsJCPiL4CV7gBCx4Mg
	 423Bjb88v7QC96jdEabQBr6riOuT0a/3DN0JCV4QywqCk39S49BtalIqgAR8tcZnbOgH6
	 PTJDTkMPZEzmjMfb5Glwzq/leC9rHtAVhfwxMpK27E1a7b6OuzhEFRZUhEZ5DbrdhSyQT
	 dHRpUFIPxCek3gCTYVvLjXghXNudsVlZWC7TqtX381YG9txv31pebZ6w657Gjr61JmEvs
	 YyWsbREorcOT/tioszQYN66lnIcjSGBz25edAM1rt1nylO8sxtkjfh9xlGBT96IHT4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861518;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID;
	bh=ryVyrgs46cRmEBSahxEusRpNEuxCxU3rUbHMFlTtitM=;
	b=oOz6Y7ftW6wdWXJczjBZyP8SS0Ii2lyKkFBEC5+nGElv2g1LNESY+1nwMX+D2tCzmMkO
	 6SLTT5TOMhDKdOUpGbgQvF5S/J56zWHBgrR7fL5HKNPjSLCSARjWb6bYgVJ9hr7wYY9F2
	 PKBJMktqenmpbwvG38sGng9WNxVdYTfydFZw9rvhSwgXxPaZOsm1yqzHbU2oGhg3w3bDC
	 D5BuVREt41RUZWnPtHDLEMw7ACCXnfhvH0db5t0MJWn0ftR8vWUs8unMhvn2Wz18y0H98
	 HQQU2K9gOiQGTgIwlu36GM7AnU8CnNAa8NaRJ/W9u3O5dJD0Fy56iMzzVYRcyS84NfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=o1XCXYbP;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73B4606A680;
	Mon, 21 Dec 2026 13:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73B4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=o1XCXYbP
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BLCqqGp4117360;
	Mon, 21 Dec 2026 13:58:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=r
	yVyrgs46cRmEBSahxEusRpNEuxCxU3rUbHMFlTtitM=; b=o1XCXYbPb1sMHInXF
	a/F3ggArhDHgoI3DSW40qTTVfxdeJWn/a2X2UWhDkmWovu+CfIU1WNX65SEK4A+4
	zJTA/qQsnKZX5hIrSNcU/1q4nOAT4d1qQ5bgviRSuZecqVn1VPgEMel5AbW3K2n/
	tFawupowVcLKBWccZhHh4Vi/UgVRb6gNoZX6wtZ5eH7LAs4p7aCSndWnffVkMxIs
	Tn8fXDcrd4Uj90NWD3bY8zAcsN2ULmymiWnQG5YW8bHPiADRyU1AKThYmr+akihy
	k6A/S6eBOfa6wRsgGujHQv+U3aRopZx6e+M656ingZcLSJsmqEEnVxkXAK4+7X5b
	aoQdQ==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jnjw11ha3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Mon, 21 Dec 2026 13:58:15 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 13:58:13 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Mon, 21 Dec 2026 15:57:52 +0200
Subject: [PATCH v9 6/6] drm/imagination: Avoid loop in configure_seg_mmu()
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
Message-ID: <20261221-b4-commonize-fw-segment-loading-v9-6-814d2f42b8a7@imgtec.com>
References: <20261221-b4-commonize-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com>
In-Reply-To: <20261221-b4-commonize-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797861481; l=2609;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=F5I7RqNs7wJl3cxjhBm2V/H63hiR40S+Q9GGGY4aKRY=;
 b=qfGPys2kVTVyw25TkJfyTzpxeDzoXfVybg5SmFqL90iyTaGwBvOeANs1LvW+w5lpwbrNjgahW
 mrRafEG+S72Ak8cRv2oqPhw+v85BAbCs8A44jOAMLc064EwHPHWPRix
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXxzZYtk0lCiG2
 WN1k2ZO8MjC7MqVw6nlJxJ9ePAWh0W9Gv1jft3vsLtewl0SobRE1v75XwGW6l66pJlBB7EJXhRB
 83Grbpxjduplrw0NRLQT7f6XOQsPPYMmWnzO9b/imSfsSdgzcPcUyKENLwCezdYxyymQEV7Tsxg
 eZbBuNksBFtmsHkGgnNgjlK1h+/KGtzQYDdXE0/9E3UZqOxLsX+p7+gfwfpz/uNdMpRCRwW7nt7
 BksS64FEP4sU4AFyJrlEj7CrFb2e8XursP2BQ34sEFz3RQyFVKytiY3V4EWAc7nxsj1mQD5uCn4
 DCwrSp4Gym04ZNE3PXPyRtmzQx0/DDqisH0Y8QYqw/FinInnX1+BbISgdUMtoWt6BXJ6ekBgdsw
 I6zyTbXDimwSowwjHLZDQF+E3D5yfb1y98RJN+CJ91ctK7jypPgKNI/jNi0L8pkzuz47lFfAnk5
 IiK2qpyoqg9UyLl5ziA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX0mF8Rpud2JxD
 c1T7khVd/Jv+yb1BjsfiNALkihLqbJstVtpYC79J1juFyNbxItKqgAuiU9UYuhRpawhUnGEMcpD
 tzS7l6+KjTLh9KZVkGDKBOocpDHGjw0=
X-Proofpoint-GUID: poZUfsxWmumH3yI2EIn--uE3Ff7Y6XYV
X-Authority-Analysis: v=2.4 cv=Uuv2pOwB c=1 sm=1 tr=0 ts=6b293077 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=QCQhwHkl_peZ8KiaWgYA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: poZUfsxWmumH3yI2EIn--uE3Ff7Y6XYV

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

