Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797962;
	b=JbZmAGZeZBMbke/14DvhcufyEPDi5R4eEf0UeaDkuLfqGDWh+ya4rkC/s5UXkWWWpFLL
	 8JIKcihpEe/ryopWjWA4AeMpCnHTbbnj+/rwvG5RWsVbeSQ89S5Y8Ts2JXpmklpli4OG/
	 tCMuHUH23nrVy0pRLXgWLZqzqB/MyIdoxsXIULEMoYsmTOJWi/GWuQJ5feu2qTGbmydGC
	 JBdTOgcc4/3qs38rmWb416hegUVOUx/ta9uMSTpxlDMFZAukgXEiViidoE+YxGEkTOl28
	 F8TOYlEREQCnut13kig4X8+GIdBgi9DEyWPlh1BcdwGR3xwn/wH8jdXbd5N8JGhZ+YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797962;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=4CfRCISKaUfvlxADLmdA9mSe+FQm0MkTvyy26GOlOBg=;
	b=QRI5Hf8IPXA93Rsyw5UaSlKD6URIlkyNzhT6P4rrsh+Wd/Kw0RqoMLy2LL9I5NyKFtaF
	 IO+BIdY2v83eHW7cYGwSWUT78Gw5lgUMc1NYu5XRkajxp8pEi046SV2jKKxZBTNkbi3+c
	 ZFP5wdnkFK61H0HW5l8KSgOxnuqz/N2LUfhml0nJeHeiOK1ToUrsQ8zfC85siVyUNx7es
	 g7JpXE/WbgbArupQi/xua/VzuCVceHHsgsxRlXwibBQc22FABaekG2PzQFdYJ9vDCIaz6
	 8pD8Cs0YrstHWayCkGhfk0qaQe8iMyYtkEL4a0/jlJ+A074T8E4IyUdwk0bZSj1pjnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=AgRpaYIr;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC62606A330;
	Wed,  9 Dec 2026 06:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC62606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=AgRpaYIr
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B96UHc2882804;
	Wed, 9 Dec 2026 06:32:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=4
	CfRCISKaUfvlxADLmdA9mSe+FQm0MkTvyy26GOlOBg=; b=AgRpaYIrCB7/zBPMH
	BQJLVXwmlCxtcjQH6CThX5pTKe66qbgStQAfnNKMTXmdKjW20Fzdfb+ho/Ut3RTd
	78F4zfJUsEtEIa8EeaZe4sWosRaCaSv/xiWedf8BPfjDmbTRzy/874dWP9g0mG8w
	ktTBRHoPm/l1PWHy74s0MClCgNBV/C79Qoz2tXAaa2oDEGDt2wGSNNq9vg0RMsOX
	Y6J0kVIKem6gBDJNd6KJ4XOBlBRQ3hc1RB2/fxtB73D9Xe+DZ/ygvfQtA1bLIWB4
	fODprAnKg41Fqhj+7GRXBHgVV4oH+pPopPND7CP2ZpqOsRviFOvxlzjg8JtZyIIz
	KbIwg==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff16c0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Wed, 09 Dec 2026 06:32:04 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 06:32:02 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Wed, 9 Dec 2026 08:31:22 +0200
Subject: [PATCH v5 6/6] drm/imagination: Avoid loop in configure_seg_mmu()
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
Message-ID: <20261209-b4-commonize-fw-segment-loading-v5-6-baa12b04ed20@imgtec.com>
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
        Alexandru Dadu <alexandru.dadu@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797910; l=2620;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=mH864ocXZNC25WYs2lKkZEbtfIlEtPaodCWW6jSS8bw=;
 b=an1oGG7N8P3TqTts1a64UL5hfCUcQf9OvaeMmQhs3TInt6dwjGcXFKtsp63drg2Ve29yQlxhz
 q/Aui/necgdAhRwBefiWtKpFbKbk4WxlyUktcq3c6ZQxuHO1O/0Skpj
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b18f5e4 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=RsU-mexvXcnqIS9unQEA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX+MLW5WPqQ9jJ
 2kclF1TYeHfpXq+7zUhvgLcvjk5AdgVK3WFtSUAcpTFk62g7ObLuofRFtWCbL7c3J8jwJ/Ml/xw
 a4ZDWODe/p63XtbtRrqkw5qZ5z1G1DAJSkr1O0mGagUM3nb3okUIfNfmkiyxKbVwYixtV9WSxXI
 dBm71C+wSaG9K7SOPn+SbLLXmnPEb7UWN3QK5swbzV0CrfxwmGlEVJwKTbM19aAo36kpnULVker
 TTJclwjXSARu/rQMkE3SjFIdoxN8Cw5tkoe5dG0Ouuu6L0p/FvyWJDjL2PilTT+DfvN0qTWNP7R
 FgT5UxVm7Qbc4re3auYLEYRHLzndspkEG88TY9nJS4Xtt+wEj5wZC2aOqm3xtNzQJYpQyzArb8b
 IPZQsHl3oukM1uu5jyHsW5y+PNYBsbdcOgOWyrkMh98S83QLOGZ4dna7TVqw8SHWWBftFrjoTg9
 4SVmgjn5yKSNzubk93Q==
X-Proofpoint-GUID: 5nkhF03hDMyeRMMGPVPrzLv2I8MQqeUi
X-Proofpoint-ORIG-GUID: 5nkhF03hDMyeRMMGPVPrzLv2I8MQqeUi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfXwSIakJJxFojO
 LUyJ72t/sL04SV/IDcWY5fMWi+Y9bC4QmJr+gONfPQz6OBww4CBVtNjAXH/FcCFo0jdzs9M1SLr
 +dozg3PsWaNrd4Dh33vf4k8eWk3VdxI=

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

