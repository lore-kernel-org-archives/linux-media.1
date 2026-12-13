Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144117;
	b=EZdOWDZs6JMJpCEqY+hnVbPzxPhxl7W8q1wwW1UvQ8yQ010W9rvMUAb/zbciTJSHZT12
	 UAFng1VptZZs+BcVzIcon9Jlt/i0TciE2P2CKz7hVgGX0UCozbJ8fDkF4ew32i5JM9vCZ
	 ujnwshT2fuhwiqfrHKHcxBBOkS6gZRnq1sjRTcXN50mG40qHI5pdjnnyDRXUFL6+OokAp
	 fuNZag6yXivYXHD+WR5ng6qMUIjLjRDIxec8fhZnw+crH1pDY3+SpngAT53hvmD9r2cAR
	 PCMVOBMLof5UHnGbgtB4gb/Vsn+4n2qlNOZUDDsTDEEuz6FHtRII053z7Vqi4KsHikQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144117;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wQe0p+ZZnbFstJcxRz+A45n6/J29+3Zj8tmhIlPY7js=;
	b=lHEJ1jwoAij5fr9iW/0JqTXg3FoD0xBm951S8GOhlxRleDWH7+23NPbW6Bs+OLXxLtTu
	 eNqqiNqBntYzSKYC50sIBeap+zOW58CQrbLdix4p3ihfxnP8VNQ5zrwT3g8XnxJghxQAq
	 kc9VZk2JcXhy4QUa2Sl6Ypam2dj9DmTeDc3atMPjX6/1Qz3DcB4umrsYnx7NM9vYWS2cw
	 rHhszeFLkVtgnHvqITDu2sHhsByTi2JC+NKoDJlu/iCGcvYlwO6Tp5UXuFPLJsQaBQnvs
	 stVNRAJqN4SrrawzcjgL52lxP5OLnKbOJ1ody4UFFt60QLNDrNuocNhUZdYtI1tPg7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="R/7oKF8c";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8292606A327
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 06:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8292606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=R/7oKF8c
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 8801640E00DC;
	Sun, 13 Dec 2026 06:41:48 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id EXJFmNiEDy-u; Sun, 13 Dec 2026 06:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797144105; bh=wQe0p+ZZnbFstJcxRz+A45n6/J29+3Zj8tmhIlPY7js=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=R/7oKF8cS1RtfsSucgLu4JvzuxPEkP1OrVly/N+d0UteagGWsaoe8mW6zSLJFZO0F
	 pIV6R152QxAoDod3Ao6Zf3knZJOZW2oeGRBjJ8KQP6u6gkTwWJk5risIM7OlgLaq+8
	 nsla4Vi35aIRMgAMZYiquyvp3Z5N13qh6NR/QKtVw45tEgPBEqsPIA32NIKLOMSoc8
	 92KIMX/IMszYOYD9nAyJcqZUDWSxn+Dxg+h0cHhquUmLO50Lq7gE3hEobOkxFFnJVV
	 lDtagrV1OfHF9w6pz1VulJAdF43MFxc3b1nKqVokqdkIM/j4ZvQKdZczkxuwTAD1m0
	 qqfENw+50dvZ/bPTR2nnqebnv5mWz5sN78kFx9eheVSGKx/I8KpvKxmwu0RGRa/qUC
	 /bFeIaglP4n/RpB/ASV4am0SJo3rHEHQD8z1qI/MxBoDgEOKWhL06LKMTphXxXjX1h
	 VXljA/uw3PZ44kF1AZBMmFZyqIfx9dMxeS5l1lciWtD4rFuxRJCMV8bFuvj30d4au2
	 B1gXGQwoxR1CcqBRBwbsz03wsQFImLAVJKhajE6vNeXH73srYaZs74hlUI71iFcSc2
	 OJzqmGvEGw6Dv5IcweQ7SFLHOLuqXHYJrx7Pqkl6lAlNjHNqqUCv3Aix5J6b+zLIDS
	 abdQehNnL2VtfX8qrXXpjpIc=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 618AB40E00B8;
	Sun, 13 Dec 2026 06:41:02 +0000 (UTC)
Date: Sat, 12 Dec 2026 22:40:59 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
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
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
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
In-Reply-To: <yq5acxr5ra33.fsf@kernel.org>

On Sun, Dec 13, 2026 at 11:33:28AM +0530, Aneesh Kumar K.V wrote:
> The followup discussion suggsted always zeroing in the backend as the
> simpler approach, with a separate API for content-preserving sharing if
> needed.

What about those who do not have to or do not need to or want to pay the perf
cost of zeroing memory?

We don't shove mandatory and unnecessary perf overhead down the throat of
callers no matter how much you talk procedurals here.

Yes, it should be a very simple explanation why you absolutely must clear
decrypted memory unconditionally. However, all I have received are some
handwavy pointers to some threads...

So NAK.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
