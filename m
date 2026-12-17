Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485358;
	b=zypzsOz7IOp+aYWg6F/zox+wq0HTEe0jFhBVVXalt7aCapXhsoN6xBZYLnCiZkn8lEKu
	 0ojBdKZGmjaoQvNzq5x+SgzbFJ+RS6S4UvtvBVBO0XYUO1kC9Bvh0YW5V6OrJ37UjjYsX
	 T6G1c+vT5fY3gh3J7pCLTqz+S6XpjqSBVxdNDJOsRNxm2q4B6eg4zruhHuKCfSM4dGSwK
	 9vJEBD6RVD5T04R1igDldt7bw6GuClQJWRkjznIChUiHci/Ta4ygfK/REDw7Z1qH/7JyU
	 W8F7x9GRm7aqZwV3r+dHcKX0sjS0/ajordYCil3TqnvPDdIdS/S9Pmgd9eTpVjFPnoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=6LkyCLxlADR7QneOmt6PIqJqfFCpGJv/gzMc/PhCfX0=;
	b=cVDcAhYtIW9c9fvybD9VENk4fQeyOmC8TwFjubExBoQG89KqEQU8KOh7hpC4WbqR7mrM
	 KJ+uVK3XobYoB9iOdgVLy/5Vd4Vqijni7wGvuETxjkwtTFdbNLRebiwtW/SjJJm9zLg9j
	 u70mTq+gJJvUKSEEeQvU1PbE6RX6573oYPSiG6Abz+io4rRqXH4QJaW66xMIivnq5KdQH
	 a7ImlmJJti/KYhbAvJcqGyz0n4nzQeVdRCDEgBQfrDX3ClAIxrsVpgTow7lXgk+xL3e2P
	 DhFuhsvcguatSVDfebNh8QoQ4rk8JfOqlx+wcc97w0FDmOdMmZo+XYIOZfVABhfl7lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=U0nUpJzq;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538EB606A326;
	Thu, 17 Dec 2026 05:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538EB606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=U0nUpJzq
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BH4Baq3848309;
	Thu, 17 Dec 2026 05:28:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=6
	LkyCLxlADR7QneOmt6PIqJqfFCpGJv/gzMc/PhCfX0=; b=U0nUpJzqcnCcckJ2E
	orqGiMUWSwg1XeHlG2CfKPiEvuTVArRApQADN3i6a4Eh6gRJmOYRBGSzrCrASZXV
	nAdhfCbzhzEQpaJ4TAYeulpQBu34jmY4wOy92dj0LS3/Ix6aReYbbZfg++ek113Q
	j9nJTuZ84kDNNQ6DUdV3fcJaxQbVwkva+n+66T8NEoBYw3vcyPIj0cU8uCGQAtYy
	qKFSNeqjfNKpuClrWS2cAcmNEOYA5dDTOqTn//uEVpOVjgZH5y+DVq4ldraADPda
	Lcj8Pebxcd+LTwWNz7ISnmilPppNo9y7tU+FURnFOqVn1RCTuVHEkD583QpUpBbv
	NKF2Q==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwkx4b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Thu, 17 Dec 2026 05:28:53 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 05:28:51 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Thu, 17 Dec 2026 07:28:33 +0200
Subject: [PATCH v7 2/6] drm/imagination: Fix size of FW header members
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
Message-ID: <20261217-b4-commonize-fw-segment-loading-v7-2-c114f4b61724@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797485328; l=1243;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=+c5DDJ6ClVo04VIdkn9uEl9I1KHJFMMNvZH3MIrXgWA=;
 b=2ptNl8cFt+mFEPjSO+o2WdzGeCE89UZXUQy5uXz352ysnRXewtQHZydIIbArmoDjNEkCUVVEE
 4gBxTHFIWckD0SWaBarYJlFqdGovHdeG3r6niiT+uu7GtSTN/f68q4L
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b237315 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=iNbrFeQbgqLfWq_HSDUA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: TD498mo7aJ0jNR25bVUknkofeXNajfRF
X-Proofpoint-GUID: TD498mo7aJ0jNR25bVUknkofeXNajfRF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfX/kX1PWowYSiO
 x9cS4aoU+MRcOS0++SYfA2c6fTWSY4tygv12SVgI0G4S1j+qEBswoO86HfqqZeaF2VxlX7tTj1M
 kgv0Vl7g278wiW9uVDvSCOVrLPsAiF1OGg3/VrbIvqIQ3wZ6LF8trbPs5JLsZhiVvnWlr3o+KGC
 4DBRDn2VB+anFm7X8NQ/bf0k24D5yBkO6WuJHFDnO5525UEOk94jeAM5WS8FO8m8o1a7+8GDN6B
 KWqkh33AaeZa8kv6JDpTlW5gP2zoYTTkRITKujQcQoeBRXEs/tWbA9Wn/deAr8WtTIelygnWSLB
 v14daxVdPJodtunODG7Xh22Z/uqMu4Qb0oWqGO590AP95h9hLuyMei0r9s9L5C+cikapoMwGTiW
 jeAw4IJ6l01fuXauOic35d3T3WOW9vND+5NDk0VtduwH76rpx3adnp6HUH/5e6J+wlioO/FthFA
 deC5x0iDUtlK6gXNcEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfX7GvFClQWodTn
 1boLxurGtqYUC8/ZTDas6225sImf+SdnRBW8jaBeCcVn0pKlT7IObiukUymwwTapnfkiR635c/d
 4+DljQd/FQe6OoRMzVUaai4AwDToNEI=

Don't use enum types directly in the FW header structures, since these are
not guaranteed to be the required 32-bits.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_info.h | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.h b/drivers/gpu/drm/imagination/pvr_fw_info.h
index c3639440610e..3ad79c59d5b1 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_info.h
+++ b/drivers/gpu/drm/imagination/pvr_fw_info.h
@@ -104,10 +104,18 @@ struct pvr_fw_info_header {
  *                              section of the firmware image
  */
 struct pvr_fw_layout_entry {
-	/** @id: Section ID. */
-	enum pvr_fw_section_id id;
-	/** @type: Section type. */
-	enum pvr_fw_section_type type;
+	/**
+	 * @id: Section ID.
+	 *
+	 * Values are given by enum pvr_fw_section_id.
+	 */
+	u32 id;
+	/**
+	 * @type: Section type.
+	 *
+	 * Values are given by enum pvr_fw_section_type.
+	 */
+	u32 type;
 	/** @base_addr: Base address of section in FW address space. */
 	u32 base_addr;
 	/** @max_size: Maximum size of section, in bytes. */

-- 
2.43.0

