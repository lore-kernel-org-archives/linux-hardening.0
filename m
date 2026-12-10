Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912785;
	b=xzdfcmfMFSai/aNQlRRu2bsUldLiWDxWilooUcCM9nytxPCofGnJQJWV4j5Q4jbehi5k
	 vwBmBDW3PCarzhxeoOjqSxREHRUzTmGaNuYu+3Ti4bwXeOyIiJSRIYKNkoZrmyaNpaR+l
	 l+jZkQTAicfAJnYknB1mFH7p/qrmby2Gg9+tT/LTYus4ArxrVdeIa06sAgqSsEqdqaB0S
	 paGf2J9/He41FyYBy73XrnhWUE3Y16AaOn9W8T/zqIDmt/KbzSgI/2VJ7WVYjujNYcZkb
	 rKPfzpr5gp++XJCySv7UvdTLCRrqyM375n+Ysh4UNEcK8u46Di+nf3+3ot3EtvK5NWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info;
	bh=6LkyCLxlADR7QneOmt6PIqJqfFCpGJv/gzMc/PhCfX0=;
	b=dwKmeGHug4p8R1ete9i2A56zmW++6pk8BZKo8kT/SEpFdgf/D7aJZKXi7DVijixBNm6A
	 AMnZDrqLGHp33euFZHjX9IpdJOkyPfu7nxzVpWEc1FRiiLpcFK92AP4AY8zwYLEuuso2N
	 d6mbzu8xN65FTVDJG9VUu5NdDmdTOglYMvfAfrGyn6R1ee7/6Zqcl199qFutRfKShx+km
	 eaFrG8hLSctypRuTdDNs7aeulqLf7D7Cv9Ls/h1QDIhsCTSeU5myZszeGYXox4aHqHTi6
	 LXrc3hAwfo1TNRUdt6pMORFXMHOzGMwfC9e/OtyRyk5MX/n0S//8VaipwpZqCaLjVIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=xIIxv9gl;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374E9606A684;
	Thu, 10 Dec 2026 14:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 374E9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=xIIxv9gl
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BA6ulkI3725076;
	Thu, 10 Dec 2026 14:25:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=6
	LkyCLxlADR7QneOmt6PIqJqfFCpGJv/gzMc/PhCfX0=; b=xIIxv9gl7DC06SbIj
	wbq0REalqRyFaL6UoMXvR7Y23+CzHewYx9kqgDcDrrWGWoSFr8qms2M+4FfUT8YZ
	XxsF1k06TVJayKboqsatq/jrd98jSWJ1Rm/xYkpHovPKoHzTsz1VJynZxfPnTzTB
	KKCRRQVhivL+ewSD5MkU8UoK9zq23vYG4qz+yOdFKUvbJ8+ea8ZITMTakGUPUi4d
	TSkFDL2GjLUX6/kkkwWg44/AzjhLZH+7InSUKobSZwrKiAC8Qim/bUNxtjUWXMh2
	vD9z3Qen/jqC2+Y9CMjYANHk6qDMO9AMbZfYpKAIV29DobJGn6RSKQeRhC0DfCYr
	J0Zhg==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffjjx0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Thu, 10 Dec 2026 14:25:45 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 14:25:42 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Thu, 10 Dec 2026 16:25:20 +0200
Subject: [PATCH v6 2/6] drm/imagination: Fix size of FW header members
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
Message-ID: <20261210-b4-commonize-fw-segment-loading-v6-2-0fa295634bfc@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912739; l=1243;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=+c5DDJ6ClVo04VIdkn9uEl9I1KHJFMMNvZH3MIrXgWA=;
 b=/otJsXkF4aYBnrys8bHmsoMujbSXVqRk1Z4DwvkfG8TdD6qZwT4/3f6RWp4jXlzf0sxNbmZQ0
 DqvJhIIWvjUCSrrXi3bRVdgTF3UNBwy4W1TiF0W3LrmXXEm8wHf2r9z
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-GUID: 0XRzmnIlzor2GLta4Z7YH_X_6T-9q0XY
X-Proofpoint-ORIG-GUID: 0XRzmnIlzor2GLta4Z7YH_X_6T-9q0XY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX7i9YCQIsZkwe
 P1PIILz1MlmHP6ixJQSCn7Og26yn+E71Wn5RWwoHKP7IG6+Ctejl0aE1DaFfgN4st3ignnM4pp8
 hWhPjezxS4l7yjlkqok/6SG4WmtST8asi1pbHXw5rOOmnUMjyF47G/1IIJcVZjaF3eQoBA8+2uy
 z/G19D25K8PpHYMdFXYmZoOYYWmr7P93xYQ07l7uBXjBUGfxZ686s7NIZy0NsWtGsvl7JjEU8dC
 4pXlAs58F4pi7lKzkGrNys2zu61iIZK9P1WPEmuHALsaFBAkc//QfD8f587KSTs0IYRw1bDJtaw
 g1i3t49P5gmdYBX/t8PbQX1MvW/KWIpzuwZbewFh4rFhuYt2kMDTm86Crok9/K60kQLX0du2fqj
 /nAxQ1XHitr+uUOY4X0aNG/4iO/TAtk1r4zWhjWEVyxDrWvEiiNkkSqbObVPt0LOrc9HjEm21bD
 gwkPZ5oTwUycszYtANg==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b1ab669 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=iNbrFeQbgqLfWq_HSDUA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX9EDnWz21yuNf
 by6xO0ebE4zhPpy+1ECKpY/CqjL6jmheuHS71DSX+U7zVcD+caTyvlmf0g6+62P4JIShgdHvRBa
 8cSDdp84TQ8yZYcCwsD0kGl4W34YxYA=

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

