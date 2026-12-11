Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005271;
	b=WCwKH5kUvsFNOwWdQKl7jp7VT9pRRmmJRdU+n9KSGlNzGsCY/ubGUqDhQJG8354aGSsH
	 7sIL3Uwl14XRkj3ZuQF8nVjlHEe/y8dgqDsjMEsK/3PnRuqo4IYPA/KJmDo7cLwVf62Cs
	 nggzVsg084ExU1NcwR5dv8Xs6/N2BnduchkBQRhSOHtbhapEnPSUusjA83rpYorfPzIoW
	 ncWn9COrmLM4vXDs8OBuIPFY6CghI94uCvOyQwYfV/6yGt/tQOYLwB/BDgfwkspLhOB/F
	 cAFQF/3YZennk3o/ewvlU2wo5OIKmRUqcLnzs2+tMJ/zMIpXJmtrJdh7DF8ZWi4+MSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0VIvy4XocoFufGkC77z7FzvvIG14yPd5qG7D8rP2K0U=;
	b=rEi6A6iiRnaIar5749kaE4TsayRelUdP7wtbIKbHvW4HZZP6UuxPrdaa0LHsLmr7aeAu
	 MfmoU00bwmPkPkpNm9nhRJnw5x0CWOZPCBEb+BrFo3IQ3OWJID15sELoKs8bUn+CGPFzQ
	 ckVjmzrB3WwA7xyRJtKyAYf0IbUiUNATu5PbtLG0bp47GTFX+nxUcwSry5i8KHamsbJeK
	 U2TZxxHvFsx2Y2gptuuDCoga18pAOoHfVR3V3PI67+jBcyff8W07YOzRW1DCJVpChLDuO
	 WD3LTRx5b6oWHyg4T8mnSeh/tKBTFlu04I9EfDA6xh0EeLwnyAOec3qqSO5jFNNQ/EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nkkZKXTd;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0BD5606A68A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 16:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0BD5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nkkZKXTd
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5366ae57896so9473821cf.3
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 08:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797005270; x=1797610070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0VIvy4XocoFufGkC77z7FzvvIG14yPd5qG7D8rP2K0U=;
        b=nkkZKXTdXnP4ge7ApvYINNzQPksI09UaUM7QFiS6Zgu3IZ3xbOjHiXzeR6uyzaLqss
         OBtMmXhJuXLNJkrklfqk1c4zCs26Yf2m/e5c3tFSFuRSfBSGCDhFBjFFMC+eV5DSqslU
         /QPKpajF5x7shM7cV/P7FiL3SfdjuDY8xXqxGAQIxCREeUCk0BolupMVX/KA7oHmTuYu
         GGC8/HJGNDRVMY6GbzD2YipNMhXW4CFZxaLdwphkQrfvTGcVvFL6X/sjQ8MoIdpvdOhs
         Q/5abA2wddMDyum40t1wNkrbgvI1r65SGWGrhvyf7GN79S2dqr41Sr8MlYl72yUO2PlO
         1iBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005270; x=1797610070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0VIvy4XocoFufGkC77z7FzvvIG14yPd5qG7D8rP2K0U=;
        b=zD8jjyKdOZQLR9EpUI8rVNTzbHNpUFL/XGN2KfjNusnV1otY/6t2WiHG+laH0aEQIm
         5oHZug4EbS6j+hT49dF2HHpZu2cYZrCkN74y4LEb9wj5n6Jbt/vicTgHd84VbB/ONvx4
         N6UTLADMZcaf46PELodJwzleI2rA42l/W7N+/pbhgCgaV1CD6nQTLhwe3XV79PPPMqHV
         MokOz5HxgshIWJCYdHgKhnKvf+yi6c2sPhZ5O1eA6NFbkSYp6UDworyN2WqB9OZOAomF
         udoSQ/6opVdC0Et3sxvmN01Mhl9NR0urlMWN21isbe+dX4Ivn1tIRIuk+1a5Ep2pdh18
         8EXQ==
X-Forwarded-Encrypted: i=1; AL+hErF8PTOxUmQf1j3VqIa4Vfnzlo7AFPPa4ZnRBHQhKdTQAOW8W5fAVoDvXRaXhbM2jT5Bvx6wpPtQ5gaq5Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9LQbJYdVuqZ6aNtZuTEjyc3v8uHGMP/Kv3pCfhB2lMQ25L3jMV
	EmyAuEHCzft/vk+wiIK8yLgetBlsTW9P5LdtoRyxAdCu3poRJekB3X5jR8M41C7oYMk=
X-Gm-Gg: AZFdTZdjLowK/t7jjui025ZaOEWBb7P8VyVLcFBSdVQmqvYTjzw6uFNqrD5IKJ+xUWj
	ibbV9tKOkdoUGMXPWfcIwBMDk2Ee/lClUXWuVOG3AgODqI2KwMxoWZzcQbK/ss5mHcJAkXn3Ub3
	WTTKF0RiHNl7dG2Vzp0x0NcS2ccOpapr3cKcoWFdYGgiW3Adop2TX5NUoTN7UkyU46XDq4dR9Xv
	TVPjv89QIAKpimNJoqs9WWP0KlGwbmME1chobuH67PJzL3o6YsGknt6XNAvd5rPeO9BzD4SI7b1
	Vz+oWGKnUpKcmMLAVMmABb3u9XzGxZODp24vfHtayUPkFr0rgz3GGGbhlgdNgSFXF3P7mMXqAG4
	jeMaPxmjSBZj8IKWsGuYTx5rYWIbRbkicgbKrO7UajH4SQMzFLNjgN/cAEkF9RHHKB5bSe0XxQu
	zdXQAtaJZP+aViYj6tLRn7BoiTZWYRucYSRGTOS9cua8CEjTIIkGwnLgKdfNZ26gxALDnN/mTTC
	jZynyQRBu3mDKgvSlA35C/1s68ZOWK0WY5+utxFPFn+oNnaVKpVemx7EiBbVdXWk9pfscgklJU6
	pY1mO669QyScB6gC/LtHqGJL4gwmMkGim/oJ+TJyf5ki5BDsyexmSD32G1T0v75Ptc/0YPYXWPi
	hmTxq0T31Bcou3FqxuxH4DdqJlLDFnZ0=
X-Received: by 2002:a05:622a:1391:b0:55d:80af:ecbe with SMTP id d75a77b69052e-55e990ffcc8mr55099771cf.67.1797005269955;
        Fri, 11 Dec 2026 08:07:49 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f144c4sm24299506d6.40.2026.12.11.08.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:07:49 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc39w-0000000D48z-2sSb;
	Fri, 11 Dec 2026 12:07:48 -0400
Date: Fri, 11 Dec 2026 12:07:48 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Detlev Casanova <detlev.casanova@collabora.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Sven =?utf-8?Q?P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	kernel@collabora.com, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 3/6] media: rkvdec: Use the DMA API to map SRAM RCB
 buffers
Message-ID: <20261211160748.GF2497031@ziepe.ca>
References: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
 <20261211-rkvdec-multicore-v3-3-4046795546a1@collabora.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-rkvdec-multicore-v3-3-4046795546a1@collabora.com>

On Fri, Dec 11, 2026 at 09:26:08AM -0500, Detlev Casanova wrote:
> When an IOMMU is present, the SRAM RCB buffers are mapped with
> iommu_map() directly in the device's default DMA domain, using the CPU
> virtual address returned by the gen_pool as IOVA. That IOVA is not
> reserved in the DMA API IOVA allocator managing the domain, so it can
> clash with other DMA mappings of the device.
> 
> Use dma_map_resource()/dma_unmap_resource() instead, so that the IOVA
> is properly allocated when an IOMMU is used, and the correct bus address
> is used for the device when it is not.

dma_map_resource picks specific IOPTE attributes assuming it is a kind
of MMIO, this driver is OK with it?

Certainly map_resource is a better choice that iommu_map..

Thanks,
Jason
