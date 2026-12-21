Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861514;
	b=Tl4Qe1jcHdWA5jCGU5uAPyVz3kaS7bypsvlSw5m2pqoESpV+qEueT5kXpEygKLgmEEOX
	 tCSe+0f6ccYUCyFv9MimdCjZ5zeqvr5RNcN7dALRlOJNUsi/87NsE86Wgy6jtE8ErlNxy
	 ZNsU+pnOopp43g9lf64swIz4VNv1MIQbZp8CZJ8TPGBwi2+6WXRAV04n0joKEXPeuOaiQ
	 mhUVorxzVZ5Va28mzYVIMf2UL0xpQZhwK3P1W3BefPxuN622rmq8SqDSsyA3Yicz61YIl
	 bRk7k++V0956WTTaPDLAvlCYjFChiwEjgsOVbJsDTKpFdW7AVjbHIId+i2EagDLgYsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info;
	bh=D9V7LjALRjAxJQV0DeXuoB73MfHkFRybuuSCkbqq6WU=;
	b=jhZn1W+DEvHYoqIb+QUBkx+Iq3JaBiXselzZD7PEfSpJe5jXhh6BmkABp5IwdFh0mQzA
	 yfSH/MldMkBV2m2KzKvTma7V6zRAqUtGzSIwQ/X4GNgdLiK72LqJcq81DdK/Q6P/L/Il/
	 ajps2WxtBgc9WQYuqm28Pl0XDUNZBO5bGwYE7Jvv5anu0nB8qR/f3WtTvJiIry42voFe9
	 DI2C1vafp0QLnRGmsT0QboQFUJBtlpNPw+nDdAwL/uFTxZYU7gF5yfd0WmnRkhujw3wb1
	 zW+CgGnS5VElqUnX48N7NuTQredRxQWJScr4eSali8snLyjG62W5ZoIUNV5OzW3GVww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=U7rLvxF4;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E350606A31A;
	Mon, 21 Dec 2026 13:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E350606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=U7rLvxF4
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BLDhkNZ4055723;
	Mon, 21 Dec 2026 13:58:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=D
	9V7LjALRjAxJQV0DeXuoB73MfHkFRybuuSCkbqq6WU=; b=U7rLvxF4X74zxuQHE
	Q/Y0rlEpyRa+oJImyhPKBPP8CtK6iW+z9cMoJV6b2FTod/ALOmFfZrVftQbjBBQ+
	YdSGA5B1roRNwRsE/tV1QogAwes5gQgAZbdaVxysFdos6svB1+esHEAR4ePFF9an
	KLuCcde8j9/UNOFRAMXv2DCN/iMmParSataz1+1w3X2VcTgXyMyxmL3pclJU+FJQ
	rASV3yE19QhKhOlYbFQaNWOvwBzK9aC8V3l8iihUFpNoMo6dGID2RpRHNCgV09Un
	ojT43VFM06boGFhnkH63Th0VTBE3O2JLXscufxVh8oxZ8RSRmWKIMYR3mcaNG9y7
	Pjfvg==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2whbpr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Mon, 21 Dec 2026 13:58:05 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 13:58:03 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Mon, 21 Dec 2026 15:57:47 +0200
Subject: [PATCH v9 1/6] drm/imagination: Remove get_fw_obj_gpu_addr()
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
Message-ID: <20261221-b4-commonize-fw-segment-loading-v9-1-814d2f42b8a7@imgtec.com>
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
        Alexandru Dadu
	<alexandru.dadu@imgtec.com>,
        Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797861481; l=1490;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=2n6xXeVhU67GKwWE5tFTn5ym/HP5v72x0+V5POAUCQ0=;
 b=phu0NtIwS/7fHUN8Lu9lP3+pH3ffObaEGggwKVPHpbRnwdwacN11k7/C+daA7BWF/JHqJXJ5g
 bkSvupZezRkB2h93tFBsv1+sheENZLGbz/GxluRdm1uoFYbPHaPnHgK
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: rdPlo2T9_nLBEx3ASXNN3BQVXcMpgW9x
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b29306d cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=IP9JAmHCEJnWvg-4tKgA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX5OGoaU2cT9bJ
 Sfh/7X2kA8cSBiGWe0cKxyYoSC5PCRXha7j2hn7H5vfze/3FEIBcb1Khsq5JPfVIUpyJ9kNtZnJ
 eEKNfT7qGJdmEL5auxmsi4gNQto7bFbDhZzsAXMH79WGwodKobkjadB8lm/9jzzvFsQy3pOO3N3
 mMTeLJNWGdUFlue5+Eyk7s2dcGBeSy2h7DyxXhCjS7C8FvP7OJJIQn7JcBgKacXDGTky5Gi1ZSC
 o7cktaumeM+0/FY+Pl19GW2EuIwVeKxBOs3OvL6TyU5vnP7Ksckxwzpw8sdcOMc1fJpRw5jpxX2
 nsc6P5XrN+w3TQ13RqZrSChsnCJEwQsIS1yZFHu82XGgpsGA77AeC4JqlnEMX/8j64gENj9Zg2y
 u6EZ4vzVoFg2SUbTjTfbZ6/udGD0hyvfths+Ix6OEjUEsp1MPdCLQzEiFEIqIvtPJi/sKto0Gxj
 l6SFKK2anxZdyYJgBzg==
X-Proofpoint-GUID: rdPlo2T9_nLBEx3ASXNN3BQVXcMpgW9x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXx5GDaXI6GiHe
 XhjkYg57p0gbMZdDY6AiTgamJCJXRRAcqJkEDVkDawsvpbqylDlHLyr1QhsjRyLTZy5QOQgQcEw
 JScBf89STk6XCwOYvVtGZ9XgkwXZqy0=

From: Matt Coster <matt.coster@imgtec.com>

This is just a duplicate of pvr_fw_obj_get_gpu_addr(); use that instead.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_meta.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 41f5e9ddc7f0..7b29c2f4257e 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -356,14 +356,6 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u32 seg_limit, u32 seg_id,
 	*boot_conf_ptr = boot_conf;
 }
 
-static u64 get_fw_obj_gpu_addr(struct pvr_fw_object *fw_obj)
-{
-	struct pvr_device *pvr_dev = to_pvr_device(gem_from_pvr_gem(fw_obj->gem)->dev);
-	struct pvr_fw_device *fw_dev = &pvr_dev->fw_dev;
-
-	return fw_obj->fw_addr_offset + fw_dev->fw_heap_info.gpu_addr;
-}
-
 static void
 configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 {
@@ -383,7 +375,7 @@ configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 		 */
 		if (layout_entries[i].type == FW_DATA) {
 			u32 seg_id = PVR_FW_SEGMMU_DATA_ID;
-			u64 seg_out_addr = get_fw_obj_gpu_addr(pvr_dev->fw_dev.mem.data_obj);
+			u64 seg_out_addr = pvr_fw_obj_get_gpu_addr(pvr_dev->fw_dev.mem.data_obj);
 
 			seg_out_addr += layout_entries[i].alloc_offset;
 			seg_out_addr |= seg_out_addr_top;

-- 
2.43.0

