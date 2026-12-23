Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798016651;
	b=F4rmYu5aEE5/AO6L6Z7dv7euiO+qGimv6aQnKKE+MmHfgDwHTEf/5h/XdokhQ0gwgk7A
	 34b+QGKro/1mvtsIzHy71MjMd5GemHLgyTgv+I2GxNQpCTKhzVXbFQFOPRa2R0jrP5JE/
	 Hen8Fj/zG64AFBDLajeE8ZDsJZBhSDlFYYVOWzcubnA1+qSODVmhp7uDp45HA5A7ONPbx
	 v+9hyWYLJ9OmmzppY/VZXD/Oh4Oh1UJXgS3Twx7W5GB4jo6AYglsGaTPJiQVMIBI2RzTV
	 SE/Dn6bXyKpr49aarM/Dkm2Ytuu9xR6PiBGxO4KMDC+yBHJVzEwkFvjVhH2QCuul6Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=LdVu7qZpKUoSJ56PHd3ENQdYvAdFye800+Wz7latHrY=;
	b=XD8yEixsHOTe/l0A8yjh27FPDMxrQwX2fd3DtwCWv7RX3aX1pSqtWpEsamDO6FfkkpXF
	 KKXjOQFcC4EvvbEIIHObr544ZYYXXfZfnv8cJ/thON9AGLYvVtcB2ZG5ApJ/RSmA3r/oe
	 ij6zNFNnZq0tpf9FE+4mVoAFqMecQOWDqoucwjFzCdfNJsdGSalXuFlfy6QKe5xnjuZzI
	 a7PjeIMTeyRTrFvuL/OOBXrv6qFIlNBOxRrvz3JNTv61yBLW4dqNahCkdVii0JmvmEN+r
	 Lx5148MCatQbDaPi4oAxjS0unHs6xwEk+uFo0M0IzBIO7r8dHU96RbIPIl0ZsbtjQFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=medios.digiscrypt.com;
	spf=pass smtp.mailfrom=medios.digiscrypt.com;
	dkim=pass header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=D3LD19E5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C79606A339
	for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 09:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C79606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=D3LD19E5
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c526cd606f0so233150266b.3
        for <linux-hardening@vger.kernel.org>; Wed, 23 Dec 2026 01:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798016649; cv=none;
        d=google.com; s=arc-20260327;
        b=S77ciIkvmoPg5y+1B0DyEM8RHmk3cnmBUh9n/pEtQbsPL6/YcGJZoDpWy6XR4aam0v
         esuIJmI2onpDrS3/SuRgAE9e/qRY6gnWQb0dxV0JVHojs3J/RHdqr4UBiMoxXCFcpIEE
         OvC14b7RdLx7HjB+7/zt4eFWWmBQTiWSZ5gI55dVZ4weIakXTA/3UqwJ1e94eWvRF826
         iQuHvWGLrAVXI5/4T+1j2Rsa7xf1OYnQKI/PAbFuiukGUmK+1qRh+9zI4rvpYIxQcjqv
         a5f6e0CijZFt6gyeeYD3RW7mYrOHf+IYo+ViW2kwVmJRX+YrmvKNQyTOSuPmHUkreaxK
         Ijlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=LdVu7qZpKUoSJ56PHd3ENQdYvAdFye800+Wz7latHrY=;
        fh=u8pWPA4WhaYAAuY6v7S2cQRvCu21qDb1sIJFZmFk++c=;
        b=sUEv22P+4l72cQQipI+EUlu6V1kdqu+jPNjJhPUcg/lLTCNx/zRqMJOuJEwe5ilZkx
         3g8UQ7WUQiGkle5nDMlQsb+jQBqOL2au+kA7fs1R4nb+yKF+2xUp1u5g86tVsfwbmbtH
         765bvrhlDgBUd6RhhDjAb7etvOj9ZWMfjLRqICQmuwn4OCijh8quEF2P1fjJJJnY1b3j
         PXflYxXpU3oqzbfbAVGdxx8nDOmLQP+CFnW+HcTYNi3S0dQKFsvzLcs0vlKIkcQ8DbjU
         y4Yrl4g+igZqY2wUpmxddNx58nYHV+cDrkp+r1Qd930NyWxSP7iNfOxk96QHpvIl4mnR
         nRmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=medios.digiscrypt.com; s=google; t=1798016649; x=1798621449; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LdVu7qZpKUoSJ56PHd3ENQdYvAdFye800+Wz7latHrY=;
        b=D3LD19E5mWxRrF1Dv9bqMcOevJVoF27Nbc8gED8kV8JhuOvTQC58qzfZrG5YO5lpKB
         RCfyyJqnDwuKFIq6EDP/9KJG4UM5V3lEpxnUv2NamI4jnYHjxNN6gYqACwLnGTiPxIe3
         dh3gBL4mpP/k2kMRdB0+y8peWYBY0KBd+kHvPAVrF4quzbrocpIk7Fuw6KsT6cSbPgPw
         dqDz6mOvnZqLWcPEB2vujiRtxefnL7gZHH9v/8UFAdRsSiTgQ9pHJnO/iImT420cDFLf
         6OyJaWHWivfgbfXrcZTPIZ1U3qfI4TFT2//4BwJMFdtneqzXZyaWEUxDx9L5fl4MZrJ+
         WjkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016649; x=1798621449;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LdVu7qZpKUoSJ56PHd3ENQdYvAdFye800+Wz7latHrY=;
        b=a8nYzO8ioHyZAtr2q1pjPc6LnJ7XSvFBJ1KOzDpfnPfeU2u/9SuHvPcrDBdUHWgtbE
         cBDwPDymSH5zGMWmzaVvhFBnuulQ1/nnsbIKgwjzCVnb9cLajYT88Bx+XRgkuXF0Ad49
         UilIdo0Bbz+92X7SGoc8akvy62Pu25pBKZ9WYKC+V3qFa2gMrixT73lBas45MzAk9sgp
         nSr2a6F1cxxAhpOSMsFHNMYJUqm+R6zK2djF60ci7JO74SLCegBhr7A4Kue1hwlSaSju
         iimmcq4cjVAOXaFLBPXTMysgKf2BPd3DOWal9xthSmHlqzA3H6XP6lAfrrwN9Tf4DxQQ
         2Qdg==
X-Gm-Message-State: AB4q+uEAaS6s949IRsxW70RyYjR4SkAYNGAUa6DbcJ01tI2NTRrZTKi/
	AX0Qadsia9lsaxgPuARKR+aV/9PFI6hO9oROygUIiNHPoz0IECea/9lsPOA4Nr5WcIngIhWs5+I
	t/Prbij6aAkg8E9hf96AnXnmiKGlz8u+IueBH4dIF2bgqMX2W7PBphQ==
X-Gm-Gg: AZFdTZcyzIxxzfuKky0rQfiGNV/RyJGAM+kBRpP/63RlGpK6N96wBVuEQ7h3Swy7Nit
	SEt50UGpH+26un+B+8Qc2Ilaf2w6SMee1f+9psXzCFTZs870s/sX8Z+gGEwkQ+ztGvuAmeBW9sb
	hZHhsycciORfwCMinybF3Y8pp3cdUexY/0f4i8V/TVmz729aeluh+uEg/r/orbDSXM/cW4/yJRG
	A2j3ji+fp/GJmxJdi5R6M/QKEPep8ZMpxpD+F3J1WY73DpV8RN20MbmZ4HEJI9wogDVfHypWSZ4
	ITSIhhEw5lpHm0nsqN43D983NQIT+iR6dNQgdw4v3PRIVB6n/zhgR6HdzlLmMCKNoo7LH0PabOC
	ukQ+Euz2UvQTdyS1YXRopw5MR6UdtKW3QMwHjeGeItoILinr9zNClpOqX
X-Received: by 2002:a17:907:7b8e:b0:c55:8652:d13b with SMTP id
 a640c23a62f3a-c59ea7e7ed9mr369191466b.16.1798016649316; Wed, 23 Dec 2026
 01:04:09 -0800 (PST)
Received: from 796743478778 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 03:04:07 -0600
From: ramsha <ramsha@medios.digiscrypt.com>
In-Reply-To: <ayqNBQfNnwu4DNnp@devuan>
References: <CAHUbcTO6dWLADduEoAf_huGV8FZBPnqLYhfdFjGVZn54FDBRZw@mail.gmail.com>
 <ayqNBQfNnwu4DNnp@devuan>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:04:07 -0600
X-Gm-Features: Aa3M54pwUppY04STWu_0K0Fz_JbgpLlHyuH2siqI1V_rZFElSLzoQyq-iV161GY
Message-ID: <CAHUbcTOWQpN6PtHdp1buGkTf=UDwshi4xUCabSfWiLcJmb+1aA@mail.gmail.com>
Subject: Re: [PATCH] wifi: mwifiex: debugfs: bound multicast list in info read
To: alx+linux-hardening@kernel.org
Cc: linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 22 Dec 2026, 8:18 pm, Alejandro Colomar wrote:
> Hi ramsha,
>
> > Date: 2026-12-22 08:59:08-0500
> > From: ramsha <ramsha@medios.digiscrypt.com>
> >
> > mwifiex_info_read() formats the "info" debugfs file into a single
> > PAGE_SIZE buffer. For station-mode interfaces it appends one
> > "multicast_address[N]="xx:xx:xx:xx:xx:xx"" line (41 to 43 bytes) for
> > every address on the netdev multicast list, using plain sprintf() with
> > no limit on the remaining space.
> >
> > The list is not bounded by the driver. MWIFIEX_MAX_MULTICAST_LIST_SIZE
> > only limits what is sent to the firmware (seemwifiex_set_multicast_list()),
> > not what the netdev holds, and local sockets joining multicast groups add
> > entries to it. The fixed part of the output ahead of the list is roughly
> > 650 bytes, so a list of about 85 or more addresses runs past the end of
> > the page when the file is read.
> >
> > Stop the loop with scnprintf() once the page is full. The statistics
> > and tx queue state printed after the list are also written with
> > unbounded sprintf(), so keep MWIFIEX_INFO_TAIL_SIZE (512) bytes free
> > for them. Their worst case is about 411 bytes: eight counter lines of
> > up to 43 bytes, the carrier line, and four tx queues. Four is
> > IEEE80211_NUM_ACS, the queue count passed to alloc_netdev_mqs().
> > Addresses beyond what fits are not printed. The multicast_count line
> > above them still shows the full number.
> >
> > The file is under debugfs, which is root-only by default, so the reader
> > must be privileged, although the list contents are influenced by
> > unprivileged users.
> >
> > Tested: compiled drivers/net/wireless/marvell/mwifiex/debugfs.o with
> > W=1 (defconfig plus MWIFIEX=m, CFG80211, DEBUG_FS), no warnings, and
> > checkpatch.pl --strict is clean. Not tested: the overflow was not
> > reproduced and the patch was not run, because no mwifiex hardware was
> > available.
> >
> > nxpwifi/debugfs.c has the same loop and is not changed here.
> >
> > Fixes: 5e6e3a92b9a4 ("wireless: mwifiex: initial commit for Marvell
> > mwifiex driver")
> >
> > Signed-off-by: Ramsha <ramsha@medios.digiscrypt.com>
> > ---
> >  drivers/net/wireless/marvell/mwifiex/debugfs.c | 17 ++++++++++++++---
> >  1 file changed, 14 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/net/wireless/marvell/mwifiex/debugfs.c
> > b/drivers/net/wireless/marvell/mwifiex/debugfs.c
> > index 573768b6ad91..5914680bb858 100644
> > --- a/drivers/net/wireless/marvell/mwifiex/debugfs.c
> > +++ b/drivers/net/wireless/marvell/mwifiex/debugfs.c
> > @@ -28,6 +28,12 @@ static char *bss_modes[] = {
> >  	"P2P_DEVICE",
> >  };
> >
> > +/*
> > + * Space kept free in the 'info' page for the fixed-size statistics and
> > + * queue state printed after the multicast address list.
> > + */
> > +#define MWIFIEX_INFO_TAIL_SIZE	512
> > +
> >  /*
> >   * Proc info file read handler.
> >   *
> > @@ -111,9 +117,14 @@ mwifiex_info_read(struct file *file, char __user *ubuf,
> >  		p += sprintf(p, "region_code=\"0x%x\"\n",
> >  			     priv->adapter->region_code);
> >
> > -		netdev_for_each_mc_addr(ha, netdev)
> > -			p += sprintf(p, "multicast_address[%d]=\"%pM\"\n",
> > -					i++, ha->addr);
> > +		netdev_for_each_mc_addr(ha, netdev) {
> > +			if (page + PAGE_SIZE - p <= MWIFIEX_INFO_TAIL_SIZE)
> > +				break;
> > +			p += scnprintf(p, page + PAGE_SIZE - p -
> > +				       MWIFIEX_INFO_TAIL_SIZE,
>
> This feels quite brittle.  How about using a pointer variable to mark
> the delimiter, which would simplify the arithmetic?

Good idea, done in v2: e marks the end of the usable area and the loop
passes e - p to scnprintf().

>
> Also, the conditional break would be better after the scnprintf() call,
> avoiding unnecessarily finding the next iteration.
>
> 	diff --git i/drivers/net/wireless/marvell/mwifiex/debugfs.c w/drivers/net/wireless/marvell/mwifiex/debugfs.c
> 	index 573768b6ad91..22735293b7a6 100644
> 	--- i/drivers/net/wireless/marvell/mwifiex/debugfs.c
> 	+++ w/drivers/net/wireless/marvell/mwifiex/debugfs.c
> 	@@ -101,6 +101,8 @@ mwifiex_info_read(struct file *file, char __user *ubuf,
> 		p += sprintf(p, "mac_address=\"%pM\"\n", netdev->dev_addr);
> 	
> 		if (GET_BSS_ROLE(priv) == MWIFIEX_BSS_ROLE_STA) {
> 	+               char *e;
> 	+
> 			p += sprintf(p, "multicast_count=\"%d\"\n",
> 				     netdev_mc_count(netdev));
> 			p += sprintf(p, "essid=\"%.*s\"\n", info.ssid.ssid_len,
> 	@@ -111,9 +113,13 @@ mwifiex_info_read(struct file *file, char __user *ubuf,
> 			p += sprintf(p, "region_code=\"0x%x\"\n",
> 				     priv->adapter->region_code);
> 	
> 	-               netdev_for_each_mc_addr(ha, netdev)
> 	-                       p += sprintf(p, "multicast_address[%d]=\"%pM\"\n",
> 	+               e = page + PAGE_SIZE - MWIFIEX_INFO_TAIL_SIZE;
> 	+               netdev_for_each_mc_addr(ha, netdev) {
> 	+                       p += scnprintf(p, e-p, "multicast_address[%d]=\"%pM\"\n",
> 						i++, ha->addr);
> 	+                       if (p >= e)
> 	+                               break;
> 	+               }
> 		}
> 	
> 		p += sprintf(p, "num_tx_bytes = %lu\n", priv->stats.tx_bytes);
>

Agreed, moved. One adjustment: scnprintf() returns at most size - 1, so
after the call p can be at most e - 1 and "p >= e" can never be true.
v2 breaks on "p >= e - 1" instead. In a small userspace model of the loop
with 100000 addresses this stops after 71 iterations, while "p >= e"
walks all 100000. That was only a model of the arithmetic; I still have
no mwifiex hardware to run it on.

v2 follows.

>
> Have a lovely day!

Best regards,
Ramsha

>
> > +				       "multicast_address[%d]=\"%pM\"\n",
> > +				       i++, ha->addr);
> > +		}
> >  	}
> >
> >  	p += sprintf(p, "num_tx_bytes = %lu\n", priv->stats.tx_bytes);
> > --
> > 2.56.1
> >
>
> --
> <https://www.alejandro-colomar.es>
