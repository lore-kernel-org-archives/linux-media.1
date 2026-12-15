Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343891;
	b=mFyCyJh6lsyl+aPLSnRcNMLbaKIPJkfXBAMh03qTuAsey3Xetv/x+htzE1cr1YK7fT73
	 NwfNXXS7WuNhWi/KeSoq4ndw5U88MwUGbDpsBoPg4GsPDsmG4D0snFlm0V8TMVR0AZeLy
	 t0jaUmJuCxDsFS4pcTbQUNhBLbWOoaDQWVV7Qi5+skLSR8DxQzDx2Od60N520DFfJmxHY
	 lfq5XXhweQx3LzcsJBUtIErRV5m/fiwDPp6Z1VPXJDa/XcAoy7ezOY9xZdQKFrRU12Yr3
	 6Os8w4q4eJ5ZaMpJWzoPPtYbM2TtZ/alUHIq0UVeN6y9uL3fGpkssysKgkPbQfk+V4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bkq0GUNywQdbco6MxNhCUbxg7I/5wx9bWT5mGkwVqxQ=;
	b=KDP4em1UwkdvvOu/EqEbMwD0+KmenR3EDl/56+WSeYGUFmw8eUMsOAlEsxDltteSlVX5
	 sH7k63h5xY9h9nScyi5eDe0Dn1X+PzDqatOh+72N41+obFUpkDcfbNv9C4KVWiZ8eJyiG
	 oLRyD3KYWeSQ+GOQyel0mkejvjPees9ru6NhWBT5DyDoZ123urDAzGUXlTKeTuTMl4sAA
	 pNAK7gf2WuHoH5P4954FQ3FvPLBwkDMA+TiUgk87gIrKj+8ll8xJN4V3Oz3Wt9P4P1fO3
	 gBvSGcJiCoPd2CPNy53PvDcIwQX4zyl4/1TZz0cakTocbSYEeadaqBGaKL1FawjBA8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L7hCUlIi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PpO3Tnu5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7659E606A321
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7659E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L7hCUlIi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PpO3Tnu5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1YQE1263467
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:11:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bkq0GUNywQdbco6MxNhCUbxg7I/5wx9bWT5mGkwVqxQ=; b=L7hCUlIi0e0lQ+Aa
	1P7M3pSCwrSarY/oU5acqO0pLwB48kGTLwZQCwoFVOeizBhUiHXKh5hEuBH2nDLn
	vPBByykT5uEd63s5g9fnjRoXD5C5rUniSkA806E+Lpach7XDRcgVGL7lz/iUCCTp
	92nmwRGyPpxAbE6vgZNd0RvFIHqR5EQiRvP1qJIdJXnHdrPnDXOqRAgT2HA0Fw+U
	8rgS0NkvtrujNYkbYSRNdZz6eY9/E5gMZe3mAb7CEiB9/pAxJFw1jqXzhoMS78nf
	vwZaygU855+F1bZwNYOqLKjhN7fnPn5Ub39Ay/OQi2tY0kXZKDQXVe6lLfaTM9oJ
	ag05tg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf36ag-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:11:30 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so179662485a.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 06:11:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343889; cv=none;
        d=google.com; s=arc-20260327;
        b=WD6BZRVmL5I/e3OMcpYEPZyvk2w0r9TWE06Q+4Ck3NgdigZ/fGf/5KBA4kLElbMMk9
         m207dMf9sZIq0SZloim3CQVbozhDvcn9QRCcj4qhstUrIYpSI/OAiFSYxGzWoxYgyHPY
         SHWDQOh88avtqUjdE0ZqgNNSRJBicecaPk7ZbmbRsrQ6jBuvIEFZI7mkz+Z0uHu/3VwB
         pdCY2mQ4y/TUgxUvUrN/ZE/NTPJuzTfzohv+9hBEpefgMbJe0kJLNk88fkWXbPn2R6vB
         MSLUY0sCJrvW8OUExOIpW2p2y1iuxgv7yUXUq2Oc+JMiawr0gN9u3nC5grqVUAQrkiVy
         CGFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bkq0GUNywQdbco6MxNhCUbxg7I/5wx9bWT5mGkwVqxQ=;
        fh=LjB31JuxAafIpRrIaD2yPtsAUgNWRC/cARK6o52XVA8=;
        b=BX2gWQoNrBrL2rknNqv6iQPu41EV3/M+mWPHr8qwS6kmtgO0fKK9J40qokzJMVGoM3
         XB7uLXQXn74GdQ8OI87Ir2P3HK+iVdZT9JZ+qyxawYL/XPcqYd39RzVonahiHsqnffMf
         xae0aFjboVR4jNgC46rEYAFVc3an5hdTEbr/jrBVaLIiIsg/LIgZ8w+1r73JtvyNfWD2
         AjCpcNIYCgyxIDh3ZzcdhrB/Iq5+03CgXg3iJOkNUTWl+RRkyKiwQ87qJEeeupt7lEk4
         1M1VdF+oIQJB7Ri6MlqobCR7DWpp1lDN+kDsc6Ae/lL+cdKehbo6iHFowY/mw86SDZrF
         rKqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343889; x=1797948689; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bkq0GUNywQdbco6MxNhCUbxg7I/5wx9bWT5mGkwVqxQ=;
        b=PpO3Tnu55vZuUo39PrNgn1zFK20IX1Z2fU9KIWFgCS5771zCH3GHyXIfh63XhP/OeY
         6FUhr6itjXnvYeIuuBuNVpLRwH485vKSC8t4n37ijjISt7sarqD5MBRhi/VGyA7OQk9W
         y2JJrit5gBLfVLCIg0wsIWb/G2BSz9/X8Rdg/VLtV6zcouBCoYs/kUFtjQo1aznMjmjP
         7UY1UGZAEQN86zmShQI7UJCmuPkXj6Hn8uhwU2Vx06OoxXhciTdTJLbQ2b+2OUtSJGAd
         sf74sAbF2UCp8Uqw+lCbuk1Ctsw7hH3kPzA3CwDlGZmX9h+dxNwY9836wKYJv3zTI/ba
         ZUiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343889; x=1797948689;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bkq0GUNywQdbco6MxNhCUbxg7I/5wx9bWT5mGkwVqxQ=;
        b=1qXYoUs0KPToxUYGAJ0yKDHzW5zNRH44+Z12zYIo3TNJD7s+o0aHiHIeaLfKEymflg
         LS6hLLm5La/7966qvefeZeyWjgFbhdcuQz6ecX6abzWcueb05GHwxxgZLu9DtCKzDmag
         wnmJZdw9IDhZpgg9skbnTgvOS9jexESUg3Mn5DwOIoX2N3zm/kxYzwMUOV6FM5E4rHzh
         E0VYrO3rSpop5Q9B0yOfjYxcQK4nKZImYDl3AMiRbJSVVGX6QGAnP7OokLl4dQxfluq9
         0imSk8H+kAg2QypCkGP9fXZpStkrnxo6Onlt5Nb1lXaqNPbjN+lSaPahxPQVwZwqgNz1
         RUSA==
X-Gm-Message-State: AB4q+uH9v6PIyrBy+YI/ViTlaicBzX+vRka2FV8iaAWhiOCcXJ4Ly1Hr
	d5PsSCO6pqpAdeZctOwtCc4tzhewOPuxXvRRxwIVWqNVjbzds7RRRyRNvBG34Z6rcwfA6V9tm+3
	yrYKHYcG5xUxLHiXKTdSitSDqu+4VZueAdfKjJrOVTdidlP4JOI9/rlICYzE6zaZ+BN0X8ngI99
	Up4uu/GYZj4cxxu0uYL/tTQRzn0tDZRLKJj6mL9d3Q
X-Gm-Gg: AZFdTZe7FTabChzx0smuMApFPSKSHQTnZZmdxQOEN/EED+Gv6OTk9sdkHqMUbPAXaHn
	GnIIt4/CvLKc6H0FecAtzwXWqePzXzrAt+S87nwcYp0SjZ6OKdcHZ2NA52Weowgxw9eaHUKVZub
	dErfizmnVGkQqEatxXuFoS+qK52da/SmRoOYCXKPw4DFNPoWbaFIc83m3qu/o4mpOA0Uv0cG1BC
	hm5vmtSK68ueu3zpSDmTisXLfzmrsb1FQyoTTfRy3y9oIwzf31i7e1Ogg4Slrf5m7tzHlMDoq89
	f3yGc/UX5OYqyAtnstlQds9YsFbeD2gLfWFEyUs=
X-Received: by 2002:a05:620a:294d:b0:94c:98ae:1416 with SMTP id af79cd13be357-94c98ae163emr1074396985a.16.1797343889397;
        Tue, 15 Dec 2026 06:11:29 -0800 (PST)
X-Received: by 2002:a05:620a:294d:b0:94c:98ae:1416 with SMTP id
 af79cd13be357-94c98ae163emr1074387985a.16.1797343888665; Tue, 15 Dec 2026
 06:11:28 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-sof-ts-v1-1-5437ce4b3933@oss.qualcomm.com>
In-Reply-To: <20261202-sof-ts-v1-1-5437ce4b3933@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:11:17 +0100
X-Gm-Features: Aa3M54o6q7ZbirBBB4ZBIrJJBDGp86ngx31jrKzNzrZfyn3MzGwW25o76-pXGys
Message-ID: <CAFEp6-1OvZkf28QEtMQYmCxeS9qpfeBwdfLhVTm6LqmXMH8zow@mail.gmail.com>
Subject: Re: [PATCH] media: v4l2-event: Allow drivers to provide the event timestamp
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, gjorgji.rosikopulos@oss.qualcomm.com,
        bryan.odonoghue@linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: diE8MkxxTiHtl1KCbj0ROJT-bc9U6lef
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfXxdN3U0erK7UH
 tyEjyaRIqyz2dUt4cl2yxuvKFft8AGFGY5prBpvIBLe4G3q8ZPaUwOEAI3kEUaH+sLcngxwLtb+
 MxHiL+0LtTjVv0VeygLsN015DNaC4pDahvHoOG/AeOUShSckj1MTWxAdTYp7SrBhsE+iCRJq3LB
 sP0V5oyXmhy4AoJS7Uu7YJfN1iR9/vhoeSv9A0FF7r7Lqty9zCLRTXlphJ6bvZn/zzar0yAp+Sl
 +0LRr5ARWACDOXcc+m+MPv63YUWCfPR22zUpRvMtRBkwRSIeBo4cmw3t+eiOte00bLhpWQWO7Nz
 9TzWAM9LAaKnZVrX1+W94emcBBwEqD3LbYSUAaB4RllNxPuRdCo8CGadZCPAsvWxhiFl3fEoEQy
 9mLRrKyouaFVu6/q9cG0ytfbyPnmqg==
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b214a92 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=QtTWlI7_gZWTPw3u8ukA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX/4vzMEOhXLA3
 RcqcUVEwhRM091zL8xmqO0JqyXtG/G5qvTQ6QCmR6Zdclz4POYgyD676GCGLjSjLebn5MYGhsVt
 YzGFvMn9KgmEhgfqU251tpyIpT2Y6DY=
X-Proofpoint-ORIG-GUID: diE8MkxxTiHtl1KCbj0ROJT-bc9U6lef
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150056

Hi folks,

On Wed, Dec 2, 2026 at 6:15=E2=80=AFPM Loic Poulain
<loic.poulain@oss.qualcomm.com> wrote:
>
> The timestamp reported to userspace for a V4L2 event is taken when the
> event is queued, which for an event signalling a hardware occurrence is
> only as good as the latency between the two. A CSI decoder able to latch
> the start-of-frame against the system counter knows that time to within a
> few microseconds, whereas the interrupt handler that gets to queue the
> event can be hundreds of microseconds late and is not consistent about
> it.
>
> Take the timestamp from the event when the driver filled it in, falling
> back to the current time when the field is unset. Drivers have had no
> reason to set it so far, and every in-tree caller either uses a
> designated initialiser or memsets the event, so the field reads as zero
> everywhere today.
>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

Any feedback would be greatly appreciated.

Regards,
Loic

> ---
>  drivers/media/v4l2-core/v4l2-event.c | 15 +++++++++++++--
>  include/media/v4l2-event.h           |  8 ++++----
>  2 files changed, 17 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/media/v4l2-core/v4l2-event.c b/drivers/media/v4l2-co=
re/v4l2-event.c
> index 17d3c53c0d93b3f5fe28db6e2243935d3c17ed38..c63891d7d80bca2ab2b278ee4=
47bd6021dbf3db5 100644
> --- a/drivers/media/v4l2-core/v4l2-event.c
> +++ b/drivers/media/v4l2-core/v4l2-event.c
> @@ -153,6 +153,17 @@ static void __v4l2_event_queue_fh(struct v4l2_fh *fh=
,
>         wake_up_all(&fh->wait);
>  }
>
> +static u64 v4l2_event_ts(const struct v4l2_event *ev)
> +{
> +       struct timespec64 ts =3D {
> +               .tv_sec =3D ev->timestamp.tv_sec,
> +               .tv_nsec =3D ev->timestamp.tv_nsec,
> +       };
> +       u64 ns =3D timespec64_to_ns(&ts);
> +
> +       return ns ? ns : ktime_get_ns();
> +}
> +
>  void v4l2_event_queue(struct video_device *vdev, const struct v4l2_event=
 *ev)
>  {
>         struct v4l2_fh *fh;
> @@ -162,7 +173,7 @@ void v4l2_event_queue(struct video_device *vdev, cons=
t struct v4l2_event *ev)
>         if (vdev =3D=3D NULL)
>                 return;
>
> -       ts =3D ktime_get_ns();
> +       ts =3D v4l2_event_ts(ev);
>
>         spin_lock_irqsave(&vdev->fh_lock, flags);
>
> @@ -176,7 +187,7 @@ EXPORT_SYMBOL_GPL(v4l2_event_queue);
>  void v4l2_event_queue_fh(struct v4l2_fh *fh, const struct v4l2_event *ev=
)
>  {
>         unsigned long flags;
> -       u64 ts =3D ktime_get_ns();
> +       u64 ts =3D v4l2_event_ts(ev);
>
>         spin_lock_irqsave(&fh->vdev->fh_lock, flags);
>         __v4l2_event_queue_fh(fh, ev, ts);
> diff --git a/include/media/v4l2-event.h b/include/media/v4l2-event.h
> index 3a0e2588361cf451b3dbfc63dfab99550d13cf6a..9cf05cc2b72f355908ad46381=
13d3550286362f5 100644
> --- a/include/media/v4l2-event.h
> +++ b/include/media/v4l2-event.h
> @@ -100,8 +100,8 @@ int v4l2_event_dequeue(struct v4l2_fh *fh, struct v4l=
2_event *event,
>   * The event will be queued for all &struct v4l2_fh file handlers.
>   *
>   * .. note::
> - *    The driver's only responsibility is to fill in the type and the da=
ta
> - *    fields. The other fields will be filled in by V4L2.
> + *    The driver's responsibility is to fill in the type, the data field=
s
> + *    and optionally the timestamp. The other fields will be filled in b=
y V4L2.
>   */
>  void v4l2_event_queue(struct video_device *vdev, const struct v4l2_event=
 *ev);
>
> @@ -115,8 +115,8 @@ void v4l2_event_queue(struct video_device *vdev, cons=
t struct v4l2_event *ev);
>   * The event will be queued only for the specified &struct v4l2_fh file =
handler.
>   *
>   * .. note::
> - *    The driver's only responsibility is to fill in the type and the da=
ta
> - *    fields. The other fields will be filled in by V4L2.
> + *    The driver's responsibility is to fill in the type, the data field=
s
> + *    and optionally the timestamp. The other fields will be filled in b=
y V4L2.
>   */
>  void v4l2_event_queue_fh(struct v4l2_fh *fh, const struct v4l2_event *ev=
);
>
>
> ---
> base-commit: 799dd936553182df5770dde7f38d94c8337df75a
> change-id: 20261202-sof-ts-1e86823dbb50
>
> Best regards,
> --
> Loic Poulain <loic.poulain@oss.qualcomm.com>
>
