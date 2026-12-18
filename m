Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582743;
	b=gtbefQ5xfpuW3Od2+zHqbS1YlTeQrQEiww2D3VYHfl3ZRE/ZusaV7bZQs2zTnXQmwGzK
	 GV1D1wfrMZH7++LHHsHvBZ4FNLBJvKNyWDKHN0Xg1aJ+PAyCtivro5hKmLvin0V6tmf2r
	 4Ft8UeYt66fTlLxPAFA74gha5yzrW5cIG/5dDPYEvK3V6d0eYq3jNvVkoSajS4VamAU/6
	 93tAzAKBG+cSuLBLwn79eYXCQC0muqq4P9HfeHT0C3QhaTNmJUA1ZquFrV4sSPUuz4tBj
	 /Lfgv3mh9CfMdlkfEWFOuDCGd/UCQFtlmGzb1EGtmyYECdvYmc25fmxiQUUZxk1eYiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DUzlZG2lfFAGYXAkTTMHiH9E2pY3+DLUR5wQ4DmqH5k=;
	b=YkomCueBGK+z1pahK1WJ/jsH1GISs2y4eUFXzBR28D0t1e/m1N4wqu2MYF+oEr0WuiuW
	 nCqKWQoBJG/1fZeshsPrao4QzNweYlLFvS/xrx7AmGEaRhQ+/aRsHWH0Xx1oF8hF29o0w
	 jY98mkVeOMLZGxQGU9fLHuqgAJmNQ26j8Y9dsjkjOaAtK/gKEb8s3c4NXEfRlHeqF1CM6
	 1ImX4+RM9qDyLWxpGZ4ld4mtQuW19ks+6EXZ+5vgv2FZb3utw4F5XTRySoiurt82dVr9+
	 1IemH8XWoWH2YcXBq45MFMmm+nHV2hTgHr4H9hB652vYAFQtYZ4yMH+6krSWu1TZ/0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZ3UsNpY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3YTHc9O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A10606A33D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 08:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A10606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZ3UsNpY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3YTHc9O
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0LZ923019
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 08:32:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DUzlZG2lfFAGYXAkTTMHiH9E2pY3+DLUR5wQ4DmqH5k=; b=aZ3UsNpYIcxf46lH
	cGM+hmgBumWz2UpMgexO1ixBXnMU/GwkSMZ1VxHGxowB0YPMhbnzxlCvDczDYOpZ
	uiyyictOQVVKvKh8v+GCigaE42ieySWKWmKb6DT4uCwRtTzsnCB0+DVfKEZzBlWV
	OLkLF7pX7YifX8vAUZRly2GwQ98mCjCIfCZr9gupx1SIw0UG7MHO4sY864afIw3C
	A+XfQQJWFrRxhwGJqm8G8V8i6p1VzF3Ey5F0DVZgxZRIDNkP0X6slG56hXTKjTSo
	gpqBRyL4I9CXa9wBS+JdGTCOmREb8SvsPmrKpyEymkJTknxZkezXxBAh6YgL7LM+
	IygNtA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5htp91-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 08:32:22 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5360b8cf8f5so4010581cf.3
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 00:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582742; x=1798187542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUzlZG2lfFAGYXAkTTMHiH9E2pY3+DLUR5wQ4DmqH5k=;
        b=C3YTHc9ODcGc3h3k/ee5jVe/1sMY+W9q9FvhzYeLQBzRjz+7LTHq4Z/LB1tmRR4AQt
         HlgzLotG6pEziJ1xzTlNcLs5icbzmIPFvZgEU/oydayxWtFr2DP3aA+k0EOlcB6/c7Wj
         PODTJz2lIKUA11FfQsxqsE7nZ2xaUwXR6ixEVL2gz+cUUJgASv2nEHZdR35fsEZq9v7I
         xo5L6Cnpb5QyUraxumZguDqAv3nV4+gwiomS4W8cayECBgkSnOVByuvMxO3DAGkls4/H
         344/IvgVuMpBXOn2yhLaamJHm5AXj1pZ3aLEV7jNrFQYzmldtN7jeB0ejdkO9M/JAjNH
         Q83Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582742; x=1798187542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DUzlZG2lfFAGYXAkTTMHiH9E2pY3+DLUR5wQ4DmqH5k=;
        b=rBKBlngNmffdXtXCMEIV17IWVVHni9Ug+tCruHfVivLDLUs2i6L132gT4r+8oSLUO2
         oa9S515XNJ+1iT2f7A8MBgBcno000lYhlndG54y35byy6rRxKXM6b9cP/ecoofZhan4E
         vwvsy05uKP6v65X8GxxKsdxWKcFqdsthAgEh1LkBc/AVTo82nBCOdgS6XkslaDaREyFI
         C0XefWwF+AMKLPjV3n0TpICNqZHcOEgooLrAVyxwClIstzFBrUTNvN+r8+wdBdPTH1bt
         zKvlewgbmwclhW9OthS4FnvSqpXxe5Zi+0IGzz8b9iO644QMiUP1j1X5US4dWglpIQwZ
         d+aw==
X-Forwarded-Encrypted: i=1; AL+hErHydp7iOY0ZCEIvFKVMx/ck0uEJfcJFDWBJJWYlROxGIT9DqFEB2KSZywz9rtH2pNkKlYfjDN8Rm3Vy6A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGnHiO2vV3I+ssyddb9fxbEUy+YuaOv22YaOwKER45OGvj8Zqd5
	h5sGtbXG4vm4sg6c5DwBNoeM1irbjgER/oC/bVzM9xabiwfKeV66gYv1NVlxu+zX+RdM1e2I2fa
	OoYYXxGQYyoL/K5p+HOcuS/bIDSfkOye7gfarVHBz6b/TY8pLW/wSmSk2a6jXYGPSRA==
X-Gm-Gg: AZFdTZef0Vb6tOGRgtsm8nGxWhZx+6Z7LS1qkmfSfRdVTjAyZypDOAzZ8ju7T4ZOOLC
	pRz6vv8nYJ7wYGQlh5Wu9iCJshOJVEX1Nhl+3rqEV9XteBi9GAh9Q3G0jQTs/LzU+s0b8v3HZHt
	n/vl8ymX4QNJoO/mH/esmCFWMR3J7GGslXJakHBdOKYFkDxJ87tzpBvCa9yVMnjacraNv3/EK8s
	zYHha3vUttJFY1c0o36T/wMJRbZ4Y/TOqm++hrg/+W5umByiBN3W6vACwXKi0Htm8e5whADhRr1
	IHbgZbChVsBfyXY6iKpbtcRXmYJJH6+32Car0LPiR17K5sIDVwxauBUgtNVmI+QFSQckut3AI2Y
	n0uB/WYTD3jFOVl9cxACpMzKM4PljjXVpAzS109ePKfxeRMS3qrdHyViabYkk2LDbPlpaUQNtIM
	92Fp84NQ==
X-Received: by 2002:a05:622a:ea0a:10b0:55d:3123:cc62 with SMTP id d75a77b69052e-5605085ff11mr72796011cf.1.1797582741853;
        Fri, 18 Dec 2026 00:32:21 -0800 (PST)
X-Received: by 2002:a05:622a:ea0a:10b0:55d:3123:cc62 with SMTP id d75a77b69052e-5605085ff11mr72795751cf.1.1797582741262;
        Fri, 18 Dec 2026 00:32:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f16683sm242908566b.87.2026.12.18.00.32.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 00:32:20 -0800 (PST)
Message-ID: <3b149e5e-d96f-46dc-a8ff-b8ecb3850089@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:32:18 +0100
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
Subject: Re: [PATCH] media: venus: drop platforms handled by the iris driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261218-iris-drop-venus-v1-1-539945572c50@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iris-drop-venus-v1-1-539945572c50@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24ef96 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=WPkHJBhtddNFyTL0300A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: xO2_NttUxvLP1EFNrKM6Rf6QYSUnaOGf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX+nFxBMvvDqno
 NU45el6fllSz21oIAN8Hl4G+NhV96+1J8U1OzMK80Xqx8A/cidNeutZ8na41NVMdenu5rwusrJ6
 KWWEFTQQDrZ9RTfMcgtIVlRwjmRjhRJwa+x3tvpKoBIwuEW3f690q+qQEi5+x6mH1fBEph6Js/W
 Cr1CfGfPsS9XUCyahoILMskkdvENrjj5+oCXpHnebYFvhua22ErPQLEGGYEw2wb9lOdkAObEi+N
 vC5rYZ8JJSElKVqsZ8uVXipgNaDCM8Q62A6pUA9os/3SrgIprmXh0iq/Xwb9Z66KZt/nvOW7geM
 /M5TN9A+ARX7Su0AFYWwFHeZwFiSIV2DRBNuBY3beagHlbXG0iN7QheBX0SC5IOwVKWd5cX9ZCZ
 X7C2cDWjULanV2mHb5xHm/9Foh/EJhx8FrvjllL2TPtBXxi+7uI6OdH/iQEiE26VTHXB1eI35W9
 t58W5N3jTHyE0b/dNFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX1QsH/iJZtc+q
 i7GteEF45KFMDX+LRInJj1zY/bYHFL6uDRMvQF4M7NkkFF+Hq6sDvmaZL0ovBZlxKwouKm61APk
 6jwpwbOZrplXpMOb1R/nPSpDdSd0Hb8=
X-Proofpoint-GUID: xO2_NttUxvLP1EFNrKM6Rf6QYSUnaOGf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 12/18/26 1:03 AM, Dmitry Baryshkov wrote:
> SM8250 and SC7280 (Iris 2.x, HFI 6xx) and QCM2290 (AR50_LITE) are
> supported by the iris driver, the venus driver binds to them only if
> iris is disabled. Keeping them in venus means keeping a large set of
> special cases for the HFI 6xx and AR50_LITE cores, which are not used
> by any other platform: separate register layouts and reset sequences,
> platform buffer size calculations, UBWC configuration and the minimum
> firmware version check.

Sashiko demands some more removals

Konrad
