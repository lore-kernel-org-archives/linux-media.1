Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882478;
	b=io1k6rlIzdeVLNlARbWuctAFzgsgbt8UzgLeCndrgT7udyEXcYzhlWfnrO/O1zyU79hb
	 X4eU9s6OiylV2DxbDseBQmx7VQzzUlSABH4phKwGvLaJ9hgDV51Si3b/sWIjeWuBfknbB
	 +7nPWWPUDE7mWFYzpZl9ara8d3nyyxzELo4bWWQdioSpMRiVVoSUlrngvaKJ7dA+rfQMw
	 qrrXig6qZ5j6eCPnX5GgIqZt3QV7Kf6qBYbFEf01CMSF76ERsLwk0llCEjVBv0gYkAFWU
	 n5mn/kR5tLUieWowTQ/LMv+TfVwM2GitysWoBEq3Isw4NJVex30KheatI2QbPzeimSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
	b=4k0Uk/4OIh6dXPUTQ0beoGh4H8EF3iMZYq/Yt7Y+H+iQNJLQLGQvursvgFIEz5mK10kC
	 KVyB/8Ea+ZBAyvyKgQlEmaCJuwWLzBjbY8pqY/lrPl/2OPYOX1B051lSdK6SIG8NEnqIE
	 JhGpLjoP/b8UFkQyza0xUZZOXvxaMnDyrbvUuD+H1xewwi7HP539J7dRy2jW63Ka/68tn
	 uMRNXuqNdBYhWlYfOCp6UNcoibubIlATwyzDphM4GI0OQe3DGkIugpEmJ/GW1ITo/nBUe
	 TVhxXFAO9Icl+2gBNZFhqQEDhuPROdubrLiQqeBMXbUwNdjFDn3PYqS9+ZF5BlDcYGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=JmpjrVsQ;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74412606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 19:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74412606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=JmpjrVsQ
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94f7bb4890dso594868985a.1
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 11:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797882476; x=1798487276; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=JmpjrVsQxNAwuct7VKIG+88bB7rpaELqyS5/kNqfiTh/WzrwPdcETxCaGC5qPIQndm
         YD9knBe0qLokROPL/+WnbiQ2qoibSf1iuJqMof/AHBJMmNCg/oGKY9RcacOKxbHyTlbc
         6GF9R0e37mG1wt9Umd+faZsPFl2WvoPV5ugn1dIL7TyoG09w16c8Q3xtY1hGeW17iszw
         +0NGqH3ZnUsJCIYNeAUrLVr7OgjUFYYcc+o1F68x7p9edfXVp0cHqxK0TzXn43ekpnXq
         vX7cxigL+mk5H6E1bhyOQnmqRpGpsALz31a682wmSnXNRiulHvIpX73+tV9dwNJrnoZr
         Bknw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882476; x=1798487276;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=g9geS40zvDjWV4pZ3cREf8ZsfnM/yIc0y00yl419XDEkaUZJQVMQhjLLpDX0ovEu3l
         WpyZybq7X8AX1iZuMHssS4B0i1ReJ7040KdRHsyb7UaQMJvFEUeDeS45jb2vrClp8iC0
         h2Gtx/pTggfwPNuIKb7m7spTNhxw9sZSJQUxJwByk/MoCzYBxnVbFwWZxdhI5Mt4cH+W
         QfcveeO5RGHKoHTnaGQzph4OTbKm8Fxt0zR3RTl2Q7Kov9Td8t7slCuKXr5hzEu2dZOv
         uJy8jhps0FgOIBQd9UYn9+Logp8yvIMhD4KhoTnKW9lxlc4mS8JpKKZirzUTlMED5UmE
         PJVg==
X-Forwarded-Encrypted: i=1; AL+hErEVkeUxZ42ipnkwLj441xhwt9jLQd1AXBW3L/5uOihQE4PvcdYkqWK4cVZodmFhs8zbueGho5MnMHK87A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ87al1XI7Tzkua0xsUZ8tV6d2hfDsg3vnQokfHIr5hCNxlF20
	c4IaQbfMfFhMXImRM1yKv/RRI7KyDMWA1PNHgZsW5rS5ht+wZIHSqtUoirxD5B3Zj28=
X-Gm-Gg: AZFdTZeKG7gPUT6k2LG9WCxAmsinWqQIuPJRUWhixt+zMiIfxiNQpR2LO7IHTvba0tB
	YS+3WW02/302TB1UB41bKdwRIzuVNWl5m93aj2eYaH2wm79WVIA1HJ4odGhEEIFH5uLVGWxtSCu
	3l2sK3Ta3PhOhmhWw543LWJF83KsTzJo1a2zlWeSYD5A/lRAfhgrtjsimiAVNbmqP/zg83BohfZ
	V+zrGj/dxo9K0HGKskWvMvos+xlSDvdQ5K8SuDWtFkp756kSH0hHSLYXvUyaEevDmkW92AJc6if
	DLZIeACqL6hEGozcTraMgNwCSpiIdiLi0np6YlnStdPq80ZmDGb0/ct6CUM/r/JN4cnbE9kOnD1
	k5/Zs9+yozqDkgQYwIdV85qZce1ejSgi/Gqvd8DMcqMz+hIEFSIv3ROQ/+/OcDGgoMvkoppVwU+
	HMRxS55lHfMqGK28kgK3YM6xlXRYEln/mtQR8xLBkcdZrIXBeSxV8Mdg+ckZqGfssJUgOytLInq
	np9UoW1/pCjhuAtu/0J3u+cv3K6DZCQQ+pkeGfIIE3ZKIjDG9pgeiJG0vicudLdpzSrt7qdn3r3
	1M1btICvYbIkUTwKrhMI+983jJ9KDaKadI3dBX3pxI4pmiNn0+w7zUJeFTMfEVtV1HOdqPM0gSH
	hng6EYvRY1KaTXT8BUJKOJOVxLsd/BTk=
X-Received: by 2002:a05:620a:44cc:b0:955:7112:6f8 with SMTP id af79cd13be357-95571121151mr329571385a.71.1797882476362;
        Mon, 21 Dec 2026 11:47:56 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm626413585a.13.2026.12.21.11.47.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:47:55 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjMR-00000001OJT-1BBs;
	Mon, 21 Dec 2026 15:47:55 -0400
Date: Mon, 21 Dec 2026 15:47:55 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator
 for host-shared memory
Message-ID: <20261221194755.GF134039@ziepe.ca>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
 <yq5av74rj4gm.fsf@kernel.org>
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
In-Reply-To: <yq5av74rj4gm.fsf@kernel.org>

On Thu, Dec 17, 2026 at 09:15:45PM +0530, Aneesh Kumar K.V wrote:
> "David Hildenbrand (Arm)" <david@kernel.org> writes:
> 
> > On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
> >> 
> 
>  [ ... 300 lines skipped ... ] 
> 
> >>  mm/Makefile                                   |   1 +
> >>  mm/cc_shared.c                                | 245 ++++++++++++++++++
> >
> > Looking at the diff ... this feels misplaced in core-mm.
> >
> > As discussed off-list, it's just a coco-specific wrapper around the basic page
> > allocator interface.
> >
> > Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
> > not doable, something new in virt/coco ?
> >
> > Long story short: I don't think core-mm should be involved in this :)
> 
> How about moving the allocator code to drivers/virt/coco/page_alloc.c?

It seems weird to put an allocator that alot of built in code will use in a
drivers/ directory..

So I'd go to virt/lib/ probably

Jason
