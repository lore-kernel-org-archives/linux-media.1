Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421689;
	b=zfYnUubsCbpx8PltGf3fskp+00EIA+ATnMyf+dzieM3I2G/9cO/rF+qJcpS1TGm1N8aB
	 5HL1m7ZCFOlv5x3SXTEU+RpkXVaMPjh68950sga/3uVNG5L4UmogveLbGgwD/ChvOjrKl
	 D60RD/1uK98SJJdI1LB3PqhmqkQSNdvuZqbMAARsJsLLVHuwjZWAMmh9SZLt3ZpMPDJzC
	 zyyeKKF9F+DhY2Lw7mupBVfINE/LaLppx9J3RC+X3AZgdSdVMHRRYsLdw6hsWyIfm3oCP
	 +1tLW74uwQSOyTH7GltuH8R2iR4WsTHacaKOLdjn5b+FKP+YNCJqG2iwjT/Stus7pKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421689;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
	b=cp/hmuD41z1kNA/jMvMUEEljad5EqrWK2WiPP1hVyRw0bck9vlD9uhETNoRtnpnP9AEp
	 gXiDh8BWBraimFGSANb2Rk9qFIcBPl9R7+zlpqsOgN8kBtjep2f7YURZ2ngSKoGgonoN+
	 9vt4IwSRXdbM+HIcAe6vLadxmYm23qY4cjgXqwJeppjaHUDru0sBFnbTqsXXdDda91Z3i
	 lddO7iZymEJ9CVRZKP/82B6wUXkVvuDG1iHTQ34IGNnPR9qWZ0nz9qOyRXoZqq9qVdJdF
	 mk3j8AUiHWx8kQpQv7uerB01KHDWUREbxXKT9vIuyndjvEdOgTx8jxiCWIVQVRfr9aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZclCSZn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYtZnVj8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A31606A320
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A31606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZclCSZn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYtZnVj8
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFrO2331054
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=; b=ZZclCSZnN7fa98Pf
	ZjhqVJv5v9oUM6W4PTB6UNjQAUCAvg9iaRzqhSlzlMowfuN4M38RePuMyo0CVQ+Y
	+4TmTwPIiHj7qxfGuRJMkVCRUFbwCT9npf+oCvvqb3RJilb6HY1YeBwuPMtxDye0
	aa0Y/e+dJ9zS0B3WgMeTeMw1YKnsMdOoE0Tcn76Nq3iAfBDzbwbD1G4iYeU66DuL
	vK7e1nTDBIGMLfRX7Z+BnaBpf5BfXkO4ssWKAXKNTL4zlDm2+foJdx6qtThuMXIO
	WEpzGNfE15JYQ5JWhTi5e0nej8ctoja/5qkQyp1hCXG62tu/0MEKYxptFRjay7XN
	kd+M1g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53kst-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:48:08 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so2568431cf.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 03:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421687; x=1798026487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
        b=iYtZnVj8003mykADjWg3xxsf3oqTnC2f1lHRnXMTbSkuFqCO/hJbit0MdILhZqXxQZ
         AZPvN42NL2NHgb3hFIpFt3uX9db3cQFORZRxIGgl5aif4sizSViBVbE7gokDv4fOt+FC
         ltrQjZJYac5qlLizaLwU+t5zr3KRu+3miEKH4CqbfLNTwoE+CKl5eqPQgQpXBYZ5SLsP
         OfNZ+8XC2zLVclYF/00gnTRIH+WuEbDqulN3ku5wu4O/88BGQSo75i6pW7CZG/RrmXWv
         m1Pfxt0Krm8NkcY7YzkXqgB6W+8YzfyXEaLmUe3n0r4QCj0Xv5kf1/jsKL7THKeF7smq
         I7qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421687; x=1798026487;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
        b=an15EUh/gZtMbjeqwJYX4CSe0X+tzaXleVlIIwYLzCMTbWWt12AdbNzB8uVd5TTD7m
         ZhyvC4trDDLzhu5mCqChDOLhemmXhQMxD4G5AWfA5Gn+XQUu+4Ulos/uDtlcxMsxvXR/
         5IBy2DMjUeg5qKNFOotYUKycIWoi5Ut61LRu5/L2xKadF7kwi/Gi/LYRtDZ7+qghwRls
         5gpithvwspDD1dVojjFWnH5MbclnPYL/Qp4zYntePL82oSV7XKH23yGDs6oDJQu8yxpR
         Alob4wcvil2MVP1jaRCOvrCFMHiI096L4lL90PiudETiThpPismwUFpXCLPBqIQ6T4Sf
         B5Jw==
X-Forwarded-Encrypted: i=1; AL+hErHFLzjetBhtxZboASkXoHxNgLUABLgDiYXSMO56931FadxKE55TJXePQ6/IQ0pJ28Pyg4PuwSAtqqfjJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHCRRlVWk8mb9InzKVh4MpjH2pWMtAnv/6Vx2VQjHD078Q2ud74
	WoJlmqCesoYD/pNbxqP4BqF9NfeFeBnHvzz8JlvwepYky38auk4POc5qcMYzsh+sHH9M3JDLvY+
	E1ON2JAgMefY6WGS5PnRRsyblb49VuAO3xyZqzEEvWGNtG//2pVQhlxR5OH5AH2okBQ==
X-Gm-Gg: AZFdTZfbUtzVzs0VdCFjykNAxd1RyUwMS8xDKzAdeY81Cro0zT5VCwTH9mAIEGuoV6x
	uTZHn3Ksu2MWte5nq5jsKbmNEc1q1wcTuVmUKaflOO9Dz6oGDqdatnLbb5bnMe7WCE9B2Cbj0ke
	wTGvMK+/SpS6jGnSkA7YWG7OmgMfJmOf2XqrgWbFj3qLZLoVasvSRNIcRfduLHV4jUHxn50WFvP
	2eFZXkjyjMp3xbH7DbbRwebdFcp7/o1LE5Z9zqlWEZWVpyYAoQMa0YVwCB7aJ+AVfTO8WszDvoJ
	Q+m/dsJdXuyqYKkcaR3gANS8ATpFJ/AOP+MDP47lOFvGangy5pQqdUcK1fWk14OSWOrJxROJfZr
	Ld7d4HcaH2gTQy65XYX1WlxfwLVAK2RbCyw93H7Xdz61BEKoAPtVv5zpFaYoj31MEvD9ygYmQ3B
	n5rsshpg==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr55039881cf.5.1797421686921;
        Wed, 16 Dec 2026 03:48:06 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr55039341cf.5.1797421686346;
        Wed, 16 Dec 2026 03:48:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm73179466b.12.2026.12.16.03.48.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:48:05 -0800 (PST)
Message-ID: <66b06433-3463-4630-af91-db5ec9cc4bd4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:48:03 +0100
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
Subject: Re: [PATCH v2 07/10] media: qcom: cam-icc: add the SA8775P data
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        bod@kernel.org, linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2Owh464J24oQMxxjTy2Cg4fxKiqeeKGs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX/gYtqMEp7Cae
 iWNrEAH26+ZFjDngUTllFLfUIdbM2i1UjzEahxvPihDV3yVDquNoHxKS2n0E80rmtwGSRtcpEUM
 D2vzusvUpNvg/wWARji1t+KZgwIgtOI=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b227a78 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=QK44UmQ26xBUvoXE8iQA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX6Vud3bnZh2Ef
 8PK8wul88mBS/EOC0pFJjBx5mgVlTxwkvc8iW/2YflDSF8Kc5NbXQTKKeRV25HsWcjDL/N6ueOY
 93SRzUgkSisiDZZGbTsZw5nMbl6vUatJomDOjl20MfRd9gVvJhWPaKrcCpwth/sMJNBeA5bGGoS
 zbvrj5MDWeNwrT/uUkWPeaoCHf+5ztsc4nw611/dV2YwrL5YZ+u6GMBHvY380fzi8BskCUPBZcv
 iwwUogx9m/Igy4P2sWyR+l5+QwCpnT8t8o6+E0gHe0Sssd1WeR368l+eSoTU3uG23rh/RKiwXbx
 5LemXRemL3lEaJ0ixuo+qAUCXmhmVNd6JC0ShXqqj0f8srQOJN7O4vzeIxQ/aQLMINwou74L0VU
 QPUqh3AxKyGiAShfro0kTjEs4AKZEy1nVMKlXU8Kkla6gR5GnRrpUAepJdfaTd0pjUtaqbRRM0V
 pQE1hQjvTFZjqUJ3TgA==
X-Proofpoint-ORIG-GUID: 2Owh464J24oQMxxjTy2Cg4fxKiqeeKGs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/4/26 8:53 AM, Atanas Filipov wrote:
> Add the SA8775P camera NoC nodes, MMCX and MXC rails, static QoS
> settings and error interrupt sources. The port list, the rail levels
> and the QoS values are taken from the downstream camera driver of this
> SoC.

[...]


> +#define SA8775P_RT0		0x6200
> +#define SA8775P_RT1		0x6400
> +#define SA8775P_RT2		0x6600
> +#define SA8775P_NRT0		0x5c00
> +#define SA8775P_NRT1		0x5e00
> +#define SA8775P_NRT2		0x6000

I think it makes more sense to keep them sorted by address

Let's also match the names - 0x5e00 is NRT_1_NIU_SWID etc.

Konrad
