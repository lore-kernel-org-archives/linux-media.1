Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576599;
	b=ObLYFDM4XK+4AUt15Oep7WZcyL01zjv75mmKb9HvCofv/rUwyeXB25Qjenl7KwLZJKmh
	 obPb9CCGnBUJDOumnIVvXiljVV+BZwPNodC0NfTYmmeeR13YGaZJj4BPX5t8e+1Nrd9vI
	 EkuPsSGNUtTowaDmNe6/pJbx4WAd+o0OLQOLOfsrCiPI+9BoBsC4LmfD63HJFmB12ZrU9
	 Skq5/5Pao38uFtkYJQsNwOZjadQ6QCm5p9dRmeGHrH3ylTQqNnXGIYLUPOcZUfgCq5BJS
	 MUQ/y1GM7Wg6P7p11qkmT5UVIzqIXuJo4zZQhr+0qaoYzCdGv9J5r0J3Mv1p3YlRtrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576599;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
	b=5RqcOT8jrrDkBRHe5LQEi+dkQQMlOTLki2jx3x0+SwaP9GNocUbKXnMEfLgwywybMVAD
	 e926/KNyfTei9zaC5fQMbstZbPKFrhgWp1EQPp6A+93nLeemmrFpuIvZv5pdO/+r4O66Z
	 ABkYgPbbvhcS/x0VFkds0NusHVZGJFcCSi5VMj1g/ylOFhfFfjoaM4ZUPasUKp5GDC9ci
	 NzBffy94IEAoxWSaMq2ruzi88TUBvstNxWQ7xSYfAjorFJtUvzbdj9/2gEDNqeYABGWpA
	 eXWEvXvtBfVr5R7QzDB2auYNsbOkJi/eLR/TarrEVaRLmjHohNyOLvWvCbOeIqXiSoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A03606A31F
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 17:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so1461109241.0
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 09:03:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576597; x=1797181397;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
        b=VYEqFAUGiQqHzGAi/TppnSL5W8lXwaAZCdFFIfpg39YT4Ykc/QvpA4tQ6sf9BH7rsj
         88f1y/EJlrUwi7ryCx/PSsRf/k7AH0y2VZ1btz67GItwRpCwzoMrg9BJO2njqSCEUnD9
         /nRh7BOhxrOy1gEA5t0jBUuPr/FDWHkGW/dVkz0dPI6M2tfZyHA8rZF6zZ7rAOMw+ncn
         Rvdcfanyy8wfX6/BiKVrhNueeHfUFeCBcPv76aNBpaxmuEE1SNtaMoha88XdHgJjnreX
         TfP+9n3bxa6+2Ti/uS7NRfEPZWKMJs4EtYrB8Q6mWQUqNQRE8SQ4yxZRZkb9VGRswiCO
         zv9Q==
X-Forwarded-Encrypted: i=1; AL+hErGGw9lfq71BivU8grqUQDskkC0SlBiU0oaEcBUA76Fsf33rnVelsDtlyonF7HUNqZRCzbwNpW5okVManA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7bvd0wHf7zKzDogRUcgS7gK8dByyr7lbwru95NQllfHoo7VmQ
	avfQ2kvypLJ3XV0g47mPRh0gOwcvK/xFweqBMJrSut7CKqgX9gHImvCBI5ARaNIl
X-Gm-Gg: AZFdTZf++0ZgKTorqdpGZ22iOLhQNjRLtpsjmteOLvtEZOf78DDWh8i7u83sG2D+uRR
	mRl1p0kY/ilBqJ5nOQOS3/RhprJgLf1J3Q/sUyK2rs4B1cV2lKEOsB0hbmyN22pLANhjxNDdpqw
	3rizb9jjESmQeYlN4TJdutji9S6/nw2nEZ1OCUOvIm7jWTLqBtlV/5jFBo2BgSYZi2SKSHdbw/+
	UXNG947VBuLdccpT7ERrhQ5s8NLvCdzd8DzaFyuKVby/Ys8RUyOAmW25qFLpTVVjVO/4aFzfuxU
	cNHfTmnTONM1/5KAYOYUlrXQr/GWIMuDfMjT0PhqfxqNP3lEHzDc0arsnA/30hIeZUnQCWHUXi9
	tFosNbn2OBlo/16urgHqbtBgLC8QHnhJ703VjQfJwJ/qgyjcSV5VVCWqU09Y2pqj03Yq1G0BgSY
	bDSSp15MQuWmYDbGjx+6RtVmGghdtoEcCWGPj/WBmw8OOcm7Wz88IkwVWXa97er89g0+CCFpQuf
	0hLlEKotTWyVC5sHGkT4ftp+IwnlxBJlnIY7a+EjFhYSDiooXGNNLPcuQDbOsOF4Sc951VF+5ic
	LWPuKBfETui6pCHHg4IvDkR9UHvGS1jZWZ3uYBXVZTY4l5M4TVqcJJg6E5Ng1CNiT/EK7g==
X-Received: by 2002:a05:6122:e230:b0:5f0:3964:5bf6 with SMTP id 71dfb90a1353d-5f039645c53mr865336e0c.14.1796576597493;
        Sun, 06 Dec 2026 09:03:17 -0800 (PST)
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com. [209.85.221.179])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d200988sm4717977e0c.1.2026.12.06.09.03.16
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 09:03:16 -0800 (PST)
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f022572c85so1198353e0c.1
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 09:03:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH0IkLFRj6FiX1SnRN+5gwiYKjSER7NOj6nolZkbHKURbdr6YJMUxTV45CDvfGhm/HFPay+xXL0jvmEdg==@vger.kernel.org
X-Received: by 2002:a05:6122:179c:b0:5ea:c722:b3a with SMTP id
 71dfb90a1353d-5f01cfa71e6mr7880764e0c.7.1796576596615; Sun, 06 Dec 2026
 09:03:16 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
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
