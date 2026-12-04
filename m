Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369521;
	b=H64uq5GQudpRTCnEwmZWjaypCILERfaXOviUqYhGLlLeU0kE7eZlzxoRN16HVwy3a5Nf
	 s3CUll+ARnQYqAPoFz5N7nslTDc89t69AWKn1TOP+CMfcM+NmYnm5O8lu3iWBD8+RJX8x
	 CQeyAlpc+sOXdzO2omnIsfIaBpDP5Et9kpXyE+//ertFeXSpEBRql5K2/RAT8nDQ+h6mT
	 tjQfpeFRex31y4eVITeP7Es1cvU6nZWHcZdGVzNOZQ1+Kejo2Gbr/0tn6zF+ekEXZ9Heb
	 pIEWKF630TPvBCmcDfBSDvqDd7ovFTGcYZ9JWt8sny2DDJs/B4fXLWVn2LPgtcDGmyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369521;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pZmsolm1VZJomQyG7Btxlb46BMu/HQp6oHU5i/0LbX0=;
	b=ypBQTrGbj8Vr+J268MM7XHO1FXVNAq8wbmIbP3QKMRzSIk80HqIAZjVtiWpSIkf23i97
	 VF0vLDQNbjBZZC+IWJH1i8pWOa4I0ucIe+MkER7hWrByR3ziagZC1V2pGB22YZv0MiC9+
	 9apbsBP2lY2r0kRxPZHZ5XMQPtZd7G9x4m/XitgyvQk1FEJt+mfhNrWcB9daxvMbhSFyp
	 73A8xhpRYr1xDiyKXZn/na4ow4M7elQug2zaQLCdXdQr3Lv/BXR/GDIp7mM1Y47gWOycI
	 7ivNIuRrgmDWA6xKgZKmrJmtebQKTifwgMc2orhC4cOXIgAOD2CEmk+Dphtv+E8Fc6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OvvXKMrY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FdebtPBI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7F2606A322
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 07:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7F2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OvvXKMrY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FdebtPBI
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45IOdI1541314
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 07:31:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pZmsolm1VZJomQyG7Btxlb46BMu/HQp6oHU5i/0LbX0=; b=OvvXKMrY5gWrvZki
	TQ7ix9fEIZeIOxnOPcnQcTlOrPgFaQOa5U4sPfoxOogcMuqaJYXiw/ofCcgTTwQY
	TvUdjuxuk31+G/1Ovg9gmzu4rqgdbprIr6WF/xIu2bRO1KzQZIMy60VaODQUTiP4
	jmM5norR+CjQV+x9q21dEw/lXs7vQ7vI+SP/KhRhHLipTLZnMIuQcrU0QvpaRCR3
	kBiGnPTyTc9Thpb+ES7IBbS29bC3JZL6iOOQG/w4wvFVLhIdc0f328/yT3jHMgOI
	h3mNfSm4BVunbtoK+FJKq0+jkDQO/e0D5/eRj9O/2kPw5JEQWcnHK7HCxVkGPz7b
	+ta3sw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ngcx2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 07:31:53 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94960131b4eso108855485a.3
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 23:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796369512; x=1796974312; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pZmsolm1VZJomQyG7Btxlb46BMu/HQp6oHU5i/0LbX0=;
        b=FdebtPBIRMCkRHcwIkTJZbpXid8mHZQXmfmPa9FhTWhU+xSOD0CasyuNqwehsDweR1
         wx3ArCIoIU5UAmnrFq91oYjvGXr0+q2YZPu1OvVnBxyc3ZshC/83pytXlzE63k+CB9Hy
         789CR6bXAaiqtPUD8hp+tFdVSX4lmCKa/EqAw+TW74f3157R93qmAw+5OD9kqRjQkhgy
         9NyCHQKeiilittML+w9lSSAJA23KQkeBZvV+Jv8/K/++YREd0T7WVYJV7H6dFPMO3ZGH
         Qy5bmBWLpEG1MEHdT2I+cXpB4rrhC621m9cstp9y/aKVDOCymawXUk5q0+nkf6VV206X
         YRcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369512; x=1796974312;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pZmsolm1VZJomQyG7Btxlb46BMu/HQp6oHU5i/0LbX0=;
        b=oSRUxj81gJ7w4a2bw9pBzHhsXEtSSwE+YGncH8hp+pgyuQm5wao5b4l6GXqQPwoXnE
         ZeglAe6Tn/3G9WxrvZWbrcSeZjRREH4oq/Cj+/D2XFuFQwPyE0uKcKccx1BRSeD0qXwj
         Tb6SdgD9Owe070RuWet7N8uy7gexLpSgdGxAaiUBOlNm+Q0EbzP04XwBhYic32vvy1VZ
         hnF+YtBvRKbGYkudKMkdT+/Rltmd0IehdYFxnuyqgKH9Ernyrq7RmVByJvznTdw43z5F
         UdyfvlGFTJcvtN15H8HcWsG7ke7MhZbBZRPXP/dlmD9XADLIPSjy9PN/bghykyDEe5p1
         fxHw==
X-Gm-Message-State: APuU4Z+sfm/2YxUWl64nAOCfB8sSc+5hxhtF6kvaZVZdz9nbeuglqigw
	nP31xrkBnEUuJDNFE9H9fpWR0iBwedQ8Oq9q1TmmVuK9LPsr3QAt+eS/Lqq315KBQDcK5EKERZ2
	DUWr4HhuP3XN81ifZqhGu7BZT3bhprDfFgVoKR23+rdIEUirx+UkLJGTWaiYE05CDCg==
X-Gm-Gg: AZFdTZfyeSKpVWCleH3pbjHydWapRV5GAqNvFEsSJlmeX3JvQ4xHJs3NW5EksvGahfo
	VARzY7li4qqFqA1ckYLF9ZoVvLoRtz5qKz3xDyx5bEi3/CO9yB6EwWIQiHfM8TYE05f1OEk+65d
	VDkkLlo2t8q8cphAqeXTnK/frt4t4s33+lyGu2eJnzE6ZWL78VUDC3glr5fpxkNRjfZGI2wCWeR
	7LGR84q42UDg6eNPXDfyzOBb1YhR5zxu/ElHlGekrtB2C0XV7XR/NgTkx8R9mZX09FnFoJkQXR9
	2G1SHEHJHXZBzLwPygQtOMyOlfHrsLseH9PaYmdnR8oRbmQJ8/4Reu0jA71Y8eyVE/Ro6rwpmPA
	cr9aTXkijMLNbzyu36HY928O/ue3tCktF2UCn/OI3W+rIhJ3Vb2O84hSVx5de62b7Bx3aqDGxml
	YgmjFMnPi/Yuqk
X-Received: by 2002:a05:620a:4011:b0:93f:43a4:a47e with SMTP id af79cd13be357-94a827e7129mr203629985a.43.1796369512362;
        Thu, 03 Dec 2026 23:31:52 -0800 (PST)
X-Received: by 2002:a05:620a:4011:b0:93f:43a4:a47e with SMTP id af79cd13be357-94a827e7129mr203625785a.43.1796369511722;
        Thu, 03 Dec 2026 23:31:51 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm144515765e9.13.2026.12.03.23.31.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:31:50 -0800 (PST)
Message-ID: <d3218fc4-beb3-4d92-8ebf-a832f6fffd04@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 09:31:50 +0200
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
Subject: Re: [PATCH v4 02/14] media: qcom: camss: csid: Add an operation to
 read the SOF timestamp
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-2-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-2-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Gq43g4BDI9rACiQzKCVbftDFFaBo2VdX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyOSBTYWx0ZWRfX00RgM/IRmZMW
 iLdnu18u04o4DS/kESbb0mK0T40AWK7nOD4mKQYbqgTyK8LWy0pj7ECXA3Yu6xJAefpai3+YRno
 /EyswaCm8Qw2vFdtLg8d7kL/B+RIA+U=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b126c69 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=n8IlR8rfZ27013JM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=azFTyTkHoo-1bBfbsA4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyOSBTYWx0ZWRfX6HlPRkG4JdLV
 vPlNDwJ1Fx0YE7HYJdNjaJikzPUk0AMFRWpmaoftx/lz8rgNIwb7Cr40R3JcYr81u51gnsAf2TJ
 eoArAQbVfOejs8/hcjFYk4A96PnrpzxDpqFw0gPnBu+L4k0OqZlmn1jlyg3blhICf9RDbAL3be9
 sTUl7neIv/HKgvB1Zp8FmqDBZ2NkBh5yOEKpqwdFeAbpZZIGSHZKMIivvNHOF050Mmc7X+wCcjI
 iggceASJBnf7lZcDE8B9bCf8lnJMCE7ShUztdVgX7LCU0sI0624Pnn2Bdh9y5CYxKH+P58pxIMB
 X6UfXc2t3mNakGGmmpgR3h5UqXQSD0cOBHA3i87ZI9kDD/vkZ6BZHgEYZYNJ3NqcjtnmO2vz1pm
 G2+f6D716dJxDTqJCfgCImCKRAz9IfdhA7gdgCexwmK8yOpF7BlzuMTJCgkiLJOSK86HaTQwvnS
 VEfkieX6aQMREsoH4zw==
X-Proofpoint-GUID: Gq43g4BDI9rACiQzKCVbftDFFaBo2VdX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040029

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> Modern CSID revisions latch the global timestamp counter at SOF. That
> counter is the ARM architected counter, so correlating it with
> CLOCK_MONOTONIC through ktime_get_snapshot_id() turns the latched value
> into the time the frame actually started, rather than the time the
> interrupt handler ran.
> 
> Add a hardware operation returning that counter value and do the
> correlation in one place, leaving a CSID revision with nothing to do but
> read its own registers. Keep the result for the frame being captured so
> a consumer can pick it up the same way it already picks up the SOF
> sequence number. Revisions not implementing the operation keep reporting
> the time the SOF interrupt was handled.
> 
> Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-csid.c    | 119 ++++++++++++++++++++--
>  drivers/media/platform/qcom/camss/camss-csid.h    |  27 ++++-
>  drivers/media/platform/qcom/camss/camss-vfe-17x.c |   4 +-
>  drivers/media/platform/qcom/camss/camss-vfe.c     |   6 +-
>  drivers/media/platform/qcom/camss/camss-vfe.h     |   2 +-
>  5 files changed, 142 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
> index 0f819c34e760e2df1aebf2215b8717521f11bb86..fd53e854454a6fc9d7cbe0c946a852a6f009cab3 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> @@ -8,14 +8,17 @@
>   * Copyright (C) 2015-2018 Linaro Ltd.
>   */
>  #include <linux/clk.h>
> +#include <linux/clocksource_ids.h>
>  #include <linux/completion.h>
>  #include <linux/interrupt.h>
>  #include <linux/io.h>
>  #include <linux/kernel.h>
> +#include <linux/math64.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/regulator/consumer.h>
> +#include <linux/timekeeping.h>
>  #include <media/media-entity.h>
>  #include <media/mipi-csi2.h>
>  #include <media/v4l2-device.h>
> @@ -37,6 +40,20 @@
>  
>  #define LANE_CFG_BITWIDTH 4
>  
> +/*
> + * The CSID latches the global timestamp counter on SOF. That counter is
> + * the ARM architected counter, 56 bit wide and ticking at 19.2 MHz.
> + *
> + * Every CSID revision implementing this latches that same counter, so the
> + * width and the rate are kept here. A revision latching something else
> + * would have to describe it from its own implementation instead.
> + */
> +#define CSID_TIMESTAMP_WIDTH	56
> +#define CSID_TIMESTAMP_MASK	GENMASK_ULL(CSID_TIMESTAMP_WIDTH - 1, 0)
> +#define CSID_TIMESTAMP_NS_MUL	10000	/* NSEC_PER_SEC / 19.2 MHz, reduced */
> +#define CSID_TIMESTAMP_NS_DIV	192
> +#define CSID_TIMESTAMP_MAX_AGE_NS	(2 * NSEC_PER_MSEC)
> +
>  #define MSM_CSID_NAME "msm_csid"
>  
>  const char * const csid_testgen_modes[] = {
> @@ -779,9 +796,11 @@ static int csid_set_stream(struct v4l2_subdev *sd, int enable)
>  	}
>  
>  	if (csid->phy.need_vc_update) {
> -		/* Set to -1 as we want to do atomic_inc_return to read */
> -		for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS; i++)
> -			atomic_set(&csid->sof_seq[i], -1);
> +		for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS; i++) {
> +			/* Set to -1 as we want to do atomic_inc_return to read */
> +			atomic_set(&csid->sof[i].seq, -1);
> +			atomic64_set(&csid->sof[i].ts, 0);
> +		}
>  
>  		csid->res->hw_ops->configure_stream(csid, enable);
>  		csid->phy.need_vc_update = false;
> @@ -1367,7 +1386,7 @@ static inline unsigned int csid_pad_to_port(u32 pad)
>  	return pad - MSM_CSID_PAD_FIRST_SRC;
>  }
>  
> -atomic_t *csid_get_sof_seq(struct media_pad *pad)
> +struct csid_sof *csid_get_sof(struct media_pad *pad)
>  {
>  	struct csid_device *csid;
>  
> @@ -1378,17 +1397,105 @@ atomic_t *csid_get_sof_seq(struct media_pad *pad)
>  	if (!csid->res->frame_sync_en)
>  		return NULL;
>  
> -	return &csid->sof_seq[csid_pad_to_port(pad->index)];
> +	return &csid->sof[csid_pad_to_port(pad->index)];
> +}
> +
> +static u64 csid_timestamp_to_ns(u64 ticks)
> +{
> +	return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTAMP_NS_DIV);
> +}
> +
> +/*
> + * csid_timestamp_to_monotonic - Turn a latched counter value into a timestamp
> + * @csid: CSID device
> + * @ticks: Counter value the hardware latched
> + *
> + * Return @ticks expressed on CLOCK_MONOTONIC, or simply the CLOCK_MONOTONIC
> + * time of this call if the architected counter isn't what drives timekeeping,
> + * as there is then nothing to correlate the latched value against.
> + */
> +static u64 csid_timestamp_to_monotonic(struct csid_device *csid, u64 ticks)
> +{
> +	struct system_time_snapshot snap;
> +	u64 delta, delta_ns, now;
> +
> +	ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap);
> +
> +	if (!snap.valid) {
> +		dev_warn_once(csid->camss->dev,
> +			      "CSID%u: Can't use hardware timestamp, no clock snapshot\n",
> +			      csid->id);
> +		return ktime_get_ns();
> +	}
> +
> +	now = ktime_to_ns(snap.systime);
> +
> +	/*
> +	 * Translating requires reading the counter the CSID latched from.
> +	 * If timekeeping is driven by something else there is nothing to
> +	 * correlate against, so report the time this event was handled.
> +	 * Below CSID means clock-source ID.
> +	 */
> +	if (snap.cs_id != CSID_ARM_ARCH_COUNTER) {
> +		dev_warn_once(csid->camss->dev,
> +			      "CSID%u: Can't use hardware timestamp, invalid clock source (%d)\n",
> +			      csid->id, snap.cs_id);
> +		return now;
> +	}
> +
> +	/* How long ago, in counter ticks, the timestamp was latched */
> +	delta = (snap.cycles - ticks) & CSID_TIMESTAMP_MASK;
> +	delta_ns = csid_timestamp_to_ns(delta);
> +
> +	/* Fall back rather than reporting a nonsensical timestamp */
> +	if (delta_ns > now) {
> +		dev_warn_once(csid->camss->dev,
> +			      "CSID%u: SOF timestamp predates CLOCK_MONOTONIC, ignoring\n",
> +			      csid->id);
> +		return now;
> +	}
> +
> +	if (delta_ns > CSID_TIMESTAMP_MAX_AGE_NS)
> +		dev_warn_ratelimited(csid->camss->dev,
> +				     "CSID%u: Too slow! SOF timestamp is %llu us old\n",
> +				     csid->id, delta_ns / NSEC_PER_USEC);
> +
> +	return now - delta_ns;
> +}
> +
> +static u64 csid_hw_sof_ts(struct csid_device *csid, unsigned int id)
> +{
> +	const struct csid_hw_ops *hw_ops = csid->res->hw_ops;
> +	u64 ticks;
> +
> +	if (!hw_ops->sof_ts)
> +		return ktime_get_ns();
> +
> +	ticks = hw_ops->sof_ts(csid, id);
> +
> +	/*
> +	 * For double-buffered CSID registers, the CSID configuration is
> +	 * only latched on the first SOF, so no timestamp is captured for
> +	 * that first SOF.
> +	 */
> +	if (!ticks && atomic_read(&csid->sof[id].seq) == -1)
> +		return ktime_get_ns();
> +
> +	return csid_timestamp_to_monotonic(csid, ticks);
>  }
>  
>  void csid_sof_event(struct csid_device *csid, unsigned int id)
>  {
> +	/* Read before the sequence number below, which arms the first SOF */
> +	u64 ts = csid_hw_sof_ts(csid, id);
>  	struct v4l2_event event = {
>  		.type = V4L2_EVENT_FRAME_SYNC,
>  		.u.frame_sync.frame_sequence =
> -			atomic_inc_return(&csid->sof_seq[id]),
> +			atomic_inc_return(&csid->sof[id].seq),
>  	};
>  
> +	atomic64_set(&csid->sof[id].ts, ts);
> +
>  	if (atomic_read(&csid->frame_sync_users))
>  		v4l2_event_queue(csid->subdev.devnode, &event);
>  }
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/media/platform/qcom/camss/camss-csid.h
> index ccafdbf3a9fe0c282da68ccdd04661b3fab81ff5..4925ea714aa74081a2b602f08696734b1087babb 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.h
> +++ b/drivers/media/platform/qcom/camss/camss-csid.h
> @@ -111,6 +111,15 @@ struct csid_hw_ops {
>  	 */
>  	int (*reset)(struct csid_device *csid);
>  
> +	/*
> +	 * sof_ts - Read the counter value the hardware latched at SOF
> +	 * @csid: CSID device
> +	 * @id: CSID src-stream ID
> +	 *
> +	 * Return the raw counter value of the most recent SOF
> +	 */
> +	u64 (*sof_ts)(struct csid_device *csid, unsigned int id);
> +
>  	/*
>  	 * src_pad_code - Pick an output/src format based on the input/sink format
>  	 * @csid: CSID device
> @@ -155,6 +164,16 @@ struct csid_subdev_resources {
>  	const struct csid_formats *formats;
>  };
>  
> +/*
> + * struct csid_sof - What the CSID tracks at start of frame, per src stream
> + * @seq: Frame sequence number, -1 until the first SOF of the stream
> + * @ts: CLOCK_MONOTONIC time of the frame start, 0 until the first SOF
> + */
> +struct csid_sof {
> +	atomic_t seq;
> +	atomic64_t ts;
> +};
> +
>  struct csid_device {
>  	struct camss *camss;
>  	u8 id;
> @@ -178,7 +197,7 @@ struct csid_device {
>  	struct v4l2_ctrl *testgen_mode;
>  	const struct csid_subdev_resources *res;
>  	atomic_t frame_sync_users;
> -	atomic_t sof_seq[MSM_CSID_MAX_SRC_STREAMS];
> +	struct csid_sof sof[MSM_CSID_MAX_SRC_STREAMS];
>  };
>  
>  struct camss_subdev_resources;
> @@ -271,12 +290,12 @@ u32 csid_src_pad_code(struct csid_device *csid, u32 sink_code,
>  void csid_sof_event(struct csid_device *csid, unsigned int id);
>  
>  /*
> - * csid_get_sof_seq - Get a pointer to the SOF frame sequence variable.
> + * csid_get_sof - Get a pointer to the SOF state of a CSID source stream
>   * @pad: Remote pad of a consumer's sink pad
>   *
> - * Return the counter or NULL if @pad isn't a CSID or the CSID doesn't support
> + * Return the state or NULL if @pad isn't a CSID or the CSID doesn't support
>   * SOF tracking.
>   */
> -atomic_t *csid_get_sof_seq(struct media_pad *pad);
> +struct csid_sof *csid_get_sof(struct media_pad *pad);
>  
>  #endif /* QC_MSM_CAMSS_CSID_H */
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> index 4972d3ab65078387735ef2e853bf1c9c3d82baee..75f83601da8ef671d8a9f63e8df264729bf256f2 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> @@ -491,8 +491,8 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>  	}
>  
>  	ready_buf->vb.vb2_buf.timestamp = ts;
> -	if (line->sof_seq)
> -		ready_buf->vb.sequence = atomic_read(line->sof_seq);
> +	if (line->sof)
> +		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
>  	else
>  		ready_buf->vb.sequence = output->sequence++;
>  
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
> index f9bd2367671f6e50c6948a6405f78b8c2b03e5f7..73320bffcd48936372a2b2c4f79b09d3575bdcec 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> @@ -475,8 +475,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>  	}
>  
>  	ready_buf->vb.vb2_buf.timestamp = ts;
> -	if (line->sof_seq)
> -		ready_buf->vb.sequence = atomic_read(line->sof_seq);
> +	if (line->sof)
> +		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
>  	else
>  		ready_buf->vb.sequence = output->sequence++;
>  
> @@ -531,7 +531,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
>  	}
>  
>  	csid_pad = media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD_SINK]);
> -	line->sof_seq = csid_get_sof_seq(csid_pad);
> +	line->sof = csid_get_sof(csid_pad);
>  
>  	spin_lock_irqsave(&vfe->output_lock, flags);
>  
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
> index c37526caf9a6fc052c3f4ab4215e635167f6da95..b0921e348f2c73a5533c196400c70da187be2cee 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.h
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
> @@ -94,7 +94,7 @@ struct vfe_line {
>  	struct vfe_output output;
>  	const struct camss_format_info *formats;
>  	unsigned int nformats;
> -	atomic_t *sof_seq;
> +	struct csid_sof *sof;
>  };

Looks good to me now.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

>  
>  struct vfe_device;
> 

