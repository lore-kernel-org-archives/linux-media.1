Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796269469;
	b=2oDfhb4I8GhHNGcqOh/ZzkX9jHFHMwkGAV0Z1mO84spGvt68SBVelS4eUc1EInOFwMqm
	 5jYZf/wvIZh1HbnqPDPITi5kTB+XLJajMk+0ylhhKweh0AgNh4r1JTwxk+wz3Xn+sRqlj
	 O4Ego9uDoozI7jwPjGKX+gdOSTK+o2QG7j4X8vc850mUwfHMe9NewDGxFxAmZ43Lxjxeo
	 yigFOp4m9vtTa5kS6ThhnR6nhiA4gWSIWxoHXYBb6AR5JeQItTrPyxrPBA/sXXn38LZOZ
	 PogoP0ImYAlIwKk8SwRD1z21ZBy/8xfg0J4xfTh9B0Qi+OrKg0aDkoTit5o8F5SM15g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
	b=Q7e31MluT4jpa46qXF4+KtySHTt8L8HbgrxENkqEUxEKE6QbkiIFkzrUK5aXAUOCqJkP
	 IDjK3Dw+Bn5tdop9hqF980KBp48FbKQoVLG1Pr1jZEANJan4XqRGGwDr4oMAwDCARRw08
	 WC4og400Q8M1jgEI8UHhaoYj6EBddXKhINP0jX5GtyQrjL5aX+KbYzbE/ZHzBp4KWsYad
	 rwy/AzFCvHXXKXzbSXHvzwxuuDSEB26eC6vEASIHzJD39fF367nuHfDdOYgjXsDFss3ZI
	 Qzu44j7G5zQIT0+Jfosao99VKfcBvkRpQqxUqRUsRmTjqBL3P/qACdq1PCw6w4Q4meQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvIhwPKM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A10606A333
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 03:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A10606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvIhwPKM
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921d1820958so6365936d6.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 19:44:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796269468; cv=none;
        d=google.com; s=arc-20260327;
        b=TubXEKUQopJTW2wMk0ixEC3JkR4jYeh04cfFnkfg4xJ1FLDwXj9cbytnY565bnJdja
         GcZuAhHefJaD+KbRSJRDE7jfg2cq6Lb5ZwzjqG71WNLU6yK939W4CtRISalHj76yu2f7
         h27txcEVmT2Y/L2T4CyXh9ReNi28LAuDXU2QQLOHt6NrHBTZlCrKluvjc2aMf3NYGfBq
         mBjiLseQb7RrqD6sL0nNLT9/hJxc1VpW3MnTxzHLnRwz31Yq6d+BlKdxB+xa9CGmXodI
         BdDh8WEbZbW3AK8KQhoYDQSecftuv75g6Hhvt8pIaaZl97+xzw/AoJLyCaQ72UJ/dwqT
         xNzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
        fh=9xYw7EPk3JYRLq2bIXbH3PRim6ViJndSF2+vm8lK2ak=;
        b=NIsULvse4rzYRTXhk1LcMfGFWHXQ/8hiLA+Jzzs4OvemMPfgBRCLz6z4YjrfeXuGuC
         mPvbam5Awaw5rUkOX9IWsB8EK4cK+CD10ZtoTsOgET3rQt+bbuixxTSU2l+WZ+NLTANC
         ZefWaQHJzUK7bgw958m3YKx2xobsW0j428EAu58P5RJT1pA+TZ9c89ht33QHIHjcA/Qf
         gk9Y4H8n3CRrRgXkQY7jkVtNcJVxXWFw64zcaRt941K5SgigHBl3ERBXKijgxi++Y2Qb
         wDEWvlbM4PbFdBM5AhStEqJgEY1VYgcinjzDqLXyIMdtNgqzhddVDGN/XTtz7yUJE96r
         dxyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269468; x=1796874268; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
        b=NvIhwPKMaUs5MqZH3cr+mxW8Wt5x3aWT5KEziDEYnnaTdNGJp+lYOZ1hBlQxJdy2iM
         yYXxyojBUNhVjsxr18bq877gBhRUqbGu8yvDMq5OI2xvSKogHNdaeSzuFbc5Y/wLzH7L
         3EHIuSZ7JAxbiJks0ZvaIva4k+rmUBaA1fvToAzVyP+SbsVEzOdLWyGBr+Uunp+++gkd
         8vw6LM+FN4MW1h5oRSb4NDSySnaOLpCgzKTE0rze/6pt8AB6Lp8ghnsd/BM7iRLg9n4K
         KsH6NnKKccL8WJm9TUP+E5ARQxd5H79dLH07MuIMBV4AoDBilBxsMpiLfNjTdlGoo2S8
         XW6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269468; x=1796874268;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
        b=MK7Ae/AWlo+xQXyLyMVDnlXVoGfeiFjzNv3nL5ybU2S8HLCgQVHI/c6v3IsWJdw7e8
         dASq5c13FzO7YsieMhJ8iKmQEk7Q0wYc4UUSgXu+22u1TUMDSIlYqHsbTPOv/6XlVL7C
         GBJGGDghQ7H2X51ztBsH83+iZB1vS8GsG0MRRWz0Q0xK3yGkatI/duoW1xtA5atNN2+k
         mE831gmpb+3po8fM0XZT6Ur0EniTqBNHmI4sXxEUlLMB4/wiOMNhQU+hkm5fGa/zCz9+
         18EStc7/kQFV+l92rxwqqF3xl1KIt3HuF+XiKXIfWl6YuppSAg+6sHt9L/MaNLmKydki
         DmDw==
X-Forwarded-Encrypted: i=1; AL+hErHvBuhycd3/Tu3K6nd78TAs4CTHM2xey3mQCNNqiTwK9rB0CFf84KziowJuozgAf5M5+ZuIoEti619i2g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/C6X/18B0Grta6Jg63dxd+EE4qQ613K6TuPHNUr3X7VtLnR73b
	XnmLJlk4d5ILJW07jIbQVokbNLQS7KHXMbLxlGq+AGCI94vFL7P8rrwUMk/Rz+4LepnHQLfrSE/
	dF3oUwg71bAs4GX2C5o+hMPwUQAdpOrs=
X-Gm-Gg: AZFdTZf8e0GI1bkk/QAq1Zo9JFgRaiM28kMn4kUsaZooVi+EHlt7SSm/LwMJ+vAyXpa
	F6OSQ+Sp2Q7m4DyhFvtLSWRCzX7Ih+3l/Yj6rQTFwOpnEqWqM+YVK6TIEgHmNC5azO61AOUB23U
	Fss17izB8RFQNuFSOPiS8s2UNiCPuIg+wAzbFvWJaHsCvZ5cljrg+uRP4OrWfvTl3wEhGclzr7l
	/nvRRQsqLAvGAlaxXB0yaS73O4KFpwd39nwMkB9JPrgDfTDZeAoEwqMX2Lx0R+rAHLa49l7Yfby
	ufYAXjHW4Qcq62/Gd1XawfzceWffcDLrJF7Rhm/A6a7+/DhYokCXE3k5U/E6kZUOb50CdVc2kPD
	4mixQchtoB/X+bYASgIML5MSpnglY7/8K0HHgYvTb0FtT6Oa58HkMBZ2cZLdp3J2Vmeyp2lHZCr
	SAmh7j9U+2F3VuK/5AAyN8xzUY9lH/FsmiKR4ooQW+tqw=
X-Received: by 2002:a05:6214:5094:b0:921:d0e:3980 with SMTP id
 6a1803df08f44-921d4eb0151mr14429346d6.13.1796269468439; Wed, 02 Dec 2026
 19:44:28 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal> <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal> <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca> <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
In-Reply-To: <aw-FM7FiJvl3R0El@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Thu, 3 Dec 2026 13:44:16 +1000
X-Gm-Features: Aa3M54pUYf08fQcYa_D-J-OlVrO0FtdSRPbl9GiGWA6EOIuUbu92-VG2u9Mq6z0
Message-ID: <CAPM=9tx41X+t4u1xPM6Z_EYg0DBRYXLB0Z5sZdi0LRPx1HMTCQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Simona Vetter <simona.vetter@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Dongwon Kim <dongwon.kim@intel.com>, 
	Kevin Tian <kevin.tian@intel.com>, Xu Yilun <yilun.xu@linux.intel.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>, 
	Felix Kuehling <felix.kuehling@amd.com>, Alex Deucher <alexander.deucher@amd.com>, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev, 
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org, 
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com, treding@nvidia.com, jhubbard@nvidia.com, 
	chaitanyak@nvidia.com, Leon Romanovsky <leon@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, 2 Dec 2026 at 13:54, Alistair Popple <apopple@nvidia.com> wrote:
>
> On 2026-12-02 at 12:41 +1100, Dave Airlie <airlied@gmail.com> wrote...
> > On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
> > >
> > > On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
> > >
> > > > I think this is clearly where the divide is. I'm with Christian here,
> > > > the exporter allocate the resource, then it owns the lifetime of the
> > > > resource. In order for it to have complete ownership of the lifetime
> > > > of the resource it needs the ability to remove the resource from other
> > > > users (i.e. importers). If the exporter wasn't to free some pages, it
> > > > should have all the information necessary to do so but traversing a
> > > > list of places the object has been imported and a method to forcible
> > > > unlink it from that side.
> > >
> > > If you change iommu mappings without telling the driver you will
> > > create data corruption as new mappings can fall to places the device
> > > is still doing DMA.
> > >
> > > The driver MUST be involved in any reclaim/move/revoke process and
> > > DMABUF already has APIs for that. Managing this lifetime is one of the
> > > main things it does.
> > >
> > > I don't like this notion we can trust one side more than the other, it
> > > isn't like the exporter drivers are amazing clean things either. There
> > > is a reasonable level of nannying..
> >
> > This isn't just about trust, it's about lifetime and ownership. If the
> > exporter owns the resource, the exporter should have all necessary
> > information to invalidate the resource and give it back to the system.
>
> It does - that is what the reclaim/move/revoke callbacks are for - to tell the
> importer to stop using the resource and invalidate any mappings it holds to the
> resource because it's about to give it back to the system.
>
> That necessarily has to live in the importer. Take for example PCIe P2P - there
> might not be any IOMMU involved, so the only way to tear down the mapping is to
> program some importing devices specific MMU (or stop work or whatever importer
> specific thing needs doing).
>
> > > Importers are expected to unmap. I think we have to consider any one
> > > that doesn't to be broken. You can't fix broken with more broken
> > > things like force DMA unmapping and hoping that there is an iommu,
> > > then hoping no corruption happens to crash the system.
> >
> > But we should allow the exporter to tell the imported to invalidate,
> > wait for a response and then have the exporter free it. What the
> > importer does in the invalidate is up to it, but the exporter controls
> > the resource lifetime and any things bound to it. If the importer
> > fails to invalidate the resource then that is a clear problem. But an
> > exporter can at least control all the mappings for the resource and
> > tear them down without leaking things.
>
> I think we may be conflating two things here - the importer contract and a
> method of enforcing it.

Actually I'd forgotten one more point, we are just talking about the
closing down end of the bargain.

We also don't want to trust importers at the setup phase, giving
importers the physical addresses had led to problems in the past,
hence we why make sure we remap the pages through their struct device
before giving them the dma_addr_t pages back, it means the importer
can't just go remapping the physical addresses and bypass any iommu
etc.

In the past these have been buggy importers but they have happened,
they weren't caught in review, who even is on the hook to review a
dma-buf importer in another subsystem, like I get Jason isn't going to
write a bad importer on purpose, but the number of groups that can
write a good importer on purpose is small, it's more likely we get a
bad importer by accident. The resource belongs to the exporter, bugs
stop at it and anything we can do to make importers not open-code a
phys->ANYTHING else is worth doing, because it's clearly been broken
before so we are just opening up bugs that we spend years squishing.

We don't worry about bad exporters because bad exporters will get the
bug reports for bad exports since the pages were allocated by it.

In that sense I do get the "Switzerland" idea. But I still think we
should lean into the exporter controlling what imports receive.

Like we have a flow of
Exporter - advertises a shared-buf available as dma pages or iommufd or whatever
Importer asks for the buf under one of those categories, hands the
metadata to the exporter (could be completely opaque), exporter hands
all the info to the swiss border patrol, it returns the necessary info
for the importer and it gets sent back.

I can see this working for the common cross-device ones, but I'm not
really sure what to do about transport specific things like ualink or
protected VRAM. Since who would write/control the swiss piece of the
library in those cases?

Dave.
