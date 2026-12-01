Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142161;
	b=rwSk6sqT/ixy3hmSbsaTmW5VEzFJszBVtFJZdbGoU0ruoezKVyGUwOvNsKNmPhqY5ijf
	 buBHUUFHf9LFqZeiHJMWep+Hkw/j9tBy1Y1qR+e+i5wb6zhM0TCB7PKi/PrnSm6QjFgHx
	 u9VYXfRsSEMmhvp2a8krJLMEgrDuapiKzPWA3aF1R1lXC/1nQFPUJ6wz603edMoeLt1Aw
	 UbXFBbKXGMXMZiCGltF7XcFJoAbPwoMOhBDOzyyCEGwupJrSL4A5EMN87benwAd+LFlb2
	 CrW3Thw3E693G8FhuyJbi0Phv/IJAtKYay//rhXpfLZJuE/YME6IDefZbIP8I4XokYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
	b=AFDr9Iz7q6FIkhbI95g1yhIjej3+Ir9w3BXNoTaLuWswiFve54MAxIKuucx/IEfUtrMO
	 6k41O2fqz6oAAr2fhOn/jr6dLBmukBZEIjOtlFB2TBwQNVrnZOvOcCa9BITndF+94G951
	 8Wa89JRnXbp/3FJTLnjXs66f07hdSkTdPtOocUpchzJSqU2bQlgR1UAXfazoX+bG9jk4T
	 mG5zqhj7qgdfDsVGaWbrV70Lil5D/8V2mgvx/JrW6zPdpMazwcwl/CKARaFvDjKXPihtD
	 zXijIbJxHbUk506U9R2BoJV6d+qXyuCoPDNsQGfrZeF5gO0jK6Joyq/6owk9mVlIJ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BPvyJ6Tg;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C42606A335
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 16:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C42606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BPvyJ6Tg
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55d03bfd477so133395461cf.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 08:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796142160; x=1796746960; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
        b=BPvyJ6TgS0isuxdgR8xQSSW3wZgCDA+5Khoe6am8U6M/GEfVHJpNWOBEum3t3gMdLK
         sLQJUeRfbR362UIez0eMNZ0OuPepLyQmsGRbG7MmTa8cL6qoIBk5I7T09tr4ywP376Su
         Bwn/Y+AyZh1DEmEKQtm6+Z1xIBeYEHdhs2BURNfwKmzjkynrBK8Dc0qMV2mVfrp1K2hK
         KtCt2DENipg5VdBlib30boxSswYCH7jJYwtXTbv7MZkX8Rf+nQZEtHhy2lx8nXi0xGKL
         GbvS5AUGs3if7jEv01z/IkirQQuXXrFZf1XFpWjJKdrsHAy/eldRz7gIktZE/QB168UI
         Pa2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142160; x=1796746960;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
        b=R8m38nYUy7/KdEHPtgHjIclIVAnHp5qp/JRqgfSVcgUzgR2SGqK0zuxqpJZN3GWltX
         5Jj+b3dO+x0pT+7AaT+aJWQvG68He0SUnywVXZzoI4j4qUA8KxRoStHOb8ustlRHwOsg
         wuHcoyECZB6RAK8KtPCT1rtMYRZf1xygnH7/4b2oHu+vmI94Yn7xan569Uxw/RNnCOdN
         Hxja0NBWzEF09lN1ghcaRvi9d+c9bykeTe8gxP9opWgoUDZRZeFSMaOW+KxX2ZpKdIQ0
         ISgOE+uelvvBRccudFhnFVo1IC1RJmrNoKfx+8zGfzDjxFXSAsXxIhdcz/KKk4beBM8I
         lKyw==
X-Forwarded-Encrypted: i=1; AL+hErGEh9onwPPgVtlaa2sG+Mq4LPb/kB6flkmEf16ZM1qFdIFkRR422Kyy88f3yNZzHaqafYD/JxP7cokXOQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/wioqQ7hUM8Q8FGbmS8hMKZnqcHgRed+z8Mz+F00hjzmTjZTCn
	RC+Mfz6ZEce3StV0Itsnz7U0DSMlX6neo18HjBTeaAUEGPsz8SH0fu2K6EFytrZgsfs=
X-Gm-Gg: AZFdTZdYBL3MCvJ+VwB8Ae/f8vpgEdes6Wyyfo9gaKCKnNJQDb7nT1mOLgSlvNIqHrg
	3u59R+zfmlz7wUsnWLibbnWeiP/hvNjJ2zV3AJVDZW+gGsPgSo+IJXZMkDhoKeLDZK8o9Dh/ijh
	SoW6EwzM3T8XRWlqMNxeEMElr+B/m5pSd1q05urxPV8S752/sgp7iGcmcZRhbpmB58Ayz2FlmKs
	j4jwugSt92LjBxnPPwj8GNRo0oCEMGNGC9LQexXeNzDBiOfXcTmQ77bJQtJJQEb7WAFvyfNM5vY
	C117kqYaPLMf15+ATaBFgDNZzT7+KFeRkS7dGSmCbC4+a9m0q7VwzdY70zPRzrIUSzliuADhrxL
	w81GBu9VJ8O7Ub3Ju4UJpCN8XYA0l2FbV/vtgUUT4N8CH1J0FgrVA6R1Eay0A2rOmK6vnVdzNju
	wFYmXnuFBTC3agx3H+zHuAH8HNEazJr8fP20bcQmsOSTItOUU/mNcVNwQotGzFkplM/6iVP0Rjt
	daBL4Z7Eo/LeXdLKBN+jIuGGdy8qkN/sSnOc8NdRraNLH0ePcdgAkbDvwz4Lc0nMXwgUFidmtKV
	7//IEPM/BYqvoRPpPXuVW74W6w==
X-Received: by 2002:ac8:5a46:0:b0:533:2ef6:d98a with SMTP id d75a77b69052e-55d76a518c8mr735735561cf.29.1796142159801;
        Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884c35dsm309236071cf.16.2026.12.01.08.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYQco-000000019hR-2jDf;
	Tue, 01 Dec 2026 12:22:38 -0400
Date: Tue, 1 Dec 2026 12:22:38 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Dave Airlie <airlied@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	Matthew Brost <matthew.brost@intel.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Dongwon Kim <dongwon.kim@intel.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org,
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com,
	treding@nvidia.com, jhubbard@nvidia.com, chaitanyak@nvidia.com,
	Leon Romanovsky <leon@kernel.org>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
Message-ID: <20261201162238.GJ1856591@ziepe.ca>
References: <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>

On Tue, Dec 01, 2026 at 02:24:49PM +0100, Christian König wrote:

> First of all a physical address is only what the CPU can see, but
> there are a lot of use cases where you need to access resources the
> CPU can't reach. For example hidden device memory or even system
> memory where the CPU intentionally has no address for because of
> digital rights management reasons etc... Taking a look at all the
> use cases I have seen I would say that DMA-buf actually contains
> more non CPU accessible resources than CPU accessible ones.

I think these cases are the private interconnect like "XGMI,
GDS/GWS/OA, I2C, I2S" you mentioned.

It is really clear any solution needs something for DMA API users that
must be phys_addr_t based, and something to negotiate the universe of
botique interconnects that cannot use the DMA API.

Jason
