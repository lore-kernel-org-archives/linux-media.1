Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303685;
	b=vnxVs9wkFB8TsGdQkU1EP/OiNDmlidEZgdXtFTrBb+yyXm8QaeIfJNK9lazOuT/04ShN
	 pdlJbAiwz9VnEPBbPc3r2lqhv179scOZhekUqpYa8CKnIgxtyGJe2bIV+Vquyg493s1Zv
	 a7rAyHapE1RfRuZUEfKXxcy+mtSRpctlAWVf2M+YnOqW90J/wLg6smOdEXd+RqkBqeo9b
	 EJVyRwLxHLyWhich4xR8yHXFPx1jthk+McaeoUTsRb7JoP5QifHkrSTvwndn8ic5A17mO
	 8qROqw5vWbXF8cdCx0xRDU/mD2ecwVopi0b4Z/TNCTjjN53AJBBWIxL48NW1QmeliGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303685;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=mMBPmxXp+AnybQadGDuGhBbv13j1ZM1noq3PwK0tMfo=;
	b=e+AhNMdP0EMiHFGMf2OFNpX99r71ng9OY4ErnL7YvQ8UvAWQqJ3soSIbz9/kFca5ebwe
	 pdCrUEjfKwi9f/8coYzo3KmP16sn/7r+VAZA/C3Z1s0asbxrFHI7l5QmMtSLY226PI5of
	 AOhx74ffk5nNS9eAaCZKbfrU0BLWNCjdQsopSxhX2PSbKhxtLveq15kccD+C0Cl+glWAa
	 C58YXpdctH73q5p8+/naoVUgr3Mo5cSu3g7HdJ/v26EXb4yL5Z8W5nf9RfzLO4uMtEbay
	 58eulYz3IHlYF8ArWurAuuPAFKEfutqD1Wao4mi9nv6VBeiTRzyhTfNUGETQcVWyOBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b="vyIZs/HS";
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEB3606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 13:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BEB3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=vyIZs/HS
Received: from killaraus.ideasonboard.com (p773008-ipoe.ipoe.ocn.ne.jp [153.242.130.7])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id B1DA982A;
	Thu,  3 Dec 2026 14:12:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796303523;
	bh=VWkBFd46tU3axrpeztFR4CKbiej04fk+BVM3RsBk7KI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=vyIZs/HSqj4icvTCDKk40ksSXM9uIHVzqsHjyBpfSGSSQ+lX024WRQ+AHat5myUy5
	 xx0c7XAVZ94t9pF1N/v2qNoxVAWWKUD4u+DjXl2LeCaR+Q3bFmCx/PEJUPof3IoSZH
	 dxQ/Cs1hHhUqVUG2RmkPilAPkU5d4WK/xihC+bjg=
Date: Thu, 3 Dec 2026 22:14:38 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: maintainers@bluecherrydvr.com, ismael@iodev.co.uk, mchehab@kernel.org,
	ribalda@chromium.org, hverkuil@kernel.org,
	linux-media@vger.kernel.org, sakari.ailus@linux.intel.com
Subject: Re: [PATCH 2/2] media: omap3isp: Fix potential use-after-free of IRQ
 data
Message-ID: <20261203131438.GA575190@killaraus.ideasonboard.com>
References: <20261203120005.2319481-1-liguangshuo@mail.sdu.edu.cn>
 <20261203120005.2319481-3-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261203120005.2319481-3-liguangshuo@mail.sdu.edu.cn>

On Thu, Dec 03, 2026 at 08:00:05PM +0800, Guangshuo Li wrote:
> The shared ISP IRQ remains registered until devres cleanup, after
> remove or probe failure has disabled the clocks and freed isp. The
> handler can still be invoked by another device on the shared IRQ.
> 
> Manage the IRQ explicitly and release it before module cleanup, clock
> shutdown and freeing the ISP state.

Please explain how you've tested this patch.

> Fixes: cf2b4cf661bd ("[media] omap3isp: Use devm_* managed functions")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/media/platform/ti/omap3isp/isp.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/platform/ti/omap3isp/isp.c b/drivers/media/platform/ti/omap3isp/isp.c
> index 8214f8ef2da8..4824b586c34c 100644
> --- a/drivers/media/platform/ti/omap3isp/isp.c
> +++ b/drivers/media/platform/ti/omap3isp/isp.c
> @@ -1974,6 +1974,7 @@ static void isp_remove(struct platform_device *pdev)
>  	v4l2_async_nf_unregister(&isp->notifier);
>  	v4l2_async_nf_cleanup(&isp->notifier);
>  	isp_unregister_entities(isp);
> +	free_irq(isp->irq_num, isp);
>  	isp_cleanup_modules(isp);
>  	isp_xclk_cleanup(isp);
>  
> @@ -2362,8 +2363,7 @@ static int isp_probe(struct platform_device *pdev)
>  		goto error_iommu;
>  	isp->irq_num = ret;
>  
> -	if (devm_request_irq(isp->dev, isp->irq_num, isp_isr, IRQF_SHARED,
> -			     "OMAP3 ISP", isp)) {
> +	if (request_irq(isp->irq_num, isp_isr, IRQF_SHARED, "OMAP3 ISP", isp)) {
>  		dev_err(isp->dev, "Unable to request IRQ\n");
>  		ret = -EINVAL;
>  		goto error_iommu;
> @@ -2372,7 +2372,7 @@ static int isp_probe(struct platform_device *pdev)
>  	/* Entities */
>  	ret = isp_initialize_modules(isp);
>  	if (ret < 0)
> -		goto error_iommu;
> +		goto error_irq;
>  
>  	ret = isp_register_entities(isp);
>  	if (ret < 0)
> @@ -2403,7 +2403,11 @@ static int isp_probe(struct platform_device *pdev)
>  	v4l2_async_nf_cleanup(&isp->notifier);
>  	isp_unregister_entities(isp);
>  error_modules:
> +	free_irq(isp->irq_num, isp);
>  	isp_cleanup_modules(isp);
> +	goto error_iommu;
> +error_irq:
> +	free_irq(isp->irq_num, isp);
>  error_iommu:
>  	isp_detach_iommu(isp);
>  error_isp:

-- 
Regards,

Laurent Pinchart
