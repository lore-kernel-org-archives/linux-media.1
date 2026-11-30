Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046101;
	b=osnICElVDe8RrgOxUlcWfK6gVvceG7ugT5BxVla5XKq3mDnlW5T/919CVbIjqPJkZUMv
	 uA88kUkDpzvBVb4aK2vNEoHzFfk/KQArEW1gSVq8JwSxpMQUWhNiR4elhIAuriTsgTzN3
	 2cl991m/dfkbDJ5hJQOesJ+DmpavH/ZLIGg7yUg0nnWYtzL3DNIhUyJ8MGDR3XT134tBE
	 YXMDYl8SBTnQiNLhUj18AdDtwA1NzBSmyRUPD4qEqmd3lqOpdBvcfgQgyk3xDverrT4aV
	 CvB0CpYhZGgjJkNiWX03bRp6l2nBiybO5qYl/26jfD7XgyK+qQ6Uon7RORt1/1gB2Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046101;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=TOq6LLLfnUz9QsDNb/XparxUFWQAorYdpz94HLdNtVI=;
	b=jYe12ya6c74mG+9BxZQYdBOFDRTEkCSP3mq4myGGPtcuDyMylNykwCyffvdQCt3ME2Wc
	 H9ulS2dfjYWhJTUhy+W9+5TSMGnruNNa+dqkA4+CCVNtlMirbzZyHPTYR8Tbd+ugE32Hz
	 Yv6lOA7okZnF1R0norxcN5s3TR4xFmsHq+pOIb+V6S5qfbjF9Fybj9gy/+s3iW9aI1T/S
	 8pqc1dEyeOMHw3PN+HIbVjYQBN2/oZdSleBKsjA5+5KHkTKuU4piRe2kUTiDwc8P5IWyd
	 5u9yvj1Umrqftse9inlh9N7flVbg/vJlpAQx428aDkIPJOwIhsVqzBq1WwD/Jjhsu7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8gpKXTB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2087E606A31C;
	Mon, 30 Nov 2026 13:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8gpKXTB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3B2B1F0092A;
	Mon, 30 Nov 2026 13:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046100;
	bh=TOq6LLLfnUz9QsDNb/XparxUFWQAorYdpz94HLdNtVI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=D8gpKXTBqF2OnfHXaQRcgdbRyrBkHAj8i+H4KvoXci1X9Jk0LBDImIxNGrOC9uHJR
	 RXdTApzKuF+xZ4AqxccAsztDSiNoY0vDByy/9COxI2paoK8w7kRtcTV1enii6oL539
	 Chki8/j6uUPEl5oYXvwryhk9Zz9LLn+RPKLhaFBJB8VGfKrZAD1rboIIZUqOUQYl4l
	 EMkABfCBv89zAe/mC9JZpiAmS8SEW3xPf/T3GwXGrjDYFQccj4Ccf13IsxxQcCMwNX
	 j+ynsll7sk0HgbGxVGOOAvxV0uoc4uDfTtT7JBcvuJufMiFQ63yfqNsUqrAIx0y6bF
	 j4twxr2UuxIvA==
Message-ID: <7ed3b0d0-997d-4e5f-b630-d6b9071f0b68@kernel.org>
Date: Mon, 30 Nov 2026 14:41:38 +0100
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
Subject: Re: [PATCH 2/3] media: uvcvideo: Convert one quirk to a per_device
 check
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Ricardo Ribalda <ribalda@chromium.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261002-uvc-sorted-v1-0-65f52e4d7e16@chromium.org>
 <20261002-uvc-sorted-v1-2-65f52e4d7e16@chromium.org>
 <20261130132132.GA91231@killaraus.ideasonboard.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261130132132.GA91231@killaraus.ideasonboard.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 30-Nov-26 14:23, Laurent Pinchart wrote:
> On Fri, Oct 02, 2026 at 03:29:06PM +0000, Ricardo Ribalda wrote:
>> It is the only quirk that does not use USB_DEVICE_AND_INTERFACE_INFO...,
>> convert it to a usb_match_one_id in uvc_status.
> 
> I don't like this much, partly because it's a hack to enable 3/3, but
> more importantly because it shows that 3/3 won't work if we later have
> to add a device match that depends on bcdDevice. Can we do better ?

I'm not a big fan either. Thinking more about this: how about if we keep
this as is using the long form to specify the quirk, but move this single
quirk outside of the /* keep-sorted start block=XXX */ block ?

We can add a comment below the sorted block that quirks which cannot use
USB_DEVICE_AND_INTERFACE_INFO() need to be put below the sorted block?

And then move this quirk there ?

Regards,

Hans






> 
>> We could probably just use normal USB_DEVICE_AND_INTERFACE_INFO and
>> ignore the bcdDevice version, because the code already checks that
>> interval needs to be > 16, and I would expect that the newer versions
>> have fixed that.
>>
>> Since I do not have access to the hardware this is the most conservative
>> approach.
> 
> I actually have that device, but I won't have access to it before I
> return from OSS Japan :/
> 
>> Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
>> ---
>>  drivers/media/usb/uvc/uvc_driver.c | 11 -----------
>>  drivers/media/usb/uvc/uvc_status.c |  7 ++++++-
>>  2 files changed, 6 insertions(+), 12 deletions(-)
>>
>> diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
>> index b789bc55e02b..049566a4e5f7 100644
>> --- a/drivers/media/usb/uvc/uvc_driver.c
>> +++ b/drivers/media/usb/uvc/uvc_driver.c
>> @@ -2740,17 +2740,6 @@ static const struct usb_device_id uvc_ids[] = {
>>  	/* The Imaging Source USB CCD cameras */
>>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x199e, 0x8102, USB_CLASS_VENDOR_SPEC,
>>  					1, 0) },
>> -	/* Bodelin ProScopeHR */
>> -	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
>> -				| USB_DEVICE_ID_MATCH_DEV_HI
>> -				| USB_DEVICE_ID_MATCH_INT_INFO,
>> -	  .idVendor		= 0x19ab,
>> -	  .idProduct		= 0x1000,
>> -	  .bcdDevice_hi		= 0x0126,
>> -	  .bInterfaceClass	= USB_CLASS_VIDEO,
>> -	  .bInterfaceSubClass	= 1,
>> -	  .bInterfaceProtocol	= 0,
>> -	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_STATUS_INTERVAL) },
>>  	/* MSI StarCam 370i */
>>  	{ USB_DEVICE_AND_INTERFACE_INFO(0x1b3b, 0x2951, USB_CLASS_VIDEO, 1, 0),
>>  	  .driver_info		= (kernel_ulong_t)&uvc_quirk_probe_minmax },
>> diff --git a/drivers/media/usb/uvc/uvc_status.c b/drivers/media/usb/uvc/uvc_status.c
>> index 97c939206302..6f8eaecad3dc 100644
>> --- a/drivers/media/usb/uvc/uvc_status.c
>> +++ b/drivers/media/usb/uvc/uvc_status.c
>> @@ -254,6 +254,10 @@ static void uvc_status_complete(struct urb *urb)
>>  
>>  int uvc_status_init(struct uvc_device *dev)
>>  {
>> +	/* Bodelin ProScopeHR */
>> +	static const struct usb_device_id bodelin_proscope = {
>> +		USB_DEVICE_VER(0x19ab, 0x1000, 0, 0x0126)
>> +	};
>>  	struct usb_host_endpoint *ep = dev->int_ep;
>>  	unsigned int pipe;
>>  	int interval;
>> @@ -282,7 +286,8 @@ int uvc_status_init(struct uvc_device *dev)
>>  	 */
>>  	interval = ep->desc.bInterval;
>>  	if (interval > 16 && dev->udev->speed == USB_SPEED_HIGH &&
>> -	    (dev->quirks & UVC_QUIRK_STATUS_INTERVAL))
>> +	    ((dev->quirks & UVC_QUIRK_STATUS_INTERVAL) ||
>> +	      usb_match_one_id(dev->intf, &bodelin_proscope)))
>>  		interval = fls(interval) - 1;
>>  
>>  	usb_fill_int_urb(dev->int_urb, dev->udev, pipe,
> 

