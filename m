Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.243.27.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507855;
	b=ntZAUPVzLAWHejb1aanX1+ti9aPQ5zxCIKj79GfY7Q5if99+2QiHJTfmjzwDQydqj5Xh
	 kOVmeN2tAOhfX12MnxrEvrUNqqSEWnnWhI9fuhgZmsqRcb02qphcHb8rGh/TDWquox/2Z
	 9jGMPxlB6vQYrXRzN7G5bCkReIEF2eawtdv/e/2qD1kY7MNVGGqDKaxNw2YwlYLpFmIHF
	 3GYdqT1bK3xv7YFUCD3Q1thLXlgbYQllt9+zyR597n3tlf+SjbISnHHOpV6fCxjeYMPet
	 DMxm9VoFDLoucKyyh1n1HQ4y3bR1aCX9EpWcgcA5aATbyImXPZ/+LUP9ZsQvGPcV8GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507855;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=q8Rx/CB5bZ74U8lXjmAfcHZy+EdBTd+FBdM2ATYh1GQ=;
	b=3iEPPFKnmgZVdXgfdZuJPIYoAogy60OVfAx0LVEeRWXGHWndUE8Cx3JXCl5tmQ9NCHMK
	 jXU2uZS7PzxNiOfe4Vn28tjkjjggCGKGa6JDA0ujnB64j1S20acGNEebGmn6rW8EUiwfa
	 efvPAC6n/LtputXwEjmYq3+oCiElAdBm92yz2M4Db3Jpu6o+MVJrvGBDc0V2dOIhUm0P3
	 VZcojbw8LJeSd3Ct9lc1aQNuDQlFhUYpLlMgHY+iuCL41Txb5hubWuoBnJYuLr7UD2RFb
	 Q4AyLM//pU4yIKBccPVU1Agmpf1XIGmQWBRzrXAnBLSu9oBv8l2/q3x+oTHNFsHLGCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mess.org;
	spf=pass smtp.mailfrom=mess.org;
	dkim=pass header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=oeib94F4;
	arc=none smtp.remote-ip=92.243.27.206
Received: from extorris.mess.org (extorris.mess.org [92.243.27.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA29606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 11:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mess.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mess.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=oeib94F4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mess.org; s=2020;
	t=1797507846; bh=TzRx64q7XarKilnRIcjO34eHEYSYLoPQNSQCvO6Ch9I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=oeib94F4Veht/jwPWV3OuzLyzC6vs3u74ZyBNQ1GyJ5HRo3uU/3hkxGoO517oq9od
	 Cz+1GeO339mPTi0grauuqxsAYfldSvoh0SF0qUQIFNcPTk+S9DF/w0++8kqB1fdRvX
	 wuXfv6tNM+KXsN9DMHRSJo+q+k21JeSzSW++rjxWsa6CZRc12bPxk/Wj8NuuOontON
	 s9eli3kNX6XTHbbC0DG3Vg1m791/4QazEPeWpJF6Flz8sXtn4/8vT0UMFRe0OaUSVy
	 uYdFXI+951u4gyJCYZ5pUoLV2mGdxZ9XaFRFTPNlovWjge9kE3d+IJeDrNXROxEY37
	 GqJYAzNOIOdhQ==
Received: by extorris.mess.org (Postfix, from userid 1001)
	id E95D2409E1; Thu, 17 Dec 2026 11:44:06 +0000 (GMT)
Date: Thu, 17 Dec 2026 11:44:06 +0000
From: Sean Young <sean@mess.org>
To: Yao Yiqi <yaoyiqi3@huawei.com>
Cc: mchehab@kernel.org, hverkuil+cisco@kernel.org,
	linux-media@vger.kernel.org, tanghui20@huawei.com,
	yusongping@huawei.com
Subject: Re: [PATCH] media: rc: Don't free rc_map for IR raw TX devices
Message-ID: <ayPLBj6FgdSJzfXa@extorris.mess.org>
References: <20261217082511.1625284-1-yaoyiqi3@huawei.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217082511.1625284-1-yaoyiqi3@huawei.com>

On Thu, Dec 17, 2026 at 08:25:11AM +0000, Yao Yiqi wrote:
> ir_free_table() takes rc_map->lock, but rc_map->lock is only
> initialized in rc_allocate_device() for non-TX devices. Commit
> ab9567336171 ("media: rc: Add missing locking for keymap") added
> the spinlock to ir_free_table() and skipped the call for TX devices
> in rc_register_device(), but rc_unregister_device() still calls
> rc_free_rx_device() which unconditionally calls ir_free_table().
> This results in taking an uninitialized spinlock when an IR raw TX
> device is removed.

This should already be fixed in

https://gitlab.freedesktop.org/linux-media/media-committers/-/commit/d436c7f8ea273f01ec8d11648700f8103aeae27b

> 
> Skip ir_free_table() for TX devices in rc_free_rx_device() as well,
> matching the check in rc_register_device() and the original intent
> that TX devices don't use rc_map.
> 
> Fixes: ab9567336171e4 ("media: rc: Add missing locking for keymap")
> Signed-off-by: Yao Yiqi <yaoyiqi3@huawei.com>
> ---
>  drivers/media/rc/rc-main.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/rc/rc-main.c b/drivers/media/rc/rc-main.c
> index 4bf645ac8d7b..268a39d5b4b7 100644
> --- a/drivers/media/rc/rc-main.c
> +++ b/drivers/media/rc/rc-main.c
> @@ -1933,7 +1933,8 @@ static void rc_free_rx_device(struct rc_dev *dev)

Why should rc_free_rx_device() be called for tx-only devices?

>  	if (dev->input_dev)
>  		input_unregister_device(dev->input_dev);
>  
> -	ir_free_table(&dev->rc_map);
> +	if (dev->driver_type != RC_DRIVER_IR_RAW_TX)
> +		ir_free_table(&dev->rc_map);
>  }
>  
>  int rc_register_device(struct rc_dev *dev)
> -- 
> 2.34.1
