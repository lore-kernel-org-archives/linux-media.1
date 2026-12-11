Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006495;
	b=LsRyEoGyv9YrPrxbe+5NOS5fe2YhYgb+fwbNhT62Zlu8Tf96YSYSwXNA5ZcNwpD4JGo4
	 7o9Yru7XCtpUAl0w+fz6Q7hODFDO8pjukEScbWQ1KVwzL0tQU5dJo/+rFu0NzWvthEjdS
	 CRMphhLTLkz/1u7++7IMGF/YGZcXV8Bg/ie18Xap9oHYpwk6AcjIgzUrhpwF0i6zSn5eS
	 DeVuT4HvR/K+OONz6LS/kUx+CGRx8C/1tjwL2UaHnt7aXQLnAOxnCbxIXiekIxm0UHi03
	 p8H8vjNTOJG7NLwloNEajMp43bqwRcUL7dKToBvrMSEJUSxipEojCbNDIErWy6Zw56Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
	b=gH0m7vAJR9F2/T0Iy+XIq0bifjsal7H4XDPzgVUIVMYyeL6HwxKdcjQ3F1xHc7tCjB2m
	 +wr+P27FNPoZTzbO30hlqYQSY8ssp2fVSObBj22rVNS9HfsdVvIEN8swzUKTwXR3zO32P
	 PwiTgtNP/XuHzzzZaHArImFaM03jDO9HvjVsVgfO1xhfWL19Qcr/Lquu1LYGaRk3zmizK
	 p4+Tz1o0U3bBLc5wE0vnk63QqvqU6ObypWwPoT/eksO9JG+D3rzlv9YRegglPBoS7+jdb
	 o0hJ61iCEC2JHCeNib1Z82NOOsQ2aXpG4Yeu0EZlxLL6rEOexwKUEmfWS1KTxK82JKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+T3P395;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D4E606A6AD
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 16:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D4E606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+T3P395
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so7350645e9.3
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 08:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006493; x=1797611293; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
        b=a+T3P395lGm4XaxVwUOCIlWMGwaBqo8/rEVfKcJKrMzLL9WgbjLZRpFxir+i8qBEbm
         +SmexYdd9VmEEkFVHzcGRvFWhUihxNQgJ9Gje9l/NCy+hjokyOiyeXwspy1kCrRjqct1
         URt/zPnstZoGhrDi8qvabGieTLjny/Do/ubC+6rANijXNHiAHcibBVccTrFVQHN6n+OO
         3LBUqIxfUTyu9vqmySDnSowGYRwegK8gYTho8HG5BnyNGfgrOAN7RA57wI/TlsReCA2R
         QjpWfpEzL8NAjkzm2Kl1xM9m5ASjq0Ng761rao/2z9HDZz7ctj1pJ8K5URBEVi5BwbVh
         gc9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006493; x=1797611293;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
        b=SI4e/zhPjcrAXPdz/Tit35io+sCSxHHclEjuxVc4vyiWDO/9FtZW4xJ7O7zUVWjhlG
         SC3AIlRltWhIK99ZlGsl6ShyFgF9HsT8Xsbi9B0YtSmTNSYdup2dh1uCOAn8W1iEmBlg
         55auILFBZb0UvU2nvX0gNGlD/z5GS6T1+XXZ5utISwfNe0gVS21gLc840EqFB0dhQwUR
         sKubRxVuVzttxEQH2GT5yq2GhRXlqPGe0RD128PlFj5uN0wEnjP1go2Q3Kh++btfHlbk
         UezKWaSKIfDZnHcuQ1Y4qOobjlA76bjRKgao3fyUP7201LmBmlaSHuPLeTWKGuFEkjZq
         ss2w==
X-Gm-Message-State: APuU4Z8YjiO7uwAzf9Ly0goHa03v8P8X+HBLJuRh98NajuLrfYlRPtBX
	SaV+4WRI7G9itExoSWMf4CldLJoB2WYBiPwRUBULt3PbH4ob/e4lF7sQGGqliaCmRNs=
X-Gm-Gg: AZFdTZdq6OW8Ob6oYqgvW4w/5xGB5kNF8luaWZNij+LCjeSR/EyKPQw/pN6FuLHxBKe
	cS7OevCPkYft9quBB6rlJVkuOc31hsIotJ720EJdtAkO1epzPeOnaxFL/ncnIg1QAIIjpv/Q7H1
	M8r0QcZTLnafecmDmIfJGnmynnAe3YESdI6tVEa7AZN/S/8GRNFsmBlijXRLrE4PRMYQ0yd7cgj
	IgjlubpoNvIYkpM4PDiK+MQxvVa00mOI6EAMVIfh4dafLsOkPUgw5n+Jt5LxzquViqKk7YCGAx+
	g+/n5JBLfLBhmxjjqckl9cPhk0/i4/OoE17E8pgwLFFveNrUmDzlM/Jq7YmRWlvt+/ohT0Azie3
	cfn0BZm6cOLI4TiKpdEtzJFufXj4+25Lv9bwVsZ+q/TceRTYpRWVDZTbx1sbhtSamYTreoPhAbt
	ZG4hOTRk+te0c2MqPlKJCcT7p+iDE+NrvR6R7ayCUC6cVFleagnvZbv91Ood7u8QNqo1ZCsIIzB
	9/bMn7tCOY1MsjYQckZOmlXYMtFuSDycd9j8u8vgy/KcbeB+OZ77Y0a4ZS0qdk9G7olBKEwo8cg
	KLiGPZ1icB+nvzmCOfigA/92omUOd9Uv3/gAA/8m7DRqIxzBSU8GUeK+3QAIl3r18Tb8jhaN69m
	B9dRSusHUlcRHwMcnxsKbxt+nHsi2CcPwucBXK6WzMSj4z+cS25ZVeA3S3uZ+tj0r/EnoxS4JQz
	NA63U3bHPjq48Z7qgpKNHXd7J5QtTcrd//1WrldPpIbd/7LiYALVdfb8QVZtxiF9pcZO+oCl+oE
	qp9eXXz49r6sKQZB/3hwaXnMNRq63S1nY4hzurRCj2IVFhaTw8YPghMBfAPs4a9AaQ=
X-Received: by 2002:a05:600c:c087:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bc27a34044mr52678315e9.31.1797006492902;
        Fri, 11 Dec 2026 08:28:12 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm59064245e9.0.2026.12.11.08.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:12 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: linux-media@vger.kernel.org, linux-sunxi@lists.linux.dev,
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 Re: [PATCH] media: sun8i-di: init m2m device before video_register_device
Date: Fri, 11 Dec 2026 17:28:11 +0100
Message-ID: <ZzWL7WF8R2iWpJ2Wo_r_Aw@gmail.com>
In-Reply-To: <20261211093503.607056-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211093503.607056-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne petek, 11. december 2026 ob 10:34:58 Srednjeevropski standardni =C4=8Da=
s je Yuanfu Xie napisal(a):
> deinterlace_probe() registers the video device with
> video_register_device() before calling v4l2_m2m_init().  The character
> device is created inside video_register_device(), so /dev/videoN is
> openable while dev->m2m_dev is still NULL.
>=20
> deinterlace_open() stores that NULL pointer in the m2m context, and the
> matching close() goes through v4l2_m2m_ctx_release() into
> v4l2_m2m_cancel_job(), which takes m2m_dev->job_spinlock without a NULL
> check.  A plain open() and close() issued while the probe is between
> the two calls therefore dereferences the NULL m2m device.
>=20
> Move v4l2_m2m_init() ahead of video_register_device() and release the
> m2m device if the video device registration fails.
>=20
> The crash seen when the device is opened and closed during the window:
>=20
>  Oops: general protection fault, probably for non-canonical address
>  0xdffffc0000000046: 0000 [#1] SMP KASAN NOPTI
>  KASAN: null-ptr-deref in range [0x0000000000000230-0x0000000000000237]
>  RIP: 0010:kasan_byte_accessible+0x15/0x30
>  Call Trace:
>   <TASK>
>   v4l2_m2m_cancel_job+0x9c/0x320 [v4l2_mem2mem]
>   v4l2_m2m_ctx_release+0x12/0x30 [v4l2_mem2mem]
>   deinterlace_release+0x78/0xa0 [sun8i_di]
>   v4l2_release+0x130/0x1b0
>   __fput+0x1f6/0x4b0
>   __x64_sys_close+0x55/0x90
>   </TASK>
>=20
> Fixes: a4260ea49547 ("media: sun4i: Add H3 deinterlace driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  .../media/platform/sunxi/sun8i-di/sun8i-di.c  | 21 +++++++++----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
>=20
> Tested on the 7.4.0-rc6 kernel 292ac9b693fa (KASAN, lockdep) with QEMU and
> the unmodified driver built from the same tree.  A kprobe widened the
> return of __video_register_device() by one second, and a plain open()
> and close() of the appearing /dev/video0 was issued from the other CPU.
> Before the patch, 3/3 runs hit a general protection fault / KASAN
> null-ptr-deref in v4l2_m2m_cancel_job, reached from
> deinterlace_release(); with the patch, the same open() and close()
> succeeded and no splat was reported (1/1).  The patch applies to
> v7.4-rc6 (292ac9b693fa) and checkpatch --strict is clean; W=3D1 and
> default builds add no new warnings.
>=20
> diff --git a/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c b/drivers/m=
edia/platform/sunxi/sun8i-di/sun8i-di.c
> index e00be61ba324..b4e09f1d71a8 100644
> --- a/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c
> +++ b/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c
> @@ -868,9 +868,19 @@ static int deinterlace_probe(struct platform_device =
*pdev)
>  		 deinterlace_video_device.name);
>  	video_set_drvdata(vfd, dev);
> =20
> +	dev->m2m_dev =3D v4l2_m2m_init(&deinterlace_m2m_ops);
> +	if (IS_ERR(dev->m2m_dev)) {
> +		v4l2_err(&dev->v4l2_dev,
> +			 "Failed to initialize V4L2 M2M device\n");
> +		ret =3D PTR_ERR(dev->m2m_dev);
> +
> +		goto err_v4l2;
> +	}
> +
>  	ret =3D video_register_device(vfd, VFL_TYPE_VIDEO, 0);
>  	if (ret) {
>  		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
> +		v4l2_m2m_release(dev->m2m_dev);
> =20
>  		goto err_v4l2;
>  	}
> @@ -878,23 +888,12 @@ static int deinterlace_probe(struct platform_device=
 *pdev)
>  	v4l2_info(&dev->v4l2_dev,
>  		  "Device registered as /dev/video%d\n", vfd->num);
> =20
> -	dev->m2m_dev =3D v4l2_m2m_init(&deinterlace_m2m_ops);
> -	if (IS_ERR(dev->m2m_dev)) {
> -		v4l2_err(&dev->v4l2_dev,
> -			 "Failed to initialize V4L2 M2M device\n");
> -		ret =3D PTR_ERR(dev->m2m_dev);
> -
> -		goto err_video;
> -	}
> -
>  	platform_set_drvdata(pdev, dev);
> =20
>  	pm_runtime_enable(dev->dev);
> =20
>  	return 0;
> =20
> -err_video:
> -	video_unregister_device(&dev->vfd);
>  err_v4l2:
>  	v4l2_device_unregister(&dev->v4l2_dev);
> =20
>=20




