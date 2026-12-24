Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100011;
	b=QYylqCu0ko6tLYXK2Wh3bQNZr1F+oCzF4XZ0awF3uI7szQG/npLVJlEoH9Ou59Z8UZ/b
	 1Txs1iAmr/yIZ0Z3tmm3cXyrJhJHkW54O2xt3uXt5GTE4b9Ew7eItYcSH5RImcGEy3+uJ
	 GMmConghIpZCq4HL/cITVResOxxg4WW5+8wvhwHa92Vae99cb08V9bYzcCzymT8nqo3K2
	 QsgvpFgz7UD2clCaJ1FVbGLwKX413dSpctYz/sk+PnHatrlSLqnjESUjBlwYjdgN+Ozdd
	 dJizJOqdM6wpCOOj21LYO9VcRnN7oXy+Wut7h0PlNkQ1dShohRzVEZRPa/CJTugPN5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=;
	b=dA0qGBfnekDZiVWHW5VJDX1nM0isdipnLpkWRQV8rWSSMOdsGt6lw2md4PfqShbmbswU
	 mfGWwxRIxCohxDu+UyRGIKnYBd+nnhM5oN7+p/jQFsCIxj23HqyiJdc7tqeQMplF7H0vJ
	 iwyUQtTy9mB1HN6AakbUGJKYlz9FTCamfQIEy0bcf6KUzaMuwv1fILMYLPo84ard77bQi
	 50v5KI7CGdRyZHNOI6UVp/WqSL4Cy3Ghe7LEr90JwhZpumo09e6B5yXdEDixeotMi0iza
	 41Ami2db1WlCBQ5+qwnexs6PQ95OAtFxaHdchm5mqsQpSHXpdb+9tiUBYo9HwuQnYpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYyR0KqF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VdBGOqrC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F204606A31A
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 08:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F204606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYyR0KqF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VdBGOqrC
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SNkw2769711
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 08:13:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=; b=mYyR0KqFe1aHcMA0
	NAjivRE8ZwlzW7Y6LNUeCzhVEOjdNyBIcfund1SyNAiqJC9zih+M06DadWz8C70l
	T9ROUa+t8R25Ky/DOE3zvTnu3SxP9tnvzbw1rdWQ+D4yAdLwmwjN9tuOGGaTmitA
	Hn4lWRzI6tjco+yk+ef/ap8tES0pkCjvyaOIFLm/1xgmGQilj8BKrWq3MVl1M3Kq
	4Sg8fQxR9ImQUF87BkoJJlSLDVtpbEzw2FHYgjQBJZ8baC6yCzQ76Sqs+ues6mXF
	G6Cm4eYS/6SeS90sly8R6vGxk6AZCxkCTNQCswAUhYL9niFcV32DleWpvyS0D8Ey
	qCnWFg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4buffv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 08:13:29 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e119cacab1so2201856b3a.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 00:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798100009; x=1798704809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=;
        b=VdBGOqrCUt7VfKsHpvV7NU2Sk2vqlfymQ408C3v6kTe+HZA/7bV78WUbx/YwDxpb8C
         X4RIqfaragth4yry3adoGznzHrd1hrWgXAyKYtf7PqdU2alZZOfC8NeU6I2IQGQMuCC3
         utUQIj34haRIyPFbK1KCqDKpM6yuBhqQauNz+FAe+KcBME6hBB7yaPze4LvsnOWZ/9St
         kKUmCAMAZi1F6KXsGs9xEbUy3fnZivddgryEky2tsFMkMAV+j1/fUtzjahQ9buD1TV7e
         R198Fw3dDUmCOu99S97xzlPCNJ0ndfhaJqnWxVb4UUSjYtTA6u6lK0PAqkA3USy5lnN2
         oNCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100009; x=1798704809;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=;
        b=R+3ql+a0+BzwB+TdeE8uaIy85umhJvv55vo/BEtz2ieo67+UTViKvK2535kr50qpmF
         HrdzYZ+WHewSvgUurVyWJbRYxBiIsHU7g7o901uNQ7nV/ixh7CSfN3U8Bw8QaTSoIHHC
         Cz8YOAU0TNBI2JiYm2GW9tZYtDsWlI7AOV2rRuHnzm8YI1yToBrz8CiWJ/SMSr/VfBeS
         J7u1OARS2+K6hCc3RZIqk4SP8UAJGMI4VMqhsKjij9kL9kIjKmKuniTjD3p/yFyFZJsV
         Pj7BBGgg4cwcKxCx/zJYGtL83yHRxpOW2HoATi1Duutox8IdpKgvDWIj8X9hEPYW6AIz
         zEQw==
X-Gm-Message-State: AB4q+uHxqPx84PQt2i5u14toTjRvYasi5cTEXmV8KxJiDs56FUCnKOwK
	B3eayEJFkJ0xWVTG5GPuf0dgaDLU++Q0RFHmgroQfxH3g/JzHxxQn5SV1FS4O5DKL+VMBGr86E3
	HSD9Z7eFzB1EkBAq/AbpoV6PTLjXWndTfLtTEOeOHKcLFsFvRtsH0GEIe56j/Ufq4wg==
X-Gm-Gg: AZFdTZeqiGk/ENKTNZWbkguVpQLXaxRObiodIMKgHRy6+/zcTZg7wruLopZjRbfJOuu
	xZP5awZaplXpsdltReFAosDd/w3Yw4Fm+4Oqfk6d1ivwAHpE8F7t82FKyxCA5Xr6boJd18lUhk2
	0mLZH40V0mOaxlaqcNr8G0PoCbvm+9R8eTO25B3Vbn9Y0SVBMWYr4OvXaXRoehw8/jBW/t6dAtD
	byOnPMwRzt09eGklpm9OwLgwP7OpzWmOHo01kIgmBDAoEBPFvOCxSTTjWX9c5EkjKRShyXTjncn
	1CAyPjScGZQL/08h81d7n3QzOOB05ddYYjagIKCv1T3y7vLF9gg/AxYV2aiFEjBjVR8FPnwuBKp
	oxrjm+mq/wPnei+z0M2Pzu8prINNU+IOD3RSz887Zywb6CbIALHcpzi/ij4NNYDZT4lBOsSC5L9
	ZU9CkqRPiRv93O
X-Received: by 2002:a17:902:d58b:b0:2f7:653a:5d28 with SMTP id d9443c01a7336-2f7723261fbmr73786515ad.42.1798100009014;
        Thu, 24 Dec 2026 00:13:29 -0800 (PST)
X-Received: by 2002:a17:902:d58b:b0:2f7:653a:5d28 with SMTP id d9443c01a7336-2f7723261fbmr73786235ad.42.1798100008544;
        Thu, 24 Dec 2026 00:13:28 -0800 (PST)
Received: from [192.168.0.6] ([183.82.187.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72cf31eaesm85477545ad.17.2026.12.24.00.13.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 00:13:28 -0800 (PST)
Message-ID: <8a1a0056-a433-4f69-b305-093805f396f5@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 13:43:21 +0530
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
Subject: Re: [PATCH v4 3/3] media: iris: Use firmware reported count for
 output buffers
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
 <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: p0P_8a3eRnLcDAW5fnZvj4_Jqs6P1XxI
X-Proofpoint-GUID: p0P_8a3eRnLcDAW5fnZvj4_Jqs6P1XxI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX/+mCBnnAtC1i
 w4jEngt2ZjVPUsgGP4qG+4AGcVLonwJqyHT58WL5ZlABFSqq24aj810kGjkYnHCjK3/6PErzF59
 uvfkyHf/RmIDekzpiCWwFYg85Mm/zlk=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2cd429 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Kw8OHdQ2vmpEK0yXMDyT3g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=9EQrpMpjZpN_LU763MwA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfXzsQ7fG+c7S/s
 4AMT70nJ1eR+xkGKugRE6oLriZDYPa9eipt6fH+DNPysLJk/eC5JPFCgp9JAVjtCVh4f3vcPWxx
 m3DgX8vji9YgM+8OxZxq3+wmSBB/piJSFan9/vEPIXhgrF3DzLiqc4yBVys7NKIKc5oTbQM7gNc
 jyl6/7zqst5fHWCOwxm3SagLw4h2g5dPOptZqXdTzNsHF+7fr80MMaNPSeTKRV4z6yNByOpDpf0
 OOSWiUxjcpH2wNSLTwe10Gbh6Wm9i4PLraOTvTmNDd2ngLiiwenO4i4rrLITFPYcayhP/cEz+5G
 U18k1FAaT10YcgDnT99mcz6vxo2hNEokaJX/T3Uj5L1OTJXXOavdgpAzGjQsCSgRnkSuvOMg3Ec
 Z2NvPMHqYdmu2Mr7COXhyG11c4Ryg1Eqw84R1DtZJZatlA2FDvLPMTfonxF63soLjYYJGMeKPjB
 Pzc20+iI0aaOm2KP2nQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240032

On 12/18/2026 3:27 PM, Vishnu Reddy wrote:
> Once the firmware reports its minimum output buffer count, the driver
> caps it at 4 for VP9 and AV1. The firmware reported count can be
> greater than 4 after a seek. The driver then reports a lower minimum
> output buffer count than the firmware needs, the firmware reports
> insufficient output buffers and the seek fails.
> 
> Use the firmware reported minimum count without capping it.
> 
> Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
> Cc: stable@vger.kernel.org
> Tested-by: Shigeaki Asai <asai.6265@gmail.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 ++--------
>  1 file changed, 2 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index 574df1b8e62c..9845d18978c4 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -2374,14 +2374,8 @@ static int output_min_count(struct iris_inst *inst)
>  	int output_min_count = 4;
>  
>  	/* fw_min_count > 0 indicates reconfig event has already arrived */
> -	if (inst->fw_min_count) {
> -		if (iris_split_mode_enabled(inst) &&
> -		    (inst->codec == V4L2_PIX_FMT_VP9 ||
> -		     inst->codec == V4L2_PIX_FMT_AV1))
> -			return min_t(u32, 4, inst->fw_min_count);
> -		else
> -			return inst->fw_min_count;
> -	}
> +	if (inst->fw_min_count)
> +		return inst->fw_min_count;
>  
>  	if (inst->codec == V4L2_PIX_FMT_VP9)
>  		output_min_count = 9;
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
