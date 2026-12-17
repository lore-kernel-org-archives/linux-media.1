Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528371;
	b=GGqvE/qbdS2Ks1Sk/YPPwMzNG1tM2KuBku+1y0Gn54BMI4oO0M/PMENXql0j9RNOQxpo
	 uQA+jxzRKPALpvgvOIHd+UPxUm8RC1TEKAhH6ANAnDUCPCdzywkbLQpfrD8GlI64/QHB4
	 ZKBKvCmRkamy1JQBemJhFkYyjjDE+J8QD2MTnAaLZnKsOv4RvJwwm+Ttf4Fe3GF0uvU9K
	 k9UtnZs4gB0sIybnjVrUPkmRmaJhvpyN7jYeajSP3d1DrxVVyiZKV9I7u2v+78AEXNeoZ
	 UqeaPygVqqtkRLEnUNy+6YEUS9cEcL6y8+eGHBd/SWQ/DWLImX+hsLVHOxfYYW1sbfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pbfrvicvd04U4BQISZzTWxAg1G/7HJDKVFuVbRO3EcI=;
	b=HpmgiLaX1Xp1r7ejXRUrhkBWKXNBHa+VFrNmKJvBlFBX3WwFjTNP++gL/HPwS31nghq3
	 A9aqSxu34hOZIv8W39pZewbuphVwTU21/TMS8ezio6jehg7Ynf+a/WconF1SxLNGadoET
	 CVGHZ/HvkV6IHH/EDfs4cFD6UcZSsBjdokpQzRgnEJ/xVPaMJkfmh2133te47Sg8xSLYv
	 lVwzyUy2LkwabVKZRdUQ1plyHNbQVNDa0VRl49tCib2RazVaZVocw/k/E0031wfrZMjn6
	 FAVQzkXNcYgTRzfXhAZpvIY8qQ0oglQi2uS4lIKvNbyP4Xz3RYRbfQUFR4R+uayGjfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NyBOMBqa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tz1WG+Si;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFB5606A32C
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 17:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEFB5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NyBOMBqa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tz1WG+Si
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Tr9891041
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 17:26:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pbfrvicvd04U4BQISZzTWxAg1G/7HJDKVFuVbRO3EcI=; b=NyBOMBqaO8cMw8kP
	dJHcIuCEW0WyBGlSe5Yuu343yZ6nfsBcjtuzEgWIzDVO8ewdsziQ7AKkOs1ly060
	MBXQqJsFiSdwkOh+e3ZMKF89sFaaNuJ+zaSnLKVyiKd+txPj2GigAzOiLbK0o83X
	A3TN0rkyp4u9YeSrmN2FJ2F2XoCMKvgTJWHhDsqD3zH7rPBag2WdbHt92CYtXoXv
	7G75Ls3nlew1RLXrn9DOh/ed7HQosOWKBCMTvv595FmLaZKTQUz51fIDWS+DMeqs
	v8GfdWqoMPM4pmrlZ/MWW9TA7kCr4n1wAmqWO5EsuL2BizFmkV4oh78xKqBwTLh5
	T58yKQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s1mdv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 17:26:09 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so107210685a.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 09:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528368; x=1798133168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pbfrvicvd04U4BQISZzTWxAg1G/7HJDKVFuVbRO3EcI=;
        b=Tz1WG+SigESj32MftZrHVL3AW4OEk65D70g9OsmdScliafoAYBpDmuJbC0JvfD3u7F
         CFaFy1NjIjWMrGVCjXZ+0HTVOONlBN650wu+4mouCSsgt8lSBN5dbzpLrGgnhLAzSpOq
         wx9Y+G8UO9TflUD8W7Jvo/6roib7qyLI6wzwl7HaSe6o1ObE5y21/R5MNIw+EaZAtq5S
         ZWxNYJidqB4sLnCoKYPaugpmV2HvUKcMDhOJBh3dah5KT5hra4GodB5DsExwuTMv6UGz
         8d2iLBra8/LvsWHyjOW6XIc8crvg9kcwzgqurSYrZhsQdvz59WNMDFIPaor8jeM/Z7Eb
         ca+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528368; x=1798133168;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbfrvicvd04U4BQISZzTWxAg1G/7HJDKVFuVbRO3EcI=;
        b=hp1JiuXZOnAX7YuN0XNM4llhtJhIom3MGdXFg6IhJgFlvR2+j4KBtPfvvvue3QkCyC
         qM2e2ev6jmmQj+6Zs8NjXlfW+p3v8VOdDnXmUJOhM3MNvrS73s3x3oseo7tLELFFDv+b
         9YMZwRhNuynsHeZzT0aK68yWKrSEmdlghBoHHGhZPAhWahst4sBLap2sXzN46acfhrxs
         0d9DC1VHxHzkRmc0bDatk03wOUwsboKTDirQZT7t1k+8XUayZwBOqTPLkhjUK+jUjoGu
         Dysq124Cpx/lW0+UBI6zKqV0if+UQ8+zhPo3BerF1PZkoMoQv0lFDA6VtmTq16JK92ew
         jjzw==
X-Gm-Message-State: AB4q+uHRbd0hOtmMDqO4q5U5XHozZddgh6c+7TbzqJD3i/vHidkbr3uw
	XG7+H1lCJuZKmUUdTbbJ2NQCS2Ids36GYNHeEuue/u45FpJax/LMRe/RoI0xrI2ZY0bKxEXrtU8
	qbv4UbF4trRk5cIhOcZhQC5nwHLzl2Nk3RFKVwxxFkbHT8KayYh1rXCIuUE6FV8Ybhw==
X-Gm-Gg: AZFdTZe158n0Z/v8vqMTaZGZHCdNR4Ht3n4B3TJcJnoEnZYXJKAlAcnR1Cnpa8f2BXx
	rKOokrhGKHFlzVdhQItYt39Ltxk/RIZ15dGoQ+VwTa587/b6v/8LjHYS0ljeLoxKGV3co+jL1rK
	eQMnG8TOsu2NLbG/UycAVY8aTCHZL+Jv2al41xhaKtJkDB8ijImsSXgr0gN6R8GJwBZiACELb0l
	w4lhmJ099HNv3bpK/sTi5cBFd2OshiK6CSnOSlh2I2y5lpwmM6wD8UuRktwB/egmFamtXje4HOF
	eeqCNuVy14VE34SbaA/EWPBHKMN0OFPqKUqygBMhNcMEZhXur7aG3INqxWX63rTV9yH9jBC/R/7
	1hYFhH3ytYi6QIybLgEHg+67DG37tXupBeoRWv5mUKrDtLPpOls9fKdaN79pPdVFHImx+PD5N7V
	WPg53mDhxUFlAu5em4kpcV9l4=
X-Received: by 2002:a05:620a:2808:b0:94b:7d6:683d with SMTP id af79cd13be357-94f11149dfcmr503420885a.28.1797528368011;
        Thu, 17 Dec 2026 09:26:08 -0800 (PST)
X-Received: by 2002:a05:620a:2808:b0:94b:7d6:683d with SMTP id af79cd13be357-94f11149dfcmr503410485a.28.1797528367322;
        Thu, 17 Dec 2026 09:26:07 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1c9bsm193025366b.46.2026.12.17.09.26.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:26:06 -0800 (PST)
Message-ID: <dafd1ddd-ae10-409f-adac-dd194ee01024@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:26:04 +0200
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
Subject: Re: [PATCH RFC 2/2] media: qcom: camss: tpg: Set entity function
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
 <20261217-tpg-compliance-v1-2-847ea066ea04@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261217-tpg-compliance-v1-2-847ea066ea04@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: -b01y03GDQDTueNfHx5UlOHF9E3wizxs
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b241b31 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=-5tTMHeQUJGRlmB57bsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: -b01y03GDQDTueNfHx5UlOHF9E3wizxs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX38HaRZCq8TLH
 HVjuaQQImCUfiC+c0KxTS3odZGcJfOd0/PUEYTHFNZgJb93chVWxtUXnzrHcFlOqSE5DY1d8H4c
 vd/xzfozs5vgo0UFe9Iwsc6PNujAl2WJUp5Y4HLUYpV/LkZNgXY90hAWdX8SZ7l44SWfqG1FIWR
 swzAbrNq8X8zJR1+ODuQtH+YsibpRdzXeQFom8Qw7e4v2IyQtTCf/FHqHZ96Q2qMoB7SmnINuFd
 LEng3I6F1FC0QALzeUC/pw9/5M+tdFGv1OcxMO3YvWOqKQncgscMQptXLBnvPQmeTMXMIdls6YL
 1835mvv5dWmcG20pr7tMrJhb7o7565x+6JRAkfO78TXgO73urwf8iJOAu9dtGSHXB8PLgZU7l2E
 FciqpTAkRo3F0IM0JzWfyANQDlH3ntimrbyQWyJLDqH6LAW54eBadH8lTkNB6+cFKiqdfz51hOq
 tM68hrdThrA1asKyM4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX2swSECIMHAuQ
 6TOWhZCwysPYg38L+aBdqCXJisfh9njqO4KXYirgA8/FBpkx6P+fEx9nbtwV+u0Yp8dgMGnUvs8
 zDs9gNqFId/5VNEu46gt53ujyWoxBvM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

Hi Loic,

On 12/17/2026 12:53 PM, Loic Poulain wrote:
> The TPG subdevice does not set an entity function, so it is reported as
> MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN, causing v4l2-compliance to fail the MC
> information test.
> 
> Set the entity function to MEDIA_ENT_F_TEST_PATTERN_GEN.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-tpg.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-tpg.c b/drivers/media/platform/qcom/camss/camss-tpg.c
> index 518bc800fd4a..33524e7ab59d 100644
> --- a/drivers/media/platform/qcom/camss/camss-tpg.c
> +++ b/drivers/media/platform/qcom/camss/camss-tpg.c
> @@ -495,6 +495,7 @@ int msm_tpg_register_entity(struct tpg_device *tpg,
>  
>  	tpg->pad.flags = MEDIA_PAD_FL_SOURCE;
>  
> +	sd->entity.function = MEDIA_ENT_F_TEST_PATTERN_GEN;
>  	sd->entity.ops = &tpg_media_ops;
>  	ret = media_entity_pads_init(&sd->entity, 1, &tpg->pad);
>  	if (ret < 0) {

This seems right way. But on some generations we have entities like csid which 
have two functions, it  can accept the stream from connected entity or can generate 
test pattern.
So far test gens were implemented using ctrl framework. So we may need to add this function
to csid's generations which support test generator.

~Gjorgji

> 

