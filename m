Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673942;
	b=PNKluP1F0suQs3Ld9sJ2fmkFxdGdXJGonZwDK4OtK19k9eatSnbJKt1ouwQA0KMDZqEP
	 iZ2N0PjW1WVfbLAmXDLhABK9c0nFKnF7uCxg2ot23glRNNJy4qsH/2nSfahUK9L5rTjfK
	 TYPc2d5tCoASGWH9QXxtEYt4MUAV1P0nwuQCJtO2tWC0o248S0oYUj3yZLytdaDM+yyaK
	 0VvzdHqN4ooPHXRJ3xZ1AP/ggzM/JwTULWYHQtATVqL9seimNWpEE4qk+heoVVP67WHyX
	 HOtyF+fYCHSceDysZIdpE4PuVVD/dN9Z+8T4NW+5xeohf3CVH13nU3KznOMi95HQysA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673942;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hSd+v6cJ4Y4HXlaFKHo5w4PSDmCrzh7h7Va07meqUi0=;
	b=5NCycifuVDATdoj+dbkzNXjfAB6+3zXdIv2T5e0HODbDQjPCyls9RNrBQCCjCq/CnWoV
	 WtrJuSJj8WD9+NTB5p3PiTteI7IsZidMJziXbfPZ409oUz+SAEsHXSmBHCJD0RdLQSkoF
	 lsLIb8/iXcWw+SZexXfHwY0VYsQI/MuEWhPFMZ7YWUyjLpbShMDBMDkY97m7CV2fTw8xQ
	 kEhdK7gtoOh2U4ogGiABdaDYvJ+9CUC6fgYF0XanC5dX95j/8YTYX/2H4eBBT0CkXpSig
	 aQDpRF4wdPs7nmJYM6m/7gFbLj798S+AtqaTXixX5UuxFkCVuGN5b7LdXsS6DQ3VyZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A8kJnnBQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f0l3jy0+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC5D606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 20:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A8kJnnBQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f0l3jy0+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVoJh377386
	for <linux-media@vger.kernel.org>; Mon, 7 Dec 2026 20:05:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hSd+v6cJ4Y4HXlaFKHo5w4PSDmCrzh7h7Va07meqUi0=; b=A8kJnnBQDHjETQ80
	oQpvhUqpCoY3wok8Fnzojn8BvXZNzKPEiG38Wd0MCwd9LHhgDYiBv4qbW3wGEnzy
	qKNWVawmX1hxVdarrP27JiMrng5y9t5XOkgbPn9dIFqJuclsgs4bX4xtlzrdEZXf
	z3rPY6b2CWytOqCY29gmdP2HaieHTQoWdBZtl5htPi+krL27ZIZfe0qTVsEusftF
	3e3hc8+FI9PPmVm3k+4Bu20U5hmxi+Z+jnJOzLGaAFBi/5VZSehELrQhLU4/TuFv
	umCKWm8Nt1YZsBQfgy7NLjwWYaVywdoNdeYQE4PmxjRRcUZFFpTWXy8KKhEtsQ7/
	sTAP7w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e9yg0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 20:05:40 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d7544d113so74248831cf.1
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 12:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796673940; x=1797278740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hSd+v6cJ4Y4HXlaFKHo5w4PSDmCrzh7h7Va07meqUi0=;
        b=f0l3jy0+N2cpR+9hlIJCkhcHt7iYTP91jINupSLFp62SfhDWx5k9hINod6tTL6mdeW
         5N1xiyJ3O7JrHnkoAsAsJ0v6MIyr1aw2Xima4eXj+YSExkF6TFX8yP9w36J/qDNtJwMc
         zXv6jzP55CxbSDtBnhJR5fup/wRDXKZfHKMIZs845jL6kTFeQCHNem3wy2BAD7DTdgOz
         eh/nY3xoZ+jj3ZTkeJJvaYEyeT4ia2h7Z98gDg7yyfCND4mki4IJn7m7MKqYiJAea24D
         V4MrfGN41I4g5ND4SwxgQBI9ZPoMiWRklOJ67NQT56RcqlAmVRtoWKcLMfs089mTUZGO
         djdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673940; x=1797278740;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hSd+v6cJ4Y4HXlaFKHo5w4PSDmCrzh7h7Va07meqUi0=;
        b=ZU6bvjf4GNOKxj/xlh895nRMvPMw6H7aFcwwfAifCD+RN6hYl1M5OIwEBuly7hWtJo
         btvuv98tbh/65ksBuoqCU6wWDgaXwhsBLbPPXExyorlhmGNTal9wJeqa2B3Vxu+vmD9Y
         813pNqZgORbYX8G8TBzRMKHAhsL56f7Xg7rrEE1OAkghDhR4xljPdJb+MwEKk42RdlzF
         vzl80DIkVuDdbmSI8g9/0Cua09P+HtcxSwO7F3bDVL/Yk98sCkpvyeM6riu4Ej878Yau
         Ctc6odflnTCaQCDerp4N5qGSawz/w/KGx6YryAOg3RB+DbzWekxemkrlIzgwGNIl6k2m
         DlDQ==
X-Gm-Message-State: APuU4Z87bLSgZYnARlYLBRKddMjejnSten6PJA1NVAe0ABiBmdnszwxQ
	NaVq0axWohMjjSNa83zo5tYHBF9Q91p3H7zUT5Yb/uUdjSzV5x/TX/zVYENCYaSAWBoMkvLgn0X
	Jb1VnQj6JXFPRf6qtRnRPHaK9h2iV0emOjA1wqeckTBzXckrC8J1ukDHU6Ie5cFCV8g==
X-Gm-Gg: AZFdTZf+FwKczjO1R3jwHZrsX6Von43b50FoU/AHCl4vyCcGzE8tv9Cq0wkClr8ubKR
	xhCH5a+PCzPbrKm60K+B/Xey+SKCGTkr4+nsmBXh1Vi4rc4CFArAFWoGbeb99I8TMaVdKamVHHJ
	BInyG3Z54ooRGtljOKL6r3xpx2Q5vLf8Z8XQ7e8UceAgYe2ZjzHDJcrz0mjnkR2DRAgn/1VwCE8
	kTL+8xcco/X17jBRmpVTksWjycSLraNeltvGaxbLRIKSvlZfJqR+nn7pQQ24oNkVpSy5p6FlFkA
	3Xs7xVBwccm6L6Rk2MjweFEfsClYToCqIOSnlCB5fIjJx1gumBazMDJ1iF4VHGdy1q/QlurEdtf
	RUpcSL1a5YfuxFCyX49eOlXg9lfJH3Qxa6VOYl5tk6ruHvRcJkS5FlX4E7uqUEgs=
X-Received: by 2002:a05:622a:1901:b0:535:a5fb:67f5 with SMTP id d75a77b69052e-55e38d7dc9fmr172040501cf.65.1796673939606;
        Mon, 07 Dec 2026 12:05:39 -0800 (PST)
X-Received: by 2002:a05:622a:1901:b0:535:a5fb:67f5 with SMTP id d75a77b69052e-55e38d7dc9fmr172039741cf.65.1796673938931;
        Mon, 07 Dec 2026 12:05:38 -0800 (PST)
Received: from [10.5.0.2] ([187.14.57.86])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm97979696d6.6.2026.12.07.12.05.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 12:05:38 -0800 (PST)
Message-ID: <a829a340-303e-4a19-9b9c-a84c3e18b48e@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 21:05:36 +0100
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
Subject: Re: [PATCH v3 4/4] media: i2c: ov5693: Use autosuspend when stopping
 the stream
To: Marco Ziliani <rylos78@gmail.com>,
        Daniel Scally <dan.scally@ideasonboard.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>,
        Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>,
        "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org
References: <20261128-ov5693-fixes-v3-0-bcdd169958b6@gmail.com>
 <20261128-ov5693-fixes-v3-4-bcdd169958b6@gmail.com>
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20261128-ov5693-fixes-v3-4-bcdd169958b6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: yNN6UgEM2apUtGs0wA6H114tqtJQnqx2
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b171194 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=rbVJfw3IrUEB4xn1y9Yb+Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=NEAV23lmAAAA:8 a=pGLkceISAAAA:8 a=P1BnusSwAAAA:8 a=LbjcC2kGAAAA:8
 a=EFwYhBoqAAAA:8 a=EUspDBNiAAAA:8 a=TnpEgahyIMPFjQaNMLYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=D0XLA9XvdZm18NrgonBM:22 a=wkD_FXWuM03SqqimxJpr:22
 a=DI8J5I36yaIh9anXrFBA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX/RED/wWW+XUD
 Dk0PfqhHwUE8xsaz1kD743VITmsTKYgOvPF3cmbF/47eWukqPOrkskjFvvPLqEUDfhBvyBQFGXZ
 2a9yNPXaiJsV5eLgDu5FP6yd1ULkrDo81hmeCpOws473IKeLFVQKaqYsjX5pZLtyyfyuAdAdGGx
 ZL7jJLeLl6oEWkOYLGKG0BHnSCFsBopMop9ZRbhFjABPjTBTqx3CJ+8nSgPqK1QEP0iurvh4y6k
 mN6sVwqZl8JpuOvnXHKLkEcFknb6fZt8VZ2xLAfrqy/PTvWL28aBaFSpeEBojAXsKLxSFsx3RBu
 xuNWHPtn4St05Whxt/DgMK06I1oUUrN1PDeHZWy2ZEgflHaDm8dSL19VhoLSWKW/BoDvi5pfhQ+
 TEadLy7ws+Yz1FEQS871TH39Jf9YLTOLJX5iRu4n5ajzUEhHUi/GApWCCRB+3X/g0DR+VYczXqJ
 za/67WIuJTKsufwyw/Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfXzDoH95OorsW9
 TThUES1PSYCphl4jDmVdtoG066O9XH61YKshsnzXHXQlxFps66GL+IETfMEYr0WNK2ei+q3UrDq
 iOvN9hOnpcYymQQOhZHqrspVwpDPlGo=
X-Proofpoint-GUID: yNN6UgEM2apUtGs0wA6H114tqtJQnqx2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070069

Hi,

On 28-Nov-26 00:11, Marco Ziliani wrote:
> The driver enables runtime PM autosuspend with a 1 second delay at
> probe, but drops the usage count at stream stop with pm_runtime_put(),
> which doesn't update the device's last busy time. The autosuspend
> delay is then counted from the runtime resume at stream start rather
> than from stream stop, so after any stream longer than the delay the
> sensor is powered off right away.
> 
> Use pm_runtime_put_autosuspend(), which marks the device busy, so that
> the delay counts from stream stop as intended, and a following stream
> started within it doesn't power the sensor up from scratch again. Now
> that format changes are written to a powered sensor, keeping it powered
> between streams no longer leaves it in a stale mode.
> 
> On a Surface Pro 9 (IPU6) with autosuspend_delay_ms set to 3000, the
> sensor suspended 1-2 ms after a 5 s stream stopped; with this change,
> 3.7 s after it, i.e. the delay plus the autosuspend timer slack. On a
> Surface Pro 5 (IPU3) with the default 1 s delay, the sensor suspended
> as soon as a 2 s stream stopped; with this change, 1.1 s after it.

I'm not sure this last paragraph of the commit message has much
added value, IMHO this can be dropped.

> 
> Fixes: 89aef879cb53 ("media: i2c: Add support for ov5693 sensor")
> Reported-by: D. Manresa <dmanresa@gmail.com>
> Closes: https://github.com/linux-surface/kernel/pull/181#issuecomment-6436016335
> Reviewed-by: Daniel Scally <dan.scally@ideasonboard.com>
> Tested-by: Chris Simpson <chris@nilk.net>
> Tested-by: Tony Garcia <tony@loafecho.com>
> Signed-off-by: Marco Ziliani <rylos78@gmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans





> ---
>  drivers/media/i2c/ov5693.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
> index 6e76e289f..5c64ae063 100644
> --- a/drivers/media/i2c/ov5693.c
> +++ b/drivers/media/i2c/ov5693.c
> @@ -1098,7 +1098,7 @@ static int ov5693_s_stream(struct v4l2_subdev *sd, int enable)
>  		goto err_power_down;
>  
>  	if (!enable)
> -		pm_runtime_put(ov5693->dev);
> +		pm_runtime_put_autosuspend(ov5693->dev);
>  
>  	return 0;
>  err_power_down:
> 

