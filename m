Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797959;
	b=PO8mm/YaN+htUQq1zW1xq9cR3Qa2Qq4G/yQa3Yn1wvqQO92v+V4g11IWqChFg3dUsCRA
	 1MBt/XrZLo5SLw2Ua13SNRTMW/ItgeKKE19AsIqZzRuD8uMhigbUmjkwMLTYBci4pcklM
	 kxjlU03an0L7bhMf/51A+PKkvH73DaYvZPbIS/sJDzWz90tanp0nBpSKDIj5M9NsKvK+Y
	 TD7WvpK+SvwtLk+4lX4+DtS916v28fxCoET1MJXHhQyXSveUdZrjhGrJaXQSObES5gBNa
	 eNelxvoIt2Nx8yY86l8kNawH0q7CUD4/b4sRrLE899DKxJUvVrM75O5Pkv6LjBwVG7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=6LkyCLxlADR7QneOmt6PIqJqfFCpGJv/gzMc/PhCfX0=;
	b=R8+UDKD9d311C1WcNbyw76TpnDtwhRpYkK2GrO7Sy05j5tY08xX8uvSXrmU+wfx1Noia
	 W2oRVMjlX4wppZMLxmOQnf/aLEOI7yCXXXqHvw1QGAiG3JKHnFn1Hb2Jispj0ZkmMIXrq
	 iH9t9f0lZWlb98Q1HREL5agiqGn9/Rd9cpOTuHMVPgFhpcMPWNyepziiceg9YtQIyLsly
	 DNSP4KbdBbqN0xCuzNwpIW6zWezSVjtXc6stNAus2hlmxEvDFN2cWSjhm3okIvkVD4HJ3
	 D6ljOuivBgwcftsprHbbMfMxb8OFa6Lvr2p5QQNeNxCsJdIkxDN0azwvJJcy2SrwBUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=kHzf7tTx;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51384606A336;
	Wed,  9 Dec 2026 06:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51384606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=kHzf7tTx
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B95dIfY788947;
	Wed, 9 Dec 2026 06:31:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=6
	LkyCLxlADR7QneOmt6PIqJqfFCpGJv/gzMc/PhCfX0=; b=kHzf7tTxcnji9/8Ll
	8wMEVYtlT+GVGzv+14wwcsxTDU+RpdG5e+RcIrTk6qKUWBf9h9IMMO/cC53DFxIi
	ImNXpGS8NwGDS/yH6UmVxB7vXjldgSijTfiuvtugi66ZdX6odZmVGtAOy3GJ8bXr
	jGmvk7EyRmANMZktImHLmuMeDc9DDCIYRXlzf40BkHee2VV6rKaM12ceJPBxvgqR
	9r/TuZEtVH+J9VnRz17mhi2iuvZghDZudsWiV7EPSIqWSHnJrGnQJro9fMIL0tS7
	lTiBmciMH0IyyrM1JUYXa6cyO5DdtCYyaP6HpfCNotGTIDGWz4ti7LuAJnqdIHqX
	7vzPw==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff16bw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Wed, 09 Dec 2026 06:31:56 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 06:31:54 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Wed, 9 Dec 2026 08:31:18 +0200
Subject: [PATCH v5 2/6] drm/imagination: Fix size of FW header members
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
Message-ID: <20261209-b4-commonize-fw-segment-loading-v5-2-baa12b04ed20@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797910; l=1243;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=+c5DDJ6ClVo04VIdkn9uEl9I1KHJFMMNvZH3MIrXgWA=;
 b=DRF9iqm9CbR38NA/C0m7w6pFj0d3v1LDVtt2xkY73Pb0O1TxpKHw4vB75SHlEVQxs+/dZvQLR
 MMSrAR2Az48BsU+Bso9pUZupPacgTrSn/C1QBComa2jz/VjfFZhMw13
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b18f5dc cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=iNbrFeQbgqLfWq_HSDUA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfXy94SH9j5Jrq1
 6GZzsPqRP/jehVf2dl5ZJcX5CXpI66fzfbjD1VlpMYqPypcqNskoW4MH4rKjXRdnh5m3r626h6x
 sTDv3Tuizd4xzrnG3gyJREADNC9YpVePBjame2844geXR05ZNtquuH+xIteoTuASPAUNEnWUQnH
 dnlYX6CEbQ1AR3r7fpDTqUp0SwaRowl1iWKZciqm8N/Q7NkTiycicolbRsbme0MvMDHvyFQ7ejn
 I1kzrmMC6hTgvMCOyCkLpUMpr8chmsXgcwkm1XAiMtqOPGLRy6XnXf/rg8aYsrK4nQmGrWl9WrY
 vTFe8JIQvo8cv3OHrefSP+I3sgqio6a3PcCuT2cgpu/fxmLLgbGzbxNb4gtQDhYaisU2h+cq+Tp
 exFA7pD1GcU5jCtwX7ivDNMqBj9Dc1NsdD6mhkjlqsAgW+e+f2TKVp9qtPSIUFPswY7JJv5IW65
 HVrDot+eNRAL+lorBQw==
X-Proofpoint-GUID: JceRvf3--Fy22Clr7qVyrpW7jAn40VXR
X-Proofpoint-ORIG-GUID: JceRvf3--Fy22Clr7qVyrpW7jAn40VXR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX8R1GCdc+R2f+
 Y4Pp7wOICaAxDZkcb6skFhBF8KzHCK/XRsAzr8hyoyFCJQvLc1aIgXySbJtPfhtp6JlF+eu4cNt
 vO5hAJ3hpj9bsGiN58PCZSfIIOnrbrk=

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

