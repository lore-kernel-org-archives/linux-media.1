Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304279;
	b=WkoGTd5WlphgrUp/lRygktrHS7mIxown40tQfkLxd++gwyAdeKLmN5cMN118Ndf+1bZ9
	 6w6kRH9WUWnyct/0Tc5i0xth13flZ+SPPshounlmEpK0RtoH57ZyPEG7JEOTMhqRfarql
	 8YH6e9uz+u8rxqsRI3tb2Tx2veoMDULb3OPZYrkjLJMaZxaRdkSJ6IPm/2w6eelRAaxjw
	 yEcNEt5Ciii9H6HmyUlw3m92q11JYcmJz1JKKZadpq0LHcogiN9k+M+oxJJBO/pE9AzG2
	 zaspIHNo4z00zOtSl3+6ZnMEufI3ni93ZaPbkkhMpJi1hb2YTgIAdbsDhUEJwD9ZcFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SPu2nvoCELo3RJy1pFZHiqalqsW3oUInC60dIqGVOqE=;
	b=S7yl2X+N+wheGtb9cKE/WPoxqOsY4xep6xqYdjAItNeFsi8E4ODmYjg8zlcDGwHqSYom
	 CW8QA8T6Mrela8RE4xGH8AE6AFPlMc76u1F9dnBKagZm6q4Wsvkd+19aYIZwwuDQvOIuz
	 I5pm4HrRYAqBHVLi0s+vaA65cy2cW1XgRvHoTXQDJdctqP0fWmpvzuuhwvev/XAukxrK+
	 wBb2dg0qlqXKwWTnPt1GiCs6vplsJDjHRocmtPUU68iHVJJYGbI64PgI2QWB1KoFyo1yG
	 eYNRKLCAfx1DFN5571rqTIra/PewZiIg0M3j1g48x1jC6x0aDJ3/4sT49LXCORnEbSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fhiXPDp/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQTcpUSw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D8B606A31F
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 03:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhiXPDp/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQTcpUSw
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF2BtpF2028821
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 03:11:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SPu2nvoCELo3RJy1pFZHiqalqsW3oUInC60dIqGVOqE=; b=fhiXPDp/9YN6omfK
	vSq7xtF6wRmxHwHyDdiZ6yljKi8mtHqyXYh8igH95D3g2zW/EDVQcQS4UJYzaLYl
	pGnAWtny81d8PNlW3kru1NcEMqJIY4CoHQfYiWJNPSgyTMbgd2qUhytgUfQK0NiJ
	r2gtEIo9xJBx8lRqEuYw9HTbpZIfZSI+LSEfSC7xTAOEneBSHxdvarmXC3bUnsXo
	MC7LAf5bE9MyDDpbqqamnw1Hab+ZqVvUaBNGj/S1cj14QmJuFhXxSR18ZRkw+M2T
	Aa6i/2QI4jwbpopRY+LCAj1JDfJkXxpilL0XO8T62npVGKT0zXs7QuWuZZKiPLVL
	pbOgmA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja85t9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 03:11:18 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b6202bd000so695268c88.0
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 19:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797304277; x=1797909077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SPu2nvoCELo3RJy1pFZHiqalqsW3oUInC60dIqGVOqE=;
        b=AQTcpUSwyoPGGnqatA/gl9C87v0N7b7J+esNj0PtFcNePWL/UNXajJ4YF5vatUInbJ
         uEYgopr3A2J2l9LFCs8HQwPrlf2lpewyXMBt1UqCe9fy6gCQj9WiD/0PM+rVN2TP/Cwx
         XUWpEwj9syuizJ0biWZNR8Ix7eUnYS3LUnUMAmm4Vh+yTgiZt2xsUnPNdSR7V//EoEdI
         1qB2LN9Ord5s9ZznHtH9Yk8dGuNClGxxW8tRBxmL9lGgUDi3lr9LX/yTCWyUbiXEPgDL
         noudJU/9igY1T281lJAwQhgTF4DvlCwqqIZPlzkoMOLh/eI7w613K40gqIfmZtcD4jSi
         mJfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304277; x=1797909077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPu2nvoCELo3RJy1pFZHiqalqsW3oUInC60dIqGVOqE=;
        b=epgc6rrEQ5m7PvCB43MFr0CVGxCzyIz+T+7ZA44/4Sv60oufzQMqcwoU9T6mGQNLC2
         54sZFFY+gCkrLRuMQ229ZBAZw7OffHknZ9b/Wxhyzggaxs4iXXVWxCNv1kTHNyyHlsYe
         BAXf+cNRciWluU4Ekic7QRIaPL3cWurUJmRTwCBxyn07om5IcS4kneKO26U+PxRgyAie
         hJi11Djnee5X2cZoQ2LcJRjtYe3ZIUHKtUcEyG6TUOAn2klLZiu/HWUorTkSoBL14upN
         2gnTihrN0lsLF2oXJnlXfqjU44BPVL430Zmrb8JXHuAPWNDKLZbxzbn47xT18sb/cUFJ
         YOyg==
X-Forwarded-Encrypted: i=1; AL+hErEAx2i5RcqgpEiewAvxWwB9aE1eRv6KEsJ6ySLNbSGoDrZlqs+lt9Yb7klavJlB5U3qSMgxMvyyEfGAVg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+PxgJ9mwj5yLKYDLo4dR1ltAnuRmu6krjrEIDB7bwY85/BtdgJ
	yNWv85Hc2g/WBboHg5uG6GT4rDau3FUJ1wxsvMMRQzdL5Ob0wKBihqABxfsWIhyyk6RW9nEs1x5
	1wTV05EmCBSL0Kuu7xpjSl0MkmW+mCZc1sTNlNS89e0pCS6zni9OIs7rKDygY5IlKhw==
X-Gm-Gg: AZFdTZc93lS3GIs3urnIjW9dwPmR7CuPmwRgsgk4j1i/EeBqFCsUjAEKckrJErOg/VH
	JtOhJzADUeMmw0r33WqeSMBHSxxnZ7KLQHcMTtDp/3NzBXS+y58Wc4RnKH9nJbCZvNyXZlFcPiu
	X7VvnYURAoU+qKliXto857ErYuGqqJQgnaKlCiaNNu0IkstRFIHKp5Q4ZiMrnv481wtLePtY1VH
	/y5afOzswbaBRGuoaItxqMoEtyaTHAreQZ29S3XAVtGUzUJn5oOxAvFQ11wNr5t1J3XkupWpELe
	CkG1t4aewZwH6wdkWVN5kwrF2dP+4XpWBTkFpN5dnffh9Uk6jXLEKINJd0cHHm9cYY5Z0lXAg/5
	djyuzbYlb7CKzD0zzWwlkdOBQGqVgY5LX5AdttSRti09EUZGw0IqaWPOBHoDq/srW3PriyoWj7h
	4S0IC14H7sYGCigwk4EVLrjNm7qLLG
X-Received: by 2002:a05:7023:a47:10b0:184:5f2e:aa52 with SMTP id a92af1059eb24-1b62530b755mr6167146c88.16.1797304277360;
        Mon, 14 Dec 2026 19:11:17 -0800 (PST)
X-Received: by 2002:a05:7023:a47:10b0:184:5f2e:aa52 with SMTP id a92af1059eb24-1b62530b755mr6167120c88.16.1797304276775;
        Mon, 14 Dec 2026 19:11:16 -0800 (PST)
Received: from [10.62.37.63] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841f8cb3sm1156185c88.15.2026.12.14.19.11.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 19:11:16 -0800 (PST)
Message-ID: <2390bf61-4e0a-4316-b147-18beac2b87b3@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 19:11:15 -0800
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
Subject: Re: [PATCH v2 2/2] media: camss: video: factor pipeline stream on/off
 into a helper
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261029123107.28705-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX1h7mGBxu+z58
 fXm3iFqczJfZCkQln+uTY+ICtFtKtbryEKwAc85AdH9hjm/JFV4U4UoRBcc+tBWK8qklJUSgmlk
 8ZGz7nBLH8BUURG//lQ7u6lh0iqY3X8=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20afd6 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=vgOGGkMBKo6xZOJMdgMA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: 8FWCXjf8p21PMNlK3MyJKm7Ozi427Vkp
X-Proofpoint-GUID: 8FWCXjf8p21PMNlK3MyJKm7Ozi427Vkp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX5ueySvtyFwgJ
 SGvMq7gwSyjqAfHjsvGwTbTW7dhG4GG8hInsu6K0s1CmuJd9I6VMLAdQWSh7Lo1Fv03whqSR/z5
 cx/VwSqKv+5VdqsVqpy7/PwOTetgQkfUnfNz+qyPXbnkTBIQX9gdoTp8r3jhc4vatDm/sHElK9z
 iAeivisHZ7AXCzUQBjd6nH9vSyZy4rJOiiRA/uvliBBdIxezhPkhoxIDHLEZaFQ28V6Lcq7f5ci
 ZxzkQIC0rJqMs8DiyawpoDzQ3XpUejKXiGSwghxQ8pQqfdiNr5MYGo5KCdCV5ag7q3fjf9aQsjm
 po8fhkNB6z0ZiyPy5GuZatPPcOnvwwP2te10uc5oq1CA9GYYf6pda+Gjz9n8VSkSNmAYYtJWEFA
 Uhfhw/TxEuy39cLM+DTCpZcb69WqfH5jMoEZ4DKT8T8CGyk6vYOnKvJqMGytqxwo7Y+rH/DVpBF
 iaPVSzLSf2On1N5YUfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150012

Hi Qianhui,


On 10/30/2026 9:11 PM, Qianhui Xu wrote:
> When one subdevice fails to start, the ones already started further up the
> pipeline were left streaming, and the next start would try to start them
> again.  video_stop_streaming() returned early on the first subdevice that
> failed to stop, leaving the rest running while the pipeline was torn down.
> 
> Factor the walk into camss_video_subdevs_set_stream(video, bool), used by
> both start and stop.  A start error now unwinds the partial start by
> disabling the pipeline again; streams already in the requested state report
> -EALREADY, so the subdevice that failed to start (never marked enabled) and
> the ones above it (never started) are left untouched.
Does this cover multi RDI concurrency on one CSID, where the sensor
and CSIPHY are shared? Say VFE0 RDI0 is already streaming and enabling
VFE0 RDI1 then fails. Does the error path walks all the way back up, and
since the CSIPHY and sensor were marked enabled by RDI0's start,
will v4l2_subdev_disable_streams() call .s_stream(0) on them and
stop RDI0 as well?

I'm not an expert in the media framework and may be missing
something, and I'm not sure how widely this use case is used or 
supported with CAMSS today, but it looks allowed by the link setup, so 
I'm trying to understand the change in that context.
> 
> Locate each subdevice source pad with
> media_entity_remote_source_pad_unique() instead of assuming pads[0], and
> toggle it with v4l2_subdev_enable_streams() and
> v4l2_subdev_disable_streams() instead of the legacy .s_stream() call; the
> camss subdevices only implement .s_stream() so the helpers fall back to it.
> 
> Suggested-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>   .../media/platform/qcom/camss/camss-video.c   | 109 +++++++++++-------
>   1 file changed, 65 insertions(+), 44 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
> index 0852eb6f13..9a633ca066 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -249,13 +249,66 @@ static int video_prepare_streaming(struct vb2_queue *q)
>   	return ret;
>   }
>   
> +/*
> + * camss_video_subdevs_set_stream() - Enable or disable a video pipeline
> + * @video: The video node whose pipeline is toggled
> + * @enable: true to start the subdevices, false to stop them
> + *
> + * Walk the media pipeline upstream from the video node and toggle the stream on
> + * each subdevice.  Each subdevice source pad is located with
> + * media_entity_remote_source_pad_unique() instead of assuming pads[0], and the
> + * stream is toggled with v4l2_subdev_enable_streams()/
> + * v4l2_subdev_disable_streams() rather than the legacy .s_stream() call.  The
> + * camss subdevices only implement .s_stream(), so the helpers fall back to it.
> + *
> + * A stream that is already in the requested state reports -EALREADY.  On the
> + * teardown path this simply skips subdevices that were never started, so a
> + * partially started pipeline is unwound by disabling it again: the subdevice
> + * that failed to start was not marked enabled and is left untouched.  A
> + * subdevice without a streaming operation reports -ENOIOCTLCMD, which is
> + * ignored here to match the previous .s_stream() call sites.
> + *
> + * Return: 0 on success, or the error code of the first subdevice that failed.
> + */
> +static int camss_video_subdevs_set_stream(struct camss_video *video,
> +					  bool enable)
> +{
> +	struct media_entity *entity = &video->vdev.entity;
> +
> +	while (1) {
> +		struct media_pad *pad;
> +		struct v4l2_subdev *subdev;
> +		int ret;
> +
> +		pad = media_entity_remote_source_pad_unique(entity);
> +		if (IS_ERR(pad))
> +			break;
> +
> +		if (!is_media_entity_v4l2_subdev(pad->entity))
> +			break;
> +
> +		subdev = media_entity_to_v4l2_subdev(pad->entity);
> +
> +		if (enable)
> +			ret = v4l2_subdev_enable_streams(subdev, pad->index,
> +							 BIT_ULL(0));
> +		else
> +			ret = v4l2_subdev_disable_streams(subdev, pad->index,
> +							  BIT_ULL(0));
> +
> +		if (ret && ret != -EALREADY && ret != -ENOIOCTLCMD)
> +			return ret;
> +
> +		entity = pad->entity;
> +	}
> +
> +	return 0;
> +}
> +
>   static int video_start_streaming(struct vb2_queue *q, unsigned int count)
>   {
>   	struct camss_video *video = vb2_get_drv_priv(q);
>   	struct video_device *vdev = &video->vdev;
> -	struct media_entity *entity;
> -	struct media_pad *pad;
> -	struct v4l2_subdev *subdev;
>   	int ret;
>   
>   	ret = video_device_pipeline_alloc_start(vdev);
> @@ -268,22 +321,11 @@ static int video_start_streaming(struct vb2_queue *q, unsigned int count)
>   	if (ret < 0)
>   		goto error;
>   
> -	entity = &vdev->entity;
> -	while (1) {
> -		pad = &entity->pads[0];
> -		if (!(pad->flags & MEDIA_PAD_FL_SINK))
> -			break;
> -
> -		pad = media_pad_remote_pad_first(pad);
> -		if (!pad || !is_media_entity_v4l2_subdev(pad->entity))
> -			break;
> -
> -		entity = pad->entity;
> -		subdev = media_entity_to_v4l2_subdev(entity);
> -
> -		ret = v4l2_subdev_call(subdev, video, s_stream, 1);
> -		if (ret < 0 && ret != -ENOIOCTLCMD)
> -			goto error;
> +	ret = camss_video_subdevs_set_stream(video, true);
> +	if (ret < 0) {
> +		camss_video_subdevs_set_stream(video, false);
> +		dev_err(video->camss->dev, "Video pipeline start failed: %d\n", ret);
> +		goto error;
>   	}
>   
>   	return 0;
> @@ -300,34 +342,13 @@ static int video_start_streaming(struct vb2_queue *q, unsigned int count)
>   static void video_stop_streaming(struct vb2_queue *q)
>   {
>   	struct camss_video *video = vb2_get_drv_priv(q);
> -	struct video_device *vdev = &video->vdev;
> -	struct media_entity *entity;
> -	struct media_pad *pad;
> -	struct v4l2_subdev *subdev;
>   	int ret;
>   
> -	entity = &vdev->entity;
> -	while (1) {
> -		pad = &entity->pads[0];
> -		if (!(pad->flags & MEDIA_PAD_FL_SINK))
> -			break;
> -
> -		pad = media_pad_remote_pad_first(pad);
> -		if (!pad || !is_media_entity_v4l2_subdev(pad->entity))
> -			break;
> -
> -		entity = pad->entity;
> -		subdev = media_entity_to_v4l2_subdev(entity);
> -
> -		ret = v4l2_subdev_call(subdev, video, s_stream, 0);
> -
> -		if (ret) {
> -			dev_err(video->camss->dev, "Video pipeline stop failed: %d\n", ret);
> -			return;
> -		}
> -	}
> +	ret = camss_video_subdevs_set_stream(video, false);
> +	if (ret < 0)
> +		dev_err(video->camss->dev, "Video pipeline stop failed: %d\n", ret);
>   
> -	video_device_pipeline_stop(vdev);
> +	video_device_pipeline_stop(&video->vdev);
>   
>   	video->ops->flush_buffers(video, VB2_BUF_STATE_ERROR);
>   }

Also, Nit: other camss patches use the "media: qcom: camss:" prefix.

Thanks,
Vijay.
