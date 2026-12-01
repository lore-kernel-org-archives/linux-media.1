Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126033;
	b=3/mYwsPcl4nx3zGfgIqJnk/TgvaSlL4FLBQoEJeEw+q0HdOVd2I5iZwkcYshnCycI6i9
	 17iNmY1khjmFHVV65ShzI3F4lewLiJCxb1dc6tbZUqDywO/a9zSc7fkBxzzvnVfV9eMit
	 dc6vjSryQmn+IA04HfEnT1qxAEsllxf90cWEUnqErYeCugGz/h6ShLGdlwtuPyC/2ReKN
	 Te7zx/KLYneDaEgW6XlUYfEJs26oXPEbMVJA30tZE2kVcuaqWGP2QECHoCjS0PlEH+0dw
	 acJCSiSjLrWtwc0PpxIOqZIHT3xTpwe2Z8waITgQuWuNJ0p5CUGq/i76iUH/6rQQdVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126033;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WAzz6a+ZGKg5nWopguyebIeZ2EFBCHjeSuS+X7cBFGg=;
	b=b5ZwqfdcSvx0U3Fd5k0zIbYDlUhlnx/PERhT9Z20CDWT8iI50WFvCGElZ5HZ9mWOCeFr
	 FW1G4r9Y45fp1ZItyi15dHqEvhTeFziocd3jFPhBxK/biezXsJssGYePsd2UW31WQ7tSB
	 IMWseT2bKAgiZAva6V2rr1ynPOqj5qP+Q0FZO34qsZRvCLhRQgHrRItjTjUY0eH2KAj0v
	 jAdJSJ/n+NHD0ZhYz+RR5rpsTJasMDLQ/L4EjV+eVbHVh+RYBBDjJIDensI7hfbocKh2p
	 7puYe0sZpJ07Sb9MO2NTtqz4kwUzLN/tEAZXdzVZA1JrHx1qlccdN9LUOIHFlSuwA0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkbrpqQl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EEes99OP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C231E606A31A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 11:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C231E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkbrpqQl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EEes99OP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQb2Q1379159
	for <linux-media@vger.kernel.org>; Tue, 1 Dec 2026 11:53:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WAzz6a+ZGKg5nWopguyebIeZ2EFBCHjeSuS+X7cBFGg=; b=TkbrpqQlILR/F369
	0J4STP82WxZfuIivBeKzIt6FdEv3as6bjumf2zUCDVO0m2XoXwIiZ1ca5azpVxgQ
	K7Xz3PUbCgh3fOTR7G89a3z/IHrUL7wHkdYf9nIRtWPJYV21GBTuQB9eV+M+eirL
	+QxV1E4AkWcGZZxGJ+5TZz+pw57/RsmbEFIML2oDHY0Ck4lNiP7pnhQ/hVPcUtz1
	RrPa8LbO0XQlMnOcIH3FS3qarY0gLy9n52bA12R4C9cTop8AJhPCxpnyp3oK4MRe
	y+NR0aptUgJ1Syb2vL7/eFABaoRIhNqGDMbpq34id5CFlPVw4MlTOzqs3Wi8s2Bp
	jQqdNA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbk4hd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 11:53:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844cb60so1890752685a.0
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 03:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796126031; x=1796730831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WAzz6a+ZGKg5nWopguyebIeZ2EFBCHjeSuS+X7cBFGg=;
        b=EEes99OPUWrMaullIPkwPmGfb5QdPS9+iJ3k2G/QuoSEnPmy9KG3BNeG+QV6AcJxVB
         PD5c9zIex4OGU66G37D2eJZg0nGYIvOR9RIiUW9tTTyNWRAY0rysFtLXgVj0gSnBeXAS
         zsldPTIkI3Cv/08n1z9Xdrhq1wHxiT6pUztRwmHoMOzRSSSFPU4LupkZ1AW/rM7PU2WF
         wUrFrkV18BFR5BTaDRtB7bCUUkln5KLLZpKGLA1KkCqPrRjw0pp8qsIeJp/y99KaCQYf
         rkR51ysQ6kae19O70xFwDSGWG3Osn0Ah5kffN6g23QzCkb1NyRfHJEy7wvL35nRtuEr5
         t2oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126031; x=1796730831;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WAzz6a+ZGKg5nWopguyebIeZ2EFBCHjeSuS+X7cBFGg=;
        b=Aqve4pYQfdP5gpI2daSPoDJjcpkTW7I/SpIrp36W9pcBr4cWdSMA0jE1ylzmJKSYu/
         1YD4sdc+kaLlLHxj/lwcr0i2UYe+fHKTKJb7Ps8EolQ2g+O4buK9/RETLfs2meTT8CxO
         +1DViK83K2nqlQlIwi6pICeYkUBen00BzYwWG5BAASzvn4d7GrK1JMxh4Udf1yZTFnPR
         nFwbGSihXHqxelWzzp0vXa8lHdLH8mdoZUGzQJP14NvDma3WMocVVfsolJX9csHrhnqx
         /0SwBR09Ow3dNEU6JsqI+40w3exy/QShpicV85olaKVdbjMDWD4hcoSB7ofNLKwBWtf/
         AqqQ==
X-Gm-Message-State: APuU4Z84mIhgrMvmX21PnXVDTyOgZXbwZAxhPcQx5mI9ay9PRTPdAgZ5
	+SztbhzcV4VevPmadZxScQObX1AXflGMH3/qqpk2wfTqLI+d3vBnkyHNjMbtfT0ErNAMBta4Hai
	EQBSuv10XezGP8vQVUsHoiUCQTRAXOhj3WaMm8l51G5TI6UcirLSKXUcNYFwaXrsCxw==
X-Gm-Gg: AZFdTZfq4m+bcMs5WVTEicwkEPWLVEVNgut3tidyW3RiVBoKgk77wG0sN3dgB1T0Gnp
	wT4HGCSzFdzi2zMUgtCwrXN92xbXp7n6ztt/w7WXvfeZMY+DoRjo1Fqe3tOHE3Nd5IipFu1p2Pj
	ZwZOyDZyU4mxmXXc7dqmkTDzJ3aD0J1bHhInaa9kTAsIKhiFt7rxPQgnRL2fFfpcIS0KzmAlAlI
	511J9+qM7zUG4VqR8HIu5Y4Ff27x+PxFpB0PQ0X5oBaIBBTHUk98D4z+wX4txWmco/ur7s7If4w
	a/fGaL2jsNcBWCZAT5POIgQxSmWC3xd+gVZszYBIV/4T1zyvKgoJSYcSBCfbsaQBlzeyeleyyVx
	03M8Ezy1LvkbubVyh0jinm60uuOO8pVF9F57BbIeGTMkhMofRazsScZLRHJiBQeektPenhO4z9A
	RhQv1ORBv4vxMP
X-Received: by 2002:a05:620a:268d:b0:945:fd9c:b26f with SMTP id af79cd13be357-949b3403c63mr6227500285a.2.1796126030840;
        Tue, 01 Dec 2026 03:53:50 -0800 (PST)
X-Received: by 2002:a05:620a:268d:b0:945:fd9c:b26f with SMTP id af79cd13be357-949b3403c63mr6227497485a.2.1796126030394;
        Tue, 01 Dec 2026 03:53:50 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1002390085e9.2.2026.12.01.03.53.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:53:49 -0800 (PST)
Message-ID: <a1b8fc8f-db33-4bce-8119-2bc2bd652906@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:53:48 +0200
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
Subject: Re: [PATCH v3 7/8] media: qcom: camss: Timestamp buffers at start of
 frame
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com>
 <20261127-camss-hw-ts-v3-7-e4b6ad98ce9c@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261127-camss-hw-ts-v3-7-e4b6ad98ce9c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0eb54f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=NnsE85wMPa-IRInw_3sA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NyBTYWx0ZWRfX8sxVkgVfap5M
 qOF/0Ukg3rgbeNh8mj3PFTTD/uiyAZUhH5nivWyWwVwqGvddcfdO759hK1HoWm8sB72kNX74dny
 aP2otMer78w/aonCQOYLznaKkx2e9mE=
X-Proofpoint-GUID: 3HHdVmf2PaJfuLlA_ITCkLy48aqvkzVi
X-Proofpoint-ORIG-GUID: 3HHdVmf2PaJfuLlA_ITCkLy48aqvkzVi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NyBTYWx0ZWRfX9DXlhG+9L/Ns
 8qjvJLjR8hMnga/L/3FUlV/AtW5iZOgFvDszBFshGZkN+KnsWfkSbYSdsaKjLFG55RxzmRruQAv
 CNg5retHHfnBKY/qC1Fu24jnDlJbkkBmmtpGxB5bhqBIdvmBg/JRxXR75HmXy4JWFSPcNI/NLpC
 8VEgkl7eo77I14zMNDdXaDAjBq/BjrAhxioZEvaDi3evCTTNn+DM39kxNMynYKEfzM0a9zqIU9X
 D4Eg68iCBBuXuGttWkJWFWe1hMxe6femXBb9xKFwrJdhZ4ZmoU3w+Y5XaKxg3dn1GgTxz25kDcw
 o5Q46vnZqnXHLUIYPuLrJavhmhfPNKyU63Uhzqg+gCJivjisM1C+wtyNP7tww6XDN2oxCWbKJdg
 0hJ5saCj8eNsW9xfpQUtocSTPKj6NlCaCsYRipIVak7N1u9zSm+XcNoHyqvI4N1JNwseYJydlEK
 g+FDoMnICSDt4f42MeA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010047

Hi Loic,

On 11/27/2026 6:11 PM, Loic Poulain wrote:
> Buffers are stamped from the write master done interrupt, once the frame
> has been written out to memory, while V4L2 defines vb2_buf.timestamp as
> the time the first data byte was captured. Use the SOF time the CSID
> already computes instead, handed to the VFE the same way as the SOF
> sequence number. Hardware without SOF tracking keeps using the buf done
> time.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-vfe-17x.c | 7 +++++--
>  drivers/media/platform/qcom/camss/camss-vfe.c     | 8 ++++++--
>  drivers/media/platform/qcom/camss/camss-vfe.h     | 1 +
>  3 files changed, 12 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> index 4972d3ab65078387735ef2e853bf1c9c3d82baee..6b8df1f6e2a731ccd0e739edaa82221c18203f74 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> @@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>  	struct vfe_output *output;
>  	unsigned long flags;
>  	u32 index;
> -	u64 ts = ktime_get_ns();
>  
>  	spin_lock_irqsave(&vfe->output_lock, flags);
>  
> @@ -490,7 +489,11 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>  		goto out_unlock;
>  	}
>  
> -	ready_buf->vb.vb2_buf.timestamp = ts;
> +	if (line->sof_ts)
> +		ready_buf->vb.vb2_buf.timestamp = atomic64_read(line->sof_ts);
> +	else
> +		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();

I am not sure that this correct thing to do. WM done can be received
after the next SOF in pixel path. I think that i have commented this for the sof_seq as well.
The proper way is during SOF or RUP or EPOC to check what is the current active
buffer (which is filled) and fill the sequence and timestamp there.

~Gjorgji


> +
>  	if (line->sof_seq)
>  		ready_buf->vb.sequence = atomic_read(line->sof_seq);
>  	else
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
> index f9bd2367671f6e50c6948a6405f78b8c2b03e5f7..ab4edb14ed7486724f12fbd024e0600d70f8355d 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> @@ -456,7 +456,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>  	struct vfe_output *output;
>  	unsigned long flags;
>  	u32 index;
> -	u64 ts = ktime_get_ns();
>  
>  	spin_lock_irqsave(&vfe->output_lock, flags);
>  
> @@ -474,7 +473,11 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>  		goto out_unlock;
>  	}
>  
> -	ready_buf->vb.vb2_buf.timestamp = ts;
> +	if (line->sof_ts)
> +		ready_buf->vb.vb2_buf.timestamp = atomic64_read(line->sof_ts);
> +	else
> +		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
> +
>  	if (line->sof_seq)
>  		ready_buf->vb.sequence = atomic_read(line->sof_seq);
>  	else
> @@ -532,6 +535,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
>  
>  	csid_pad = media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD_SINK]);
>  	line->sof_seq = csid_get_sof_seq(csid_pad);
> +	line->sof_ts = csid_get_sof_ts(csid_pad);
>  
>  	spin_lock_irqsave(&vfe->output_lock, flags);
>  
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
> index c37526caf9a6fc052c3f4ab4215e635167f6da95..8eda4592257169d04027a9a3c45233ac937eecae 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.h
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
> @@ -95,6 +95,7 @@ struct vfe_line {
>  	const struct camss_format_info *formats;
>  	unsigned int nformats;
>  	atomic_t *sof_seq;
> +	atomic64_t *sof_ts;
>  };
>  
>  struct vfe_device;
> 

