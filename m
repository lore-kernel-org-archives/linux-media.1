Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650219;
	b=1E7+jV0Du8OCEAFMVRba2KX5ZJE+3/o018Jqy0KldOu0F4tBBIrJy5Co4bvtQvou5dfX
	 HNyTtiZZFQsoafJo7kXkw7ma9eO2Sm8WwIyMQN66C1CMQcJbzHD/0jG1ksWpR5QnDPF8B
	 RnzYcjUqPe4WB20vs4Olm95cq6AHeBhGzVTYiUSVxVw/gn/z+bZYycUyASOPV8MlgnLtr
	 LQyqEy1Hu9Zha5sYXF7z4WjtsoaOZ4poTWGGRBVV6Cx68IWJJpGchxElMl8LdFdUn7aZl
	 C1la+oE2lylXfbOyUZfEL9CqO/PiLFTPanBrdsLvl7u5+m1iupngrc4ejn1z4tlDbsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
	b=PUfb4WRDxTq/Z3fyKiK03CWjGNo3qzpXp9zpBbU5D8VWSQ63R3ATeUhc4iS7My7PAH6W
	 Vj5cxpibXp8dOsvBXsWS9kjLeQOcGjKmNpjiPzdBLhL4TL9yat7iOsZn+5Yye3p9Vlqqh
	 C/eDColmjQ2cRpkvbY4r6/ByUkWbROEuIP3p5GZgxwpcMZ6Gpdi76P0VmE+j4g0V9eaRn
	 uLoENieHU4/nyFSzRX/KaSGrHrgAW6KvwV8O7u5X6g4rS3hHFl7HShDrg7N7C6t0dE4V8
	 PmEvyUPfZdOVKSEPH/AmzZKOaYeYC1vsi+EWsDxVI+59HXu0MTdYRSpv6dhajqZSnQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OSIa2jFE;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82394606A324
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 13:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82394606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OSIa2jFE
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92123971d1bso31603546d6.1
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 05:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650217; x=1797255017; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
        b=OSIa2jFEvUXZJlmoHqF4+StTB4rRDuf+JO/W2PSBWQ3H0F81laewmAupQqdp6iT7Ju
         jVehnkEXPxMVHBB0Gg6qYdusKyQcN8rg++gjyXSkoqlge9oghgNOSYAvB+nkcvs3Wzqz
         5fv6z8pATedk/sgKnVQtjyotCY8GRRlK9Jj+eyAPbUDPY8eMtibbzkN7m2eiMZjYF6WT
         1F2OfhvM7UlmVjONjQCdYMw3fml0Ba4CgKT7cB33vbJujmlZL+WG9G763s9XySWRAFlW
         GxxLTKappWF3CckS04petZ8jbb/bJgkeKYn4plZJQqMySKZTdDZ5fgwpX7+HEfmCFMY/
         IWtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650217; x=1797255017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
        b=tNa62ntI5KhklHHG/Sf4RVWEO7/j1LK8Pwb9B28/FPMWs46G24Q9luXHjCoEX/n0xS
         HRXkt1ZlD06YW//1NUhn8ikbjFomd2GPFuUda4H9//1obm+IFQYrbC0YiptCGvRohiZP
         Selex3bjQaQu6YUNIlsZ6BaUEooUlMBYSb5uZFEfMASCtS7gZkEL7gnf853eoDcNfTyk
         ixOjuJzivU/7d7jcqnwqMNZwsTkq0tx+YBLzC/PMhvI1C4YYlmDCEjCYkKF1fXQ4q2R4
         TDgfG23x04DW8xjwaJJLTsGpBYnP1mEp8ySYMM9XGUBDS1qsrLcMaGgT00s/e/co0tM4
         ScTQ==
X-Forwarded-Encrypted: i=1; AL+hErEU6uWT36ZHJ9FIN9WSSh3fthK+aYEwMyc74+EkHgdzzVybn7qbC0hTRCvmMMS6f2ts2v5kZsSggMsHHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9NyKKQ7Rpe5yPUBTW1znASC+JVVNep/dFXloEyWWN+WFGqw0r
	cJeWV1sBoZK121LriAr0PM3BmLmeBM6GJhI3xxCCFqWU1idAL6KciPENYfSj14rJAg8=
X-Gm-Gg: AZFdTZco48ZRGiWhTOZ1METVSPKcOK2I4kRtE0ffBPhhC48/06QFiZeJfqspqcx/uZP
	R2HnatUsA9Q1rCgX+52A+JlSWWmAC6uZzVQBGQp6FyyTVrFr4uJW/vyELXFsw6uQxcaY2IA7IZr
	uUWWhdiNJm0EeMS4KXmNM09a1Z8+2/LVfwG8FMEBmLSubKhPMWjpujnyhqe5L0EFp3pOsFDhIbs
	niwQORnFuy511zk0dfbuqdzhbDdEPhPQHTXm26MIXfyQYQBG06tj25hDo69D5ODh85ZB6qwkPJC
	yyU5AHRvmdeA3l9lykd0RaX98Kr0MkYEgKCqpeiFrhYhzy86XetLwtGFZUAVDjH+bR7WlOAId9e
	6fFgmrh5FBx5pPmc2APdCBmjMo5475AvaV01a1ljDnL4PvY0BrnDHCrpCRO7OetTjQ7yFm0VVMZ
	luA0A/oCRaL2dL4LaHEnWFr43d10cNMOEXXgj+icHRXEu0dlPhb3T3kLV50vy/nJMh3V2CDK7XZ
	utulKUOJW/kAwGbtBmE8QPL2HUrzsij6XFrbccVwN0PzLqtiQLnPgZbEuZh6Kg8/5X6xIT3/rGr
	k4Z7ChxRthJcjH9MA6Qgaep1Fkarv1XMPNsL6iljLYwiQROUjPNT7ukdcDF4doji0E6EiLKv4bi
	gm8BsTvdL
X-Received: by 2002:a05:6214:2507:b0:921:2e36:b781 with SMTP id 6a1803df08f44-921e244fc90mr159079856d6.16.1796650217258;
        Mon, 07 Dec 2026 05:30:17 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b8282sm90185036d6.45.2026.12.07.05.30.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:30:16 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYnH-0000000HYyF-3VCd;
	Mon, 07 Dec 2026 09:30:15 -0400
Date: Mon, 7 Dec 2026 09:30:15 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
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
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261207133015.GL1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca>
 <yq5aa4mhterq.fsf@kernel.org>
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
In-Reply-To: <yq5aa4mhterq.fsf@kernel.org>

On Mon, Dec 07, 2026 at 06:43:29PM +0530, Aneesh Kumar K.V wrote:
> > This helper is quite close to what __dma_direct_alloc_pages() does, so
> > perhaps there is some room for further sharing in this twisty maze of
> > allocator paths we have :\
> 
> I can make that switch for the atomic pools. Backing memory successfully
> added to a pool is never released, so we only need to remember whether
> it came from CMA or alloc_cc_shared() locally, for pool expansion failure
> cleanup.
> 
> For dma_direct_alloc(), the allocations are freed later. On release, CMA
> backing needs its size rounded to the sharing granule, restored to
> private state, and released to CMA. Buddy backing from alloc_cc_shared()
> needs free_cc_shared(), which restores and releases the entire
> allocation.
> 
> Even if we open-code free_cc_shared(), the backing sizes can differ. CMA
> rounds to the sharing granule, while alloc_cc_shared() rounds further to
> a power-of-two number of pages for the compound allocation.

Just like the normal allocator this should all be hidden inside CMA's
API and not leak out.

Since the CMA free takes a size it should also be able to compute the
matching rounding that the alloc did.

> To use the same size when making either allocation private, we would
> also need to round CMA allocations to that power-of-two size. Otherwise,
> we still need to distinguish CMA from buddy backing before freeing it.

? We already have dedicated free paths from CMA, you need just to
trigger a CC free in all these case.

Jason
