Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389211;
	b=BQL1d/ENX0y/+ehQWYW2Z3UZ4D8o1CDSal93UaNWVRIZBAMAFbIaz6uQ04MLbIxH/Num
	 s1sdZpzGYhN4Q4SsYh+hslAMLVrQe8E62v7f0GU1/DYGhN3/Le0uobYs/GbCDbcy0B6XG
	 rJ6/KImFvj3ACdr7XYjCPF1LS0Ygrpgnlj+2BkWqcnW5M4L1FZEbHtAmr3zi7xiEQh7hR
	 k3ocb4jPrmRrziQDexnPIp9Gdq1ur26TEHVDcTiGpyTsSOIWEW2+xcFZcZeh1nppouL6c
	 Y9yLMmssH6/OEeo2vWtfxTBCXhMFWbFHStEhoxdqLCAPMqjlZjmQxhj/haj2/bOuYsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
	b=hcgDzZZL54tlNdaRxu4OVzw+rwLSz3KTR9zkoawL6X8eu/w7/KRZ9Hzd9MWYN0QF/2qg
	 xIkbTqYsikaeCwRvNwxu1l7RkmZDd9Sbk0WrcMK5VSP+RkoxzM5T4uvSbyytLhtCjJbPu
	 K7Lh/SFQoEyGCgz43g0RknIEzsD5tGCtoJvsTVB/aESC/wNtTcjSx9DAPiCrsY/D5RyQB
	 g0nXrumHZKHtemD9RmGyAeYdy/rvtxfQxof48XUBl0W830bun8rctj4WXc5UEXdvHwRI2
	 uYJ9L0We9g7TlSuK++OQ73uyalsNhjCtR83JNXPr8IfOJVK2c4QDSV/Q0guDaerlDuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=DpVwrkaD;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4091B606A32C
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 13:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4091B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=DpVwrkaD
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so943100c88.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 05:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796389210; x=1796994010; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
        b=DpVwrkaD1xrolk+S4OTQTOJSjpiLCpM5go/SEyzpYG+RKPWGEaZOa5EUtKHEkhfQTD
         z7XMju1sV6ibjdaX4uhJhJq1OUJek9RN7g52h0BPjy3MvoiwiTdhZrfFV3i4XDArAX7T
         6MYfRLaaucuBpHwVsVOEnkotO5OKb4kEgvh3musAey/vh5GeEq1hDRZy1zMG4imRozPi
         A7bfmTXAFTS0xtnEcZBwHwNdbHamef9dqncv6yCkB9UGRMV6W/y0zTZj3uXOzxR3nBUy
         8wn0z49oEJm9+/4i79i/4GChj3szTAGKSd6AnW4N/O4jM7Xh479vzMQHMm7IhKqba8kJ
         AMKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389210; x=1796994010;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
        b=vGCGgx0GcXlQ2HTeVwZ8Ev5+OE4RcoPld9bNgIv2XJgPdnKY8Q8t2rE+1alF1Kbzlr
         Xc44btU7TmUCszvqBE01pSosZ9N6mUU01CbsbDzVXfK41o+YVa9T6Tpjuj5H4umfpQeY
         +PEdRluCi2jHJtGTrxQNsGByRHjHsFakdQ/qpOH4fPIq1zeG2K8abpqChnKC/ZUI4+OH
         CupCMa/ww58TfcW06MVQYzuyt3t77bEqDSbhn0V31p1si8R8tevPSHT64jgmPvn46AeI
         BwoMdZ53nOXBky6+YFo2lGeyI2+EUcCgSUIt95eFaGVgUdRIA0Eh6WbWRPx930KEvzxx
         b9HQ==
X-Forwarded-Encrypted: i=1; AL+hErEdzLQmsoYBK2LXvI6kQY7rLuSIAH0tTkjY1vOn09Un44YuhF6xfaTBQrk97HjzB5k1znrEQfL4Bmz/Aw==@vger.kernel.org
X-Gm-Message-State: APuU4Z86cP4ofUILwwDfRCs/QGkhAnHZL/XQuGx4lqiuUuVvcHaOnqvS
	UWNXqGOYWWsK5vfaY3rtfpGJC71vT/JdbbXq5A4XuRhBZd6J/+mdD9ziGXMQacg87fM=
X-Gm-Gg: AZFdTZcJ/ywKMDMae8XJ2LYxUrr5PNbw1a26pNE+4NvAFE9Y1RN+op9dBcl6vX2Qjn3
	UVml+8ojaspqUhAT8zekxXdSJ3EYOFFueJVyYc2PNTEuAflLNLtwuj9ngl1oE4DHWU6j/jI9QJl
	OSkkudvSOLPufQ4PBV6Qu3VC7Pc7kN/L8CY0ZwgX5669SDJBJnnKxbFKOe6N3Hb6G8BvFhd+9pC
	hApguOEWuPRHfPi3f8wuBpAIeH+VgZv+IC6DDZ/iE+U7kaq4zWYawAwZvDGofePmNVeQWbRoc8M
	bLv1sZHZv3sbkK7zNeVPWcAyHV8JLSvpgBnLmbmttBESzwMsS6hFPvn5HG/UfCuDVwhq6Qv0GHa
	TtyVH8RaZGA8Ao2A47kI76Oizi8uSztHKGCTH/LwTpp2m6cVlZwrQ8EX9lxoe1L0hraDqJlZv5T
	iqKWUzEOIpTSf7FE7v2pamR7HfohAU4xkFPaBjHpd8p3x2aM5qDJfINPZqoTkmNcv8pBvMQeoQp
	xd5AsGeIeIIjHdMEO2PO0zCGsjNv3c2Pp+jN7rBC2tb92z3TspqN4AU8Wc0yQHlTEf/jmpfdMjE
	nHc=
X-Received: by 2002:a05:7023:e4b:10b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5d705e2d9mr1965389c88.5.1796389209725;
        Fri, 04 Dec 2026 05:00:09 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm9263297eec.14.2026.12.04.05.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:00:09 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZStU-00000009FGT-0Sit;
	Fri, 04 Dec 2026 09:00:08 -0400
Date: Fri, 4 Dec 2026 09:00:08 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alistair Popple <apopple@nvidia.com>
Cc: Dave Airlie <airlied@gmail.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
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
Message-ID: <20261204130008.GH1074888@ziepe.ca>
References: <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <CAPM=9tx41X+t4u1xPM6Z_EYg0DBRYXLB0Z5sZdi0LRPx1HMTCQ@mail.gmail.com>
 <axEBLdsRSxIauygL@nvdebian.thelocal>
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
In-Reply-To: <axEBLdsRSxIauygL@nvdebian.thelocal>

On Thu, Dec 03, 2026 at 05:33:54PM +1100, Alistair Popple wrote:
> > I can see this working for the common cross-device ones, but I'm not
> > really sure what to do about transport specific things like ualink or
> > protected VRAM. Since who would write/control the swiss piece of the
> > library in those cases?
> 
> That might come back to what Christian was suggesting earlier - separate those
> cases out and for them dma-buf for ualink/nvlink/XGMI is really just a way to
> hand some opaque data back to the importer.

They probably have to provide their own swiss library for their own
protocols.

A library for phys_addr_t, a library for ualink, etc.

They have different opaque types and there is clarity when they are
being used.

Jason
