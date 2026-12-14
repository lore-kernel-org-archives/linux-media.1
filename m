Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251583;
	b=Kiv2Teda4NNIeCoCSUVpNQvRaKUmYqu9tSOYLvs155dAl2xgCV4vGTI4e3u6M3GhWZJW
	 0Q6fEpR7abihUpyJHxWBw8EgpqCvaVCavb8LbZWgtO4u/t7lxbKiXwRSM8b4esdT8Wsv8
	 T12piCMICDnsqxS8tcgZqGE4TWsPFh7wkaNKQWdPnLVj2KOxHTYCCimqZQ+DM3Mg0uOpA
	 LYEXIjRQ1I8PXVxKIdwgO1zAwGyAa8r+udD1mYH1kc/aXdblUqxd/3OcHeT3tcPeszpRy
	 mniIMClw0FWehiuzLIKVALoa/aaciV7aklvlkP1ZHwML7mOT32CHx2iWAhEKQjnY5Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251583;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=y2X/3sRrd455iCp2XMMKK3/q1WP+Dy49PcPWOjlIQ+M=;
	b=4Pl8wNTlzVneMQ7HrxFstN7xXT08Jevss2jppfUiSXQlJasLRa0c273fUxdLp8Td6Tix
	 ThfhEa/Uw69TaMidpeuSugkPwABotGDiFkCbzilV/9EW6UZOR+HO/eFTfo93VU09glyec
	 pLCjyNEs22Htoz3MdmIY1bN1wP8SEp/yBV10rbn1JSeP92NGgOASUBj2qFACsAlOB20CM
	 f5yi6NXQ6cFKeXlcYCKcoRR8I2l7NVYlS+xqihc0pH79/90yUbi8wF/L5m5vdIPLpSZXt
	 Zg24GRsLW8VKjwDFG0W6f1uW9lHwZSFkyRfnbHnrY9ZcBnJuqIjg8pr2tOM0v2cvLTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJlyOm93;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34DD606A31D;
	Mon, 14 Dec 2026 12:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJlyOm93
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3B01F00936;
	Mon, 14 Dec 2026 12:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251583;
	bh=y2X/3sRrd455iCp2XMMKK3/q1WP+Dy49PcPWOjlIQ+M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZJlyOm93mvbDCqxPoqogxls5Rgdp5B1VgIA26mz1drwBip2WrCvhac3Dh9asnoLRu
	 RFZ6nui4IDt2qRbD7ZcnSo3x7fGCztuW5/LgYjATsZsmP5Bf17YCQ0z/xNM89v4HGs
	 V8HilSXMX9KDpPFNHf1FMLz4eRg+/fUISn2PiFA9JLSjddMKLWSg4Hw4hVubGutY1q
	 uQvoQgxxFkUw9g/N6WIBunk+qKabBKm9EzQ30gSHEbscwDwb1jM/72F5qGsBc1qBDP
	 JN6LE97H8SBiY7r8hP5niXlt4uEBwPWJm4IMSHeX9UFlhZU+yxdmP8u03AoQOEDn0F
	 AX2S0QTYpnywQ==
Message-ID: <03efcee9-608b-4609-8491-5bdd38cdc035@kernel.org>
Date: Mon, 14 Dec 2026 13:33:00 +0100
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
Subject: Re: [PATCH v3 2/2] media: uvcvideo: Use wait queue for metadata
 streamoff
To: Ricardo Ribalda <ribalda@chromium.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Guennadi Liakhovetski <guennadi.liakhovetski@intel.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261124-uvc-racemeta-v3-0-f82822cbadb3@chromium.org>
 <20261124-uvc-racemeta-v3-2-f82822cbadb3@chromium.org>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261124-uvc-racemeta-v3-2-f82822cbadb3@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 24-Nov-26 13:06, Ricardo Ribalda wrote:
> We are now using a schedule()/loop to wait for in-flight buffers. This
> works, but it is not beautiful. Instead we can use wait queues.
> 
> Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>

This requires a wake_up() call per complete urb and wake_up()
takes another spin_lock.

We could use the spin_lock inside the wait-queue-head to avoid
this and then use wake_up_locked() but I'm not sure what to do
with the wait_event_lock_irq() in that case. I'm not sure if
wait_event_lock_irq() is ok with unlocking its own lock...

Given that this race should be very rare I think that the original
fix with the schedule() is fine.

I'm not a fan of this fix as is because of the extra spinlock taken +
released per URB completion.

Regards,

Hans




> ---
>  drivers/media/usb/uvc/uvc_queue.c | 7 ++-----
>  drivers/media/usb/uvc/uvc_video.c | 2 ++
>  drivers/media/usb/uvc/uvcvideo.h  | 1 +
>  3 files changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/usb/uvc/uvc_queue.c b/drivers/media/usb/uvc/uvc_queue.c
> index 844e9baa8066..f44b740cfe55 100644
> --- a/drivers/media/usb/uvc/uvc_queue.c
> +++ b/drivers/media/usb/uvc/uvc_queue.c
> @@ -229,11 +229,8 @@ static void uvc_stop_streaming_meta(struct vb2_queue *vq)
>  
>  	spin_lock_irq(&stream->meta.irqlock);
>  	stream->meta.streaming = false;
> -	while (stream->meta.in_flight) {
> -		spin_unlock_irq(&stream->meta.irqlock);
> -		schedule();
> -		spin_lock_irq(&stream->meta.irqlock);
> -	}
> +	wait_event_lock_irq(stream->meta.wq, !stream->meta.in_flight,
> +			    stream->meta.irqlock);
>  	spin_unlock_irq(&stream->meta.irqlock);
>  
>  	uvc_queue_return_buffers(queue, UVC_BUF_STATE_ERROR);
> diff --git a/drivers/media/usb/uvc/uvc_video.c b/drivers/media/usb/uvc/uvc_video.c
> index 5de7f215ee28..fe163edfc0b2 100644
> --- a/drivers/media/usb/uvc/uvc_video.c
> +++ b/drivers/media/usb/uvc/uvc_video.c
> @@ -1802,6 +1802,7 @@ static void uvc_video_complete(struct urb *urb)
>  		scoped_guard(spinlock_irqsave, &stream->meta.irqlock) {
>  			stream->meta.in_flight = false;
>  		}
> +		wake_up(&stream->meta.wq);
>  	}
>  
>  	/* If no async work is needed, resubmit the URB immediately. */
> @@ -2355,6 +2356,7 @@ int uvc_video_init(struct uvc_streaming *stream)
>  		INIT_WORK(&uvc_urb->work, uvc_video_copy_data_work);
>  
>  	spin_lock_init(&stream->meta.irqlock);
> +	init_waitqueue_head(&stream->meta.wq);
>  
>  	return 0;
>  }
> diff --git a/drivers/media/usb/uvc/uvcvideo.h b/drivers/media/usb/uvc/uvcvideo.h
> index 26d4461f2774..785473928760 100644
> --- a/drivers/media/usb/uvc/uvcvideo.h
> +++ b/drivers/media/usb/uvc/uvcvideo.h
> @@ -486,6 +486,7 @@ struct uvc_streaming {
>  		bool in_flight;
>  		bool streaming;
>  		spinlock_t irqlock; /* Protects in_flight and streaming. */
> +		wait_queue_head_t wq;
>  	} meta;
>  
>  	/* Context data used by the bulk completion handler. */
> 

