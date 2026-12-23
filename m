Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070365;
	b=JT6ycTfDrmCFc49Lk7gMi6d6f2cttjLb1Y8E+BanLuAIdmY9jQ1pIxPdmfvVZco9ThVr
	 rTrsv/1/Ojn+2msdFHu8qucp8LmsjXXQqsgFlSc7781hS+8v3zTw+MGm1zlVgEWaLpjmM
	 OFSN8k5ejfNoiwTXmoo6BCrJEpfqTK1v4PGp9Lzqcr6M6StTpUgNjXWZjLDUdsoaScsbA
	 6YXE3eIC01qAyuVfobqIEd8WTIj87ldYv0h52VV9KGRDmt+eBWlHdUpv85sc7tEbivGxw
	 F7z8h42X1fP561erokCDKDXH9Ca284vL8j/rKKtbLd1HWZ1fV7SxHWkrWKFDWs+YHjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To;
	bh=MkP5y6WIQQrdSkeUwvc+AQCEilnK+MU86eUkFTe2Lvk=;
	b=GpTFIbJPEWpkDUYFRoXgvAIHB9/59kOF0hz0FlZFf5Tr4KhY24mHy13M4Dekznooi4Ww
	 ZGM+6qI6RzqHbCYCxwQ6Tm6TDIbKZoNYrraoj/IAkGTHQt52bEFQ4KzmZb91dCc3pAeD3
	 5meYfXRNIEbO7f4um3Fi3ynOgbEblCmhghAzXvbmagFO6i/zZgNJfiPqOAnIM6uhEctAQ
	 PsrDrtlI0tLQsU4rETyLp6WBUAxHhv6vMIB2ezJxChOV4lY4Mfzc8HP8lQ64GvM7Aiyo9
	 kgu+LA5I1gEqGPMA6b+bEYf3nnEHV1klNoNmxTFeVqR9ug+099ZOsypKAteXNGt/GKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=BrQe2ach;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6454C606A31F
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 23:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6454C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=BrQe2ach
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso1900871f8f.3
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 15:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798070362; x=1798675162; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MkP5y6WIQQrdSkeUwvc+AQCEilnK+MU86eUkFTe2Lvk=;
        b=BrQe2achEsOCxnPXSqEM3V9h+UnxyTJtlhCdiTfQOxGnZXw+caw9eLNzJVVR1sjcXY
         AqARp5aODMa3et2I4VbTGUweldDOWUNXUetxWA9U7QGCyik6axve39qK6/u3woDCrYAA
         PD5xPHcbQs2shHAz1QLLUT4iEwYxff4zH80qE1RIogS01/EaVkAyg/Xm0XiT8wBAhX6s
         vbd0KDgmeyfIkkwO4NNIfWZzVc53cKVfn3kDXQwFrL4LhBrzZ9mRtptGZfRWtU/ElQ+6
         039bVAmMZODVOP9WEmO68DzWYAIZ0YDoWuuxf4KCzN7Qe12lDe1XQ4QsWWUN0dffYBnA
         h+DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798070362; x=1798675162;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MkP5y6WIQQrdSkeUwvc+AQCEilnK+MU86eUkFTe2Lvk=;
        b=r1A+GSpfu5Q8URw3k3i3G620bqG3veQ6vnOgHNgRVNcDxl3Dx4hJUQCpbRVF3yFRoM
         svMcNE3zLUP1Z53eixd+rRI4v2IE0uh+l0KUEkuYplCsS7bjxrFiRz45Oew+BESvz7QW
         VbpsMpes93EUUzpUt855y3kAGeVopX8kzZkVmeMjP3KTu0obj7LiNpSh0wDUXo7m8uYs
         brx4qWBAVhxpscuqnqcVLPL6uEvYUmlKLd6GyfPLPaTxce+Pu2orvZPx+C+RHTMNehOu
         HgLGCp+1grua3R3ihMqIj3UD1BLeHyJgGHYcPl4r9tg9K5LwCHekRaFyYUmELIAFhVPr
         Ruqg==
X-Forwarded-Encrypted: i=1; AL+hErE98ljKxsnjSjYIByspGJHmhYu8PhJrSCe/9NR+p0n9936EPboUknAtRZbyGx65+vBUnG4JXPgC4AiXCXcO3ls=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9G7is5WGh/zeBuohroVSXw44AghPpNR8JbKi1rvEK7U3TwUMC
	F3hMNLxSHbdkLq7NAxmpTNuSmaCixZUJgEBY+E8MesJGxKPxpTObPR+SA36hEDDZ0VQ=
X-Gm-Gg: AZFdTZerae6h9V3XebZudnoqrC1I3fCtA+GmYOkaGK4lek0f2mazuLsDaW2tgxI6M6K
	Vumr0op+plvtGy30Ihp8nV7+x4Q/koDu9RC8bWYoaCHAJCLZlkdHn7j149upg+qjLel8gL7SjiA
	JZu5fbhsWhsPRu3MV+4Tuhcuvn+fX3G36m4XsIxzbJednTkiDdubgI+OgoP1v/VmQ6N8CwxWfKR
	fijuT7V/6vwBtICTUy9hENYUnfCmSAj+xWc8mrMwEjve3CjcqIIrRKjn8Aa9mWVcg4U/CkCXD3+
	JYDIJNFrmkIbuUrMUk8TSLyKDjxSvLjseNLCdIEjuSm+AIMjg2QHaFn+9r5UsmJ1xDVgL/KfRXV
	+8dSIqE7tcbla6Z3KTckWZYhLo1vdx74EfJ5fewOLvSSnQ08LM5SXTIvcxVIwF7Ad/fqJxhgPgj
	6Fv7/zwG619NeNpDHM6Iew9BEFZ9vz2Lv5p8YNwXO5IOCmhgVIK4hrkoaaeDRsFnHRFTlr+ixWN
	WZZ+yn2n8geqsUhhOI0iMG5nnr9AikcbeMPucHxeeaBNHiSjg0pU96GIJj+RE+mM3RXWHvX7YAH
	0flqzIB6mLqOJ302RiYvmS+tX2xmvpFEyIiN0Pvjz/AvSRkgOfF/5c0wEAJELHZRdSk/VCN6qps
	eZwXVsKdMlN0L3gO0IlCPew4Grg2EzatrsEVsTb5TVg8EC1aXFrRQtZCWOI7PJCgLPNNHYdqTEn
	ACuyhprSo=
X-Received: by 2002:a05:600c:a316:b0:4bd:828c:22fc with SMTP id 5b1f17b1804b1-4bdcf85c5e6mr93586145e9.3.1798070362263;
        Wed, 23 Dec 2026 15:59:22 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm784023a91.9.2026.12.23.15.59.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 15:59:21 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------ex7gmW4aFchId3tAV8xFBXI7"
Message-ID: <ac91ce16-be9c-45a1-b190-3539ff71c9b9@clyso.com>
Date: Thu, 24 Dec 2026 00:59:16 +0100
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
Subject: Re: [PATCH v3 12/30] libceph: follow pool migrations
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
 <20261222-libceph-ec-direct-reads-pool-migration-v3-12-a0d2eba46bc1@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-12-a0d2eba46bc1@uk.ibm.com>

This is a multi-part message in MIME format.
--------------ex7gmW4aFchId3tAV8xFBXI7
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Tue, Dec 22, 2026 at 04:08:13PM +0000, Alex Ainscow wrote:
 > +	checked_pool = t->target_oloc.pool;
 > +	if (force_resend && is_write)
 > +		t->ask_source = true;
 > +	if (calc_migration_target(osdc, t, &pi,
 > +				  force_resend || t->ask_source)) {

Hi Alex,

The watches are fine now, thanks: see my reply to the cover letter.

There are still two cases where a write that the source has applied, and
whose reply was lost, doesn't get ->ask_source and is applied again in
the target.  I tested both with debug code in libceph that drops the
reply of one DELETE, drops the osdmap messages while a pool is migrated,
and then lets the client fetch all the epochs in one message.  The
DELETE is a blkdiscard of a whole object of an rbd image; another client
writes the object again after the migration.

1) The primary of the PG goes down before the migration starts.

scan_requests() moves the request to need_resend in the epoch that
changes the primary.  It is not on any OSD then, so scan_requests()
doesn't see it in the later epochs of the message, and kick_requests()
calls calc_target() for the last epoch only, which isn't the force
resend epoch:

   primary marked down after e461, migration started in e467, last force
   resend epoch 474, 15 epochs in one message:
   send DELETE tid 46 pool 22 osd1 e460 attempt 0 ask_source 0
   (reply dropped)
   send DELETE tid 46 pool 23 osd4 e476 attempt 1 ask_source 0

Pool 22 is the source, 23 the target.  The object that the other client
wrote is gone.  Without the primary going down, the DELETE is sent to
the source with ask_source 1, and the object is still there.

2) The pool is migrated a second time, with the image mapped before the
first migration.

->base_oloc is the first pool of the chain then.  The monitors set the
force resend epoch of the source and the target of the new migration,
not that of the older stub, so force_resend is false here, and it only
becomes true after calc_migration_target(), for the target.  No OSD has
to go down for this one:

   24 .migrate-2   target 26  force resend epoch 497  (the mapped pool)
   25 .migrate-3   target 26  force resend epoch 515
   26 del                     force resend epoch 515

   send DELETE tid 70 pool 25 osd3 e498 attempt 0 ask_source 0
   (reply dropped)
   send DELETE tid 70 pool 26 osd1 e517 attempt 1 ask_source 0

The object is gone here too.  I got the same result in two runs of each
case.

For 1), comparing the epoch the request was last targeted in with the
pool's force resend epoch, instead of relying on seeing that epoch,
fixes it for me:

+	last_epoch = t->epoch;
  	t->epoch = osdc->osdmap->epoch;
...
-	if (force_resend && is_write)
+	/* also if that epoch went by since @t was last targeted */
+	if (is_write && (force_resend || (last_epoch &&
+	    last_epoch < pi->last_force_request_resend)))
  		t->ask_source = true;

2) still fails with that alone.  It needs the same check on the source
of the latest migration rather than on the base pool.  Once the
migration has finished, no stub but that source itself says which one it
was, and calc_migration_target() goes back to the root, so I also look
it up there: the pool with the same ->migration_target and the highest
force resend epoch.  With both changes the DELETE goes to the latest
source with ask_source 1 in both cases, and the other client's object
is still there.

I just attached my two patches to fix them and with them applying to 
this patch directly there is not data lose anymore. You can apply them 
directly or just use your better fixes of this.

Thanks,
Xiubo
--------------ex7gmW4aFchId3tAV8xFBXI7
Content-Type: text/x-patch; charset=UTF-8;
 name="ecdr-v3-fix1-missed-epoch.patch"
Content-Disposition: attachment; filename="ecdr-v3-fix1-missed-epoch.patch"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL25ldC9jZXBoL29zZF9jbGllbnQuYyBiL25ldC9jZXBoL29zZF9jbGll
bnQuYwppbmRleCBmYTgwN2YwLi40ZDk2NDg2IDEwMDY0NAotLS0gYS9uZXQvY2VwaC9vc2Rf
Y2xpZW50LmMKKysrIGIvbmV0L2NlcGgvb3NkX2NsaWVudC5jCkBAIC0xOTY2LDYgKzE5NjYs
NyBAQCBzdGF0aWMgZW51bSBjYWxjX3RhcmdldF9yZXN1bHQgY2FsY190YXJnZXQoc3RydWN0
IGNlcGhfb3NkX2NsaWVudCAqb3NkYywKIAlib29sIHNob3VsZF9iZV9wYXVzZWQ7CiAJYm9v
bCBpc19yZWFkID0gdC0+ZmxhZ3MgJiBDRVBIX09TRF9GTEFHX1JFQUQ7CiAJYm9vbCBpc193
cml0ZSA9IHQtPmZsYWdzICYgQ0VQSF9PU0RfRkxBR19XUklURTsKKwl1MzIgbGFzdF9lcG9j
aDsKIAlib29sIGZvcmNlX3Jlc2VuZCA9IGZhbHNlOwogCXM2NCBjaGVja2VkX3Bvb2w7CiAJ
Ym9vbCB1bnBhdXNlZCA9IGZhbHNlOwpAQCAtMTk3OCw2ICsxOTc5LDcgQEAgc3RhdGljIGVu
dW0gY2FsY190YXJnZXRfcmVzdWx0IGNhbGNfdGFyZ2V0KHN0cnVjdCBjZXBoX29zZF9jbGll
bnQgKm9zZGMsCiAJYm9vbCBlY19vcHRpbWl6YXRpb25zLCBwZ19taWdyYXRpbmcsIHBvb2xf
cGdzX21pZ3JhdGluZzsKIAllbnVtIGNhbGNfdGFyZ2V0X3Jlc3VsdCBjdF9yZXM7CiAKKwls
YXN0X2Vwb2NoID0gdC0+ZXBvY2g7CiAJdC0+ZXBvY2ggPSBvc2RjLT5vc2RtYXAtPmVwb2No
OwogCXBpID0gY2VwaF9wZ19wb29sX2J5X2lkKG9zZGMtPm9zZG1hcCwgdC0+YmFzZV9vbG9j
LnBvb2wpOwogCWlmICghcGkpIHsKQEAgLTIwMjAsNyArMjAyMiw5IEBAIHN0YXRpYyBlbnVt
IGNhbGNfdGFyZ2V0X3Jlc3VsdCBjYWxjX3RhcmdldChzdHJ1Y3QgY2VwaF9vc2RfY2xpZW50
ICpvc2RjLAogCQkJICAgICAgQ0VQSF9PU0RfRkxBR19MT0NBTElaRV9SRUFEUyk7CiAKIAlj
aGVja2VkX3Bvb2wgPSB0LT50YXJnZXRfb2xvYy5wb29sOwotCWlmIChmb3JjZV9yZXNlbmQg
JiYgaXNfd3JpdGUpCisJLyogYWxzbyBpZiB0aGF0IGVwb2NoIHdlbnQgYnkgc2luY2UgQHQg
d2FzIGxhc3QgdGFyZ2V0ZWQgKi8KKwlpZiAoaXNfd3JpdGUgJiYgKGZvcmNlX3Jlc2VuZCB8
fCAobGFzdF9lcG9jaCAmJgorCSAgICBsYXN0X2Vwb2NoIDwgcGktPmxhc3RfZm9yY2VfcmVx
dWVzdF9yZXNlbmQpKSkKIAkJdC0+YXNrX3NvdXJjZSA9IHRydWU7CiAJaWYgKGNhbGNfbWln
cmF0aW9uX3RhcmdldChvc2RjLCB0LCAmcGksCiAJCQkJICBmb3JjZV9yZXNlbmQgfHwgdC0+
YXNrX3NvdXJjZSkpIHsK
--------------ex7gmW4aFchId3tAV8xFBXI7
Content-Type: text/x-patch; charset=UTF-8;
 name="ecdr-v3-fix2-chain-source.patch"
Content-Disposition: attachment; filename="ecdr-v3-fix2-chain-source.patch"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL25ldC9jZXBoL29zZF9jbGllbnQuYyBiL25ldC9jZXBoL29zZF9jbGll
bnQuYwppbmRleCA0ZDk2NDg2Li5jZDZmNzcxIDEwMDY0NAotLS0gYS9uZXQvY2VwaC9vc2Rf
Y2xpZW50LmMKKysrIGIvbmV0L2NlcGgvb3NkX2NsaWVudC5jCkBAIC0xODYyLDYgKzE4NjIs
MzggQEAgaW50IGNlcGhfb2JqZWN0X2xvY2F0b3JfdG9fY3VycmVudF9wZyhzdHJ1Y3QgY2Vw
aF9vc2RtYXAgKm1hcCwKIH0KIEVYUE9SVF9TWU1CT0woY2VwaF9vYmplY3RfbG9jYXRvcl90
b19jdXJyZW50X3BnKTsKIAorLyoKKyAqIFRoZSBzb3VyY2Ugb2YgdGhlIGxhdGVzdCBtaWdy
YXRpb24gdGhhdCBAcGkgdG9vayBwYXJ0IGluLiAgRXZlcnkgc3R1YiBvZgorICogYSBjaGFp
biBwb2ludHMgYXQgdGhlIGNoYWluJ3MgdGlwLCBhbmQgdGhlIG1vbml0b3JzIHNldCB0aGUg
Zm9yY2UgcmVzZW5kCisgKiBlcG9jaCBvZiB0aGUgbGF0ZXN0IHNvdXJjZSBvbmx5LgorICov
CitzdGF0aWMgc3RydWN0IGNlcGhfcGdfcG9vbF9pbmZvICoKK2xhdGVzdF9taWdyYXRpb25f
c291cmNlKHN0cnVjdCBjZXBoX29zZG1hcCAqbWFwLCBzdHJ1Y3QgY2VwaF9wZ19wb29sX2lu
Zm8gKnBpKQoreworCXN0cnVjdCBjZXBoX3BnX3Bvb2xfaW5mbyAqdHBpLCAqc3JjID0gTlVM
TDsKKwlzdHJ1Y3QgcmJfbm9kZSAqbjsKKworCWlmIChwaS0+bWlncmF0aW9uX3Jvb3QgPj0g
MCkKKwkJcGkgPSBjZXBoX3BnX3Bvb2xfYnlfaWQobWFwLCBwaS0+bWlncmF0aW9uX3Jvb3Qp
OworCWlmICghcGkgfHwgcGktPm1pZ3JhdGlvbl90YXJnZXQgPCAwKQorCQlyZXR1cm4gTlVM
TDsKKworCXRwaSA9IGNlcGhfcGdfcG9vbF9ieV9pZChtYXAsIHBpLT5taWdyYXRpb25fdGFy
Z2V0KTsKKwlpZiAodHBpICYmIHRwaS0+bWlncmF0aW9uX3NyYyA+PSAwKQorCQlyZXR1cm4g
Y2VwaF9wZ19wb29sX2J5X2lkKG1hcCwgdHBpLT5taWdyYXRpb25fc3JjKTsKKworCWZvciAo
biA9IHJiX2ZpcnN0KCZtYXAtPnBnX3Bvb2xzKTsgbjsgbiA9IHJiX25leHQobikpIHsKKwkJ
c3RydWN0IGNlcGhfcGdfcG9vbF9pbmZvICpwID0KKwkJCXJiX2VudHJ5KG4sIHN0cnVjdCBj
ZXBoX3BnX3Bvb2xfaW5mbywgbm9kZSk7CisKKwkJaWYgKHAtPm1pZ3JhdGlvbl90YXJnZXQg
PT0gcGktPm1pZ3JhdGlvbl90YXJnZXQgJiYKKwkJICAgICghc3JjIHx8IHAtPmxhc3RfZm9y
Y2VfcmVxdWVzdF9yZXNlbmQgPgorCQkJICAgICBzcmMtPmxhc3RfZm9yY2VfcmVxdWVzdF9y
ZXNlbmQpKQorCQkJc3JjID0gcDsKKwl9CisJcmV0dXJuIHNyYzsKK30KKwogLyoKICAqIFdo
aWxlIGl0cyBwb29sIHRha2VzIHBhcnQgaW4gYSBwb29sIG1pZ3JhdGlvbiwgc2VuZCBAdCB0
byB0aGUgcG9vbAogICogdGhhdCBob2xkcyB0aGUgb2JqZWN0LCBhcyBPYmplY3RlciBkb2Vz
LiAgVGhlIHRpcCBvZiBhIG1pZ3JhdGlvbiBjaGFpbgpAQCAtMTkwOCw2ICsxOTQwLDExIEBA
IHN0YXRpYyBpbnQgY2FsY19taWdyYXRpb25fdGFyZ2V0KHN0cnVjdCBjZXBoX29zZF9jbGll
bnQgKm9zZGMsCiAJCW1pZ3JhdGVkID0gdHJ1ZTsJLyogZmFpbGluZyBhbGwgb3BzICovCiAJ
fSBlbHNlIGlmICh0cGktPm1pZ3JhdGlvbl9zcmMgPCAwKSB7CiAJCW1pZ3JhdGVkID0gIWZv
cmNlX3Jlc2VuZDsJLyogZmluaXNoZWQgKi8KKwkJaWYgKCFtaWdyYXRlZCkgeworCQkJcGkg
PSBsYXRlc3RfbWlncmF0aW9uX3NvdXJjZShtYXAsIHBpKTsKKwkJCWlmICghcGkpCisJCQkJ
cmV0dXJuIC1FTk9FTlQ7CisJCX0KIAl9IGVsc2UgewogCQlpZiAodHBpLT5taWdyYXRpb25f
c3JjICE9IHBpLT5pZCkgewogCQkJLyogY2FzY2FkZWQgbWlncmF0aW9uOiBzdGFydCBmcm9t
IHRoZSBsYXRlc3Qgc291cmNlICovCkBAIC0yMDIzLDggKzIwNjAsMTQgQEAgc3RhdGljIGVu
dW0gY2FsY190YXJnZXRfcmVzdWx0IGNhbGNfdGFyZ2V0KHN0cnVjdCBjZXBoX29zZF9jbGll
bnQgKm9zZGMsCiAKIAljaGVja2VkX3Bvb2wgPSB0LT50YXJnZXRfb2xvYy5wb29sOwogCS8q
IGFsc28gaWYgdGhhdCBlcG9jaCB3ZW50IGJ5IHNpbmNlIEB0IHdhcyBsYXN0IHRhcmdldGVk
ICovCi0JaWYgKGlzX3dyaXRlICYmIChmb3JjZV9yZXNlbmQgfHwgKGxhc3RfZXBvY2ggJiYK
LQkgICAgbGFzdF9lcG9jaCA8IHBpLT5sYXN0X2ZvcmNlX3JlcXVlc3RfcmVzZW5kKSkpCisJ
aWYgKGlzX3dyaXRlICYmIGxhc3RfZXBvY2gpIHsKKwkJc3RydWN0IGNlcGhfcGdfcG9vbF9p
bmZvICpzcmMgPQorCQkJbGF0ZXN0X21pZ3JhdGlvbl9zb3VyY2Uob3NkYy0+b3NkbWFwLCBw
aSk7CisKKwkJaWYgKHNyYyAmJiBsYXN0X2Vwb2NoIDwgc3JjLT5sYXN0X2ZvcmNlX3JlcXVl
c3RfcmVzZW5kKQorCQkJdC0+YXNrX3NvdXJjZSA9IHRydWU7CisJfQorCWlmIChpc193cml0
ZSAmJiBmb3JjZV9yZXNlbmQpCiAJCXQtPmFza19zb3VyY2UgPSB0cnVlOwogCWlmIChjYWxj
X21pZ3JhdGlvbl90YXJnZXQob3NkYywgdCwgJnBpLAogCQkJCSAgZm9yY2VfcmVzZW5kIHx8
IHQtPmFza19zb3VyY2UpKSB7Cg==

--------------ex7gmW4aFchId3tAV8xFBXI7--
