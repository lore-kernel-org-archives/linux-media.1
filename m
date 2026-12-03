Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312414;
	b=06Uz4SpsxG+InP5McfCJyvQIi5xzaH/ddDqZRb9SJFa8FFzR+YqtSQjgKe3ZAA7ZKtVP
	 PqKm/a3Z17rUbJi76JslKUPZO8nSwc8sBI/hWLovhetMcx7EvgWK5aCn7N8a8foXsJUbE
	 Fo4vOkHfi/A/920HY8/HOXtABaHYeeN2JOsk6oRIjr11ir/TAD3oguJ1HvgEM34gGRekv
	 yMaTbwiYLMvxJ5YLx6VSat657mA3HLk2+5M8urHv0M/IhjMrP0YTwbiJgxpPANOgPkwQg
	 9CBWFhT/t1RSijiSquXRIj7uoJcQXSkx1+PyxatXagUiDDQHEBxtDW9JCQzXq6APz+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
	b=Mv4o0pGZxiwPmR2q2TWgOljmfuVd7X564wnnJ/qXCMF17a50ASuOwKFLE+qd9yfO/b6J
	 XU88sDN2VinB6+JBAMB1koQu1fhpa8a7wDADm/lyQski81NFZQiPuEnHq3IUiVm7h2fkc
	 50gO9zC9LTTKyyQVimcVFT8KQQIb0gpaDnOup8gPJle2XNCWbr0pgduPbeZd0ATpXqj1n
	 yP+bOqUeZ4oIes2BEr9k6E23lq1D6cCEKmpxCoSjQHHjvlA6SzDiW0p5a/os/t7jYj33I
	 mQFCkCouPYWWTv1yD5KK5a02n1OjNsQBqddh+sS/u+x61f4xfHB2c6RTkihCYh8+27w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=o8OMPps4;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF7F606A332
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 15:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF7F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=o8OMPps4
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso423133c88.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 07:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796312413; x=1796917213; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
        b=o8OMPps4S7+17DB7HJ2JikyHYCUU+MxKEanlk91W6fCBbDktxPEAOCOfe2DXJA6Nzu
         n4sn7XWKJ4YGf1B5eRAQkoGSYp386h09nLCjvdIos4ywCZX5SS9SX3RJeTqCwADFm3rW
         M5HG10Rpm/jf9BbErERRQjScltU/Rx9f1ELZwtrUw+//PJsG7fFYsklxF/Bs34mwF92r
         rtbQiR99fac7km4WSOhgt4bGmZfwAbifNNMkIu+r9S3A6sZowA6Diep8GE+PH0Mug6MZ
         XZEfVvxdMQiTgpZF2Z9l6qjqnYH69Z1l9bVVunEqFmvCzRVoWLgrsv86/HNyHtFWocZk
         U3UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312413; x=1796917213;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
        b=K9PhCWSQfEvLA5ufcSszGOABl4DDIlG97SD8J42iBVvysbMXV/kz1dtP4LDZRxKExA
         ytFLkiQ9viiyQCr6q9oJ8ByF5A6iaZq/X18ewEJPWqZyzoG0DNSTP8pYDeqQ4h1g1B3n
         fpgajx20d4KdkYodggpi8LSJ4WZIGsVPIDAf2Fep5kdtm3tMDQZWI535nfddJTbB48RS
         mXCT/RFk/yxZiVUh6jSDUaJm7FmJEGRy7XutFrGScvLq4rLoBaa9NcYp3taGO3i4aDwJ
         N9sPdyX21+PKPs85hr3qozcsKZMGvdsriUgVBL/SX17/V0rzvcgiokkxYr49MvtKHNft
         Pm7Q==
X-Forwarded-Encrypted: i=1; AL+hErHdzQus0QOIA36u59cDEkK0iyWnaq6KW2hCZPAh0G4zuXMpbxWnhWz3RTMNmazn1TSJFCj1mX4j0w9ACg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/RG5rWHfEHd/1f9yzLWBGjAQTf+VkuXGE/DcCqlSVS9GCpVYj6
	RfC4U7yPUFxbSVxGY/viXtwEcwNMDeaXDTXiYKUL85x+Adh0ZgeUsy7H3XUu9xR3C+g=
X-Gm-Gg: AZFdTZeT1k+QkP0xu5rSlfpwnbdpq0sRYqm88HF155Ljr3ezE7Az1bSnPGuy03Apn2P
	va9i8mEN6pu2gr/aNR5kTzieE/dq52rsSsrI6AXnufK4wovmspklhvdGoYAg+/kwVH3/OSV5PvA
	x4n5WYLJMIi17BXinwzj5HLZ5aPzIEPrfo1QzHYg/HoQ5/7/oO+OktszRrD2FdkprIVfeAWvi5a
	IEb3/TrVYz2QUdwa+BR7b5c6JBdL4Ww7EXI/4LFuEggAUELtEnjpEda4L8S7IG/qZb4/RMjx3oE
	nvgNTLSXx93vIpXhkmcL6kO1za9zeOpEEWisdM+3+iY13bWiaRdpHr+8/MYTRzuhVPKMtk6dF/k
	1UUjuoEgyMSAu0iaz1aaLTzAZ5ixex/6zv+p+XcLnBdP7ooQu9n7mppsztt6W00zAA+GoWo9NYr
	7puUVr7ijq8sY0n8zNgujIlHAEp3uWNwHQMeUogq2CCDpvub5rdK62UXr6UtKFCQM40ppHGAztA
	SzEGnI5Y2pC7IS+GDJJixDzgN2F1XW/EimVxUmV9W57wGmj3ud7TJwUN51wzucc5ABhqrk/GoM3
	JlU=
X-Received: by 2002:a05:701a:cc88:20b0:13e:5a50:1e17 with SMTP id a92af1059eb24-1b556823ad5mr42325146c88.3.1796312412690;
        Thu, 03 Dec 2026 07:40:12 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm106608064c88.10.2026.12.03.07.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:40:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ8up-00000006liy-1Iqj;
	Thu, 03 Dec 2026 11:40:11 -0400
Date: Thu, 3 Dec 2026 11:40:11 -0400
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
Message-ID: <20261203154011.GB1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <yq5acxri2z11.fsf@kernel.org>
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
In-Reply-To: <yq5acxri2z11.fsf@kernel.org>

On Thu, Dec 03, 2026 at 08:26:42PM +0530, Aneesh Kumar K.V wrote:

> Rather than passing an explicit alignment value through the call chain,
> I thought it was clearer to pass the DMA attribute and derive the
> required alignment where we check the CMA limit.

I think that is broadly right, but you should not be seperating the
cc_make_shared() from the allocator, if the attrs is pushed down then
the actual allocator function eventually called should be a shared
version that returns shared memory.

And then of course that ultimate allocator function will do all the
alignment adjustments internally.

That is a much better justification for passing attrs further through
the API, IMHO, because it is about calling the right kind of
*alloctor* not applying some weird alignment adjustment.

Jason
