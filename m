Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913134;
	b=o4RPQnxKdccCSJOEUtVJ+NCFA77LEzxGfDR/7hDWz8YLASbiTM42mxuCkD8qT6yIJNGY
	 oNQkA02pO+ygZxUZDr03Qjv/Z+bmdztZ70dV6OP7zJqwxDpUfpjFdn7cC6OoZ1dj5xJAf
	 DN5OOiacxAVYgCtyUTBtquzWAlrnpUNY2Opv8CEggZ7s27Yzf57WD/VNwjs1+7K/qGh46
	 prTyeG9XEecAu+BqqECoY3nrRawdP1IUL81psLK5m/F3afqjJFWTT+OhBRfXus5Ed2Ndv
	 rS8jGgjIzIrl5l+bJmpp3g7nzUcgXdcaUUeEXygqFWt+G8yUdViGqJgKzSlSDajDmFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=;
	b=pnJBz8JvzzaSE0coGAtb/JD12jazZbJoj3Rg2/MmkGGckvyC25qv619sVpqjIshlPxV6
	 mbFdNS/DR7Yijg1vy1p32N166qBDQBichEw3/8wqavhaLkCLInqwNs11G7gLMZ2udDphX
	 vI6t12xlWLLXA1GU9qqaW+/JeISaq34op2OWHS1GW2TPdcm4LjoESlcxeCQ5DLiexthjQ
	 B+y4LaYMLaGXfLvGVQrj4aWek8nWk1CECXf/tM4xpWEPidUY2taEnNWBTLI39RXOURxpc
	 xnDACLzYgwWj6dCpsiaLxRkFT2ZGUXjnPxiPH5DTwrp9eFI72c6UQ/f6F0z760xVflQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AKoHJI//";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2H75flq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83FE606A31A
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D83FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKoHJI//;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2H75flq
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACxpkq3900625
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:32:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=; b=AKoHJI//ix7l6juW
	11GCWF2Wl5hB15b9Xp2NvQtWXO0Lq1YXlv7rNMGYqP2pZq7PxmouMP35uL/yhZV1
	Wx2VZq1i+PapzVfiv6z7rO2WEFKCBear8dyIXamZfxGQvZBCZzSspNcFP/qOu3mk
	yAme3VtjDqbv+N58Aj69an4+DSHAaDCvmdXA5RGIlnM6+gS1+PaNzL1M93ohxp3m
	I6lH4aJLvVcjh/e+XHddKC4q6ohFn7IkHlvYeofkHPFeexcVAWRDJhptdaFc4CpF
	LsuvFwbine5tnYfJ9hCvn4rXf/+bKnEy1nfcuSAWHDw7Inr5RG6hHq9UKisi6ReT
	yFdsdA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjhk5r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:32:12 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b3b7d66416so26792817b3.3
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 06:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796913132; x=1797517932; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=;
        b=R2H75flqJ0HfypwMVuphaIpTa49WIhZIlFBTI/tBQL+pZ2epxvDssJbhO7vIEUtein
         ivrdR/1DkX8wN8WsAc6+QGpwSzZk1d74ukZ2tIo07i3r+hRPOG06cM37vmBBuHFaY+ND
         vHZOwEHU4dxVj6xjNiCEoZoqwP5xY/ZlSzMCWQPf6IZ9qG+rhBDlg/GyFK1o6O9MFo9T
         tib2BKOFvJWH/VzgTjHLiMApm8Ik9XAfUwI7XanKB1akkEVcMthtd6JWLS2V84BvAQXj
         7fBZgBW0P7KKkCbmM202Tf0wOawHb+h4S5TrkHJbRbIBtlCoZ254xgdLR8J/VtsLXlrO
         tQow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913132; x=1797517932;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=;
        b=TiKcQCN3rYlOpQ+VCN0FU3yv46UE1LDKu1E0jX6+2m6sOgZ2quFVxYs2y2gdnmd5uJ
         GNtQqvkzzVFBwayxlVDjhyMHKQ6Xq6cFL4WBGwClfWZpPQPHGV+a9gaf6KZ7J+Qb647E
         8Ehay1K5W0BNqjnnZb/I7bFNbhK7bMzWHgoBqSXNtmQhjXlgusNZm3yz/y22JZCb8aTS
         Q9FqZRrFmIopqh8ecnLSKdg2UtWtyP7zBasHpLKnJXbsxf1edAI4DcE1GiUBmXyszXrz
         fsS2lhgydCDnt/68bFTVCfE5GtJdvTARsNKDWQiPj352n6WkLxYF9mxXoblzeIGTAEXS
         X03A==
X-Forwarded-Encrypted: i=1; AL+hErG1nuOURt6hjwki7XhuCj5gE8lHy+0D+Z8ALfqvOo/6r39b7eON+HX+yxG2NM0zdY0HC5TmkqY/pdIjJw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8xgPIxx/fL03KW99CFHG3pE6iT47D9FA5d9DQ33gP9bkWZ4MEf
	Xcr5acBBrWsDp6hJ40tSfqyYjmOHhCHna5mgthnKBJ0JTnOBy/uCBS/cTzt7VbJjJkdF52VC9kX
	Rny+6hPmG2my3bLUl/19Un3lSN1XgFzhvTvemO4fMDyLGTK5iO6njVrKO6wdPrR4Frw==
X-Gm-Gg: AZFdTZenu4fc1N2kV7p/UP1BRpQlPpWD+EKnpUa5+FzjMSRoNEu9ywwPVDAW97pdmed
	zN1yC8rD7J3+Tn72I9/qY+v8Ccgjh42mltYEIylW2VcAQkXpobhwG6Ruan2uem/N9qnuTcnDopQ
	H+WChEKC1JuKdvmTH315WpGPP/Yn3cV38E8HYIFhjkFfwf5XiECL+XBFbZguzpItviU6tT9DG9d
	Xc6BuY03khR4+XryEkTUJN11AXpyt0fLgxHmtvTyFH8uNjeUGifW5gxefVmRrDZs41JVdkDqERL
	acigZBCThamGHmusaR9ZFYH0lU8MybjPY/v+6JHpe8bQDU4VU8mlgGAv4kuER/Qf1+EPCvgackL
	yb0UjsULIDD3ooFhdmo4iWmcq7h4+6SNTzxKJDeTN29F6Tn/sAyrl6Kw9mVlpgz6Y/N/kU1STpk
	2bzke0Hc1B7uv5Bnr3Bqsr/m93B5AJfUymLa8rFLRuJBda
X-Received: by 2002:a05:690c:a58e:b0:8b3:7621:f691 with SMTP id 00721157ae682-8b735b13be6mr19974767b3.58.1796913132066;
        Thu, 10 Dec 2026 06:32:12 -0800 (PST)
X-Received: by 2002:a05:690c:a58e:b0:8b3:7621:f691 with SMTP id 00721157ae682-8b735b13be6mr19974527b3.58.1796913131410;
        Thu, 10 Dec 2026 06:32:11 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366bad39sm25261637b3.27.2026.12.10.06.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:32:10 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject:
 Re: [PATCH v6 1/3] dt-bindings: media: Add CAMSS device for Hawi and Maili
In-Reply-To: <20261203-hawi-camss-v6-1-6a30cc09a064@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
 <20261203-hawi-camss-v6-1-6a30cc09a064@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:32:09 -0000
Message-ID: <179691312918.54960.12189951133144770045@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-GUID: chOMJoldXRLGOnrvQ7bz2ZXPESCXvDnq
X-Proofpoint-ORIG-GUID: chOMJoldXRLGOnrvQ7bz2ZXPESCXvDnq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX5P7rRIt+H8c0
 rpVo+MpZeT7ojrt4ZUy2PrbZUN89+ciDTQ3RRFGZG5t3hR2ylTeAk8L0bIeR2u1jCQkIbSNVMKz
 kIZ6qDQZjmLmoiT5Cm9rg/3Iw1pwNvQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX2ItdhF9LvOnV
 1+tvvG4qBqJdclG1r36grT7yzPVOpGFhjOzf/+8U1jB+/a/x2WD68iPf9WxL0I+u3g6RuWRPjm2
 4B//j9h11S3VHY/KyYs1jlfSFYeJDYHQRBUpSZ/P89Ny0V9PGF1SFtgXDca+Hw2tcSmOQ41MblU
 ZIBpwRQf93oZaexLPuM4WkxLCet235zarmfmX5S10xbGYeO8aPfWpJ+BhEP1glzaB/X0i+PtFIT
 ZwN2dqLQyofDdFD3DxZ53Tv5KclJk/PlMl9L591WLnok8aHQbHyCUUl9fUiPkHxVZLldgq4fvH0
 q7VHlbHu39g8IHwX/BEoE8jXoyBPZ9cKKbkIfbNO5+ONihxjQqhR8ractGGK1MBDtchkLXaaWyy
 n99mRKm+wbH2nJG3NAFZ0Id7K2xjIPhUzH8py4WbBvLPPv5H9+8RIIeYfpRGRvXNouWMAT3zskn
 qBujcRkUbG3GXwHYyKQ==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1ab7ec cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c-OOIIv4HYnJOzxZ69UA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
[...]
> +            interrupts = <GIC_SPI 601 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 603 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 605 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 376 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 433 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 436 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 457 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 377 IRQ_TYPE_EDGE_RISING>;

These are the Kaanapali example's interrupts. On Hawi and Maili these
lines are ESPIs: GIC_ESPI 665, 667, 495, 669, 440, 497, 500, 521, 670
and 441, in the same order, which is what I used on the Maili MTP.
