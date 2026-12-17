Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524080;
	b=eyUswrONAEXL4O64IYqW3lONHrMv5bXY2aKhrtNTMT00P6Dh/0+rwoeXrtRTgpT8HdtZ
	 OZs5mxnVgg+zf5xnHfCLDmrVqhawfAXvZA5VRAWEjv6/4BD6kOTQNflLD2SE0MHL+sw7X
	 1H9Bunyz9mj1mpuQ2dj86LekmUimYTlJ3pWrdHz1/9JrEGLPUDs8KxU+SnYGicnYo8DGi
	 VReFHX0hQpzKAExJyqXsnonZRntPBgJWukOz/P7EL+AZS3PGMpRP3i5XzWSKVIB3x7dsE
	 hntO7FqWe5F+pdHHzCej2JuscBuO7SjoDM6InnoL9hfWQjMUbc1WDQoY03GdCTwVP3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uIfE1+GrHacflsnKjo3U1CvKQ/ymYM9RJpCCSDvMtO8=;
	b=jOmhA8rmPImAPW0DoT84qo//0Cr7mJd68P9KDW1whlrD/VEu3zwPZ+jjBR90MD5A2edb
	 E2kpC4XGhUwfY7K3SnsnoUSVel3FbCVX75GIKxWXlLLB8maq4OtA+XQ21X7O05/X4W+e4
	 jjVgGHKwJHcAXgvsu1jdGS0VefSmPvmdA1UADZOHrxSco9cozhkF4g6XoKJHuynRulRr8
	 CHBSVeaCkLpxhx1IwomkzrWbmldV8OPKupDiN5LpoDXLRyuoKCeoWxWaOVLr77wR1njmm
	 qBtxyF+uP90pZwRGdAUHthCDhDKFUiM0krsKCist1MK6MFJbehWv2eSH9caZC0UNSyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YbgjB/4s";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuiRYa8E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFC2606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BFC2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YbgjB/4s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuiRYa8E
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFca1Y680847
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:14:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uIfE1+GrHacflsnKjo3U1CvKQ/ymYM9RJpCCSDvMtO8=; b=YbgjB/4sovz0BrqK
	8IRrmwFS24OqkUEovLl2XCNSCxn9S2EcvW4NdovhNJOiyGDcYaNbPa4hVqzimbo1
	cItZVtOKuUe3ZkQH+Uae4SU4jTwgkbwZo/AmIOv5thYIDMXy8ZEb/lSnnVX1/46V
	BBL4EUe8lr2lBPq669y6HQy95AomWnSlDjacCYajAYYGdMgu/emgUiRUSofPUdGO
	avMgZavAuJWSgKMCMkady9saP51g/oZurgddAwOvzzam/XrfI9oxCXNbWjdruGoN
	V1GPfXVBbBVssVgblB9txUsI4v0OEsndhkJLWsWO/ObfcACkcctw5Ik704bgcwF6
	ugnAnA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s19qx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:14:38 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602169ed7bso19011001cf.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 08:14:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524078; cv=none;
        d=google.com; s=arc-20260327;
        b=Ksa3Htk/XPHjy9o9EjAwL9rvuwNrHypROXRSObB0i+JDowyWLQgM0V7p85R+iawnUR
         kssiPZ8PBA0yvooZE01Eh4aUx8b2aVfP9CkYSyB+I5Tp7gXMg3EZifhg9d0ATr5SCAJN
         JEwR7rvDHd/BmPD0dQJ3fgy8mNAu+inVg1UOXG3JJSBDMKnu47OzkD0LBFQwoknqR4Eq
         Ns2EtIzKo5sGvfh9FZ5WhEB2LcEOW325QgABf92yvN6Hu4NsUmJ6n2kfIvZ0hqCHg9bR
         IMILXjgYGC5lZ3kAsmE1+wHIde0DWnhjw/m5X/HreqMNcptKV2qvvLchlgF5OgHo4r4M
         BxlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uIfE1+GrHacflsnKjo3U1CvKQ/ymYM9RJpCCSDvMtO8=;
        fh=nro+tY/OTB/8ssRXQly3pR2f0r+t6d+6MBGcCBmjftA=;
        b=MC255tbEEqXOvdJRRQG2JzfTAzOxiNSgCuyKtrEJ5dac0RDccI3gfQygGXpXXYXDuc
         z12O0x3g1OoE6+pthbpEapAnd2awMW5Sdn4Ge2ofHy8ZZKo5AiyThmdCqq/7dOaPQAKT
         vw24JgHLi0V9/2x4Mt6QW31UdEhpNW9BMYGmizkQZiJTKNVwVJse+3yxyhGsbPGMo+lK
         NkISZusdGQcw6zABvNW/ZFPz4WTOhmoUXQzPqcEnKCs8kD+jqkcej44Va5JmQN9Sb9XA
         /xvLavTz8uhCskAFAxxGzIKL78XyVvt77aatJbZjlRoYcBdUzQyKJZGccgAEczpI+G5i
         a7Dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797524078; x=1798128878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uIfE1+GrHacflsnKjo3U1CvKQ/ymYM9RJpCCSDvMtO8=;
        b=KuiRYa8EeY/Eyni03atrn6oXOfLO3fkMMMqJpomfU8uHOTtR5qHjq8U01c7t+un6OU
         LtRVK2Yle5SQb5uq0WzULtcNUIqs9r3NNKnl9GqMzHSOodjz4izNbyhjNmvrugz2kyil
         4J7R2Ler3FC0zrL6j60zhuVvsW/KHeSY9/h+O1AOKfKLIU1SqUmlRvUK5DOLqQ0LJeyU
         D5kg9C8Q1lkriDM8omQgL62cV4YEXogYGEem2JyPk9S+YOqcrmPx3hWZiCMASghOce2r
         oLUqzCThb7w+ZhRa5uZh/3bc8YIAl9438J0nrsSfWMQmx1dZX+h+BBg1IhHG+l8HFZIa
         gqqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524078; x=1798128878;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uIfE1+GrHacflsnKjo3U1CvKQ/ymYM9RJpCCSDvMtO8=;
        b=ba4gP61KKeCNrmm5YYmnSh+y4h62yTp8HSEq3Iev6A+fbLUu+UMRAuDnhPIjRIwBoF
         gHfFA25cGYTFUb1SxD60sTsUiD2H6T0LDg5fo8h9pFulE7Q2955bUfIBW2tk12niTnC5
         pUQfk1HAAKIF8jpHhjEcEcCModyP1kD3pJSZeqBZPuM1u/CdVSxfw9KMk7o6Qnbff6Kb
         Vkjs55o3LBkAquigiUr0wvtgHAd4KxWPPporA2ABFNJPi5H8TVmONQMElye+M2wkrxI0
         czO/baORlGeYFzU/ygdYQLj6MbrEFZohSEt4UVUVo/MjZbTxCclDa5r66oZLslrXzgXq
         c3Jg==
X-Forwarded-Encrypted: i=1; AL+hErFGS9PY/0JShDMF8tN/YpE1aoJ1A5oJztkLnFxeif9mEBU+vY1QhDQSNduT4Pz7f2X7i6fQf5+/nr0HWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgO4bxEbPnSJy+Frn57wQgWMnxj19f5rUN0wORhpNRYAVt79ms
	y+S5WSLuvCs8OIaadZbCipYcDb7/3y2iW5mcMvnmZpr5CX6CA7UmKvvPklYnRSc6+oZr5sae7R3
	zQgmNE5Jl0lCBdErIUP5kYLi6wn6glD+NJDNlkfG5eB4GMTz1jmkOVd/Le8fpK14BlDVezy5eJ0
	kn9WJeTtrK67w3Ij8aPfocy3/TWH8n7TD0X8AbER1c
X-Gm-Gg: AZFdTZd8Q2VtU4wA6k5lArmdZZBmWv/kwxPtaGE9UFaDF1VFoHxdD1O65RA7ctaG6dZ
	4409gvaJSTir6H2t9phDhhDNR3yCnPiWFE8KsvDQ9ghvJDKY4whTg2wHI/CEn8pQNaBi7Bn2Xk8
	WZi6EDS6wfveUP4vAV/P1ncmMQ0BNKfN+KZY3CRsCaqMtZjXARG7Z9KM/gtywL/Cm+lMR3I4Y9/
	EEKfp+lX8vDoCSXs4foeVSbrm/xp45rvb0RrmSA5D4m2LVddYg9r7xga7MblXBdRv8yO9NUHgnN
	MJer4rbVPKICu53f4QI1LJ/Xulkkg2XFzyE/yMc=
X-Received: by 2002:a05:622a:512:b0:536:9464:6a0a with SMTP id d75a77b69052e-56050a5156dmr37697991cf.52.1797524077382;
        Thu, 17 Dec 2026 08:14:37 -0800 (PST)
X-Received: by 2002:a05:622a:512:b0:536:9464:6a0a with SMTP id
 d75a77b69052e-56050a5156dmr37696661cf.52.1797524076590; Thu, 17 Dec 2026
 08:14:36 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com> <20261217-multicontext-v3-4-29a163b875eb@ideasonboard.com>
In-Reply-To: <20261217-multicontext-v3-4-29a163b875eb@ideasonboard.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:14:24 +0100
X-Gm-Features: Aa3M54pgi72xZxu6955kQPmICJSm2Pnr0J0lBfTCsLj-tHIqiDYrTYPQfOU0Ras
Message-ID: <CAFEp6-3qbO=qXSf31zRwiGTjsZAYk9-Q9gBje=goChY1t=yExQ@mail.gmail.com>
Subject: Re: [PATCH v3 04/24] media: media-device: Introduce media device context
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Jai Luthra <jai.luthra@ideasonboard.com>,
        Dave Stevenson <dave.stevenson@raspberrypi.com>,
        Naushir Patuck <naush@raspberrypi.com>,
        David Plowman <david.plowman@raspberrypi.com>,
        Hans de Goede <hansg@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Anthony McGivern <anthony.mcgivern@arm.com>,
        Vincenzo Frascino <vincenzo.frascino@arm.com>,
        Nayden Kanchev <nayden.kanchev@arm.com>,
        Konstantin Babin <konstantin.babin@arm.com>,
        Linus Walleij <linusw@kernel.org>,
        Michael Riesch <michael.riesch@collabora.com>,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Antoine Bouyer <antoine.bouyer@nxp.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
        linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: sSI12Gl7nv2xpE0uYrGPA9vNyH11blJu
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b240a6e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=P1BnusSwAAAA:8 a=llMrMju9HzOblVqr2IIA:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-GUID: sSI12Gl7nv2xpE0uYrGPA9vNyH11blJu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NCBTYWx0ZWRfX+wVCgORL7f1T
 N73qUDvdcYd5EISKZtdMoyvWU0UVIvn5W4WznP5dWhoLahbBLnPtTLrVuYoGK5pGBUeDrRbf0C2
 +eE0LcW+N7QhitVtqyrIaJEbaGYf0I+CAnWknD5yL4QmQdRW00PnrqpV5C1gHFo8Bs0OzGNxj+b
 RmYNaEF9TSaXbdKfKRJYJblrhn94DvGU4+zpSYFpbNBddkU6ormvAmO47Gia/RtKhJ/IV+Zblns
 snnooKOoivGFePxQHV8OC6CA+yPPz00A2MtTFdFqpIOufVAtbzKAWUhTd0nsEetQsgeTaHR9bth
 6OFHY9xkURzyzUpM/ilqKMJIuF6/nh3X6Fp3H7/KJ0QwGdlNvhsljMCUGJYHt6VvRgyQ+z6GQ0a
 JwDuQxPWWJHK/EvYeBKcKLxWG6CQxeYHP4VcwEdiLNWhs9vXV3OhapAL3+uFUNIqf9wv32flAOq
 mVr96ZXML/brT4IrSdA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NCBTYWx0ZWRfXzG4z7XjRtLvC
 OgJOgLtymHoBPgY0F6JYamjs+nPTWBbyPHHgDw4jH1nah3ZkDp1roIohbet4noOrFNZ2vC7ehko
 ZhQAipeYJlRhzOKxx1kaU9uNBWQPKfM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170064

Hi Jacopo,

On Thu, Dec 17, 2026 at 10:53=E2=80=AFAM Jacopo Mondi
<jacopo.mondi@ideasonboard.com> wrote:
>
> Introduce a new type in the media-fh.h header that represent a media
> device context.
>
> A media device context is allocated when the media device is open
> and released when the last reference to it is put. A new pair of
> media_device_ops is added to allow device drivers to allocate and
> release a media context.
>
> The media context groups together the media entity contexts that are
> associated with it to form an isolated execution context.
>
> Provide helpers in mc-device.c for drivers and for the v4l2-core to
> handle media device contexts and to bind/unbind entity contexts
> to it. Once an entity context has been bound to a media device
> context it is possible to retrieve it by using a pointer to the entity
> the device is represented by.
>
> Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
> ---
>  drivers/media/mc/mc-device.c | 166 +++++++++++++++++++++++++++++++++
>  drivers/media/mc/mc-entity.c |   1 +
>  include/media/media-device.h | 216 +++++++++++++++++++++++++++++++++++++=
++++++
>  include/media/media-fh.h     |   4 +
>  4 files changed, 387 insertions(+)
>
> diff --git a/drivers/media/mc/mc-device.c b/drivers/media/mc/mc-device.c
> index 0df884d9fff8..633f5d3f25b3 100644
> --- a/drivers/media/mc/mc-device.c
> +++ b/drivers/media/mc/mc-device.c
> @@ -12,7 +12,9 @@
>  #include <linux/export.h>
>  #include <linux/idr.h>
>  #include <linux/ioctl.h>
> +#include <linux/kref.h>
>  #include <linux/media.h>
> +#include <linux/mutex.h>
>  #include <linux/slab.h>
>  #include <linux/types.h>
>  #include <linux/pci.h>
> @@ -49,11 +51,31 @@ static int media_device_open(struct media_devnode *de=
vnode, struct file *filp)
>  {
>         struct media_device *mdev =3D devnode->media_dev;
>         struct media_device_fh *fh;
> +       int ret;
>
>         fh =3D kzalloc_obj(*fh);
>         if (!fh)
>                 return -ENOMEM;
>
> +       if (mdev->ops && mdev->ops->alloc_context) {
> +               if (WARN_ON(!mdev->ops->destroy_context)) {
> +                       kfree(fh);
> +                       return -EINVAL;
> +               }
> +
> +               ret =3D mdev->ops->alloc_context(mdev, &fh->context);
> +               if (ret) {
> +                       kfree(fh);
> +                       return ret;
> +               }
> +
> +               /*
> +                * Make sure the driver implementing alloc_context has
> +                * called media_device_init_context()
> +                */
> +               WARN_ON(!fh->context->initialized);
> +       }
> +
>         filp->private_data =3D &fh->fh;
>
>         spin_lock_irq(&mdev->fh_list_lock);
> @@ -73,6 +95,8 @@ static int media_device_close(struct file *filp)
>         list_del(&fh->mdev_list);
>         spin_unlock_irq(&mdev->fh_list_lock);
>
> +       media_device_context_put(fh->context);
> +
>         kfree(fh);
>
>         return 0;
> @@ -890,6 +914,148 @@ void media_device_unregister(struct media_device *m=
dev)
>  }
>  EXPORT_SYMBOL_GPL(media_device_unregister);
>
> +/* ---------------------------------------------------------------------=
--------
> + * Context handling
> + */
> +
> +static void media_device_release_context(struct kref *refcount)
> +{
> +       struct media_device_context *context =3D
> +               container_of(refcount, struct media_device_context, refco=
unt);
> +
> +       /*
> +        * All the associated entity contexts should have been released i=
f we
> +        * get here.
> +        */
> +       WARN_ON(!list_empty(&context->contexts));
> +
> +       context->mdev->ops->destroy_context(context);
> +}
> +
> +struct media_device_context *
> +media_device_context_get(struct media_device_context *ctx)
> +{
> +       if (!ctx)
> +               return ERR_PTR(-EINVAL);
> +
> +       kref_get(&ctx->refcount);
> +
> +       return ctx;
> +}
> +EXPORT_SYMBOL_GPL(media_device_context_get);
> +
> +void media_device_context_put(struct media_device_context *ctx)
> +{
> +       if (ctx)
> +               kref_put(&ctx->refcount, media_device_release_context);
> +}
> +EXPORT_SYMBOL_GPL(media_device_context_put);
> +
> +struct media_device_context *media_device_context_get_from_fd(unsigned i=
nt fd)
> +{
> +       struct media_device_context *ctx;
> +       struct file *filp =3D fget(fd);
> +       struct media_device_fh *fh;
> +
> +       if (!filp)
> +               return NULL;
> +
> +       fh =3D media_device_fh(filp);
> +       ctx =3D media_device_context_get(fh->context);
> +       fput(filp);
> +
> +       return ctx;
> +}
> +EXPORT_SYMBOL_GPL(media_device_context_get_from_fd);
> +
> +int media_device_init_context(struct media_device *mdev,
> +                             struct media_device_context *ctx)
> +{
> +       ctx->mdev =3D mdev;
> +       INIT_LIST_HEAD(&ctx->contexts);
> +       mutex_init(&ctx->lock);
> +       kref_init(&ctx->refcount);
> +
> +       ctx->initialized =3D true;
> +
> +       return 0;
> +}
> +EXPORT_SYMBOL_GPL(media_device_init_context);
> +
> +void media_device_cleanup_context(struct media_device_context *ctx)
> +{
> +       mutex_destroy(&ctx->lock);
> +       list_del_init(&ctx->contexts);
> +}
> +EXPORT_SYMBOL_GPL(media_device_cleanup_context);
> +
> +int media_device_bind_context(struct media_device_context *mdev_context,
> +                             struct media_entity_context *context)
> +{
> +       struct media_entity_context *entry;
> +
> +       if (WARN_ON(!mdev_context || !context))
> +               return -EINVAL;
> +
> +       guard(mutex)(&mdev_context->lock);
> +
> +       /* Make sure the entity has not been bound already. */
> +       list_for_each_entry(entry, &mdev_context->contexts, list) {
> +               if (entry =3D=3D context)
> +                       return -EINVAL;
> +       }
> +
> +       list_add_tail(&context->list, &mdev_context->contexts);
> +       context->mdev_context =3D media_device_context_get(mdev_context);
> +
> +       return 0;
> +}
> +EXPORT_SYMBOL_GPL(media_device_bind_context);
> +
> +int media_device_unbind_context(struct media_entity_context *context)
> +{
> +       struct media_device_context *mdev_context =3D context->mdev_conte=
xt;
> +       struct media_entity_context *entry;
> +       struct media_entity_context *tmp;
> +
> +       if (WARN_ON(!mdev_context || !context))
> +               return -EINVAL;
> +
> +       guard(mutex)(&mdev_context->lock);
> +       list_for_each_entry_safe(entry, tmp, &mdev_context->contexts, lis=
t) {
> +               if (entry !=3D context)
> +                       continue;
> +
> +               list_del(&entry->list);
> +               media_device_context_put(mdev_context);

Can you release the context while the mutex (mdev_context->lock) is in
use? This will probably be tagged as UAF.
You can probably remove it from the list here and defer the release
out of the lock.

> +               entry->mdev_context =3D NULL;
> +
> +               return 0;
> +       }
> +
> +       WARN(true, "Media entity context is not bound to any media contex=
t\n");
> +
> +       return -EINVAL;
> +}
> +EXPORT_SYMBOL_GPL(media_device_unbind_context);
> +
> +struct media_entity_context *
> +media_device_get_entity_context(struct media_device_context *mdev_contex=
t,
> +                               struct media_entity *entity)
> +{
> +       struct media_entity_context *entry;
> +
> +       guard(mutex)(&mdev_context->lock);
> +
> +       list_for_each_entry(entry, &mdev_context->contexts, list) {
> +               if (entry->entity =3D=3D entity)
> +                       return media_entity_context_get(entry);
> +       }
> +
> +       return ERR_PTR(-EINVAL);
> +}
> +EXPORT_SYMBOL(media_device_get_entity_context);
> +
>  #if IS_ENABLED(CONFIG_PCI)
>  void media_device_pci_init(struct media_device *mdev,
>                            struct pci_dev *pci_dev,
> diff --git a/drivers/media/mc/mc-entity.c b/drivers/media/mc/mc-entity.c
> index b28e1830378f..0b4d2127efb6 100644
> --- a/drivers/media/mc/mc-entity.c
> +++ b/drivers/media/mc/mc-entity.c
> @@ -1724,5 +1724,6 @@ EXPORT_SYMBOL_GPL(media_entity_init_context);
>
>  void media_entity_cleanup_context(struct media_entity_context *ctx)
>  {
> +       media_device_unbind_context(ctx);
>  }
>  EXPORT_SYMBOL_GPL(media_entity_cleanup_context);
> diff --git a/include/media/media-device.h b/include/media/media-device.h
> index 2d2d2e2a8946..e8f5beca6720 100644
> --- a/include/media/media-device.h
> +++ b/include/media/media-device.h
> @@ -19,10 +19,73 @@
>
>  #include <media/media-devnode.h>
>  #include <media/media-entity.h>
> +#include <media/media-fh.h>
>
>  struct ida;
>  struct media_device;
>
> +/**
> + * struct media_device_context - Media device context
> + * @mdev: The media device this context is associated with
> + * @refcount: The kref reference counter
> + * @lock: Protects the entities contexts list
> + * @contexts: List of entity contexts associated with this media device =
context
> + * @initialized: Flag set to true by media_device_init_context()
> + *
> + * A media device context is created every time the media device gets op=
ened by
> + * userspace. It is then uniquely identified for applications by the num=
erical
> + * file descriptor returned by a successful call to open() and is associ=
ated
> + * with an instance of &struct media_device_fh.
> + *
> + * Media device contexts are ref-counted and thus freed once the last re=
ference
> + * to them is released.
> + *
> + * A media device context groups together the media entity contexts regi=
stered
> + * on a video device or v4l2 subdevice that has been associated with a m=
edia
> + * device context. The association between a media entity context and me=
dia
> + * device context is called 'bounding', and the result of bounding is to=
 create
> + * an 'execution context' independent from other execution contexts.
> + *
> + * An entity context is bound to a media device context by a call to the
> + * VIDIOC_BIND_CONTEXT ioctl on video devices and by a call to
> + * VIDIOC_SUBDEV_BIND_CONTEXT on subdevices by userspace. The bounding o=
peration
> + * groups together entity contexts to the same media device context. As =
video
> + * devices and v4l2 subdevices devnodes can be opened multiple times, ea=
ch file
> + * descriptor resulting from a successful open() call can be bound to a
> + * different media device context.
> + *
> + * Creating execution contexts by bounding video entity contexts to a me=
dia
> + * device context allows userspace to effectively multiplex the usage of=
 a
> + * media graph and of the device nodes that are part of it.
> + *
> + * In order to create an execution context userspace should:
> + *
> + * - Open the media device to create a media device context identified b=
y the
> + *   file descriptor returned by a successful 'open()' call
> + * - Open the video device or v4l2 subdevice and bind the file descripto=
rs to
> + *   the media device context by calling the VIDIOC_BIND_CONTEXT and
> + *   VIDIOC_SUBDEV_BIND_CONTEXT ioctls
> + *
> + * All devices bound to the same media device context are now part of th=
e same
> + * execution context. From this point on all the operations performed on=
 a file
> + * descriptor bound to a media device context are independent from opera=
tions
> + * performed on a file descriptor bound to a different execution context=
.
> + *
> + * Binding an entity context to a media device context increases the med=
ia
> + * device context reference count. This guarantees that references to me=
dia
> + * device context are valid as long as there are valid entity contexts t=
hat
> + * refers to it. Symmetrically, unbinding an entity context from a media
> + * device context decreases the media device context reference count.
> + */
> +struct media_device_context {
> +       struct media_device *mdev;
> +       struct kref refcount;
> +       /* Protects the 'contexts' list */
> +       struct mutex lock;
> +       struct list_head contexts;
> +       bool initialized;
> +};
> +
>  /**
>   * struct media_entity_notify - Media Entity Notify
>   *
> @@ -63,6 +126,13 @@ struct media_entity_notify {
>   *            request (and thus the buffer) must be available to the dri=
ver.
>   *            And once a buffer is queued, then the driver can complete
>   *            or delete objects from the request before req_queue exits.
> + * @alloc_context: Allocate a media device context. The operation allows=
 drivers to
> + *                allocate a driver-specific structure that embeds a
> + *                media_device_context instance as first member where to=
 store
> + *                driver-specific information that are global to all dev=
ice
> + *                contexts part of media device context. Returns 0 on su=
ccess a
> + *                negative error code otherwise.
> + * @destroy_context: Release a media device context.
>   */
>  struct media_device_ops {
>         int (*link_notify)(struct media_link *link, u32 flags,
> @@ -71,6 +141,9 @@ struct media_device_ops {
>         void (*req_free)(struct media_request *req);
>         int (*req_validate)(struct media_request *req);
>         void (*req_queue)(struct media_request *req);
> +       int (*alloc_context)(struct media_device *mdev,
> +                            struct media_device_context **ctx);
> +       void (*destroy_context)(struct media_device_context *ctx);
>  };
>
>  /**
> @@ -307,6 +380,149 @@ int __must_check __media_device_register(struct med=
ia_device *mdev,
>   */
>  void media_device_unregister(struct media_device *mdev);
>
> +/* ---------------------------------------------------------------------=
--------
> + * media device context handling
> + */
> +
> +/**
> + * media_device_context_get - Increase the media device context referenc=
e count
> + *                           and return a reference to it
> + * @ctx: The media device context
> + */
> +struct media_device_context *
> +media_device_context_get(struct media_device_context *ctx);
> +
> +/**
> + * media_device_context_put - Decrease the media device context referenc=
e count
> + * @ctx: The media device context
> + */
> +void media_device_context_put(struct media_device_context *ctx);
> +
> +/**
> + * media_device_init_context - Initialize the media device context
> + *
> + * @mdev: The media device this context belongs to
> + * @ctx: The media device context to initialize
> + *
> + * Initialize the fields of a media device context. Device drivers that =
support
> + * multi context operations shall call this function in their implementa=
tion of
> + * media_device_operations.alloc_context()
> + */
> +int media_device_init_context(struct media_device *mdev,
> +                             struct media_device_context *ctx);
> +
> +/**
> + * media_device_cleanup_context - Cleanup the media device context
> + *
> + * @ctx: The media device context to clean up
> + *
> + * Cleanup a media device context. Device drivers that support multi con=
text
> + * operations shall call this function in their implementation of
> + * media_device_operations.destroy_context() before releasing the memory=
 allocated
> + * by media_device_operations.alloc_context().
> + */
> +void media_device_cleanup_context(struct media_device_context *ctx);
> +
> +/**
> + * media_device_bind_context - Bind an entity context to a media device =
context
> + *
> + * @mdev_context: pointer to struct &media_device_context
> + * @context: the entity context to bind
> + *
> + * This function creates a mapping entry in the media device context tha=
t
> + * associates an entity context to the media entity it belongs to and st=
ores it
> + * in a linked list so that they can be retrieved later.
> + *
> + * Binding an entity context to a media device context increases the med=
ia
> + * device context refcount.
> + *
> + * The intended caller of this function are the VIDIOC_BIND_CONTEXT and
> + * VIDIOC_SUBDEV_BIND_CONTEXT ioctl handlers that bind a newly created e=
ntity
> + * context to a media device context.
> + *
> + * Returns 0 on successs, -EINVAL otherwise.
> + */
> +int media_device_bind_context(struct media_device_context *mdev_context,
> +                             struct media_entity_context *context);
> +
> +/**
> + * media_device_unbind_context - Unbind an entity context from a media d=
evice
> + *                              context
> + *
> + * @context: the entity context to unbind
> + *
> + * An entity context is unbound from a media device context when it is h=
as no
> + * active users left (or, in other words, when its reference count drops=
 to 0).
> + *
> + * Unbinding an entity context from a media device context decreases the=
 media
> + * device context refcount.
> + *
> + * Returns 0 if the context was bound to a media device context, -EINVAL
> + * otherwise.
> + */
> +int media_device_unbind_context(struct media_entity_context *context);
> +
> +/**
> + * media_device_context_get_from_fd - Get the media device context assoc=
iated with a
> + *                                   numerical file descriptor
> + *
> + * @fd: the numerical file descriptor
> + *
> + * A media device context is created whenever the media device devnode i=
s opened
> + * by userspace. It is then associated uniquely with a numerical file de=
scriptor
> + * which is unique in the userspace process context.
> + *
> + * This function allows to retrieve the media device associated with suc=
h
> + * numerical file descriptor and increases the media device context refe=
rence
> + * count to guarantee the returned reference stays valid at least until =
the
> + * caller does not call media_device_context_put().
> + *
> + * Caller of this function are required to put the returned media device=
 context
> + * once they are done with it.
> + *
> + * The intended caller of this function are the VIDIOC_BIND_CONTEXT and
> + * VIDIOC_SUBDEV_BIND_CONTEXT ioctl handlers which need to get the media=
 device
> + * contexts associated to a numerical file descriptor.
> + */
> +struct media_device_context *media_device_context_get_from_fd(unsigned i=
nt fd);
> +
> +/**
> + * media_device_get_entity_context - Get the entity context associated w=
ith
> + *                                  a media entity in a media device con=
text
> + *
> + * @mdev_context: pointer to struct &media_device_context
> + * @entity: pointer to struct &media_entity that the entity context is
> + *         associated with
> + *
> + * An entity context is uniquely associated with a media device context =
after it
> + * has been bound to it by a call to the VIDIOC_BIND_CONTEXT or
> + * VIDIOC_SUBDEV_BIND_CONTEXT ioctls. This helper function retrieves the=
 entity
> + * context in a media device context for a specific entity that represen=
ts a
> + * video device or a v4l2 subdevice.
> + *
> + * The reference count of the returned entity context is increased to gu=
arantee
> + * the returned reference stays valid until the caller does not call
> + * media_entity_context_put() (through the video device and v4l2 subdevi=
ce
> + * context_put() helpers).
> + *
> + * Drivers are not expected to call this function directly but should in=
stead
> + * use the helpers provided by the video_device and v4l2_subdevice layer=
s,
> + * video_device_context_get() and v4l2_subdev_context_get() respectively=
.
> + * Drivers are always required to decrease the returned context referenc=
e count
> + * by calling video_device_context_put() and v4l2_subdev_context_put().
> + *
> + * If no entity context has been associated with the media device contex=
t
> + * provided as first argument an error pointer is returned. Drivers are
> + * required to always check the value returned by this function.
> + */
> +struct media_entity_context *
> +media_device_get_entity_context(struct media_device_context *mdev_contex=
t,
> +                               struct media_entity *entity);
> +
> +/*----------------------------------------------------------------------=
--------
> + * Media entity handling
> + */
> +
>  /**
>   * media_device_register_entity() - registers a media entity inside a
>   *     previously registered media device.
> diff --git a/include/media/media-fh.h b/include/media/media-fh.h
> index 6f00744b81d6..70331d3e3470 100644
> --- a/include/media/media-fh.h
> +++ b/include/media/media-fh.h
> @@ -13,6 +13,8 @@
>
>  #include <media/media-devnode.h>
>
> +struct media_device_context;
> +
>  /**
>   * struct media_device_fh - File handle specific information on MC
>   *
> @@ -22,6 +24,8 @@
>  struct media_device_fh {
>         struct media_devnode_fh fh;
>         struct list_head mdev_list;
> +
> +       struct media_device_context *context;
>  };
>
>  static inline struct media_device_fh *media_device_fh(struct file *filp)
>
> --
> 2.56.1
>
