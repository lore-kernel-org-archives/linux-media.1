Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346033;
	b=1QjAcM2JejoP48pYu/VslODVL+NOYvKgtFMHqqOYgZuC25FPYYXXl8LRdG+6/jY1t7ur
	 ZOBdmAzdJX81DVV3YG1cIgo3a25wnYSx+XUFkSexi63r44T0bgfS3lNy02XvZyoBfs3Ol
	 Af1dCsv5C4h2UNQbHxDRF7058R5HWoETMQqtK9LYM1Z9oHMFKlXakMIyhXxElTbD+k0NJ
	 701b7MT4EkDywn3HtRIMmmXTYflfHt8BrZ4BtwQzSS50pVCP1I/O9YDADRH/3VEtNEii5
	 EvYAvJECeiOC9hDPVbVwD8W42GkYcHavrM5FnFP05T3/B9GX+ZY4rfrsqya7xtXGQ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346033;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=IQ8L+Worpat08qV8TryiK4WzjGiDxg3b+jtb0Zsg/+0=;
	b=r3hEuGNTjOpGLl5nWEP7Ll4EkYz75xYWxHaql13vOP1ka+V0Z8aZG7E1G/5dgPNBJEW+
	 L5LRVcqVQkcG8xwAuVrEm6EkfHemGYzZZ7Whz/AwBl2tiDeeSyMaZcPI+8+tVPvAcGyLA
	 oVvXjPtlgmNKYuQg1w/G3yBS9ZLPRCTd80AdEo2ldGG7UmdmpOLsr2qL3AsTeCaiVeAjN
	 TMsNXc2mYOv3n0M5UxCJ8CJifVoe8a/1vZxsYcmGc2VQh2KaR4QD4Bh6jozRXaO1sTHQU
	 78EpZTrnqv2K9YjIS9v11yYI4YudrpQ6D5a17Xzde2WqX5RhB9YEccKedjXbcukvNSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=L6+kavHR;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 675A3606A31D;
	Tue, 15 Dec 2026 14:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 675A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=L6+kavHR
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 22E84143D;
	Tue, 15 Dec 2026 06:47:09 -0800 (PST)
Received: from [10.33.48.33] (GM14V85S.arm.com [10.33.48.33])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 644583F628;
	Tue, 15 Dec 2026 06:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797346031; bh=7ndnnSdHcAsE9jBK5jqUhBwfeqVIoyW9/BAYde/sYJQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=L6+kavHR8V388zsswTIxHEPH2ALYJksvnFw9XAm2LnlBTfkK97zClqX1g+BH+uV/C
	 xZ9Hkf8dakUyzbv+oF0vSWqdyD+jajSIW+vYqdU5Sun46nPbk+BzYmftLmDeCJss1g
	 9d/53paiWO1dlMsTjgNACBiFMt/MDdUQW4TTMMh4=
Message-ID: <2a4410e2-6530-427f-a7d3-1957e1a19a94@arm.com>
Date: Tue, 15 Dec 2026 14:47:06 +0000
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
Subject: Re: [PATCH v2 01/23] media: uapi: Add 24-bit Bayer media bus formats
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Nayden Kanchev <nayden.kanchev@arm.com>,
 Konstantin Babin <konstantin.babin@arm.com>,
 Linus Walleij <linusw@kernel.org>, kieran.bingham@ideasonboard.com,
 laurent.pinchart@ideasonboard.com, dan.scally@ideasonboard.com,
 Sakari Ailus <sakari.ailus@linux.intel.com>, Rob Herring <robh@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 niklas soderlund <niklas.soderlund@ragnatech.se>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-1-b8bde344bd84@arm.com>
 <ayFJvaXll5Kt2D2r@zed>
Content-Language: en-GB
From: Anthony McGivern <anthony.mcgivern@arm.com>
In-Reply-To: <ayFJvaXll5Kt2D2r@zed>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jacopo

On 15/12/2026 14:09, Jacopo Mondi wrote:
> Hi Anthony
> 
> On Tue, Dec 15, 2026 at 01:26:09PM +0000, Anthony McGivern wrote:
>> From: Anthony McGivern <Anthony.McGivern@arm.com>
>>
>> The Mali-C720 ISP processes Bayer data on a 24-bit internal bus. Add
>> media bus format codes for all four Bayer orders and document their
>> data layout.
>>
>> Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
> 
> Could you check if these patches already posted from Niklas might help
> you ?

I took a look at these. It looks like our 24-bit Bayer media bus format
definitions are identical, so I'd be happy to drop this patch from our
series and add a dependency on Nicklas' series instead.

One interesting difference is that we also have some 20/24-bit Bayer
pixel formats internally for RAW capture and memory input.
However, our hardware packs these into 24-bit containers, whereas
Nicklas' series defines them using 32-bit containers.

This isn't particularly relevant to the current series, but we will
eventually need to define equivalent formats using 24-bit containers.

Thanks,
Anthony

