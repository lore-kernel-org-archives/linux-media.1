Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049778;
	b=vQSHirm8S1xFYcQ1o5XnNRpMhpjUvoME25WDlYZ1911FGOwmaSCH/11ENnKXVUcjdrYS
	 FmY79k9dxV5mCO9OZmqkdvo1sA9xU0CIRnDR9pvJkgNJ9CbylFAugtJ+Luklrj2NsoFZS
	 DXQxSqRWJBzCyAG6eQhV+C53rCRhO2WOkyzjsAJtA+/eH1upC4rPbLQT5Pq7IgEy4AU9A
	 ErX7TfJPnsi1e3N/mR11/AaSWwIiTkGe76lL8DzKfcrb7fd+3UQ/CcPxSxJroVipqPSa3
	 3m9X5ijg6PeXpxIHER+czZhfaRP9KBhU8eOX978avOyPTtZgSiFnQWWYxTPa6WtnXTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ln6UMekFmYUSbIaEnVx0fH1X3GstT1MwWiQcz+q98E4=;
	b=X4eTaN8kLA81/6sODiFmC2dxjH1O5PLcj5EXQ+fPNeCKZB4EthBHRW6FRsFq9s5o1FeK
	 MecCIwW57ijo808yDDEK//qulKrjKHoD2X/pM807LBtViKEeHOnSHhOsJBz6p4c/octmL
	 4TWHdn9mfvBhIDVvxd7Bjnt+uWTbGbt0rApon4w+5se2SFqr9l8IwbhS5o5PRXFQ55wVJ
	 wujL5HF6cQdR2kPwG5GRYyUvHKnZPjPHSY4vDB969aRi++ZT+/KZX3YlqFV/853j5M+14
	 nVLTm1e/ZqbtqMejArutgz15Zvi/bWWuSrcrjHBQ1TicRenVVjWj3h+t7YEA949kbgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ke1x5DPw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=US35DEUx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FB8606A332
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 14:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FB8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ke1x5DPw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=US35DEUx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8M532486239
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 14:42:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ln6UMekFmYUSbIaEnVx0fH1X3GstT1MwWiQcz+q98E4=; b=ke1x5DPw/IaFUkW1
	AHxSAqxmARcaBUPWXTb7RFT0YmN1C8KLZfvsEOyYj3O51Amr7PZyyyPuh91Teu5y
	R8mtlc3AVLBG8eMa84LYNG1or1nk1s07VTrYX4hjCWNNGvvGuCOgE0aeKRwTgnva
	gFQnXduoLdZ64xauJI5RDBjJFsen5HFHBLTn9hN4ONZdogtMi0qzYvntRNgfe96J
	Ny0BcpytTPrkeA6hTyr1pbPGA+OF805I1f1vyx4okZS6QppXZSaq2/jK1NV5G373
	ddrt/nAFxD73WxXBVph+lbX6kFCIjdq6+HHGPiiUcdi9gHibIs7Tys6DisGBJVDh
	HD05Ig==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477hvfg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 14:42:55 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-990aa76e3daso1837596241.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 06:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796049775; x=1796654575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ln6UMekFmYUSbIaEnVx0fH1X3GstT1MwWiQcz+q98E4=;
        b=US35DEUxpubC1vnEPNmNOpSwcRrJuGENEgjM5nng3EmtCPPiB0nRgLKRDIe9D0cRVN
         SbZXrL6NbVYRfVm6juSd+pi7U5gIybpljnkqvmzsEOSuHM023WTt3JOD/4y+QA6ulgvV
         /pQz4NHJUGQEKvhPCB/Q6bKAqwN08QxMgBuMT7Oj0mwUOXVsmk9r/A2xnI+a+xwL6O4x
         zLUYOVk6+ImFrkoKHHFw260LuoKgqPTFAhyByPTpLyJF5iCaXdq2nj6EwYx82YPcFvAG
         CkNbbPJlOJUpGZCHr9mF/LoCyaOq3imts9cDTrAVeGk68/IJCu6taudkToLWm4NGwJbV
         jpPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049775; x=1796654575;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ln6UMekFmYUSbIaEnVx0fH1X3GstT1MwWiQcz+q98E4=;
        b=Ii/TrDLOdlVu7iN5L8KeJ7FFqk3T+VwruqGPDlAYJTg26PNkSNWbQPz3VYFT/LkuEa
         AQpnPWhl1DfdhdijjWsYTxB7x08JeJdTB12SloqxTJuMfDK5AFLUCjbGtxLPK/gwZK/B
         p9owTjOZN33TrumNDdSApNXzYjaAKeFVnRLefSmo8zyk8WvNabuDaDgkVw70f7ppOdge
         KPggz8zQH4iadoq/r+NxIZw7rrPcWJy+CAojTZO0iSLCzZjeCKF0S5jOlx5h5BouIaMr
         rZqME0qPUH8cvWFhhCKi+S8WknvaQCvPhFBo2P9Y3IieSoIUnfeII5ia60PmHchkdTe0
         rvZA==
X-Gm-Message-State: APuU4Z8MKfhCH7/eDrYHUTkSmtN098MO/X77GMi3uHpFBDAkQs1/G/1w
	wcYXEM/vnC1BddMbL7F8ua/dQmSlA/L6+S9VfZyNRjleqpt5HgGd8uLHD+JUNJqKZJiIRdGUc+a
	5ps+axlAaBvpP+fJvbB+OSvBiSO9koHEX9xX/u32NGsXqmXxnwYZUxRr8TSKdldvGdg==
X-Gm-Gg: AZFdTZcrENVOwcF1KwF9raW6jpPs7+moSP4IWy1eHHkWgucapLS220P8uMEbozXysj0
	YaO5iwy7f1bIRjz6R+6UwscFzLP7xNdMIvwyGYtuPopuKoYvglNfK6PKokFxkZDLaZ2Vetvwt3m
	AxE+6MH5MtuAdBawe4v+vHmHEyVYa5lrBBlLBAFsGdrcYUvxyhPtebRzZXuyhprA2+Q6GN+gVlZ
	kGJ+YOiUEbRxD0WhJ/szfyxiU50sLxfeuZ1Mk0TrJ+9cs1qEYMU9hb0U8TQ5GqpnLF+nzDDCrpj
	S3Bb/Z1mkc6gn4sMgZqhy3mTLfgQTvuyEp9uHOHHmhZ3MMMoZltqKO3OrjCep5vrN13+2VO3xcf
	1Pdrpn893l6ndVTCQhQac1Rx8U2cqlcrTIt98PsjKgrO03RP6xHcdWClMcH4AouwdF/u9yg0=
X-Received: by 2002:a05:6122:c1c8:b0:5ef:cbcb:3e68 with SMTP id 71dfb90a1353d-5efcbcb4582mr9766621e0c.23.1796049774917;
        Mon, 30 Nov 2026 06:42:54 -0800 (PST)
X-Received: by 2002:a05:6122:c1c8:b0:5ef:cbcb:3e68 with SMTP id 71dfb90a1353d-5efcbcb4582mr9766556e0c.23.1796049774096;
        Mon, 30 Nov 2026 06:42:54 -0800 (PST)
Received: from [10.40.99.77] ([78.108.130.194])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb11ff543fsm7126500a12.2.2026.11.30.06.42.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:42:52 -0800 (PST)
Message-ID: <462ca475-5b95-4804-83b9-15e7040a9997@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:42:51 +0100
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
Subject: Re: [PATCH] media: v4l2-async: link ancillary device runtime PM to
 the sensor's
To: =?UTF-8?Q?C=C3=A9dric_Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        kieran.bingham@ideasonboard.com
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        phone-devel@vger.kernel.org,
        libcamera devel <libcamera-devel@lists.libcamera.org>
References: <20260922-sensors_pm-v1-1-05adf2098b5e@adishatz.org>
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20260922-sensors_pm-v1-1-05adf2098b5e@adishatz.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: MjItzK4iWlNeGmMi5yFi_tJOVD88_N5U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX+w28SrGYQKDd
 pQnOzmJvWB2T3b6XZLHXIRyDnaIrkMdJzwIa6cYXodsqHaKzYADULVFBm6YxjlmQtRiLzWbQ9O/
 qzVPv10nEJdepbdT6MWesPX+bDmCn3k=
X-Proofpoint-GUID: MjItzK4iWlNeGmMi5yFi_tJOVD88_N5U
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d8b6f cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=rrvG0T/C2D967D07Ol03YQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=p0WdMEafAAAA:8 a=LCWlJkpBAAAA:8 a=aCi4MdHnMIqXM8Acie8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22 a=z1lahxahPt366DkPXCx7:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX6yVozCNIdp8Y
 Qm81WcVZsfEX9LyRgNxsnMRuJPpRFNXvGBzRZ5012kKF1GkmoFE3brQl/xYEp3NfBm6wDklouHh
 OQ85fBIw5BbixmQVOmH9k0q6+itUE0YO9pGYLDklZ9s5zM8UW7ZumOHyMlTIbX6PWuOqrqCIE+W
 veqrdY7aEVPVizjsqJou//QBv9+OYvwaHP2rn0snkN9+DWm7yUrdb9twpd9QTpwKBL9/7dmhLuB
 MzWrK0pqBSj9gLhTTGCWK2Bw2S8f7IV9g6j9ptldRQRpUyI8AZcoqY6OTwlKF7g8kg1Ssub6MTR
 OQuKgVR8ZBlCm/6wDgqLbBfw2mRt2WUEx/SbxhHH1CFN0SJ5nUCAVSgiFN/hIjxAbNBI6s4oT3L
 zzn0+E8Uj04itirQelG+8Sd7JLVFES7QTRBDbGoXwvVZe7uiBg7gsOm16LhSLFKKOh4G8Shw5rT
 5/f3ho+cb9pG5SA1IuQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Hi,

On 22-Sep-26 21:39, Cédric Bellegarde wrote:
> When a sensor's fwnode references an ancillary lens or flash device
> (e.g. via the "lens-focus" or "flash-leds" properties),
> v4l2_async_create_ancillary_links() already creates a media controller
> link between the two entities, but their runtime PM states remain
> independent.
> 
> This is a problem for devices such as VCM lens actuators, which are
> typically spring-loaded: holding a position away from the spring's
> rest point requires continuous power, and the position is not retained
> once power is cut. If such an actuator is allowed to runtime-suspend
> independently of the sensor, the lens can drift back to its rest
> position during an otherwise active capture session.

In my experience at the moment we actually mostly have the reverse problem,
on x86_64 devices a runtime-pm link is created from the VCM device
to the sensor device, because they are both powered on through the ACPI
power-on sequences from the sensor.

And VCM drivers power-on the VCM as soon as the /dev/v4l-subdev# device
for the VCM is opened, which now also powers the sensor on leading to
undesirable power-consumption especially since libcamera typically opens
all v4l-subdev# devices as soon as a libcamera context is created which
e.g. pipewire does.

I do like this patch though since I think it can solve all of the above
problems in one go.

What we are seeing on x86 at least is that camera-modules are designed
with regulators, but also e.g. power-down / reset pins shared between
sensor and VCM, assuming that the sensor + vcm are always powered on/off
together.

And sensors are already powered-on only when streaming (vs the VCM
drivers powering them on as soon as the /dev/v4l-subdev# device is open).

So what I think we should do is:

1. Add this patch to always automatically power-up the VCM when a sensor
   powers up (so when streaming for proper sensor drivers)

2. Drop the runtime_pm_get() and put() calls from the open()/close()
   v4l2_subdev_internal_ops for VCM devices so that they no longer are
   always on as soon as userspace has the /dev/v4l-subdev# VCM node open.

   This also requires no longer probing / powering up during probe() as
   this will fail when patch 3 is added into the mix.

3. Drop the runtime-pm link added by drivers/media/pci/intel/ipu-bridge.c,
   removing:

        device_link_add(&vcm_client->dev, data->sensor, DL_FLAG_PM_RUNTIME);

   which is in essence the same link from this patch in the other direction.
   Note:

   3a) This needs to be last to avoid regressions.
   3b) Maybe we should not drop this, avoiding the need for changes to
       probe() in VCM drivers. Although IMHO just delaying the VCM detect
       code till first power-on would be better.

Assuming we can all agree as the way forward to solve the power-management
issues surrounding VCM devices then a series implementing this would be very
welcome!

Regards,

Hans





> Add V4L2_SUBDEV_FL_PM_LINK to allow an ancillary subdevice to request
> that its runtime PM state be linked to the associated sensor.
> 
> Signed-off-by: Cédric Bellegarde <cedric.bellegarde@adishatz.org>
> ---
> Link runtime PM of ancillary devices such as lens actuators to their associated sensor,
> while allowing actuators to autosuspend when idle.
> 
> Example usage:
> https://gitlab.com/gnumdk/linux/-/commit/82b2d71415a1d95b2170e19ce025afc8bbdcf145
> ---
>  drivers/media/v4l2-core/v4l2-async.c | 18 ++++++++++++++----
>  include/media/v4l2-subdev.h          |  7 +++++++
>  2 files changed, 21 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/v4l2-core/v4l2-async.c b/drivers/media/v4l2-core/v4l2-async.c
> index 460bf3dbbb88..22df627153b8 100644
> --- a/drivers/media/v4l2-core/v4l2-async.c
> +++ b/drivers/media/v4l2-core/v4l2-async.c
> @@ -318,6 +318,7 @@ static int v4l2_async_create_ancillary_links(struct v4l2_async_notifier *n,
>  {
>  #if IS_ENABLED(CONFIG_MEDIA_CONTROLLER)
>  	struct media_link *link;
> +	struct device_link *devlink;
>  
>  	if (sd->entity.function != MEDIA_ENT_F_LENS &&
>  	    sd->entity.function != MEDIA_ENT_F_FLASH)
> @@ -331,11 +332,20 @@ static int v4l2_async_create_ancillary_links(struct v4l2_async_notifier *n,
>  	}
>  
>  	link = media_create_ancillary_link(&n->sd->entity, &sd->entity);
> -
> -	return IS_ERR(link) ? PTR_ERR(link) : 0;
> -#else
> -	return 0;
> +	if (IS_ERR(link))
> +		return PTR_ERR(link);
> +
> +	if (sd->flags & V4L2_SUBDEV_FL_PM_LINK) {
> +		devlink = device_link_add(n->sd->dev, sd->dev,
> +					  DL_FLAG_PM_RUNTIME |
> +					  DL_FLAG_AUTOREMOVE_CONSUMER);
> +		if (!devlink)
> +			dev_warn(notifier_dev(n),
> +				 "failed to link power management of %s to %s\n",
> +				 dev_name(sd->dev), dev_name(n->sd->dev));
> +	}
>  #endif
> +	return 0;
>  }
>  
>  static int v4l2_async_match_notify(struct v4l2_async_notifier *notifier,
> diff --git a/include/media/v4l2-subdev.h b/include/media/v4l2-subdev.h
> index d256b7ec8f84..9f64b10afd10 100644
> --- a/include/media/v4l2-subdev.h
> +++ b/include/media/v4l2-subdev.h
> @@ -972,6 +972,13 @@ struct v4l2_subdev_internal_ops {
>   * - Multiple streams per pad are supported
>   */
>  #define V4L2_SUBDEV_FL_STREAMS			(1U << 4)
> +/*
> + * Set this flag to keep the subdevice active while its associated sensor is active.
> + *
> + * This is intended for ancillary devices, such as lens actuators, whose
> + * hardware state or physical position cannot be retained while powered off.
> + */
> +#define V4L2_SUBDEV_FL_PM_LINK          (1U << 5)
>  
>  struct regulator_bulk_data;
>  
> 
> ---
> base-commit: df2908090cda368b01ff43709f51890076c56157
> change-id: 20260911-sensors_pm-787eac01aa18
> 
> Best regards,

