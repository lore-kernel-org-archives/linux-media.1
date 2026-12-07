Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660014;
	b=CG5XPuq5XqIPtVI6heaNqGoDP1E4Oz83KZ1Nl6d/w8TYLGh8MZrjy+vbjZIn6b9YfCpU
	 PSYzy8uYWzzKMNhx2GIMW0JhnDleSRbmnsbRWLxmigO1zPL5hyEXq2IaA+Y37aBOXM4yn
	 MdnJbYSwsSmusLpbWBG2QN/JbpTcWimJAG+I3ZrD9g7BvEzT90wt+A/t9lvvGu84GhFng
	 XS7rTzCb1iMPCM/m0i7fdMI7OxEOfa6DVZVvykQ0ajbAPZRA3QDytc2hv5upXe48AMmhE
	 So3fISnn814nAeG+9vaLtSpRWPV0Pu+KqqLUSccV2igU/7IGvGb9BNFrzKullVNXOLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
	b=Mdn06nPDj3GqHWY8dYcbBAorLKNRmtmZdFIb65rW0iREJoY9kD1wylB0ipK6SxWHD3gX
	 tKypFmNaYqtqh56lp7+SznHjA6Z9aHaHTIavYEfsOaLWSisl1RX2LY1qIOjwFYeKDI7RL
	 j7//4XjDSBWpgsWmqX/POAY6nVvScFwcRbD0M/ps+I1XKJZHuR57bazHkpCNWkT0k0PR9
	 7p5qSJ6btJVS+YLI2xNySOAQmI2NWLmPxU9k7c02HWr0tjBrAPxVHGKLAhCpjP+oh2R0j
	 gb3R58nSVyOn+nEK9pMi8CWL4HjNoe/SghNjo+dZqkxFIQWsuaoKZZ8Ty3oPb4ZiI7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=h0IMBmnV;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0F3606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 16:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D0F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=h0IMBmnV
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55db674106fso32647611cf.1
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 08:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796660013; x=1797264813; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
        b=h0IMBmnV8q8F4baJgRP3d/mg55v+L9atHkZtR5jKIWBa9MpyBNBWKKFBvF680iBbwB
         L/vNqEQIePfQck6o7d7JJH3eJw8K664iYq9ESWkv0Cx3/qUn9axzEMUA5CvICVB4miYE
         qlih0n9I5kK8MlRbTcz5Mac0oivXaAXSoAkz5WiwLoi9+C6xVebJGkMtIZplY7MmroHO
         EfFOyfUsAgPnw8HEhU4nN+ME3Zs3eGPI3cPl/i33/1mhEwOy3xegx3SHhbVTwamC7/3N
         9ilfg1dKtrqN+aFpf0URx6aICrzW4Gh8LIcMARHy3V9AUG89h+7zsGVg1PV7MyOyMln0
         20Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660013; x=1797264813;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
        b=LZd7tWzsZpZsG4qdkMwp/tUNcv0WRmVI659tx9hlRTWXtLmg3W3iz2ArOiW02JIAf8
         UhD6U1DFdY/LcsZqyeb+8lAAbhbzWINXheAmvMgKwsPnnWXPB/2Vukfh9s9AnesJXu3C
         55w0HvvuldR8DDPfCHx15CQZZoZAmFSnKQeBPQQZ8Y0gSnzdjIoqEHj+QJ/5GV7YClk1
         SWivsNi/9iqat27OIE/d+ZmUrSB9dqmq5XdIq2IGjILxvmnAoG4+0KJLe2MUn2vXB8p1
         qqu39A9HoGgOu4FW2QyX4nIt8KrUTBa5Nrc6P/gAXSsNYBUjpm+a/sJMQwZKRww0HWqR
         4kXg==
X-Forwarded-Encrypted: i=1; AL+hErGpGHzvMVHEtcuU50Y/mfR96LD3Rg0wVd8KXr2xvaMuXy5ZxMAvWtbs2VYLCZ83tj3KT3EGrUJ1b+xy2Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+2zF3SqmSjtC5xfivB2+75m8s/vKd+JFkrI1XwJyV6SlkRpSK7
	NVivKhTf2Xdxvolj8cPpqrSC56QIrKBci5Mmyv3//mXLog9jZcaQji1Q58dGKnrlx0A=
X-Gm-Gg: AZFdTZd6sYwXFkDMeIua2OL9Yyr7LI7dQQDfVRe5ix2WUDb1PNzyQ03WX70C+fNhMvP
	sX13ZNgT+Ey++ohT6mOhsENmWWIOkoDBzE5qU0kBb58sCHpwc6AguYSJzBo/EuLFON3iWnyg2pn
	BZryxE4tepkw4H2CeDmC5Mdn3BSwTew8U8HA2+NsCe3ixvipflzytfCrjpOBdKlVBSYskIO1av9
	Y0KxfT8p/pr41aXShcY7+P3UysiGsWmU/lPPFyNwALN+7fCAOtrc3gLz9BA7fZDuExcd7oauIqM
	Zyt0Ryy9UK1uB+dAmF4hevh03yk+uR4g6fpL8useAQ5m/ImFAJuYytjA1L0XYrp1IvM0vxpzJeI
	N8wuzRBcqHp2gLJW6rLabxWlgPAVhJqGGJoXKKAt48UVJgk/fv+CtdhHRciDlLOmKVbAdCalate
	GUhQTkRYepYMoPjhmKw5w/gkfT6MZs6UIdWREckUQxgTNhE3sWrYkbOYpe5SE+F8E4+/KU+R2BN
	9Z+jYiBA4Tx0hnvlxwuAxq2co33QBEWODmBPRMSIsHZ53ROBIFSvAIjuOLWoGen2mPQS57GsT/U
	NnAVv00iv0zK1HFvKwZLa/8=
X-Received: by 2002:ac8:5cc8:0:b0:535:22e8:2fd3 with SMTP id d75a77b69052e-55e282568a1mr199551851cf.10.1796660013195;
        Mon, 07 Dec 2026 08:13:33 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057e490sm95177576d6.20.2026.12.07.08.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:13:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xabLH-00000000Lt8-3iuL;
	Mon, 07 Dec 2026 12:13:31 -0400
Date: Mon, 7 Dec 2026 12:13:31 -0400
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
Message-ID: <20261207161331.GO1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca>
 <yq5aa4mhterq.fsf@kernel.org>
 <20261207133015.GL1074888@ziepe.ca>
 <yq5a7bhlt750.fsf@kernel.org>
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
In-Reply-To: <yq5a7bhlt750.fsf@kernel.org>

On Mon, Dec 07, 2026 at 09:28:19PM +0530, Aneesh Kumar K.V wrote:

> If we replace the buddy fallback with alloc_cc_shared(), the shared
> free path would conceptually become:
> 
> 	cma = find_cma_area_for_page(dev, page);
> 	if (cma) {
> 		if (cc_shared_round_size(size, &size))
> 			return;
> 
> 		if (cc_make_private(page_address(page), size))
> 			return;
> 
> 		cma_release(cma, page, size >> PAGE_SHIFT);
> 	} else {
> 		free_cc_shared(page_address(page));
> 	}
> 
> Here, find_cma_area_for_page() determines whether the memory was
> allocated from a CMA area, allowing us to compute the correct size for
> cc_make_private() before calling cma_release().

It should be cma_release_shared() and it should have the same API and
do the find_cma_area_for_page() internally so you keep the same flow.

Again the overall point was to move the manipulation of the
shared/private into the allocator functions.

Hacking shared/privates into the DMA API is only because we didn't
make proper entry points for CMA.

Jason
