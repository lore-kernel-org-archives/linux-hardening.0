Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559190;
	b=z0EmwVnRYGZYxX2cVimYiCJo06hA48VbcjR47SEmvUVdw1WwuXZ9D7lMbDOoDg415D7l
	 JaO6DLmabTWPKsdvBwVGQP9VcGdtkOgVUbCDw8TI8sE9EuCzcUYEI+ggYIMgcLtR49cBl
	 XuReKa5lnO/+LLrO5kRuHkjG9Dqdi3bBLVMdHGGAWx9NeQEAGjv7KCrXn59AIpzHctRfc
	 pSulkGWNLmBuIXUSeOkBfhOwVmuFIK8W/+9dutoUPhxKM2lfF1ErhyFUaWNWko0+mOjHQ
	 RGGOpV2pe4nDWsx4My4S0YSSRy3O8Wp6YK5el5V8xNbNqEkvCgNGUN05FjCs6gawuCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sjhnov1ow/3FTtMD2fJ+paf5mbxiKwSMTySQfxwlrNA=;
	b=zW9qvGCtYn+SPHtfzYgfcylzBQnyolP53NOkOowLYt3akBjplATDfvSivR5qH5uchtGw
	 PN3IEWH18CQzwgTf1oObkT7DpDJyIJXoFCVsQoLycJH39abaHjPYLZZEa2sBsw9x2nh+C
	 VM/DO9ezMWksL+BDNgnfi4xLPq7jKx1ifrqPNpJVJ+0vCPWgn5XaaMYrbUylEbwEDL6c/
	 Wyc4SoDg+4vmDyJWMyfuozgFDrPIJ/dVSx06Wj51/dul/LrUISj0eQKel2Ovr5tYodKN3
	 /3jIebkn87N26zJrWZOrTlw7oMAGfR/dh1+bmL3LEkH0HsByEzt5CLPWmtOuAYqGkjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OFbCumci;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6991D606A6A6
	for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 01:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6991D606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OFbCumci
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so13814025e9.0
        for <linux-hardening@vger.kernel.org>; Thu, 17 Dec 2026 17:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797559186; x=1798163986; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sjhnov1ow/3FTtMD2fJ+paf5mbxiKwSMTySQfxwlrNA=;
        b=OFbCumciafo7lGZfLm7L6UCgXxFX5HGDfaMJyqnKQsRNkRRNMqXe5y+UmZH885j41p
         wh2wFGYYmJvQuRNa1iQi/ucAmcLk2XKuUTc+hBnSGn+kkJIcFUJXNIXH9Bl/VPdkPMZj
         eMs1p1M8wtGPh9KFeB+d4rdLIFykUMFMhX2rY3itYGX/p/AS/k8ogKv8USs7cZNQ6MHS
         /DGhbevk/jVOYf6eFEGFWfstXNr2PHLUuexSx9gUXibWL/lYwsK3MiGTBos4tDZ5JOJq
         pl3QFCOjndDK8VpwL64imdqoBcruIVS+5RNV2adMtg4+AuAzsvWSh23Dz2uUTsHn6VvK
         kITg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559186; x=1798163986;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sjhnov1ow/3FTtMD2fJ+paf5mbxiKwSMTySQfxwlrNA=;
        b=ZEHmy1+eovUpFW9MjX6BO3BEQ0uD+uWVK1qE1IT/+8+a3er2kQgL0UtRWtNHlY+KZH
         WhrXrcAxUQdw3w7VlvniDTL4vYOoBkk8Bp0adVaDxK1p4Vfaxz+Wn+XlX20asr49sxcC
         d33FMmIiFL02nFmegP+ktMLmsG9IPxXvFSOJj70PkjrWPgj6pOxqQ5eDpHRW+vc198au
         n+cacjSW9Ov3QEYBf610nqc3B62POecvhCPjzP7b9l60VWMcdOwdpywBcPvtvlVCuOIM
         yIrgoSg9WdoxxsNkPfhq1nkOZ/rOdtLaXd4ZsH+Gvcll+8CXJe/37cGqRmthosMQdDs3
         poiw==
X-Forwarded-Encrypted: i=1; AL+hErEM1PXHRwQyvzoqXWawfNQrh/18jOBCVrxHd7MzpQQyf1GJm9yBMWy37zBAqKjKKPGeUr9FTpB8oOIgeGWnPHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ077dOYfyBbQUS8o0Uv6DlIXJnmpmPYQVp8aatVJx8xAvqhVT
	Ls6sySW5rZ894Kam2VuCO8FrODbjLWOSlJEJ1LXOXbgMj7UG8pHZllwgFZJEXcmrOFI=
X-Gm-Gg: AZFdTZdNGIj5K3Fi4DLnufNWuAA9oX1P6uqMTIbedt5WIfub9+LgMijxL4WnREh4aa8
	eZs3S0DFkKKcvnv907Eh3tr+W0hjBWS8oOvcTbO4bWctTlqxtZ1KcN9nwwgMxd2l3j1+F/XCBem
	9ot/aCtTmwR3oAkSFynZbaDo44t1bXfyULGWDLQmUKsv1rkByCCscwNklWNZTfYRQAH2MzyoJ84
	s4RQemgNi4466e6ymSDK87VbgBu98Hdi65DXnGCd3FIPdBl/gOlK1cdBs/Ijg2cvqRVu9i2hFmJ
	PdyO/CwUfe3ySlbaRcILy/JB+EOaJpEeOoAcQcYNDxdYxAvrAD/+cPAeMn1g4xrfydmN/7Ve87c
	zzQBmNQZyWVx3HQosKaZ8IHzrjmKYYsOucEjHekSVRGOqPiph45/lP5M5ENL/iJVSOc+TxjDXqI
	dWsW4qSXAevU7kiPGTUjH+UNuQoQnnAuHxc6bZ/kqnuGrTANnocn7InrIgwqt7E9pfaa2vmrqEu
	fxHF4cI8baK6NspKbMTiCSbKlQLZarcVe3kBpAz7P4vf9pnM4NMkII1DXfqV2XLQYJs1sso5NsI
	yh3hbwxpdS9jO79ZEqOambA+/o7krOTkxIsmnrVzwW4JFZ7qOmVqAnQWmjj/HEUKIxB4cf8Mm9y
	wbgY84TfVZS+OupHMVrXUGTNVLnmGbKzyy/65Gy0EzqCfJG5DRDRltACN3NdXSkYsm+68tx+idY
	JM0f44xaw=
X-Received: by 2002:a05:600c:4e12:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bd9e0aedd3mr64930635e9.5.1797559186343;
        Thu, 17 Dec 2026 17:59:46 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm18900617a91.13.2026.12.17.17.59.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 17:59:45 -0800 (PST)
Message-ID: <f85c30c4-db73-4f30-83fa-ee8548035f57@clyso.com>
Date: Fri, 18 Dec 2026 02:59:40 +0100
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 21/25] libceph: split EC direct reads across shards
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
 <20261209-libceph-ec-direct-reads-pool-migration-v1-21-855629aab191@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-21-855629aab191@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Wed, Dec 09, 2026 at 01:41:04PM +0000, Alex Ainscow wrote:
 > +		/*
 > +		 * The shard says where it has data, in the object's
 > +		 * offsets, and sends just that data.  The buffer holds
 > +		 * the shard's part of the range and no more, so the data
 > +		 * is taken back to back as it comes.  Room for an extent
 > +		 * per chunk, so that the reply seldom has to make more.
 > +		 */
 > +		cnt = max_t(u64, div_u64(sub->len, sub->split->chunk) + 2,
 > +			    CEPH_SPARSE_EXT_ARRAY_INITIAL);
 > +		sop->extent.sparse_ext =
 > +			kzalloc_objs(*sop->extent.sparse_ext, cnt, EC_SPLIT_GFP);
 > +		if (!sop->extent.sparse_ext)
 > +			return -ENOMEM;
 > +		sop->extent.sparse_ext_cnt = cnt;
 > +		sop->extent.sparse_packed = true;

Hi Alex,

On the current ceph-client testing branch every split sparse read
fails here.  testing now has d9a0be48209e ("libceph: fail a sparse
read whose receive buffer is too small"), which is newer than this
series.  Its sparse_read_overflows() compares extent.length of each
SPARSE_READ op with the size of the op's data buffer.  A packed
sub-read keeps the whole range in extent.length but, as the comment
above says, gets a buffer for the shard's part only, so every one of
them is rejected before it is sent:

   sparse_read_overflows: 10000000001.00000000 op 0 sparse read 
0~4194304 > buffer 2097152
   WARNING: net/ceph/osd_client.c:2872 at __submit_request
    __submit_request <- submit_ec_split_read <- ceph_osdc_start_request
    <- ceph_netfs_issue_read

The sub-read fails with -EIO and the read falls back to the primary,
so the data is still correct, but no split read ever completes.  CephFS
reads (buffered, O_DIRECT, 4K) on EC 2+1 and 4+2 pools with
ec_optimizations and split_reads, against ceph main 0689d850668: 416
split reads, 416 fallbacks to the primary and the WARN.

Skipping packed ops in that check:

	for (i = 0; i < req->r_num_ops; i++) {
		struct ceph_osd_req_op *op = &req->r_ops[i];
		u64 data_len;

-		if (op->op != CEPH_OSD_OP_SPARSE_READ)
+		/*
+		 * A packed sub-read of an EC split read takes the
+		 * extents' data back to back: its buffer holds the
+		 * shard's part of the range only.
+		 */
+		if (op->op != CEPH_OSD_OP_SPARSE_READ ||
+		    op->extent.sparse_packed)
			continue;

gives 416 split reads, 0 fallbacks, no WARN, and the same data checks
pass.  Please fold it (or an equivalent) into this patch when you
rebase onto testing.

Thanks,
Xiubo
