Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797961;
	b=ind0xONJREc+oNLSVVj77ot3h0nD5ZHMVbovyEblNbxGG2Noljwzsv7kO0cAVYUYrbAP
	 tl7d2xEBnRolitgRM3mD0PEqHc8tnTiYJ9rXMHKJGj7VYA/gUfn3/nTsqRkozh6MqssM+
	 FfbxCk/2Fzk912wQ72LswrAAAw3SYmu+9LhSu+KQ/uCZrh+OsYapaQJvc90e6QQ9u4HF0
	 66RRXm/4GSAJe74m7wXaN3JttHsTc6v/rEVGofTG/jN0OY1K6E3RgnjtmZM2QkH7wizAu
	 CkJ5PgMtDbp0XV+oxTarcvBLlQmjE51uUkZlVzC0Wd/gmSQMf3xheAlros07aCZMUtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797961;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info;
	bh=ce5JvCWjxkbLgLwIua+N1v3pyOdandUPeaQMGVLon3o=;
	b=0oSQcy3VHabXz5SUoonjqui7u7sCAnZLXzbOZuOkvh45XKEJCFys2JEbj3xT1VkjYJ8H
	 S5tSp07pdEcuHs7mu+Zp+OHvazZTRBQtwayr2+GjE+4DBk4qo7BZrtPDwyTFtT1pdH77T
	 81C4WIZxIX6g1gDJLO3SlpsxJItT+0ZIxP75mEr7qLubPqwMcbW/D5YX9vhC6XxPU6RTg
	 AjBRpPIn8TpFe8GsKFNJNbuCjLXcR3/gChObXqK02rUXMxNWy/kr1bXPOR66yhKm5ThP/
	 0d09YeY6lHluw1MdsrwzwoUYU2/ObR2w3BEl+vH/mlJymzB2wOT1p75BU1sVY2CQtqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=WuZDDCfG;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E298606A681;
	Wed,  9 Dec 2026 06:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E298606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=WuZDDCfG
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B95nw9J931121;
	Wed, 9 Dec 2026 06:31:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=c
	e5JvCWjxkbLgLwIua+N1v3pyOdandUPeaQMGVLon3o=; b=WuZDDCfGPKxFoicpt
	4FKxroDqyrWaUXv1cB9HbW1zwtfywG7tjk9bNTZQvHP8VR8XrNfEFC9a4mXVsJ/n
	WgjsUIRii9UBoRgaQxx/UEhsDIgFCaeMcWQN8jaR46ewXaO6WZZd8EOjGQgpfTzT
	HgtjvWyCLF9ahqpxyrnmCI8JHxvBiLmDyMi8neHPMqOPj/XnZ5U05Ccsyw2gIrPs
	Z8E9Oy0Mgv59nD5aIU1AaZH6XpurSIxo8jg00Gr2i3QUq8uCkbuJg1ru8v9ulTWi
	ScaKzgEc1IFZYglxXhH6OaKJdMPVBF2HG2FO9FrT2hVOyvVzNcv4F4XRdrfpe02Q
	AWtNQ==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffhb1j-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Wed, 09 Dec 2026 06:31:54 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 06:31:52 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Wed, 9 Dec 2026 08:31:17 +0200
Subject: [PATCH v5 1/6] drm/imagination: Remove get_fw_obj_gpu_addr()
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
Message-ID: <20261209-b4-commonize-fw-segment-loading-v5-1-baa12b04ed20@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797910; l=1492;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=8iH000nnA3gLzcQQjDaJ6UCxN6ehPOwjRAQyE4EjKEM=;
 b=WG9G/e7tHlrEdhWmF9s5dd6ZL2S7cTXmmgiPa7U1KokWnmknWnAmmveZMCguSogrmgj84pwZK
 38FoRFyhPP2Cl1Kwfp3RAQ58Xpt9zkzFfL5QGun/YneNgz380kbhGvk
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-GUID: RyuOMxxYcgGES9wn_gfrQh75ipvwbv5R
X-Proofpoint-ORIG-GUID: RyuOMxxYcgGES9wn_gfrQh75ipvwbv5R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX9RbMqpTafpMV
 6RnRVYieTY2r88HYpOZ2aVkF00SEBItSdJn76wcNRNLTZCUmtEaigY0D1zb1AQtuhQX4mp/rzZk
 bGaqAyjKKkEGENn6xDNIgk+75lOJab3Oh3WjF3e5nJOS6/Xw+j6iZyYajTd8TNV8wvUeOtKF6KL
 4wqYS6pH+GQMRnIsltLFHoiIcphjKzlZmZosjNM6CQugUNDYSCXHRlRENIzdfxaTGMxDPLuQFWu
 xex/Bjqa9my6P7lk8aZcNJdQAM1g1KUKCOHNDd30vz9H46nh6N53wqLed+JNeJgjnso3CrQUXfP
 Ad1AJwTyLb+cBRdhibtsC6POR4Wr1IcM+HZgUsqzWrEOfiLxprcJIkH0EpIzEwbgcApnTOQdm6i
 fPRw2i2Ei/2pIsfdGGXphRzuCw9RbEb8lEabionqvTsmNhY+R5DJgYYvrqA+R5BQAS5Ceh+OhrT
 P/n10qRrPsQkYzgo3oQ==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b18f5db cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=IP9JAmHCEJnWvg-4tKgA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX7bxyxQsgg0WS
 +Uc4XbY8PcKeHT7ew57Jc7xMxBhkzLbaQlBOj86DlgkhoKhoa7TsL0igdyY+wRRyMqK2jYiyqe0
 8EBiRAMBuCYS2MoYIKoZD8pY0pYb3Zw=

From: Matt Coster <matt.coster@imgtec.com>

This is just a duplicate of pvr_fw_obj_get_gpu_addr(); use that instead.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_meta.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 38a91dcb66cb..74a0e4d255c3 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -357,14 +357,6 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u32 seg_limit, u32 seg_id,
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
@@ -384,7 +376,7 @@ configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 		 */
 		if (layout_entries[i].type == FW_DATA) {
 			u32 seg_id = ROGUE_FW_SEGMMU_DATA_ID;
-			u64 seg_out_addr = get_fw_obj_gpu_addr(pvr_dev->fw_dev.mem.data_obj);
+			u64 seg_out_addr = pvr_fw_obj_get_gpu_addr(pvr_dev->fw_dev.mem.data_obj);
 
 			seg_out_addr += layout_entries[i].alloc_offset;
 			seg_out_addr |= seg_out_addr_top;

-- 
2.43.0

