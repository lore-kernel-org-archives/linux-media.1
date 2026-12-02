Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796175721;
	b=YslLA+qYGEDOpGE8V8HkmBUrwi905EAME3463+1vVOqMnOHx2joVdg0+fDUAsIoUydW9
	 xA0sI0OhHtptsHCV5LnECanDpz/LJm6TnDgdWaAVp9LYdJqbS63vkBHZBk3B5ySShxN2f
	 KbwJF0EtfUm0k97QDvcfCBf20nWOFRnasrHyU7o8aycXYmfkbKoH4r5eIiF2dqdfNynEg
	 Yv948Oeel+gsx/7EWsuZJqQQIbeEbbFBLutfo895L042/HPYeTJqNLwfS3/b5yEEi5Ere
	 W1f8+2cCO5UXtuWbo5ck/oUwF8yORtJLEyImnbftIKTH8JvD4d2OFIJefODT2IgKBmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
	b=HB4oqZeof5KhUxFZUizf5XdvTdGxrFNKCjxrH8WopcmX75gq1V20MPjm1n7Oqt1NkkzA
	 VVE/3uFHwQ+P2EXzP89J4KxBKGIdyg1b06VCte3Vugf1zRCb842PliOwJmdhQ0TqFzyhl
	 MOJx24tkXpob2O0JVz+NG+4PmhK6xy0Lj/u0Gv0U+Xl8cD5VTLhs/JQiolJtifxtbNUcH
	 e1ebPFVRgjeqjAmRXWKe+XOxZvsBXnkgjFb+OJ9CiPO7ywDy+6A0fmmScbkrt51J9IvDk
	 DgphypOdzNJgqBop60cuaqIeKdboFohGrTFyq5+N6gjFpa4hcFgArap/Xr36DY9P2ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTMmM2mU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C1A606A323
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 01:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C1A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTMmM2mU
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9213fddb596so95905396d6.2
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 17:42:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796175720; cv=none;
        d=google.com; s=arc-20260327;
        b=jegm2yyYiR8YqxJkh5fzSFrIF3Y45jR7mdbNU93o/CcflMKGgijeNXYFgMH/hhxFuI
         LKV3s4t7ZxR3FO3CUkA/cmq/1w94e+FlErEcbp5RpsbNK7+W2hcohfV0I438q8h1eqoj
         kcVKJA7gtidmJRZJcCyQIQZQbttGixR2kIMnhbAP4Ow6onQrLKAD0stHJ6HmHUf3BFyQ
         +xboKDUMxB/8uOV+aC5idhmXhd2hxRcgSJveEY4uX/Qa3ExN8lk82ooPavU+MeYC8Aig
         Dg6CWss05dus/stwV4F2hQwQhoRPoX9OoNoIoOdn7j7AvbrUKaORNunnDQJoR8Ay4Wk5
         Epqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
        fh=0ejRPesr0sLz9MJf3gNHNCh9nvgmumizGi3SUkuBVTs=;
        b=fAM6tA1pr/mtKCtWNEpav7lxXkzuarSAIyLXdQ2Q09wXmJ1DF0CihwGVlU7nx/YOhB
         VGy1fspS4FDHkb6xeMckg2F2m0G0KwEMaV8KcGf/GHecYyJ/vTfYuy/6avyojoulfYk1
         CRYt+3DTz6DlPH7XK5ixtI9TOlkQ9iOSjr/BAFzgxsMO/mT5E+z4sSI59vEJtKZzU6dl
         a8V0LxJayU8h5bHUm3vWcbBb3sOUMQ7bzeY4Q5mhLTA8vGqsWQ/q13zmj5Yf+2Wlq4uF
         xR1Oeiak3vyg0Bl374Gqc+CRgB/vABmO8lD7v8GLyCUEN9ekfUixVO4MnuAYQo96FQD4
         QVoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175720; x=1796780520; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
        b=mTMmM2mUnTy0cI4tvqXnPVIKpWlcRGVBqEwNfarEV12OpA79T+q6y2o+YAxQ3JmLw0
         os2TXva6zvWjdoKKzPjurDukNO/ISOQ4/vB5QNpwDCHvpMS/uN7iryr96C99K8nyS6jR
         yqbVjiq3aU9ndFDdSFZVWr3idcMK5lUi4VPQ3fg+pNa44cw/twIA0UvUSxR+JQhpAUeu
         Q/RNiWbWp3ErWv3wz26HKrV9GadIOwSMav7OV4LtnuJWV3gf5kVR6bfBAvxQFQrTuLc1
         mM7hTToc8rnTQRyhmnIVrlTqcFl9PCRDnRvmXA4uq1nAZVQ8/w4LDUuMJe/ASS1DxHAV
         e8+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175720; x=1796780520;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
        b=RXe5UnaokQpEqOphOYp55LZpbG22UjuyJ+4e+YZe1d2hBiE6JTfvtG1jKor6W0buK0
         NuOQkS2ZXi7EPxTZ2dZEGSx7GZcfhq5II6Cuk8QdgMiM/5wbq5b9/GMGPpE/ueJeHi+F
         qJZHDlKod9Dt+Vwf90AJZheFZZzGwTZTK27COCqlf36sZqItWczcArX55A2F03a3IKet
         jL/b9fDzTw80dbE7DUdebBd+UyEEQs0fnCYgvQl/4Gd5tsdHmjmbSWeN3BIhnuYIllK/
         mPq6L7TBjT4NalHKpEhns4kpGvZK89XB3WObWfpYfgdHL03+AwZ2fbpnSQNk7vUFE5+z
         GUgA==
X-Forwarded-Encrypted: i=1; AL+hErG8/x8Y31t002LUYcFOSwJ/8OS+9qjLNCTGxaOPRwQGSqTdAx/CnFprzPZVcXLQym5iTh378PGZ4M3fng==@vger.kernel.org
X-Gm-Message-State: APuU4Z/vSz6Q8Vlv6EfXwuwLuOHQFPGFiAOtkmwnNQqyFdLqXENiBOId
	6NgVmy1zsrWaavZy5TPWT7ngPTqzKRwC6qXLMl6ybymOaEKCzwVFARXMRnG6t7eNfU2skPKNh4W
	AuN/xqoytuiBBgk0rIqi7FnoHr62bX+8=
X-Gm-Gg: AZFdTZcb7VeQOYteY6LqOSLaC2wtxKyoHNjGPA9xAxUqhlzOkF4jKNr1uP1iMRo5BPA
	0NSuS2kR+uqkq1AuPkMdIPHBOWk9NdAok6hOM0ZfaHBmmEmPhKB4FvRYhgftk0Iw85s3B/1iN6l
	NGiJX0CfiLuEZgD95ahUwXPGcSBqPzdOSLkwFscWx0JS/bCmPJT9onPfrAeGpdfPTIjzEamyTiX
	WyZizxI9ilIqmHxnUvCX2eY7/e805PnPsOMJcGIPCytnibQkVMfdu3v36lwy5cbV4l2Lc4CQsIy
	NKXhl0t6bxlIbJNCIHvxV9IO6R3QITdiLceq4QRCgDHwBNnnfgKvn7hXvKJ4vBugCnD6ftRqkvq
	/z3BfbKjbE3PbGogA/i1i7g7qh/5G6WrmjXAQzure4xLBQC/6zOB8BU78M65beoiz9iYj5iXjY5
	n4SWK+KVYvFPPe9cwJJtEFIw==
X-Received: by 2002:ad4:5949:0:b0:920:a7c3:669e with SMTP id
 6a1803df08f44-92134af7bdemr721104176d6.37.1796175719727; Tue, 01 Dec 2026
 17:41:59 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal> <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal> <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com> <20261202013043.GC351887@ziepe.ca>
In-Reply-To: <20261202013043.GC351887@ziepe.ca>
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 2 Dec 2026 11:41:46 +1000
X-Gm-Features: Aa3M54odhkQNsBt0EDBRQFJ7hlBehml-tWvzhsMJ1epnsVBq1GlpzSa54ARCfe8
Message-ID: <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Alistair Popple <apopple@nvidia.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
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

On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
>
> On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
>
> > I think this is clearly where the divide is. I'm with Christian here,
> > the exporter allocate the resource, then it owns the lifetime of the
> > resource. In order for it to have complete ownership of the lifetime
> > of the resource it needs the ability to remove the resource from other
> > users (i.e. importers). If the exporter wasn't to free some pages, it
> > should have all the information necessary to do so but traversing a
> > list of places the object has been imported and a method to forcible
> > unlink it from that side.
>
> If you change iommu mappings without telling the driver you will
> create data corruption as new mappings can fall to places the device
> is still doing DMA.
>
> The driver MUST be involved in any reclaim/move/revoke process and
> DMABUF already has APIs for that. Managing this lifetime is one of the
> main things it does.
>
> I don't like this notion we can trust one side more than the other, it
> isn't like the exporter drivers are amazing clean things either. There
> is a reasonable level of nannying..

This isn't just about trust, it's about lifetime and ownership. If the
exporter owns the resource, the exporter should have all necessary
information to invalidate the resource and give it back to the system.

> Importers are expected to unmap. I think we have to consider any one
> that doesn't to be broken. You can't fix broken with more broken
> things like force DMA unmapping and hoping that there is an iommu,
> then hoping no corruption happens to crash the system.

But we should allow the exporter to tell the imported to invalidate,
wait for a response and then have the exporter free it. What the
importer does in the invalidate is up to it, but the exporter controls
the resource lifetime and any things bound to it. If the importer
fails to invalidate the resource then that is a clear problem. But an
exporter can at least control all the mappings for the resource and
tear them down without leaking things.

>
> I just saw someone in drivers/media do the most insane thing with the
> new DMA API, unbelievable. No matter what we build someone will find a
> creative way to abuse it.
>
> We need to have a 3rd party "Switzerland" if you want to keep this
> direction that limits the exposure of either side to the details.

If I had rust for this I'd be happier, but we don't get a switzerland,
but we should at least be speaking in terms of ownership and lifetime
of resources and what can reasonable be defended against.

>
> > I think I'm still with Christian though. I think you need to export a
> > "dma-buf" with a list of supported both platform and device specific
> > types that it can be imported into.
>
> This was the entire idea behind the mapping type series, it came out
> of Intel asking for support for ualink.
>
> > for dma-buf the import meta-data is the struct device, the output
> > meta-data is a mapped sg for  that device.
> > for PCI P2P, import meta-data might be just the PCI address of the
> > importer, snooping, atomic access?, maybe we validate it can be
> > reached, but then we return PCI BAR + offset/length lists.
>
> No, the output is always a dma_addr_t, the dma api natively supports
> P2P. You have to decorate it in a special flow to make it work.
>
> Also nothing uses PCI BAR + offset/length. If you want to make that
> you can in your own "Switzerland" <shrug> but it is an unnatural
> interface in practice.

Okay maybe on that one we can give in, I do think path + offset/length
lists might make sense for things like NVLINK/UALINK though were there
is more arbitrary path to the resource than just what is CPU visible,
but maybe dma_addr_t can encapsulate that, but for some things it
might still make sense. A lot of this ends up being just "path cookie"
+ offset/length pairs of arbitary address that make sense for that
path.

> Even the P2P permitted placement selection shouldn't be open coded in
> drivers, this is a bit tricky to do well and none of the DRM drivers
> get there.

Because nobody has written the code to do it?

>
> > for iommufd, import meta-data is the iommu_domain, the exporter maps,
> > and hands back the correct table of addresses
>
> FWIW it is a huge pita to make things work like this inside iommufd
> and if it gets messed up then iommufd will explode in a bad way.
> It is so much easier to feed through phys_addr_t since we already have
> this infrastructure.

It's easier, but you don't respect lifetimes then.

> But if that end up being the only thing that we disagree on then fine,
> but no giving it directly to any DRM drivers.

Most likely DRM drivers or any exporter will just want to add it to
the mapping list and call a generic iommu interface to do the work.
The big thing being they can control undoing it later.

Dave.
