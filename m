Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260480;
	b=jEpKhCrOmPD66PsyzIoO3jZ57QU5tBdPLPJixU+cWg4iuaxt68Tkri+48vr1J+wE951O
	 K6Z4ztAM/M3I7yiM8N5H25YHEogS/fQc5SQ4LrOTnjLnEgxHnMAZEKKYE057331q5jlY1
	 FlpfNjMPzuR5dhAQ6HOIWOj6dZVjFfoB/k/NQ0SnLEKGTvDu/t0h6vxmv4gkLgHGB+7UQ
	 TFwenw41FBwW5HYNNHTwrIWsO2NXPDV29NEpHZeangF733g7XsRhYcz3nfG2K410FxOyA
	 V+XqoKtdYz6oeeraQMoSh/99zAJpriEQIlHwsmn6URr2QeZKpzDtbYrI6uG0c5bHX5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tn88mn8Qdf/hTtsp0ADszd+SfRqsdOJ+42UeyXVD7rE=;
	b=e66F6YZxp1NhiOVYc2TkGtS+e4y/FJWa3K7dcdm7y43SlLzLhyioEKdmQvSyLzklNT/I
	 Fj4qzhdMutEvsLz+BVUfZXymsUZD5bbY/VuSfPQm5LzFZp/ZASTQpY2lAHOAIpNb7iqbs
	 d0oQbXygPt5qV3AQs4ajjlewrfouyiFbJIJX+bV6WepjQsYNbIbcEEE36T6tf0+HN5+Qm
	 i5jQVZU5vs0p5D4viAY/1GDPDfgakxr2t/6WZorzNWI9sypPIuGCDqMme0OWRuGEV1AER
	 W5F5NPvdP40+X8ejNJJyeO3dWrFhP234vhNwdrk+r2/8ySUjfYfpt7pXrlwJnowFEmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nXzYPRlS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ektPXAk6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70885606A327
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 15:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70885606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nXzYPRlS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ektPXAk6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkGwY063443
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 15:01:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tn88mn8Qdf/hTtsp0ADszd+SfRqsdOJ+42UeyXVD7rE=; b=nXzYPRlShM9xlQtn
	VsduwKm90ieGAsigCBItVf31ds9VsSr9M0/RiKn9A9SxvTdKlTNhC4JVOtHLGlgA
	EMrLJLWcyFM0I9Y4sEX+MIA3uTjWa6jZ/ImNd4cp2wElc5xsUIOOTHEbiB29klCO
	byhp45jsae1bb9ippAv+fqj6OEfQ3vVSMsGXS9NcoTb0LGDZaEC2JbbYhVtudBPt
	E/09qX9BkYPdbcVymIwAA8QxPRayipcch4CqyLOOlO35oCpEIEiHwrV8zH4TIfcd
	nYTDFipPU2dW/laygcOQsikUIbpHZLqRkyxpxaAx4dqhTvAFt76w0LmmgVP44abv
	h7XG+w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegch0a3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 15:01:19 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so8260754eec.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 07:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260478; x=1797865278; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tn88mn8Qdf/hTtsp0ADszd+SfRqsdOJ+42UeyXVD7rE=;
        b=ektPXAk6aWn8LsZikMKnE9l2BwDQbbaehx7lHO7qFh/aGdcGled91Jv6EfU1HXcpAb
         NpoLreXaIP3uaMWFgCFyET0khu3T77lt1I8XQ82HoDfnYpAq4RU+4sP57pajlVW3BvFt
         NrIixqHNROaCLFc6cMo0tsw8DNngMfiWynvpHQfbKnftqBk4G86oH5NBO3rtLPawOnb6
         eePAv5uLuu/jIYQHGd/tvEko6It9SKG8gX9HWcShWjNWsILeLu4hbxxTBuh4sq7dvX4v
         33eU1OWOoZpHkpM47g8BZ9LVJZRx7uD4/JTLkXwkmKdpoZ6DlBcNi5NFGqMQa8YLc0tI
         DmnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260478; x=1797865278;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tn88mn8Qdf/hTtsp0ADszd+SfRqsdOJ+42UeyXVD7rE=;
        b=sAwzE/Y6Il3i7mmomKtVP5FJ5XblvEo1FIplpr/GXrd10dO7XXqx8eC9Tj4MlTdqAd
         QLgyAuB05h2mQUVbvHz16lEyDQNk2jyR3ckY088QErsJW/ac5sJ0BaKwU11UCsYbIewl
         10d6ViuvaKnChMUrCMKfIdpEkXjgJ//i9XjLXREhlxOWSf1ROAmQKmKCnt5VmSTqZzty
         AMtftLv8V5x4YKp+FF0PJ2Awtk2iGa5/G1SfRVINXXev3q9viqiNQ/bqoARcz881qVFH
         J/HJ4CvsDTG2fBLYZ5bo16l/trRNh0l6eIoe85ThFi0t3kyoh4GwphihvPK5NJMT8mFJ
         /cpw==
X-Gm-Message-State: AB4q+uHZBBpyHfsfEm3yoKd/+IpEa/Z1gNrt9RYW0QQWRBz/9weyQkLr
	OLsFKGifnGEi9Bm1yACNC+0ft15qzMllyDt/FjRn5rmuc2b8TIBgcZe6O3qduDti5hgF3ubPYei
	J1cMRLaOEf8TJUmiktS62rNC64kSF5QGMAuRyRUs+k7zYybvzSYGal7ptWYo8hhuziw==
X-Gm-Gg: AZFdTZdKB1B+k4E4Ts+dYceKPdyFzSFeoRDZzewMXlYUYiUMf5C23yZ0BsEyCrcgxOj
	7zJ1qYzODMpmKoZ43jKfZ13QT9RHIEuwNxxR7+nWJlWNxOTFuNanXBALz4L0zxq9SI0VOMU2INZ
	F1nRztQC0OC2QL2IMJaFpqhjWXwBWU11AjVfkY+MIt4e71dALF/vcFfr6ZSPtfpCzYyc7Yrz+FY
	EhqKT8cie8yCZkQ+lgmcfP9K2BC5LZGM00qH1yrCG4Ei7CMtctryZfD7fmeRvP3EFN32ERFLyTC
	EKgeaBISiBfXsjuVgnw1RrF/PVjLqu1orRzg1wJs/+ebaDGP+o2//uVW1iNMXaQcrTdNmbFqz0j
	YK7ADSPKI54j1RqYbsHHjZ3OVxvK2jB/DMAFPWyzoMT11wzidji9Ml/slRuyHvtPQsuGiZfwrVv
	/T
X-Received: by 2002:a05:7301:9c95:b0:387:702a:f166 with SMTP id 5a478bee46e88-389fc949f5amr7007981eec.18.1797260478086;
        Mon, 14 Dec 2026 07:01:18 -0800 (PST)
X-Received: by 2002:a05:7301:9c95:b0:387:702a:f166 with SMTP id 5a478bee46e88-389fc949f5amr7007949eec.18.1797260477378;
        Mon, 14 Dec 2026 07:01:17 -0800 (PST)
Received: from [192.168.1.57] ([76.86.21.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm44549133eec.14.2026.12.14.07.01.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:01:16 -0800 (PST)
Message-ID: <068091e6-1b7e-4ff7-bcb8-c032ee7a5af3@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 07:01:15 -0800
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
Subject: Re: [PATCH v2] media: qcom: camss: Revert to using sg buffers when
 IOMMU is available
To: bod@kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>
References: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: pyCI-efp6RPTyM4V7zI1qKFV8-03W6YG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8qOS/DeiOj9u
 lpOHZjE8BuB0ThXGXbz6aG1WEe2M1iXVGAMt0yImtDXXSBjcSwZpdeAzopJyhBJ6VoBth6mBa9I
 C8giKjrV6ojaa+Ywk1vDS3QOTO7Il1jCGGHDY9h4xa/64cux3qyX83zOGQ/6xdczmRmxWMBeUek
 BdqU961f1gps/IMLaxBuCBlC6RnsuBxi4p0LnAcXmXbriUi4Nq8mWmmD0OgVZKb7GF+QhsHGUvU
 BXbKlTgAPneFXtmc4+eT6i2qgPB9/9E6rlW5TMVgjBTuDfqSWj9mKbfq9gQrEjmGQ/u9n9D7fPU
 p+CYINDC0UGE3kOB3MyTIxyBYzXnmhsok00J9e9iShIaKQ6vbkRXJdoO0qttoWOCII/Z+maMBEE
 adQTMLXEn+iA8xWH+WiwEzKaUz3kOCOAWXE+wJmRVn+kEnwH+baGZW8bvqXsWhmVXtHNUlzuta2
 5pE98EmBFHaV060g92Q==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b2004bf cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=0jxUCcn++d1AQalQnBt6jA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=9_Z7VbSNvvTa5jUiwkAA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: pyCI-efp6RPTyM4V7zI1qKFV8-03W6YG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX3I/XC5psecQ/
 zWB+uTzfD+0kCQfeQmrkvC5viUd4lHooPDyko1fm0/9Q7ZSDo1zWy1EIBgKo4cCCeqNHeO/IhhP
 TBVbm3/rhTCR+Iorh/knGDGKPOd6tRE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

Hi Bryan,

On 12/13/2026 9:11 AM, bod@kernel.org wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> A previous commit moved all of CAMSS buffers to use contiguous buffers.
> This was done because on systems without IOMMU we need to guarantee that
> addresses supplied to the upstream writing bus-master are physically
> contiguous.
> 
> The problem is contiguous buffers derived from vb2_dma_contig will also be
> uncached. This causes a massive performance collapse on some older
> platforms which wasn't immediately apparent on newer systems.
> 
> Revert to the previous method where IOMMU is available. We want to retain
> the fix for non-IOMMU systems as the over-run is definitely a bug, but for
> systems with an IOMMU which is literally every system since aarch64 we want
> to keep the existing cached buffers since the IOMMU handles physically
> discontiguous buffers.
> 
> Fixes: b54a4c8ebf61 ("media: qcom: camss: Use contiguous DMA buffers")
> Reported-by: David Heidelberg <david@ixit.cz>
> Closes: https://lore.kernel.org/r/03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Bryan O'Donoghue <bod@kernel.org>
> ---
> Changes in v2:
> - Adds note in revert about relying on IOVA contig.
> - Drops Cc: stable as the relevant patch is only in -next CI complains
> - Next kernel cycle will add a check for sgt IOVA contig but this
>    is not for this cycle.
> - Further work down the line for cache_hints may allow for userspace to
>    request IOVA contiguous cached buffers with the kernel automatically
>    handling cache flushing but that is not for this nearterm fix.
> - Link to v1: https://patch.msgid.link/20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org
> 
> To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> To: Loic Poulain <loic.poulain@oss.qualcomm.com>
> To: Mauro Carvalho Chehab <mchehab@kernel.org>
> To: Allan Siriani <allan@fatecpompeia.edu.br>
> Cc: linux-media@vger.kernel.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> ---
>   drivers/media/platform/qcom/camss/Kconfig       |  1 +
>   drivers/media/platform/qcom/camss/camss-video.c | 21 ++++++++++++++++++---
>   drivers/media/platform/qcom/camss/camss.c       |  1 +
>   drivers/media/platform/qcom/camss/camss.h       |  1 +
>   4 files changed, 21 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/platform/qcom/camss/Kconfig
> index 0ba39ec7fac76..1a879c65ca70a 100644
> --- a/drivers/media/platform/qcom/camss/Kconfig
> +++ b/drivers/media/platform/qcom/camss/Kconfig
> @@ -6,6 +6,7 @@ config VIDEO_QCOM_CAMSS
>   	select MEDIA_CONTROLLER
>   	select VIDEO_V4L2_SUBDEV_API
>   	select VIDEOBUF2_DMA_CONTIG
> +	select VIDEOBUF2_DMA_SG
>   	select V4L2_FWNODE
>   	select GENERIC_PHY_MIPI_DPHY
>   	imply PHY_QCOM_MIPI_CSI2
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
> index 678d1cae8daec..a5bf4b21af3c4 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -14,6 +14,7 @@
>   #include <media/v4l2-ioctl.h>
>   #include <media/v4l2-mc.h>
>   #include <media/videobuf2-dma-contig.h>
> +#include <media/videobuf2-dma-sg.h>
>   
>   #include "camss-video.h"
>   #include "camss.h"
> @@ -154,10 +155,21 @@ static int video_buf_init(struct vb2_buffer *vb)
>   						   vb);
>   	const struct v4l2_pix_format_mplane *format =
>   						&video->active_fmt.fmt.pix_mp;
> +	struct sg_table *sgt;
>   	unsigned int i;
>   
> -	for (i = 0; i < format->num_planes; i++)
> -		buffer->addr[i] = vb2_dma_contig_plane_dma_addr(vb, i);
> +	for (i = 0; i < format->num_planes; i++) {
> +		if (video->camss->has_iommu) {
> +			/* Relies on mapping being IOVA contig */
> +			sgt = vb2_dma_sg_plane_desc(vb, i);
> +			if (!sgt)
> +				return -EFAULT;
> +
> +			buffer->addr[i] = sg_dma_address(sgt->sgl);
> +		} else {
> +			buffer->addr[i] = vb2_dma_contig_plane_dma_addr(vb, i);
> +		}
> +	}
>   
>   	if (format->pixelformat == V4L2_PIX_FMT_NV12 ||
>   			format->pixelformat == V4L2_PIX_FMT_NV21 ||
> @@ -712,7 +724,10 @@ int msm_video_register(struct camss_video *video, struct v4l2_device *v4l2_dev,
>   
>   	q = &video->vb2_q;
>   	q->drv_priv = video;
> -	q->mem_ops = &vb2_dma_contig_memops;
> +	if (video->camss->has_iommu)
> +		q->mem_ops = &vb2_dma_sg_memops;
> +	else
> +		q->mem_ops = &vb2_dma_contig_memops;
>   	q->ops = &msm_video_vb2_q_ops;
>   	q->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>   	q->io_modes = VB2_DMABUF | VB2_MMAP | VB2_READ;
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
> index ddf85e1b8ceac..3c47136da246e 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6026,6 +6026,7 @@ static int camss_probe(struct platform_device *pdev)
>   
>   	atomic_set(&camss->ref_count, 0);
>   	camss->dev = dev;
> +	camss->has_iommu = of_property_present(dev->of_node, "iommus");
Should we rely on iommu_get_domain_for_dev() -> IOMMU_DOMAIN_DMA 
instead, in case the system disabled IOMMU using kernel configs like 
iommu.passthrough=1 although the camss Device has iommus.
>   	platform_set_drvdata(pdev, camss);
>   
>   	camss->csiphy = devm_kcalloc(dev, camss->res->csiphy_num,
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
> index 734023839abe9..bf823b2bbd8a8 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -145,6 +145,7 @@ struct camss {
>   	const struct camss_resources *res;
>   	bool legacy_phy;
>   	struct pm_qos_request cpu_latency;
> +	bool has_iommu;
>   };
>   
>   struct camss_camera_interface {
> 
> ---
> base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
> change-id: 20261213-contig-buf-fix-cced00135b79
> 
> Best regards,
> --
> Bryan O'Donoghue <bod@kernel.org>
Thanks,
Vijay.

