Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596618;
	b=SwMkH1czS8eE0MKgTN0cbt9RGA64bBqox339LYuSRJUSv9QRnyIry0AbXsbepKsnz0B0
	 GdkrEET5eqJUhk6JrS0KuFwPPNoTcnDxzSO5UjlbRwfLePMOj0DvdDkXjscrtyjcIFI8X
	 aBsBSnxJOiSMZQKax4yxVxaYn0Mps09yfhcVfanFTkb06X/4Gr8egIi7RnJCnV/VVRVtj
	 sSYcFKofad99HnyQda46hbtme/0YO5ufZ5Lusw3RrZN97b6fKvV/cMS9S1RAUKUqk84S8
	 HiWsB61kabHEYEr+t+ansOmzQEY3uFLEMHSR0qDLUC56zzD8BKeMZOwg3PcybANUxSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
	b=RgaIzkcyFjoo5YaUIPuCoPcPV0EGYHO3y24wmA7phv3WwY6qkU3j0IBOkZcE+eSsTOWm
	 rVOQy7k3Z2qPWAWbJbTu+CYdFbh9qlN5Sk4XuwYpJMLNw+kT0kWrXsjiMyNW6VL/eVmrf
	 OOUDmqt9d/yq8UgF0q57Crj7czHgJvdIERzVKSebqVV8DnNyh+I3Daedhy2VFlp0hfZ89
	 /bE3u1150r6lz25BUMbNtH/Jll65w0wKdueRg12+14TcXynemuAk26OeW8KZVXBZoxniV
	 UqYBetvLYdjSEgD6lUCDpW/hppPCEj7QokQk2xonPUb+8arpyu+nfpXoelEpxbMpXVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CS6tn1nu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRyUwuwT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0DF606A339
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 12:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0DF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CS6tn1nu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRyUwuwT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmXD3460788
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 12:23:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=; b=CS6tn1nuLrYoeyyk
	oVpnduEHt9PLLimlBYmOgo39MxY8OJ0Z1YyjqzYbS16cAwK2UuwIWhkAUjX6ysmQ
	U6YbzPFz+jxyoxkSqS2BaAROtgZH5zMa8FPcWC8IYg9njYM50M/a+hEeVSJLXNep
	uXtzQakhaWLDKuaiA2GIVcqvfdgNATPlzlRfn4LjmbM4dmeeviDIiYQNYSB48CIr
	CA+Ez8GswQQEgVqck6DjNmcWWF01NrKIeLqbHYZNzEWcOd8AH7dmFdCyomB9zbXH
	VfcZ1wcJzS4a65pebxj4vTiozvgbQhSkKj2euoamY0NDtLUKLyx2AWmIJYQgJffr
	kVE2Eg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9ebb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 12:23:37 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92438876ce2so4018466d6.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 04:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596616; x=1798201416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
        b=KRyUwuwTd1KsI9PIlpC9EusEC7b6blEjhAL392jr3zHVUZrh0he4lBH2Xv18Yj59aG
         6HPdwndgBa5PWwwYUYuzsocgQ5pnBaoaldKiNnG9oe6Onj9nicosu7XOThVlkIugv9Tk
         fr5qAjy/B4se4nHetzHIYclys5sa6V0tm7N/eGqBO/8g9II2DU8P2MhydwWD2K83/oqQ
         7SgsCxhkYgnpawcnuB3i/oW+NlCsnKfUMgL3W3a87HEOoQA3yrj/2ZaWDiC2uRUC0dQ9
         a4/6zM9pX+wtMSWe/2iXqaElK8sy5RJaBxj3rF9SlrBRVO3mhQogm9FU8kL+hlgwuxmw
         ApMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596616; x=1798201416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
        b=TBoHvDx01yWkqjj4kfpOvaUo6I6uFlWKggm8kbiQmN3OoGZe8O3kytzsgsmMllieLZ
         dF12aZWpE+a5ob+JwEIo928HU00yWnccg8rWZ8RU4GLnmuhcwn7Il8CMcsKgSmPwKtLo
         0SM2dnxfQSK65WQerMer1zgdLZeOzKR5gCHZsa5LUVW2DCzigwBsVkfjwjPBBKcT+gq7
         Grb3HxdpyHyPUiA2Dt5VF0dP2s/xcW7Pp9W60f/0sMPUaPud5K9oekIjP0BH0A79CryF
         i7V/X1J4yWZi4e+LZRLD6yWdYiiqs2H/PtjBzmJOxiCRh8vs53fiFFbTyiU0lWxPqPlg
         rnPA==
X-Gm-Message-State: AB4q+uErNnEkBUYkTkz1UvC/TnNs5I5pOwA2P6ScuVVi6sIUd1RXvuyy
	m/8nmoyYbACPLVUQ2WXwKrxrCBW7DjtrGEtvsmZALRYiNDVGHGqVhNkq3//VnoxZoirAquoO5IS
	F2oUboM0kSeSHrWWGHzWGfjLkhJ0u4FxBw+PakyjZsLZ5yCF5lLsQfIkSIwQBi1TjI1RmN5UUVg
	==
X-Gm-Gg: AZFdTZe8eydkmknxZcEtlMKA0Es+DjoYHbUzdhcxwrWALeLU5awYVFrTfAZYaRh6Qq1
	ilLJxCjcitTg59iPSmYNzjWl2zTnGlE09xnkHFDD+qfGGaaI7FFTCjXdpOUBDIMQna4BRwCSV0p
	xD4VuVVeOgaxt/h7NVKqyimljdhhdnyWZsAVdWdYKSISX3tEU2KnuJLzE+xDU/FtKJBTTjANC0P
	Ln2tNWv8OcEYRp2BPG8V2gZPHhXaSYFCEdnTuTwnmfSLXZQC0UfmdbKINxOjVACGMZn/b3nZFOu
	WqGm/Aa3oEmhfWHOCwHX3tfgRZhIS8Kzx+Vl8nBQ357QughnCkKgXpW9UD0QqoltmqQ1CTotMAa
	iDB9VWcfOzeoSGqCwuWl3CAGqzaaU/ALUjOaFAjDBuJ2LWr+1ZocGK79Xp8oMp4yALg83pokEQ+
	pjPm2OHQ==
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr858637985a.2.1797596616519;
        Fri, 18 Dec 2026 04:23:36 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr858633585a.2.1797596616044;
        Fri, 18 Dec 2026 04:23:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e93546sm257995866b.26.2026.12.18.04.23.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:23:35 -0800 (PST)
Message-ID: <e90a7ff2-ca28-473d-b31d-b29a217b1b28@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:23:32 +0100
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
Subject: Re: [PATCH v14 8/9] arm64: dts: qcom: shikra: Add OPE node
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261106-camss-isp-ope-v14-0-49c426cd2715@oss.qualcomm.com>
 <20261106-camss-isp-ope-v14-8-49c426cd2715@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-camss-isp-ope-v14-8-49c426cd2715@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OZewb7GmyYgMvv_WbZStzACSGhcM0pFb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXxf7CKn80eAn6
 jnkIRwgI9+FsWsad9L+TL+d6Fh9E4W5hp8EeLICKShaUDS7yBXYCEvu1DSwd5oH6hbqqLfxO3qB
 q+rsoNs82VUUp4R4zzWYgaL4f8ajP+4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX5A+t3JDRqPSU
 GkLwqL6xugk3pnABU6+pQF1xAFdHYx1lBMzq9bGA2ioXACcnrZLPEWcQCGWzjZOkqoyqnbRXQl1
 humxS/uMS6aIdp9JmdPnYRuRskchYf9WWd/bJsdOfSYovVapUPCI7QXy57bb/ct4MKYorm4O09b
 UzyFG80nybvcb6eo3VDZJ+HAV9eyHMl5kZbQ/2Zn6B9AD1tLpOJr7fTIUEjvJag2QFxk2aujRTj
 xbvx3wNoEj4Hz7fCVJzijO4z6xdU/phNfH4thH7XXcV0q1PNY8H4oSIpC//quBTIJgZ1Gvt4u+J
 uGcumgbAa7zBqcApqVcCTPcvRKKHsl/vySvDoiS6uAdzMOaDpBRVSbTenMQNye3lnIi2PTeo2hI
 uSaQA3R36U+ZiDVZJqWwEwcqz+dYs6cTQj1pjHcjKplIIzgJVnNQM59jJe+jfByfzYh6aGlVXdZ
 ajyz70BguWxHR4SQVTw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2525c9 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=S8kDzppMmWJMqCPq1XIA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: OZewb7GmyYgMvv_WbZStzACSGhcM0pFb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180049

On 11/6/26 2:55 PM, Loic Poulain wrote:
> From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> 
> Add the Offline Processing Engine (OPE) device tree node for Shikra.
> The node describes the six register regions (cdm, top, qos, pipeline,
> bus_read, bus_write), clocks, interrupt, interconnects, IOMMU mappings,
> and OPP table.

[...]


> +			iommus = <&apps_smmu 0x600 0x0>,

This is the CDM stream

> +				 <&apps_smmu 0x620 0x0>,

This one is for OPE reads

> +				 <&apps_smmu 0x640 0x0>;

And this one is for OPE writes

And downstream limits the IOVA for OPE, TFE and CDM to

base=0x7400000 sz=0xd8c00000

do we need some sort of a limitation mechanism like iris is
now fighting for?

Konrad
