Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374457;
	b=tgEPfsZzAD4kzKiLT7POiwGn2w9IbMXMLIX+O+9tmw1wKKXydWVo/mlmZaaiRr4TBOFC
	 HLzbxCkwa3sm/EiWTwrY9/9DzD7jcDCWoT/BgKfMDlc+vp2GKTkMdqhN+DkvjK+FkzQJI
	 4p9ceHUQzz6wXH0AT3by7uqdtWxbPRmHTxy+98+9MgbNv8GqAlXxSlPuJJ57RS2E7r7Sd
	 vi+iMPpRFfURx4wK3MSuK7RDW1cHRwQByKACs7MMlb9IjTSIZXzHlB1a8vr5rY8OJjtme
	 Tr4gkxR2fnFytXzIYzYr7vyt1W1vMbk7Vxi8YCNBSdvJrUB2NXq2yVfB4vCuynlN/MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5NQqDRLMfBz9cKl5m2AeFZCGsCVI6lB58brBzAN/gkQ=;
	b=rfeQu5vackyCfQnr9/j4G7h2tcQTMCKN7PH0/qbj3NvWh2jbqALr1U2MRhV/7IN9P0oA
	 lyvMzYEkZ8vzmmK/8HP+STjHrEVw33mZbIe0onMp+y3YPaPSVCa7khFkIV/duYz2OninH
	 JjHwnoxl6xeNOuxSNch/nZVF5F+u2U6M7kg5i57uw6bXC1tnVhN1bz9Kvd78XKxGHNXox
	 GN6LEg5NPaaT7F8RAnPH/5SgtXp/p69eOOBG/FqbTgTjJqFflPI2+JAO2fHabtUGtRi+L
	 lcc0uI9abv3MYuImpLJGuO7bN56UCjR7kTk5sWqfgl0z2fkKIQLE5vZ9gQrtn8smcyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dR668R8K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XcB4mVv8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2D3606A322
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 08:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D2D3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dR668R8K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XcB4mVv8
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GFqF1059631
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 08:54:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5NQqDRLMfBz9cKl5m2AeFZCGsCVI6lB58brBzAN/gkQ=; b=dR668R8KmsxcA9ZO
	fL2ius5k50NwqBov3SC4N8+quFFL2uw+n8McSMi1m/oy/RVCysr9mhZ1ZggnbEFv
	lyCqdyR4/dUkR3kk4vgIpVa0pHqRNabDtsUGof2h321a/6vh/nTNjZ37AG2de/YI
	/CJ+m+1gJrtYQ04dHK17zY2SjYdFsoJX8KD8xU174PQNccgnXbstTZZBSUoFaW40
	JVVdkD/P+WXP8iC0gO49RLuMkh7zbd01f/F9FxY/6ebxDGt8b5mB0sBohyFo1p6g
	sK24z8RTMG4YKb/xwj0QR6O1xVY6+QvJu756LI3j6yma7qPz0ATIVdz+aAIFU49q
	x1H8oA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q0mep-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 08:54:10 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso95066685a.1
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 00:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796374449; x=1796979249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NQqDRLMfBz9cKl5m2AeFZCGsCVI6lB58brBzAN/gkQ=;
        b=XcB4mVv8w0NzI/2P9v9xrcHdKNIsavU6HCzqTmUaqnVKpUeNlgMO8bqHPLknMGeXW2
         mVmEm971NLqGEK9pajY8Z5q9dK7EIVv6PWbuhIJFpKPkLEYcz0pmkrp4PJjFuDBkFr8V
         cFLt7zOnqKsSlfIJvYmcEmIMy4XvlYBUzcSpA3WLHb00Nr6Vupr7ihXzbzp/n8vG5xcu
         N4AtZQY0O6a8E9DszZMB9ItGrOwOin1MkPFTFmgZhyTrWejyhMGr3f+dm9bqFFPF96kO
         B1YyybqRjXyC1TzHAPfCLZklRja9TLmG/xjSqSZwmxyApXcU7HZ8ekwDeXchwCSD7aos
         Z5wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374449; x=1796979249;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5NQqDRLMfBz9cKl5m2AeFZCGsCVI6lB58brBzAN/gkQ=;
        b=C0cWn1cZoqtXd6aT5Mzg/xPF5VUN3rFuV3L05qVHIL+1OWZijrUXjjGC1l/wAFJDx3
         /hLxEVdbH9B0D5sN9SZnasxj+dKbGOyiPevomwiksK6rf1+HqdJ2hBqDvQWpX/Pdvj7y
         7uWt1mCryKjVdK6aagREcGMd8LoNgVlbW/E2DGqI96t5YKxjX7emUhvkJcQZrsJsZzSu
         rJViuQUK9eeEE549vxY6CqEGSe0e1swU8b8zj7zP1QhUW0TxuBRZRmcr7NRc0KTzjnyj
         L/q8xhINZjMbqhruWeByMWSlYKI5RY4V8wIbtrSr7N7wCCVePGgCk0svtdPnmIIEryj6
         pcdg==
X-Gm-Message-State: APuU4Z+YXsKAyxIEQPiI/XgGGzdQ41No+NsMhSH0vMEx5jCHGGyAUXnO
	8NSiCW3kHiMHnOkRWlQOPcr0J1IXb3UoPWSjMDJIihtPnXt48wugpfNgi4xcnmzRvRTK6SY6vC4
	F1mjOBcpjhqOSSQWc5mgOv1Q4Dh9iD3XDFB4mU2WAOn0lE8Lk6v4usKTCpwt0zVh9bQ==
X-Gm-Gg: AZFdTZd5osnfVqsS1ZI8c9UfplWFWsRJD2KTLTNrfgFPkhsWiChgICJ36txs8aoL1A4
	o8Zs1YsGmRA5vk4rxKWeZucm5RIcWnCluZpEeG1ytpN8BKg93vCoW2XOmhuIqbdOnKGaMvzzWoL
	Oqpw7V6os8Us5zfxGdVdBlGzUtnGUsSO9fhNAbaMF3vuXXBX8eyOA70UYp7qKZf5TXUJAKXeQnX
	1cQk3lN9kCloRELxA54LHVL4ofrV8gxckG23RLUhHCsBVOWdORV+aczptqnzZukvNWkqCdMZg/i
	G1/pmesBr43csi22nlrLSwhu7tpe5ARgwZSek8Bn720MjjFlDhnft7At2jOy1iD0z63YuDMsa3R
	3bvUWNPRQRAjeevz/F/9KqPGk+MJsOUG/Ez9SF6+WrbXcL5xZu8f9PUbNc/wz7FKM7FOdC+FHQp
	XwqjMxZbB/YGld
X-Received: by 2002:a05:620a:3192:b0:93c:5c60:c3bb with SMTP id af79cd13be357-94a82f28d1bmr195626585a.62.1796374449471;
        Fri, 04 Dec 2026 00:54:09 -0800 (PST)
X-Received: by 2002:a05:620a:3192:b0:93c:5c60:c3bb with SMTP id af79cd13be357-94a82f28d1bmr195624085a.62.1796374448918;
        Fri, 04 Dec 2026 00:54:08 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm23198535e9.4.2026.12.04.00.54.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:54:08 -0800 (PST)
Message-ID: <1d5a1947-5d8c-48dc-bdb5-c3e1297979d7@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 10:54:06 +0200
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
Subject: Re: [PATCH v4 09/14] media: qcom: camss: Tell userspace we're using
 start-of-frame timestamps
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-9-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-9-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfXzFrZcWFzSUmq
 15iQJdky9nBUupa2CMo5EyhVpD4H1WkuJZVktf9lVoRYrT97YFfqq9c6b0tLvxii4YutuqSugK3
 gMSAudRdowSvwyi2dd68TjTWgH4h6o1DpY0t6aQ+CdG4d1mLggby7/iJrRgGtVeRUSOb6ykvLm5
 aTLkZ5/TmlEUEl6Xb4XfoQBgs68IbY+8M2OxeAfKYBVo97MWjk5uKQI6tJOpxMteoWsyIE6g4D7
 1HMaEZUxNwiKY6HFjzPtE02kc6vTLNR3ySPPE22H3BaV2tkPzuxQ85juCJFiS4ZUj/y1WBOGIFd
 1hqDg/bhTrXaGhzahJsDHDGLcsZl6pQNQSXbPTsgnSceEsFGQETVf/Gqwn5P2XhMZMjIhFZHaBP
 VXsmP4jdGudkTaFKMflY29jYQ8u4O2EUcLyUZyvx1F+j4ifgkro4BOeZf1MMUvI1BXU32aGjltE
 oj/hZ4o6lGytfx+XsAw==
X-Proofpoint-ORIG-GUID: Y0veFqsGiD4MtRcewwri5XAg30lW_MNy
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b127fb2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=fiNrNDunhD4wYylgnREA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfXwIhZxdDP61LR
 3Ru9egvzuF1hpc+u6tf0AnKe4dai+e4guTpGFKjsInjLmW4mxr1MRc3JuQwzlKR0FLTwY3LKIZJ
 Cywl0SOKrij0Zg45DwhHlNsK520yqak=
X-Proofpoint-GUID: Y0veFqsGiD4MtRcewwri5XAg30lW_MNy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040035

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> On the SoCs whose CSID can track the start of frame, the buffer
> timestamp is taken when the reception of the frame begins, not once it
> has been written out to memory. Show this to userspace with the
> V4L2_BUF_FLAG_TSTAMP_SRC_SOE buffer flag, the closest the API has to
> offer, it is defined as the start of the exposure, which on a rolling
> shutter sensor precedes the start of the readout by the exposure time
> of the first row.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-video.c | 2 ++
>  drivers/media/platform/qcom/camss/camss.c       | 6 ++++++
>  drivers/media/platform/qcom/camss/camss.h       | 1 +
>  3 files changed, 9 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
> index 5de6ff5ecc76a2863e536fca1c40ae6b2de6dc0c..4ce87527b9b984068f5c9a9cc3bbdca645cff1d3 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -698,6 +698,8 @@ int msm_video_register(struct camss_video *video, struct v4l2_device *v4l2_dev,
>  	q->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>  	q->io_modes = VB2_DMABUF | VB2_MMAP | VB2_READ;
>  	q->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC;
> +	if (camss_has_frame_sync(video->camss))
> +		q->timestamp_flags |= V4L2_BUF_FLAG_TSTAMP_SRC_SOE;
>  	q->buf_struct_size = sizeof(struct camss_buffer);
>  	q->dev = video->camss->dev;
>  	q->lock = &video->q_lock;
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
> index 26e3f2aa3ef2485e0486eaa89f93b804926b6e32..e60aa29051e71cd70bd3564a01655251ba2f37e6 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -4839,6 +4839,12 @@ int camss_get_pixel_clock(struct media_entity *entity, u64 *pixel_clock)
>  	return 0;
>  }
>  
> +bool camss_has_frame_sync(struct camss *camss)
> +{
> +	/* All the CSIDs of a given SoC have the same capability */
> +	return camss->res->csid_res[0].csid.frame_sync_en;
> +}

Maybe shall be moved to global resources. But that was not introduced in this series.
So maybe some cleanup latter.

> +
>  int camss_pm_domain_on(struct camss *camss, int id)
>  {
>  	int ret = 0;
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
> index 8154fab54f99b12456cb377dc4ddfcadfcf8278e..da1095c436323639bc0fda5ebac8026a09565108 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -177,6 +177,7 @@ struct media_pad *camss_find_sensor_pad(struct media_entity *entity);
>  s64 camss_get_link_freq(struct media_entity *entity, unsigned int bpp,
>  			unsigned int lanes);
>  int camss_get_pixel_clock(struct media_entity *entity, u64 *pixel_clock);
> +bool camss_has_frame_sync(struct camss *camss);
>  int camss_pm_domain_on(struct camss *camss, int id);
>  void camss_pm_domain_off(struct camss *camss, int id);
>  int camss_vfe_get(struct camss *camss, int id);

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

> 

