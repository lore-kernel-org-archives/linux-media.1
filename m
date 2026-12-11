Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010618;
	b=Z0VclA204RvO6/dmbdq0L6DQd7tGJF1FLvcWSbrHd9tQPRU9BrYk43qG65+n7Cr/OWuD
	 WgEuSHt3gaYP4Vv6xSM54X+Cem5RZU4Bj8wY2cVzQzKDBsmXsc/6MPUUPAX8d6PPzimxz
	 EAX8o+gbk4xwCXvGKiBs8uQ/mJwP+pb1LpJRDsGMduv/9MZOx/x3kr47p91FjjJorg1Bd
	 FWLMfLn6MMYNdVr+QwNzV+8XHIsTCf4UWGf3aQgtVoahb1p8ZNooOH7DLCKHAYNcTO/Rs
	 y8uJDe6nJU8o9/uweiDq1Xnsvxidj3Z7ONwZjdEaIoVmOdFK8SRZ3zPNbC24oTMGEpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010618;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=hONJh0NnPJNkdKM6F6Ika/yUaNQvCg2wXyLnsfI2y84=;
	b=fpYpaotxUznBciQEZ4agqLywGqBtyQyS/eP/6wF9Bm3UAPLTU1bABTs8K7OANhkJW0db
	 aoR5FyZnoVI8ywt9i8LpnSV+/4rg15U4IAXTIe9MQ6A8XjeZzTnMuEClgQChcwx3XtTbU
	 QLjoSWZCT46ZHGrPKMNCuwSIEF0C5arH3bEFlVwC0f1MF51dZEcc4l1O+D7D0f/cmgAUr
	 /4yW55nlXQ8GCpVDmzqkzLy5EZgZeceIxqp4TQbKAVbmZJDCbWkiMbP2IsK5ih9Kx3IRI
	 KTzQkjgU5aHo8oC+Seq8BDkVA0G3OQYjimu0tC2gbHLLhZE7mQbAeDs/3u3dGqff54Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=uUHGGgZ1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=i7dLUzLi;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE87606A31A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 17:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=uUHGGgZ1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=i7dLUzLi
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id CA34CEC0435
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 12:36:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 11 Dec 2026 12:36:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797010616;
	 x=1797097016; bh=hONJh0NnPJNkdKM6F6Ika/yUaNQvCg2wXyLnsfI2y84=; b=
	uUHGGgZ1oQZi3q7Xzx8idtguNpMPKpkMjOV4L/wpBETFRxve27U9HatdJtsm0WG0
	/Gz3IumqPCyg2cDRmq1jPQ2ItmuC9zqu9XcW7+b9IUqfvoK2pxtTyzDOKFKy+gq7
	sQTqCD8nDIrbELVX6j55G2IL7xcqCOYhuGv8obyxyq+Jbt43Jh23OSG1rwTyarYM
	Q7oG2GFoB1fhzoU/sgAxmHp63lOm+4ysngZwZHlx9jXZcPZXeq6Bg/n7gdQesP9U
	cHTneTWm4Ci+kRHCaJxwBCwmKdhiAGGnY78in9dpiI7fpH/PILlCRquzKj6btHZC
	83iXby6x1Ql5e3diqqUaPA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797010616; x=
	1797097016; bh=hONJh0NnPJNkdKM6F6Ika/yUaNQvCg2wXyLnsfI2y84=; b=i
	7dLUzLixFSjYrPHzHPoK06gGPYe08GSN3llJJNc75rsHupXkfxaM76RiOkOSyvwu
	XVJba9LUpIW3TGJyBF16KdQ9YHhw4MnvEb51JDkT1pkUJ+t+UbfnOMVCiblePsgX
	knjNBKgExB7JoEMDYdLoJmoFSXw06su5nyxg/bxCjt/8jnkLZqvTBxeINmvBG/M2
	brSUXn+4SrEHYBi86vZ4ofVtuknQ+lT07VfeuQ3tlp+R/0YygkT2lykKRNd6M/od
	n1u/KBpUi7KqukgT/3drxEwJBWZIsQXJOZwsjHqOj0FAAXCCFdLghJmIBPgDeWbq
	Ql8DT+bRir8CUVVYlE02w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797010616; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:GfLegYu3pRVHjQdPqSjB7HtSNWFRVT6/xwp3z+FoNRsxy7i
	4TKJdmHV9bUOUOwdcwn20N72xbMCyF1BFChbrwALWBngTiSb/yF15RoTSXZGTbJ0
	H89Trc1eLFuZU6nDEyvIku2xAny887MaMRaZi/yPOE8FoJX93+KKMoz7NtvS19XJ
	V4p/3m4e7WvGRtqWfNh3c3wI4H/be9MWOwV/4RUf08ZqwGlMdjneXXYZGYgc/tdO
	Asr7XU4CDCaJqlmSyH796Fj5TMrEudqLVlGZ9jBG3cUE0gVozhIxg7xZDdTrRDnn
	3+pjB32P/+hjKw200QwUbKImUutj0X1jsU+nn+w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:A/bnhA3TUE+GAgvoEdMV3spPVPxViX/IjyYJtACAO9M=:7lUsgEdai+MiNIyrIycaVoD4YahtqzvaUqpeRdVCCHo=;
X-ME-Sender: <xms:uDQca4vvix-7YvVMVGc-06WnWFFhNPR8Huhq9MP8AD4UnI8DJcjAjQ>
    <xme:uDQcayDHu_1igmeB7u9CksOKXgaxY2fac9tl5oZab-T5Mse1U0s5klfj5xwB8c8sO
    deejBek1KoZuXcudP5ZSDlL51Wlxc8EOg3Mpps4Fl-rInCP7W7DVb8>
X-ME-Received: <xmr:uDQca4PBAINcV2Vwdgz-fLuihYU5K1XT-3MuWRuCpiOugl_Ot2qhjaoytMyL8MVWGbzor3DZ2M2m9chlPaQ4j3htzOfyXp8>
X-ME-Proxy-Cause: dmFkZTG2+JxG7VGtoIW/xy+tjI6JP8jBl5fzFAA7isuIYcMM9Ia9w/CNHrybqRY2s5VUIt
    fcj6MgXyur71TfgNnUPmlgrKe4vet0nkH9SHSoB99KvvwypiTWy240Zulvl1/nnkeMi3De
    Dui/njrmXz7Ni5m7iuhuyvg5YnuHI+kguF+dTJ75SrhfW8GjQzLbzC64tqIlOvqmfJ71/q
    eFVidYDhkz34EwIirCAk0iVxPxM43RKKn8J/aZpYWNM4N7G2BAPbNjZEyf5U6HtuPXQEiL
    Jxun02VtdsapCPvaP7PYfEDpaFd0dlscTS0Yns5gVNgtHB1YwIMb/bxyoh+Xlzq3MSSGpd
    5dndR+gN2tj5Pi4IBaMPci21HpbGB0quy+igMlQiGVCZTOAi1yDdXFmylIyPUoC2/EhD9W
    c6uERts3WQFHFrAxtJHqHYY4Bz4jmQiOymTM8vRJ3ovx8bsoxJdW2ux4g1KYHks4jPWXMp
    5b8G5DaK+GQO06j0n6dap5w+zP59TkOIqS573YAAO3JijmxCCoK6WsWZijjxOpYCeiUis6
    xFnQ835EYIF4DzWaGvsDxAutc390o/0kmB+sRuCjo3GYf0dfjGCqUuceSPtw1RRVWKVtyt
    Ep7JEs7XGdh2JvtT/nXx14rUeG9gn1BGbBMiNSZf9vaavSXf/O/vl1GDyZQQ
X-ME-Proxy: <xmx:uDQcayAYZ6Qpf6S-07LVTMuXPPWzj1yavOFTQsBABan1AfCXQC4Pag>
    <xmx:uDQca57dL_kG3Ze9H_sWX9qn3gPnXIJOypZnW3HKmVZ58ca5qDHtxA>
    <xmx:uDQca87HJ0XMV8Z356EpwOMAVylbqBuyrPPGUfTRyUxcBsK3-zGXqQ>
    <xmx:uDQca7SPG5lmE0rRYIkkMfB1B3_14dBtQw4f6ewHMk-cOPNY_o0xdg>
    <xmx:uDQcax2_ila9iL7AMlKqhtJb5McCW-qoIko065ZbDxgq7PpRt56uZSUD>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 12:36:55 -0500 (EST)
Date: Fri, 11 Dec 2026 18:36:54 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rcar-isp: free the core IRQ before removing the
 core
Message-ID: <20261211173654.GD2981378@ragnatech.se>
References: <20261211092006.2081917-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261211092006.2081917-1-haojiang@stu.pku.edu.cn>

Hi Hao,

Thanks for your work.

On 2026-12-11 17:20:06 +0800, Hao Jiang wrote:
> risp_remove() destroys the ISP core while its interrupt handler is
> still registered.  risp_core_probe_resources() requests risp_core_irq() for
> the "core" interrupt with devm_request_irq() and IRQF_SHARED
> (core.c:801-806), so the action stays live until devres_release_all() runs
> after risp_remove() returns.  The first thing risp_remove() does is call
> risp_core_remove(), which frees struct rppx1 through rppx1_destroy()
> (core.c:914, rppx1.c:144-148), while risp_core_irq() passes core->rpp to
> rppx1_interrupt() without checking it (core.c:690).  The IRQ is neither
> disabled nor synchronized in between, and the remove path shares no lock
> with the hardirq handler, so a "core" interrupt delivered in that window
> runs rppx1_interrupt() on the freed object.
> 
> The report below was reproduced on Linux 7.4-rc6 (292ac9b693fa) with the
> unmodified rcar-isp module.  A KASAN report in rppx1_interrupt() is
> included below.

Do I understand it correctly, you fake an interrupt while unhiding this 
driver? Would it not make more sens to disable interrupts?

Side question, there are a _lot_ of patches adding manual freeing of 
devm_ interrupts flying around. Is the goal to remove devm_ for 
interrupts?

> 
> Fix this by freeing the IRQ before risp_core_remove(), both in
> risp_remove() and in the risp_probe() error_core path, and by using
> platform_get_irq_byname(pdev, "core") to match the IRQ that probe
> requested.  devm_free_irq() drops the action synchronously and removes the
> devres entry, so once it returns the handler can no longer reach
> core->rpp and devres_release_all() will not free the IRQ a second time.
> The driver also supports devices without an ISP core (risp_probe() treats
> -ENODEV from risp_core_probe() as valid, csisp.c:693-701); in that case
> risp_core_probe_resources() returns before devm_request_irq() and no IRQ
> exists, so risp_remove() frees the IRQ only when isp->core.base is set.
> 
> Fixes: af1ffd628adf ("media: rcar-isp: Add Renesas R-Car Image Signal Processor driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with a fake R-Car ISP
> platform device, CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y.  Without the
> patch the KASAN report below reproduces in 3/3 runs on 7.4-rc6; the same
> report also reproduces on current mainline (07aa4b02beee).  With the
> patch applied it does not appear in 2/2 runs on 7.4-rc6.
> A reproducer is available privately on request.
> 
> [   10.940934] BUG: KASAN: slab-use-after-free in rppx1_interrupt+0x1e/0xf0 [dct_rpp_x1]
> [   10.940952] Read of size 8 at addr ffff88800c52a008 by task rmmod/91
> [   10.940974] Call Trace:
> [   10.940977]  <TASK>
> [   10.941048]  rppx1_interrupt+0x1e/0xf0 [dct_rpp_x1]
> [   10.941060]  risp_core_irq+0xf4/0x260 [rcar_isp]
> [   10.941102]  free_irq+0x34b/0x4c0
> [   10.941116]  devres_release_all+0xe7/0x130
> [   10.941141]  device_release_driver_internal+0x255/0x2e0
> [   10.941156]  __do_sys_delete_module+0x25e/0x3a0
> ...
> [   10.941362] Freed by task 91:
> [   10.941378]  kfree+0x31f/0x500
> [   10.941381]  risp_core_remove+0x93/0xc0 [rcar_isp]
> [   10.941388]  risp_remove+0x32/0x70 [rcar_isp]
> [   10.941395]  device_release_driver_internal+0x21b/0x2e0
> [   10.941406]  __do_sys_delete_module+0x25e/0x3a0
> [   10.941418] The buggy address belongs to the object at ffff88800c52a000
> [   10.941418]  which belongs to the cache kmalloc-2k of size 2048
> [   10.941421] The buggy address is located 8 bytes inside of
> [   10.941421]  freed 2048-byte region [ffff88800c52a000, ffff88800c52a800)
> 
>  drivers/media/platform/renesas/rcar-isp/csisp.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/media/platform/renesas/rcar-isp/csisp.c b/drivers/media/platform/renesas/rcar-isp/csisp.c
> index 5d19391bb..ef692e94e 100644
> --- a/drivers/media/platform/renesas/rcar-isp/csisp.c
> +++ b/drivers/media/platform/renesas/rcar-isp/csisp.c
> @@ -714,6 +714,8 @@ static int risp_probe(struct platform_device *pdev)
>  	return 0;
>  
>  error_core:
> +	devm_free_irq(&pdev->dev, platform_get_irq_byname(pdev, "core"),
> +		      &isp->core);
>  	risp_core_remove(&isp->core);
>  error_subdev:
>  	v4l2_subdev_cleanup(&isp->subdev);
> @@ -730,6 +732,9 @@ static void risp_remove(struct platform_device *pdev)
>  {
>  	struct rcar_isp *isp = platform_get_drvdata(pdev);
>  
> +	if (isp->core.base)
> +		devm_free_irq(&pdev->dev, platform_get_irq_byname(pdev, "core"),
> +			      &isp->core);
>  	risp_core_remove(&isp->core);
>  
>  	v4l2_async_nf_unregister(&isp->notifier);
> 
> -- 
> 2.43.0

-- 
Kind Regards,
Niklas Söderlund
