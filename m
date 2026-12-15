Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349471;
	b=0/3KgcJ43gfX2JsdIvP3AknvhljWqPSUY6WSacwD/yaHb8dBofOT1h8flfOVQwSkD1kA
	 Ng4wAdWP+ybJMz19wSFTD7jhGCsLdvvQqGSuONqmqCxY/8oTTSdBqHAv2A4agFbJ8Jo8N
	 M3l63EVfOzScXo20m0Tv/i1wwyxjorA4oztgXUxVTY9Nvi9aON1U39ysrtRKsRPoUckf2
	 RLyTCoHedcww4FBcQ4+rATYAwXQYnNQF7NBzkoj7PlQTU+s1EBR3xTlphreJpglGJDtTG
	 n/LtmiZ6JvfNQWC+afCunUbP84/0vQnHH8BWejYElzIfi5s0D9kSGtFDUBBtzyaxtOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349471;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dqVsfya3JEEdqJGp29tIhxGds0jystTQCVuwCwhewzA=;
	b=oCwu3GR3fZeHDHmQxYrTCxMLNaSXTYYghRFmcbgdRV7Wi5/o8LhBrpWEpEnkv1ROX9oN
	 mOmfIWFPrk6pu1xp7w/3hU6SQZzOALR5dRewHwoJToviDQtC7haL3MIvlMBgfxuvQmSqU
	 wLLVRqlPmXbzlH1hSjZPWYP07BYtWFwhOXeQONglLNdjVmpAGZaz6ryv/roVuu8ErBuTy
	 adz62pVoHEeZBC16QGidW3mo7fBTCAQ8bTxHGBJfCqmhHwuwf/mQzAYZ5SZ4+gSa5JtX8
	 gf5NigDl+kBZOYkyJfKPvSLkRup4a+kFddALcskB58nSfXWLQ4+VOVvE2rJ7WzYf8KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AS3bacoQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ee0xmffp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0490760A2611
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0490760A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AS3bacoQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ee0xmffp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD27Pr2573192
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:44:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dqVsfya3JEEdqJGp29tIhxGds0jystTQCVuwCwhewzA=; b=AS3bacoQPmT6irs1
	BeFNfhNucCKfkKT5um0xUPzqFiGpiclxtXWTGP+SIsYplFoxy+oJ8DxSEOoyig1f
	eZ/udtNoewAVB+U+LySWiEWoSxpaOpLtgkiB/7c/lwbKYxRx50z0Pg1ZkwRpxhBK
	dTD+txXxmbqrwhcFcjHt8gp0eLUH083TCMezw4djbazXHOpfTs6EhovdFgKgJXFk
	JXRIQcJ7/mc2mvU4gPVUHh4UhQA0NzV1WDMzTUJP7PGrywuGGFOLcuFWPcO8S3ph
	r+AAvF6pQPp9WkO9Dim4aaxgGWYSSvhp4WTfICOV6OCpsntEnxia5Nu+BXwhW1B0
	xLu71w==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42qjt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:44:30 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99f15942731so46379241.2
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 07:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349469; x=1797954269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dqVsfya3JEEdqJGp29tIhxGds0jystTQCVuwCwhewzA=;
        b=Ee0xmffpOvw6U8bVEjtfpWFnFy6DGZQKyMd+cIEY/B/oGL5p7EorHCNcQt96aaidKM
         lKY4jrcrJcHYbagX8LbjNUOgH+41gZZst87tEkbJ4TNzTzTqj8zenNYV4WXT8Xwduv5n
         x7qkrSQiRGDrVrNZJgf1UX3Gyg+xLMH7Nia/Rx4IFOfJURs3Zr8Ei3qfnzbYfqRLmZPV
         OWZ9NAOF9VL4M4K6OhtjqsbQ3NO8yW3EGKZMpQ7KdQbGs1igHyx99LzMXTzGiLJREoz3
         eYSMuKE0GpsmD/qGz1qG2QqaQa0Innnuj9PTk5EZpG1dSQcOWC1jvH+mNGSCQaM1z7H4
         p2QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349469; x=1797954269;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqVsfya3JEEdqJGp29tIhxGds0jystTQCVuwCwhewzA=;
        b=xR9fvQdlw+pEo9x2ozU1CT2qijHwSio64giyc5Oo9dQiA38LtOlkStP0mdkW+Pwh5+
         rPwuGyaYxtsH57FthvBN8Htm+ZYuWhGISI2J8an2eoBdYO3V0PZSa1cTzqPjFo0HuJJi
         O6/UBtNkwq+o7tgzj3SzE7Zv2kMon9nn3rUt8a/xG2MLbtyWMj88ssb8Z8MqFHNOTWaE
         LgX8KCgjBvgkC/5YXDWPWQvr+ORHpjwZYDr8ahi5V/B7W8fYHOUpOCXTfiMzS4ccVSkw
         8bsmacyJQP13cjJq9WuEdtOkcQRv5FX8E5BEY/5Pjf1X+6kVr8X1IBC9Kt6j5T4nAqwV
         jAQQ==
X-Forwarded-Encrypted: i=1; AL+hErFBYw41/IYYYixt272iQneTaqVbRmzR8jlTu4qmfPs4yAXBGdbT2PmrLVAH60WgJLlubNS3fW8/QrrkQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFe3P50k5OrstHCz9WS3fez69pJYb0Ib50hq+fez7V7ZtwOg3uZ
	gaI7IUqzMgThkWEPh8nQmt6mqQzpP5F6MOk7qUT3fRwpElxzy135YfE0Yac9QGVW0imMI/ouJR6
	7Kvot++14c+UiT09Rzo081dd3xsVOj0eEAjtXu18O7eO3yiMo5C6+Vi32+ziLPelNZIZTc0xEHg
	==
X-Gm-Gg: AZFdTZcq73OkXHChgkHQrUPhFEqv2eD+jzZDP2NvL63QH9FdGUl/oPbTeJ+Fdg5Tzu7
	2pymJ2U4L/iJcFdR86SQ8tK2W4Wmfbfvfl1qvgK7gmdQ41zwipSlfBzeubBYTBELBy00jmKISeF
	4jGQC9n1P/jcDmuOU64dro+7lozPUqoK8dZnzyqhnyCvrc5BRPASjwj+cB9vYC6bMRNFCgL0rl6
	xToG+zw8x+8rgriw4HMdc0f4LL73XJwho/itY9UVu49p++SdDRlncqlFEHIhBBcr/KAPNriZU9p
	1+sRCpXs/WkMy1qCZdCuOSH/i1qtAFoMxbaI+5MJri7c31EUX1vAWmOdAM6UW+TcF0K8yPVlmqH
	T9t44fqGazr09HHDpt7YioHIhdiWucdYofN9alJ3wT4ElPxtLVrBteat3M5jfkBNPL/E7kdU=
X-Received: by 2002:a05:6123:545:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1a17904e1mr1178386e0c.4.1797349469008;
        Tue, 15 Dec 2026 07:44:29 -0800 (PST)
X-Received: by 2002:a05:6123:545:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1a17904e1mr1178368e0c.4.1797349468370;
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565791a2c1sm73606166b.85.2026.12.15.07.44.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
Message-ID: <685063e7-269b-4e4d-8ece-94b2d19ec1a9@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:44:25 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sdm845-db845c-navigation-mezzanine:
 add the OV7251 camera
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov
 <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
 <20261215-ov7251-fixes-v1-3-b7811cf701f2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-ov7251-fixes-v1-3-b7811cf701f2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21605e cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=CcdnCXAM2PuXmZPPzgwA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: ho-5i50PAvTXVeojLeVS7dv9uDINO7LE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX9WzEYKm7NjVO
 MCLFkyPq70POAhxRtz8fXdxgX/7uKngD8D+xNPfJpNWRna+7x5620Ang7+yXTvTMLs7z5irAwJL
 X1MmCurdOx54FsDYb+oWltNCt1P5go10kPOXvOpiw7aUBxVuQ0HMBabl4OeSIRfQ/Ohb3OCmkYV
 tlqdfzQAQF7x6wvCfKLYNCSeOiKmaQUpO+OEcDRcAGUhhWOUR15u00H/SBBb3mdO3sOPlWsUAmK
 EokBTWnfdvMYu8JJL/NwKIZZ/CM01FVO7DSYXvmKbIpzUnuQWRKZNwT6HY8ok4MIHr8u0ML7rTS
 jSsNQ8+2ND75hC2oxcDKtlvua3Bjs9IOuF4X34f5n5eB+JtyccU90sJ3MyhbThG9/vznxGMaqIn
 h3/xy6F68Ey1RLm0Iye0MNu+ERt+1X5Mg5tucdZVdhDuVSUn6weyWwYBTV3rJCmgB248QE8fsaC
 9ldc9zx7aALWvN7aIYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfXxqyEOQl/Igbz
 YbtlVf5MHWnMFX3uZGdJA2srydFHSLVzFTlDW7OkcNh6eltMNqRSgnC8jbLq20JhcIbns6uDCrN
 w62iFFMMiYWf6Swrxb2cKymRCN19v9Q=
X-Proofpoint-GUID: ho-5i50PAvTXVeojLeVS7dv9uDINO7LE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150062

On 12/15/26 3:01 PM, Dmitry Baryshkov wrote:
> The navigation mezzanine on Qualcomm RB3 has an OV7251 tracking camera,
> connected to CCI I2C bus 1 and to CSIPHY3 with a single data lane.
> Commit 80b47f14d543 ("arm64: dts: qcom:
> sdm845-db845c-navigation-mezzanine: remove disabled ov7251 camera") has
> dropped the description for the camera because it wasn't complete (it
> lacked CSIPHY connection).
> 
> Describe the camera and its link to CSIPHY3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

[...]


> +	camera@60 {
> +		compatible = "ovti,ov7251";
> +		reg = <0x60>;
> +
> +		/* CAM3_RST_N */

You're missing a pinmux/cfg state config for it, which you can
name that way and drop the comment

Konrad
