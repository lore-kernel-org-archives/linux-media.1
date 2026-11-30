Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043571;
	b=M9xbi+gRlciOcGX//WFEOq6eqN8O0J20+C2F70pI8UktW75WlJaVGwNP/ayYEoOBcPV5
	 XOTmO7450emvIH+urcQ6fNdlLy+QwtN3ER1Jehq08dKCoAlJOwcRkMOh1+nZHETsyw0yj
	 X4Lr9tYHM7HsjdIeMmYHOlRZhTAb+VFmsxBcYgKd+czCS68ycO3Z2yIJjMiYx6ZnEIEi6
	 2NoCTsS5peXl2yCHxka9M6O6pAN6oGrhXPBmZLz3rhlbpCYt6OHggTx/XUDpFBdqm5q++
	 AQGjRytKKuTlFHz4DKxRO0RcCijrCE8fDmEp3I5PA7k1EQDn4H0uRn8wo0dI3GHppHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
	b=a+EmW5QgBfdn3TGR2l6Y1dfG506HAm/QRnkR/OpJILDPzb6WVqKUpKh0ezQUSndeuu2W
	 jKMvQEUkc+Am8odQTB9rpr2nXC4rN5KdNBzi9YHPAjylHLh7pLd+2SKqGxppDqGSwuy26
	 UCYFCKX2AbhR5N9Dj6ILEOPaTDx2BlIt1DIcWDkBvqC3XHg9oWjbEDcA5EcnAkHt0Io9X
	 WtJvCnPcVzoMph7acGpWfIvI5T7k8N8wWJ6MDPZ+187LLLameE20HRTq69SzQKcFJRDMa
	 OrOMYeJyHXzI0Yt2iuWSfXOm93qSVBXZp242k1GcOFBa+0YJZSnPGf+eXchVcM80tBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIgyH698;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3oZpqbM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99D1606A327
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 12:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99D1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIgyH698;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3oZpqbM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UtfH576121
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 12:59:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=; b=JIgyH698NOHuFUk2
	Zgu8+bYMq6xvI9kxhR4UFwAti0HgZfKT7gg20WXMNlpEGJO9as+IMyQ/2uPiwXhk
	GXwTDCLz0vNRSDlfmRrMm/+is9ew9FKegDelCSOc8wUgmdeYmocW/HbRI/QCo7Gf
	3jrx/o7GvcnaPlxVQ1XLcE3UNSdIaTU5j10yq5Y4VQpSpLjkrsjRtd3j94M55hNe
	hBnQx/L1w4RLXRlizEG3BaYg/Y4fO5Qfo0p/LqeS1eXHumWDP18areWQajVJ1EOT
	kzrW82diLeobbB4DNPGybR5kcnIq2ainU3eNiPP021nwUwNssmL8pETZ6yy3Pbui
	o/RfzQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhawt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 12:59:30 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-836caf085e0so128739997b3.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 04:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043569; x=1796648369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
        b=R3oZpqbMg05SU+I7pH/CxgelG0Ok9hWDMlgEthoJgcoLHBkHzal1h66O6DPWLEDw1e
         t0PFQtRV37uJlT4ItYK/9DQiQdAZncKDeyfdCyJviZUgxApg3a9SIy8HOuCME5jQWAUV
         v6PydoBubCg/BPybKwzFbswgj3C/zDFK899Cn1jqDR9bsvkJ2COsg1Wfl0C0CJP7NHqy
         MnMqT/D4+iThAR0doeV5yoQQdMHfsXtQTAzoBM5ouTHD10vTkaP7r7uGeI/XaVx6fGyB
         uUdPfn63llFj2TyOCCc6NwZsJJaOS+VU2ePjy+ZbLsPKgci7CZi09sCMBTdh+un06xgu
         ByGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043569; x=1796648369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
        b=cuMAmHHD3ug4NxhovqiZFiFRjibC4iVvcURfHS1CeXKST3SuChF8CpLUUhuzJqNEIm
         UK0yaWL7rzZoZGik8K9IuT4P9X+cWfsb6UfC3mr1P1TtDmrVAn311kwP5O45RLaWxKtU
         YCkYauhXn87mzFifU+BRC7biq/nKGUgwsTAeeRaRv2Ec/Yu1V5R5XRIlZb4FMpl1l1WV
         GHYygqHkDLyzx4RZmuJnVu6Gh/Rt6kmgL+wonKy3HO2kL7sG4oB3D+3g7gQ4ovOQqkrE
         i2NwGpW6SGHGUc7FwGX8e2YSJ4VilNdjeQql39vn3EZnkmNtbtMm9SnZWNlhtuaxxES4
         iGzg==
X-Forwarded-Encrypted: i=1; AL+hErGBFbWxHiz45JDsiLcQF/zZkMuJNjXkya3uJSiKSFo5xbIKb9ZIgYFJoE3G343P8AO9PGV5ddyb/EmfKg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/BUz6AoShsdMhFwK0g5RfzInhj5LSvenbo42j2zm9jqZcjnlli
	CBlDG6xZG67bFRqv9rKjNwCq5kbmEccWqfYAEOstsaW9f6pYl+zL0xpUUo48sUOahKx8GjeiGdh
	Pwy3hyrCy6LBb8hrnosiKRY7sEpeTv1DwuDguU6cMX0hz6Dbs+9VpvoZo+tGZyROhmg==
X-Gm-Gg: AZFdTZegaKHiP9qs7rF+2wa8vtFv5UXfdYNHTpzbx+GMhCY7IOo6AyJ5vIxl3uwqhnN
	+gXwpnU5+ESSr64QoicktH76ZGcAC3KofcUvygGauL1vlz03b7aUuCfemn94YOEJhtqnwseevjJ
	gk5vVoiltfcTKQ3fRcH00TIZdx5nsmgjPA7EeCcKO39BoLn6hZvgepyAOkOZn1dJdPxSLq7M/nM
	fmIXsTR2Q3QwLBWZht/ssr0Ufl9fNGKRj9TtFX2OrSv3UlBLADsn5UQ8S/y9T04fQey1ZLOQDEU
	2otOhnSHGvm9cZl0VXbdwQEGi36PAlZZsWC4J5Fmbv1O/mFPgKXzZhWgKRTT7Cx3IBVxfnCxfuu
	MMoZ3Rv8iQSJsEa4maBvnVvnY7Y3ds6T9G3r57kktTEuVw/FMAHgk0OShsJNpXcOO2JXnlyCJ+j
	y47kkp
X-Received: by 2002:a05:690c:b86:b0:8b4:ed0e:7b11 with SMTP id 00721157ae682-8b52032939emr136783607b3.4.1796043569157;
        Mon, 30 Nov 2026 04:59:29 -0800 (PST)
X-Received: by 2002:a05:690c:b86:b0:8b4:ed0e:7b11 with SMTP id 00721157ae682-8b52032939emr136783397b3.4.1796043568695;
        Mon, 30 Nov 2026 04:59:28 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm62914365f8f.38.2026.11.30.04.59.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:59:27 -0800 (PST)
Message-ID: <890e6033-dc54-4025-8d08-b0eca8fd75c3@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:59:25 +0200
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
Subject: Re: [PATCH 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Bryan O'Donoghue <bod@kernel.org>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <LeF5wj9mAGV9qktTGcFFg-rJ34vOamHo8dhvBjPSZ0bwETp_iXk-wstd0s5nBq40ORj1Q_Jt7hMFeeIGL56xkg==@protonmail.internalid>
 <20261130104955.1288089-5-atanas.filipov@oss.qualcomm.com>
 <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfXwbiv4/gVUvcK
 SxE20S0sQ+OA6aW033uG9O5a8s5YdpachpqpXyao4dd7sXh5+QlmPlpb37s7l4MmigXYJH69ccF
 ZJJ4Toq30k2lJbhLwwGjYtmybZTy7Kf0HnCSA8PAkCTPxpZ/VxuC2bIlcz9818l+KJRbnlHWqkN
 +D+at6zDTkzaWs6R8FsommvTxBO5d2p+zfpYuveAF6mG48CTOys/Y+fmEzeQvsSvC97RVpUK9s8
 1Q7SiadSXxBSL4nDcH7A4pLWOG7Eu2lLTWjBGjWsKrgm3aKm8cY/8aTrqXDg8HPVB0QfxGYWa2p
 vp0BEFx49YDORSAUJeAO+zchHYPcx+W3dUfAnkltx3+eU9vbpAA8DTtR8x53mzRlfW4XAu69rKJ
 /G64G7w9y5v+iRS0IjsnRp3G94GrQs5oI7kbI/9W8nHlucC5iRdwPnY4/K0COdp5qdU8mdMpw6b
 ZpYFAzDDNakubJEgnWQ==
X-Proofpoint-ORIG-GUID: AfDoaoYWBI9cswwXkBVDG-en9nKie0fc
X-Proofpoint-GUID: AfDoaoYWBI9cswwXkBVDG-en9nKie0fc
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d7332 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=AE4ORiN3VHStGIZsChsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX8IsYTtMVkcnT
 HKYOTnW68CyhHxOays3xUi9toR/4Lpj2UgZDbTmX6x5nXBQjDbkIJZCWM4UdBq/oJsdQqdIvrmu
 lTljisyCbiveE6PK6e9HWUFuqxblSXU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300051

On 11/30/2026 2:16 PM, Bryan O'Donoghue wrote:
> On 30/11/2026 10:49, Atanas Filipov wrote:
>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>> aggregated votes, and the rail level through an OPP table.
>>
>> On every runtime resume the driver writes the static QoS settings and
>> enables the camera NoC error interrupt.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/Kconfig           |   1 +
>>   drivers/media/platform/qcom/Makefile          |   1 +
>>   drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>   drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 635 ++++++++++++++++++
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 142 +++
> Quick query on this design. I thought you Gjorgji and Dmitry had agreed 
> on implementing this as part of CAMCC somehow ?
> 
> I guess the conclusion here is that's not possible / undesirable. That 
> said looking at the volume of code here I don't think it should go into 
> a clock controller.
> 
> ---
> bod

I would say that mixing these things is probably not a good idea, at 
least in my opinion. I created it based on the existing code, and I 
think it's a good starting point. Of course, I'm open to hearing 
different opinions and suggestions.

Regards,
Atanas
