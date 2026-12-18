Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607541;
	b=O97k+/MZ2y91WYyYlJkfwnrj82+cKrDRPxNEC3pqiho+Ly9bpgcfSbJb560h11PMQR9F
	 YQojw/jyv8Axx8CITp2BdQLCc/HGtWy9SgSNmq48n2uGwy5lUrj27cBKqWAtt0UjMmPeY
	 zWKggfbjMalIxBdp2QTyAJw9M4llpTf+01D4srYNl6HP/y7fHGwwwFXrov+AVjByywrQ1
	 RyEjLPx1pQgmh0fVrU6V6uJIL7wruaqzob6gKQXE2J1FHhpIl397c9FS9SXXi7+UkCUpp
	 1VpnQD/athHkX4Zt/oNpv6ot+Z1ADdXa39HdXIlH6kU1vOBCHN/tvB9KwcM6UttPVww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=D9V7LjALRjAxJQV0DeXuoB73MfHkFRybuuSCkbqq6WU=;
	b=puCXwPp2RsONAfVFKI5HrPltd7/e8N9H5b4uovmPwJf/rrNTKXg+CM4Z/2aMJAb4+fxL
	 efWx1F7bB/YJK9daZMT5ZqglHOA1s6mRW3MmIhfw4r/ZCIe4/BDImCCOG5UKLhisoydOA
	 vuV5bZmqVaBeN+ledfJYXLYqG8+QMjUCVVimLZOu+w5KdFB0tJMGWPUDDZwov0CN9LcNy
	 s1w2iLZAYlXttaGhwDQ1pNwb8tTlOKnsZ63BLPAoNsGosOrP+rlEpZ7VLJ4gfgW1tU7Cf
	 rAQCOgxoFfhvZVk66/1M7Vt1gTtLiTD+Lc07R2LSk8y+4VvKodjTp/bZr4Rq2ATHRXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=hf2qp4HO;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454D8606A69F;
	Fri, 18 Dec 2026 15:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454D8606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=hf2qp4HO
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BI7nbDU4051173;
	Fri, 18 Dec 2026 15:25:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=D
	9V7LjALRjAxJQV0DeXuoB73MfHkFRybuuSCkbqq6WU=; b=hf2qp4HOpfsppDUG2
	k+INdIlZYiIVrZnthHqAE/TQXjleHrQqnHeOiQEXJdksMFOCYntYWO/uqyJRd/Jj
	kBCFsoxlWuWsl564wXsLEHALWbXr3xDd/weKCjPvKvBfXFjfhGMvMKiXlucrHprt
	JDC+yhz5lxaIxL/72thuMBSkJV+mgpPN7VE+4vfPk8UzaSuNIRKllz2MXihfK3jV
	NgQAra+ErAoMjrzGqSPxBzpVJs/rJvV3gAoUaqz/HLvqXz3E4cMtBKGB629KYD8o
	qoLfe/Us8714bRSDHpAokecGv2sS5R5RaVl5DWf3SK5+HtD6mENQ4mEd1dVzcaAy
	k1h5Q==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80dpqb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Fri, 18 Dec 2026 15:25:11 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 15:25:08 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Fri, 18 Dec 2026 17:24:55 +0200
Subject: [PATCH v8 1/6] drm/imagination: Remove get_fw_obj_gpu_addr()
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
Message-ID: <20261218-b4-commonize-fw-segment-loading-v8-1-bbb8791b2dfb@imgtec.com>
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
        Alexandru Dadu
	<alexandru.dadu@imgtec.com>,
        Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797607506; l=1490;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=2n6xXeVhU67GKwWE5tFTn5ym/HP5v72x0+V5POAUCQ0=;
 b=u1ihamdcWBAXiOlg6ZOzndDcyV0L5stZ5g0wgcAY9KtIcFURwrFoWG3wIF9z/kyfzZlgULl78
 xoKsXzZuHLrCc0PoO3MEZtHwnfxL0ga9J1uQNlJdg3oP9og5SrC/qA9
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b255057 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=IP9JAmHCEJnWvg-4tKgA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: e7Ndbi1TS_hxXm2Zrpaywqcqb7ZeVM2h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfX5x4FCSj39QSh
 7w9gbWxvOZ6/ldWnytU6ZBCDy5yGodUZN8w6Cb6Dx8mZpvMEH1HGZWzLFeWHIWCChKRERthYGMy
 8MZ7xbewNOLcEYDhRUlXH/41yEdiglxLKwwK9FP1KKkKheCk/9cxa4VfuHonsEmj2w6LaCm/r5w
 mBjZTZQpIF9RtJ/7+g5zxi5T6GnupKaF0ohlIgK5eyhDEqOxDBvvTXhQvgDAc0VKOBFbK5J51PA
 7/RjmFq56v1gAepH4y/IrqGgrRiovVCBn2XAkYYO/Zq7IcVop+EsZCLbUVRH3s+ewRKxBRBhnaQ
 T03lZhTa7GQWKw6VBlRKKvbMMZxGMM+gTdUDSssqLVk49R+8Y7pLzPSHXDJkdoAED5pV3YWUAQn
 +kbga5gt427naT65t0KAqguj2QrpgGqX7V4XCMuzLmklZVBGfde7bza9Vm8NHOCS63cWCmzBZZN
 NE0a73H6rEVm/OwNa5A==
X-Proofpoint-ORIG-GUID: e7Ndbi1TS_hxXm2Zrpaywqcqb7ZeVM2h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfXzS9NJ6jxZ6Mb
 gCgcF8pGUzbYIqMZjWcKueDu0/8MNfyipyyGijpVT1FDN+Q/T73WSA4WKRlxGpIH2B5at2UfhbM
 QiElsGDvBpUNz8ViQzpIqDFi3nPmHE0=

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

