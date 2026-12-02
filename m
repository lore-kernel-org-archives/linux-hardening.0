Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193354;
	b=Ejkpzt0aVmkxt9r4YO+YcbIXP6Oyh9ZVuB+E1W0zphRHjA3k7gZkqx/vXcVGZwbVYxga
	 YN7Qbt/SMuW0bl92ED5TtwUm7eFh6Aq/wd5aHuATaD6kK0n9/gJrlvLWEtKcKK6/7I2q7
	 0SSU0fp3NCgGGG0QmgMHtqrJnURSewbfjtKxlzIO7QZ+eHQjzlenUgIOZ0reHYh8Wonid
	 LD+EOuw5HZ51PrhELbmX4nPHBl0ZYWuJLzfycP60Tli7WK0HHE0u/OiZhHC8JXYMea1oi
	 Qq4p+7GYaGiVaGMSb1w+nwXeTB27KTIl6lqmhfRf8KAYcjvInDVjVX7qxBn3RIN66EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=DT6kM67LeVqubhl/XQzUsjrbwfVvqg+O4AplUmwA+EM=;
	b=Uo7p0IBkHelcaRQKwRbRU1LniDBeO6os/cKoqlGCyRXPaF1fkBLfW7jp6b95WRHO9RRP
	 qLJ6bUOuoJlc7Zu8+ONgOPgGFv+Cs/EQpOwROqb/ORRQxXs3fstChSst53SpFyh2YHrG7
	 gc/+kvAk3pZmAdExkUNIWdrrQwbpkWZj/V3SLouefbP+jCV1YaETEEtxrcHzAX4Efz6P1
	 FDEEqVXPi0Os+WVu8EukFtdkqHD8d5MJhpFdEDij3r0MX2ub5u3XnPXKztHTc3BmlNv6+
	 cDCw2IdNpFaJEr8zXUe8T4zX27/SPw8hdRtQTL0L3OCHXGLOprd6n54kYRSDJ9MuLZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=bedjjOCm;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C27606A322;
	Wed,  2 Dec 2026 06:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C27606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=bedjjOCm
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B24veu23237300;
	Wed, 2 Dec 2026 06:35:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=D
	T6kM67LeVqubhl/XQzUsjrbwfVvqg+O4AplUmwA+EM=; b=bedjjOCmDTjXzDePI
	kELqXkIWeUNoki41uQh5XGE6dBctJMDQk9/mtAhIJohOmsq1lAYvuwN92hRh1k/x
	wN2QCI5N89HtcrDpAxNgT8W3eqF5K96QJ2XPe3zdXna0vqksw4UdEMWV6TnSVLtG
	UsWYWDxjAHKaN7T5AOP2RjqQSpAq0x8CI3QsWmDwh1iwdDWFYeqi9e89uW0LN1S9
	y8A+aW9hSPhoXOY74sv0PfxIsB1ldiDz/eaUzSixB2e3XTQuOgKbnKRHBJmp/qRZ
	ncO6HTSLuax0aK+rqLjcixNyi6LLA5fRPsgyL1YN9z2aPic66M58i/kbA3OK5gJA
	TZGlA==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4j7p3utp7q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Wed, 02 Dec 2026 06:35:15 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:35:12 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Wed, 2 Dec 2026 08:34:43 +0200
Subject: [PATCH v2 2/6] drm/imagination: Fix size of FW header members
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
Message-ID: <20261202-b4-commonize-fw-segment-loading-v2-2-45fd5153c040@imgtec.com>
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
        Alexandru Dadu
	<alexandru.dadu@imgtec.com>,
        Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796193308; l=1243;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=wSXEtBNYX4VW/9eHmVJwMwRIUWDpaPN0ooAORqioPRs=;
 b=SIMXtyyCG35OZu9ig54Ks1Va4kdzGcQZ0CK6zDeblvufV9dvwOTBtLXYzmatIGfD8glkn3DSB
 fweBqguRSmrBjE7yeEp5Be93PGpwyrC6Qq7ZQ34XZsWZ1SOQig6LXdk
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: efuqqPS8L8IZHtGyCx0-EfgB4YdHunSY
X-Authority-Analysis: v=2.4 cv=HItWhYtv c=1 sm=1 tr=0 ts=6b0fbc23 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=iNbrFeQbgqLfWq_HSDUA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: efuqqPS8L8IZHtGyCx0-EfgB4YdHunSY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfX5a4KjvLZLYgu
 8RNWtQUilb6TftwB6kUUZDw3at4TcE0ySQlrMCM3csneoVmkcNH8nxrsw1JJ7KZTM4OgUlWVfAU
 Z6xVO6HQSvsmfhViasQt3BLT3/PvMbg+Q6QfZ0a/+Vso5JsXW454O/58GLL7JVIlD0l4Zv0ux+s
 qdNPp7fqYF0KsRATuEhPEX3fr97BlGkCCILljJYoWSWYA9FEkPSO6CbGhIGRvGeQoFnZSfvkDJg
 vf7u/w5quDIpSQ15JuRNRqOSUqV2fGlAs2kVKuOQ+Jc+3buJjGXLYCCBdCJvfvGLcA8OTim6XTW
 KtSTMeIuLODkrQvYHIn7Xm1HudmHufsqmvQxtQY5e6HK3h4E/ujt8myTcrzlT7JAhC8cg6sQ2WM
 nRgibAn3nHAKKpceSXPdpDo3PtEkHZbkNIFqDQlzyRSkMP8I807L6HRvLzyNCC6KpXv/aG2j9sO
 iD8ylXaSm+qR45+CWNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfXzA+isPrV9rsf
 Z+11idsVx4l5OGAJhbefkD+iJrdagZ0YZ/aVDOOfbKyEctXKnCdQsq/iUTEYLBH1w0cqxAFsCZc
 TaLZznBmbkLeFoIsbXuqLseuudyn56c=

From: Matt Coster <matt.coster@imgtec.com>

Don't use enum types directly in the FW header structures, since these
are not guaranteed to be the required 32-bits.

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

