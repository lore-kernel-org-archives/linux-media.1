Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593549;
	b=O3hxObXtR8JwfvuNlgnuhNkWGyn2nhSkLrcYjUuxYmnKhObi+V87i156SYxnYxF/rQ7I
	 KaWnaCOy+R9dS5f0XjEaBUHX06O7+vaSNsA+eefYfZBLQIQOeUIvQkK6+Gs4cTY229/uV
	 vw1moPMHzarNSO7N9BL8vAR2o1r48+5bKFa4k6zjz1Hzw9TwFqzGTHplajc8PwX51rS2V
	 TmeKuL4oePP0Ky2eX8s7b8+6tSVt5hvYV5qYm2Tp9BxJheDMrs9cefOVOvLiubmXyBqOR
	 46ON1uohAysRayHCwyMd49Ot3z5gQftcKXrjIjGSuf7e/jh0wFwfD/cm/jm6VVE3ixg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593549;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rZwllBvab/FOZx3EpPOwzEz2Nl0DaywErPmWJDpt9FA=;
	b=iY5vvZHP6oMzEVzkJZ29ztF3NapyLj1Wt+48vtMKNws/whvJZK9bPu7R2dwynNqnPOGJ
	 8tQnx1C9KzjyqVDMy6GNElEGPPzgEGsjC9FU9PMIRd6RSLyFWizMeNpA3GEkWTZJTqm5u
	 vCanWG35plJaIlsy21Kc4EKxpMamFBconwCJuklo+2ugrjd9KdcEBvz+VKW6CHoydkBcn
	 P/ZL0VV4MreBQoEa7IcSTj4WoyZlZMS8lv5dggntcSHo+t+StTzgReNYDYYNWHMvDTfsi
	 +MvUlm6++PjUQji2q39eWos1ROaYo9qTLP9Kw+Sfv5cnAouQ35oze6mO71JT9qnaNBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnocxHDx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKtYcTxK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F73D606A32E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F73D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnocxHDx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKtYcTxK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PtFR3125111
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:32:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rZwllBvab/FOZx3EpPOwzEz2Nl0DaywErPmWJDpt9FA=; b=RnocxHDxfJtXdEPZ
	eS0eORAQv4YOjclv4pyqB3ayqtkjbYUuDNR/eQyNdzRsbjSjLzkrLoOXGCIWMNQd
	5yKtmZrYJu6YVrrl3nLwPbxEORkvy5BMFQOVjJNbFTImrnaz4rkIFkWTIGYKv98o
	WDe7odlQUV7Ax6HR+itNJDXgHPsRIGoCrjPguROe5RRezh+SM7Zpb2I7xe5tzCRO
	tws8qoZL5m2GoT4fQfbR5AiCQj+HijoiR2d/7hQf7z732jUfwm7DVhGaEl4jthrB
	bQlpVWtmSVM7q0GaxDv70zVEoT2wtLqM7lwGI4cncCU5dJNFNTnytx0oCGoBa4jo
	ZpmSAA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea961b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:32:28 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e8dbc494bso45304785a.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593547; x=1798198347; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZwllBvab/FOZx3EpPOwzEz2Nl0DaywErPmWJDpt9FA=;
        b=bKtYcTxKq4KSJjDskQI2My/ih14SB+607n6atPBJUdBkH9lxSYY01GBFsywa33c76u
         v9GeGBoO5bd/2nUKPoACDXyQ0iwmmqb2AKtN1sOsHHK/h2wtDxUZ/ofzXRCWqS7mzytV
         P/0BG/UVDeeu4G0G1adh5h06e+3009GJJMBlYwjEEZs5Ky8dcepR5sZTnRuRBlqE9LBZ
         m6EKJKoFaY7C+47hcuwbn0c5gwQJ41dVmXZOKmzKunD32svIkHrK2eawhjHXjwY2/7f5
         WKWWey/c+N4jWrD5LgLElq1WAmqWz1SqGrmMqRIaTOvSmO9AFUT7Wjvabv3nZhUAYJdS
         C1PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593547; x=1798198347;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZwllBvab/FOZx3EpPOwzEz2Nl0DaywErPmWJDpt9FA=;
        b=01pH85of8s5psHusUtZlCi7wSvG+AgzKoKn44zKpODnArRd3eb4x0A1xJxik+xqgX2
         GcrW9Zhc1PUjqH3FNyM57hgU+9s0ElJgATYX+c1RPfnvZydoDHaqzFw57h9lptxV1F9l
         S4XVHxxY6ab1I+etvujMdM4X8VeM4qODFEtTh+7yXvXlvZBylBqzOPMiutg1aweefUa/
         Er9hLNn7F/k0c1QgtFA5fnxcSgw451xBqN6qlz1009lOW2OYg1qtn/oNZvWd7j3d+zvz
         EX8Eo/FpEh+IkhfERphho+spSUSivRXKhRiJNp//CCARy2U3XqVeRP9wSd1n/kb5cbvY
         3B2A==
X-Gm-Message-State: AB4q+uHzQiLI0i2zNxhxTcirapL77V/45ubC7LsjMtaMwMkdQbHwTUr+
	4xTr2dtbuYBNro99ZSEDpg4rAXIce+6DfQO8+Tb+m/03NogQS2vx4FQjXnsTiDv1H0rWfNU0k3A
	yK5qsgQxSXYlT6hcTH1vlvgnEA5bOXszv7Sfn1lg1lfvOAy32hnpWqFeX9w9qwwpJfA==
X-Gm-Gg: AZFdTZeS/JD7dE5dNQhup30tZkaknLYZ/AI1eM2eV6SnvqOCS8fDFaygc9E9vcp6PuB
	1+4Oc19IuO9984hh6HS45URAQFzzkMLS7H2GTL2iImvJ/OY9dmWaViJPBdvMrjJHW5Slw/Hp1oJ
	YfIXxBP1jyUW8NClQIit2ecooSRcUvb8JhadbpZf1aKS9fjoC5rQ9qu0mEu+1n6GZuDA16Ngr7w
	K7ssUWdXQ2kyRHM9HPVr2Wfx1BAkGdssQmcFBELPiO7jKsowwaKfCvYv5AGyDdlIebxJLPxjQDf
	8IF6b7PHyKN0pGJcmGv1/jKG6E2VlXdbM03VZeZi1/wKr1Y0UqbHjs5MSBBcRNeefhhM8lf9qJP
	foktbEOu9a83NG6R+JVmhqiwP8SWa0guZTNr0/Io+blx6pBzgl9tyx9yueh/XlRnrzEcFGgswAm
	y2hE1c7g==
X-Received: by 2002:a05:620a:14b7:b0:950:bde6:a399 with SMTP id af79cd13be357-950bde6a64cmr140578285a.2.1797593547102;
        Fri, 18 Dec 2026 03:32:27 -0800 (PST)
X-Received: by 2002:a05:620a:14b7:b0:950:bde6:a399 with SMTP id af79cd13be357-950bde6a64cmr140574485a.2.1797593546657;
        Fri, 18 Dec 2026 03:32:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567bbf9dbbsm222180766b.3.2026.12.18.03.32.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:32:25 -0800 (PST)
Message-ID: <6d902d8b-5213-4710-9f78-8a600116cd20@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:32:23 +0100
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
Subject: Re: [PATCH 01/11] media: iris: let the VPU ops override firmware boot
 and interrupt handling
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
 <20261218-iris-sc7180-v1-1-2600d5dd35b2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-1-2600d5dd35b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX6wflF+BDyUb2
 PfJ87+d43uGOdm4a0H4SQscFp+pbAr3bGMQfQ3CMh/Xhrxy8MQcRyNEtuuJi11nVq2jkV0j+11i
 eta/cp9LbO7ddoO9Uh+hmEq/tTmThD4UaMyLDUzvEmlqXILdyI2A37Q6pUiTR8MPc1wesEXRnwb
 k7TsP9i+zsQcEjRdTBZ8PuICsTrG55l3zC71Rdqi2ExgmBwawcRWiSldGtd4FIzCxvoQx7NGtjP
 9SJpAauZigsT/7BAbNFVMWlS03594i3Sf4WEh4y3oeHNmEQC595uCMO3tBUoOP2hbISS4MNiyWd
 V9NZ//nYT5wwE6kTaWcAOlPLZzoGkohJvLgXUBLZ+6GgNXtAshtefyp3pOPRNc8LdyMMJ/owCfT
 1D+4LIgneVeBSlyNfHprUFPw7aZ6HuR+EnMxSNLKSQFDgg2dKmr0N21yDk6kUU4UIL/MG5HfV7X
 Lghlv5sQPOQigo6k8kA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b2519cc cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=JweEDGBKoEBFEl3ya7oA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: E9U-olpt94kMxpgfaTy4M9CtYrJUtKOV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX9SFNTmT3bNYw
 Mke1gjWk0sKEKAUoFszXt6hZP1ONTYgf0EYFX/KOmqddwc/SDJDh4/yfibZjG+hB/99LEtnsguZ
 bK82dzuHnufdkqAbJYIVJ6Jd02z/DXs=
X-Proofpoint-GUID: E9U-olpt94kMxpgfaTy4M9CtYrJUtKOV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> The firmware boot, the interrupt raise/clear and the power collapse check
> are open-coded with the register layout of the VPU2 and later cores. The
> AR50 and Iris 1 cores have the CPU_CS, CPU_IC and wrapper blocks at
> different offsets and need slightly different sequences, so they can not
> use these helpers.
> 
> Add optional vpu_ops callbacks for these steps, keeping the existing code
> as the default implementation.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_vpu_common.c | 21 +++++++++++++++++++++
>  drivers/media/platform/qcom/iris/iris_vpu_common.h |  4 ++++
>  2 files changed, 25 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> index f277120e80ab..f151c6dc04ab 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> @@ -73,8 +73,12 @@ static void iris_vpu_setup_ucregion_memory_map(struct iris_core *core)
>  
>  int iris_vpu_boot_firmware(struct iris_core *core)
>  {
> +	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
>  	u32 ctrl_init = BIT(0), ctrl_status = 0, count = 0, max_tries = 1000;
>  
> +	if (vpu_ops->boot_firmware)
> +		return vpu_ops->boot_firmware(core);

Shouldn't the function pointer live a level higher, before
iris_vpu_boot_firwmare is called?

Konrad
