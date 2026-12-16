Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436456;
	b=NEtR84ql6SU8swAg7TsaVwTTY5o4G1XT2MJVDNRV8mh5TUY0qJzCLzZYuUqeoDX6ilKj
	 G88pZNhliDELlQICU+sMLVBCpKsypz7y+kj7W+ukL/OtxUJqZ5/5BExH8utnRJmA26GSM
	 Y97hxkgPbBASwecS7i32IO2pxlBZ4pHP5HyoiMiJrwjzBHMaUVOcpZ5uSXHUvTu8B2ujn
	 Kun2XnYZC5FlUTjo1YXgJDbMlR92F4WKX1DdXmZaMK6SFipCQ49kWAFCeE92Zc98jVAS6
	 o3+ghJUvwu59BDcGKV2nVd2U8lIN+sSoh+vKt1u+3vylSuqGBAgjYwvi7z23YBUSiGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436456;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=;
	b=1P/szBTx0bwKjANt1FBwjdEyUaWK1dDYKxQEEsf/5Q9+mH//yAacDaGvILxHMwrl0JhP
	 MTDFne3j+MdlzMrVzCI4E5lvOR0MxmP2ii0H15xDaCiUC/or/FXpz3kiBxwkrHKTOTYL+
	 3IetaBADHOS4mxyd8biAMhr3zUsui5/F91EWMru+VfWgwR3TWcFgrKVRM8/SoGF34CDT1
	 7c7+h9j1qxDYQIxVOS9kB3ckJO5Blc2jbO4AHuEjjYRo46F1IV7Z8mpngs9opSkvD/1TB
	 gY8DN2+379OhX/Xd/6uToUhlZh4ijuw6FPBRUq/l99AFFcCwYs+q7z/HScaZjf2sfFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QolMJ8t1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvYznmJx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0FA606A321
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D0FA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QolMJ8t1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvYznmJx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpPxq4076773
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:54:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=; b=QolMJ8t1nCDJ3Dm9
	HPrmL0E68jxsf2cH3DruZev8eU4bBhprIYP7K92ihpiV/m1cAlMhXv920IqXQlVo
	M9zgtl8S7RWAAOR9JvJnWjvjcKiH4EAGjwXsIbeiJxLEsjGfCeKK1xJDlj1Y8wPD
	AxzCBOjMFkS12Scrm4MXKUa0cuhyqnYUm9SRDrJ1wxkACRChwqFqwefaJBj9DYUD
	6D9atsd+y2h9eLEUO/euQu/ktykCisfX/PmRBTF4ONVyggO1wwH+u3ozZEwXP1Wr
	KfIScXJvshld8a9QucwiGTSNixixQHbiniQq37E9w/lWL/AgLokhxaukrOndm8Pq
	NGaf8g==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7ur8e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:54:14 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a17ec1fadeso42405241.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 07:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797436454; x=1798041254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=;
        b=KvYznmJxs051OfqF0Lwq1eT1n/NWny3Af7rcsBfNlFtfoQjtx9lQypdI5XN2nanuv2
         vfgMgkzG0xdVJYmPiWfY0dEPakvYk/K/O9H1bhFOvooSxy4UBOVX+FD5wDyj9rzgUrQE
         T086oJ7gbMMuHpSdyVRkOFUtdGMB30SjTKFQ4Cz9KRMzPgW4gwPUXI3NQA06H0LSDSib
         WyHqdsxJuPwjheiHpf80a2S2STGv/n+L/NWq6Wzf5rXFj0lXYUjheYW9XQ4Lusshixu1
         PceHeqtYv7F63M7p1GRYWmz5kyyYT+1hbvv2iuo4LfmykGo1ymN+hWGQFhqE2PHAE7/a
         xN9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436454; x=1798041254;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Te4YmnQsOIgjIytoMZ2MUHZfaWWCFa2mcBIeAPGIrPI=;
        b=t8IJF9sW4FLPcJIraH1B2T1WoopCKGeSPkXTDZ/95boRD2nEFEXw7l9s3Zk+Oaa6TQ
         PchEk9VT9fj/LZC98+9neF39wZU+gz5kW8YmNRbyBsmV33DJYWcPX53eOduCxFdal2Tp
         lbljFlYDx5P2UCBWKLvr+iBkHvalmXYfLHL8rMlO7GYM054VYb/s43PThlLbRymBAVyv
         jJxac9WtNILLeg7YPLed2/6LuGvA28u7J9nl33lf5D6AYBPcOyF9TbCK6zJ1nm8dvwJi
         y+QxWJLDNm9RI+aAoIHGL67u9+D9MVFqCpYU1/GQ3l3HSp04YkAOooGKxgE0XECTf6Ti
         ZKAw==
X-Forwarded-Encrypted: i=1; AL+hErGvYd4mdJpSvgOql1qiPnGVbp2knPRjajxWGjuClCR8TzEM74GjboMgrnTqbRw5vcBh6CLjxFy+mrK32g==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5DVqn6so4gd1PXEd9Iodl59wGzVkyzPzS7CpuHONa3B/jFuTa
	sNmAFsuJCTJR/uS9Ab4j43N1KrtjTuwXYJCMHTRBqCqO4X9v0BZhd+suaZJVM7T0Y20H3ymyTYW
	Ls4kM5OrpW8sHbEU6TONERKXpUnKD8b6jEbLEQDsPiQXGQFrkkJ0ol4yl4GQIropQag==
X-Gm-Gg: AZFdTZelkOxs15SuQi39g49WuO6RAnK3URndK+NFs5ezycsB5KVQNT8Zfrxm1E9ivT5
	tLbZg2Ta3nN0KnMuNiZBxlxgkEuaY412K+7iQFp8D2+GLnntMKlGKc7djm7GlB6Qtr52dW9r36N
	h3j3zYG6C1657cQxrMIwf1YwyTIa+5+xr7RqOaWCtBWTSYjFDSm5aE7Dz9+ZuNK7ITgikX1QWJD
	DWUUD7+kpIMKlMosNc4AosmaNPSQHCslSY47WSEap2IJeAtBaeFWIqJ45aa0OSr0tx12wXmXykU
	IzMzXU/l4lynUmENDRnEpGiv6HN7Ag3xY0XzrYh27NDOw9tVRSc6eL1uBa9hhVBXRQmjb5dsNE3
	b2BVBc1YQ+bz6JfkqwbTzRvX0c6zAakozCHLrk5dS48fmtdj2aj/mK0D0u6D5dUYxPBS+JDljOv
	KyZ+jhQQ==
X-Received: by 2002:a05:6102:8544:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dbd01f2046mr1432732137.3.1797436454268;
        Wed, 16 Dec 2026 07:54:14 -0800 (PST)
X-Received: by 2002:a05:6102:8544:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dbd01f2046mr1432716137.3.1797436453696;
        Wed, 16 Dec 2026 07:54:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805651f22sm2038310a12.8.2026.12.16.07.54.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:54:12 -0800 (PST)
Message-ID: <8457878d-c714-467d-9dc8-5874f2161fcf@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:54:10 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sc8180x: add Iris video codec node
To: robertijtsma@gmail.com, Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX0UvZmsMq4bKw
 RDFiIxdwWJPnDBl4oYs/50W7AI7U34db2FuFc6RTysNddmcPDEFKb4Ex86H1KW3ebSYxOvhqnc8
 EWw3WEjL84YECCZrnwBJSq0BA6DKmRIeaENdubvrJScphi4rQ9tfsebZsGQH5biIRHMEBfZ1TP7
 L4sZAvIzcEWsyD2c6651LUcQ83uY7GUs6iLg+vPex4GguYS9Uo5zD8n7LELP6cQTwxvIgKtDU24
 vfbhqtCV2KX/wwixyEFXFagnzb6KTfx82ql1y6ul1C0U6OB0rfJqr/GDScUoeWgqq1VpSFBiR5n
 hiFMFPaICEVl88TpNKW8dpsANbiH1ygR0L1Q/KxdGBytYCXp9Dv8X/MpgVq9R/fFsAQX1oZiuRf
 Z1Q5gReRutv5mtUSkdOC76lhrNsJkAjN/RR6EpVEprQBtcYWH+6d/+mOrL2UV6N6vf3VkPC0Dwe
 VwStuwAPc6EeWASRetg==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22b426 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=3D_ubbPd19lvo0P7JR4A:9
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX12nJVUALAF5v
 yv2aeyOQ/4LB/WuWGvJFb5T3IifH6AydogBTk7K/hnG6vr7zVr8LYYhlpU22cW5gAidClxzTqv1
 0L60qaSsVALeqfkCiSTUj9/k7uemPxI=
X-Proofpoint-ORIG-GUID: 5Wg1JtNgVLl4QsitHhRPu5eSH0dhd0l_
X-Proofpoint-GUID: 5Wg1JtNgVLl4QsitHhRPu5eSH0dhd0l_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160063

On 12/7/26 7:58 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the Iris 1 (VPU 1.0) video encode/decode accelerator node at
> 0x0aa00000 on SC8180X, wired to videocc, gcc, rpmhpd (MX and MMCX OPP
> table spanning 200..533 MHz), interconnects, and apps_smmu (SIDs 0x2300
> and 0x2340).
> 
> Leave the node disabled by default so board device trees can supply
> their board-specific PIL memory-region and signed firmware-name.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Because of some hardware.. specifics.. you'll need to incorporate
the following:

https://lore.kernel.org/linux-arm-msm/20261120-vpu_iommu_iova_handling-v7-0-25a771235a7f@oss.qualcomm.com/

but unfortunately this also means we can't take this patch before
and its dependencies land

Konrad
