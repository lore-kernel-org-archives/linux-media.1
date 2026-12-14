Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255593;
	b=HnUQczsB3q/z5Vrd91xQA3m/n1RCmoDfMjrSjy7bwvFfC/BNCBMPlovDzWFaQkXGvX2a
	 idOeqlaxKhkxP5GOHvnMK6g4WYfIdMGXrd3z0gjMgIq+qd6NuR0mm7PCA8nBT10bGT7ZV
	 Mz9yBKvW5qV4tTJqS2REbg9zM01VFsLgibiFy9v2Lc4ZgpvgHknzvXfBlnN5Q7G9pVjTq
	 cPo6U8EuN85D69BV1DBFZvHaaBZf3SepkHYDL55sRa5VGty18I8ec2tqijyLd/aw2sm6/
	 2ubZofqxSlHAO5Ni5xeO4/w50Sr9/6zvZ+O+EXineZuXYEhTFsdclQ1ypQ6Ec6ZYqrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255593;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=V6IePKcSq0KdT6UasHNe7GAS+dBuwLEQHB5RTEeH5ws=;
	b=WTgIhtDq2GsqL5eI+8pCGwxLWvY0a8JnW8xAWJZc7+zcdS/wM1KGQYioKbLvV+eOM3zZ
	 6PB2wOX8jpYWJoavn/edvpZw0yxCCOB7ENgUUVg6aW5PttQm6jC91PhZuJ5jsT2lWUl9I
	 stzohk4Q+m8RMzD0zslxkxtd0CPsxOIMaUk5xzrgbVoe/tCPizLaqatGlOIN64X5Ecvxd
	 m6stqW13kVLgGfiQf9v1mYuzQLRiOef0OQkqU9svAv6DFbC/sOFU2nh1K0P6Grcf675Wk
	 +S/a6BCMomdSmclF8cbz32YkNSxMwDU/MlganpLKpKCNcsMtEDgvegQacQfhTmjbP3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=WxkI9ObH;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DB3606A32C
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 13:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10DB3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=WxkI9ObH
Received: from [192.168.0.43] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 1B692C59;
	Mon, 14 Dec 2026 14:37:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797255422;
	bh=60xofOExeIQ8ct5M+lKkcv7K8dvXMVYceI1GULqOpHg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WxkI9ObH5PVXxImZBw96YQt0EEfPm57LdKbKJY74E7Aowv3M6CzxPyh/oRCZ8K5Er
	 h4vfVOxP2xpCgrIQ8XkI1RD3fL5ozSW+qL2CelmUlNUzGcrlletdINcPTiu79zOtAN
	 U7PhZGJU8JH0N+HoSZNxHGC4iNW2BuTpTf8jHlNI=
Message-ID: <1d328ef3-ae43-464b-b9c6-d35d11ac35bb@ideasonboard.com>
Date: Mon, 14 Dec 2026 13:39:47 +0000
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
Subject: Re: [PATCH 02/16] media: v4l2-device: Add struct v4l2_device.flags
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nicolas Dufresne <nicolas@ndufresne.ca>,
 "Gjorgji Rosikopulos (Consultant)" <gjorgji.rosikopulos@oss.qualcomm.com>,
 Tomasz Figa <tfiga@chromium.org>, Marek Szyprowski
 <m.szyprowski@samsung.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
 Dafna Hirschfeld <dafna@fastmail.com>, Heiko Stuebner <heiko@sntech.de>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
References: <20261103-rkisp1-suspend-and-resume-v1-0-08f863b6fdc5@ideasonboard.com>
 <20261103-rkisp1-suspend-and-resume-v1-2-08f863b6fdc5@ideasonboard.com>
 <25952c4c-36db-4361-9ab6-0ca1b1f960bf@oss.qualcomm.com>
 <3478043661b8d89ba5089f56383926785570b7b3.camel@ndufresne.ca>
 <d78d7ee3-0c48-484a-a5b0-9ba44ebf9171@ideasonboard.com>
 <20261103170247.GA3716866@killaraus.ideasonboard.com>
Content-Language: en-US
From: Dan Scally <dan.scally@ideasonboard.com>
In-Reply-To: <20261103170247.GA3716866@killaraus.ideasonboard.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello Laurent - apologies for the late reply, I completely missed this email.

On 03/11/2026 17:02, Laurent Pinchart wrote:
> On Tue, Nov 03, 2026 at 02:42:30PM +0000, Daniel Scally wrote:
>> On 03/11/2026 13:51, Nicolas Dufresne wrote:
>>> Le mardi 03 novembre 2026 à 10:09 +0200, Gjorgji Rosikopulos (Consultant) a
>>> écrit :
>>>> On 11/3/2026 9:40 AM, Daniel Scally wrote:
>>>>> Add a flags field to struct v4l2_device, along with a single flag
>>>>> value that is designed to tell v4l2-async in which direction data
>>>>> flows for this v4l2 device so that it knows how to set up device
>>>>> links between subdevices connected using the async APIs.
>>>>>
>>>>> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
>>>>> ---
>>>>>    include/media/v4l2-device.h | 7 +++++++
>>>>>    1 file changed, 7 insertions(+)
>>>>>
>>>>> diff --git a/include/media/v4l2-device.h b/include/media/v4l2-device.h
>>>>> index 25f69b1b8db03d077f7570471d5c6910fcafe110..9b17916d63641ba637cf8c37aa925749bd4e2134 100644
>>>>> --- a/include/media/v4l2-device.h
>>>>> +++ b/include/media/v4l2-device.h
>>>>> @@ -15,6 +15,9 @@
>>>>>    
>>>>>    struct v4l2_ctrl_handler;
>>>>>    
>>>>> +/* Set this flag if this V4L2 device is an "output" rather than an "input". */
>>>>> +#define V4L2_DEVICE_FL_IS_OUTPUT			BIT(0)
>>>>
>>>> Just for the clarification do we change the meaning of output->capture to input->output?
>>>> I know that output is confusing for everyone including me but somehow i get used to it.
>>>> However to clarify what this means will be helpful :-)
>>>
>>> I agree this is confusing. To avoid all the legacy, we could use PRODUCER /
>>> CONSUMER, or does anyone has a better idea?
>>
>> I have no better ideas - naming things was never my strong suit - so
>> happy to use PRODUCER / CONSUMER.
> 
> How do you deal with memory-to-memory devices that are both consumers
> and producers ?

PROSUMER? CONDUCER? Only joking...it's a good question. The issue only arises here where multiple 
device drivers connected via the v4l2-async framework need enforced ordering. The memory to memory 
devices I'm familiar with are the DW100 which is a single device with a single driver (so no 
v4l2-async and no device links involved) and the Mali-C55, where the memory input part is handled by 
the separate IVC driver - even though the two drivers work together to make a memory-to-memory 
pipeline the ISP is a very clear "main" driver which registers the notifier to which the IVC will 
connect, and I think that that makes it a clear CONSUMER and the IVC a PRODUCER...so both of those 
seem like they would be ok with this setup.

Do you have an example of a device configuration that might be a problem?

Thanks
Dan

>>>>> +
>>>>>    /**
>>>>>     * struct v4l2_device - main struct to for V4L2 device drivers
>>>>>     *
>>>>> @@ -30,6 +33,9 @@ struct v4l2_ctrl_handler;
>>>>>     * @ref: Keep track of the references to this struct.
>>>>>     * @release: Release function that is called when the ref count
>>>>>     *	goes to 0.
>>>>> + * @flags: device flags. Can be:
>>>>> + *   %V4L2_DEVICE_FL_IS_OUTPUT - Set this flag if this V4L2 device is an
>>>>> + *   "output" rather than an "input"
>>>>>     *
>>>>>     * Each instance of a V4L2 device should create the v4l2_device struct,
>>>>>     * either stand-alone or embedded in a larger struct.
>>>>> @@ -54,6 +60,7 @@ struct v4l2_device {
>>>>>    	struct v4l2_prio_state prio;
>>>>>    	struct kref ref;
>>>>>    	void (*release)(struct v4l2_device *v4l2_dev);
>>>>> +	u32 flags;
>>>>>    };
>>>>>    
>>>>>    /**
> 

