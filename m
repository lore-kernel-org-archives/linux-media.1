Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151719;
	b=mAMnmnJVk/r7ij+AtYtM4+tlGfG7+fw26DLS4d/QNH3vTshQCvYvFWQUavFudaxG7HXv
	 o0m9k+zP7XbBMDhkQzNDtvCFrnBCR2gmlSz7Ff5D4BF2o3goU5/I4gtsOKvDATZY8GoPV
	 ugwFf0bbJI3Q7vya4rQ/WDDDYJowJMxvBCPUHypBi6dlLFv5IyhVrD7+WWqxy6zTSXsOv
	 DGT2SFcoONVDxdww0uEH4Aave6yiVpxS2gYHoKCb4yVo02FHsk0pDQLPhNp1/35fpFSIS
	 eLn79eTBghcyhm8J/chDqnxMtz38ee1jZQCA3KpgdbmZAo/w2hPGjFGh+vtsUTYd/MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151719;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=ydzqsFlB8Ch2gT8wL8apGDi34n2u2IiVGAgbdlYQ8TE=;
	b=WnRxJatR1wQIplH705eV3cmK+bQLzu1MLiJ+Ug2mm6zcXHajuAEEVnTaLFh9UNq0BDtL
	 KE7usZ0hTPgx02IziI0hS3V8vSpXhTGKNz/j34CDwCjTuuNBYNHFg5a5c5ltzLhG7Kme7
	 EJPmouBnafwRzQau82tHUGef/RWkZdzuz6JVliwmRHv3u8dlNSrVb51dBHTu3N/0n3YJY
	 tdFgPLhPKgA536CTc80pPF8vVxSlSGcB2JnQiy+5i/5KqHGoaBC4B4H00D+zDCpqLRfAt
	 nCtuX85MuByi5YD6IMRQn5hF8mfPXNUj8FyQmFy++HfxlM6UvbGobWPIHZJi/x3p4Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b="t5wtA/pl";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bycr+snd;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCEC606A327
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 08:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FCEC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=t5wtA/pl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bycr+snd
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 0FD637A01DA
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 03:48:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Sun, 13 Dec 2026 03:48:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797151717;
	 x=1797238117; bh=ydzqsFlB8Ch2gT8wL8apGDi34n2u2IiVGAgbdlYQ8TE=; b=
	t5wtA/plfaleZTZCqtD3okHuFRINl3HQqJ9grf0Y10N/d700r+s1CzT6OU3U8ZfL
	09V+V02jcNr808yOD5VRoWJj8djlzV9a9Gdvuui0wfZfTZKVekVCYmcdXdBJN18e
	QzCebXX2ocIarRH7t/HcSFo1I1gZQRSJgSrSBzuEyQIfD5J0XXur4SXBf7ly2ea7
	Y2+a8egw7NapuJPbsLSgAze9dyLElcDD93XD0MUACJIL8fLwNJoL8IWh/XE8xjtj
	rCrOOYaHawAlHLnjOFEYR01CiQjtH5xned3t4atlfN4q+aTVnvjTD2lkk7wN1aNB
	3hi/SlfWFINKu1dICIIE0w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797151717; x=
	1797238117; bh=ydzqsFlB8Ch2gT8wL8apGDi34n2u2IiVGAgbdlYQ8TE=; b=b
	ycr+sndbr22XsAfYi9atsprluDX/Zkh0iWtxdikmKOEQfsxutBoe/DCa6AVutu8/
	AYe6kwvDzEgwCZuzR7L1O0yT4LHsNNvNyk00/TEaeBs7niIGX7JQxJ/aN6m/vTXk
	HRSLhVtE0X/hkwPosdfLQdwQMAdceIq8WNtWOu/qMtWy+lKG+Gf3A+O04jyKqfYE
	9xZ211BS+mx8KmSu+0HHDWXt9OsSqo5ra75npQ0xRsEH6gpm0Ma9VC7qZw+HPDTe
	dRYZvoKmCDV6h9/PqSwY6aXzf3U05Rn3+AlJarKQmpBZCsf4IOcJOoQKP+Mge4zd
	W7hFhkjidBkaxbCIN9/5Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797151717; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:yYh4hR24liMlgbIF05yl+S+S5ZE5zjfz+PtFNCnc5hFK2xV
	AMBxNGXVjnJsoJgiPWh8wkQtjrMauAC7icsQZKtn7KaNPqtrt4AwiYdrEh67jKA7
	VJHtsA75UWEJX8ijgoSFP8Pb3kOrRcpbME49UZcHhI4w0bb39XQU0Buvq00879jL
	hclFZqmkktnpZr1PjfRg/DNEoQYLee/2duWBq/sCSE+kiJMuoXwWhpFjD4dij7gE
	iaRi5qYKkc5cOxdj+M8wbgppf5SpNU/GxqWzjmPzG4fMNJjdnhlhR12130NajP89
	9Gg6r3aEHgn1akVt7mpsF+4HX49ppvIjmcs+57A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7U3CVXgej5HkotJd5lRTu63WtTi3rxsqlJA6zdy0jnk=:gVCBwQqq6Gt8l1H/3gy2HWl9+RMg67sgc8ABRT+A9ro=;
X-ME-Sender: <xms:41sea9Ar2viDFGM13_woMQRZVtDdZVIugoYqFZfQfZ5k9CibwQoWXQ>
    <xme:41sea4FuzTMOG5uN3JAJ7EggdvYjn_OZeX2MRgig6FhPiO9QZSL17WMHanvps9WXQ
    tFuD71m_0T7MlZbdTbmPWdhV1U144HpkfKjlATSx3VhKUk-SUnDAfNP>
X-ME-Received: <xmr:41sea9ArUtBEelcKCYuqltKczwsyPS72kTar2YI8cFKey4B_XnF1p74F6APSU0pc2ZVhMLNBxlyFSSG4k3lYury-EcBpP8U>
X-ME-Proxy-Cause: dmFkZTFCG1pQK1W2Nhc9sgYShB24Cy+z1Gk1Ipswcw37cNDxQlg9Izh7aNWNJhFb+cU3kq
    rR9YG0+RPJ7IcqQGcehYG07T2RYI1SG6w54dpoYgpYbTGKQu+y5IHuUPzy8+SZ05TKmmj7
    EprEZZd/D7Imo+oJxyJTza7XH/v6HPVkXDwdfU9zGzxe2Y5gm4sx1DIfGrjejn7rNiduj/
    6H3uGhzMute66wlecETlm5LdXdnnjLJNx1W+tf52wNqDQKYDtCUYoanqf8inASkyX4uRIv
    Z7VHAj+9BA8OfMv7/RJMuIPE3aNWeRbd8BY3g5xsrCoQQfzI5gmTa0Z598q9glj7ZKAvbN
    Y2KjvDDTdOznwWFBaW2GA2uvs+yobTRh5rIwlZZVcXWuVp6KqVAUc+Y3ur5yqZsY8KqBG5
    dijOFfjB8iR8F6yzGJv5Okw813Po+uYphlWtUguRO23EA/RyWHPaK4KcsPbm0K+rvzNULJ
    CC3127JAfEy0m94my5cqahoDO933IYF8HlDXq+zVGr6EYDtZZLbE7yMQI2u/on8eXm6To+
    rfJbKGgdEPD5kLX3r7vhUdzGDQ1uJvKlpg1Fp9IlXH6jQrx3vX64xwWZgeUBLwv9M6SV3Q
    ZchhPzoRM7utvCeh5mff7SOcSat6DDm4zj+gmgumG2halJJ0qrV0T09RxH9Q
X-ME-Proxy: <xmx:41sea-mIjnpSk7z8q_w_mXs7AOGDt-pHNFFWQDnJEG7jFlsT4kRdxA>
    <xmx:41seazN5m96HxJzhHiHDFfRCcpG4ePbDJij9r9N2hXjlwem4v60Rdg>
    <xmx:41seaz_kHEWzRwYgh6Q0gMMtKn19lCa_ICt8PbQaFWBG0JJZPB6yLw>
    <xmx:41sea9ExMgLqp9S8TxJbe1PZ01DfV4ofkkPo0TFFhC_pzVXBoPloLw>
    <xmx:5Vsea8JFoLqALkn1ykJAtEqssQdWgZEt4CsyfAaLPb1v4L-2VveYeoz->
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 03:48:35 -0500 (EST)
Date: Sun, 13 Dec 2026 09:48:33 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH v2] media: rcar-isp: manage the RPP lifetime with devres
Message-ID: <20261213084833.GB3332142@ragnatech.se>
References: <20261211173654.GD2981378@ragnatech.se>
 <20261212100757.2779447-1-haojiang@stu.pku.edu.cn>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261212100757.2779447-1-haojiang@stu.pku.edu.cn>

Hi Hao,

On 2026-12-12 18:07:57 +0800, Hao Jiang wrote:
> risp_remove() destroys the ISP core while its interrupt handler is still
> registered.  risp_core_probe_resources() requests risp_core_irq() for the
> "core" interrupt with devm_request_irq() and IRQF_SHARED, so the action
> stays live until devres_release_all() runs after risp_remove() returns.
> risp_remove() first calls risp_core_remove(), which frees struct rppx1
> through rppx1_destroy(), while risp_core_irq() passes core->rpp to
> rppx1_interrupt() without checking it.  An interrupt delivered in that
> window, from another device sharing the IRQ line or from the
> CONFIG_DEBUG_SHIRQ call in free_irq(), runs rppx1_interrupt() on the
> freed object.
> 
> Manage the RPP lifetime with devres instead of freeing the devm IRQ by
> hand: create core->rpp before requesting the IRQ, register rppx1_destroy()
> and put_device() with devm_add_action_or_reset(), then request the IRQ
> last.  Devres actions run in reverse order, so free_irq() runs before
> rppx1_destroy() and the handler cannot reach the freed RPP.  The manual
> rppx1_destroy()/put_device() calls in risp_core_remove() and in the probe
> error paths are dropped; devm_add_action_or_reset() also releases them if
> probe fails after they have been set up.  The -ENODEV paths for devices
> without an ISP core return before any devres action or IRQ is registered.
> 
> Fixes: af1ffd628adf ("media: rcar-isp: Add Renesas R-Car Image Signal Processor driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Changes in v2:
> - Keep devm_request_irq() and manage the RPP lifetime with devres instead
>   of calling devm_free_irq() manually: rppx1_create() now runs before the
>   IRQ is requested and rppx1_destroy()/put_device() are registered with
>   devm_add_action_or_reset(), so the IRQ action is released before the RPP.
> - Drop the manual rppx1_destroy()/put_device() calls from
>   risp_core_remove() and the probe error paths.
> 
> On the review questions:
> - No interrupt was injected: the report is triggered on a plain rmmod by
>   CONFIG_DEBUG_SHIRQ invoking the shared handler during free_irq().
>   Because the IRQ is registered with IRQF_SHARED, masking the ISP hardware
>   interrupt cannot stop another device on the shared line (or DEBUG_SHIRQ)
>   from invoking risp_core_irq(), and disable_irq() would mask the line for
>   other devices as well.
> - The goal is not to remove devm_ for interrupts; the issue was mixing a
>   devm-managed IRQ with manual teardown of core->rpp.  v2 keeps
>   devm_request_irq() and moves the RPP cleanup into devres so the lifetime
>   order is handled automatically.
> 
> Test notes:
> - QEMU, Linux 7.4.0-rc6, CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y, with a
>   fake R-Car ISP platform device and the unmodified rcar-isp driver.
> - The report is reproduced by a plain rmmod: when free_irq() releases the
>   IRQF_SHARED action, the IRQ core invokes the handler once more, after
>   risp_core_remove() has freed core->rpp.  No interrupt is injected.
> - Without the patch the report appears in 3 of 3 runs.  With this version
>   no KASAN report and no warning appears in 2 of 2 runs; unbind completes
>   and the module unloads normally.
> - The probe error paths and the -ENODEV path for devices without an ISP
>   core have been reviewed; those return before any devres action or IRQ is
>   registered.
> 
> [   10.940934] BUG: KASAN: slab-use-after-free in rppx1_interrupt+0x1e/0xf0 [dct_rpp_x1]
> [   10.940952] Read of size 8 at addr ffff88800c52a008 by task rmmod/91
> [   10.940961] CPU: 0 UID: 0 PID: 91 Comm: rmmod Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy) 
> [   10.940974] Call Trace:
> [   10.940977]  <TASK>
> [   10.941048]  rppx1_interrupt+0x1e/0xf0 [dct_rpp_x1]
> [   10.941060]  risp_core_irq+0xf4/0x260 [rcar_isp]
> [   10.941102]  free_irq+0x34b/0x4c0
> [   10.941109]  release_nodes+0x55/0x90
> [   10.941116]  devres_release_all+0xe7/0x130
> [   10.941141]  device_release_driver_internal+0x255/0x2e0
> 
> [   10.941240] Allocated by task 82:
> [   10.941253]  __kmalloc_cache_noprof+0x235/0x5e0
> [   10.941258]  rppx1_create+0x31/0x690 [dct_rpp_x1]
> [   10.941269]  risp_core_probe+0x2d8/0x590 [rcar_isp]
> [   10.941276]  risp_probe+0x4c4/0x590 [rcar_isp]
> 
> [   10.941362] Freed by task 91:
> [   10.941378]  kfree+0x31f/0x500
> [   10.941381]  risp_core_remove+0x93/0xc0 [rcar_isp]
> [   10.941388]  risp_remove+0x32/0x70 [rcar_isp]
> [   10.941418]  which belongs to the cache kmalloc-2k of size 2048
> [   10.941421]  freed 2048-byte region [ffff88800c52a000, ffff88800c52a800)
> 
>  drivers/media/platform/renesas/rcar-isp/core.c |   54 ++++++++++++++++--------
>  1 file changed, 35 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
> index 586a5adbe..acf3683c7 100644
> --- a/drivers/media/platform/renesas/rcar-isp/core.c
> +++ b/drivers/media/platform/renesas/rcar-isp/core.c
> @@ -781,12 +781,23 @@ int risp_core_registered(struct rcar_isp_core *core, struct v4l2_subdev *sd)
>  	return 0;
>  }
>  
> +static void risp_core_put_vspx(void *data)
> +{
> +	put_device(data);
> +}
> +
> +static void risp_core_destroy_rpp(void *data)
> +{
> +	rppx1_destroy(data);
> +}
> +
>  static int risp_core_probe_resources(struct rcar_isp_core *core,
>  				     struct platform_device *pdev)
>  {
>  	struct platform_device *vspx;
>  	struct device_node *of_vspx;
>  	struct resource *res;
> +	int irq;
>  	int ret;
>  
>  	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "core");
> @@ -798,15 +809,10 @@ static int risp_core_probe_resources(struct rcar_isp_core *core,
>  	if (IS_ERR(core->base))
>  		return PTR_ERR(core->base);
>  
> -	ret = platform_get_irq_byname(pdev, "core");
> -	if (ret < 0)
> +	irq = platform_get_irq_byname(pdev, "core");
> +	if (irq < 0)
>  		return -ENODEV;
>  
> -	ret = devm_request_irq(&pdev->dev, ret, risp_core_irq, IRQF_SHARED,
> -			       KBUILD_MODNAME, core);
> -	if (ret)
> -		return ret;
> -
>  	core->clk = devm_clk_get(&pdev->dev, "core");
>  	if (IS_ERR(core->clk))
>  		return -ENODEV;
> @@ -853,6 +859,23 @@ static int risp_core_probe_resources(struct rcar_isp_core *core,
>  		goto err_put_vspx;
>  	}
>  
> +	ret = devm_add_action_or_reset(&pdev->dev, risp_core_put_vspx,
> +				       &vspx->dev);
> +	if (ret) {
> +		rppx1_destroy(core->rpp);
> +		return ret;
> +	}
> +
> +	ret = devm_add_action_or_reset(&pdev->dev, risp_core_destroy_rpp,
> +				       core->rpp);
> +	if (ret)
> +		return ret;

This is way to complex for the fix, please don't use 
devm_add_action_or_reset().

Nacked-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>

> +
> +	ret = devm_request_irq(&pdev->dev, irq, risp_core_irq, IRQF_SHARED,
> +			       KBUILD_MODNAME, core);
> +	if (ret)
> +		return ret;
> +
>  	return 0;
>  
>  err_put_vspx:
> @@ -877,24 +900,19 @@ int risp_core_probe(struct rcar_isp_core *core, struct platform_device *pdev,
>  
>  	ret = v4l2_device_register(core->dev, &core->v4l2_dev);
>  	if (ret)
> -		goto err_destroy_rpp;
> +		return ret;
>  
>  	ret = risp_core_create_subdev(core);
> -	if (ret)
> -		goto err_unregister_v4l2;
> +	if (ret) {
> +		v4l2_device_unregister(&core->v4l2_dev);
> +		return ret;
> +	}
>  
>  	mutex_init(&core->io_lock);
>  	spin_lock_init(&core->lock);
>  	INIT_LIST_HEAD(&core->risp_jobs);
>  
>  	return 0;
> -
> -err_unregister_v4l2:
> -	v4l2_device_unregister(&core->v4l2_dev);
> -err_destroy_rpp:
> -	rppx1_destroy(core->rpp);
> -	put_device(core->vspx.dev);
> -	return ret;
>  }
>  
>  void risp_core_remove(struct rcar_isp_core *core)
> @@ -911,6 +929,4 @@ void risp_core_remove(struct rcar_isp_core *core)
>  	v4l2_device_unregister(&core->v4l2_dev);
>  
>  	mutex_destroy(&core->io_lock);
> -	rppx1_destroy(core->rpp);
> -	put_device(core->vspx.dev);
>  }
> -- 
> 2.34.1
> 

-- 
Kind Regards,
Niklas Söderlund
