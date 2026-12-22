Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936837;
	b=qkth+Dt3FCYWxdT7TpeSdGNjiyFwvX1ZFMoLsKkr2TiW7j1v6ubD4hieBJOLZqhxF3/w
	 vb2aGsnJVj02p3BngsORS262TElVVW07WWe4NJ+tLjBXzV6r7HdWcm2wP8lr/+JQNHeDP
	 TMRO2SYnX2WlfOsAg5sUawl5ZOrgzDYTOXGCLR7LCZsvVAwtSM1DPiicptjY/of/gYpS2
	 haComlTW8yAYB1U9AsoG3kCBx3sGz/9k0MR+jNKLK8p8CyBbrzSsIcWded+uIxb9oEfSp
	 zjMkZd+IccxDJhsSJfyKVfOwJEuA1fMsOjitZrggE/kh4kSNb8JXYezIll0oLT1LxsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936837;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=q1yuqYZlbX2UIvTgK1jkajDn/Kl4jUVfdRQi+PueoaI=;
	b=lj9KFyvCV1cl8KOxSYQO1Y6GtwZcRQktxtOGPq4B9O7LxAp8j4IZU0yWsKiGgxAoXMZJ
	 6QHh/UPNwYULBuA0E0bZLy5Ee3BmOg5NnDq5p+ObhGh996/C4MtB2orWtX75lFX4CvUCA
	 Vxz6P6CPTY+nWhOs9Jc7fHuiXcYEwnHZUDLtVj3wpwGya0MCBAZ2t9cgIBLpZxrkcpgTn
	 99a2kPKvR22aUyoMvi/iLcgqNpEBfiJ7wHhDjmifYH9SIPxVCXkOMakli10LCybJkPUOt
	 JW0Vpoc6wRMxx/WcIZ6UWm3j7NB7lKqu/mHSPdgk47/f1KM7bEKO7h783Fribq1JSPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=M3C6Kudb;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3635606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 10:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3635606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=M3C6Kudb
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 80AF7152B;
	Tue, 22 Dec 2026 02:53:53 -0800 (PST)
Received: from [10.57.33.133] (unknown [10.57.33.133])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 507793F628;
	Tue, 22 Dec 2026 02:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797936836; bh=PvYkfdWrOFWuoR32FL7+01YNFQirySokW7dFtBJoCw8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=M3C6KudbN7AFjs+1qHhA7QP3B9xRJ/xNptCZeh9pzdnOF1965pgUlw06ucHGc4amP
	 FLHrWpItrFqoddCAi2KWjc8c1VyuSc95Uc0ilbbwP5P8uvCMcRRQAKM0OJT0vrbDyQ
	 8aqeTzMMjwvOCh2S1GuCkdoW274zjOn8FUhou0sk=
Message-ID: <921fd4ef-4241-4fb3-965f-0ef70bac35e5@arm.com>
Date: Tue, 22 Dec 2026 10:53:48 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Content-Language: en-GB
To: "Reshetova, Elena" <elena.reshetova@intel.com>,
 Jason Gunthorpe <jgg@nvidia.com>, Alexey Kardashevskiy <aik@amd.com>
Cc: "Hansen, Dave" <dave.hansen@intel.com>, Borislav Petkov <bp@alien8.de>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, "Cui, Dexuan" <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, "x86@kernel.org" <x86@kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>,
 "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>,
 "patches@lists.linux.dev" <patches@lists.linux.dev>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
 <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
 <20261221151744.GD130723@nvidia.com>
 <IA0PR11MB83027546D22CB22D699D4710E758A@IA0PR11MB8302.namprd11.prod.outlook.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <IA0PR11MB83027546D22CB22D699D4710E758A@IA0PR11MB8302.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 06:15, Reshetova, Elena wrote:
>   
>> On Mon, Dec 21, 2026 at 05:27:28PM +1100, Alexey Kardashevskiy wrote:
>>> I'd add that there are two distinct cases for zeroing 1) hiding
>>> secrets or 2) getting guaranteed zeroed memory. And 2) did not
>>> really work but everyone knows to not trust __GFP_ZERO so we have
>>> memset(0) right after conversions all over the place.
>>
>> What? That's not true at all. GFP_ZERO works in the kernel.
>>
>> When we have an proper allocator API For shared memory places will use
>> it with GFP_ZERO and it better return 0'd memory back. We can hide any
>> arch optimizations here about how many zeroings are required inside
>> the allocation. For now we should zero during allocation and zero
>> after set_memory_decrypted in common code. Does TDX require zeroing
>> after set_memory_encrypted too? Or is it safe to read from that kind
>> of memory?
> 
> On conversions from shared to private, TDX Module will zero the memory
> during TDH.MEM.PAGE.AUG so that guest always gets a zero page when
> it accepts it. So zeroying it not needed in this case.

For reference, on CCA, when a page is converted back from Shared to
Private, it is not guaranteed that the contents are zero. RMM spec
calls it "UNKNOWN". It is certainly scrubbed, but not necessarily
zero. So, a guest would need to do memset()

Suzuki


> 
> Best Regards,
> Elena.
> 

