Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911074;
	b=1zjK+TtHL997trdVUN0xy79AGbamu8Y/8EFxO9eIPOnq5FpDbsEIlFzozLgAcVN3jmYB
	 422m89g+Af1I9y0isgwZTEbxk3fKFgzPxDTMVMNulUsup2UphT8znsKLAizrhGuRX5gAo
	 LimOMgfIMB42ZmpoTSiTw9glD5Idj+nlmFfwlax+ahGAKSn8kUO4eI9r9LgZFzS5TIiXk
	 acqNwqyhW6Kv4bZjgN5zfECKYEdXTUKRuKsRxVeyu65N80EkpqaYuTalCSov0K0VaduQK
	 eav0n7G7cnac09PYKubDqfRuwAmPija6OuRJsG5eMGD5fJO1OQfRvls9ZhqdFc4FSHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=;
	b=nQOLFU6kWUAnY1lOM8BLtm8umS9JCbI/nzIOn4G87RBI1dtehSUd8p8puJZJX1tq1Tqs
	 HWDwsYATRa4ox7NfleGgcBM46C4cPldD9kMA/K7OOGRjDc5WADtZ4xIu1slsNgP2iOqcd
	 rWxi4qvNHAXsRgx2cmPwfR74ngQWaQN6GuiC9rH35pAaAsUGu9Ce8uEgebN68ZPTNK4sT
	 DBszT2EwheaAsUrKWEatEIALRdZITRrvNICwg90zo3JPFTNRsFYbmC/H4pinf3un0V/0c
	 NXKMLIZYLXylhOIfndw8LrrpScLU0pp98mvyDAYHVwb+kP03o2wSbUTvrVXYFSxuNjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+He80Xn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDZAXrXh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4E8606A325
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 13:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4E8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+He80Xn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDZAXrXh
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABe1M64013286
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 13:57:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=; b=b+He80XnQfzZZ0CL
	tECvh23ECGvU9d3TJnJ/XCa4TEU5EWw2A4C6qHnRcCWwwoxVXfh34w1O8RHnfX0Z
	CJOS/xrRcswENXT7vZ4aIVbiqqrr7r0U9LU6p3LN3XwKEFbMgRG9iuKpMrnzh0Dq
	sC2qhrS5Mi6HK9w0eQWfAR9xNnLsnge3dR9pvwOV5jmudblgoiw2DtNFs5AceJKE
	Tu2TVr2XFSacsHeLd0+HcaWipiD/XqBo8zb5umUWaUlTtYiSxYURPeosNHKLYnB+
	H+oQ9gKdHpKII8CMdffQCqu3QICItbQdNF2GkCX5k48a0CfGaNzmFTYiMfIB/ff8
	bBeYtw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9pew-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 13:57:52 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92111028a03so41156926d6.0
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 05:57:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796911070; cv=none;
        d=google.com; s=arc-20260327;
        b=Zth1F8QRgd1lrUvtYOJLo7f29rS7v47EaWeghs56569NyVRi9JsKrMJO2fXNShKJ3L
         BPf+GehA90CMW484/iSc4jY8taxr+UHpfb1hmkcDzbSKzcDXAti+7GfudbUn+DKOmkqV
         KKyQf7/lOGRAwLp/A9svqQj3iEkm5eXTyuhpWriV3BfqB6CCR+dnc7zGK+RnxRuOBngN
         GWv3bz7iMbONC044KjZCXGxNCUTFTLsQt3XYllPo45jWyTh5W2JKsh5JAKcS1tOKNLpR
         qGaWAXN9z0Dj7Lm6jvLV5vpsdQDA8AsjMJkHq9MiED81gd5X5tyhTMyYNETofUL1TaUc
         8xeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=;
        fh=NyEN7ZVAXzu88TtClZ8EAx/ueqesLAa0X4JaCtW3FZ8=;
        b=logYJeVlZ46CQtTsKTzwlSCn8ZxgNaX2aH4knATJpOqsyNIFPrxbtFEmGjW5Ig2D/w
         e/0L6lZkiM6VJuUgx6xpzAakqaSeWoZGTpTTWbTl4H2SVR/y9JO+aeEXSjovQVcPvD0z
         rqii1oLGh+HFEv9vymiAPvs+kNp9dYxWyYCpmCXjUqKGGjqLW1/qn+Dmb4zzjCXbXLLc
         0DNFtSoE99NIYndxvL6msCTEn3YntVseMlBZrLx4720mEcTGwNnm0OgNzAgN+LI4MuFu
         uSVlLr73Vp1K9GnMOj5l6Vp5Fa7uux6E6Mjgy89yyYkAUIjSX+mShFbEF14I6eHO/gJD
         UMrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796911070; x=1797515870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=;
        b=eDZAXrXh0gsrzJ+rIezU1v3H/iH/qtqiXNSnAF9PUiok+ObE7xjaR8GyFLzDSK+xun
         EtqGIPe+VHcglpE7iYYsBnZm5iTG9q0F/B09kbM5PDJ1qYWXaxD+L5N30xRM722c0Mgd
         VF4bvr6s9iXGzHuSGiCwwUR0odCIcrrj64tVSnIR5N1+e+im1p0GqUoOBjzkis/Y+VuS
         TW2sGygc3VxChVav3fGWmvncSOBxtDc82CgwuSMt/N5jLwVwr8yEv+loXnkVXGODes2X
         CkVeNwhIEZnEMWTnRiP+t1Kbc/r06zT42avmuW4jxJqwfjTpnCCZple2h93tm0PkVKS8
         GZGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911070; x=1797515870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HoWme5noOEK/X9nncy1MI3F2eiQpnSjAI+E7enM3f0A=;
        b=Xa2hq2uctfin5QIua9NHww6s7GSAxXdahoGSS+zNGNHWFLW0BOmrZuc19qveLUpvd5
         EiCXQgNkJs99HnuoyjZRQ60BJlXskbyFkdJVMyzjUv0D25Vs1TZCvYvfyfwDF7TMhTAB
         RWbxjXSakQt5pZRjDqo9VQk/YlhPeBfIp21KLc+Bqa1mknwmZl43lpUG6TLuwsV7B01z
         CWqu6tlrmHPKDrXHK1IYqXoetuTjjWdRgn87HgJ9cttQNoMbDTjqQTd/svLstg13x5o3
         K9JmlUYoOmheQ572uxlPnN8R9TaFIM5sG4wA1Fh5Mnj2JyBPu2GlZxdU3SG/U5508oGe
         V0yA==
X-Forwarded-Encrypted: i=1; AL+hErGVGXTrSGe1iD4Sz7MYHm2o/jv3PFwGWq/ST19x7umLK8/uvfcO9MA+oKFJxBkyouvABnRweIE7fi5yVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHtwi8XRzvdxC7v2ILidPaRzEh/Bnlyt9K9+8Z+U8SND8RcEyva
	WqaNJKVsaVA5J0CkxVKAlBzzUGiYLNGb5rEAK/cMgaSMdqBSbhW/0XMdeYMt4EbtfJRUNT2sz95
	kjAVlI0xmMvmhLQLoEXbSVQm9ICj0V+ySc62cEjff7hmbH9CR8gwbIzpOMIUcs5SGHa8KIMgYkB
	09hPg2+NSzx9FJbLiGKbQrzUgaVd0TuXiCKgCmw4yV
X-Gm-Gg: AZFdTZekiGH4ErmOQFHsfyWWSCizsLBdJdCcWeV8S7aMaAbsQNywS1GQBBQKgSJ55dl
	Gt7RUBc5PG9VFFx+GezN5tpxqFY3TDqCdRTVyUGY/KuTsVfyFwO4NugOU15RNeXKwQi2HwmTtzI
	SALvOK7fZ9MGg/mbVCOvArmqe0RuCU4upM7slJKxXQX322C+jrtpMTnpwU2Oc93LtE7g98HofQO
	vZLOl/7CLTm8gVtFGO1nfLWxrEHBZwv7NAlQNxEtHOdz6uR/0zXZbW5FuOuUAnciuxp8doaYdRa
	xpp0usmGK82pzkn4N+ZOY+ldtpzT
X-Received: by 2002:a05:6214:508f:b0:921:3766:8301 with SMTP id 6a1803df08f44-923c36bb09emr92952476d6.30.1796911070238;
        Thu, 10 Dec 2026 05:57:50 -0800 (PST)
X-Received: by 2002:a05:6214:508f:b0:921:3766:8301 with SMTP id
 6a1803df08f44-923c36bb09emr92952086d6.30.1796911069581; Thu, 10 Dec 2026
 05:57:49 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210125438.1009023-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261210125438.1009023-1-yuanfuxie@stu.pku.edu.cn>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:57:39 +0100
X-Gm-Features: Aa3M54oliN4bt8tWklqSlvb5fh3_DgltY2zQKaKntFjK181wiRMKBVYsn6sKcCA
Message-ID: <CAFEp6-38B9TTvERBNk-Z=Hv6GD+Dut+L8MDXz6+KJtBfYLYEKw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: set vdev drvdata before registering it
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1aafe0 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=IevqP2JQML44671D0EUA:9
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: Bb9Yh45N4tOJFTg2D9My91UANOrXpF-c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX6h8wdDtxnVe7
 +Y/JyBZTj9/2ira564LmRjiU09emf/WMGyIKsldFzsg+P3Yq75S5RZRQtG+R+MR76OcphHi109K
 B0Kj84D/51YViWacF8/NG2c/WszmV62txC5NWXSQfZ2m8FQ2wE1I9Uchz9KcmfMRH20VL285b2i
 kyoAVhpINPJOZJ2nkNhhxOCICOlhdM8ZkLQoNPOahm3YuUKEtv30dBRmJlAFg9faHbhzwMGoY96
 Rh9XpEputtsM52VnxkC/cjt5hlsUYYdgf4OQpd10UvclgBHL4enDRW8w1bJEChvjyIX1yO+JPus
 y8jVra7KnunicXM7xtLAf2xa8oMYzYTMgxkitppXMo625EetvyExNbIo0HZmpTAfbm9wJ/IsLl7
 Ibu0yIJQl9S0wBboPx/50HoD/blMiRHNr8eviQrI61TDZqyMG8yYqDbLgUqLqB4bdC5wV5cFiuc
 f0tBaq9zT4ybroI041w==
X-Proofpoint-GUID: Bb9Yh45N4tOJFTg2D9My91UANOrXpF-c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfXzRuyTALqH2Un
 zOcVKwNnXydiCBF+U8pZRnzg3O8UvI3SnvQ+5tS7o5UJiw5fpeSxeJ059w9F1yChdo6EXCmIcx1
 KZWL1ziYu+V37WUUe3GdyeYX+YCHoGU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055

On Thu, Dec 10, 2026 at 1:54=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.c=
n> wrote:
>
> msm_video_register() publishes the video device node with
> video_register_device() and only afterwards assigns the driver data
> with video_set_drvdata().  As soon as video_register_device() sets
> V4L2_FL_REGISTERED, the character device is openable and
> __video_do_ioctl() lets ioctls through to the driver callbacks, but
> video_drvdata() still returns NULL until video_set_drvdata() runs.
> An ioctl(VIDIOC_ENUM_FMT) arriving in that window reaches
> video_enum_fmt(), which dereferences video_drvdata(file) unconditionally
> and reads video->type on a NULL pointer, crashing the kernel with a
> NULL pointer dereference:
>
>   BUG: KASAN: null-ptr-deref in video_enum_fmt+0x5f/0x280 [qcom_camss]
>   Read of size 4 at addr 00000000000009f0 by task v4lpoke/88
>   Call Trace:
>    video_enum_fmt+0x5f/0x280 [qcom_camss]
>    v4l_enum_fmt+0x115/0x22d0
>    __video_do_ioctl+0x317/0x650
>    video_usercopy+0x3a2/0xa00
>    v4l2_ioctl+0xd6/0xf0
>    __x64_sys_ioctl+0xc6/0x110
>    do_syscall_64+0x116/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> Move video_set_drvdata() before video_register_device().  The vdev
> pointer and the video struct are already fully set up at that point,
> and video_set_drvdata() only writes dev.driver_data of the zeroed,
> not-yet-registered device, which device_initialize() does not clear.
> This matches the ordering used by other V4L2 drivers, e.g. vivid.

The commit message is overly verbose for such a simple issue, could
you please simplify. This is just a logical ordering problem, the
video ops can be invoked as soon as the video device is registered, so
drvdata must be initialized before that point.

>
> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video devi=
ce nodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/media/platform/qcom/camss/camss-video.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> Tested on a v7.3 KASAN + LOCKDEP x86_64 test kernel (driver built via
> COMPILE_TEST, probe driven to the registration point by a stub platform
> device): with the unpatched driver, an ioctl(VIDIOC_ENUM_FMT) issued
> inside the registration window crashes the kernel 3/3 runs; with this
> patch, the same ioctl in the same window returns 0 and nothing crashes.
> The window was widened to 3 s by a kretprobe on
> __video_register_device(); it is a few instructions long in an
> unmodified kernel.  On master b83b037f934ea2bc only git am (clean) and
> checkpatch --strict (clean) were run; the touched file is byte-identical
> (blob 0852eb6f1315) on current master e844957d87c06463 and on v7.3.8.
> A reproducer package is available privately.
>
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/me=
dia/platform/qcom/camss/camss-video.c
> index 0852eb6f1315..22c03be7849c 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -739,6 +739,7 @@ int msm_video_register(struct camss_video *video, str=
uct v4l2_device *v4l2_dev,
>         vdev->queue =3D &video->vb2_q;
>         vdev->lock =3D &video->lock;
>         strscpy(vdev->name, name, sizeof(vdev->name));
> +       video_set_drvdata(vdev, video);
>
>         ret =3D video_register_device(vdev, VFL_TYPE_VIDEO, -1);
>         if (ret < 0) {
> @@ -747,7 +748,6 @@ int msm_video_register(struct camss_video *video, str=
uct v4l2_device *v4l2_dev,
>                 goto error_video_register;
>         }
>
> -       video_set_drvdata(vdev, video);
>         atomic_inc(&video->camss->ref_count);
>
>         return 0;
> --
> 2.43.0
