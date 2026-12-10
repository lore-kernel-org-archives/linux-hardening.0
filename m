Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940414;
	b=c1y9S04cslZDu8Afa7R9t2gUylNAgpM+QBFC82jJVOhCfUBJFkMSfYzqCJ3wcNbcFXbv
	 VMWbsMre2+ZJqGZlXbB8e/65zeUYO67QXc6xpNqa5xaLw+EsBgEOWVwTFl+GN2KBkEuoi
	 yG4ZbV6QwKIExkxL0gl81EgdSnc9Fpr94UoPdJedywu0C+VGvXAZ3OHb797b2tplsNrXy
	 vaCp7cK5rp2gQqCrD4AgwpcHRGzAnXo24Smg2/7Wn1fEGtHpW6a5/c6/MMQZKZq7FknqT
	 8C8LcSAxniGsVsnnAW0y/UEYyc+RwMXuQjitp9A2U7ebVIhe2DwvYKf8ZxAzw9fF4ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=0yppMVv95fouBPU18g1TH9tjtzi9zIAgScnJKG6Z1Ik=;
	b=utGGBo3W+8ATYDa8kNKr5ay6ZsGR6VsXHMub57S6qAe/w4y5vDlNs+51XVgvptSQ9C/b
	 YbevXsiZiA/XRWJMmtSrNB+TBqBzK0QZU4ZEutN1NWd002AMYx71u+E0vCUuGPKvY+V/7
	 rU6/k/CvWt67z2Oo+VQL4/pU51t5G4mKgOSNxVbcTChUqLY+Lcz+gMYuLvVrNIB0F1VMX
	 w48V43QQlRk+/+6HI0DaACqYjukzlxCpBi39VlXRE9y0ti5Gt9MQqygr7UfY2t7r9SpRo
	 /IKjvzKvpebaZ/iz3jwfRiPPONKF/wNqB2B561kiYmOr17WtBuQ+hqf+hTa+Bi8cquQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdPyjhr0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA853606A31A;
	Thu, 10 Dec 2026 22:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdPyjhr0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88A541F0092B;
	Thu, 10 Dec 2026 22:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796940414;
	bh=0yppMVv95fouBPU18g1TH9tjtzi9zIAgScnJKG6Z1Ik=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=WdPyjhr0C8agDdyX9Kpswb9JyEpSK1oPGJMVRGEwNgLmsr7lBrhheByMlsR2e0CvO
	 +VJEwObVVMbTQoTqRg3nZA05lVeGHEJJLW0tUrTBPZHy/4NzIligsgzUjaJfiOkBgg
	 2BXxZ8UZ96oagBDKjfFf91ZfdXde+ZuDE13SfUJFkQTbBuVi3lqhU9uU0CNIcXuolb
	 Rl3CCx+0k/HM5z5aSuItgLzWU1Jxv64jrEVg/FTSF6MUiTixo6GiXjhi1jgG8Drjxl
	 urH7R2SZN6mHkoOLZ8XDuMtROKTF+TnTVxyYi5YII/joPuialR7XT1c1ltn/uee0vE
	 f2ALrgJKn21rw==
From: Thomas Gleixner <tglx@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: radu@rendec.net, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, kees@kernel.org,
 gustavoars@kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, linux-hardening@vger.kernel.org,
 kernel@collabora.com
Subject: Re: [PATCH 2/2] irqchip: Add support for the MediaTek VDisp
 Interrupt Crossbar
In-Reply-To: <20261210115750.120555-3-angelogioacchino.delregno@collabora.com>
References: <20261210115750.120555-1-angelogioacchino.delregno@collabora.com>
 <20261210115750.120555-3-angelogioacchino.delregno@collabora.com>
Date: Thu, 10 Dec 2026 23:06:51 +0100
Message-ID: <87bj6shjt0.ffs@fw13>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 10 2026 at 12:57, AngeloGioacchino Del Regno wrote:
> +/**
> + * struct irq_mtk_vdisp_slot - Interrupt crossbar slot
> + * @hw_src_id: Identifier of the routed Hardware Interrupt
> + * @in_use:    Tracks whether this slot is used
> + */
> +struct irq_mtk_vdisp_slot {
> +	u8 hw_src_id;
> +	bool in_use;
> +};

Please read and follow:

       https://docs.kernel.org/process/maintainer-tip.html

> +/**
> + * irq_mtk_vdisp_find_free_slot() - Find a free crossbar slot in controller
> + * @vdisp: Main driver structure
> + *
> + * Return: Number of slot with at least one free entry, or -ENOENT if not found
> + */
> +static int irq_mtk_vdisp_find_free_slot(struct irq_mtk_vdisp *vdisp)
> +{
> +	int i;
> +
> +	for (i = 0; i < vdisp->num_slots; i++) {

        for (int i = 0; ....

> +		if (!vdisp->slots[i].in_use)
> +			return i;
> +	}

> +static int irq_mtk_vdisp_domain_alloc(struct irq_domain *domain, unsigned int virq,
> +				      unsigned int nr_irqs, void *arg)
> +{
> +	struct irq_mtk_vdisp *vdisp = domain->host_data;
> +	struct device *dev = vdisp->dev;
> +	struct irq_fwspec *fwspec = arg;
> +	struct irq_fwspec parent_fwspec;
> +	unsigned long hw_src_id;
> +	unsigned int gic_irq;
> +	unsigned int type;
> +	int slot_idx, ret;
> +
> +	ret = irq_mtk_vdisp_domain_translate(domain, fwspec, &hw_src_id, &type);
> +	if (ret) {
> +		dev_err(dev, "IRQ Translate failed\n");
> +		return ret;
> +	}
> +
> +	if (hw_src_id == 0 || hw_src_id > REG_SLOT_MASK) {
> +		dev_err(dev, "Invalid source ID %lu.\n", hw_src_id);
> +		return -EINVAL;
> +	}
> +
> +	scoped_guard(raw_spinlock, &vdisp->lock) {
> +		/* Find a free slot in the crossbar... */
> +		slot_idx = irq_mtk_vdisp_find_free_slot(vdisp);
> +		if (slot_idx < 0) {
> +			dev_err(dev, "All IRQ slots are full!\n");
> +			return slot_idx;
> +		}

That slot search does not require locking. The core code serializes all
allocations through domain->root->mutex.

> +		/* ...set the crossbar registers to route the HW interrupt to GIC... */
> +		irq_mtk_vdisp_program_hw_slot(vdisp, slot_idx, (u32)hw_src_id);
> +
> +		/* ...and finally keep track of what gets allocated. */
> +		vdisp->slots[slot_idx].in_use = true;
> +		vdisp->slots[slot_idx].hw_src_id = hw_src_id;
> +	}
> +	gic_irq = vdisp->hwdata->gic_hwirq_start + slot_idx;
> +
> +	dev_dbg(dev, "HW Interrupt %lu routed to GIC IRQ %u\n", hw_src_id, gic_irq);
> +
> +	/* Crossbar successfully set to route the interrupt, wire it up! */
> +	parent_fwspec.fwnode = domain->parent->fwnode;
> +	parent_fwspec.param_count = 3;
> +	parent_fwspec.param[0] = GIC_SPI;
> +	parent_fwspec.param[1] = gic_irq;
> +	parent_fwspec.param[2] = type;
> +
> +	ret = irq_domain_set_hwirq_and_chip(domain, virq, hw_src_id,
> +					    &mtk_vdisp_irqchip, vdisp);

Setting hw_src_id as the hw_irq number at this domain level is
wrong. The source ID is provided by the caller, but the "hw_irq" at this
domain level is the slot index which is used to set up the routing
entry. That's what this domain is about, no?

> +static void irq_mtk_vdisp_domain_free(struct irq_domain *domain,
> +				      unsigned int virq, unsigned int nr_irqs)
> +{
> +	struct irq_mtk_vdisp *vdisp = domain->host_data;
> +	struct irq_data *data = irq_domain_get_irq_data(domain, virq);
> +	unsigned long hw_src_id = data->hwirq;
> +	int i;
> +
> +	scoped_guard(raw_spinlock, &vdisp->lock) {
> +		for (i = 0; i < vdisp->num_slots; i++) {
> +			if (!vdisp->slots[i].in_use || vdisp->slots[i].hw_src_id != hw_src_id)
> +				continue;

If you use the slot ID above then you can spare this walk because you
have the index ready.

> +	for (i = 0; i < mtk_vdisp->hwdata->num_regs; i++) {
> +		bool anything_in_use = false;
> +		u32 val = 0;
> +		int j;
> +
> +		for (j = 0; j < SLOTS_PER_REG && slot_idx < mtk_vdisp->num_slots;
> +		     j++, slot_idx++) {

So this happily keeps going through num_regs even when the second
condition is false. 

> +			u8 src_id = 0;
> +
> +			if (mtk_vdisp->slots[slot_idx].in_use) {
> +				src_id = (u8)mtk_vdisp->slots[slot_idx].hw_src_id;
> +				anything_in_use = true;
> +			}
> +
> +			val |= ((u32)src_id << (j * BITS_PER_SLOT));
> +		}
> +
> +		if (anything_in_use)
> +			writel(val, mtk_vdisp->base +
> +			       REG_VDISP_AO_INT_SEL_G0 + (i * SLOTS_PER_REG));

That code makes my eyes bleed.

> +static int irq_mtk_vdisp_probe_common(struct platform_device *pdev, struct device_node *parent,
> +				      const struct irq_mtk_vdisp_pdata *hwdata)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct irq_mtk_vdisp *vdisp;
> +	struct irq_domain *domain;
> +	unsigned int slot_num = 0;
> +	int i, ret;
> +
> +	/*
> +	 * Find the parent domain for creating the hierarchy later: this is
> +	 * done before allocating the vdisp structure to avoid continuously
> +	 * allocating and freeing, as that's practically the only thing that
> +	 * is more likely to fail in here.
> +	 */
> +	domain = irq_find_host(parent);
> +	if (!domain)
> +		return dev_err_probe(dev, -ENODEV, "Cannot find parent domain\n");

Above you have a very elaborate 'anything_in_use' and here you use the
most neutral name 'domain', which made me blink when looking at this:

> +	vdisp->domain = irq_domain_create_hierarchy(domain, 0, 0, dev_fwnode(dev),
> +						    &irq_mtk_vdisp_domain_ops, vdisp);

It's correct code, but intuitive is something different.

> +	if (!vdisp->domain)
> +		return dev_err_probe(dev, -ENOMEM, "Could not create domain hierarchy\n");
> +
> +	register_syscore(&irq_mtk_vdisp_syscore);
> +
> +	ret = devm_add_action_or_reset(dev, irq_mtk_vdisp_remove, vdisp);
> +	if (ret)
> +		return ret;

That ordering of register_syscore is clearly not intuitive either.

Use devm_irq_domain_instantiate() and you can provide init()/exit()
callbacks for the domain in irq_domain_info() and stick the syscore
handling into them.

Thanks,

        tglx
