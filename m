Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524034;
	b=IChN8QaRrjiJuqz/IisMleea5GoXVn1EU0r9HlqIZI7rGX2NYRehQtFS3jSFgdcDpQvW
	 NA2bT+xLRtBV7D6XfFyQ7Sr0Ipuzgfz8ps01iu8mlR9wfL5rX9IhjtLcL3uGu3/pM5YC1
	 pngXNKjUmrjYpGKTQtdeEzJvmg5632DmH3A87+Loenam7nSEIVMQwEx+s4SkvJnLhvP9h
	 TwyRh5RUGPZW1Mwy2FJMDcLKtU7rIZ68T5ceSwGXPgmSRRZMvPNs+Re3O7r2lnTtBlaD6
	 CHiy7WYsjvXkAepovOM8DMiVVSHUokeyDONbQUOcmsFo5DgMnEZMMkUBjjwEsyUDlSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
	b=aqOGfQCvHuQSFgXSODxKqUMzSdYopHgDjjvoExi4C8fIcG5Nk/Arie1lBsbVqmJmwbpT
	 8gOTNvOjpLapVfsHJdo46Roc2fU8TUy8voEreMS/TqLBq2+CR8I9SGLdMB7gq6mjV6RwL
	 x1H6Y7nKzcqRa0joqfIo21s2kYNT8mZn5KmVS17modVMENTfi+znm8YX/s8gmerZiM0Nt
	 WRSVgbjLaROBT/f9uzooDbdsVc0U735ExYhmraZSL9b16/4/13lyN9Rnx5L1wvNutGOjF
	 EqTszDU8xdDhALBTGs1By4Q6d20DBNaJg0ZayJ8S2Tbo4zdfPHDkAiYHjLym8JmX9pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b="NfHGI/Rm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D897B60A2626
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D897B60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=NfHGI/Rm
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-451a49abd8aso540314fac.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 08:13:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524032; cv=none;
        d=google.com; s=arc-20260327;
        b=m0aVgw1gmAM3JaaXIXrMdU0YjtgrOq/331dovGFDRvMiBXJzUEOAW/nc94FQ6NuyD5
         AyejoY4UdwuyRvZZ6uaXi+TOIEBdOEXwutzPVsKjphfVNBRdB4lNM9j2HhCPBZ58DGVG
         GzjP5b5prxsvcyyqSCw/3yHoUbPgbudMmFZqLhOqrBrCZRJjgtxOhAlmXQb6Q797KxHb
         3xPOV9nfvM6r0rIsqHK7SO4QKBsirwWY8Mf/UEz49yoFBhXEzHdM9rG6i1vo3gVQpnRv
         urIYRltIwU6YbP1EiU5EZeK9UVm2WYCCiI/9LIPMBvaFju3cjnqOgFjnyWZDYFkIs5ef
         GS3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
        fh=swU+QTbXAY545mWoL7pmtIJg4fh3E2z7PqLIDkvZKd0=;
        b=gp7hWjz0Lu7yQUsmiM+zQxAP2kH4nR0ZKD+CWeeSEYf8y07jN96hifrOfdVF6RcRUD
         2jJGQP7ypct+Pllst7FGQC+TNT5O33fTfe+gisupa+8dAJECUWTsr/EjrBD9gPBynDIp
         CcSbBPBryc3ZQ71JWkV9HZbNifRKG2ugnJcdO5xQK3CmzmpSGZqTp4FEbHPYp61I1fOP
         fNKbP7LHXa8M/y1tTi8TUD+Z+1wnxAPw4ZTHtORxe+S+EsaHnOmvPezcVyy+qb2fjv9Y
         dEUaPv6bqnmJxktEf9bLsimRPijjjcWm8Zm4HbfTkMk3xfoSMES3kox7Y2Emr80PDK5p
         A+kQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1797524032; x=1798128832; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
        b=NfHGI/Rmm9998W1fYZBGFzd1MWKv6hrWrX6xPOGGa6rYGTboKCRe8nxM67s7F2EEub
         Q4afEJUGSU/PN4aAcfp1KNlGxIDaRUFhrCi4aL7lpplbXErW5xzaiI6m1e/oke6qSD7k
         XwjwKM2mgEnJfSEF/BgN31XDTpuXhm4Ju6wJjCM2ppZMyK5DuzXcGJHqaUoB/VjGIzKy
         nu7ltqd5X9FXhIqqcc5zTw8ouAl1Akd+9rHURFmyfIDH14H7NBVnlNbboxIO/NhSyH1C
         5KcoG8YborfTtgd6Kxfyu0eV6l898ioZfSezob9yEeYWcQ2vsPDZPjArO7sRlZOhbf91
         xrEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524032; x=1798128832;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
        b=Fe+0cp6iu9unRALpcF5gB5pR93chgyjTGZ/k5wYKYC5ohxTUN7W4j7zGyckp6N3bGe
         qPxBOVt4cGnQeG4eFxjeu2BQ25QznP1rePA/LBPWMurO65Lc6JbTDSys8zGpMZp2EI9/
         +/o7PJhRSHAlfFzIXaqWFfYIIp8kFJOLAYXsPApU8aSL4GpinsklFY1UmcJuWY/KdiZY
         ujYVCxXYROlPSQOXMDyORarDUOsByMHc0neyldX1y2NiBC8N3QPMAB70eypC8mLwWllf
         bXrlb7P9Y5+dhNfF4FEY58rCX+xngMmcZ6pL5lC9BJoweFuGREs24tlLO6XRT/P8luFy
         dMiw==
X-Forwarded-Encrypted: i=1; AL+hErF3ThKHFnwa8Xn+EvunpTpTmsn+m4v4aKnLgiOvHrZRYxl6NIVWxU0NKw1x7L/8YPEVpeVQWgarJmR8Cw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE8sH8BSdSp6GL/wrEYIXSqs+pxs9zlwXu8rn66WlVxz0duIrRl
	7S2hj+0TY8kr7apoA0Mv9ThBmvva+Wkh1QuYVtAMZAYewiwpIQ82EbAuzfAUhvXvSJFh9w3v5JB
	5dTN9OcOHFYmqD8wpHSqeZCL+TB2auv0BhB9HoA3CCg==
X-Gm-Gg: AZFdTZf7Mks8URNuQhNHoJeei2AFyOvQ10MMcZcLMwb2hD6TDH8oFojcvr4IId+qNeU
	gx0ufOp/nzgWMSXR0+A+IrXEeLWvMj7B8flwsOKDLLXtOS2J48wAGbGRwEPgdlHBcPWBUyWaeAh
	qK1642sNC49hMJ6aOm/Ta5csiITVCeBpZVVNe/SYjJG3M0kZeD4VygTdPtMrYdVT6hmvLWCwBbX
	GpRrFdghelaacyYl00IKhBALh3ouXoll31C1mpkgmoUoQTIlTwIF6RoJzfSg6JFJoPMl82787vQ
	A6y2l6phh0Sn0tbsXZKFG+xfcY1ZuFiK258ssoR42X1r/mD6y2OAEpupeR8JUr9+hGP6Gh3O2Xv
	lSMM7DD+56rt+nkeFDeX/Ohjp1Tjz8cgu83ifq5mQg8f8OPCl9BTr9sRi53X6bX56A2uw+eDrGe
	R1gbQm3pucbnYD/jP1LtNdNvwulAulER60eNyKUYaQLBIbggSvAqrbZ7Fd0HZclL+uRxXkbpmK0
	ms=
X-Received: by 2002:a05:6870:b3e3:b0:4a6:a925:e13 with SMTP id
 586e51a60fabf-50c8c1a8f3emr1864545fac.14.1797524031697; Thu, 17 Dec 2026
 08:13:51 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214171834.68328-1-0xbeac@gmail.com>
In-Reply-To: <20261214171834.68328-1-0xbeac@gmail.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Thu, 17 Dec 2026 16:13:35 +0000
X-Gm-Features: Aa3M54prDSuFJ_EJJ8TEIC7fbU-ssOUt_gCudnnLIVa-wE9iDrJlJWadmrns8OM
Message-ID: <CAPY8ntCxu_O4XfTt8nv6bC3zD8-axsLG8o0uE2MPPaZO63=TrQ@mail.gmail.com>
Subject: Re: [PATCH] media: bcm2835-unicam: Fix refcount underflow and double
 DMA free
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, Dawei Feng <dawei.feng@seu.edu.cn>, 
	bcm-kernel-feedback-list@broadcom.com, linux-media@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yuansheng

On Mon, 14 Dec 2026 at 17:18, Yuansheng Yang <0xbeac@gmail.com> wrote:
>
> unicam_async_complete() does not take a reference on struct unicam_device,
> yet its unregister error path calls unicam_put(unicam) after
> unicam_unregister_nodes(). Dropping the baseline reference acquired in
> unicam_probe() frees unicam prematurely while the async notifier and
> platform device remain active, causing immediate use-after-free accesses
> in async unbind and unicam_remove():
>
>   BUG: KASAN: slab-use-after-free in __v4l2_async_register_subdev
>   Read of size 8
>   Call Trace:
>    __v4l2_async_register_subdev
>    v4l2_async_nf_try_complete

Agreed should "unicam_register_node(unicam, UNICAM_IMAGE_NODE);" fail,
but not if "unicam_register_node(unicam, UNICAM_METADATA_NODE);"
fails, which uses the same "unregister:" label.

Based on a relatively quick reading, the unicam_put should be in the
"if (node->registered)" conditional of unicam_unregister_nodes. That
then balances the unicam_get in unicam_register_node succeeding.

> In addition, both unicam_register_node() on video registration failure and
> unicam_unregister_nodes() call dma_free_coherent() on
> node->dummy_buf_cpu_addr without clearing it to NULL, leading to a second
> free when unicam_unregister_nodes() or unicam_remove() runs:
>
>   DMA-API: device driver tries to free DMA memory it has not allocated
>   Call Trace:
>    check_unmap
>    debug_dma_free_coherent
>    unicam_unregister_nodes
>    unicam_async_complete

Separate patch please.

> Remove the unbalanced unicam_put(unicam) from unicam_async_complete() and
> reset node->dummy_buf_cpu_addr to NULL whenever it is freed.

There's no need to describe the patch changes seeing as they are
inherently linked with the commit text.

> An earlier unmerged patch addressed only the dummy buffer double-free;
> this patch retains that fix and also removes the extra unicam_put() on
> the unicam_async_complete() error path.

This is irrelevant for the commit text. Drop, or put after the ---.

Thanks
  Dave

> Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
> Link: https://lore.kernel.org/all/20260515152529.1007540-1-dawei.feng@seu.edu.cn/
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> ---
> Notes:
>   Compile-tested with `make W=1 drivers/media/platform/broadcom/bcm2835-unicam.o`
>   (0 warnings). Reproduced the DMA-API double free and KASAN UAF in
>   QEMU/KASAN using a DT overlay and kprobe failure on unicam-embedded,
>   and verified 10/10 iterations pass cleanly with this fix.
>  drivers/media/platform/broadcom/bcm2835-unicam.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
> index e7c708cdd7f..2832fce0ff5 100644
> --- a/drivers/media/platform/broadcom/bcm2835-unicam.c
> +++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
> @@ -2362,6 +2362,7 @@ static int unicam_register_node(struct unicam_device *unicam,
>         dma_free_coherent(unicam->dev, node->dummy_buf.size,
>                           node->dummy_buf_cpu_addr,
>                           node->dummy_buf.dma_addr);
> +       node->dummy_buf_cpu_addr = NULL;
>  err_entity_cleanup:
>         media_entity_cleanup(&vdev->entity);
>  err_unicam_put:
> @@ -2381,10 +2382,12 @@ static void unicam_unregister_nodes(struct unicam_device *unicam)
>                         node->registered = false;
>                 }
>
> -               if (node->dummy_buf_cpu_addr)
> +               if (node->dummy_buf_cpu_addr) {
>                         dma_free_coherent(unicam->dev, node->dummy_buf.size,
>                                           node->dummy_buf_cpu_addr,
>                                           node->dummy_buf.dma_addr);
> +                       node->dummy_buf_cpu_addr = NULL;
> +               }
>         }
>  }
>
> @@ -2510,7 +2513,6 @@ static int unicam_async_complete(struct v4l2_async_notifier *notifier)
>
>  unregister:
>         unicam_unregister_nodes(unicam);
> -       unicam_put(unicam);
>
>         return ret;
>  }
> --
> 2.53.0
>
