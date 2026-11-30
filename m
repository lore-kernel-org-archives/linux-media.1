Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044949;
	b=R9oV7veBJkrK9psPSAcYtzdQ/guL8m/I7PIMzjZYw75c0wUR5moSdYwP0Pa8Uqo+zBJN
	 ptXz++KmitC7ty3QhgTdwU/0KUPvzfIiqQR8mpy1AMB2EZj9EMa7IGropqP49JNGNit9S
	 kk4vdZ4p7CQBpkrKM1KmCRGKgHQHRH93fT/GS9yw9lXVDFLtsAam0lehJpG7BLv/DVnEB
	 TrUPpMjszf6nfr7SN+Kayo9+EKxvDXdYkAqhgCW1knh9i4RDWshQk2C2GFdUGe6kJ/0o4
	 7lEnyDJEjU+ORpQhym3kSshCXwjuyfBZT9eg1dGHxpGUcpnsQkhVgcCsdL5LM/RXXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
	b=fI//aEZMY4+5UcLWjeUSqZKDxRhPa/eg6U+UXeULNLsorWTnM4mXFvYJblz1zA/5EZqc
	 czkG1eAlNiUd9M9bpT1NiHiq86eQRJJkOClI1XXJBNQ9WfFELRGk9CCEnLfGlfSixLTJA
	 d5eN8Ubxes/lZGXERKEg8PrhqUS91d8DzXmRC78oJ3/5xM1x5MbD3KTgociZY9ggeUEgG
	 dJF24M+s8nR0MEFnEsnGKA5PLk09uYdBPA2GXOg0FryIcB16gzb3YSu+KkKhGvjaKbfmK
	 T/HOlqc+Rmo6JzsLEqzyKc2FbmsrAHoFEgWpyN4SlEv2ch642UhC9vOSn3je42Kbzjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVuxuMVL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IkEkDP8w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEF6606A333
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AEF6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVuxuMVL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IkEkDP8w
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Kw51057302
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=; b=UVuxuMVLHcoV6K1l
	R5KNxedSrYKlhSkECBRXDfHgu0u/r1tqRJ6ws0SVLQmHHd9XhAMRHzW1ACQHputb
	eyNCmrFFvewU/PxgkZP/U4ht14nDVt7Cuu8BVow5UJhbMjdASfbiLOFTiCU37Zxj
	ea0gY+IzUHvIj9EicPnAk/5sXK7+Q3nUpj+/HHfNz973ZJUV2WNAcycceXrSpGYW
	IrFA1P6kt69jqk2rtJPjMlI+OuV+OhZIF4Pz0ZjZ7W7v6kuR8B6nnAmzd+ezTrq4
	6FnOmuuV/FnTkj4YkjMLTcv0xHqYXIwAuxDhP23tuMuNMkIns1MLtPTJDmXQBIPT
	uygSZg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhdy1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4d1cfe3cdso54841767b3.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 05:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796044947; x=1796649747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
        b=IkEkDP8w2QiokkhP/rPaBe/QI2PkWq8j/i1nQh6ltDbQX+YaHOuMKSzTVbyUBADAp/
         fm+luldZZeD5Y5c4iGW7yUrMXGFP2o4atH/1suLm8m/L4B12aKIw3fVPz6h8STbmxYcs
         YTn9/+n460R5BDWgUJMytPQb5vtcWnfCVnsX2+ExCKvXaSYjVvENzyDyJEpjB0CEQbKJ
         UA6lD8sv6LxD1zL2MW+A9XS7w/ilmnn+4LukKzTiq5dav6rVn8d4LEUtKC2ZeeYCbby/
         dtBQr+JydjXSyxR6ktOXIWoCbxs6Q8TcDqSK4fmkT+seXKK6ThpE3kLoG4xFumA/A4Cl
         Gw/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044947; x=1796649747;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
        b=NEuOBv8nx+niBxHt5ESSIW+vcYfEKgntMV6CN33gnyB3owI4mHg1hIgfV4dbD6Apgo
         Nn850brHsBApnVKP0eZbxSyy8oPiN8+iivPRz5quFywOm0IYuofvY21gvs080/bzIoZq
         V1xfnE2dmMgdKglhGMYM4JWXa7SdlRn5RQbcAm/JsY47WGQ3sEu6KEbq0fXF0EWrx+79
         07cbE5a6novP5TU9uny7ZtCVGcIw8JpW5YcBenVAEFgL7wzxX1JlZ2nmL1ZgzBivo/F6
         b5UBe1w+7PGLmwMjfxAqZTBlMlg2m3Rl/HWAhmwYEfIKilmcaxWdJ9H5M4NRL3xG1iFa
         SVJw==
X-Forwarded-Encrypted: i=1; AL+hErHaWFBtLogcCcn5mz3wlXDBbxjasaZ7a7EBSVOUvto02CP+cKJSoAFptyyMR3ePFNbzKiJdRO3McEFfFQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+cG/pjYjMsuzLV1lAm1s1aSGrtgLxMlhB9rQfM3Rj7Qv47UBS4
	Onxup22/3d6swRH1Bm6EKXZlrfKpzM81jDvf+eiGCfYwZa/rJo6kspeCnu+dwiBOUZFcLa1jcdn
	X1yC+a6H/Jm/FlDHiQyq/NvtC+uwt3aKYHinVxWdBSkqHiChopkHRJFTQKgSM3L+08A==
X-Gm-Gg: AZFdTZf1iEYltpgPYruK2bOBeHxSPqjZKZlLFy8oC1K/bfEvbR1R937fVfBaYSSpV2t
	QD/RBdFStNxOL+eYqDfVYYP8mjdaz1c95Y2EFscJQAdIJ9s6+BERDgruXo4VoJpmSG6EXStVfcd
	OJZklB35afPY2MIrCyBCKqm/iOVTnag7DBgiD5M5ak5z1HAS+SjC5bUmHQ05F+T8Ux89e9FcYs4
	kRhlcrqh6Nia9hQzt62jympTES6EaqjojuWZv27yrshJ2kfJWcUcg/1akEuJHJp5DtvetoC3v5l
	PSow7jkHlJ0Pe8a2HJDTUERZ7zeGuEvuW27QdkQ7WSZFlWZ/fonGFNeMcHaNZM80RxowtinvevF
	r92eZcnd5M3KRKbLEMleAYuW++/7/KzD/i6pxm8JPaLHrXGdfE38vNapD2momJPLMYQ5BBkvD0u
	/Icz5UABDIywbmog==
X-Received: by 2002:a05:690c:dc5:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b5204f191bmr167696307b3.55.1796044947141;
        Mon, 30 Nov 2026 05:22:27 -0800 (PST)
X-Received: by 2002:a05:690c:dc5:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b5204f191bmr167695827b3.55.1796044946648;
        Mon, 30 Nov 2026 05:22:26 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2052c8sm65119661f8f.41.2026.11.30.05.22.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:22:25 -0800 (PST)
Message-ID: <90ebfb59-3333-432b-b735-2e621bf15d10@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:22:23 +0200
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
To: Bryan O'Donoghue <bod@kernel.org>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <LeF5wj9mAGV9qktTGcFFg-rJ34vOamHo8dhvBjPSZ0bwETp_iXk-wstd0s5nBq40ORj1Q_Jt7hMFeeIGL56xkg==@protonmail.internalid>
 <20261130104955.1288089-5-atanas.filipov@oss.qualcomm.com>
 <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX2l7Y58bwxtOF
 Vh4l5mkILOtrl5H8R1/MTssvfZT9reJm8tPlBbAjTmpj6XhEGvs32ctm1Is3t9oIPRfuazkCazP
 3WfcSM1FKSS11If1ALCrfFwT47C/+Eu2QS+6CF3IszTBfWw6vZk4SWQQrZdQWQBzsLICQWOgjGP
 JZaXmzftaOIGUPjElmSZpfUUNt6g16JDp1XYGWoNa4LVXchK6lmwut6uRtX2xB7qUghHZdKFA/D
 SJzh3L/ju3N9dMG63IaQRwAdu4PFUof/5s3t6NmSuiXsMSXhuKicIoO8JOUFMayfpx7FIriMemA
 B7seYMWpq20sEW7qb9L3ciGzRflWceKfOyBTnnhDHRR5nGCmdS2SH75Buw2RtvutOUvEIp9muJL
 70bEmgHbwC7Sr/SO6D7lw8+LDM3V9IVHtHh+UAXB7Qr2sm9p+ABFI+sSgTRvc/DZ4bzp30xJ/JX
 a7CyeXpqvWeljMDlzzQ==
X-Proofpoint-ORIG-GUID: Yi15MhwU8Shmw6xdv4hdmB61WzIklYv7
X-Proofpoint-GUID: Yi15MhwU8Shmw6xdv4hdmB61WzIklYv7
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d7894 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=AE4ORiN3VHStGIZsChsA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXzNyTx2mLY8j4
 CKPy3tOIp5nx2y0Xzrvyk/aTtCNPHIN7U6UZni36SF0TH0+EWT/rX6IDwL6S7dWAx5ARHxnxgnu
 u2R0uzVOSBaQhKdp1ms76ECtrsu5Wmk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300053

Hi Bryan,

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
>>   drivers/media/platform/qcom/Kconfig           |   1 +
>>   drivers/media/platform/qcom/Makefile          |   1 +
>>   drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>   drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 635 ++++++++++++++++++
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 142 +++
> Quick query on this design. I thought you Gjorgji and Dmitry had agreed 
> on implementing this as part of CAMCC somehow ?
> 
> I guess the conclusion here is that's not possible / undesirable. That 
> said looking at the volume of code here I don't think it should go into 
> a clock controller.

The CAMCC proposal was dropped. So this is what has been agreed, based
on my latest knowledge. Separate icc provider is a way forward.

~Gjorgji

> 
> ---
> bod

