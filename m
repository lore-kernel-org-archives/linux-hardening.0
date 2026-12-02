Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193347;
	b=oPLJX6gBw7UbXXJwFdfewrN1rIZiEh+Yw+jJ9oWUulYKgwv/kdnQrcQlUTjvUk8g6h/L
	 cI2Tgl7V1GpZSlC0vhI5HYB+zZg3I50Rj1bbSscFRFtHGIpJpwnTyOF+Ju/dnTFNzRDd7
	 zeVZtlxFwO48mBd9hCg5Kkg4rx+d1Myi8S8SM3eYcfF7d+bFwjVbaTYvnwyeGxPxaeA8c
	 llKXmSzdyU96dbUhjzyVMxjLVr3Caufo5PCYzMl8upI/LyFxPOigPyvUxTMAhORXKvhZl
	 LY2CJ+gvSii/4hZpTcC1tsIubV+61Av7gsihmP36CSchJhX4e1VcpeNh87u0uPir6ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Originating-IP:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info;
	bh=S++JRiplERgBPJVoxscsGV6FyvpGbASXyPilWqBgR9w=;
	b=bh/IhCNauxfuz5Qo8011strInN1XbyuVJVnZfVqbubB2RU2BKN1BtlQVF32iSVMOreVd
	 8JdmiCETHgbvfFUKL5T1C6S68pzcMlHVt0iDDGhxb8gGDSzfDcwdJWYFNvKGWdV40isaZ
	 uk2Ws0j9JWFin8xAEM5KDRObwG0txmafHrpb1Z2dpaUAcDKmRy3GVQDwtV3PHa+ekHMi6
	 UWguBlQzMtPqAkhU4QGHwjnm/k/s08v+bPK3yXfPVxS7qVhtJmPEQcF7p639X6rbVn6Vw
	 AktkAsnuuiA91LBIQQjGk4rpMBRTfitshXId4C8ljylSC0NsfZlCx2yPOa+5S/LuUoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b="rQjse/zX";
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BCA606A323;
	Wed,  2 Dec 2026 06:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3BCA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=rQjse/zX
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B24veu13237300;
	Wed, 2 Dec 2026 06:35:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=dk201812; bh=S++JRiplERgBPJVoxscsGV6
	FyvpGbASXyPilWqBgR9w=; b=rQjse/zX2nlgsf36t1sXETzsut6Ha9F81XU1djP
	ssGJznLxpkX/GzeWZFTiANP1x7hczq1PExG7fOyW66JK9weij4tWa5t1V7NL9uWD
	e/1BfxCY409RqpQNU6mJ3lb8yMfVA51+Xj3BpYRpq+JAV7bKkrZv9XuKor+1uOlx
	3XR2kKpvCRfUpZXQkUhWnGqzIG07GikGD0a2yZLi41srPoBWDiTqYx+NTkt/Ko4A
	zVEy4kYXUufhGEvwI02cWqKP6Ge6feoL5e1ehFfsXXzQh1WjUFAiCpur6FsRbORn
	kuHI3ABHtrntJSveW21YJqF9Np1vUGjOq6KjOB7qyf/Iong==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4j7p3utp7n-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Wed, 02 Dec 2026 06:35:11 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:35:08 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v2 0/6] drm/imagination: Commonize firmware segment loading
Date: Wed, 2 Dec 2026 08:34:41 +0200
Message-ID: <20261202-b4-commonize-fw-segment-loading-v2-0-45fd5153c040@imgtec.com>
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
X-B4-Tracking: v=1; b=H4sIAAK8D2sC/42OTQ7CIBSEr2JY+0xBaasr72G6oPRBn7FgAOtP0
 7tL6wVcfsnMNzOxiIEwstNmYgFHiuRdBrHdMN0rZxGoy8xEIUrOhYT2ANoPg3f0QTBPiGgHdAl
 uXnXkLPC67urKGIm6YtlyD2jotS5cmh/HR3tFnRbtkugpJh/e64WRL7n/10YOBZTHUlZGSaH0/
 kyDTah3ucWaeZ6/RmZNh+EAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796193308; l=1904;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=0RyZIEUSS3dZHDUg26u7xLGAuTFrg79WpkOPsFxecSU=;
 b=PHM7CB/Tomb5WQGixK9gYN7DSnPaRlpYX7x7xYoHXUw7iANDq5+teiEUX3dSUflqud/0Vyy18
 gpKsymCOKITCa15oJO6y8k2SXowQfT33n9gxhGW2a+aWDa7LlDI1ej6
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: TE4uSZKXK2BZpjMxvKZMZux5uZujywgl
X-Authority-Analysis: v=2.4 cv=HItWhYtv c=1 sm=1 tr=0 ts=6b0fbc1f cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=zY_IWKfkgnbRkjL7nlAA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: TE4uSZKXK2BZpjMxvKZMZux5uZujywgl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfX0XwzSEBrlgYF
 jEFTAx3YssJljY+sBg+IZWe7jYBoscNKJ6kugJ3DyxcIe800Y8rNUC+6CIXNMH8l3CwS3kCYcDl
 py6L0h0qD5FSVWS6cGN3g7OuS0+g8AecjZ1ZxU3EN2wXPZKq9R7qb8wTkTxZxnKaZL0//Q3IaOJ
 aB1empxdn4tdXQBtDWV1SThWwKtwTgmvp4gYNoP47PrhqpzUzRBkb8y/fe8lPb2Z70h6LaW1KvU
 0p6WuhdOZey3I4TLO8o2RN0aIWM05sXDb9T1mtEDvqwHi8xZWlKk5Sa9qkCsENR/+VgsjMkWaUu
 xAA18MQ1s4jA4n2uzDRpIqXXdFRJfBcgwCE/Je4fwLBhllZE3e/PkmaUUCn2nE2qui/0pFR23yn
 a6KRM1iWYRw80ekkXfFhbcUSLWdg2nb4Gw97aMdmvPQtvxuw7Wb1n9Q8l2BoziTZFZg28rpM6a+
 YoyLxZeI9uPlMYkoE0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfX1umQfO0sAAma
 9ljX3wxwHLryYOrJ9CAD82EhWrEMtlwB5ME7mLeEOA3zD/Cpr39Udo3cDPkgSm4xr9FG95Pfmyl
 eAIxDi8KWytsYimQWmDMHUUHLwmB1+Y=

- Clean up and refactor the PowerVR firmware-loading path.
- Remove duplications in segment-loading logic and removes the firmware 
  blob after processing.
- Save firmware metadata at runtime in a kernel-internal format.
- Fix the sizes of firmware header fields.
- Remove duplicate GPU-address helper function.
- Implement a direct lookup when configureing the segment MMU.

Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
Changes in v2:
- Added small updates to target some Sashiko remarks.
- Link to v1: https://patch.msgid.link/20261125-b4-commonize-fw-segment-loading-v1-0-69657fa52ac3@imgtec.com

---
Alessio Belle (1):
      drm/imagination: Avoid loop in configure_seg_mmu()

Matt Coster (5):
      drm/imagination: Remove get_fw_obj_gpu_addr()
      drm/imagination: Fix size of FW header members
      drm/imagination: Save metadata from firmware
      drm/imagination: Release firmware after init
      drm/imagination: Generalize FW segment loading

 drivers/gpu/drm/imagination/Makefile       |   1 +
 drivers/gpu/drm/imagination/pvr_device.c   |  64 ++--
 drivers/gpu/drm/imagination/pvr_device.h   |  15 -
 drivers/gpu/drm/imagination/pvr_fw.c       | 539 +++++++++--------------------
 drivers/gpu/drm/imagination/pvr_fw.h       | 196 +++++++----
 drivers/gpu/drm/imagination/pvr_fw_info.c  | 346 ++++++++++++++++++
 drivers/gpu/drm/imagination/pvr_fw_info.h  |  22 +-
 drivers/gpu/drm/imagination/pvr_fw_meta.c  | 124 +++----
 drivers/gpu/drm/imagination/pvr_fw_mips.c  |  50 +--
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |  44 ++-
 drivers/gpu/drm/imagination/pvr_fw_util.c  |  17 +-
 11 files changed, 781 insertions(+), 637 deletions(-)
---
base-commit: c88084027d0e922dd925b96e5a0d184ba04a8f43
change-id: 20261125-b4-commonize-fw-segment-loading-188d87ff5ec7

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>

