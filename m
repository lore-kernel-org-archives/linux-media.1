Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131831;
	b=xTdZThEbserzKuHLoiLCc4hWRtJkinsLtSQe3qDGmnCtLy28+YOpTdjRBKL7z5PX06SO
	 Epx9wodWwHu3hoaM1L7zjbktK2LFZROkZtqG0dHwkDmsE76UhjaMEZdVafGgflN7juidK
	 058EiAxY+d94DCOSXvSjcLtDLyVrpqoi8h+K50/mCnHMR6pasnOzeYmkLU6rps1cRFPPD
	 9HSTV/gyYRk/hOTNnNuxdhIyDuJSy41ajiPzS3xj99vlebI8Bpa+UKxicxtxy1tf4PD7F
	 xHBw3DecNZcNm9h0dgs1af5+/WcBe2uawhZNkBXAy9qLj3jZ4x3j5dYd0ZUwcIUMmrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131831;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=fqz4jWoCo/uhGk3noLk8sGe+tZ+51j89nDPJtAOCWnY=;
	b=lDyXQBAAh8Bxli2/rWxs5HLBRCoxK+G8LZMIIlBmyBkUJsKYh4X8uNubE0SEi3j83l/e
	 UiTT6RnKfqmDbRsgIHonhLe7A3wJNNeN6dmWSG8AvNLu9eVXxYVAW3iq/5lpQwEV8t5u1
	 mi/xmr0iqDlx9sOb7bDA1hSfEXCTvas3rVXVLfrIWv3/idrXjM7U6Ztvcp+g95Zlp0Bia
	 mKH+3eWG+rl76RUsMG67Gr2OGL2OcNk04k0Z0Di0AoT4CdeQt+OZQoQHSaizmZs2F24zB
	 0OGKwPaD5LuzuNOdXO8R261KNYob4dQj1qVxBQJ8w8aJejodoyrXahKSG5jr6BiyYZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0+yDIWE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A28C606A31A;
	Tue,  1 Dec 2026 13:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0+yDIWE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D28C1F0089B;
	Tue,  1 Dec 2026 13:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131830;
	bh=fqz4jWoCo/uhGk3noLk8sGe+tZ+51j89nDPJtAOCWnY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=F0+yDIWEx4fdGGjxCWi8o0NwP3W+KZyXxLFHC0jfPfgA5PPQlYanwehU7Ybzj6BAF
	 bcA2OA2YvwoyE+ZINjXOh8xBDnHbymNg9WdkJ7LupbZWyIrwXuNqR9ScVU5bRi9O3d
	 KgOCD5HGa2Mg+GL2kejQiQEYcEp+EMDAy1PMqvk5KEaNiajHot+eHu6AnzGjpqriq/
	 VufRH9mvYEx9wf2//UK5f1RVFbXG0ijgJ+xHag69ioLtnqTRfAAHIU/HwTJepM1aCJ
	 P1yV5n2aQiqFYPWwmL2WP/1Q6ut84StMrXJdsOYOHdkt9uSUsczZZELLf04e46jOhz
	 byicogFIx2ZKQ==
Message-ID: <7582800a-9da1-48c1-ac14-c50327ed570b@kernel.org>
Date: Tue, 1 Dec 2026 14:30:27 +0100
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
Subject: Re: [PATCH] media: em28xx: check media_device_init() before register
To: Wang Jichen <wangjichen@kaihong.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Cc: syzbot+8769efb8c3d52870334c@syzkaller.appspotmail.com
References: <20261127035024.3598938-1-wangjichen@kaihong.com>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261127035024.3598938-1-wangjichen@kaihong.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 27/11/2026 04:50, Wang Jichen wrote:
> em28xx_init_dev() ignored -ENOMEM from em28xx_media_device_init() while
> em28xx_usb_probe() still called media_device_register(NULL) under
> CONFIG_MEDIA_CONTROLLER.
> 
> Reported-by: syzbot+8769efb8c3d52870334c@syzkaller.appspotmail.com
> Closes: https://syzbot.org/bug?extid=8769efb8c3d52870334c
> Signed-off-by: Wang Jichen <wangjichen@kaihong.com>
> ---
>  drivers/media/usb/em28xx/em28xx-cards.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/media/usb/em28xx/em28xx-cards.c b/drivers/media/usb/em28xx/em28xx-cards.c
> index 8440eafad..8618f4077 100644
> --- a/drivers/media/usb/em28xx/em28xx-cards.c
> +++ b/drivers/media/usb/em28xx/em28xx-cards.c
> @@ -3944,7 +3944,9 @@ static int em28xx_init_dev(struct em28xx *dev, struct usb_device *udev,
>  	else
>  		dev_info(&dev->intf->dev, "chip ID is %s\n", chip_name);
>  
> -	em28xx_media_device_init(dev, udev);
> +	retval = em28xx_media_device_init(dev, udev);
> +	if (retval)
> +		return retval;
>  
>  	if (dev->is_audio_only) {
>  		retval = em28xx_audio_setup(dev);
> @@ -4438,11 +4440,13 @@ static int em28xx_usb_probe(struct usb_interface *intf,
>  	 * topology will likely change after the load of the em28xx subdrivers.
>  	 */
>  #ifdef CONFIG_MEDIA_CONTROLLER
> -	/*
> -	 * No need to check the return value, the device will still be
> -	 * usable without media controller API.
> -	 */
> -	retval = media_device_register(dev->media_dev);
> +	if (dev->media_dev) {
> +		/*
> +		 * media_device_register() may fail; the device remains usable
> +		 * without the media controller API in that case.
> +		 */
> +		media_device_register(dev->media_dev);
> +	}
>  #endif
>  
>  	return 0;

I get this compile warning:

In file included from ./include/media/media-request.h:20,
                 from ./include/media/videobuf2-core.h:20,
                 from ./include/media/videobuf2-v4l2.h:16,
                 from drivers/media/usb/em28xx/em28xx.h:28,
                 from drivers/media/usb/em28xx/em28xx-cards.c:12:
drivers/media/usb/em28xx/em28xx-cards.c: In function ‘em28xx_usb_probe’:
./include/media/media-device.h:291:37: warning: ignoring return value of ‘__media_device_register’ declared with attribute ‘warn_unused_result’ [-Wunused-result]
  291 | #define media_device_register(mdev) __media_device_register(mdev, THIS_MODULE)
      |                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
drivers/media/usb/em28xx/em28xx-cards.c:4459:17: note: in expansion of macro ‘media_device_register’
 4459 |                 media_device_register(dev->media_dev);
      |                 ^~~~~~~~~~~~~~~~~~~~~
./include/media/media-device.h:291:37: warning: ignoring return value of ‘__media_device_register’ declared with attribute ‘warn_unused_result’ [-Wunused-result]

Regards,

	Hans

