Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118665;
	b=nGj3Jta1pvwF5pDv72Q/ozCEXZFXx+yGsBfqpWlpixdw4rGMdgtRpcJD2xiiX8kcvURm
	 VWhT8Ih4LlNBRR6psFroz+FHe5HrLh4q6p6PuDuAgGzUQCmFuaL44+Da6q81rYEx6Y13C
	 OOczTGubaS7SSY7id40OoOd6MrU8W4pHfxXWND2eMyqmou49hXUOoElP7QxBuJ5U+tpqp
	 y12ewcZcNuY5VkNrnNyTKlyIMsJ5lLFoteDmXbRn1vC4OMIdBvqgy4TdhtaDUpFWEP++4
	 qzpAZIyaOs/gMmXD9JDsvyyQr+yhO2LjdWGYzMRVQAlIPKvJmjkZvML7TQ1B6MXmkFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118665;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rj3QrQbfy/xtMZWVZ6ngU0Wc3f9lPzk/UCNKEYOVJWs=;
	b=nmvkuFDXoBV5Xx7t+87mrBknKKeB5AtK/cDpFNENAtXwpE4BKwe/m5t+Qd+Rlow75GkC
	 B3gPboQtcGQ8Su8TRxbDUk/s9E4uRUqHGj9rvbGQEaELUILkByZjhS3OzjEheV/5DA4Qx
	 esT9gpwDYieU9JTve66E9Zp8opE+Y4bu7X33mMmugBJF3RraCbjEtSj5Vo9Se6FIn3Ceq
	 CqQXKktRhDNQzyWzJ151Cy+Rtux3fjf03EHl8VeMTWIxSlulZNwXE5iDqC3s4K1HsGwfw
	 L4Uv76KzGdvfsxm/ow2o3+9SXq4iJQrXceARd8U83GyGQmhYBUMpMtEvwjvERaFabDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jIpAK0k+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TF+ENmTn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398CD606A325
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 23:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 398CD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jIpAK0k+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TF+ENmTn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaDAp2221832
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 23:37:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rj3QrQbfy/xtMZWVZ6ngU0Wc
	3f9lPzk/UCNKEYOVJWs=; b=jIpAK0k+bK2hT5Pm/KQAv7k6OorBa6Ic3k7rSa3n
	GVrsXLDjngN/AxUrreIjkATzySMio4MebBUo7ZiYzuOTARLRhPEzh+YwHbDwXJFy
	g8iou1bzQLZQx/Pp/ZyvlswKozvqUr9WmtN1CMI0vmRNTyvEPfjhSJpObuElpxN2
	Tv97x7KXkeyKpvKlua4MAvfq204KKIul/Xq1cPh5Ba9VMEPDXWq7g3RN2eWbQLGo
	uzvGVNspYKk48G5sITBY88pgYZIYY0cz2i0RWD6xhnAT89+WYwnBIS3pWgupQTh6
	QyM0gixyTlH8R+bt8o+iDFnFq0jHJU4nNP9Tn/aw7VShEg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrhnt1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 23:37:43 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea8213ca4so8477981cf.1
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 15:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797118663; x=1797723463; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rj3QrQbfy/xtMZWVZ6ngU0Wc3f9lPzk/UCNKEYOVJWs=;
        b=TF+ENmTnfxggA/ed0q1lq05OEBbLu1VfNRjA7/1s9K0+h7dQHZjp2LAByGrJVhjUbL
         H9c4XddN2JQVvkebtMdJc5Kk4BK7wD8dokXTAN9MSd/QTx7E7qo93QjMJJxy7PTo4LBu
         JvUlissh4GbyWV7zCbN1S8Nb6sX3nvmNBFbfM6LERSPBUTnl47OhVQYq/Qco69TVo+zB
         X30tANdmRsqxbyFup63MXg/Ge/Y6fJ027StepzzF+dLkvkuAE1I9lx/HL7vfFE/TRIms
         AYPlC/yzAzoXqP6gJixMJ0OyeGSrkOIxJzZ7nO0aBwdh8ByeGsI3CL1eNU60c+NGbaG8
         kLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118663; x=1797723463;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rj3QrQbfy/xtMZWVZ6ngU0Wc3f9lPzk/UCNKEYOVJWs=;
        b=OKXVKzRSgUtHgMxzf78eQ4Z9e+9jydqIQpKqafTZjFL7yU7NoCK33K+qHI3GBF9cSe
         RVAaCArrqtQeVP0xFTdFLyjnv5rG3YycgNZKNJJL5iTQrmG0BISUzx0s1qPBMNk3N2WU
         WeBY1i2/Bpkx4WWHGK3Z5B5x2yXs/WkUFJxKS5O6mXrKZL6XUulzgQkaPffkEbWapEDW
         /UPRJDzG0G4/g4dYZ4XFnCMEjO0jiPWEql0MGMj0n1i0j9wqpAoNZe7Q1BQMRN4Tl6Qz
         ugaejJDyx0aL6b+JtbOXR7EmcJDpWzQP/FXqupINDBEW9C8Vo82PG6QlNmi6cSt51GWm
         Avrg==
X-Forwarded-Encrypted: i=1; AL+hErHqnWbXohEtEkE8fQ8TNydsPFQdb0ousFPMeUO9Gfq7Q556UTEUG4EDM4woW5AMB3p6DCpQYNZ7tB+1dQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9HNp78ct7MfyFoNy8dF/xoKnWZ/zqA30rWvBqlOeylHsrdV3WN
	7/BsC5q5Qr+7kiN8Qi/4ekNqPrMflZi4VQoofqk75zVnSOQKFoVRmsZWAIW8OoOZwaOlAOTUfWt
	2Tu1tGZf9dG+CmAe0qEkcB9Z/s9V/g+qCA9a2Gz7U29xWNhHBMA/QyfbZqHB88jE949OyJHPCsQ
	==
X-Gm-Gg: AZFdTZdqplC2lGdB2uyxE7AnI5GCbi+M+Gp79cewEiuIaOlh0b7w9sC+rWXEnn/BlPF
	PsWjuHPsCnh7OUr1d3kRNqXWTPrnWPRb2saQegGUtY8bHImFn4peC/8fTzo4URVPr3xkcHx+z9p
	jVdKR1JbqTdR7mkcOOPpDyxRIA663d/zPs1Ti5kwsgJUpBYGS7UYflst7TglfxOz+rKj5ExtrkC
	xw3oQ9/mNum9rnJEmrUAUQoecV+BGNZnCYagezaykRUSOZgvBpeqC/PPRY0z4eL8KJRah5HFhiy
	gCKGi9sxrEAYypScOcpZDvrs+trDawxoJGx4U6PGb7RFu/at6AV4D5lh3VXAMN5bghFw5JRTZmw
	01i5PYU38PgjoOEX/7mBY7TI0kgfwEkalAOf12uqZGv24F7YYosrIv9CqFUorI3TcSsB+k4WewP
	epWVmGDnv9O6IksOM3q8bGKaxRJcVR/v9VIwP3w3x+DQZr1LGvqYWm3ZilPTSc2A==
X-Received: by 2002:ac8:5d06:0:b0:55e:5bb1:284 with SMTP id d75a77b69052e-55eab59be0emr38910861cf.41.1797118663280;
        Sat, 12 Dec 2026 15:37:43 -0800 (PST)
X-Received: by 2002:ac8:5d06:0:b0:55e:5bb1:284 with SMTP id d75a77b69052e-55eab59be0emr38910571cf.41.1797118662792;
        Sat, 12 Dec 2026 15:37:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bf5a5be4sm375951fa.27.2026.12.12.15.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:37:40 -0800 (PST)
Date: Sun, 13 Dec 2026 01:37:37 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 08/13] media: iris: add VP8 decode support on Gen1
 firmware
Message-ID: <hr2gjufa35u6qgmr7p6e47attloiqrz4hvilncckgu4wyx36j4@hb2ofl23j2dt>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
 <20261204-iris-vp8-v2-8-462f9b48d246@oss.qualcomm.com>
 <921a917f-e59f-4689-84c5-01e13965c07f@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <921a917f-e59f-4689-84c5-01e13965c07f@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5NCBTYWx0ZWRfX4mFLT8ZhYSde
 S7bn1gkyxAHM+L83lcHOtaC9dcI+1uMMze2qqnxoRIeKz4y0dSYwYiE9gzMnV5K4C5Kuym7lyzK
 1UKxYs/suu9fPlB95QSfJT11bplW6d7inpeEMe8K9+1wzlv1KlGUthIlF6HmK7C03pBwTizEAbm
 5m6hmZYvVMQ0CEfPNpaDSVByW8Qfeg7gW9vsX1OImk+tHcOWQWFhxvtjVo1lO66LmJpszMz3JCX
 bkmVrLuDdDLu1dUjAFdi08mEoAdtLMRh+xF+GiC65C1Z5g/XKmtizzHJO9oRBpMoc9vWCcFvsQr
 rpJ6I+wDdJb4j2fzI9zr/6lyLg1pxIwps3Cr44ItYUvTbADslB8bYn76PQC3aUhaUzlZVxQHd1s
 eZuFq10G8lsZKL3cp+j+DKxbbwx70xUFzvvREcKlcyXwqO3MinFPr3E4fhatp09FsF9yv8uKKfT
 ibYaHCWLZRKD/4e42qw==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1ddac7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=FCEgSaLH-Fb6dMT2AqcA:9 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: BZUDRP8c2gVo2kFHvF5pawyDnPa_rvW_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5NCBTYWx0ZWRfX3HbcGktbQhq6
 HuLdQUkBxNTF37ai2g8zb/belISl6jT3Vx+oiHp/L0U/KmVkYoD7H3YPd6xSUJq0+9YwWNmd/4l
 njuQyMRzuWDPVDXemOXqSjY+LppYcgY=
X-Proofpoint-ORIG-GUID: BZUDRP8c2gVo2kFHvF5pawyDnPa_rvW_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120094

On Mon, Dec 07, 2026 at 01:27:27PM +0530, Gourav Kumar wrote:
> On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> > The Gen1 firmware supports decoding VP8, but the iris driver never
> > advertised or wired up the codec.
> > 
> > Add the VP8 HFI codec code, map V4L2_PIX_FMT_VP8 to it in the Gen1
> > session open path, and compute the VP8 internal buffer sizes (bin,
> > collocated motion vector, line and probability-table persist buffers,
> > which reuse the shared VPX helpers). Advertise the codec through the
> > Gen1 decode format list.
> > 
> > Register the VP8 profile menu control read-only and fill it in from the
> > profile the firmware reports with the sequence change.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  drivers/media/platform/qcom/iris/iris_ctrls.c      |  7 +++
> >  drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 22 ++++++-
> >  .../platform/qcom/iris/iris_hfi_gen1_command.c     |  3 +
> >  .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  6 ++
> >  .../platform/qcom/iris/iris_hfi_gen1_response.c    | 36 ++++++++++++
> >  .../platform/qcom/iris/iris_platform_common.h      |  1 +
> >  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 67 ++++++++++++++++++++++
> >  drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  3 +
> >  8 files changed, 143 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> > index a1167ce524ff..88d625589eab 100644
> > --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> > +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> > @@ -12,6 +12,41 @@
> >  #include "iris_vdec.h"
> >  #include "iris_vpu_buffer.h"
> >  
> > +static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
> > +					       u32 hfi_profile, u32 hfi_level)
> > +{
> > +	struct v4l2_ctrl *ctrl;
> > +	u32 profile_id = 0;
> > +	int profile = -1;
> > +
> > +	switch (inst->codec) {
> > +	case V4L2_PIX_FMT_VP8:
> > +		/* the firmware reports the VP8 version as the level */
> 
> Here decoder reads VP8 version from level field, but in patch 13 encoder
> sends it in the profile field (HFI_VPX_PROFILE_VERSION_x) with
> level 0.
> Which field does the firmware expect for the VP8 version? Do decode and
> encode really use different fields, or should they be the same?

Changed so that the VP8 version comes in the level field, while the
profile has HFI_VPX_PROFILE_MAIN. This matches the old vidc driver on
SM8250.


-- 
With best wishes
Dmitry
