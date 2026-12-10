Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912784;
	b=0irkokm3tyEiH+EQc4EUwhtAKwBqW+fLqpUTYV4Kecet+bOTkIUR1q17fDqUb4YCii9X
	 qVDE6QfxF1u6P5QHnPVmcREORfdgoRJOW7NMKjTeUu8DUWe9dkY4Ovy1+4l8I94GMNLbu
	 VXtnxaSl7VzlQvB98DrJc/6JY3CT2JSrk2tw0/shPs/GTii/jTWnRTfXJH2bhOh4etT6S
	 hAzbMW6h4nR3OZ3rm+HmraEU19nU7HLoCZdZ4hu8cAWc2lXR0h3ehpmzaYfxep04KSIsO
	 jH1Dh3jwLfgJAGJgucd0PZrm0UG8MVgUi13yXWMqYE3upPRvwhAxpGZRcYa+hgQZ7Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912784;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info;
	bh=D9V7LjALRjAxJQV0DeXuoB73MfHkFRybuuSCkbqq6WU=;
	b=DcaZktrZdiL4Ud+Y+nuqVe/QaHQIU9bWfaOkqItrSjfWZ38tB2s22TrzU0N3ddLgaFG9
	 JobblcJ8TnUdQfQefFYUfXBe3m66NqzwTfDJ0ttYmMq81RvpgUXKL4Q+esR1/LoT6Fjbw
	 6dMib+6StuHiB88BylzDtiLlTZm4cdGJytkV8JuFhHKtbx98azXV/ApWE2VEYdXssQnR0
	 RlwDV7DRikf71gnIFyoctjuNhS8KOdEDO9rd8uveilo8v/ZzG2U1fTiYH6RJ4nMdNl56K
	 AkloBkA6+kK/k6nQMINRSeZavpQ8JGwroZAkHy9pvNN1Z1b8ZD+602SByRri46y59Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=KxxTVYqX;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA1A606A33B;
	Thu, 10 Dec 2026 14:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA1A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=KxxTVYqX
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BAASIQr4121155;
	Thu, 10 Dec 2026 14:25:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=D
	9V7LjALRjAxJQV0DeXuoB73MfHkFRybuuSCkbqq6WU=; b=KxxTVYqXlt2eJf/03
	DpOkytgPrSnBsmwmIInLYN++3mYZBQoKUFh9RgINJ84ksIi+d0C/5Hh3+lg/miD5
	HOE71B03llpbgyl8/gIGSute5YHdsSNsV/ZyHdl3ppVVUoodaTArjQjbSgNvPDX3
	uvBHgj5HPKj1HARXsothczDaW5QPBg1WvewgTxUoOn3hb5ViRCBdLhoDQZOakoio
	4g6xzKcGxC8NhlyPb/HLEYMnnzbBSlXJS60sOOygEG9hZLTgwgk+6eNonccCztHN
	VYf6eJe+DrulvYe6+oKlihXpyeVwjMEm7D6hG+4BHHNyBJNapV9MiPFHvQ70+E+p
	KuIrA==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffjjwy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Thu, 10 Dec 2026 14:25:43 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 14:25:41 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Thu, 10 Dec 2026 16:25:19 +0200
Subject: [PATCH v6 1/6] drm/imagination: Remove get_fw_obj_gpu_addr()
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
Message-ID: <20261210-b4-commonize-fw-segment-loading-v6-1-0fa295634bfc@imgtec.com>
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
        Alexandru Dadu
	<alexandru.dadu@imgtec.com>,
        Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912739; l=1490;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=2n6xXeVhU67GKwWE5tFTn5ym/HP5v72x0+V5POAUCQ0=;
 b=lrNAPeJh2ok2UN2lelBhaWY3moJgn4eF4DCyZBVdTZAwO/NkIAdrk53CQs0v2aXAhuBzOADbR
 i/TXaKrgkEgD0pt85HfZDclbZlCIs7BuaQRW5UYGufkbeqa/bNb82Lm
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-GUID: -ZF3SGdVB2jjn9R7QkZSYZc324lx5G_4
X-Proofpoint-ORIG-GUID: -ZF3SGdVB2jjn9R7QkZSYZc324lx5G_4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX6kmeUn4a2Fca
 7h3YsbqthQrSTgeWgFOfWPAGIQb7/IcI9QwExy0X3/fgi/+etmL7zSAIzPrJAE+lCa+MFwcHQyz
 +aFztzUcjxEaIvwhKV5MComzVB6/wJnLQF+G30E4MYo3d+h3im5F73H0REDjHtJDTaID+qPrHeJ
 3qZY4rYmmFhXCN7aAK7EsQcQsU8EjdSnpkhSSDuFktXkouD34W94yjxxmfZsaOi44TQYBJBp4sI
 xXIYx4TAW8VP7QS4N9QttFy8qorVS3O+yxAPfk9tNj2HsOeo6BNS4ywhN+I7g1a/7VIKjs0Njy4
 VXBUPMOwNuoh10PfIXXsCI6oHW4RhIYgZmGkpWNAj3X9lXhPmFhQiD+Zesgzwi6Dh9yOEnZftf0
 YzxatiYlxvGhsH0tMU0ApFoZHFMi1Mb6FnK/5Ms/LFDuu/jLZtADX/WDYNe53qd01kFaZTKKiwV
 t+4lYYF0v6TJrr65JqQ==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b1ab667 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=IP9JAmHCEJnWvg-4tKgA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX0bJ18BElnSgf
 X+olF9fwZCnHtNVxoU+woVXF1dhIWC5BEzwa+q5+Hki6s4lAClak03ib4lc5qUIlbe8QgwqLqRZ
 aJbvjENzDmgeu0dUYOqnPBoCmE0og+Y=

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

