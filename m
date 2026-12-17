Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535374;
	b=FuWd5LGYX5C3CnyL/l1trbpE8LhJY1iOXkIsWCvPW6HnURBbs8yBdBCeU4/VO/5Hw4bC
	 YSmWrgS+oIfWDx4TTsz0VSO/lKiTDwB6u8ll5m4VZYsesQqL2IPpEcpVk8tGN+qdkXvpO
	 AeELaqzWXB9tqOabOepn466bO7TB8ieLCfj1bUr0nhLE5oyMNpgR0QxIEz+FVW4mIVx8R
	 miGY4GDTVfqk3REuEg311xhFj8k3SDLvwFgpIXo9oSQBp/B18qzfWYMZPnpmjxWIh57lA
	 hVPnlMCRKu/9q4EiJUTbcxL+e3M7XwtjyELI/URG8WreACbPgfY0gwOjolTsPG+eWIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1RBS49PlerkMKYPzh+hjrkvP8uCqMEKHLYs8XwL2w0c=;
	b=cP7ihiOHF72sh20Z3mUFzrdNDl6Ft2kKC0idbulfVnyBF2IYA/9Zia6vBScdWRyYc/Mj
	 GGQkWmlPE9dsVcy57/CaME+E0KL4hH5ozyfzJ2n7RYKeLIfIitgIOcuLaBCcY/HNeJtJu
	 X+e/ZfeD9Y8u+HIPK/+licD3LJufp02M9kObkEuOe+nmf6dqCjz6G+H3dtW2AlNI4Wnbi
	 WpRAjZd4KsRVlDZuT9NaGlaxFovWZ/L8aK0+CFPc2JDIsx1cJ3x2/V99K/2y3Q/wZNjiT
	 N1hHiekyMjOl3/cZGh9q9OlG+RvM62ET0ZC23Taqwue9Dmhb/Wkiwobi7un8Mnc+FRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPT5lWDa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bKI5/zb1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D74606A323
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 19:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D74606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPT5lWDa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKI5/zb1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHHMDBx1264188
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 19:22:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1RBS49PlerkMKYPzh+hjrkvP
	8uCqMEKHLYs8XwL2w0c=; b=GPT5lWDaseAfzQEjnwuBRHE9hmypMBZse3yRDQQA
	fjNu6w2Ex4XkzRquYPLPGjWWe2XoCkMJWH50zs+sLrp1YjY8+QzWO8a8uumyjbb4
	AHbNFmYPjRxOyCSfK/M3/Ovkamccb8FqDfzVsCZ1tZV8s2iynovHaNm6RqBfqK+P
	UNRry7UKbb8RMNNadi0P4UydBcztStNTfj2WIaMKtfn/qgD58YHOcWgNWBkM9S5x
	YY6idTncjDrWYTfsroqwmp8sKwogsCG0Bi0zgOGE9lJ8k23CDcOfWg0VTyHD2Pgp
	9TODjWQ0hSlqqZEBU8ArXSHoSOwj8Zopi5B9GbzatRp7Dg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm310hek-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 19:22:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b03c45677so216880585a.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 11:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797535372; x=1798140172; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1RBS49PlerkMKYPzh+hjrkvP8uCqMEKHLYs8XwL2w0c=;
        b=bKI5/zb1EQW/85aRSfR8UCbidIi72OCUnR0VkA2Nr2gBQacmdZ9xQzNwaFsFRJmNz2
         qwfGxIAidFKSDRPObmR7JGfuIXjPh0ENcIZw1chY5OoGr09+CLmxwI+i7OnmQHbXrdaw
         8yVRCrlDTGf8bEjpo/XKhq79eEkN+nh/nAOUFaxM/bM5h9SH7X7GXc4EI7pXX5RcKJYb
         J1MN2zEvwtbFBqnNyVACGtJgF5COEqojs45x8jCBOdoFcD8HrRivWbDo7tznVsOcj3xq
         vwID0Uxj0KQtqrDG6nah/SaZ6R0Xx1HXgF8Dmix3bxaIb8DEym0YIPZczJrRDVCHtn9+
         Y7mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535372; x=1798140172;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RBS49PlerkMKYPzh+hjrkvP8uCqMEKHLYs8XwL2w0c=;
        b=sawZD++Gg86utYLvOccepaN4EKhDRzE8XV0BPQjl/9NlLcx2efRdBnHYbnWg+j1h7T
         zVMAOSeHE8xQ+N82agRNuuqpqxtWz9L3Gonvm0r3/Lk4y9avongbYYC86FdI/oEkdaOm
         Y3uPdsO6OBGQ/QcN4vGUCe31A9GMXr1o4bxO756kx9uBHI/j2wLJkzh+pxzoAmvJ8szz
         omMd2NYwqy37E3VhhueWnY+/iwejoWdOjKGVzmTBW8ehFb6htyfcZW2lggZ1n1uhFTme
         OX5NbLQiv0W++YVQP2I5YiG2rHTV7xwxFctcwFNo7YNkVFOpMs/9Vm+XilJhefmBzucQ
         0bhA==
X-Forwarded-Encrypted: i=1; AL+hErGqLoRp2bes8wMOicK3xVt6DNY5wwTEQY5o81sqlBlnoxQxGKh1GGQKNIqyP5MEFpPRx9OdUL5dm24SdA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNNp3MSIXxeRdTDNd2vzbRqhvok6vDJl/rtaOSejmL2tqM77PP
	2Vn551Vo0b9K7uRsZPCULEzBILD8/P0X6b/Uyll988489Gbtd2nXX7zZMv/y1XYD+pHwUWdWZ+o
	l7ShSnGHuUhYMV46AaVJ2RSlKJB5HvvviIMb8/5tQXGzOKgnjZP4869R11IMwBqwWeg==
X-Gm-Gg: AZFdTZdeSdrEsGg8WnACDETS/tuyq/sfkU8BLnUXezzlZCdrO4v5qHS6F6OOZuq1y8j
	Y+ZHisxvsMLbVFAglywjnlge/G9YVHvObnr58Gq5Z9QJ08VzyD1CfEBeH71dOLwHuIePnbhn1E5
	eHFFIZED13VdD64ANoqh7CIsXp0BDSL2zkX8Z/9oEtA2jze9PmMjUyvQN2mFYry6rUPgNb3be1P
	A9x/MKqDpEtcVcID12+FvTevrblcU8eGxzS3Aj6J1ywCjccj2eRJopvcqzur76jmOBfdERDPIP/
	JmoiViRXXI/neDkI0+BJsegV2x3RzNWLIHP8U0EsY0DiJy3w8h2oaG+bBukGPDc8ccWNsTihXZM
	D/EA60o5gSEatHinu//YJArh1Xa7UYygM+4meTWYz0tn4caa4e02D/dPp5KfrN28Oud+d7baxAS
	uUS8mWwXyqHeNlPPhQa1BcZD7yPQFOT8B9E/y/qW4N9WU2qfIapoOMVcEBHmkD7k7XC5tQnCMy
X-Received: by 2002:a05:620a:398c:b0:94c:9cc1:df3f with SMTP id af79cd13be357-94f11622943mr386979985a.25.1797535371877;
        Thu, 17 Dec 2026 11:22:51 -0800 (PST)
X-Received: by 2002:a05:620a:398c:b0:94c:9cc1:df3f with SMTP id af79cd13be357-94f11622943mr386974385a.25.1797535371397;
        Thu, 17 Dec 2026 11:22:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040ca62sm1914927e87.53.2026.12.17.11.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:22:49 -0800 (PST)
Date: Thu, 17 Dec 2026 21:22:46 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
Cc: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        vikash.garodia@oss.qualcomm.com, abelvesa@kernel.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 35/36] arm64: dts: qcom: glymur-crd: Enable AV1E video
 encoder
Message-ID: <usszm5ljs2ueccstsk3d3r4ojs3gtpwplolvsjbqmajmz6qfff@d3nuefj4azk3>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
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
In-Reply-To: <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfXzieeJAblxSPs
 sMEP0H0sCK6b2EILyzv77VDHM6FzHINcjSa2Q3I4LgQFndB8k2Q5Bwnx+CiWShTU5jvIpDOadox
 B8OuX5cGzqZ1JmdHYIwOyhxNYhqwxGM=
X-Proofpoint-GUID: 6wcFXSUN54yiZH1AQogiKeM_cxKRct5D
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24368c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=COfFiGo_tbYmUevP0K8A:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfX+uxO2VSoCAx7
 cdC9hmzqrn0OhLI2ZYCUrDw4oSZ05m2BYodgcdQ3uqba4tfLx94px40SrGf2g27h7gi3nCILrkg
 nKe88uPusUA5uh+v0AsjLohVnx2ZiXFh9PWZqnuTA5ggAhkrS2tCXMdLLxcQ3flQgvgQbu0qrVX
 I63NIM/93sO9YbbGsEc4y/H4WTmNVJtLToRliEW2XOmHeJh5JyA16GVVT2nwbHCcOg/lyHZuyna
 ECsCRDxKsYYX4nS11Yp9Grhz/JHhK0AYp9FGK/3CSKE1AJHD4VtEuBcyLMfzhy9aaORhRphaPf2
 4/+6XXRKb4gqKPyCIxhD7FFqw2xM2gCpECjDtA0bLHQ9Fmcnm96ZoeIC8l9gdfz4E7N6Hx0ujre
 2x4KOJHg/gIw6+JTbLGhdSpVAigNG1HtezND/Dj8CGPxqBz0MKmngBRpS3IIvjbbMBfcWN6kCXK
 KYwfpsnDwUCzOfhROlw==
X-Proofpoint-ORIG-GUID: 6wcFXSUN54yiZH1AQogiKeM_cxKRct5D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170077

On Fri, Dec 18, 2026 at 12:16:23AM +0530, Dipayaan Roy wrote:
> Enable the AV1E video encoder on the Glymur CRD with the CRD firmware.
> 
> Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> index 58158b51fe29..7f15774f05c8 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -589,6 +589,12 @@ vreg_l4h_e0_1p2: ldo4 {
>  	};
>  };
>  
> +&av1e {
> +	firmware-name = "qcom/vpu/qcav1e8480.mbn";

Looking forward to getting it in linux-firmware.

> +
> +	status = "okay";
> +};
> +
>  &i2c9 {
>  	clock-frequency = <400000>;
>  
> -- 
> 2.43.0
> 

-- 
With best wishes
Dmitry
