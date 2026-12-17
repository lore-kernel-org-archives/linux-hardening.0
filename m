Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485358;
	b=EuA8BIfIo9FX8TRx4je4/k/+xrhzRM7cuXVUy9mZUY2y1p8Gjd/OlILiZ3W3brI9qqYr
	 3tmb0G0wlPYdOkVAH9mmz1gbEMCie9aOmSLAsunjhcfdUQDBrQs33dS6O+5BNomIJzf34
	 TMySwoyWcI8BcMnnQ2uTnQ8HiOOw9Wc6gCXKWO2fV7ho6SuE+jM75luUU3Mg4JNIsNBue
	 GzkBK7nSKPg6+f6+UH28h+jilvjpP775Z6y/5YlxykQs3k11nP/A4qBK+xhC6EQeq7351
	 UucSKR22AlsPzBW1YFtKrNapVo25fl8YitalEZqDxYl2Y2kINU3HvqwLp8RDXXuV9Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=D9V7LjALRjAxJQV0DeXuoB73MfHkFRybuuSCkbqq6WU=;
	b=KaBpBpcWe1oNRXqX1UTj2xzNx0uXxl+wQHJj4Vzm4hnn5PbtGczw3Etk2jzvRxFSf40v
	 wImwhl2jeEheFZN0eO9uXAjM5oEuwVVvNwUuZtD1iaSq2bKzBbPrIHIgIk7unG9NlTPSS
	 2F917naxCDzRk1yz3b+1a0aYR+LEuJal1ciRjkcBcVZXObC5xYl+oBpYz8dWaCV3tqJvW
	 +qz5vbjs3jVXj9OFra+CU9S8r29PvuwwrFzb12TqzgUyKgxYuK6jVNzG/6NnoBzU56ghI
	 sbn4KmYxqBjzJV4eIhvohqYfTUPeq8JwMMz2RnSVnYWNuuZ6ASpCpREreNkcMgF7K9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=OVgEkr2W;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538C9606A320;
	Thu, 17 Dec 2026 05:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538C9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=OVgEkr2W
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BH4Baq2848309;
	Thu, 17 Dec 2026 05:28:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=D
	9V7LjALRjAxJQV0DeXuoB73MfHkFRybuuSCkbqq6WU=; b=OVgEkr2W+yhkAFMWJ
	3GOanQvjn+0bTrH81PJlk9fbGEwa8P6m7GL2yKG0AUH6J07BMJiFrg7YXJ18vS+E
	6CPVT27RtY96zuQVRrfr3nUYm0KcHrli26O25K3k+UJ+u64JqveEQqU0Z+x8Zd8r
	SGpmnVRg7GIHEFkblHObJG7bLP54pI3+yCdXscJHtkRpznB8fBaM/SdIAu5ytgst
	NGe9GADjCrTgBmeEe6rsv8/tkar6SHZdX+lX9FBeRE84tUdmrjz1wiD0yG0gbmn3
	T0eQq/L7wsYQvKEZEHJNuPx1Qn/cwtT52xIy7tbkQqC4xGjNcrDbFXGxTPmZaHb6
	SSpjg==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwkx4a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Thu, 17 Dec 2026 05:28:51 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 05:28:50 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Thu, 17 Dec 2026 07:28:32 +0200
Subject: [PATCH v7 1/6] drm/imagination: Remove get_fw_obj_gpu_addr()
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
Message-ID: <20261217-b4-commonize-fw-segment-loading-v7-1-c114f4b61724@imgtec.com>
References: <20261217-b4-commonize-fw-segment-loading-v7-0-c114f4b61724@imgtec.com>
In-Reply-To: <20261217-b4-commonize-fw-segment-loading-v7-0-c114f4b61724@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797485328; l=1490;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=2n6xXeVhU67GKwWE5tFTn5ym/HP5v72x0+V5POAUCQ0=;
 b=78x6nTsNM8+TNnUfJbbzhw4wJZF0Yu7526SgCGIxJNpub3JdOhgWKUuEYB64ZomRGws05vm7C
 UqIIPo2lmTCAhUX2eBTvGyjD2ppnTFWrITvSLWKkAK4dFosGPk774LD
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b237313 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=IP9JAmHCEJnWvg-4tKgA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: 0IyCklDwkacsADa_7IhffSAPZp5d0qdw
X-Proofpoint-GUID: 0IyCklDwkacsADa_7IhffSAPZp5d0qdw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfX0XcyAFGY6NzC
 DfLiAd6V7I1fb/FG3q0pBl2/54Xm/6uPVDcxXZUz4Ow1ddGqamKbnDUZSMVGQyxHT5a6sm6Mwwg
 KnOoimKbmvH51mkXte6/c5u9Lo5SKa+CMCJNKbsJd+bswzdyAx8dYhcaFcN/e+/h3MZ6CsjfpSk
 pQjcF77YtF42vcln3jZEF8L7xS3tNoXUGsPNbOpf4qpfu1aa8SDwFoMHCzFdlNB5xJr+kTMGrQq
 nHNc6CbOkB22H0Eu8HCzkiPM4g5QmDIE72+/apFpBnM7BjzjVVDDelueEi0D1nc0K6fG78/z8lS
 BwNZgC0/SyZEeLEsNzkux/EIb153um2CmWg3B44v3VkAiRz5qCYk4p3gPocWzkSUHy1olApASAU
 wmlq+4pkBhELc8UBMFEkw5i80oJpiHvdPDkDiwpOSpXsejfPbWXHkz3spE1sfZnCnNsEyPI7mJO
 GtfhO+K0hmGvIolA8fw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfX9ZfoUih9/af/
 K65vQDyj4HkrC4GPbFdeaOfwM6Y9t3QaIN3UXN1og4Oj4IK0W4Ywu3DeczYMqISvXSjCJhM01WR
 7l+joAz8FmVojwAHf6V7aJ1R/TP/LdQ=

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

