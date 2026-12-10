Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912783;
	b=JFC2ZRh3Cjfnm/kQzxWcYELtiIZlL9Ydg4WQERT6b67Ld02EzyqFZHAmKErBj6MsBQWG
	 TYCTQ8p1JqMaaYKUvY5Vk7p5YqFiiO1Z46HiLdveIOn54ZGicU5JB3BYMBsNzniNI4aFg
	 LiaR+FFEelAUV5UPG05hJwyYnKY8hMnABb2Ai6eGNlpzr+v8Qs+1pg66uBK3CZ9qmLdpz
	 r/B5qejKOLdTb7RC7ApW2uIDCxCDFx56KghmkGs0OdPH+carXX9NL8M1XQpZg10A/YSQL
	 h1lKDUmCth4D9mlP8aWiAhcug62a/5tmBSdGHeNjOu6xUWj5DFyL2+rnxRM5s/Dr/YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info;
	bh=OhMd6Vb7lcLq2ZdNMtn05Q74rb6lxxqabXU8MjyUzBk=;
	b=qLQifV/cVNTYqMJihopXWDA8c5xqR6eDk5O6V8OyuqjfADQDUuKpzf72dFTt12wURC3M
	 VJiipwoUUl+Qf03cazCgl3WbEvycAf/iqLajH18thU1rHeozrr5xJH0QkPRJKMK8I9wIX
	 9AVPOT8xLzR+BNHHZpJOiue3GJYRTtM1ryqh58UMf1FOyUAccZjuQAKiABv5bqMtebgpG
	 d78bcLZsGFu6ZzOCoNWP59rpUkW5WDLGSdrUcoDRHJbsGkRCUkWWpGj70qEgosXO4s1Cb
	 8tHPz5ONBCLifC/2ohqHeYAFfeKms8j3Z3MdJD/Em/YP0xf6mMLMIUvcrhRVESzBXIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=L113ewKo;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4582D606A339;
	Thu, 10 Dec 2026 14:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4582D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=L113ewKo
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BA5Oger3555233;
	Thu, 10 Dec 2026 14:25:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=O
	hMd6Vb7lcLq2ZdNMtn05Q74rb6lxxqabXU8MjyUzBk=; b=L113ewKoyzV+YYUNx
	65tnGOd2hw/0m7rITQqAUo5Z71eTrtg/jBQuounX4lshvTxEU96ok2PiOhqjXmqt
	Ui1VuOR9e8EcIHIgAu1sSq7UGu5/It+lees7Iqh4ljIljYy1Wqmzn5JEdv2fcZwR
	RAz3KM+h1n+v9m/Z3WYFx7G9PcqqLW49dGmNMsVs0p9H2FW7GnGXuCn1JUUj+j8I
	AHYDoyBJ05RAJcWB7cISoNf+F1m7i3h+JabnCwuKopY6KKBQhjqFitmORISqdxbP
	NCLRDYwe4+C4y4iqVh3ghnab7ccfpuAV8VC8lakVZUyg/bd1JeKF+05abN2isW23
	oXZ2A==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffjjx8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Thu, 10 Dec 2026 14:25:52 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 14:25:50 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Thu, 10 Dec 2026 16:25:24 +0200
Subject: [PATCH v6 6/6] drm/imagination: Avoid loop in configure_seg_mmu()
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
Message-ID: <20261210-b4-commonize-fw-segment-loading-v6-6-0fa295634bfc@imgtec.com>
References: <20261210-b4-commonize-fw-segment-loading-v6-0-0fa295634bfc@imgtec.com>
In-Reply-To: <20261210-b4-commonize-fw-segment-loading-v6-0-0fa295634bfc@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912739; l=2609;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=RGa1WZPFTIO8ENUNDbL3DSYmL185VgbJ3J7saMqf05c=;
 b=TlknTGmsCDl289RB1kArkyAMUdcVZonCjSUxJ59kMOzuo3q+PLDR7yBiLgu9OSc4QZVWx9E5F
 Ot3cY3bd7IEAKYTjEMDxwBz1WTye1wZGTFAeNMtCIzCwVefxTkMweD7
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-GUID: 9T1MU26Dqn8gwmJQ1qOsyQRbr0j7bvt7
X-Proofpoint-ORIG-GUID: 9T1MU26Dqn8gwmJQ1qOsyQRbr0j7bvt7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX2kPsq5dNIZq1
 7vul14ER4L+aKHiw+RQR63Jox5LJ9ti3sDlwKHH4Ycg9cvFEljA1wxNjfjCm4TTbWnibfWT6j+d
 iIqEpIAh3ik0KcE/cHqUZVCRq8t/zowsK2QoTntzinYuLcPsF0ya5R5WoBvBm8q8suEx9Of520u
 QPM4TqKC4jcrJ52UpxJuM7YTfSlKVfsTPdzbBJhOKoIKlBTI2bFY/sT7qZEZN2AvcZfiTzQeHvS
 wV/Eaqz9ESdAoibY+SER9Kr/U6bF7zf9RkmKgEiCJpmmmVJt/QCpAna0mXVnGrurceAbWg8+1vg
 FTiGSGmxSSrgdiTaf22DLOLSoHJTNBd0u1cSz23XzXcN0Y/MIjgcOd1Mj93elYOL2XYdJRjvzUS
 nUXMrItHJVPW8rGN7PKn4Xmr1tppCvVsrIgOmKhPq44vJies5L3ndBMvCjCHPZn2m2kiBZWLpY2
 tmjrm8twLSmpVaG5flg==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b1ab670 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=QCQhwHkl_peZ8KiaWgYA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX74eoQO2neqTT
 JV1Iv3YPRAmGZIus+LQLhSj+HW+3/b49hniWiyJj3y4GTP0kdzY7YOxZaKwqLwlW9+BKs0wxDDV
 dNqUE0BzlRKSLSYM2TBGyZI+pQ9aT90=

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

