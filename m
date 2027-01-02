Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867243;
	b=KIH8+/DZLiRfBN7IY/IhYYoU5q1mqS11Izoas2aFOqlkqWIHo0WvPdmBzP7O5VHS+Tvm
	 4N8R9QnqITt2uIYrJUGoeZQbfgYtOFBXHgpRhGxMBHE6CxoCE7dkjOkdUnpnbaK7heLNd
	 u8MyKbzesheqCbtsDzRZJFmRAX+b01xVcqS6EjrDfRfUMRoXd4tEToLhV15u2fTbQzrOw
	 ZuTvRsTiELdOnr03b9N+zUfze6B//5ebsjKp33wd2RQw/zJj+P72aKFzZ2F+O4Owytd0Y
	 l6JUC89LFLN4dhSP2Npv3jdK2XCzc5vFsmVBhEo0jR533YgcrxaQ6zzuyJSoEkSxsJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yxXDO5cmLbkEy3/YongyNeREV+rEOiSJf/wpoG5dXWg=;
	b=yczozWjbcrpFbIx7Sr8HVcE9PpN55Np5j5Nv3AjHTHgpCwUOwvGpQvB5aJQ/9NGACpbH
	 8laOPLtmDxCK1MoxA1EZ5R0QzSMkaA7anS89V25trA+mbskmgGqvr7Q8gMYLsT0dbuqhZ
	 pr7j2ez1gNySurDBml8gKtlotYhOKhjZEnA3me0etGnwwTxEmn923PBTl9vGoBnipR+xg
	 ixDYVqPV5QOxVPSeyGGsVraSaxhYk/WRWmkXxgetCsRqTuhF3LHQHuC5reoUzkNRGqpmu
	 KcMjjwt/VXhqxILHhqDOduGs1z6CwiGnQZrtqTduZLwdg1vrj0wlEmlZ37krfp/nkhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OnnhxxU3;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EADF606A683
	for <linux-hardening@vger.kernel.org>; Sat,  2 Jan 2027 05:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EADF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OnnhxxU3
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso3967392f8f.3
        for <linux-hardening@vger.kernel.org>; Fri, 01 Jan 2027 21:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798867241; x=1799472041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxXDO5cmLbkEy3/YongyNeREV+rEOiSJf/wpoG5dXWg=;
        b=OnnhxxU3tA+B+WhQCc5ozZ5IhXdlCR49JVVRkldKyS8NSj6N8GElgFY0DpYJ5cPVT6
         WvLchgvM14GT4H47rTeljDjugR/lFZhXOO+5O2VIx2vT3Wo4AuHmgEvuaCLfKl0m6Sk2
         FOmuiwTmKoV+xPUSsz8a/UxwMUvBqYge6/QGsEIEROXkNxbo7lt1zQNHl+1VsC0n875G
         Nt5r3BPX5B2Gw5Im5qa1PF3XIwPD2SU3Hcx8BjVX3hz5Uh+KLKQNaaF/ApwImBoK8aFt
         AWL+8ntcvOkyM1sRzYx53jWgni+aG+ZYdaqEdeLMfTP/9lD3QZUMDsRu6lGb7r845F5Z
         NiBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867241; x=1799472041;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxXDO5cmLbkEy3/YongyNeREV+rEOiSJf/wpoG5dXWg=;
        b=U3hRlASh7r3FEzCTJhN8iYgM8EuuIBRjLIZMPGii49LOlHQL7p0rsZvSDSNZv43zQI
         Fr71QZrIF3q+wx6ObYnv0cG1nte3IRBoUwugTS25JGim4ob5Xouk7ds29I+8pHpfXBSu
         zPNqAvbCcKJcTiUS69m0/pRsF7rQLB/C/oTYQ4r57C7xEO98zQX6EDRYnEHvZqJfzWwa
         nWtP+G3It19549p3snmoe1KX7ZdDJHrEj2S6t9s5t8cJ4eobyrS9KmsOI46qZ3QmZ46z
         r8KOcbKECNvq5+nG4TVyGBIxMlIGhO7Mi6PaPBWdoyCCPj8AQ9Oj2qoAvtGaE9H/wsqz
         9a5A==
X-Forwarded-Encrypted: i=1; AL+hErFQTrax1gi0GPxBxhrqgdgxX2V4EmTatfMHjfyfETzbpFXzeBzK9Tmf6HCMCZwDAYTzk94mIrUsDNZr15cbE0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFu2yaNlVmdexW8p2mKPh/+F8lxb7zAisId1+zfePmw3qN2p5k
	tYfEYaf9K2Ug2Xf2cJJBPIbEhJxbjCnH51+sbjIuXDBdUA4mwIh8QQTm1BgwIiu+QZk=
X-Gm-Gg: AZFdTZf28IMNVtt72K3Cj0Ab0If9IfJPUKFwaKcMRFAng5DXBTSobUSNJZ2MwQyetl/
	s//4U5c0NO5WFYZRJh2mOsu1beLUHU0QT5G6FoYH2RtRMJ32N4bS4l1neDhgjLhbwSrv8OTkuLr
	NAXL+U/Ldwbl/hTYRujinB5e8CDgWFjGFkOzolv5p0cq1lqW/LNlzIrvoWk4owoagErzs/RWLiP
	LJ48Btv/i416XJ8gfNhAfxkf+aa77qVed0yw/JUo+KL8My6YmqMD+9YCBgCbXUHCXzbpUmahpyL
	jxxS7UwG0zWc44Tda3qogFhzppkFQoxy1At93eMi2EHXM+EtQlZNND8rSY/8VV7RMsys2T2uXzx
	VEtMn2jQDxUDP1vB4MRg3J54Vg2DROopsZAr9Ul+ZGwNpzl/ivYV4Jk8XrkrPCJ57ZgKMCqmUHf
	q0rAtvS+n99RaQQZEtqBPYyjdeAzyLF1IRdTPCnbhvLCxVDxqMVzsgWZNHIBu73NQdBGKsqIWPr
	iy0WTjJX5x4fTuAZw+eNa4vd+Oc1KflFpKesJiaj393mVVQECqrhYYESRAGOPSljk5I1d86Cdxm
	ZfdYKnsiF6oFQ2PRLrs1rwpqho5wB1spXmOmyfVo39J3a7KsOxRUynOd5DDV5ndl3eUN88hIzxH
	VC37T
X-Received: by 2002:a05:6000:420e:b0:4f1:5673:9c13 with SMTP id ffacd0b85a97d-4f16c2ca792mr27660098f8f.17.1798867240824;
        Fri, 01 Jan 2027 21:20:40 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm77910294f8f.27.2027.01.01.21.20.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 21:20:40 -0800 (PST)
Message-ID: <1baadfe2-56a8-48aa-98f0-2eda052d4e1d@clyso.com>
Date: Sat, 2 Jan 2027 06:20:33 +0100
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
Subject: Re: [PATCH v4 13/30] libceph: keep the migration watermarks of
 redirected requests
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
 <20270101-libceph-ec-direct-reads-pool-migration-v4-13-21712ffd582b@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-13-21712ffd582b@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, Jan 01, 2027 at 06:19:40PM +0000, Alex Ainscow wrote:
 > +		if (req->r_tid != tid &&
 > +		    ((mw && hoid_compare_wm(&hoid, mw->wm) < 0) ||
 > +		     hoid_compare_wm(&hoid, wm) >= 0))
 > +			continue;
 > +
 > +		dout("%s req %p tid %llu resend\n", __func__, req, req->r_tid);
 > +		if (req->r_tid == tid)
 > +			req->r_t.ask_pool = 0;	/* the source's answer */
 > +		cancel_map_check(req);
 > +		unlink_request(osd, req);
 > +		insert_request(resend, req);

Hi Alex,

There is one more case in which a write that the source has applied is
applied again in the target: the connection to the OSD is lost in the
middle of a migration, with no new osdmap.  ->ask_pool is only set for a
new osdmap, so nothing marks the write here.

After the reconnect the client resends its requests in tid order.  If
the first one is a read of an object that has migrated, the source
redirects it, and this loop moves every other request below the new
watermark to the target, also a write that was resent to the source just
before and whose answer is still on its way.  The target doesn't know a
DELETE that the source applied before the object was copied, so it
applies it again.

I tested it with debug code in libceph that drops the replies of one
read and one DELETE (a blkdiscard of a whole object of an rbd image) and
holds new osdmaps back from the client.  The migration is stopped half
way, past both objects, another client writes the deleted object again,
and then the connection is killed with "ss -K":

   send tid 93 ..0b read pool 7 osd0 e67 attempt 1 ask 0
   send tid 114 ..02 delete pool 7 osd0 e67 attempt 1 ask 0
   reply tid 93 ..0b result -2 attempt 1 redirect 1
   send tid 93 ..0b read pool 8 osd2 e67 attempt 2 ask 0
   send tid 114 ..02 delete pool 8 osd2 e67 attempt 2 ask 0
   reply tid 114 ..02 result 0 attempt 2

Pool 7 is the source, 8 the target.  The object that the other client
wrote is gone, in 3 of 3 runs.  v3 has the same problem, 3 of 3 runs
too; I missed it there.

Having such a write ask the source first fixes it, 4 of 4 runs:

@@ collect_migrated_requests()
  		if (req->r_tid == tid)
  			req->r_t.ask_pool = 0;	/* the source's answer */
+		else if ((req->r_flags & CEPH_OSD_FLAG_WRITE) &&
+			 !req->r_linger && req->r_attempts > 1 &&
+			 !req->r_t.ask_pool) {
+			/* resent in this epoch: it may have been applied */
+			req->r_t.ask_pool = pgid->pool;
+			req->r_osdc->asks_source = true;
+		}

@@ handle_migration_redirect()
  		erase_request(&resend, req);
+		/* not ahead of an earlier write that asks the source */
+		if (req->r_tid != tid && !req->r_linger)
+			follow_earlier_write(osdc, &req->r_t);
  		__submit_request(req, true);

The DELETE then goes to the source again, which answers it as a
duplicate:

   send tid 114 ..05 delete pool 10 osd3 e84 attempt 2 ask 10
   reply tid 114 ..05 result 0 attempt 2

With that change I also ran the cases in which the reply of a DELETE is
lost and the client gets new osdmaps (7 of 7 pass), fio with crc32c
verification on a krbd image while its EC 2+1 data pool keeps migrating,
fio on EC 2+1 and 4+2 pools, O_DIRECT reads against full-stripe writes,
and CephFS with and without sparseread: no bad data and no KASAN report.


Thanks,
Xiubo
