Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027619;
	b=oaqR2Kbd9+1Scaq5APprgZ9pppLZDN6/Ldz2Ipf7IBGrx4rE9QeIG2Bg6jPP+QRVbG9b
	 2Yq7GtOkabjuz3zwv0riHbV8H/XxxjBPFm0AY8kupLEzFCblq3Z5kiAuUE63u6ZygHsZ8
	 +3GBxb2MZnbRewfGbsOxrCI+vWvof6LMdQ5pIF0sF9POtB/x4r4C0VKLMKzYYcL7ElF4r
	 odcE/zwJEk+GeNRv4UveRrFPr7NIdTAz27Hwjr1TA2HtAKqNanvqmTjZaWjnPnngpy0SY
	 YcPwsCzFz8vAjicJ8sL6+jen3hirbp1vHAABwU5KjsfkeIJO0g6qKn72WtC2MnS4JoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=;
	b=XavKZwk5D5BQaEr5H0NEs51hPvt2aszvz/rPFvb3VtD+rMjnF3LgdiHzs0V9jR3xOzKO
	 mxeQwtecS0x7ImZcK0S1C4SsdH4d8pwYChYsDY+OIKzCZJQuOAMqcAxDV/qKiaE7DJElf
	 r+XIhVnyR30I8T5OGTk08DGm/Drmj68ETQ6kOMh8a9Mvb977Mb32nTRsjUL3PsBiI69mw
	 iBZP1Q6rVQbxOSIIr4q4o5hYY8/nyby0OtT9EX9lZ9Mf+erYK4uTcYb07nbfApGKVpX6d
	 ERXNPwFHTTN/cR1ZI7r7xViKVo+jAj+mGb8y3ooimTK/vNCw5nz5GMPOrhOJU7ce4VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXmSt+eW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmLiAA4i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3893A606A31F
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 12:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3893A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXmSt+eW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmLiAA4i
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC2pQN2434393
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 12:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=; b=FXmSt+eWHR7B9IS0
	oVozOwSzMKCin9dN26ZyCt7XBYc5m3qO939jATjM5DsC7Pr7RFBKQhLqzDSiafN0
	gj5Wj3KmuhQ/oi9OALh/QCszu9zY/u4Rje1ZY/sxAmmV/dewVQmEWJbjJhpm+D1p
	bGFDHBbz5tXxxr4wD0j6F6mTO12YCn9g4cmfKTqJDvQyQBAUTpIUcaJHMq6WQ78E
	nfZ+q3PR1TMeyvwfOIm5Un3vSGc2MaChZ8t8YEa2+mlGbnHLDtgyk5c7ENlrNoM3
	yyRn7Fyi5G8nIa3PwtCcqCayNv5z+5v6bGwdG0sHnPMk8drKZhgfnLouX5hdebEo
	ZNH1og==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgav1e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 12:06:56 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f75b246980so18114995ad.1
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 04:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798027616; x=1798632416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=;
        b=WmLiAA4irNNyT/W1sISfWnvV+2k452/sgYhXibTUz8P2o3k3pORnu2w4xVs3rrBhem
         wwjvFV0sTof2xVbRuLs52TpWziITYznv+DfdX0Yu5jEQ7AAL3+YP/MtVa4ksrEkUInhm
         j0HaYGLPuQ6mVqb1mUs10T4D2WHyTaQYIzyQJUpqIb5uQkpxfrM6BTvhyA1olczRS+11
         r9gvx/W9pWp0Z61bSKAMwAydoeS/gIsv9AvI9STpFaeACXAUPzI1eLuxWxA4emvRVhiV
         7KwXm0vHboV9Enld3AJ8Clud8stT5v8ukSIZbgy3V+Y97iOc79rvC0oPbWRM/xm7MO4A
         P6gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027616; x=1798632416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=;
        b=d/PZONW7tYGxXYcTPDnIa9icnLOD4/QRfESD3mwIkYVxe7Es0AewYp1rjoaWCjicWJ
         tT58klbnz2KlyG55BH/F78huBTTGbLg3oF1doHawv3b30OLu1N7h3l3o051SGCNYlCze
         bCs8D9+uJif9N7GY1aCwp9sZkAMiN1Ff90mRmG3riO9QRwTcTLKqRdrgKrQ2R5Oj0Np1
         Pl80UGHPBMlHBDwe1o93yu0QoSw9IyU6V7/DSf7qH4CXBE3Jm6kqY+v+m6dvZowQ9K4d
         5pPMeIj3FZN6Pa4SNqSdw15WFjcB6R4AfLWDTw3aGiwEJx6jbVJ0MLPui2N6iKmRXXUN
         AI1g==
X-Forwarded-Encrypted: i=1; AL+hErEvhEDZ9fVU5/OMSUOnxFdLMdfzEMdeHQ8LciCTodwAlbPntnYRVhcjtMrhnm+y63R4qXCNvGzpkoTxNw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvsgqDnWZqvKijje0wxHpVTalAlT3rRx2jztVr8lflyd93k/s6
	4lSS014nfXLoxnB/A5mUx8Xxhg+NhRBOXp+DD2ADKxWy+smavIHnZdpqbV1RU6ejrfhGLtUqZ8n
	kxTu1HfaCh22A3lszDj23cHSTxlkndZmTV1pT5Pux6bJS7o7WnX7VNcDpXy8V9aarcw==
X-Gm-Gg: AZFdTZd2rvh2W0E5mxzmK2MJaV0FwTFGFtMx25XHudZI7HFj0H7xL++rJGN33kl60k3
	Bd/6Fh1H4GCWfYXPoEAERTSvXjedlG14Yy3TI8f9xZ3L1pLozw+tFx3sFXu3LchMVTDijqRUczn
	xMAkkdMc7s+Db7PwT1N+fYRRTlB5esMUmYkPoYFcGb71PjQ8IwGhFkZu5pF9J/+WuVWkLFKwi+m
	lJ/JsKZw9WLnbMvQNmPD+67NN1mF95YbtW661Dg5qVqobJeEbXBrGReahqFjaKJ7WQ9H/29QPac
	nmkvXbWPJe3qqmqsFYhPquEdMYRafdpXtjm8j83OnW2caMqdKV5uknmc7rSBFY3UeP706YdwbkY
	9EnYz90+62QgB8MJJz1mTdzuOCr+GXEMuzC0lscT6BOofTlYOJspUOLkv3PHDmiAUgEiRBYxrcv
	Nm4yNY/EXfjf/g3w==
X-Received: by 2002:a17:903:41d2:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f77213c98dmr34831095ad.10.1798027615983;
        Wed, 23 Dec 2026 04:06:55 -0800 (PST)
X-Received: by 2002:a17:903:41d2:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f77213c98dmr34830895ad.10.1798027615495;
        Wed, 23 Dec 2026 04:06:55 -0800 (PST)
Received: from [192.168.88.8] ([183.82.128.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f78464155bsm25113175ad.0.2026.12.23.04.06.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:06:55 -0800 (PST)
Message-ID: <b1223772-0513-4614-9ed7-4857151cbd3a@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 17:36:49 +0530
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
Subject: Re: [PATCH 35/36] arm64: dts: qcom: glymur-crd: Enable AV1E video
 encoder
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        vikash.garodia@oss.qualcomm.com, abelvesa@kernel.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
 <usszm5ljs2ueccstsk3d3r4ojs3gtpwplolvsjbqmajmz6qfff@d3nuefj4azk3>
Content-Language: en-US
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
In-Reply-To: <usszm5ljs2ueccstsk3d3r4ojs3gtpwplolvsjbqmajmz6qfff@d3nuefj4azk3>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: erGivMQC9dOzCLOplI6nf1ig7WmmTytx
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2bb961 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=1VSHnFdfnKU9UjGYDkvCTQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=HQ2DRE5cJ9zgE-rZD6QA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: erGivMQC9dOzCLOplI6nf1ig7WmmTytx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX40wZtRcpPiNh
 nA8X2QuDt23MhrC+hIvP0j++YFeQ7R6nXcs8ZBYtA+N2672PaQ364Bl4+bXdcGz2WLRzp88wSHc
 XFPWKZ/R1YwWTnOjApEebwBlOTplf0I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX+lF+PMSStTPs
 XxzqNvKAjg9ZW5cge/iC0TUacfEzKO5NCbcW0WVCgGHBxAPA/dtCPfv9T1jbXQhMZ2GPhdsk8nN
 MplDIsxg24J+uAYNwu7+v8c7Ra5Ad2fn2YzLk+vxKRYkufMWEAgrEs+rRn4Nojs0cykAImRUFbC
 09u0Ge4kclsQkxGkW6yAJoHTZzomXkVAsBTWmCG/+/mTBGW/n+mp1pA84WDdXDcypeOZvLG+qYp
 53fIF309ynnh6JCkePUCxIKWDW5/cayPmMAfXXjmOu/EtBXGe9OXtvLIDxbmsZdWf6m63CZJCi4
 ELMcQ9Q1CJuO+zsdFnqoM0L803YzUZvuzgQlEgZWaCx75bK6WrmO9vDusHWrNpESjxCKzRqONSU
 k05hfwtrFvEgAOS/Gzvgk9feV145hY1sOcTtm15nj+/7jPVWygNzNcmd3jx2zLo6JIG9/LhNr8E
 aHyNBax8q+bSL9CQTlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230045

On 18-12-2026 00:52, Dmitry Baryshkov wrote:
> On Fri, Dec 18, 2026 at 12:16:23AM +0530, Dipayaan Roy wrote:
>> Enable the AV1E video encoder on the Glymur CRD with the CRD firmware.
>>
>> Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 6 ++++++
>>  1 file changed, 6 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> index 58158b51fe29..7f15774f05c8 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> @@ -589,6 +589,12 @@ vreg_l4h_e0_1p2: ldo4 {
>>  	};
>>  };
>>  
>> +&av1e {
>> +	firmware-name = "qcom/vpu/qcav1e8480.mbn";
> 
> Looking forward to getting it in linux-firmware.
> 
>> +
>> +	status = "okay";
>> +};
>> +
>>  &i2c9 {
>>  	clock-frequency = <400000>;
>>  
>> -- 
>> 2.43.0
>>
> 

Hi Dmitry,

Thanks for the feedback. I have initiated the internal process to make the AV1E firmware
available in linux-firmware and will keep you updated on the progress.

Regards
Dipayaan Roy

