Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124313;
	b=CmwBOt3PlO+Wyfg7d2VBQwF0Lidi4+oIb5IUvBJ4Gwunoxz30yHdLPYSi64geYKy0okB
	 wytlU5eaHcqMLpmqnIo/DDZ33Q/YPO9Ir98ss/o3AnT7N5Zd4mLzMX9BwVEC8g80Oo4Go
	 d6yDHoynWfbqczK160qKCO2s3jSpzEbJq4mMeQ7GVwk/WlB+Zvu+mr6Uw1kAASH+S4AbE
	 lfxRywz6UNeTeDf8icSlgkpYjZpWl831KmkHF4r7z9oqToKz8qW1FGGHICOQpd2mix8xA
	 NppM6prALLo0JiYldOPFBczQr/x3rzD2sZiXH104xLB0+AKJYZtU2wjShJQ5PqF63aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p5wXt0CeGc0A5KVEWAkUeoK0me5JJICQqG38/NfES5E=;
	b=BguFQQBQzqqvtBIYkIa4X2i7/L0OoQ2LeMYND1j708MvZjMtIqex5ldQJcKngFA3KQt1
	 bc/WkqMH84dHU2xpDUbAwI4Sdl4wslA3RL44X1dVDLo8mdaux7iAGqMG4ExfPWOevgJJM
	 nlPlpBhXaXjMBYqU58R6BS9UU/CvExu/SSXNehjFwtCrY09tmUwdBq9xywdE/MRclF92B
	 a3mfm+kfY/yILSAXt+rT4GnUZuEdsa3Apns7S3ysyMLVnK8BIpK8VPx1+pgLGEXgD4WQB
	 IYqE3TYTi2iGwWTV0nGQQzl6nYl+yi0D1ibmnVJJJHavDqIX7u65nXYsiEkhhYUboeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4agmeEK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EFtwIJzZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAF1606A32C
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 11:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAF1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4agmeEK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EFtwIJzZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQInx827625
	for <linux-media@vger.kernel.org>; Tue, 1 Dec 2026 11:25:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p5wXt0CeGc0A5KVEWAkUeoK0me5JJICQqG38/NfES5E=; b=D4agmeEKWq9tcu79
	eAp///+oJjdYouJCC7fvLVYYl8WD8t2nm6MaqeeiOoIPFDJOBLFdCJOir7NIL+Tj
	oTJYB93KpsUve2eyHTtft0/ePIXtVifWMCiwctwBIvp0gM7TrqNJzIJvpJQkFICJ
	3kobyszs6sP1JD2G/5/M0Uce2VX/uY52BBU7gI/PjmSWr+r2TDgAtMSdLF4/Ub1k
	7D5VAQRPVHTEMjACDxmVOjUd6Joq60C9I9Cdjtwsu+xRfGm1mYfJ98khJCOlJzmK
	5miAujAnL3AqfLMiZd+7P6xT/efeDmXTjcjvKks+ySzmty6wNyZTIYJBsy6UMM4H
	X5Iqww==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts1rpf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 11:25:11 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495a1f5e47so238932885a.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 03:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796124311; x=1796729111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p5wXt0CeGc0A5KVEWAkUeoK0me5JJICQqG38/NfES5E=;
        b=EFtwIJzZJ7TiUAxYGaNBXrx4u5GreiPu2fFyHvyV93L0olub9EtRxcU4XJCoozVdhd
         4ZgIxz6eWZxt9uUED4TwU7LcM5FPQQhziOWsfFcgZYxf+LY7gDQvdbpKF+U0Uvi2VeFI
         SefsWytU4vDeLKFOX1tZR4WxIkxADl7Epzn+EbfTMk4lz9QLYV7x5Jr6CdBPmb3Cghjr
         eV2hsp9YysA337AXyJIJD4lATZSEnfwhVTRp1KixGYEZACfeRUydKo1Q6o/lYCalPZ+W
         1WyJuN3kVKWy7gYhU9pA5dz/dbik04WA8NrYEGLve36Qro1lyS7keNGTymn24RAJNCYV
         4TGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124311; x=1796729111;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p5wXt0CeGc0A5KVEWAkUeoK0me5JJICQqG38/NfES5E=;
        b=foDXZ5AWMOV1mljAAZ9R4mXdg8qSg2L9MIyHNZBeOpjeSjxS16fK5X3Q6mmEWWak55
         1uv+mUB7cXAyFcjdviaQyI/Wq1U5+CoExJjMbFT1aFn+4O2kK4SFB0VkNdAXmEtwMbf7
         +EImyXpFpE60oJOMv0b2biBxDzzm82pgUZK6Nq78aTZRmaQHIKA/vbj0kAOO3Rzvaifn
         MOkQx0f1R75vUTkPEjPeIAGLmhY2LSIGA9nPvdzEK+uleSvm/AAjTVsZUzGICU9/gqn+
         VdNwqlBNS8b5DDtzZVMRdpCT3iepSA56nZe4z7DKYADNXPLydVEbt6zqOAlSUho8Sv9r
         /6Ug==
X-Gm-Message-State: APuU4Z9ZWhyuzVuiUqGP/kBfMWKiIN6IKyK63/5cBHlV5S1e6wYSfq6I
	ucWAvfZ7OC4DX1sKls+Qw115VRlDhyFOIXJaTlQ7zIWMgJmGn3ac6X2I26fY1+sXh9hkYvNB+q3
	STJrXtCgDtGexz0x090R/DEaLolnakJLJcb+B1AOHL/fq8K0BopLi8dLz9LlWBbFG9A==
X-Gm-Gg: AZFdTZccoEkM16bXBYTyPp6FQNt7PTfhzJ6JEpPrmZpjmGVERoS6EZvHIS5kPDoH39e
	n7pgaDRO/3zGhz/udMa3IVjhS7mQl36DktHpSY1QtQq7Kpa1yMPrIyF2hq9ZVKJjEUtGTQAkfdl
	4IJ8aw/u0wgT8i7wRRSPNzhuZL5SGELIGe6UOnZGKAOSkaSt3PT1FOHtZWd3u3UeF5fQIVYKV2M
	lbLimyytRhIgyNtEbIKvcVtHxZTdBMXavtvHegOwIy0NMz+kQxKzA8co7OJ7zFt/oijE/hms2Dp
	yLLRBswh5qAXY0cRg6rJde9xAJbfQyQU42iu4//uGQ3vAvZ4e7fG1bv7U7IkYxSWKnpNHOG3qnb
	Nq7ipUACUNVc+zgT/w6/6DnLWjGdILalZaEpmCz8w2QM0kmVu1exuzBRRoQ4QJEexPfu8PQEnwZ
	nFcv8N2drHrEWn
X-Received: by 2002:a05:620a:8386:b0:945:d22a:e82 with SMTP id af79cd13be357-949ba96e395mr6875588685a.27.1796124310737;
        Tue, 01 Dec 2026 03:25:10 -0800 (PST)
X-Received: by 2002:a05:620a:8386:b0:945:d22a:e82 with SMTP id af79cd13be357-949ba96e395mr6875584985a.27.1796124310304;
        Tue, 01 Dec 2026 03:25:10 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf62f7sm70135938f8f.13.2026.12.01.03.25.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:25:09 -0800 (PST)
Message-ID: <0e160ee3-86ba-4ec0-b296-f7e92031b921@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:25:08 +0200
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
Subject: Re: [PATCH v3 3/8] media: camss: Define timestamp registers for
 csid-gen2
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com>
 <20261127-camss-hw-ts-v3-3-e4b6ad98ce9c@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261127-camss-hw-ts-v3-3-e4b6ad98ce9c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX4Us2Rdr5iWY6
 DrxE9mkHlqLiJ1DVrHBaI/besOqAqOzaHoZWj9+Kjn0UPFU4O0IDK0uvXGCYwd6wQ5NWnK4mHoH
 fYodBcXX5gawZwtdyxASEoSzo0F/+lJSqZsmKOa0+aMTPlgAiCt/n0Agb+KwuuCGkDUtvzLka/C
 FQqdWNY4Y90P4OZh9MDAasqs8RYw4ATdKr7KiiJxZT40T1Gdz6d3rUVLaebSk9Im8wrGTDzoOr+
 5p+oUhS1yHBIximwm5JHZARyzQV0aU0hREUauU8DGeJNsVDRNS34ikXanHT8Ue0d9WG43QbI6cF
 MxLMeHidZuY58DIUrZWINUH2Crhqjfe+PeNOk1Vbb5w3FFv2HeBJpuAmwqYUr/Pb5avbT1Wj5+h
 yCENO5e8cqf3hHhP3wfZm8ODOYgy8BjylEiYXp362yeG/nvNXj+cZdvPHhI4vVGURapCfJJzLsZ
 bhJ9Ni9BbrbmAKbbP5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX/RwC1FWcZGAj
 vZTHGDCo+FxquHqRr5UXFzw220vlWSFjy3IGcWxzBn9PQbqRMK6sOXoCZXVQj7G0epvuzr64MSt
 EIiftL/w+VTTsXnnfRuyjPjOyJIB1yw=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0eae97 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=g1F079E_eVglbzH-1iIA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: RG3l_IdtcrTqVsf9QBreayyRo4m-cfyz
X-Proofpoint-GUID: RG3l_IdtcrTqVsf9QBreayyRo4m-cfyz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010045

Hi Bryan, Loic,

On 11/27/2026 6:11 PM, Loic Poulain wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Timestamp registers inside of the CSID block are available at different
> offsets from the CSID base depending on whether the CSID is lite or not.
> 
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-csid-gen2.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> index a351ac4b91728b981fe80e030fcb5ebfdab138b2..85e9eaf78df75f95d5f44f83b45dc7a3633401d0 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> @@ -121,6 +121,22 @@
>  							+ 0x100 * (rdi))
>  #define CSID_RDI_RPP_LINE_DROP_PERIOD(rdi)		((csid_is_lite(csid) ? 0x230 : 0x330)\
>  							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)		((csid_is_lite(csid) ? 0x290 : 0x390)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)		((csid_is_lite(csid) ? 0x294 : 0x394)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_PREV0_SOF(rdi)		((csid_is_lite(csid) ? 0x298 : 0x398)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_PREV1_SOF(rdi)		((csid_is_lite(csid) ? 0x29C : 0x39C)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_CURR0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A0 : 0x3A0)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_CURR1_EOF(rdi)		((csid_is_lite(csid) ? 0x2A4 : 0x3A4)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_PREV0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A8 : 0x3A8)\
> +							+ 0x100 * (rdi))
> +#define CSID_RDI_TIMESTAMP_PREV1_EOF(rdi)		((csid_is_lite(csid) ? 0x2AC : 0x3AC)\
> +							+ 0x100 * (rdi))
>  
>  #define CSID_TPG_CTRL		0x600
>  #define		TPG_CTRL_TEST_EN		0
> 

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

~Gjorgji

