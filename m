Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041624;
	b=1jGCrxEUn/Ocwx8jF9Pf8/B95UxViFxe3uy6azoEi1stfDP9Jb55sMjr8H3hFbl7n4kd
	 i2q8H86i7xinO+SbLEytGxK6iVa1sIz87Q0MeW+QXXYAoWeGZKiBPkxWGbK8N0W0aohPk
	 86TO69IUQ47J5TC2nZN7Iy6kt7siVHPQxsjzvoEUJLzVF+UzUWgmv9tV8cqyqGp6xN7Yi
	 yZwBXkO6+104dYR5Al8xgaxZCDV3+p0Jmh4fqQeOrhnk+3Fa9CBIF9ZjNEYKdVXJmJ5oq
	 VRMnuxx1BUKgYJIK39vqSReDOj4KcepicVdXFFNjAM00xT7wAsMFLz0pGEE+tLVJ8Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vRV14Ka3w9BVjqlk9k4Pjq5CVbRruKVSKuxKgcGAJR0=;
	b=zw1agAlj0GuazDtRG2ziwczoNuS0M7iv6InrvmyIhWAswr8up0ef/oXM0ZKV165EEwsm
	 +gNynpMHQG5LzOjQVYJVC8bsmeSncChfftoNOG5zrRoLCYY9aX540zLj0HHou1k4f3N/r
	 knw4oeUxhBVXcquPwtwsg5J9ZBi7TW0KxhRILdklygQpWK4y4rF96zP+ZAtbgFwMRhtAk
	 qt4wZBvLddMTRNVUOszqmpKfNkOhQ1Vt7FMjQnid4u+UhD0DNHP5p0//61oGd4WAc0nE4
	 A3E5DeUtXbMpPKmODiSZkWRopeiiqrgEucebiRu/DXOF3aq1a/vkqIXUHEdKFXPKTsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nMr9jNbh;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A56606A331;
	Mon, 30 Nov 2026 12:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A56606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nMr9jNbh
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YsqO2756011;
	Mon, 30 Nov 2026 12:26:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=vRV14K
	a3w9BVjqlk9k4Pjq5CVbRruKVSKuxKgcGAJR0=; b=nMr9jNbh68a4Gef2vgF4xO
	3DvTgd3tei6eSLiQCHne4NpywcfnsYSudf1D24fMrnTish1x7G7bz0qLyNvVqFzT
	x9F+WZsVKoDBkLmvsSbeC3Z7+oM8sdrTHGHU6SCVyZkEOEDjvQxfNfunTCeA1Jdn
	Kw6FiVPaaob9PPEY7eqLyqBxAO+OvPqaI6n0dctEa4kwOlxdWTPefTjQEHBjRl0W
	L2eqb4Aj1DO1vmzs+dK4WfFjXvNEQU993rIpYMWZ9bJgLfqf30WV5WiuVD4NLHZk
	3zkmhKTlqJoJl5AGgFxSziH4LzxdDTzs3MVkXml3a3hhHOMjhxzxdSAxfBigxINQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mck7mjw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:29 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YGww3927079;
	Mon, 30 Nov 2026 12:26:28 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j899s50rg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:28 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUCQPvA50266392
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 12:26:25 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1605420040;
	Mon, 30 Nov 2026 12:26:25 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7CA3220043;
	Mon, 30 Nov 2026 12:26:21 +0000 (GMT)
Received: from Linuxdev.ibmuc.com (unknown [9.43.87.11])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 12:26:21 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Hari Bathini <hbathini@linux.ibm.com>,
        Aditya Gupta <adityag@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>, Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
        linux-hardening@vger.kernel.org
Subject: Re: [PATCH v2] powerpc/kexec: Annotate umem_info members with __counted_by_ptr()
Date: Mon, 30 Nov 2026 17:56:20 +0530
Message-ID: <179604151696.510846.6311716734277974776.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261020114029.200922-2-blum@kernel.org>
References: <20261020114029.200922-2-blum@kernel.org>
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
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX2WkI900TsWXO
 nJfvaiAJFxChxa+8PtEK1bdqXQBLbfr6IC54/j3jXDm4GhtsKpf1knGAtitqPSdN6adnq66B77y
 ti0lzDd/oYxCxTXntgoYrirAUW/4mos=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0d6b76 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=xv9-u4Ek6W31DJueHk8A:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX05M25ub2zUWK
 gETBsk39aJAflKz4qvb5iUN2f96YIm3nGYsL3xF9hrmGE1Co1GasaSrnXGfSoMIGEBloCF6txd2
 1nv7SLaWruT2zON8ZLuCClvBc2iL0qFVcUiQ5jlSr5VWWu7d1qTxpaarAzT7xcvnOBASw94Gvwe
 CKjeWzEQdRAZBE2c5mOnRljJxH2qFjUI8NPLNcpgLspTUssFg4v46blH9J3K71pQcJq6MikGcaV
 kaVVMlYglNP5UX5Fgibgq9i3LMushrEibBt34JW8XmrtyOFuxP5PfWwTHrKpQSahnmL8zXxhfXL
 u07guc2Kzl+L0lJ6UG7Lf+hAYbfjaZ6WZX2+eLzs1SMWU79X2yA7zODld6MhZckBumrbIFUakFt
 Pj/Oujs52xmf6+wf9Xhe0wAo0aPlNOv240ZqRHRiOOtvckU8/I9Ddtl3AQEIScEu1aOwWtJnLuH
 mx1u4kit7qtzDZDT+PQ==
X-Proofpoint-GUID: Tq9oqRjO6xCOl-JJ9POasyK3R8Nks0rf
X-Proofpoint-ORIG-GUID: YkrK1y2RKvQVTPT3ZMpWWIB323I810Yl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1011 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300048

On Tue, 20 Oct 2026 13:40:28 +0200, Thorsten Blum wrote:
> Add __counted_by_ptr() to umem_info::buf and umem_info::ranges to
> improve access bounds checking via CONFIG_UBSAN_BOUNDS and
> CONFIG_FORTIFY_SOURCE.
> 
> In check_realloc_usable_mem(), return early on krealloc() failure and
> use sizeof(*buf) when deriving max_entries from the allocation size.
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/kexec: Annotate umem_info members with __counted_by_ptr()
      https://git.kernel.org/powerpc/c/16c05fac835bfed80386096693027d9f2221cd31

cheers
