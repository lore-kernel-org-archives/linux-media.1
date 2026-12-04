Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394558;
	b=hMkLd0Iwf0W2GPy5JGFw/F3yOjCatCiW7k4/THEXNugPCCBt7rVGr6zMmsmwjsJZKeV8
	 DtH5INkGjWS6vNuIq7jO81UxjVM7FDToCT09d5OQHmIh0rsz1TjG5rnHVHVlq8rTJYtHp
	 dzVO8b8w3Rlzv9O9MtXtxKTVG5XY2wi+wrmgyjwu5DnNChkSKq2o9txdnfVOaWns0T/fH
	 IKcsN6pmuoGLHiGEiHuEf3zB5eQdvElxHf3SG2Yyi1eWNRiAL8xdPBHyW/cfnNHXXyRUM
	 wiSZxcC4EVtUgJvHWBymzNwxv8DUKYbA1StRPIFm65ASvic/ClHomHx6sWGmmXaWzwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394558;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aIHXui0CoSd/78gxt5/YOUY4HJRQtcsyZhzSXzNhPWU=;
	b=G0cVb+4BwkBj8rV5G728k3JCgRd68wqJTKmEy86WaJN8AERSor9PY5pqwhT9EMFACQCl
	 +596xA+Ck76/7RSRwtJy7Jbx6H6wfUH3y/erldGkMn3iIL9tHswUe9s0ExFgk2EySYepi
	 41/yfUMHnTyDd1WhMBwOYLeiu9HFQSrYubVIbr2fcfgQH9MNNHKajE23iYqsSPOfJg1gz
	 xDVKxd+BuhFJuS5CDWFIx8nVciazHYz4tmPGTKdPYbdEpCczboC6O5tsg2MQOPu2apktK
	 BwoRus0mEy9rWp30kvNtTF4hZdomQKAbKfTqeVrrt19fKQtspDLNut5KBfAubAVht7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="RDupuNC/";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C840F606A69A
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 14:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C840F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RDupuNC/
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 483481655;
	Fri,  4 Dec 2026 06:29:14 -0800 (PST)
Received: from [10.57.71.178] (unknown [10.57.71.178])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9D25C3F86F;
	Fri,  4 Dec 2026 06:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796394557; bh=doN8RrhzieLWSjKkR3C0ALYqQdt6kbXj9/PZNhDPTJU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=RDupuNC/8K8BTCVO+xmRzto2m20oEtvKJsuAJEMrpj+P248hDTEa5cdQhiKhk+tTq
	 dNYRTlaobVoWQV9SY3m2Teg6WZXUT6jsCF/aHfdvxym20ov4iAl7kM9VoQ+e3KLKhn
	 mv1gmDPE2VXxLhYzFCy0nb25Uu91xr9BAK5knurI=
Message-ID: <86d03a14-5878-4fe2-a5b2-55b5f71546fe@arm.com>
Date: Fri, 4 Dec 2026 14:29:13 +0000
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
Subject: Re: [PATCH] media: mc: Reject disconnected pads on an active pipeline
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, Vincenzo Frascino
 <vincenzo.frascino@arm.com>, Nayden Kanchev <nayden.kanchev@arm.com>,
 Konstantin Babin <konstantin.babin@arm.com>,
 Linus Walleij <linusw@kernel.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>,
 laurent.pinchart@ideasonboard.com
References: <20261124-mali-c720-media-controller-fix-v1-1-961de9306170@arm.com>
 <axKqpUgxgZiGsgwL@kekkonen.localdomain>
Content-Language: en-GB
From: Anthony McGivern <anthony.mcgivern@arm.com>
In-Reply-To: <axKqpUgxgZiGsgwL@kekkonen.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


Hi Sakari,

On 04/12/2026 11:57, Sakari Ailus wrote:
> Hi Anthony,
> 
> On Tue, Nov 24, 2026 at 04:37:52PM +0000, Anthony McGivern wrote:
>> From: Anthony McGivern <Anthony.McGivern@arm.com>
>>
>> When starting an already active media pipeline, graph validation is skipped
>> and its start count is incremented. This allows a disconnected origin pad
>> to return success even though it does not belong to a pipeline.
>>
>> Reject a disconnected origin pad with -EINVAL before incrementing the
>> start count.
>>
>> Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
>> ---
>>  drivers/media/mc/mc-entity.c | 7 +++++--
>>  1 file changed, 5 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/media/mc/mc-entity.c b/drivers/media/mc/mc-entity.c
>> index 7938f785e2e3c76372a585426faa0482d78083ef..4508afacdd68e2a9ab81261561997317ab525662 100644
>> --- a/drivers/media/mc/mc-entity.c
>> +++ b/drivers/media/mc/mc-entity.c
>> @@ -791,10 +791,13 @@ __must_check int __media_pipeline_start(struct media_pad *origin,
>>  		return -EINVAL;
>>  
>>  	/*
>> -	 * If the pipeline has already been started, it is guaranteed to be
>> -	 * valid, so just increase the start count.
>> +	 * If the pipeline has already been started, ensure the pad is a part of the pipeline.
>> +	 * If so, it is guaranteed to be valid, so just increase the start count.
>>  	 */
>>  	if (pipe->start_count) {
>> +		if (!origin->pipe)
>> +			return -EINVAL;
> 
> Can this happen somewhere? Presumably, the caller will have provided a
> pipeline that has been started and a pad that isn't a part of it. This case
> was intended to allow dynamically adding entities (or pads) to the
> pipeline, but I don't think this has been implemented anywhere (nor it
> probably works in practice).

An example would be rkisp1 where it has a mainpath and selfpath, since the
links between the ISP subdev and the resizers are mutable.

Say a user configured the pipeline to enable mainpath and leave selfpath
disconnected, they would call STREAMON for the mainpath cap dev and the
ISP would start. However they could then call STREAMON for the selfpath,
and without this fix the video_device_pipeline_start would return success.
This is problematic since that path is actually disconnected in the media
graph and not validated, so neither the ISP-to-resizer nor the resizer-to-cap
format and dimensions have been checked. Yet rkisp1_sp_config would then
fetch the cap dev's format and write to registers.

If the link was originally enabled to the selfpath, it would undergo the usual
pipeline validation. In rkisp1 specifically, they then allow both paths to be
started/stopped individually at runtime, which I suppose is similar to the
usecase you described. I don't see any existing examples where a dynamic link
can be enabled on a pipeline that is already enabled, in fact I don't see any
drivers using MEDIA_LNK_FL_DYNAMIC at present. This change would prevent such
behaviour, but validating that newly enabled link and any downstream entities
would require additional changes.

It could be a case that in the future this fix is dropped to allow such
usecases, but doing so would require further changes to handle validation
of the newly attached entities.

> 
>> +
>>  		pipe->start_count++;
>>  		return 0;
>>  	}
>>
> 

Thanks,
Anthony
