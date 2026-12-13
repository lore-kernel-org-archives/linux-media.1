Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186664;
	b=3W4MrbxVtMsnVauM07IHmkeHqFsZyLkgzBVobNabygunkgdyMOPCCxR6uoAHr8W7h3WE
	 tvaIY3hyl/yF64eipD8r0wDYrIDYZe080Dl5S09PAS0iLnDzXbdeHX8Cgop/15OnXNgot
	 UgEoXP/dKq1BdPFGLE9X0D5+v1Zy8n5iAotxiJNVT/z2kaqIW7+0InaIBdq0wR4tA27x2
	 TRRWaseQlFC0N8g7uwTzzLMIQTb+8Us4g/xlAPSbGnYmPEyUqzqOGYkqQRgov+7umI3Ks
	 mTxo8sROvByH+JWHUItdzwpowiA0VekdIPV3JAu79U99mvmRGvUcPs+mpFV/sdnP4GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186664;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8HycYvpLtrLW3Om0pWghaIBpGwhihmBpG2j4aoNIuiI=;
	b=TngVTrW9rVc+kS4OKcdMrvIF59IQ5gVDDlJOlPBBJfrBWGx20hR6/3GcMd8BtJI+/bzC
	 kbFCLK0piTV7y7CWGE+V4YBtLwO3/+/OzilnX5kWIZxWKG0QxC4Qtc9fIYcyTUw2ExnFW
	 ascd1soDv5PLOSm1dOlzcNU6UTI9a8M4S04iK3ISnUydiH0+POuXOOTahYudQkZP412I/
	 prGqZY2jeeHDgX6tBkmTz8v2cbJgyj3QxXVWDb1iP2vlop9tf6EIIziIlgzKZxFLlHZH7
	 s/T36V/rOchGwtT547GrkN5IQtiw6TRXSYdozFF/tV7Yw/hfKC7PnuIjOVjA+LF4R8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XBqT4J41;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9292E606A327
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 18:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9292E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XBqT4J41
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CAEFB143D;
	Sun, 13 Dec 2026 10:30:59 -0800 (PST)
Received: from [192.168.1.148] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2C9FE3F628;
	Sun, 13 Dec 2026 10:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797186662; bh=FgvK1MARFJHuwAhrAwGIbEh4kUui7t48Su+xQYFfX+4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=XBqT4J41o3A9N9s9w+eUk5T1UEWr68MrFHv7e7AvcZQwn3y8hojX1sJm8xyGJA551
	 Y+ANcJnbGgSwQ2iDGckVrBuIeJv2uwaaalDIcNupQeN53B10Drfpyduf1Kq6L7b/cz
	 3Xu2epSJ/xYHm8u22WVr9A5xbwBjD3UIKSHElEm0=
Message-ID: <80a46aba-0883-4115-8feb-d31280416653@arm.com>
Date: Sun, 13 Dec 2026 18:30:53 +0000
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
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
Content-Language: en-GB
To: Borislav Petkov <bp@alien8.de>, "Aneesh Kumar K.V"
 <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Borislav,

On 13/12/2026 06:40, Borislav Petkov wrote:
> On Sun, Dec 13, 2026 at 11:33:28AM +0530, Aneesh Kumar K.V wrote:
>> The followup discussion suggsted always zeroing in the backend as the
>> simpler approach, with a separate API for content-preserving sharing if
>> needed.
> 
> What about those who do not have to or do not need to or want to pay the perf
> cost of zeroing memory?
> 
> We don't shove mandatory and unnecessary perf overhead down the throat of
> callers no matter how much you talk procedurals here.

Agreed, unnecessarily penalising valid users is not good.

> 
> Yes, it should be a very simple explanation why you absolutely must clear
> decrypted memory unconditionally. However, all I have received are some
> handwavy pointers to some threads...

But doesn't he summarise the discussions in those threads as

"The followup discussion suggsted always zeroing in the backend as the
simpler approach, with a separate API for content-preserving sharing if
needed. No in-tree caller requiring preservation was identified in that
discussion [2][3]. We can add a separate API to cover that requirement
when a caller needs it [4].
"

And the threads are for your reference, right ? Do you have a user of
the API that requires it to be preserved ? If so, please could you point 
? For reference, pKVM may have a similar requirement, but was decided 
that it may be added later. So, it is not that it will not be added,
but it will be added as the user comes along.

Suzuki

> So NAK.

> 

