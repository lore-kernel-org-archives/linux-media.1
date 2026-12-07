Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672827;
	b=GxzMVMsvy1xc1aeJb0yxwNqcJ6k3aph68aEEjNyt2lvOtwUucjPjZ+0RRbqqApo6Msg7
	 PGVImDCkyF8XH0zEpekGKAbwaOvq9ovB9QrwN8i/ZrIim/gw/IzMs5YYxO/rNvTH9T9UM
	 TkmQ7hSkueK3XiPbLiCEzY3InsBaTzKhYK6obrEnGCtaAQOqIy3mntTZTAEWec1Nq8kMx
	 +fow5vZM65JOI3/KgCF9nVlfTY1PA+UvbBGXAw9UtEbUpYuxn9JlIM2r8wet9Jqh/KXZq
	 kEdQ4OL2cv521NMyRmasTHU/6l1tGvmMHIx0JlXXig2vtQEYo16DEjLx0xrnXrXQ6WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ht8F5Du0WamPb9bmF7ppmfb3ABUIKVaEDG4slwKQeA4=;
	b=wR/oDy9ES5k5m2+7rrlOILZNN1naKVi1LxgySvKrkxB+2Id0mgHs5MH3W4Io1xnJXJin
	 dCpQpgLLRjHvoWbJYZgaLS3i/wUNq3FvuK0yE9ecfs3Jq+UaGwAM6S6akmSIEFNQiOub1
	 64ZisSODZNc2HZM9CGmH6MOelKr7sQjQVdRSeblbnOcTcqKDcP/sT4GO2yJA3O+HW7r60
	 6AebxhbLcguwU7Y8Em0CEn+wMM1CtHvEBhKkaO8y5a3gNOCAy9PbtfHT4ym65yC/p+Hy2
	 E2FwYQsLyJBSTsOFlR/oVQV2NsSa+XPu8rLKCjkp3h3LtGtZnm1jXXZiDjPvBusRsJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WgmJN72Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihLcNosj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7891E606A6A1
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 19:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7891E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WgmJN72Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihLcNosj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVJEo3616980
	for <linux-media@vger.kernel.org>; Mon, 7 Dec 2026 19:47:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ht8F5Du0WamPb9bmF7ppmfb3ABUIKVaEDG4slwKQeA4=; b=WgmJN72YaTv8vmgw
	75c4fbwgK7aQn4ysb4UNSEGWCiOur0EonYiEmNBElp6ubbE5dZmEyh4FB6p+C7ul
	9VglqYWf4tv+bR6Pkwcwb0i8Hf5sDKs8V2nQ3gNro5K5uPw4Ch6l2YeROrrY/LSF
	f4L63CPCSEO0ghD3f/WroeC87rXthOOprTRGCxt7iWrMwavIxEhF2FZxK06lCe9V
	gg+RdiOgsue8XBKwGwK/drpkIpePFCcoVfZdEYlogqk53aZbfKK1iVuARxA6Qs2/
	JKbsQaaDPGYKbyAdmQRTijOuoTYH+4AYkqfdWzwBYPremKeFK2M/Mg7CDnYnYDhG
	uIM85A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0upn6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 19:47:05 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55daa76673aso89133241cf.3
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 11:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796672825; x=1797277625; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ht8F5Du0WamPb9bmF7ppmfb3ABUIKVaEDG4slwKQeA4=;
        b=ihLcNosjTHedN6xH2lzfWZwaNAE/qtHChJf/KEWpr4xG7yKnf80N+iqru3MPaA51T+
         W1Imn+OTJrQaARA5RTHn7ExR6iaGng8uJf5Qg1w3SaY90oRO+CfeTK0wyic5D4uKwei8
         BIOCvWNU1TbPyFQOJLWqBFL8974IEyHk9WwTb7GiY0QrpdCqg1jNnyzZ92Gh0lvmhRE7
         q9UXv3O6eDUGa7GK5jaDzFk9rKYI649itIAD1xP5GNTQNsjRbaEDklc2jT+SYyIdEuQy
         SdlzRe2+4I3mH3ncpkyJWLEEFkz/prz73F29saXRHBa1K2TkFnFix2YnlkO+EWwCpMc+
         DGJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672825; x=1797277625;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ht8F5Du0WamPb9bmF7ppmfb3ABUIKVaEDG4slwKQeA4=;
        b=Gw7msV8DRn+agnrS9VIuk3fz7XG0clWmQUv/N+que9X8yfsF5KMG49IypbQ/bq1FvU
         no435BpEtjI2cmtsLCG+TzyxpuTFbzXbVFC/lCHhglR9COpBGz6JiVsjWgBl6zCZf7zC
         qJlY3JhQ7uTJNSlNT1O5ki/RSMn6a9kuHqzogexQ3k6jm0QVJRihBUbtpvan83kD9e56
         /fjgEmDbI3MRu4olXgUDgP6AAM+bD5RapTdgDkpqNyY2NPUuq+kdf3xY3fNQ7x978322
         ptj+NUpJmZpsVVHIDj8mSA10aaexQ9uechP0c6q4b47VP9f6pLbJqZzBeJBSk526CJxV
         Hagg==
X-Gm-Message-State: APuU4Z9jBIwIKWNkf6beNZkjoTURsbYCt1reYVuEWi5EgaB/HdMndM9/
	GK8n1qQWrEpZbzMI6kzkAVWuk8ASd0BKueUjGOG1IHGKg5yJIZ0n9Prrah0RCI863EiuBzQQk2E
	RgFeH9WxULbDZcgQPgjEjDli1nYY64BqKNmJ4dW8WNoAgGPVoVLTaVY1clyJBDqqlpA==
X-Gm-Gg: AZFdTZff5mOqUg6xstCHX6Ln4BoTxW6Gw33ic4jrxJuw0OcCNlblnraSyorxrkSsUFA
	vhimatPKcITb2inc7DPTdlvJupvYmOKeSAQemc9EFlLu19tq7Cl4tpLSv1LZbks0uW+NV7Z5O9Y
	vO75anemgIhF7BNt4sPL+S4aYDZgWX15jXdx5j0br2gxGXmak+qfzPIuiNAZkZGgSWkkTrTLLmc
	FSCofsAi88gAXQu2jvYrwIC6UBFEL5nw1s18sM+Bg4N2XLYSaR1MgQCDy9MvKbOUBWXoX3U/Cas
	KTQIcsD1Qp+ws8q5/q+q8MfVOpc6ecJxWJaiATKKpQhDeLS9pxfs9mGC7DJ3tZHIJVOOmj4ClU/
	ybwYhBISGJ/WTJwBj0DtwBlcdi5ISXcSjp1rZ7hg2PyzxzvWV5oapiELoIPTUFw==
X-Received: by 2002:a05:622a:314:b0:535:25db:17b1 with SMTP id d75a77b69052e-55e38956e5dmr166569961cf.17.1796672824541;
        Mon, 07 Dec 2026 11:47:04 -0800 (PST)
X-Received: by 2002:a05:622a:314:b0:535:25db:17b1 with SMTP id d75a77b69052e-55e38956e5dmr166569581cf.17.1796672824059;
        Mon, 07 Dec 2026 11:47:04 -0800 (PST)
Received: from [10.5.0.2] ([187.14.57.86])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm99338881cf.4.2026.12.07.11.47.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:47:03 -0800 (PST)
Message-ID: <add89721-bbbb-4967-9bf9-4e8e999bfaeb@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 20:47:01 +0100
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
Subject: Re: [PATCH v3 2/4] media: i2c: ov5693: Write format and crop changes
 to a powered sensor
To: Marco Ziliani <rylos78@gmail.com>,
        Daniel Scally <dan.scally@ideasonboard.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>,
        Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>,
        "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org
References: <20261128-ov5693-fixes-v3-0-bcdd169958b6@gmail.com>
 <20261128-ov5693-fixes-v3-2-bcdd169958b6@gmail.com>
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20261128-ov5693-fixes-v3-2-bcdd169958b6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OCBTYWx0ZWRfXxEUL6G9y9WQs
 e5wPqLjvxn7JgNODnCHYD7MrzuGIYVY8KUzx7+WZ3o3LQcbNJ2SzLpOyQMm4QUawQWJGKuyMDc4
 E/K80kYKxJaw2W63ZoYJR4pvd+6P2vei0bT3bXZtYqPfw605SW3+vcW+RgkLfqPh542ejM2kf0v
 4roAcwJdf/jqH+Y3iWP7BKbtOFOq7yUlkkOgZAyDRioh2T19dAh+wdIXfxhLlw4/1zR80jwei6I
 zhwEpoPeh8oQFp0pQQZYgBlV2HUtwmhmwrmlYhX467BvHLz0rK1REmZd9a7MGZQ6N3n52ntzwB9
 Ex62zXaHZtN9DvB3S3t1zHulHoVRe4Jm2dixWcvVEjn2625JSDd7CX3r9pRV7yBw8Rq75e7tH6O
 7jYJsHkrMYiAR2o72Mj1+Yn7an6iMvEvcfnnBCdSkXwyHkb6hZibQ6To1LVTm+XGYyOQQBetSxc
 E+c2TzsMwEgL6dWjPDw==
X-Proofpoint-ORIG-GUID: DYZzTfvspAMGb7-jeWzkZ47KtJhKgb7R
X-Proofpoint-GUID: DYZzTfvspAMGb7-jeWzkZ47KtJhKgb7R
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b170d39 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=rbVJfw3IrUEB4xn1y9Yb+Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=NEAV23lmAAAA:8 a=pGLkceISAAAA:8 a=kWw8jG_8rrgbT5R2xvIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OCBTYWx0ZWRfXypMKbpVMF9ne
 iEK4n+toCuyvzS+WcUjXGcEMgNdJ5AnTBMMEAMJP/2yzUqkVyaYVjtv+hFVCpQpDhGekChikikn
 MURk/lp7odQg4v/b94fErSIqzxmI7WI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070068

Hi,

On 28-Nov-26 00:11, Marco Ziliani wrote:
> ov5693_mode_configure() is only called on power-on, from
> ov5693_sensor_init(). If the sensor stays powered between two streams
> with different formats, for instance during the runtime PM autosuspend
> delay or with runtime PM disabled, the registers for the second format
> are never written and the sensor keeps streaming the first one.
> 
> Keep writing the mode registers on power-on, and also write them from
> set_fmt() and set_selection() on the active state when the sensor is
> powered. pm_runtime_get_if_active() is used rather than
> pm_runtime_get_if_in_use() so that a change made during the autosuspend
> delay is written too.
> 
> Writing them while streaming would change the readout under the
> receiver, so refuse format and crop changes on the active state with
> -EBUSY while the sensor streams. set_fmt() and set_selection() now take
> the driver lock for the whole operation.
> 
> Fixes: 89aef879cb53 ("media: i2c: Add support for ov5693 sensor")
> Link: https://github.com/linux-surface/kernel/pull/181
> Signed-off-by: Marco Ziliani <rylos78@gmail.com>

I do not believe this is moving in the right direction, this makes
an already somewhat weird driver even more weird and adds extra
complication.

Instead IMHO the following should be done to make this driver
match what other drivers do:

1. Remove ov5693_sensor_init() from ov5693_sensor_resume()

2. Instead copy the contents of ov5693_sensor_init()
   into ov5693_s_stream() into the if (enable) {} branch
   inside the mutex_lock(&ov5693->lock); block
   (above the __v4l2_ctrl_handler_setup() call).

   With the exception of the ov5693_enable_streaming(false)
   that can just be dropped since streaming will be enabled
   immediately after setting the controls anyways and unless
   the ov5693 defaults to streaming on after reset, which
   seems unlikely streaming will already be off.

3. ov5693_sensor_init() can now be fully dropped

This moves the ov5693_mode_configure() to stream start when all
settings are known and can no longer be changed and to a time
when the sensor is always powered on so no reason to add checks
for that.

This also brings the ov5693.c code inline with how most
other sensor drivers handle things and I see no reason why
the ov5693 code should be special here.

Also this should reduce the line count of the driver a bit
instead of increasing it as this version of the fix does.

Note I do agree this fixes a real problem I just think
my suggestion for dealing with this is a better fix.

Regards,

Hans






> ---
>  drivers/media/i2c/ov5693.c | 46 +++++++++++++++++++++++++++++++++++++++++-----
>  1 file changed, 41 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
> index d221f7951..3cab73b89 100644
> --- a/drivers/media/i2c/ov5693.c
> +++ b/drivers/media/i2c/ov5693.c
> @@ -168,6 +168,9 @@ struct ov5693_device {
>  		unsigned int vts;
>  	} mode;
>  
> +	/* Protected by lock */
> +	bool streaming;
> +
>  	struct v4l2_subdev sd;
>  	struct media_pad pad;
>  
> @@ -832,6 +835,27 @@ static int ov5693_get_fmt(struct v4l2_subdev *sd,
>  	return 0;
>  }
>  
> +/*
> + * Program a new format or crop rectangle on a powered sensor. A sensor that is
> + * powered off gets it at the next power-on, from ov5693_sensor_init().
> + */
> +static int ov5693_mode_update(struct ov5693_device *ov5693)
> +{
> +	int pm, ret;
> +
> +	pm = pm_runtime_get_if_active(ov5693->dev);
> +	if (!pm)
> +		return 0;
> +
> +	ret = ov5693_mode_configure(ov5693);
> +
> +	/* A negative value means runtime PM is disabled, with the sensor on */
> +	if (pm > 0)
> +		pm_runtime_put(ov5693->dev);
> +
> +	return ret;
> +}
> +
>  static int ov5693_set_fmt(struct v4l2_subdev *sd,
>  			  const struct v4l2_subdev_client_info *ci,
>  			  struct v4l2_subdev_state *state,
> @@ -845,6 +869,11 @@ static int ov5693_set_fmt(struct v4l2_subdev *sd,
>  	unsigned int hblank;
>  	int exposure_max;
>  
> +	guard(mutex)(&ov5693->lock);
> +
> +	if (format->which == V4L2_SUBDEV_FORMAT_ACTIVE && ov5693->streaming)
> +		return -EBUSY;
> +
>  	crop = __ov5693_get_pad_crop(ov5693, state, format->pad, format->which);
>  
>  	/*
> @@ -877,8 +906,6 @@ static int ov5693_set_fmt(struct v4l2_subdev *sd,
>  	if (format->which == V4L2_SUBDEV_FORMAT_TRY)
>  		return 0;
>  
> -	mutex_lock(&ov5693->lock);
> -
>  	ov5693->mode.binning_x = hratio > 1;
>  	ov5693->mode.inc_x_odd = hratio > 1 ? 3 : 1;
>  	ov5693->mode.binning_y = vratio > 1;
> @@ -904,8 +931,7 @@ static int ov5693_set_fmt(struct v4l2_subdev *sd,
>  				 min(ov5693->ctrls.exposure->val,
>  				     exposure_max));
>  
> -	mutex_unlock(&ov5693->lock);
> -	return 0;
> +	return ov5693_mode_update(ov5693);
>  }
>  
>  static int ov5693_get_selection(struct v4l2_subdev *sd,
> @@ -955,6 +981,11 @@ static int ov5693_set_selection(struct v4l2_subdev *sd,
>  	if (sel->target != V4L2_SEL_TGT_CROP)
>  		return -EINVAL;
>  
> +	guard(mutex)(&ov5693->lock);
> +
> +	if (sel->which == V4L2_SUBDEV_FORMAT_ACTIVE && ov5693->streaming)
> +		return -EBUSY;
> +
>  	/*
>  	 * Clamp the boundaries of the crop rectangle to the size of the sensor
>  	 * pixel array. Align to multiples of 2 to ensure Bayer pattern isn't
> @@ -991,7 +1022,10 @@ static int ov5693_set_selection(struct v4l2_subdev *sd,
>  	*__crop = rect;
>  	sel->r = rect;
>  
> -	return 0;
> +	if (sel->which == V4L2_SUBDEV_FORMAT_TRY)
> +		return 0;
> +
> +	return ov5693_mode_update(ov5693);
>  }
>  
>  static int ov5693_s_stream(struct v4l2_subdev *sd, int enable)
> @@ -1012,10 +1046,12 @@ static int ov5693_s_stream(struct v4l2_subdev *sd, int enable)
>  		}
>  
>  		ret = ov5693_enable_streaming(ov5693, true);
> +		ov5693->streaming = !ret;
>  		mutex_unlock(&ov5693->lock);
>  	} else {
>  		mutex_lock(&ov5693->lock);
>  		ret = ov5693_enable_streaming(ov5693, false);
> +		ov5693->streaming = false;
>  		mutex_unlock(&ov5693->lock);
>  	}
>  	if (ret)
> 

