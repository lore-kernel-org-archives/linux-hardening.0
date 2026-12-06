Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576989;
	b=iOf9RM4TH8b5P0i3/CK3xQKJse4Rj2XZnSbzBVRDKM3Zu9HRaLoSfrNA1Xm5mnYPPpMZ
	 xdk+12Ph3Afc4YM3t5PGHlWkVHiJ/FLn01dqu7TExmL/b1ChlsZ8n+Cl6MBpqmBvsD1Ha
	 ADqAYhTMU6R3shpuTNNWMo2tw5yDta387DC1Xnc/L1ua6d5+KzmkQnbJ73TnwaRyiQZx3
	 Cx82Gm74npI4vIJks9rUJqmXkug+mmUKMn5W63LkCCdI6HwybYw5D7TO6Ii0lugcMUoLW
	 Wf4UEboUULcvytxuvWAi90csMmURhJeMFHSNFChnTJWoTPfRjKZQXhD5XSVRBZCi0fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576989;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
	b=Z2x+KiYd56tuScGINKdlB7Z+GTsVSJfDZc23lDvbDXho9bpyNTloI1P7R2OwhvBvpfK5
	 g2FC2tpWF0R3nzEN7ADhcZVMzvgrjhLPp02o6ieAj6L6Ez9Dc6Oz7z93l5bxYvwqAH8mQ
	 sW8ukZ/CMzPbb4Z8yA3OPmlbqMJg4ZgcYuKHh+lt0bVHunGY8nIfsjzwaTl8lMjotb2jP
	 GwbZnq7qmbJ2CWewLHc2yD8gs47fqWzIn+uuzYa0VmitEhUgfBbVyFfkXFhEiWM4EozkB
	 Ne75zpnYtsHQ6ywaQhIE9EvQ8bvhuIMkCuMU3NKO7OLW02n/sQapNJ6atM2jZPJSsUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F59606A324
	for <linux-hardening@vger.kernel.org>; Sun,  6 Dec 2026 17:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F59606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7d2b25786d9so1395919137.0
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 09:09:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576987; x=1797181787;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
        b=ZDX5B2dRMSyuk2xGsWhtDGr3Qd6FMS7GLOmrZe4QA+FPzA4qnjm5aX8XE/Wb8J9tel
         ByaICW1mYljB16L0+KZvNxY89NxgamyiALhrB8BOhe2YQZajiHLeA2jkeHuar4J1Sv8v
         aWXoCGkhZKxfw2ko/KMqq8m7AN0uKnO7fr5Vx+taCpbofRbiB8WXFDLGVYTNbR/pI9gX
         T96fknMGhp1IcU1sriieKja/xBztog96Ii9wXxD3edNcGmMFkTe+zasUu9d3+M4Jkf6V
         bGGZa5wQdQ8UowI/puoucv3Vvb9vNbT10H+/9Uw+l4qYnjkE32fey86TtbkrCA2SjM3A
         ynSg==
X-Forwarded-Encrypted: i=1; AL+hErFB5LmoXFtb/ThP0smc4I/XsvMQlSxHkmxKlOEUrBB5U7kpxfssW49BWHcS+nSGr5vnoee6Ni9YwQI/nU471fE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOMLeerp9K972v+F5u4EAJtyoKs6IiIoYx5JzX+vnbshgu1RFn
	jwYueIXCAtj+a3kEMV3HfgaeAmATzOoQG+o7eIHMAocNlGi0oDDQfJQPnNVNFPSH
X-Gm-Gg: AZFdTZcOZCS/8eaUA8JtcMQVu+suewJ0SuNdl7Zu4GgKsrgU9bpA3MEIm/N9hkvovAH
	ksYIrIdY1141XqUQKaOwS2i9duwnLhnTP/ueb+jHyYr/vU6Go/KgdQW70h3qsIaMw0D3WVKoB66
	gb2eRJBWSmqX+HPKo8o02ZuZ207z42bSLXy06c2lGB+As6rgAyPkIlPCXKPwX2a3k5gzysqQ3N1
	UyKefcnCnue/tT6OiBZx4PPn9MrbETr6NKELYJgARTfuP6s2Kz6tVfOEOf7bOCL9HJ/TpNeeMhn
	aiWZNtQg3CrkwWa62nUO9BIoakrwFFUcqS/Ko3oP58Ry60Jvzs7iTZRe9kYUdqu+/1dKpgdsZdW
	xkUVZgj8dKoxQaBHgz1OdMKAaGffkQm1MBBc6P2iUw63TbNyOcwC9leECShKYYlPNUOA1Q0QpB5
	/f8RCcQrRxVHaZh8mD3IjBw+/imYL6niQuJpWMjHHwccpie7w8N4q/5LNGpYHPlYhHatxDIWVqG
	i5WA78D/he0Un9zNEA4+75LX6xgpkC14vw3wzur8J8q7xcuZO+61/T5dqOnajo0OWXWO4r3EWq2
	IJQWdHMnpzf9Tt7U0ubpicCNheL0kFBk+Kc8t7qBNA3ZKvHiIhgBmIzZGzF8LucxFuqLXw==
X-Received: by 2002:a05:6102:3fa3:b0:7cc:226a:f977 with SMTP id ada2fe7eead31-7daec8a6717mr7142002137.36.1796576987569;
        Sun, 06 Dec 2026 09:09:47 -0800 (PST)
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com. [209.85.221.180])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae96e9d30sm4437647137.6.2026.12.06.09.09.47
        for <linux-hardening@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 09:09:47 -0800 (PST)
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f021859e49so1089805e0c.3
        for <linux-hardening@vger.kernel.org>; Sun, 06 Dec 2026 09:09:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGDpMVKWfjVPnA12f8B+FuyZM/l6P2oPznI9EC9/k5H3WQtmJSx9Z41FRva1tvTLO9IdciUxOazBAXzRFCURbs=@vger.kernel.org
X-Received: by 2002:a05:6122:179c:b0:5ea:c722:b3a with SMTP id
 71dfb90a1353d-5f01cfa71e6mr7880764e0c.7.1796576596615; Sun, 06 Dec 2026
 09:03:16 -0800 (PST)
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
 <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
In-Reply-To: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 18:03:04 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
X-Gm-Features: Aa3M54okaRYTOYzVCrKLcRHtLjgZ1WFjwdlwXxYT1fu5-sIdY3J6jFlBUyf-FSA
Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
Subject: Re: [PATCH RFC 02/16] dma-shared-buf: Add struct dma_shared_buf
To: Alistair Popple <apopple@nvidia.com>
Cc: Karol Wachowski <karol.wachowski@linux.intel.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rodrigo Vivi <rodrigo.vivi@intel.com>, Matthew Brost <matthew.brost@intel.com>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Alex Williamson <alex@shazbot.org>, 
	Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, dri-devel@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, 
	Alexey Kardashevskiy <aik@amd.com>, Mina Almasry <almasrymina@google.com>, 
	Baolu Lu <baolu.lu@linux.intel.com>, chaitanyak@nvidia.com, 
	Dongwon Kim <dongwon.kim@intel.com>, Felix Kuehling <felix.kuehling@amd.com>, jhubbard@nvidia.com, 
	Karl Mehltretter <kmehltretter@gmail.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com
Content-Type: text/plain; charset="UTF-8"

Hi Alistair,

On Tue, 1 Dec 2026 at 08:08, Alistair Popple <apopple@nvidia.com> wrote:
> Currently the sg_table is used by dma-buf exporters to describe the
> range of physical addresses to map to the DMA API. This is then passed
> directly back to importers.
>
> This is problematic for a number of reasons. It exposes exporter side
> information to importers and doesn't have the capability to describe
> memory that isn't backed by struct page which is what MMIO such as PCI
> BAR needs.
>
> Add the dma-shared-buf as a library to handle this. A new type to
> replace the exporter's sg_table, struct dma_shared_buf, is added
> to describe a range of physical regions for mapping by the library.
> dma_shared_buf_map() can then be used to map this for a particular
> device.
>
> The mapping function handles either direct P2P mappings using the PCI
> peer-to-peer core if a p2pdma provider is listed, or system memory
> otherwise. This allows dma-buf exporters to use common logic to
> create mappings instead of open-coding it which is hard to get right,
> especially for P2P cases with complex routing and IOMMU requirements.
>
> This is kept in a file of its own as none of it depends on a DMA-buf and
> it could be a library elsewhere.
>
> Signed-off-by: Alistair Popple <apopple@nvidia.com>

Thanks for your patch!

> +/**
> + * struct dma_addr_list - Memory as a list of ranges of a device's DMA address
> + *                        space
> + * @size: Sum of the range lengths
> + * @nr_ranges: Number of entries in @ranges
> + * @priv: For the owner of the list, which is whoever called
> + *        dma_shared_buf_map() or built the list itself
> + * @state: IOVA state when the list was linked into a single IOVA
> + * @attrs: The DMA attributes the list was mapped with
> + * @bus_addr: True when @ranges are PCI bus addresses, which needed no mapping
> + * @ranges: The DMA addresses covering the memory in order. For a mapped
> + *          dma_shared_buf that is one entry per range of it, or a single
> + *          entry when it was linked into one IOVA.
> + *
> + * Returned by dma_shared_buf_map() and released by dma_shared_buf_unmap(),
> + * which is all @state, @attrs and @bus_addr are for. Anyone the owner hands
> + * the list to reads @size, @nr_ranges and @ranges and nothing else.
> + */
> +struct dma_addr_list {
> +       size_t size;
> +       unsigned int nr_ranges;
> +       void *priv;
> +       struct dma_iova_state state;
> +       unsigned long attrs;
> +       bool bus_addr;
> +       struct dma_addr_range ranges[] __counted_by(nr_ranges);
> +};

Please keep nr_ranges and bus_addr together, to reduce holes.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
