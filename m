Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797655223;
	b=tSzj4V6DN2PlMnhkjlXXKvrPmLyoemgRqJNAUhdRsWSyZe7Du4AqBLYaIpXT5IrXqZP/
	 MhBt/Wl/4HPULcL3FScJyTmti1w+C1jKnuoQRpkNAeR+p2cIcMuopy+kNyTap2oZ6sj1O
	 wE5W0F3o7du+9i72XfQvZslfehIOC306l1bCTFcg040eGasV1QSrfamScHDYwS7dDiAfK
	 4RmsA0+xNk/FCuiCm3Nw8gl/mi6XgI6yaTHAbolp/IEBe/B0VzMKnkh6zGJj2JPb77Yb8
	 ehlpWmfAJfy5f8M86457sghDoHkAMweBFWqLE2ZD5Iu6XQgSPFzv7CFlYwLp3ofgkug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oymN+BTVkeD4OBFEipH8H4hcz9QIiTCcZGZn/3+5veU=;
	b=bJE6BNfxgL5YpRkU4HHu5fLm3FhxfdOGvb28Zjyf6Oa4hbjw2eFCCZ937/g6yEdnztJl
	 ZRrWwFZmZ3u7ZLyt6WhOK/DEZanfWu8nBMG/UFDz7eYdovhttvVzuLSrc544481jH6Dkf
	 WmswRwyMPd7nl1uBA/OFg9bTXLtI71DD1gZn3/xnqaK7+xGK8GLOmLXx3GxrvfoM7ZXsk
	 KLZy5Cs+efkzBmcSwsKsofycY9WPAky3XgRNk0uHHTHZUf3ePIXE2J4oQOmI2mDNLQUfn
	 eoUtHrNYMeUxStM9rDk1eSNWd5g86AJ6DPOHWf6kWBL+D5ds5TVtobY5tZ8JVhttEDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fEhWBYLw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77655606A331
	for <linux-hardening@vger.kernel.org>; Sat, 19 Dec 2026 04:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77655606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fEhWBYLw
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56c646b924so170341166b.3
        for <linux-hardening@vger.kernel.org>; Fri, 18 Dec 2026 20:40:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797655221; cv=none;
        d=google.com; s=arc-20260327;
        b=OqsaqaZQR4zTFFWbDZoRf/cONKomqxuDfC5Zsp9+ewYrFpxychHhQOCacHrjZ9YE/O
         EZ4nYMBCJKAFAk0MtdtjNGG+61FDchrlRMbrxoSC59vVDW5UYyMsDhCGJH3Lo3IINUZV
         iL13LspobmuIfb5RZ1pgCsBBuuXf4F7qYppsR2ey55bSKrop9dgJAG3a97vxQOZLJhO8
         WerNbjHIbbc4rbUZ+1gMcD/hn7E46IBnC4w6rQn3l0gpN8ok09ZiK52zTeaS7np0Plat
         3R0MGo3FPBwyNTxetkBQ/ECJA0/C2ZO4LkuWt7n77Ql6YE7XjoO5zLI+tq5353dXXB0l
         Qe7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oymN+BTVkeD4OBFEipH8H4hcz9QIiTCcZGZn/3+5veU=;
        fh=OS31xmLmHIPYkyl22roEdk/tCHfFW6HDv9dPgGETtfA=;
        b=VoMOYm2A5r3u6P+f3U/6nMuCvBtq4QoQSXFO2hSUhFBGRvLM+dbZ1PbHpXUwoilulb
         3pGVZG9UoXjOZ0hvVlIP4yLRbBxCqrqWLK6q7+KhQ2qSkEtbha5/0ig7x5NEDmo2JcPn
         CW09HCo3ofs3bau9X3wrQbWqdkNiMJjLgxPu1HP9ymLMWgLezOqrrPI/LTTvfg4zvA2a
         rn2iLriW1D6WCzjp7uPUVp61f+QaxWiudXIWyxTp81uKcadx3Q+u7NeuhxpN31+AcDfs
         DF7GwBpu1HGVCY7aJLml37BxkdcdhaqiU7cuECXrIVtIp4zRBvIhcxKkFRS4kY3IEmAf
         vdTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797655221; x=1798260021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oymN+BTVkeD4OBFEipH8H4hcz9QIiTCcZGZn/3+5veU=;
        b=fEhWBYLwqZrGr00QlcPxwxVNGHtllUI35PNcBZryMxudQH/O8T8IhJMYA15uLx+jq7
         r/hQvqkDrtr2kd1RC/fYxbWApffA3L76PbYxI+ZQkLweKRofoU9cp2qcuS+ivyESCBM/
         eUK3MYJT2KQ9IfVoqh9b99BacMvsIXehtR6fGjmQ4amfJZCR8jEB71VswOxO0nyn9CKa
         /r9InutAOEU7VfebYJ++48PcgnVl2dBbtRjujDRGm4Se/ch8O3M5tb6I4j+E9XV2jiAz
         TPADtjSE2ouQXsaIzeJxJlvk5m9kEImnCDIv4bEKw23K9n/dzoy9tBB42incBH54yykQ
         jUPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655221; x=1798260021;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oymN+BTVkeD4OBFEipH8H4hcz9QIiTCcZGZn/3+5veU=;
        b=jTqAduu6GqvUA7FmKaIEt6TGGQH+Lq3eP0TimZPfIncFizKSlx42usoCYSpuEV4R3D
         GleCR+v7o7PwGZ5o8o1P42HdHHGbXEjGYyYTAUj6H9ToEO9QWZ27AaPuJroB9XFOgkik
         SjwcWilpatEsBvvPdzqGbmMoBETZQZWyu8A9D0zWHcE2JCC2WBP27aJ/EKqFMT5io6Xp
         tE5q/OSRhKa6UdfrrqPwNJXm/1N6jQHifh4D1Y5uNEDTnH/nr9k6qp/QQdJEO2xnun7t
         auU4mtXWMKQ7pcJLlUh5pSLxlS9afTdQdU/VIxhwbmRIyAZn/iTQ7cm2htwyCl4fwUB8
         crVQ==
X-Forwarded-Encrypted: i=1; AL+hErFAWA54WtY3ETMc4TJljKoWYGBS4Mm7Yx4PuVdzB+r2OCibvTuON3RUTmi1nuafNaTXy2tJ+Lm5wgfFkZY+BF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjPiVFcpopoX9G7KIs8FVcs9j32gP5Qehid1mv6T1nkRA+Se+t
	06exn+TNIvfRiM94Hib7D6pwB6ur2y4UtxhPva1TodZXFWKLg1QUOASXlsdLWq5s8EzWj/IiK0L
	SJwn1LlKDVZihT15ENv2a5qEsa6CBHE0zPq/8ezzn1Q==
X-Gm-Gg: AZFdTZeE3jpk0By5OAAasUFbTUT9qee3QRUgZZAOHUyqNz1j2cr+XrQne7zawuJrK2I
	DzhXK5ArPKAmXpTXVHpFQRzsZPoQvBbyXsgzRQgP1G7IpqG6dbPh8QVHNZbNVZqsqSOzgwDvlcb
	6tRNHRp3tRBw2YhakSoMJ1IX2xpS2mdiynS6HBJTIodXq1XvxYZxesET02pPh7y2VrN1k+O4yAC
	KUU1GPH+pa57i7UoZaYtU1jOjqoMweEomxOm3gvGeRXjtpaGLFTIS52Cr0PuVlz4z5OOXN+GTyd
	KdtXedIKC7KbzSXzAEru06nszXRxfWy/vK2rnmRZmzTj7z/cKG9l7qF683qAtHyuEotrlLKZD0F
	DGyQRgYglx6qAs7jfDgSkcpNtbIUmYkBuwEtofBw7RItXvizACNf5D+AfxvhitF+vM41uHM5gU6
	YszxaKnCr/bmxXYcsqSJVQOAv0GHof/pok9TUHQ2Omc40YqxD6QfqobqmdmFDu1IReaqQCZg==
X-Received: by 2002:a17:907:2d25:b0:c59:90be:188d with SMTP id
 a640c23a62f3a-c599c20d7a4mr22022066b.3.1797655220144; Fri, 18 Dec 2026
 20:40:20 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
 <47161558-3330-43fd-ba43-a41c57db507c@clyso.com> <MN0PR15MB53483E576C1D98EB6AC32CB3EC5C2@MN0PR15MB5348.namprd15.prod.outlook.com>
In-Reply-To: <MN0PR15MB53483E576C1D98EB6AC32CB3EC5C2@MN0PR15MB5348.namprd15.prod.outlook.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Sat, 19 Dec 2026 05:40:08 +0100
X-Gm-Features: Aa3M54rW5xMaWWyz1dTN4DxnhyISmCSxw-ATTj9Ljl4mHJvF9ZnWKBimFh4Hh5U
Message-ID: <CAOJNxRLgAnx0GjDf7aw4zAGqyyxdACiC1j6by26OWK3KmRcaTg@mail.gmail.com>
Subject: Re: [PATCH 00/25] libceph: EC direct reads, pool migration and EC
 pools over zones
To: Alexander Ainscow <AAINSCOW@uk.ibm.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-hardening@vger.kernel.org" <linux-hardening@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 18 Dec 2026 at 12:24, Alexander Ainscow <AAINSCOW@uk.ibm.com> wrote=
:
>
> Hi Xiubo,
>
> Thank you for testing it so thoroughly, and for the fix to 21/25.
>
> I'll send v2 rebased onto testing, with your fix folded in and the two
> conflicts resolved. It will also drop the note that ceph PR 73794 is
> under review, as it has since been merged.
>
> May I add your Tested-by to the series?
>

Hi Alex,

Sure. While I will test it again with the V2.

Thanks
- Xiubo

> Alex
> ________________________________
> From: Xiubo Li <xiubo.li@clyso.com>
> Sent: 18 December 2026 02:02
> To: Alexander Ainscow <AAINSCOW@uk.ibm.com>; Ilya Dryomov <idryomov@gmail=
.com>; Alex Markuze <amarkuze@redhat.com>; Viacheslav Dubeyko <slava@dubeyk=
o.com>
> Cc: Jeff Layton <jlayton@kernel.org>; Kees Cook <kees@kernel.org>; Gustav=
o A. R. Silva <gustavoars@kernel.org>; ceph-devel@vger.kernel.org <ceph-dev=
el@vger.kernel.org>; linux-kernel@vger.kernel.org <linux-kernel@vger.kernel=
.org>; linux-hardening@vger.kernel.org <linux-hardening@vger.kernel.org>
> Subject: [EXTERNAL] Re: [PATCH 00/25] libceph: EC direct reads, pool migr=
ation and EC pools over zones
>
> Hi Alex,
>
> Thanks for the series.  I rebased it onto the current ceph-client
> testing branch (52117d176e39) and tested it against a vstart cluster
> built from ceph main (0689d850668, which has the pool migration
> series): 6 OSDs, EC 2+1 and 4+2 pools with ec_optimizations and
> split_reads, a replicated pool, CephFS and krbd, on a KASAN kernel.
> One problem, in 21/25 (split sparse reads all fail on current
> testing, with a fix), and two rebase conflicts, in 12/25 and 20/25: I
> replied to those patches.  What I tested, all on the series plus the
> change suggested in my reply to 21/25:
>
> - Data checks on CephFS (EC 2+1, EC 4+2, replicated; buffered,
>    O_DIRECT, 4K reads; read_from_replica=3Dbalance): no bad data; direct
>    and split reads both taken (442 direct, 432 split in one run).
> - krbd image with an EC 2+1 data pool (read_from_replica=3Dbalance):
>    fio crc32c verify and O_DIRECT reads of 4K to 4M; 20482 direct and
>    3641 split reads, the image reads the same with 1M O_DIRECT and 4K
>    buffered reads.
> - krbd on an EC 2+1 pool: 64K O_DIRECT readers against full-stripe
>    writers for 30s, 3251 reads, no torn read; split reads that saw a
>    version mismatch went to the primary.
> - Killing readers (SIGKILL) while their split sub-reads wait on a
>    stopped OSD: the cancel path of the split ran 20 times (one
>    sub-read cancelled, one already completed each time), the split was
>    released, no hung task, no KASAN report.
> - osd_request_timeout with a stopped OSD: reads fail with ETIMEDOUT,
>    later reads are fine.  umount -f while split sub-reads wait on a
>    stopped OSD: the readers get errors, no KASAN report.
> - OSDs killed and restarted under readers: 21011 split reads, 915
>    sub-reads got EAGAIN and their reads went to the primary, no bad
>    data.
> - 9/25: with one OSD down (noout) the 2+1 pool gets primary-first
>    pg_temps ([NONE,x,y] with the primary not on shard 0).  Writes and
>    reads of objects in those PGs work with the series; with
>    is_primaryfirst_pg_temp() made to return false, a write to such a PG
>    stays stuck until the OSD comes back (more than 10 minutes here).
> - Pool migration of a replicated rbd pool to an EC 2+1 pool with
>    ec_optimizations, with a krbd image mapped (read_from_replica=3Dbalanc=
e)
>    and a writer (write + read back) and a reader running through the
>    migration: 423 writes, 82609 reads, no bad data; 24 migration
>    redirects, each resent; the watch moved to the new pool, a resize
>    after the migration reached the mapping, and the whole image matches
>    the expected content afterwards.  A client without the series is
>    refused by the monitors while require_min_compat_client is vampire.
> - A client without the series (testing as is) still works against a
>    cluster with the stretch_zones osdmap flag and EC pools with
>    ec_optimizations and split_reads: the same CephFS and krbd data
>    checks pass.
> - rmmod of rbd/ceph/libceph after the runs: no KASAN report, no
>    "objects remaining" from the libceph slab caches.
>
> Thanks,
> Xiubo
> Unless otherwise stated above:
>
> IBM United Kingdom Limited
> Registered in England and Wales with number 741598
> Registered office: Building C, IBM Hursley Office, Hursley Park Road, Win=
chester, Hampshire SO21 2JN
