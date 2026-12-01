Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131511;
	b=5VRRPMVSz5GfecOR8yRZ8bnrkAKBFWxFClczSm6ordY+Mkl0DYcBNFcHicA6N+7E/l8Z
	 oPlAVS1puBQnrEcOjYfUXz2Z/dFZsIsQjLLXE8rwL0yv8aMOoSZbYbgV2tAMN0xMdGYum
	 HAHGUuM07Y9j5HcWNY4obCw5jtn5bhX3/ZyT/PKs1zrsktDZN4lxL30Fm/wbccklGQM6H
	 pkHugdpnhVDp97SXj6rDZYLGM6v8kxuS8i0H+FVitREEq4fvGlHNwrUiOkqDGRUaSpf8I
	 BjYyjTFFn2+KHifoFtDVGMqzCOVRppFq4tr7qmrmv+euyNlAedArmXnVpREhfZfwdPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131511;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LXQZ+uVbc92qm+nT6fA5mtwLJH62ZEgq2ukBGbKvg6w=;
	b=JP7tLITsdQCxMyhllQTp+mIE8X1ex4q93uZ2m3U29F6JkU48SC8Lnuq/gAxN6RNTSAE0
	 vnhzUFMhlipv00I2qE8uJwQ5lt6ctoBs61HSIrP6xDIHUKAPaNPCfQDU/cZ2AoVjbXVEK
	 w4N5Vsc6rV6EBtLfr2QyuPxBJwjjBP1qwwXAEuiji+dNaSsHRwpTCv13u3+g4AYMnDGIF
	 oX7Q2hh3n78aSZkNazcxRPohythpPdZTcagSpNRtL7lc9E9HmSCGD+4Tk3ytBMubG4GoW
	 xvbZsZQaO3eGQJCfFf23k2lVsmNYnFArTOb1NuLiBkLj7v0crIQQ9RYAVpVjVB49Fyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrrRRPD0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732A4606A32D
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 13:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrrRRPD0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0A291F00927;
	Tue,  1 Dec 2026 13:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131511;
	bh=LXQZ+uVbc92qm+nT6fA5mtwLJH62ZEgq2ukBGbKvg6w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GrrRRPD0l3p/o8z+iJ0Wk1u1Kn4X18rIKParqftiYtcUO5UfHntIBal9Os+NkEVpZ
	 mJCefZDMdr0Ym4jjhcd3BQ+adBgd0082PhGdGCA5YPQL+kJfCQso/h9jPd+Oe9N8ZH
	 7BRj81J6eW8gwHN2EET60WAHRaTaXgmpD0DISG9HVe00Dskp/Z5CwmIPrQeH9xoKR9
	 DK0BO/DZFGiEH3eGRrZ35mOofkPZbb6oBHiZivj+Nts3aQ+TAUXA10AGxOisGuGg3T
	 ewUuMtP12/dB4pUHUu+WYYZjnrchM53L2c6pkWdFk3PBWLDS6M5l/DjIzl70RFtLdg
	 DGWKkBGvmwxXg==
Message-ID: <6fc9b497-3fc1-4309-a6b0-97be807080cd@kernel.org>
Date: Tue, 1 Dec 2026 14:25:08 +0100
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
Subject: Re: [PATCH v4 1/1] media: v4l2-subdev: match secondary fwnode in
 1-to-1 pad lookup
To: vunny.sodhi@intel.com, linux-media@vger.kernel.org
Cc: sakari.ailus@linux.intel.com, chang.ching.yew@intel.com,
 kris.pan@intel.com
References: <20261201074024.2853606-1-vunny.sodhi@intel.com>
 <20261201093412.2927187-1-vunny.sodhi@intel.com>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261201093412.2927187-1-vunny.sodhi@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 01/12/2026 10:34, vunny.sodhi@intel.com wrote:
> From: Khai Wen Ng <khai.wen.ng@intel.com>
> 
> v4l2_subdev_get_fwnode_pad_1_to_1() only matches the endpoint's
> port-parent fwnode against the subdev device's primary fwnode. When the
> subdev's fwnode has a secondary fwnode (e.g. a software node attached to
> an ACPI device), the port parent may be that secondary node and the
> lookup fails with -ENXIO.
> 
> Also match the port-parent fwnode against sd->fwnode->secondary, with
> NULL checks before dereferencing.
> 
> Signed-off-by: Khai Wen Ng <khai.wen.ng@intel.com>
> Co-developed-by: Yew, Chang Ching <chang.ching.yew@intel.com>
> Signed-off-by: Yew, Chang Ching <chang.ching.yew@intel.com>
> Co-developed-by: Sodhi, Vunny <vunny.sodhi@intel.com>
> Signed-off-by: Sodhi, Vunny <vunny.sodhi@intel.com>

Reviewed-by: Hans Verkuil <hverkuil+cisco@kernel.org>

Regards,

	Hans

> ---
>  drivers/media/v4l2-core/v4l2-subdev.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
> index ca77aebcd8fe..d914f6df96e2 100644
> --- a/drivers/media/v4l2-core/v4l2-subdev.c
> +++ b/drivers/media/v4l2-core/v4l2-subdev.c
> @@ -1317,6 +1317,10 @@ int v4l2_subdev_get_fwnode_pad_1_to_1(struct media_entity *entity,
>  	if (device_match_fwnode(sd->dev, fwnode))
>  		return endpoint->port;
>  
> +	if (sd->fwnode && sd->fwnode->secondary &&
> +	    sd->fwnode->secondary == fwnode)
> +		return endpoint->port;
> +
>  	return -ENXIO;
>  }
>  EXPORT_SYMBOL_GPL(v4l2_subdev_get_fwnode_pad_1_to_1);

