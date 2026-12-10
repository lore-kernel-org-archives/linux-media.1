Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913427;
	b=tzDFGnqNQ3dG9C0rOk863p16pu/093PmUkjayN/lYj6Z318oa79Jefjn7YhDk/sRLz1a
	 9hy/JTGPhk5Yc80fTKyuS9WIAtmIuSGW+xyLREGAC4tOWXNwNUqpZndII4WHqAKX6C1qa
	 Md0MtevKmRZn0uXPvGelTO2wbj7trUzVYAkCiGB2/jG37bjBKLsoOu6olEq5B2waPf6Zh
	 GxfZjLLab+WHnNbH+FrDre2FlTCtMcqjitPnymeQuMtspUXPMxf/KBpaN2mJqknkk1jmx
	 8k2Vzq6gZyGJj/3i+0cewKkTW0D0RSNBB+Dddvpz3tF8r5778ClK+AK5Gzn62L6CK6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913427;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WLLdChBjFfybs/Bi7dj4NIBifyQ+zOfN65NQH17btns=;
	b=3x8AX+aWtyKKCVOTaHKdwe7WdyhGDn8vpUItQp2DX1oMHljf0KvP68oh4zGnUJYil6NC
	 lgK6WXAtfjgP4CgWB2DMfIUDWZhrIIwdkgWKQiYnvVUYovNAUX3QXGd7uslTKDVGCVwfR
	 Ov8b60b107VeWBqZqa94fuQnhDTdSbnUV6n1mLI1+SWofbIHBO8aX6YeCz1kPlT+2NL1x
	 mOCMOn12bY5/U4yq/KDZTP71UcuBpZUUheH45fYUtdP8Rqj5TrTJqrgoFgFCzmq+MzZ0/
	 7GB8pG5TeQjR6DFMdTnOwQ70fHCRAZrqTuJfRgn+vqf/JQwrkbW6kzPAJlGG2h4bVEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SK7a6Nev;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46AED606A329;
	Thu, 10 Dec 2026 14:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46AED606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SK7a6Nev
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A6C271476;
	Thu, 10 Dec 2026 06:37:01 -0800 (PST)
Received: from [10.2.200.62] (e119884-lin.cambridge.arm.com [10.2.200.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B267C3F632;
	Thu, 10 Dec 2026 06:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796913424; bh=Fp2wbXLh9D+j5va0NaXfEfXBJRQTBef+JUXRN3eY36E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=SK7a6NevvvwFmxA3rN4c7nQIKRkOJCWJACsOu+YRzkWjorUTp5du86QHel2s6Vwfn
	 I7r6W3gnM8a6MhPrA3DWa9tCujEEOlCKcC78279SE8oUBbo0YxO9rZIrf80T4Dy5xR
	 aiVbjMhR+ceR6cg/t52B5eiTMxChttfjgBoTtykg=
Message-ID: <885cc411-3e0a-4b93-8ae7-4964b75d1359@arm.com>
Date: Thu, 10 Dec 2026 14:37:01 +0000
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
Subject: Re: [PATCH v2 27/27] media: MAINTAINERS: add Arm Mali-V76 VPU driver
To: Krzysztof Kozlowski <krzk@kernel.org>, Charvi Mehta <charvi.mehta@arm.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Mauro Carvalho Chehab <mchehab@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Rathinavel Sankaralingam <rath.sankaralingam@arm.com>,
 Shobhit Pandey <shobhit.pandey@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-28-charvi.mehta@arm.com>
 <20261210-sweet-remarkable-stingray-bcce54@quoll>
Content-Language: en-US
From: Vincenzo Frascino <vincenzo.frascino@arm.com>
In-Reply-To: <20261210-sweet-remarkable-stingray-bcce54@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 10/12/2026 08:48, Krzysztof Kozlowski wrote:
> On Tue, Dec 08, 2026 at 05:57:40PM +0000, Charvi Mehta wrote:
>> Add maintenance contacts and file patterns for Arm Mali-V76 VPU driver.
>>
>> Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
>> ---
>>  MAINTAINERS | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index ba4249428e522..194ecf797d568 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -2409,6 +2409,16 @@ F:	Documentation/userspace-api/media/v4l/metafmt-arm-mali-c55.rst
>>  F:	drivers/media/platform/arm/mali-c55/
>>  F:	include/uapi/linux/media/arm/mali-c55-config.h
>>  
>> +ARM MALI-V76 VPU DRIVER
>> +M:	Charvi Mehta <charvi.mehta@arm.com>
>> +M:	Vincenzo Frascino <vincenzo.frascino@arm.com>
> 
> At least maintainer should ack the nomination, although reviewers co-uld
> as well as this will be obligation on them to keep reviewing this driver
> code.
> 

My bad, I got distracted:

Acked-by: Vincenzo Frascino <vincenzo.frascino@arm.com>

>> +R:	Rathinavel Sankaralingam <rath.sankaralingam@arm.com>
>> +R:	Shobhit Pandey <shobhit.pandey@arm.com>
> 
> None of these two addresses ever sent any messages to mailing list, so
> please confirm you understand obligations coming from reviewer status
> and the statement of oversight.
> 

We fully understand the obligations, thank you for pointing that out.

> Best regards,
> Krzysztof
> 

-- 
Regards,
Vincenzo

