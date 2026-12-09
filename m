Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797965;
	b=LbZ3C9nHi/bGbChI3unQkvX+UYYmonSqFKNWrHN8l/U0EPnfkaSO2EUUPfr+vM6yE41t
	 dES5gON4AGWBlxdhofm4gOYZsBSYkpBuhN1TMnrblTkmDT7t+cLmYhKu1SUF+cXb7ELRf
	 e4e+UcXiesRCrCieotADXSM4nVaJuxdPcYXlmxpWkCq39umtRZi4Lr1JRabyjeJinbIYy
	 o1B/78i1m3RqdrKBFdn7Rg1uLER4LhFbJlSJ/nov5lNrUXqrc6VnfjvBp6H8hkYdiPAxF
	 n7UV671lU6Rv8RxsmQ+upF3glabM9l5t3KRdcDsKUEyvq4gP0VW5/cO4yDovygd630w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Originating-IP:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info;
	bh=zHjsAPgma+qnH4o90UfkWPtKOlBt1II3/aepQeqr+Zg=;
	b=LcMsvD4sDlDXt8ncyvhIY67vDCnP2snEI/y6js5vM4MPrgvNMkvrqv5nPlAAkezJnOJh
	 0MZrqHNRCBNRwkXrfKkmBGQqM05j1pNlSwNZAcUpyF0r4HuBfUpGv98yvnNNDb+NzXy/6
	 vwVhPy8kxlWmw8UrNTUiSHw149+l9AbeoNdbynkXPVcZlvY0pWxJQFJrG0Tl4uw2dAiju
	 7vmDFMx02vRrlB3M54Tycp0iWMpK5IAruen4zXYczM95Ae/AviP0jeViFBqCCkSD0KR4S
	 izuPSb9+vKdldeFdNh1ruioF9Wa7QfcpYJd4sUeUh55rWAHUQbawf/7V0N2+FYqLm6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=W5WsmH+z;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD42606A687;
	Wed,  9 Dec 2026 06:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD42606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=W5WsmH+z
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B95nw9I931121;
	Wed, 9 Dec 2026 06:31:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=dk201812; bh=zHjsAPgma+qnH4o90UfkWPt
	KOlBt1II3/aepQeqr+Zg=; b=W5WsmH+zSWgExlfhStiXArpQJTLeUW3nPoOFRpa
	wj5qv+96f5fc4Q2x4WndXi9uA2vGpXo5FFqTH7nadf9XlD8qj58ZtU+pgQ3lzlGL
	3ZV3o+9DECiG7MkZDz7affja7SVILarXnsoNrl6qjtYR/FL6ZOeStz4rgWLcedf8
	guGGzWA4l3rj5rI1yRgVNcAhivK0wXOBl45DbXBNiSTMQ1lJBskuD5EHwVVWTI2i
	mxITJFK/LPlPIxgiZMnAyegXRkSLGjZqQ946iqnOsfLQWn9LF0BrO7Pu+XJSgCei
	QJIBUlYi2IeDR/Plt31u7H0whJDE8Z391lM5B6M+EeTp5Kw==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffhb1j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Wed, 09 Dec 2026 06:31:54 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 06:31:50 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v5 0/6] drm/imagination: Commonize firmware segment loading
Date: Wed, 9 Dec 2026 08:31:16 +0200
Message-ID: <20261209-b4-commonize-fw-segment-loading-v5-0-baa12b04ed20@imgtec.com>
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
X-B4-Tracking: v=1; b=H4sIALT1GGsC/43OTU7EMAwF4KuMssaoSey2sOIeiEWTOh0jmqCml
 J9R7046LBg0i7Kx9STnezmpzJNwVveHk5p4kSwplkA3B+WPXRwYpC9ZmcrUWhsCh+DTOKYoXwz
 hHTIPI8cZXlLXSxxAt23fNiEQ+0YV5XXiIB/nhsenn5zf3DP7eWO3i6PkOU2f5y8serv7f9uio
 YL6rqYmdGQ6bx9kHGb2t+WV2uoW8wuWsQ+aAiKFnjRZX2F1BdpLEPdBW8AWHaKl4GqLVyBegs0
 +iAUkDMYha132H3Bd1293mxK01AEAAA==
X-Change-ID: 20261125-b4-commonize-fw-segment-loading-188d87ff5ec7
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797910; l=2804;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=JGnDkYaLtIcpKFmrs6v7LZn0CIg6+hs39/tp/IMrZBI=;
 b=f5c6gRf1cXRXw++2BEVSXQola/5zUn0LTiHI0zSxSV5fU6llJpNpVU/8QBETihJHnceoyqJz8
 WPdB2TF2xKYCtJg14nKmtlidZaJmFUrC9ffgKIviZ2r8nc/br49FWNp
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-GUID: H_Gh8SAuonLqKdncd07O06N49dgoX-Os
X-Proofpoint-ORIG-GUID: H_Gh8SAuonLqKdncd07O06N49dgoX-Os
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX9u5tdhEa5ZsJ
 g1KbacMbuUDmZV+dfH2jJG7suUFzbDNtda7DpW8LiHpKi5WB9KFXmgD7tZPSLNErRZ+qnYUkE1L
 PfotMJtd1oAPZqTX+wS2f/yU65nWogLmg2S83CUQjGo6AuYY/vi/TfVi35VuAcLY34yNNi8koXD
 DirYmPV1bdWpX0ET5uSimpWt3iOKKn7ToOlEHL4MVeDw/ZUFSgj9PuxEm64Ll9LQORhaaG0MGe/
 BvBt0vI39jHPo1GO8TO9O6tDNQyJaKo+Ae+UCGS+aj9wUl+0Z1hmZflQI2la/MW9cA3HCn38V9E
 v0/Vjlw2sbp/XbMdFE5FOH9evpXgjOfarFv2h2Alsuq4XgSNd6CwioAf4ZcLtTxCVT93z7hCE+g
 f85F7R6q2xL0+U+u3N9zy0sHa/wA83Kmuun6ZZnqaTyPuPZHuMi3lpeTWVyCRFNOJh+0yfQR1qs
 1jgIYAs1usX6znGbCiw==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b18f5da cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=bY6A6RxI0ycB90LytJAA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX9aMESdsEQauq
 mSFyz+pawEUe3e/JiTueTkQTob1HXUgjl5LS4I+wTpuAKr565iRrhL3PUdzyO6KOlqb7z8BMHs4
 BmwmY3hDFqqv3+pRg+DjnjMycVrnLCo=

- Clean up and refactor the PowerVR firmware-loading path.
- Remove duplications in segment-loading logic and removes the firmware 
  blob after processing.
- Save firmware metadata at runtime in a kernel-internal format.
- Fix the sizes of firmware header fields.
- Remove duplicate GPU-address helper function.
- Implement a direct lookup when configureing the segment MMU.

Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
Changes in v5:
- Use an already existing function to decode firmware bvnc instead of PVR_GPU_ID_ macros.
- Fix stray closing parenthesis in some pvr_fw_info.c drm_err() messages.
- Make pvr_fw_segment_descs static and move the struct pvr_fw_segment_desc definition in the .c file.

- Link to v4: https://patch.msgid.link/20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com

Changes in v4:
- Remove ID field from pvr_fw_segment until it's actually needed.
- Restore the original order of the function calls in pvr_remove().
- Link to v3: https://patch.msgid.link/20261204-b4-commonize-fw-segment-loading-v3-0-84b4435fb634@imgtec.com

Changes in v3:
- Unplug the DRM device before freeing firmware metadata (issue pointed by Sashiko).
- Link to v2: https://patch.msgid.link/20261202-b4-commonize-fw-segment-loading-v2-0-45fd5153c040@imgtec.com

Changes in v2:
- Added small updates to target some Sashiko remarks.
- Link to v1: https://patch.msgid.link/20261125-b4-commonize-fw-segment-loading-v1-0-69657fa52ac3@imgtec.com

---
Alessio Belle (1):
      drm/imagination: Avoid loop in configure_seg_mmu()

Alexandru Dadu (2):
      drm/imagination: Fix size of FW header members
      drm/imagination: Save metadata from firmware

Matt Coster (3):
      drm/imagination: Remove get_fw_obj_gpu_addr()
      drm/imagination: Release firmware after init
      drm/imagination: Generalize FW segment loading

 drivers/gpu/drm/imagination/Makefile       |   1 +
 drivers/gpu/drm/imagination/pvr_device.c   |  64 ++--
 drivers/gpu/drm/imagination/pvr_device.h   |  15 -
 drivers/gpu/drm/imagination/pvr_fw.c       | 542 +++++++++--------------------
 drivers/gpu/drm/imagination/pvr_fw.h       | 184 ++++++----
 drivers/gpu/drm/imagination/pvr_fw_info.c  | 349 +++++++++++++++++++
 drivers/gpu/drm/imagination/pvr_fw_info.h  |  16 +-
 drivers/gpu/drm/imagination/pvr_fw_meta.c  | 124 +++----
 drivers/gpu/drm/imagination/pvr_fw_mips.c  |  50 +--
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |  44 ++-
 drivers/gpu/drm/imagination/pvr_fw_util.c  |  17 +-
 11 files changed, 770 insertions(+), 636 deletions(-)
---
base-commit: c88084027d0e922dd925b96e5a0d184ba04a8f43
change-id: 20261125-b4-commonize-fw-segment-loading-188d87ff5ec7

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>

