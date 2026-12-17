Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524689;
	b=tOt990OnHgt6Grib3OuGu4lOTWqVT8IOm9GoYNZZ91b0gMRKHjXlLlqdU7q4Ne8A2p68
	 zjjBoaKS1D97g4RPYNxDbYgoF8ewZHtTOA3PrImJu7BK1azAXxYWwTNPDoacMEAGgz0ar
	 Rc6Tfn7SdWnKnrJUp7nE377Iun1ZYN6yrfPyywkh5Vz/+Z7PSZp1dNDg6BiSJ6qHLpGPg
	 P/+aMeJwd64s2bkfFImfs6nvmFOME12T8AopIxL1mj507vJeC3cDTU3IL9ajjKsKkNvja
	 xRXtkeFehgymevh/NcmlrxWHdSUS5jCy1VO5xqkn1cHBlfQ1syFQ2EWJOexlYh3hipg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524689;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O8lb/aFNJik5Hlgu4vt48FeiMtuNhX1mdEsv7lqAFeQ=;
	b=mlGJIo5NaaLLGbwHKCupMnk5YJNdVNiXySe/wvd/J028OhWNTobsg+VqW5y89B2Dgrul
	 6iLWG1j0KBqrD1vlxhodlK//7OtLdIVGiFCoAFYHpJ0Uwf4lBqFr04NG12UxDs82xyWzO
	 WO8MYE4kTeLNmhDtPW+RsjUZ6w06H6+SbcIXhdgCdF3PuBsdoXQwdCODtYh4T/wGe4y9K
	 MATQy4EglTgHdBaMIXXOiAOjeBcPv1IHT9dahoMkIq6lFBokzsO+cp9LwjMoQZJCvId3C
	 /x31lVJqYcFz0Vb0yzDJMji1CCa2FU3bQcKf6GF4PSqz6jHfo4+rDbX5xY1gbWSr3iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e4aVjIgr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y0INkJXx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B332F606A323
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B332F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e4aVjIgr;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y0INkJXx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcbDR1021880
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:24:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O8lb/aFNJik5Hlgu4vt48FeiMtuNhX1mdEsv7lqAFeQ=; b=e4aVjIgrDNdmJepM
	TpV6j+faB+RuaCzvl8D1OoJrpn1cfJHVoU5nQYfMkeBT0vknACga/C8apyWB7Nog
	rqj/nZK6VCKzPfa5sm088jDQIKyxKCHPNRH44qIJ0hQzkq6kgERB2F/6X969kzKu
	PvML4Kernz2oUJQrVkQpfPKT8hCiu2Wv74N4hToefDlNUSCp+MX1k/selCTdhl1U
	RduIdu1u6nB5jwA84NEFjMFh9v4eDzwzWnIJnXitc8e45DhAcPQww6XGPSX0SLni
	QPwvHXT8MxW6fGDWRkjhBGP7k9Wj6XY4RPUY1qXJYORS9AqWtcb2kz7jvvIEHtK/
	RZ7+JQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2t3y5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:24:47 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923f6e82993so9738076d6.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 08:24:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524687; cv=none;
        d=google.com; s=arc-20260327;
        b=Ze8vrKFNB/m/xxZ/CR49OUNbFNuJhbzTLQTj5QDzGQuVcYHlnhg/Vp3Iz54TP+QAdW
         HB48WBOIFUB4Vhw8zzI3T4EN6zjloppucNnupl0moYRvpfH+grcOVV2U3ZeAPOJ18X+4
         L0fgKRIFa8pmPqXJVjcmxfmQPneCpYlbejiQoci76XNPydxC6LHxjNwyFZep2DrZtB6P
         XAOjAERAtml2T19/hvoyFB/LBvRtkgiWJ1GgSH5QfFRBlTl7XEGLzS9EbVKhz2NzeZyW
         vRqBkjOOdRNZa0x0Ul0CTeF91NKML8s0fVx9PfQxGbDdq2tnkSpZnNUg2Zd3ijhXdUvS
         fO5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O8lb/aFNJik5Hlgu4vt48FeiMtuNhX1mdEsv7lqAFeQ=;
        fh=040qNVnfyf7OpZbMM4m/xogaDzj5p8XUu4T+s3y0B60=;
        b=Vw8w2y/XV79g7W+vrramL1ubpzdjT4mdiWU49KbULhBbmzttH9kx9nn89OlnqAGs3c
         qqhaHdp+BNoUHWDmOIeHKMkUDG8T3ql4/QyFqODbcxb96E1S56mahVBigYrOa+oGIR0e
         RwD+ADD12DvZNMQ7xyHV+5GsnR7OQYbqBBIRyuotyhNv4a1jdN+aSPwXoZfzxHyz/KAy
         dA7Cet/JkO5WsKD9Kw2piTW1v1hrYk7l/hxOZXLDq2aqkiSkqhS+ohGqDjIAoT8HmyeL
         Ote0V6TKvflz4v3zdMioQmZ+W84aAoJnEziSZeFl8N75Cpcq3mHDki//BSJp+MsOuC8o
         wvxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797524687; x=1798129487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O8lb/aFNJik5Hlgu4vt48FeiMtuNhX1mdEsv7lqAFeQ=;
        b=Y0INkJXx1WZi78c+kiBu2T/Khk4URsZFWM5EG55p+ztCXG+9lHsG4u0ywWvT88HjUm
         iCehMuFC551a1RiDj4UV1RXIIBsW/YNNeJmWkTuiLpZnfpOKcOhGNYcbPYIlybPP2Wjf
         FLFdpwyr/EBaKkLH5Jdt72swg32v4OFFsg/+LbkNY5Nd/FjuKW1CgxyrK8Anm0woYkhX
         BB1/WnjPLBIZtDXwJ/fP0bm31XEc12hQ9YMhrUX7pzYAaJxPB0wIHNrRhxB5Wvzx9HBI
         U4H/j9+Uv3ycH9ESnURhSAChGdUUe95ungBJVbXp8yCEyMmx6Pstg7Y7SGUmXdX4iFFB
         bUpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524687; x=1798129487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8lb/aFNJik5Hlgu4vt48FeiMtuNhX1mdEsv7lqAFeQ=;
        b=SrJReMiPpGwQ1sAwUidtBEKRc1K6NDWdKMyHhyExMF+XqLO1nnaH2ODYIEq3mdraEj
         rZsJhnHM93c+hfNg8p2xave32KeMHmieT59d3fgCKsRD0MAeflUkaYEh0rPN7A5bjsby
         9kf3XWDuT/XP9Roo6Pi6pyP+HQpdrW+FQUfDRkVnF+nPTxfs7HCqzjwkIYmuWHnDcTh3
         MAIv8wwp5thldQeOsUJWvKJXO6A8hwlGip3i5jKCELsRzzd6PhpO4/TQA50HCllg1q/U
         UgxwgRUpEbI2TonK7b4Lo4X7slwnVDbQMf3uk1KSGZeSEqRzMYTOTE6+xjX1F8peaKnq
         S+Ww==
X-Forwarded-Encrypted: i=1; AL+hErFzAqPUuL9a4qv8Z3Xann7WHKVDv2Lnwy06zvTfUP9iBatDd4su3e0L8k1FCJTBGkopdvGLt1PqXm2Jjw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGx9JfVLE91UrdhFDxS3g2hKVHXOIHEFIVubKyOKuzKGR0k7Ajl
	F9QFgZ23hENRJfyh3PCjpABwda5VStYA5iXS1iwuWB3tVd23sPfklUbNDFuahVs/y8BCYXnpwzX
	ra32eyXQHZxuY3CigtmwMtiq8/g2EiZm/FD3tblDkcTqAgAr2A5l0OOf/PDfC01947dyev2rrf7
	ihn5kzuPoG7WLrVtIRIRWkeEiOguHOlnAjaK8/ilJI
X-Gm-Gg: AZFdTZdEkfrwhZO3IVfQTOLqf1ElYSogKSl2oZkEvkxe3O8qV6n59rr1nB/KBC/7az/
	4O2Fx/bkwB5VWzDTekp3+Ds6bhGITZvoEXNE6Ls52HlfHHxGYoJF+pydw2FBU3LfjuYKULdqAQ0
	N/yFOkNQMRwhvfeHU1YMivU3Y6lHQiR6sFBCNrUcFfQTi9gp8R1N+Xal4Ob8UxLpQsujfg6Xntx
	XW1GxNtzMHzXEq8uAilSqVUs11lc/gtq0OyabXalAH0qjHCE+rUTxOcULFhD38ZivWCJ6smnRNf
	vSpADK4ModRA1tqZ47g68nLKEr8jbJPxokp/nNs=
X-Received: by 2002:a05:620a:f02:b0:93c:664e:e212 with SMTP id af79cd13be357-94f11ffdd6amr395717685a.32.1797524686581;
        Thu, 17 Dec 2026 08:24:46 -0800 (PST)
X-Received: by 2002:a05:620a:f02:b0:93c:664e:e212 with SMTP id
 af79cd13be357-94f11ffdd6amr395711485a.32.1797524685941; Thu, 17 Dec 2026
 08:24:45 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com> <20261217-multicontext-v3-15-29a163b875eb@ideasonboard.com>
In-Reply-To: <20261217-multicontext-v3-15-29a163b875eb@ideasonboard.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:24:34 +0100
X-Gm-Features: Aa3M54pQ6JnvS2z-DvT0fD6tMpGKpOThB4FYztrA92vzXCEesZqn6TWVRrNYH0M
Message-ID: <CAFEp6-03_yvPfXze0rkxGiCkGjq1fiA9OO1cZBqRvui3geBRXw@mail.gmail.com>
Subject: Re: [PATCH v3 15/24] media: v4l2_subdev: Introduce default context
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
X-Proofpoint-ORIG-GUID: A-Zv58rAsj7uQlMCmhhcbuGiwec6CY50
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX2UGJnUsHY6Jd
 itWxuksdO8dtx/Rc+GO3nsMZMycP/bNq+hjhUrVwIb8u9jV+WH34P6jmefyo3j0OCNNyte9HKyB
 j881CLyE8pDiCLqdwYk8D6pkOblQX9s=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b240ccf cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=P1BnusSwAAAA:8 a=STMytGDikqAq9TzdN5UA:9
 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX/EEWuUeQhQje
 c7EAv/vDK5q6eDmiZKj9sjmukKB2NzmNX0JGGdABSWRifvVP56Iy1EgBPkqHfaIwAkfSyVq9MxF
 ddlNqQIZwq93/mgB0XxazVsLnb2bfwrK8Bc+mbSrr0Luzs0XOL8kmgf5LzIascFyjCEX/xoNV7h
 wu4EvFD/SIQ00LF5kjzQuahYpZL1DTdPRIuet4Uw2FmDHANHpyP1/F72yVr652g/y6GNnOZ35+Q
 YeAXWb4CoJw6h5wQUY3n+r//S9Zp0KWG+p6I9nZzlhJ4Hj9E/1S0E6dYSOzBdbu+O07AibpjmUB
 eL9volb5MEOqjjX5UALvqTIfOfMz9I/76e6BcUsDvum4WpkloAKAqDgWJY5yao0ZkFbF9YW0RyM
 mMHzXBtouFeetcXnvszT5XQxCgoyjCq3C6H9wJpK7nJ15zyqoTQLhqPtRZxmKavChUeiO2QbxdN
 Zxn1XVIfkiQGPb6Zt1A==
X-Proofpoint-GUID: A-Zv58rAsj7uQlMCmhhcbuGiwec6CY50
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170065

On Thu, Dec 17, 2026 at 10:53=E2=80=AFAM Jacopo Mondi
<jacopo.mondi@ideasonboard.com> wrote:
>
> Introduce a default context for v4l2 subdvice.
>
> Drivers ported to use multi-context support that used to work with a
> non-context aware userspace (which doesn't call VIDIOC_SUBDEV_BIND_CONTEX=
T)
> shall continue to work even if they are context aware.
>
> Provide a default context in the v4l2 subdev and bind it to the media
> device default context when the subdevice is fully registered by
> providing a v4l2_subdev_registered() function.
>
> Release the context when the subdevice gets unregistered by the core,
> providing a v4l2_subdev_unregistered() helper.
>
> Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
> ---
>  drivers/media/v4l2-core/v4l2-device.c | 11 +++-----
>  drivers/media/v4l2-core/v4l2-subdev.c | 50 +++++++++++++++++++++++++++++=
++++++
>  include/media/v4l2-subdev.h           | 29 ++++++++++++++++++++
>  3 files changed, 83 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/media/v4l2-core/v4l2-device.c b/drivers/media/v4l2-c=
ore/v4l2-device.c
> index 67e3073de132..c22f01f04760 100644
> --- a/drivers/media/v4l2-core/v4l2-device.c
> +++ b/drivers/media/v4l2-core/v4l2-device.c
> @@ -146,11 +146,9 @@ int __v4l2_device_register_subdev(struct v4l2_device=
 *v4l2_dev,
>         }
>  #endif
>
> -       if (sd->internal_ops && sd->internal_ops->registered) {
> -               err =3D sd->internal_ops->registered(sd);
> -               if (err)
> -                       goto error_unregister;
> -       }
> +       err =3D v4l2_subdev_registered(sd);
> +       if (err)
> +               goto error_unregister;
>
>         sd->owner =3D module;
>
> @@ -274,8 +272,7 @@ void v4l2_device_unregister_subdev(struct v4l2_subdev=
 *sd)
>         list_del(&sd->list);
>         spin_unlock(&v4l2_dev->lock);
>
> -       if (sd->internal_ops && sd->internal_ops->unregistered)
> -               sd->internal_ops->unregistered(sd);
> +       v4l2_subdev_unregistered(sd);
>         sd->v4l2_dev =3D NULL;
>
>  #if defined(CONFIG_MEDIA_CONTROLLER)
> diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-c=
ore/v4l2-subdev.c
> index a8733566ab81..971606c3f468 100644
> --- a/drivers/media/v4l2-core/v4l2-subdev.c
> +++ b/drivers/media/v4l2-core/v4l2-subdev.c
> @@ -1359,6 +1359,56 @@ const struct v4l2_file_operations v4l2_subdev_fops=
 =3D {
>         .poll =3D subdev_poll,
>  };
>
> +#ifdef CONFIG_MEDIA_CONTROLLER
> +static int v4l2_subdev_register_default_context(struct v4l2_subdev *sd)
> +{
> +       struct media_device_context *mdev_context;
> +
> +       /* If the driver does not support contexts, return here. */
> +       if (!sd->entity.ops || !sd->entity.ops->alloc_context ||
> +           !sd->entity.ops->destroy_context)
> +               return 0;
> +
> +       mdev_context =3D sd->entity.graph_obj.mdev->default_context;
> +       return subdev_do_bind_context(sd, &sd->default_context, mdev_cont=
ext);
> +}
> +#endif /* CONFIG_MEDIA_CONTROLLER */
> +
> +int v4l2_subdev_registered(struct v4l2_subdev *sd)
> +{
> +       int ret;
> +
> +#ifdef CONFIG_MEDIA_CONTROLLER
> +       ret =3D v4l2_subdev_register_default_context(sd);
> +       if (ret)
> +               return ret;
> +#endif /* CONFIG_MEDIA_CONTROLLER */
> +
> +       if (sd->internal_ops && sd->internal_ops->registered) {
> +               ret =3D sd->internal_ops->registered(sd);
> +               if (ret)
> +                       goto err_registered;
> +       }
> +
> +       return 0;
> +
> +err_registered:
> +       if (sd->default_context)
> +               v4l2_subdev_context_put(sd->default_context);
> +       return ret;
> +}
> +EXPORT_SYMBOL_GPL(v4l2_subdev_registered);
> +
> +void v4l2_subdev_unregistered(struct v4l2_subdev *sd)
> +{
> +       if (sd->default_context)
> +               v4l2_subdev_context_put(sd->default_context);

Should we Nullify sd->default_context at some point (same for the
err_registered path above)?

> +
> +       if (sd->internal_ops && sd->internal_ops->unregistered)
> +               sd->internal_ops->unregistered(sd);
> +}
> +EXPORT_SYMBOL_GPL(v4l2_subdev_unregistered);
> +
>  #ifdef CONFIG_MEDIA_CONTROLLER
>
>  int v4l2_subdev_get_fwnode_pad_1_to_1(struct media_entity *entity,
> diff --git a/include/media/v4l2-subdev.h b/include/media/v4l2-subdev.h
> index b82d01f4f64e..624c09cfaaba 100644
> --- a/include/media/v4l2-subdev.h
> +++ b/include/media/v4l2-subdev.h
> @@ -1130,6 +1130,10 @@ struct v4l2_subdev_platform_data {
>   * @active_state: Active state for the subdev (NULL for subdevs tracking=
 the
>   *               state internally). Initialized by calling
>   *               v4l2_subdev_init_finalize().
> + * @default_context: Default context for the subdev, allows to operate
> + *                  context-aware drivers with a context-unaware userspa=
ce.
> + *                  It is initialized when the subdev is registered in
> + *                  v4l2_subdev_registered().
>   * @enabled_pads: Bitmask of enabled pads used by v4l2_subdev_enable_str=
eams()
>   *               and v4l2_subdev_disable_streams() helper functions for
>   *               fallback cases.
> @@ -1182,6 +1186,7 @@ struct v4l2_subdev {
>          * doesn't support it.
>          */
>         struct v4l2_subdev_state *active_state;
> +       struct v4l2_subdev_context *default_context;
>         u64 enabled_pads;
>         bool s_stream_enabled;
>  };
> @@ -1287,6 +1292,30 @@ static inline void *v4l2_get_subdev_hostdata(const=
 struct v4l2_subdev *sd)
>         return sd->host_priv;
>  }
>
> +/**
> + * v4l2_subdev_registered - Subdevice registered notification
> + *
> + * @sd: The subdevice that has been registered
> + *
> + * Notify that a subdevice has been registered by the core. This functio=
n wraps
> + * a call to sd->internal_ops->registered (if available) and instantiate=
s the
> + * default v4l2 subdevice context.
> + *
> + * Returns 0 on success, a negative error code otherwise.
> + */
> +int v4l2_subdev_registered(struct v4l2_subdev *sd);
> +
> +/**
> + * v4l2_subdev_unregistered - Subdevice unregistered notification
> + *
> + * @sd: The subdevice that has been unregistered
> + *
> + * Notify that a subdevice has been unregistered by the core. This funct=
ion
> + * wraps a call to sd->internal_ops->unregistered (if available) and del=
etes
> + * the default v4l2 subdevice context.
> + */
> +void v4l2_subdev_unregistered(struct v4l2_subdev *sd);
> +
>  #ifdef CONFIG_MEDIA_CONTROLLER
>
>  /**
>
> --
> 2.56.1
>
