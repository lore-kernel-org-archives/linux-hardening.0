Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634602;
	b=o6rY1JGVOvgysh7O4sHqMwNJOAKH4aeIXAEt5IObK5PK0ei3E4ewZZP5F1slnqxvloTt
	 d3dcOQRnlBhAaatSP0/GKkvW0+ODA3MPvmhPzSYbgTSRlKCx3h2N2otbvOJ7G5+Kby66C
	 KA3p6ZKKDifqnNKCM/GCDh2WePcZtiiRCTYYk187RmKZN5oZ7uoDmYIfR70q1NPGbpqcD
	 2PH8lr+bcA3kLt5JN/SJOsZk1B+5Yo7h1OrRT9sCzuhR6LJknz2ON8s5fBP+AyuE8GlPh
	 8qyZw/y0sK4eECK2NSlH0Rf2g9mTSM20ijs4Noh6Eled13NTn58hW8IM00DgsLzAkNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=ce5JvCWjxkbLgLwIua+N1v3pyOdandUPeaQMGVLon3o=;
	b=tajpe2eSXnq8ymG7H79A0w8A7i/dh00lYVvQDpZJ5klJhp60hEUPb+UL0nHWRQ6rJ/ap
	 lN3NgiNiAa5JD7BbX7I0f98Y5eBRf/p33HAZrQMQ7Q0dz5jyb7iXUj8tKl5EzjS0J4qeh
	 Gzos5Yuw0I0OAI/k+cDq79Y/LaFoxRguk7VzLc/svA8LLvS0kxmxqqcfu4U+7L9VL4DoZ
	 VrZuT+P9tNbklh/yyjAdup+OZgZsKas0A5wBWhHgBU8RigWVUz1YaqKv/nUnBdrt7/9LH
	 A/uiNL/9XCn9CPaEuXaxHrX7pnHEWBGdgQwBTbRhqd9eVfuoGTSW7RKbZrQuW7yXuLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=urb8acF1;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E411606A321;
	Mon,  7 Dec 2026 09:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E411606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=urb8acF1
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B76MFtq3953204;
	Mon, 7 Dec 2026 09:09:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=c
	e5JvCWjxkbLgLwIua+N1v3pyOdandUPeaQMGVLon3o=; b=urb8acF1Ynv/U+o1Y
	aj6jQYtaYtpsi87vz/ekhdFRw4teLwkRLnDojCgWehXg6/H+uzgn1dhUNUHJT7d6
	lxhFuN3WltmhKY/e8HmBtMsJ2xtRFHJHxjjkNa10iagjF4JEsyL/p1E0qznFFU5C
	vqLk/pNwk+mnsWlgYZSJqoTOs+3OQRKbfrPmNNTB6jlUWZZ+dQth/eYtiH9U1Hlm
	rgn3bemAwlUHa+t0+LqMQpT9Hr9LvV+0yENQjlfciCk2Py9pnozCNB8V6kdggxjf
	kca0vdJhasya8ph/7UsAfYX1ymYcv2ziuUniGNKkiQkGd1IY6U3QPheo7PaHGT4l
	hjveA==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jc9rsh79v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Mon, 07 Dec 2026 09:09:22 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 09:09:19 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Mon, 7 Dec 2026 11:09:01 +0200
Subject: [PATCH v4 1/6] drm/imagination: Remove get_fw_obj_gpu_addr()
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
Message-ID: <20261207-b4-commonize-fw-segment-loading-v4-1-54f2b4e114f2@imgtec.com>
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
        Alexandru Dadu
	<alexandru.dadu@imgtec.com>,
        Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796634557; l=1492;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=8iH000nnA3gLzcQQjDaJ6UCxN6ehPOwjRAQyE4EjKEM=;
 b=p2d95AK44Kqk3AiZOgeJ3XthP7HcQXoabx5NYkO2HjNK9DjzOI62QId9rXGlv3eJL9iwJZRiR
 UyEFEXix71bAWYFtb6qXLv4o4ijuybdUBot2tHSqhJFc4f1qnYBt0Xw
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-GUID: rYthXvj1SbTLsNK7oOTfpjyd3TVvhs-i
X-Proofpoint-ORIG-GUID: rYthXvj1SbTLsNK7oOTfpjyd3TVvhs-i
X-Authority-Analysis: v=2.4 cv=HN5WhYtv c=1 sm=1 tr=0 ts=6b1677c2 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=IP9JAmHCEJnWvg-4tKgA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXygMblvm4Nuxs
 0n4mZD6eMMLkRIhg/oYdWfpE56Pj4i5sYO6plguhLDI+b+niAdwEm1lQ4YkgsjCes/iCV5O2mXV
 DiSyLELb76QswZsJrXeQOzH0uLxqli4s6FUyPHNiqD7ByeLoYf9WlPezlMK/0bie4TZqUnZlsXP
 UHa+nZC58BTQZVG50SWzimozaLqP0HjpPxGsWZ1D9jljyrZA19RKh4ey++77km11LX5rbZMt7cG
 VcDH2T1PNuLRZgJAwl7Au1V7sbtvW8kxUzVLX70yqNhwqAr0kQuFG11/m6n4/xWBTsiGuu0hfVP
 RNF5m+he/btu5cLL46ZJ//iL4PNVuwzN3mCYzs4bwZl6866XOQQ3/hYkjl02AQ7xGwgJ6cwRffu
 exoCLtfvpx5SSX1DrrgMvo4JnTYB/PtUXvmwYxnbDg6oDp7nGCo9pD2CxRjd7kR+3VrypVjInJh
 1jW6JQwmAM/Q4/rGlZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX/n3V4QTZXJvm
 s4cgEOsh/oWzLd487CPJ02anmsOCpnr5wO43VkW5cclywf4hFch1sOdK8x1n4Ct+CDpkOcGSNEC
 wyD6n4GWPBsQ7+tW1Fd8Capt3hu2YmA=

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

