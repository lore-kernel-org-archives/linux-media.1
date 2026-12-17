Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535274;
	b=nE7vshQnUkIzqXHJBj8ccEZrTslQXUe8GwLQltKnDLfg3y9deQOosEMzuHrMuCEROAw7
	 x3yD+Fztw5VhxAyYs3qkiSR7nLTZAkQZDuMNhzG5JXbSMihVIa1rRbI4F5GSWaGSrmxGo
	 qpJb2VDNWTUuIdP9LBsq/bqtLQWmdxRmXUpuLbDH2sdHqq4ILLvJdB4Mlm9ZRht2kKPeh
	 AdvSOt3/K8xDq/sG4AiqY1IjbeieSv1fQtK+E8yP22ofnq8v2V6hru86hjNgyG6Hct11l
	 D8+h0K60IJeAQjWBgLqskrBs75nAKx6d4nn7P4dmgKgwcFJQb4Btu36IUFXL5rRtmhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qmU0v4F+motVK3EzA+XCKnCyyP5bbzxx2B4R6aPa1MM=;
	b=q7lDVIjMxa2t2S3ayofz2l2TubcL+YqhTot5IAnUU0LLUiJI62cU6sqoZDucCqI591f6
	 /aX6HZqoiDlcrO/c0l0SUtUnIMjE/gqJr+DXr6Cfi/SmbV+lcH1SIpZRPW/MLSf0JU+Y6
	 vkBMM0KNtOAVVKjcq5EM2FNbLi09jXY/M9nGLwmTdZ5rWzpBovvLlBj48TVxOPq4vMhVr
	 01SeqR8HbtSqr06H9REg5vBa8MUGrXSy75UD8UHAtgam2qxOessheB28pB2gnrXrg//iw
	 Rf2916xzevEN5eFVGGybJqto6op5HP0cfJdBqpD0FZ7oUjdusSiv34INGELcCbdp0dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itJNFXCS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ACtGl/sp";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12F5606A33D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 19:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B12F5606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itJNFXCS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ACtGl/sp
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8TmX2100958
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 19:21:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qmU0v4F+motVK3EzA+XCKnCy
	yP5bbzxx2B4R6aPa1MM=; b=itJNFXCSnMBJ03NRaUNq/3k//b3604y8YnuX5C7P
	p+cLNgZne54fe3vOr22Th1INKP+tMqXdj6aR9FnZRqmBJ8DCsnCFQuVy2jpJRfqU
	HEXwQ977ad0YSgQnskQp1LKpU0oIdsE12B1M+0RgSyZ2FXyFrVloCPgdrUZtFZHy
	fe4ErlgzqYToyN1eaLWwZTGZ8oWIJxAaH2hjVckrtOLGbjuLuXPsjnn2Dq1dEaMJ
	bScJSYUDTIAiMT7ygAUezKaPI9KzW3DteZTz1xu1CTMw00mc0Iqb86B5sFRsAGMc
	Z6Dd6Y/zYqVrJZI0MThkIfQsEr1cUaHk6dlMtgbOe1///Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvejgce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 19:21:12 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9308eafb465so280503285a.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 11:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797535270; x=1798140070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qmU0v4F+motVK3EzA+XCKnCyyP5bbzxx2B4R6aPa1MM=;
        b=ACtGl/sp3KyLcPlasH1eGTAJ1zj84Q4Gb0nWF8NMaddLB6TMYvR4/VI0qwNwQKuUiC
         BYSvOIHGxRSaEz84a/LhzsQq7O0HUuDbt3sPNimQdWdkrZvHvkLZQWr/FdrtLVU2NYnp
         aLHj1d1XJ8JUpP5oVD3spd3c17n1VVSLFlmHD5KrmZi3Y+2JVYpoFt7BQiZaOIc86DPq
         x2ug7fcL31YjYBlTCpdRZgyqfK8FDI728RROuezdvu51YAik0H168yOgjg55KA88vRRi
         iNl/NUAJrYozfy177ZiuaKu75yHA/ZB/3wmkH0UWVW0RpDeP+XiwabVDboGBwHY/npB0
         STpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535270; x=1798140070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmU0v4F+motVK3EzA+XCKnCyyP5bbzxx2B4R6aPa1MM=;
        b=L9jdx+S3msgEqiZCikxCb3CEMzP8Wxc4zYIFnT40Mty/OkWeDqHd6d5UbYzAbb19hV
         YWgyBBjgMX5JbtflxCg/6fbtZsidZdv2zzCLJJ6zuyl5ZSskgdm7NUHgT7s3OIQstKOp
         EZrkG+QDC42ILOLu0j5LDWJAC9+pcyqAZqsoQ4LiJJpXDC2ffBa1VwebLVA92WPTc7kI
         6XPeGvr3oxxY9oc4GCwJNDf4hb6eB4zHi9hlJWN47S8BjPhbpuH0IaoY3+LVvSRT7jkF
         WU2HE76TO7wHbEy4zw2Fc9RBOyyo9+J9wlK20jHdtBNuicYHzl8YOuzbbouRUBA+Sw9n
         +xIw==
X-Forwarded-Encrypted: i=1; AL+hErGnGBAtfd70zUpgX3k9o01Go2k1pJlAAJsXKnaOWTUuycM7dX7HW+5N241Hqxi6Mj5yiuHTtHu/mkf85w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFneSaDn7hXfu90ltbqUqozaoffd5/Ww7rWYaAIz6G7JQjt+dpe
	1IbNEiZYvJQ6tfsIUI+383+OPCro+EZuLBbuqNhBeHvuzc31TxXnGP867NHhYgYcp5+GM6p9k0C
	sZQxecidy3CXBc6gAca4pVi8GFUWhp8okyWNPhgoMJjPbhTgMzNpdlo27XpcvPeqhaKZDI8bZXw
	==
X-Gm-Gg: AZFdTZeyhYSicY/J7ZNT7R4RtMw6WXvpUWXhgH/ptC+SPqPsStrB0186fLy/f/BK+kN
	GGc+aqzuJ8242a2EsK9Pkr4933Af5vQrdXRiXDpO5vQraeVTilJcnsXdGY7aXi3SAv6BNWUAa8t
	u/GI8ff5Ceav28FjcAgnYO8fWFA3UJcKFn7NCZtH1UJpTd7bNOVO7dTDTICfsP/+OUnwn+mibtX
	FzXMguydvzskuiLRbRDh3lXgMuG58eYeyVXcv5nSmMV76pDlMjPPnzMNbE9TvtiFaiUvsnDXEr0
	uIRtkdXIUmZEd7sOOBWN8m+QbWHUJ4oA7ptUVtJJ6NmHVjThrhtskZRyNjClc32Tem7kgA1iGg1
	wSJJDUE86AZA6uPx2nFIHDhXzScweld9PSis3c2KUyAux6Li6SknvUvPUDNwsjlDG+P4K1F4ced
	xcrCEswDEIj2RjzoB8kxKW2un0HZovpkquAV55z/A5pqn/Mlye7u/w8RMJwOZr+IpjsKmoz3Yx
X-Received: by 2002:a05:620a:2808:b0:94c:9233:ed53 with SMTP id af79cd13be357-94f0f7fbadcmr558698585a.3.1797535270134;
        Thu, 17 Dec 2026 11:21:10 -0800 (PST)
X-Received: by 2002:a05:620a:2808:b0:94c:9233:ed53 with SMTP id af79cd13be357-94f0f7fbadcmr558689885a.3.1797535269465;
        Thu, 17 Dec 2026 11:21:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043e108sm1934599e87.77.2026.12.17.11.21.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:21:08 -0800 (PST)
Date: Thu, 17 Dec 2026 21:21:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sc8180x: add Iris video codec node
Message-ID: <w7sl75ydo6clel76mijfj2dgraru5eldx5cukilpi67p3edc4j@yhp7dshvzuab>
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfX6oP6INVZJ0ah
 u6WKPNhCWA7uqhBj/wxdYvMeGySuou33q0rNDmhzizdkv0GdsHUnG9c+E8otXqXX/gnFLAF+gDS
 r8nlTyWdqdu6+Q6pPGBbh4ZHTJejEao=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfX4iq9jrr94a2z
 6Fqb7DHxYKyMrcST4ZZ8yqok3MRr56i6uiDwkYneVgrfqF9f83yU9bTDq3gBQ+erUi/xRb7OfhA
 g9RKaS4qkeGbEVhSpSdsbalwJj3eeJ1umhQW39q3ivAApMvPpPtutdw8/thWGnzrmsgf6XkB76Z
 4/1lEkovGAC3nKwS2ZoVMv55k0wml0OJkRSwuF6zUZi7YcHr5DOqj6QsARxeOG5OW2DD6vcLz6S
 qaGNUucZ/jy/TecLnBNZvDhLhXl4mLHHbjJW80t+6A7tB15fakELgaaG73SnTmuZ1EA3Vt2Kkie
 FBGPSZt72gM2UMOo7O5sJNeQ2UTJeMloXMKAFPmld2j1UrB4n/PRzKtmMthVZ8Dn9jVHPqXEKqT
 ZAz6yrr0tVhbmkovmwly2vJACYKm0kmKucMsMZqRXywu2oOhndTytKrQoX5hJazsOhnwoIxnuxT
 DeroqCu+Hh49g2wcHhw==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b243628 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8
 a=5LAVbCyrXFFUw5ozb9MA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: Md-KRENfYu0m8fiAV5qzg3MZh1fARCcO
X-Proofpoint-ORIG-GUID: Md-KRENfYu0m8fiAV5qzg3MZh1fARCcO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170077

On Mon, Dec 07, 2026 at 07:58:49PM +0100, Robert Ijtsma wrote:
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
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 86 +++++++++++++++++++++++++++++++++++
>  1 file changed, 86 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> index a85e3211958d..7d18b430fb5f 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2943,6 +2943,92 @@ usb_sec_dwc3_ss: endpoint {
>  			};
>  		};
>  
> +		iris: video-codec@aa00000 {
> +			compatible = "qcom,sc8180x-iris", "qcom,sm8150-iris";
> +			reg = <0 0x0aa00000 0 0x100000>;

0x0 instead of just 0. The rest LGTM (modulo what Konrad wrote).

> +			interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
> +

-- 
With best wishes
Dmitry
