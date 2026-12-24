Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111269;
	b=4F5tv7bKmvrmeOxiBeiwIdNPrdGVq2wqtvIBDSCpuKQmWTEeUNNQ5M5D7o13l5OCzti3
	 e3ajmQvpmsWTwdJTfCw2T7Aj6KxaXDPifUTN33eMXls9IeDP/IXZ/p8LrbA7SgshgbIVo
	 /XJhmjOGKHvOUAnzpURGaAIU7WCctvo+X92OkEVS/xWJkL2mV7uDulkyBSS9RNaObN1ru
	 M/Vk6O7ctCQ9Ge2qrV2aMWxhnCTTzBDrGM0RvNv3XWk0fAGpI6rw1woDAKp8uoIFK3QYy
	 tH77Q+BJ3RzDKqK1VNRAF9vrwdxAHtgMlEAIu8xcQplIlllaHt+ByDldaw1nqKaka9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111269;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=avfBidjeKBiiYibOGaxUARwqhOfPvguwyXG1KfNDe7E=;
	b=j3R1DZCsa/xyiScenSPcnr/wd1wH8Ch+TKm2bkSan73qiEm8J1s5pKlRDJ0KTYv1fb+t
	 2Coo0fYt9qZPc4bg+IfhxRO+0xw06vBxzds1ATFcrvGms+ZSgQ/hlh48D56OuS2xhNRrF
	 Axc9zPegOQnRRyFjJd8bz67QfL+bi76YSC4GGisoRAT7ghlnHc+bWFKXe1pdouhGPb53U
	 Kk8+7pKT08lr682yvBvnxiAl5dD5Aecs+IwQ8QWDMJ6Np5/Vu8BVfEuXZqXTem3qEWYOA
	 BnPlf2e3tcDh8feh56Z9lYVttYv64PYYLThFkEERVS29q7Vph+pG1BcLk5OpzfbLDyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jI600cal;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78108606A334;
	Thu, 24 Dec 2026 11:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jI600cal
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60B9B1F000DA;
	Thu, 24 Dec 2026 11:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111269;
	bh=avfBidjeKBiiYibOGaxUARwqhOfPvguwyXG1KfNDe7E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jI600calUk8D1j9MhL2khprE00PDLVlAFBpphRcaSC10KW8/jW8y6Jp9y1E6FL9KK
	 2UoJcXj7zzmD8/IVAuhAxFGvinwsOWbPUs9OIx0OfQkPdl3Y+TqgUyxFA7fzo2roMj
	 cx4o9LB9I+OWSYAhC40uShjBAbg9Oeqzvdalyn4iDqVztc2knQeqP0dWtO0igFcpFG
	 wTRxgCnblb3+9qgL9jO+y2VD/9blIyzjFN2xcdL3lU8NSiqoHd5Isk6Rgds31HuWXb
	 Mc8uxlT77X3hCQDGCoIiPrGIh6lC/Bp/lCeXotZKVgDCpyPWQu2BsuVagZmjHjCh0Z
	 Vezr/k06RSyEA==
Message-ID: <f0dbd9a3-a0fd-428b-92fa-8620e7ddf536@kernel.org>
Date: Thu, 24 Dec 2026 13:21:03 +0200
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
Subject: Re: [PATCH v2 02/14] media: microchip-isc: set SAM9X7 maximum
 resolution per SoC
To: Balakrishnan Sambath <balakrishnan.s@microchip.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 mchehab@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org, robh@kernel.org
References: <20261223130545.696994-1-balakrishnan.s@microchip.com>
 <20261223130555.697160-1-balakrishnan.s@microchip.com>
From: Eugen Hristev <ehristev@kernel.org>
Content-Language: en-US
In-Reply-To: <20261223130555.697160-1-balakrishnan.s@microchip.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 15:05, Balakrishnan Sambath wrote:
> SAM9X7 tops out at 2560x1920, SAMA7G5 at 3264x2464. Take the limits from
> of_device_get_match_data(). of_machine_is_compatible() only checks the
> root node.

My feeling is that in here you are doing more than that, you are adding
support for sam9x7 .
You are only mentioning fixing the maximum resolution, but in fact
adding a new compatible.
Do this in increment steps : prepare the match_data for sama7g5, and
then you can add the new sam9x7 with the new data.


By the way, why do you even write about of_machine_is_compatible() ? is
this function even used in your patch or the driver ?

Eugen

> 
> Co-developed-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@microchip.com>
> Signed-off-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@microchip.com>
> Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
> ---
>  .../microchip/microchip-sama7g5-isc.c         | 29 +++++++++++++++----
>  1 file changed, 24 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
> index 31a5681fadcf..2f4f69b78b5e 100644
> --- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
> +++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
> @@ -35,6 +35,7 @@
>  #include <linux/module.h>
>  #include <linux/mutex.h>
>  #include <linux/of.h>
> +#include <linux/of_device.h>
>  #include <linux/of_graph.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
> @@ -53,8 +54,20 @@
>  #include "microchip-isc-regs.h"
>  #include "microchip-isc.h"
>  
> -#define ISC_SAMA7G5_MAX_SUPPORT_WIDTH   3264
> -#define ISC_SAMA7G5_MAX_SUPPORT_HEIGHT  2464
> +struct isc_xisc_data {
> +	u32 max_width;
> +	u32 max_height;
> +};
> +
> +static const struct isc_xisc_data isc_sama7g5_data = {
> +	.max_width = 3264,
> +	.max_height = 2464,
> +};
> +
> +static const struct isc_xisc_data isc_sam9x7_data = {
> +	.max_width = 2560,
> +	.max_height = 1920,
> +};
>  
>  #define ISC_SAMA7G5_PIPELINE \
>  	(WB_ENABLE | CFA_ENABLE | CC_ENABLE | GAM_ENABLES | CSC_ENABLE | \
> @@ -402,6 +415,7 @@ static int microchip_xisc_probe(struct platform_device *pdev)
>  	struct isc_device *isc;
>  	void __iomem *io_base;
>  	struct isc_subdev_entity *subdev_entity;
> +	const struct isc_xisc_data *data;
>  	int irq;
>  	int ret;
>  	u32 ver;
> @@ -449,8 +463,12 @@ static int microchip_xisc_probe(struct platform_device *pdev)
>  	isc->gamma_table = isc_sama7g5_gamma_table;
>  	isc->gamma_max = 0;
>  
> -	isc->max_width = ISC_SAMA7G5_MAX_SUPPORT_WIDTH;
> -	isc->max_height = ISC_SAMA7G5_MAX_SUPPORT_HEIGHT;
> +	data = of_device_get_match_data(dev);
> +	if (!data)
> +		return dev_err_probe(dev, -ENODEV, "no match data\n");
> +
> +	isc->max_width = data->max_width;
> +	isc->max_height = data->max_height;
>  
>  	isc->config_dpc = isc_sama7g5_config_dpc;
>  	isc->config_csc = isc_sama7g5_config_csc;
> @@ -625,7 +643,8 @@ static const struct dev_pm_ops microchip_xisc_dev_pm_ops = {
>  
>  #if IS_ENABLED(CONFIG_OF)
>  static const struct of_device_id microchip_xisc_of_match[] = {
> -	{ .compatible = "microchip,sama7g5-isc" },
> +	{ .compatible = "microchip,sama7g5-isc", .data = &isc_sama7g5_data },
> +	{ .compatible = "microchip,sam9x7-isc", .data = &isc_sam9x7_data },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(of, microchip_xisc_of_match);

