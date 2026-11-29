Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952253;
	b=tY4Y1+veS6NZqsPryEp+HmA7mVSw/Ai4b0OTpvQj4p5PIP0eDwf1yNkaxA0B8I4K7wB0
	 c+LnqDwjKemoqzeJ/LMjSx4X/jDTcS1H1V4OQameO63WGmDSeWvhlMDivpFOYvGEmRFSC
	 dbRaFp3wnc82rvWJ9Rj4rCktmktP8mQg4USCoi0BFQE4pG56EyjHuuCOreC5v4A6BTNlS
	 LohvBE+IpYgs0libCJvNnLKXJO57qOOr31oeMoVVxzmqQlkC2Knm7lMO+mo/5wynP7MgQ
	 Dh2Eo2bC2sSarCHynqhcqyKA0xllrU6ZRuvcCnS3G/qvtZMUFyrKC/cIDXbVZZg/t3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=;
	b=Z3NBSqWgQ4abRwc+GocNK5m5OxptDWChonHLB9FLrNZbtUD39PuIKkasFRb12A54QfNi
	 zYqPlDMQ2MnXaClp91bwcRFCaaabOLKAB+JTwLRkViNxrmb4acPJ1TgVAHblQ5iGNqvB0
	 ezNPDir0qeSke5rl4l7949wxWr+DUPZVHQ7M3JZWgeJevGGZbJG+mzaB425s4C/L+VKtY
	 I8DP6Fv/XrGrQidFLDlUVRFhQC5z1Xt9Rl38umMHXZn0GsOHdzapXtJ51E4lcjSUMho77
	 52/wflPevW/QrumGR7DBc34JWC3zf2nqLdcyGHAKWS+G11G7MUcI1+GkKiKk2L7/5OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CAAvV3YW;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928F060A260A
	for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 11:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 928F060A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CAAvV3YW
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so92032095e9.3
        for <linux-hardening@vger.kernel.org>; Sun, 29 Nov 2026 03:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952248; x=1796557048; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=;
        b=CAAvV3YWgLn4YPcCKkGPz6WrS7eCyHbHkElLInLksjIcni6FznMawSmXg+Aie+NzCY
         /nS8SvC55H5KnmOZ8qktGYccHOcSDWcGHARRhdaIaTc5Q5phtIU72yBbUt7bR2dmbxrf
         SE/DL0DBb9gFK6l4EOR3Y1NRAcHflrdPNNSBKHyqZtAOrjJKDME4dXjz32h2O75+hg9W
         1p3D6ZssoeHX0gDfKql8jJhJnCy7xyKAndvAdOjp5IUQiTk9CM1ORtli8TlPPmJtzBCS
         NP+iZm3SDsUw2p0X+5SOcHhAijm/F1/3oTrHt0L3LPek2z9VwvzWpVR5+n+h+WgGoFom
         tuMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952248; x=1796557048;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=;
        b=R/P4crIl0bIXAOL+GIi2osv0epmvBOuk5wtFlNX0PULy7m52FMYnf6uywpEdIKR2K5
         S8QberIY6vro/LnOuPh8ExYTp0pJ3yiHuWQc6OxD3JA4KZgsoYT98oN3S50ZhLTm8lZW
         3WfXcb/epdFQoTAKAo7OLh3TdqPVjGzBv4YxmQagKfhL4Blr4EN8/PWflU9wGBS8Fsgo
         N0RkmWfxNB6QbSX1ojvGD/aq0Q2FmUwWHZuhsWSrKUQ+S6dtMotUZZ28VWp1cUm+qwba
         L4a+5GtgA/MQ7U3SzeVOHj1/v/RMe1DeRe4Mcow1oykot/8HDML/eHGWe5inh3ZtWvmI
         zS0A==
X-Forwarded-Encrypted: i=1; AL+hErGdQGOucz1gTlqMiqWcOTY23VOszTtwjPoz8t/xa49oW7iqCDZO94QfgOwt4fdJWL3fXOOHylFP0pow8FhYtl4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aBrP7UlsikeTW1NWco8qYuxMBuTlaCXwDmCCAmKfsxjl5mzJ4
	TGtIgvg3BtjbT6cbuzAvECyxnxv/DcEr9NYYqcSb+ebwqb4m9NydRa34t7T8npUKCn8=
X-Gm-Gg: AZFdTZcFhVSN6FqTagLs/b/nQYLLYbsqMSjud5O1WQWoKTsRhLFUV7R9pKVMLlSXVAt
	JFH26fnTNrwpckpbsGurM74c4CIbbkrfkXd4SCEo2+kLeByetEzxkMCSVH/S8eVyK6HVb/0M1CX
	QvuDZsrqdrI5Wk2evFMMLO5WtyLcSOX4IaIEi5rQezw+3rPtinti9ARmnsoXpkrBnz7mdLuoXe7
	yJNmKL6RmrqKAAnx61KhZESWsIHAScFbHwV/mVt5KsYvsoThThjW5cbMTJ9/d4tJHXHxkAyDbEf
	Ph/cwgPK8vlDD/SZ0IjIG3NLi9JghJoDMxP5NKkz8IG8D1PX4qhGifSo6aIix+Ffk9/Z4MTIqrc
	NiQP+tbqNfs9xLCJJj1B3+v06IsGS+MJCwJIxd7pPNoZp4g+CgfYeEvMdx9kRzs+217OkUYlLdr
	VnBvrJyPZB70CkCCe+4k8NvR9Qut/hSx5haHuAu5QjAKwYO++oOh2EefyNqC7PyHbLaKgbaiTpP
	xRHhEdIuJdFV3t1enA84lWzAnbHz9ciCtriX9aXrQPPpY198y8YrVSNbFgU3ZjIPM6l9MawjyHC
	j/GllsHQP6I/oXmRHFQWK2aA6Rr1EWTT5bNPmO3jZQhDfER2Pd8WnETHqp0pJXtTMUa+E4GXEgt
	3oCHEMIUkFmWrj1S6SOKFTWJZnTMlHdL5I3yDX0GQhyFKbTeMVw==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr633843655e9.31.1795952247989;
        Sun, 29 Nov 2026 03:37:27 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:27 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:44 +0100
Subject: [PATCH v4 11/14] accel/thames: Install memory mappings populated
 and dirty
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
Message-Id: <20261129-thames-v4-11-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

The GEM shmem helper maps by page fault, one at each page's first touch
and another at its first write, which its write-notify needs. The driver
installs the pages of a page-backed buffer itself with
remap_pfn_range(), writable and dirty: the A53 in the J722S has no
hardware dirty-bit management, so a clean page would still fault on its
first write. Contiguous buffers keep the GEM DMA helper's mapping.

This saves those faults in the first invoke of a model.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- Install only the pages of page-backed buffers; contiguous buffers keep
  the GEM DMA helper's mapping.
---
 drivers/accel/thames/thames_gem.c | 48 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/thames/thames_gem.c b/drivers/accel/thames/thames_gem.c
index 3c2846bb5297..930444a732e7 100644
--- a/drivers/accel/thames/thames_gem.c
+++ b/drivers/accel/thames/thames_gem.c
@@ -834,6 +834,50 @@ static void thames_gem_shmem_bo_free(struct drm_gem_object *obj)
 	drm_gem_shmem_free(&bo->shmem);
 }
 
+/*
+ * Every page installed now, dirty and writable: they are pinned for the
+ * object's life, and the helper would take two faults on each.
+ */
+static int thames_gem_shmem_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
+{
+	struct thames_gem_object *bo = to_thames_bo(obj);
+	unsigned long addr = vma->vm_start;
+	struct scatterlist *sg;
+	pgprot_t prot;
+	unsigned int i;
+	int ret;
+
+	if (vma_is_cow_mapping(vma))
+		return -EINVAL;
+
+	vm_flags_set(vma, VM_PFNMAP | VM_DONTEXPAND | VM_DONTDUMP);
+
+	prot = vm_get_page_prot(vma->vm_flags);
+	if (vma->vm_flags & VM_WRITE)
+		prot = pte_pgprot(pte_mkdirty(pte_mkwrite_novma(pfn_pte(0, prot))));
+	vma->vm_page_prot = prot;
+
+	for_each_sgtable_sg(bo->shmem.sgt, sg, i) {
+		unsigned long len = min_t(unsigned long, sg->length, vma->vm_end - addr);
+
+		ret = remap_pfn_range(vma, addr, page_to_pfn(sg_page(sg)), len, prot);
+		if (ret)
+			return ret;
+
+		addr += len;
+		if (addr == vma->vm_end)
+			break;
+	}
+
+	return 0;
+}
+
+/* Only the GEM reference: the pages are pinned for the object's life. */
+static const struct vm_operations_struct thames_gem_shmem_vm_ops = {
+	.open = drm_gem_vm_open,
+	.close = drm_gem_vm_close,
+};
+
 static const struct drm_gem_object_funcs thames_gem_funcs = {
 	.free = thames_gem_bo_free,
 	.close = thames_gem_close,
@@ -853,8 +897,8 @@ static const struct drm_gem_object_funcs thames_gem_shmem_funcs = {
 	.get_sg_table = drm_gem_shmem_object_get_sg_table,
 	.vmap = drm_gem_shmem_object_vmap,
 	.vunmap = drm_gem_shmem_object_vunmap,
-	.mmap = drm_gem_shmem_object_mmap,
-	.vm_ops = &drm_gem_shmem_vm_ops,
+	.mmap = thames_gem_shmem_mmap,
+	.vm_ops = &thames_gem_shmem_vm_ops,
 };
 
 int thames_ioctl_bo_create(struct drm_device *ddev, void *data, struct drm_file *file)

-- 
2.54.0

