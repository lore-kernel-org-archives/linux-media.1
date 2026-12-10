Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889956;
	b=245Q2+N4ku/a4PzQK0pE5Ih+RVQ5oL48SWmlRtC/sKry6FeH3RI0L1L85vEln4025fZd
	 vl1ZYIsKzITRWyUOBw3tHvooXL0YUMsVNglioayOKJ8POBvuVoDCWhHREzJ/Wqh2U5P9O
	 lFCb+i0GDnl0gCCzAv+I2h+qX/2g6N6Z6rHHSjrcmI7vEQy2jsipAlMdZ/PZ2nnfEGCVY
	 PA6r5RCEIQ8R3ZnAy5v2RWDpW5SxSyy7oFIkNd9liF3QG0Z+q3FDtjCfphwYwe3L4cd9G
	 0kvK4ArDT3ehxWSnXYBlV/1P9hXXBGC/fyI8ovf8mA+L/sppVh5lH/qFZSPdmLNmevw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889956;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=8i7lVM+wYRW5u6OXlC1Xx9Zd5vj7gkltVNCW89qAuq0=;
	b=AB53q3lejc+4BNUIRs3u5Rb2dcjA2xw5YptJMXvC8rn4//KRYmKKirhhHiLWWOSQhfDG
	 VF8C9SivC+PXc28vRipwelGPG6shb82Bvg/qsIz1R8b0qohlRSFLMj95Wwgn+j6qkd2ai
	 OzIuITT1YzMZVAEUfMvaugGJUuivskD5G4Y0ojgA48FBYoA7ZDKoiWxm3jwPiR6p4FMyP
	 DZG5JNM3M8OZd5T17XlA29FkbB7+HaASZcliHdw9WIqcJUw2tY7Eo9mHsTz8HMn+fEvMH
	 jH4lClp2vJt7ltfmuHTFYajlIk4d9HxaL1uMYM73k0nkyLnbEIiWQAAhsgFUhMAHtRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=woasu3OB;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12AA7606A31A;
	Thu, 10 Dec 2026 08:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12AA7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=woasu3OB
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 88306270;
	Thu, 10 Dec 2026 09:03:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796889789;
	bh=hiD0t3nvqpv0ox3i6hzaxlArPs5ddIriqWpfpYIFyfI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=woasu3OBYst2Y4NbKIFDjgbineAeyDz7ENB0PBfUy5Cuq8KbcIKNqAT/Lwr/8woLj
	 nKEJoyLj9kkxXwFVnLbcIcTJJKSR2rB0CWQcBVhkVgWoMREB12baMXcKmwi6BdQt1y
	 pJhwZot1Aa3UxFc3021PrAs9/Uznys61vyLrMWTc=
Date: Thu, 10 Dec 2026 17:05:48 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
	Hans Verkuil <hverkuil@kernel.org>
Subject: Re: [PATCH] media: vpif_display: free channel objects after the IRQ
 is freed
Message-ID: <20261210080548.GA1658621@killaraus.ideasonboard.com>
References: <20261210080045.4187745-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261210080045.4187745-1-yuanfuxie@stu.pku.edu.cn>

On Thu, Dec 10, 2026 at 04:00:43PM +0800, Yuanfu Xie wrote:
> vpif_probe() registers vpif_channel_isr() with devm_request_irq(),
> passing &vpif_obj.dev[res_idx]->channel_id as the dev_id cookie.
> That pointer points into a struct channel_obj allocated with
> kzalloc_obj() by initialize_vpif() and freed by free_vpif_objs(),
> which kfree()s every vpif_obj.dev[i].
> 
> vpif_remove() calls free_vpif_objs() before returning, and the probe
> error path does the same at the vpif_free label.  The devm-allocated
> IRQ action is only released afterwards, when the driver core runs
> devres_release_all() -> free_irq().  With CONFIG_DEBUG_SHIRQ enabled,
> free_irq() invokes the handler once with the dev_id cookie, so
> vpif_channel_isr() reads *(int *)dev_id from memory that
> free_vpif_objs() has already freed.  Every driver unbind takes this
> path; with KASAN it reports a slab-use-after-free:
> 
>   BUG: KASAN: slab-use-after-free in vpif_channel_isr [vpif_display]
>   Read of size 4 at addr ffff8880090206b8 by task rmmod/86
>   Call Trace:
>     vpif_channel_isr [vpif_display]
>     free_irq
>     release_nodes
>     devres_release_all
>     device_unbind_cleanup
>     device_release_driver_internal
>     driver_detach
>     bus_remove_driver
>   Freed by task 86:
>     kfree
>     vpif_remove [vpif_display]
> 
> Fix this by allocating the channel objects with
> devm_kzalloc_obj() in initialize_vpif() instead of kzalloc_obj(),
> so they are released from the same devres list as the IRQ, and by
> dropping free_vpif_objs() and the vpif_free label.  Device-managed
> resources are released in reverse order of registration, so
> free_irq() -- including its DEBUG_SHIRQ synthetic callback -- now
> runs before the channel objects are freed.  The success path is
> unchanged.
> 
> Fixes: 9c63e01e2b67 ("[media] media: davinci: vpif_display: Convert to devm_* api")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on Linux 7.4-rc6 (292ac9b693fa) in QEMU on a debug kernel

NAK. Test it on real hardware.

> config with CONFIG_KASAN, CONFIG_DEBUG_SHIRQ=y, CONFIG_PROVE_LOCKING,
> CONFIG_DEBUG_OBJECTS_TIMERS and CONFIG_DEBUG_OBJECTS_WORK enabled.
> vpif.ko and vpif_display.ko were built unmodified out of tree against
> that tree; a stub module registers a vpif_display platform device with
> platform_data (subdev_count=0) and an IRQ resource so that probe
> succeeds, and another stub module plus a reserved memory page
> (memmap=4K$0x10000000) provides the vpif.ko register window.  The
> free_irq() DEBUG_SHIRQ synthetic callback is synchronous in the rmmod
> thread.  Before the patch, rmmod hit the KASAN slab-use-after-free
> below in 3 out of 3 runs.  With the patched module and an identical
> test setup, probe and rmmod complete and no KASAN or other warning
> appears in 1 out of 1 runs.
> scripts/checkpatch.pl --strict reports no errors or warnings for this
> patch, and the patched module builds and loads.
> 
> A reproducer is available privately on request.
> 
> [    6.677860] BUG: KASAN: slab-use-after-free in vpif_channel_isr+0x1e/0x330 [vpif_display]
> [    6.677866] Read of size 4 at addr ffff8880090206b8 by task rmmod/86
> 	...
> [    6.677877] Call Trace:
> [    6.677916]  vpif_channel_isr+0x1e/0x330 [vpif_display]
> [    6.677920]  free_irq+0x350/0x4c0
> [    6.677926]  release_nodes+0x5a/0x90
> [    6.677930]  devres_release_all+0xec/0x140
> [    6.677942]  device_unbind_cleanup+0x4d/0x120
> [    6.677945]  device_release_driver_internal+0x25a/0x2f0
> [    6.677949]  driver_detach+0x80/0xf0
> [    6.677953]  bus_remove_driver+0xa8/0x110
> [    6.677956]  __do_sys_delete_module+0x25e/0x3b0
> 	...
> [    6.678075] Freed by task 86:
> [    6.678084]  kfree+0x324/0x510
> [    6.678086]  vpif_remove+0x45/0x60 [vpif_display]
> ---
>  .../media/platform/ti/davinci/vpif_display.c  | 34 ++++---------------
>  1 file changed, 7 insertions(+), 27 deletions(-)
> 
> diff --git a/drivers/media/platform/ti/davinci/vpif_display.c b/drivers/media/platform/ti/davinci/vpif_display.c
> index 8bea1de6ccc8..22b4ad8a4370 100644
> --- a/drivers/media/platform/ti/davinci/vpif_display.c
> +++ b/drivers/media/platform/ti/davinci/vpif_display.c
> @@ -1081,37 +1081,20 @@ static const struct v4l2_file_operations vpif_fops = {
>  };
>  
>  /*Configure the channels, buffer sizei, request irq */
> -static int initialize_vpif(void)
> +static int initialize_vpif(struct device *dev)
>  {
> -	int free_channel_objects_index;
> -	int err, i, j;
> +	int i;
>  
>  	/* Allocate memory for six channel objects */
>  	for (i = 0; i < VPIF_DISPLAY_MAX_DEVICES; i++) {
>  		vpif_obj.dev[i] =
> -		    kzalloc_obj(struct channel_obj);
> +			devm_kzalloc_obj(dev, struct channel_obj);
>  		/* If memory allocation fails, return error */
> -		if (!vpif_obj.dev[i]) {
> -			free_channel_objects_index = i;
> -			err = -ENOMEM;
> -			goto vpif_init_free_channel_objects;
> -		}
> +		if (!vpif_obj.dev[i])
> +			return -ENOMEM;
>  	}
>  
>  	return 0;
> -
> -vpif_init_free_channel_objects:
> -	for (j = 0; j < free_channel_objects_index; j++)
> -		kfree(vpif_obj.dev[j]);
> -	return err;
> -}
> -
> -static void free_vpif_objs(void)
> -{
> -	int i;
> -
> -	for (i = 0; i < VPIF_DISPLAY_MAX_DEVICES; i++)
> -		kfree(vpif_obj.dev[i]);
>  }
>  
>  static int vpif_probe_complete(void)
> @@ -1228,7 +1211,7 @@ static int vpif_probe(struct platform_device *pdev)
>  	}
>  
>  	vpif_dev = &pdev->dev;
> -	err = initialize_vpif();
> +	err = initialize_vpif(vpif_dev);
>  
>  	if (err) {
>  		v4l2_err(vpif_dev->driver, "Error initializing vpif\n");
> @@ -1238,7 +1221,7 @@ static int vpif_probe(struct platform_device *pdev)
>  	err = v4l2_device_register(vpif_dev, &vpif_obj.v4l2_dev);
>  	if (err) {
>  		v4l2_err(vpif_dev->driver, "Error registering v4l2 device\n");
> -		goto vpif_free;
> +		return err;
>  	}
>  
>  	do {
> @@ -1298,8 +1281,6 @@ probe_subdev_out:
>  	kfree(vpif_obj.sd);
>  vpif_unregister:
>  	v4l2_device_unregister(&vpif_obj.v4l2_dev);
> -vpif_free:
> -	free_vpif_objs();
>  
>  	return err;
>  }
> @@ -1322,7 +1303,6 @@ static void vpif_remove(struct platform_device *device)
>  		/* Unregister video device */
>  		video_unregister_device(&ch->video_dev);
>  	}
> -	free_vpif_objs();
>  }
>  
>  #ifdef CONFIG_PM_SLEEP

-- 
Regards,

Laurent Pinchart
