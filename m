Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941642;
	b=kJmTWIVf5zZ9JfyV2V+ICw3B79HnjT3NGyR3jhoHcoJ2r/3q91b/aiEICduPW2oic3vj
	 2YqiwgWiFZPYxx9E3o/ABMQcvPe9T30NlTR4F9lYZCcdlEqlaqE93nWoTDg/o4SwZR/Ib
	 AypPcqoKc/obAf41/xwiZjcIwMWknzwLcUZdEesTJv6NofAwJQ9zh3WzFJlTz6GeHflN+
	 VcSGl2xBwClDrTotncXa8JMHfl5gfWcftnD/edDmYehBEqzBx5PRbS+7eu68P487aJNLK
	 5nlHCB41HkkQSWlLh8WuOB72CMZcEPbSVPIh9kfxSxFJq71BEH9AQER+BMSXhJ1la8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
	b=TCYGVXq52b5lDEoXeOfzZh6ayOGLiYswCAgzfg41BE4PeCiJSDultVhHqKbI1o/ZOhYP
	 T3rxyLIOnRXbpqkM8t4GLhkKgPPYAmSz3yIGbEvRO8IlltJLWrQtDoJvZ/MIHtqAR33Wu
	 jA2e7grrhxlmins4zfx+ELfgytas07oDQHAPRoL6tsBagQB9evcnoXidhOcpL+Tjl1Fml
	 /yalrMksFS9RmP3MuikM6glG16dR/FZclb52JrCCQLb85ORExN1Z1BD6wA9S56XWXyRHj
	 lIV89xTteDWHlX9GQIuhFBrLlDWlMS5mZQTFcj2rGoh3tCSnjdqMLrReSVSpjo40lSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+gegeAo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R42y17oK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4725D606A336
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4725D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+gegeAo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R42y17oK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMB92b72237444
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:14:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=; b=R+gegeAoA8XC6nLc
	jpxhQafsleAmcieoYrx8UkvG5ylwy/TJ3S6NO707GjG/x/GrlTik1m1XJGG+SKla
	Np7bhBXiApOuVGq4vZW8UPD0JCWlqRRD1FYhs9SnwwryZyDv55moxTJYLv1Op8lJ
	8r9tP3cRVeIyuskaQAtq5ERotqnRh7GZwTkCJxS+SbI4et+0nOto3VZ1Tg0RunmE
	Cl1mU/pbtUZgaUyyhGMmdSownhVE7xv/pDP6ZaSSp6NCuUccJ5HcXVaWB1DfCyb/
	yVe9pkB983rWNoefy+bveV70VcqDOXzTyThUxTJVdORAe78ZEjvSW4UooeUcWBYs
	LMH+5g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30864e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:14:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so118838085a.2
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 04:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797941639; x=1798546439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
        b=R42y17oK22Jx/wE4jnZ0f5/sSyMwo1tXLnbn0wS/ood7O5lYtK4WiFqdFUI2Ku14Fo
         JK6rTrYfFF0ocrsUiFO0IBozOxsE30DyV8CF70n2Eo1s3/uJDufYykO0li5fHRafMstl
         zRHM7VRR3gVsWWLhf2UKf8nUB8BN8DIkvghIKzIQFPTdOack93esdrkpaQkpIGNBiAWb
         hUIUUXw/OqKP0Y9Bn/Ox8h8os9YDLocqJitZ1KDMhUQF8hncrvlNQ1X2EcqMC/ED3LY2
         o8ICCGNEVvqvW0HUREJKZAfM2S4eMXiwVpOwnAcIFF89/R3IruDnC2tbt2vSV6MbQ4J2
         08zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941639; x=1798546439;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
        b=vU1A+95ozzNtiI/h6+vwpNjHZzM0DmhsN36PlZLvU6O28VJztSVixiF29zlXNUG662
         YbzjoV85Vl28EYCSfxaUZPQTMahsCwuGqwrDS+HUMAbWfr3G/wRsD5WngwxZKCdZMPj2
         YymdVNqgrYksbmkFhm9OxRXVQ4a0guhIGKBlz2XIAVBdFM1jnWjr7LTIIPF3sGDPINGH
         j0T91Pcuc3Z2DiWh+y4npFga32qNSGh8CDHfpIkP1UPBWezIq6PCjnkAZuNyfTjdC6ud
         XQgpCGxoTag6C0J+vd4BH6urcTw7se+psPWcHiSNkxuiMq7j56LJzrESkiIPQq3SOx0X
         z7PA==
X-Forwarded-Encrypted: i=1; AL+hErENVyaNeNUNe1GIauBHTjwrdL87PORnGY2oFZS52/cvnkwiwNdG3RN52438xkXV+kFEF42z0KeK4pxp6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqdKq697Yuf+/LkLB+PTpoW6zKsbfJ2ML2JdryMQobxtV2gEOs
	+ARjYD85NIzkjItLXjnD5rtyzFW2G47f7pe9SuxygBrIgEvhH529WuHZRD1gfp3h+U/XPFpsuz9
	8QGJ6CqDTx0V2R/O00/CE69lSZhYw41GcaEuI1dxsS/cSM8zD50ajb/HCafnM1/UhSg==
X-Gm-Gg: AZFdTZedurT1368aJsbm8Fj23mmCiFqvn+4t6UjJIbWP20oAur9JF4/y9QU4wvMMjEO
	U+RZaasJAmApy4RHpi+PQe49MHMeiAMIpfEr9XAgiNHOTJOxKBAT6rLKnQRHFc8XZI/6/Rn+jEL
	Wei7wcGU3nCJNQddhNhgtIn38cqIXG693H55kpsE5M98uk2fzy0rLAb73x/sJB/brJz/Hf/rkw8
	3WgIm05KoHBEWxe7mYAGTRYEBB6KnSohweFVcc9Y2u5pOfs8oNir7CGcgh2W3GeRAzoszaGXE17
	1BiszKLlc7WTXIWCg/KShT51LDBqaEjKSBAIMXkJJ4I1gCxYQPBq0rRzgOS10Hf5ljarNRIzpPC
	PL9Akc/HYNCVM1ggKP7Ey08L+jf4lS+RAjMotPwm7O4fMDepXuYoC7vK6WLt25eT2gz+nycf9oY
	xLftElVDUCRnqI3N0=
X-Received: by 2002:a05:620a:a20f:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-9562c9b8e98mr225854385a.75.1797941639409;
        Tue, 22 Dec 2026 04:13:59 -0800 (PST)
X-Received: by 2002:a05:620a:a20f:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-9562c9b8e98mr225849185a.75.1797941638672;
        Tue, 22 Dec 2026 04:13:58 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm219596275e9.4.2026.12.22.04.13.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:13:57 -0800 (PST)
Message-ID: <16bd7c8f-31ee-4352-b47c-c93192df0151@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:13:54 +0200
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
Subject: Re: [PATCH v3 02/10] dt-bindings: interconnect: add the Qualcomm
 SC7280 Titan camera NoC
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org, mchehab@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
 <20261218141704.3506896-3-atanas.filipov@oss.qualcomm.com>
 <20261220-spicy-loyal-deer-236e2f@quoll>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <20261220-spicy-loyal-deer-236e2f@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: aU4Om-y5VVW1U_IEDZSQdpewW3Sgt5BZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfXzKqXml1gWCI1
 wUoK2gug1R1E73CE/RoBoTq7GK9/R21zw7cijYPJRDOovxH9qIQ74q7GWhObUT9h0S9YlUc1JfF
 6RMqqSiA9wpq3uNBP3vCHdldQHNLHok=
X-Proofpoint-GUID: aU4Om-y5VVW1U_IEDZSQdpewW3Sgt5BZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX9KizdmsBtJDi
 zUa8Uhjv7rK7E7hFKFkUfVSmPS92y1zDK79BDx/ffPuqXYMLVhRIILbrhwUfSvqERGxYrc7/I4B
 cP02a/astqnx0s8TtKjOnmi+L29mTx/fLqC6MCLlzx0a3TzcPao7UHIUIvzzTzLhxC7dEjXlhGh
 QYJpifItm4Rc8//5AMI2aAOukPqwL6lBeXZvw6DEQm+XDl1E5LTIp/1NW0zbjarvIKHwvRxjFSB
 +jVoSp5UWqn396Bgv6AO0dyJd8YS4Oof7Xh7llcKVJjBwZP7opRPlj6MsD9LiLLkRbCWPBpWZ6I
 fT9d3lMqfnMG0Ffe6FcKmdzBgKOpK7UaeaT2qD92W11pcOTSIGAVnNfywrPtoAg+LiiHClKLajX
 gvJLmBnequaVs9n2uGY0tR1pi/vr9iFLwk7ieRyP2+ETL7fA/prhGBbIHA6tuupxNRIlEvPdfif
 oMpkTepkPdrRixKfI4Q==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2a6988 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=iLfvnFTTotw6X-NzCrQA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220032

On 12/20/2026 8:55 PM, Krzysztof Kozlowski wrote:
> On Fri, Dec 18, 2026 at 04:16:56PM +0200, Atanas Filipov wrote:
>> Add the Titan camera NoC of SC7280. It is an interconnect provider for
>> the camera clients, with one node per camera NoC port and one node for
>> the camera AHB path. Compared to SM8250, the camera NoC registers are at
>> a different address.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   .../interconnect/qcom,sc7280-camicc.yaml      | 147 ++++++++++++++++++
> 
> What is exactly the difference against other file in patch #1?
> 
> Best regards,
> Krzysztof

The schema differs only in the second power domain. SC7280 uses CX
for the camera NoC clock rate, SM8250 uses MMCX. The node IDs in the
header are also different. SC7280 has IFE_PIXEL_WR and IFE2_PIXEL_WR,
and it has no IFE_LINEAR_WR and no IFE_RDI_RD.

Best regards,
Atanas
