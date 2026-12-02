Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193355;
	b=4EUXTi9s+mcexVynStVJ2BvjKpIioPABnXuD4SyK9WnuWRaU3EBZRFoAPXZw17u/mhAR
	 1fB6TDxx2e8i6fUnBZ5yHsSytaKGNHdPpIm8HG2ImIu8mg0BqKoUU99Khq2ZqWleu8h6n
	 LLhieO6nF14pj59YLDYo8wl6eG2Seuy72cqI91HL38YI5LMLq4aGzTKrJDX4uKTMcK451
	 +T25YwQAyNs81Vrr/XutNFwz/lAVpYFCvBjmVc3O8yn9LOpdCaZx06z663f4Wqm26fN6C
	 4xunEUtrEwaAZcxEgPPLiEmq4X3B3PhiIBKeYlyUHUxaewlBU539T9HYiKJDq7NR6WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=4CfRCISKaUfvlxADLmdA9mSe+FQm0MkTvyy26GOlOBg=;
	b=3c000Q8pBZ9/wSF9Hs69dV+C9G4s1Csz8WKNvKGRuR7rZlSNnPI8KmbCrmEitybS9+U6
	 6mH1tBr+vC+P874fEhgs81dOezXYNw24BWrl6xdr2ay0P4LQugCxP4YKCAjqFhCwuUEaR
	 i2CQnC/YnR89DT3/k9j+LS16PGZIWF2nhrPur3Z0JaofW7XDXbkFFlvQsqvIYPWFUImU5
	 9JU130qxO9/ZOFVeY1yNl2vvMZoGm8N3Q/gMEhMmIX4dyzV3SzVwo1mib3oI/SFZyi/JT
	 7+V4YqQOHmIKk+KRfLgDoXULwuZJE9lf/J1xaTc6Qr94mkhtXr7WjJX+tzVx62H2dyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=IOkWs9mj;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9179606A32F;
	Wed,  2 Dec 2026 06:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9179606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=IOkWs9mj
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B25E9kC3267371;
	Wed, 2 Dec 2026 06:35:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=4
	CfRCISKaUfvlxADLmdA9mSe+FQm0MkTvyy26GOlOBg=; b=IOkWs9mjyQK5Ziexn
	aRscnI/o3zSB55tY54gsoBaDpMu0bdWdfy6/ZpPr3z0ur9hb6u4XpOb03i4ZLkTK
	nUUmWXdZzqY9/k7PgNZSSHGYT6Zmte7cSxGgL1nghqxKYXAfu6gVv32Naaa2eV1R
	IOXK41S3BRZdPXnUPfHF0HRarBe7sYYSTtWo4ZXUcznu5KH6p/Vm7hPR2AHVBlii
	bO+CXW5Vj0cMsmKnk7zyD5GVRmLw+nMjczuP5033qLAMdeoIuZdDguJX9r1j5oSE
	WVLIgO/3JNVc1E4cmPE8O6bP/j/ZilLxGbGt4Prwo6ekTj/Xa9MKp78kT4V7FtXy
	4BVNg==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4j7p3utp7w-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Wed, 02 Dec 2026 06:35:22 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:35:20 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Wed, 2 Dec 2026 08:34:47 +0200
Subject: [PATCH v2 6/6] drm/imagination: Avoid loop in configure_seg_mmu()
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
Message-ID: <20261202-b4-commonize-fw-segment-loading-v2-6-45fd5153c040@imgtec.com>
References: <20261202-b4-commonize-fw-segment-loading-v2-0-45fd5153c040@imgtec.com>
In-Reply-To: <20261202-b4-commonize-fw-segment-loading-v2-0-45fd5153c040@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796193309; l=2620;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=mH864ocXZNC25WYs2lKkZEbtfIlEtPaodCWW6jSS8bw=;
 b=RJojihqbzHzJpc9jLLjm/qcIzBEyqZtSCvhqlIz6lzalmVmQKUbsNEDoGh2RChyEqiJOAfFGo
 B00MiOPu7O0Bhla9qe/DGxITx6O0V2cZrh3ykxxudNKQCfecvKk4Rsd
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: Dl7kmacXnrT3k8DhirEWUHlpO_Izcj7d
X-Authority-Analysis: v=2.4 cv=HItWhYtv c=1 sm=1 tr=0 ts=6b0fbc2a cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=RsU-mexvXcnqIS9unQEA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: Dl7kmacXnrT3k8DhirEWUHlpO_Izcj7d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfX8xrzzX/7KX3s
 Zoi6h0hCpOC3WPxSJK43vSEpTjFZB2qbE7oozO9EEFHlKvK6jQd7LREQoQZTU2/XWhkLOV+TqCq
 bDwGFgb7tG+327A605CZZugN+Bzczlcgq/awPA8+nmxuVYEK0wxeG1BbY9aQ1iDtd9kNtgCqByu
 iKzLShTS55seu5qkkoricPbgkEY+D0lXTgNdtA8XVp+szSJFwf987whDWLsRHMG6O0U0XlgEukR
 fba9ycOfhzjjM5K+J2Gwhu1uZhszD8EqNPO9dkjo2ipCVnAuMHziiGW6Ecu+Y4j6dgdmot/el/x
 2t7Ux0ZOrsxmh7IbnP1Ik3qmEBmoaeT42TWjHv9lCXtKCAkrVntd+nZB+ykHmBy3KyM3VXxanU4
 S3WZrqSkOHqtJNpR2hJQ5UJbno5Or20vOdoxZRhUECSY4nqt8Xab59yKT93+1vjUutLOTF+3Fk0
 CFj0Qw9awoxEwTFcR8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfX88sKFQV7oaoh
 n81PGFwt5Q1fgVN0DQUfKTJHKUrqIjueSfEiUpgO/ENnTQepG9cPYTvGIFMEM/aAQOiqhNkP9Hs
 rXwOq4mTL01iNQ18EAgVPl058UU3Mlc=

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

