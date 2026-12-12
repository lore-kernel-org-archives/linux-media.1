Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099190;
	b=SLakrsljBNB3NdfZDF51YM4Yux6FAJNFRZUxAtGFbRdkF5npuk1fxvqGRltjcBO4MdHB
	 YyKPIVCBDrMxB7FdULVSMc8M5PHoq6cCT+T1KBRdwafPXkRQDUdBLyBwY22vj41gEnh+w
	 oymI6sBW6ebmBYDEXfpHRyDiupPUot2ZsruL3+Srd/ce5Py/uZF7QGNA/EsHxatlm6LWK
	 w1oPhYKOjQKQp7D8BPohIiPgE/83zKb8DkscMPtJ9Sn0wSlZ8Ez4YmfQ9QymEA2B1EMT0
	 8PV6qsQXGPVvwdV7rlJbWHEvdYBY/oEaGmq3jy5uy0U1qCOE7lrzceKZ1l8TKQmAelw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c8JaSw6QjZjQfDBH80oj7X9mv8y5zAo0LBamdKXN3U0=;
	b=UYkpQ1lOCXo+3PRLsCOjTpESc7qFdxdRa8H9e2smpArDzxsLclYuF6ad9iJqHcOreAJB
	 O3Yt8pB/8UJTFfoADDgEd7XppOd1LvB/OCjCTikuEEDM0tliaojn6TJRYl9lKAGPJeSOI
	 VfOVso5VGNZOfCgJm0/x7zCsjvP+89yU2C/UIJIbvIR25PrGailQkJ6fVsWX6FaUlbsfa
	 +M5loe5x9YgTssb+igpaxMAdgCXdz+HOiz15CEL+EyXUDf2lQTjg2ugM1aVrXA9z1vU+J
	 wNz5gpIiMAD+aR3ehfI3kg5Z55Kp7iv7km8QxXNkbJkUEhA6VQPALR2V8xmx1xS8QKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohrXlTC9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jFaCAh/q";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42975606A31D
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 18:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42975606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohrXlTC9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFaCAh/q
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58TcI1069343
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 18:13:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=c8JaSw6QjZjQfDBH80oj7X9m
	v8y5zAo0LBamdKXN3U0=; b=ohrXlTC9dDc59NGJJXL4GTAa6ZWdhNCccBXVrvVJ
	EoqSK6SD49pholcOLv4/yJ78zYLehlh3a2I2gp23m2HquFoVAszk2UrkuhjUS692
	iyXp0quxVIICwgRUmgZvUKkRj0ux5Z5KCHcKFjhzqKRomaTATHafKNcdnliL5JoZ
	xphARuXkKGZQasXEEaz73bZ6e/Rwci48d47dOVuH46g5AawxE4vk94kxX9FGOfxI
	LREgSyKrOCAzYh0Q5LKkmbpOEjMVjNtK/EzK7dmF+AfSrh1KY3AxcQ+E7PZ4O2+6
	Pth6J7TbKidjimqMJBpGBunuUJ6f9ZyKOxkGgF6Zgxgv9Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjns7yd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 18:13:09 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55c5cbc838aso54043281cf.3
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 10:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797099189; x=1797703989; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c8JaSw6QjZjQfDBH80oj7X9mv8y5zAo0LBamdKXN3U0=;
        b=jFaCAh/qMFfHtnLNWWsBjH0VRqgDM3y1ZWGVtx93/7jDeslgAZHSGsw3sTjG+CvaUw
         1LnNn00fKQwZIkvMPV+UW2vLhNsdhSRMSRABY65vr0N2PCxtMxenhEuCeT3TyNotgSTs
         qyTAIuN8x2x5ZAb6DxdYTh/bf36wHHh7JEn5t204Ch/BuhncNJ/npTIUyDZ+Hlz2LZB1
         bgkea/PHeBZddvSNz6im9dPEM26WDao1kLJtRjTt48NJ60l13CcSYnIB4AuZk81efXye
         0fwADGKIezZQspWacxRbpD/Imo0yhO1vtn6NFpq0yj6eQxjZB+5jIOdwSt/mLgHNDABy
         xwYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099189; x=1797703989;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c8JaSw6QjZjQfDBH80oj7X9mv8y5zAo0LBamdKXN3U0=;
        b=fbiGOud45i0oMabTNNIakA3WXPSU05/FAy3nSpNSLiGYPoUg3NHcg6Owtj+1sHydoW
         rCThvSLRGeUc2ZxaG4MXbuw0Da5KDWh3ZVkhAmBEOTwZRD8g5iWLDlk97uaZa+RLcUaq
         94PBzXQjxFG69Uxfs3FwSvJBlKr8WMt10SUIP+3CICoDoPmkzMRTWzSjL1AC10qnMSG7
         tkFVNT4eAUuky8Yz2qJBActuVO0ZTE3rI5tUx9dK9ZFYkZmtdmV2h/zPU4cM25DR4tUt
         34SUift5ZjnO6gFXbO4DExQkZP0coSFBEXmCeEH/5nVO+91okUnsKGBF0VA53QyTnP7Z
         hkhA==
X-Forwarded-Encrypted: i=1; AL+hErHYQ4sTf/A0Fn1VAKGvOjZctUFUgiaFvLMRbXI2zSr7amQ7FFdCi0I7/ULV9mlTE3eMfSClKC6gP/9TdA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+zVOEehp76RPwy0P98wWGMcCnb3DCeWllF+GNGgWQNHv6kGBPX
	041EBNQblYfuqzw6i8O5JG2/EpLYI21P8TJIZVWEjyiKQuAapDmmrLXgjjwjz4Jty/Yfbl6i3Vk
	gG7vEHXmwDRuft3a4+M41vVVEpZWgTtmDFZl8U4kpXu79diFS65U2ZR4AIFISy+fu+g==
X-Gm-Gg: AZFdTZdtuBLqqjYAMG5sDTpV4skwmY3fj6F4bq1Jl/NfFf660XK6GDCDX52rdfDXUeo
	4RyZrdb0T1cfL/8LvB4uWyqvSghCi6Bqm1oc9aFtXsTaGnZaMJ4xtsd+B353qlt0UCmWlKecg6I
	JoxSECD9cpZeTSU4ge2+v/3m3BzIFGG98SitQkVCeTbJxtd5+kvqXn+GfundR6L7TP3ieY8zoQm
	g8R9uIsTofIzjVMlmAad2g0DcRzTRNOvLNqnMlYK5ddbbi6ZhDQy0NhHWyQFz1CPHl0p7jyHe4A
	z+q0r24poeZ75OzSa7vQthtK1cTu0tUcaXqkKuTvb450YV7UtRaBfLrlv5nCafw+3N0dUSosGFJ
	E8FI8qZMXo5x9hSmDr8SyIMoRtP82lVn4dIkuYp80BP360X3eFWV9aQQDUAd2pg0IYd73eL+495
	QSqvF0pXEGcELntlSXbSeiEbbyw0fldPFKR+tLpEtfRdDGrvIqHGq0c16QkrRjTQ==
X-Received: by 2002:a05:622a:14d0:b0:55c:6e75:8768 with SMTP id d75a77b69052e-55eab59dc1amr29345331cf.37.1797099188640;
        Sat, 12 Dec 2026 10:13:08 -0800 (PST)
X-Received: by 2002:a05:622a:14d0:b0:55c:6e75:8768 with SMTP id d75a77b69052e-55eab59dc1amr29344951cf.37.1797099188250;
        Sat, 12 Dec 2026 10:13:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaa238sm228414e87.37.2026.12.12.10.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:13:07 -0800 (PST)
Date: Sat, 12 Dec 2026 20:13:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] media: iris: sort out the 10-bit support on HFI Gen1
Message-ID: <bpjh2eiesf542et7jt7arxavfszs2j5xxrxmmjvbdvn6nnlg4f@ameuyufxl5uh>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
 <329c244c-77bc-47a7-b979-6b3c1cbd4706@linaro.org>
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
In-Reply-To: <329c244c-77bc-47a7-b979-6b3c1cbd4706@linaro.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA3MiBTYWx0ZWRfX0cO2MqDcmHVa
 pUSPzortGlDM6CU6G6x/+eXJhTkiJnUKvU+ifzA67pwdlCQDk0YBfwUKDVfq4A49Q3JFVHgwvNO
 nD1Inl1swoc37aRba/Y8N8givaCVZn4u7c/JePQVhZRHVtKR1eG1mnMqJfn8GSzMB2/l40j0obd
 g6pFRwOJL/SnL9NW9dw90yR1liHj6VzI1PoPVVFFXyT9dksBD4aFIZw6q81Xl24tHIWsedw4SoK
 lCPv0c6yLtp79dGY5soLvwYMNG0XZCRmvSYFGL6k//PrwMKBUKG/b7QkA27KnGqwm0+nJdURXOZ
 GFMEDM9X4GvBgbF4rZ2WywPIpCFzrdej1Z9qqnYZfpkjd0lJgY7lE1e94HaQ4H72YEgwZW1BdU5
 +2HCQFDv1WpXgrD/hcFooWeGiP6Ig+92hoFDQ0qliSYcmkEUSsjJvVI0csB4XZ5FT98o7ZIZcqa
 UxSZhRd5R14zkAdcHKA==
X-Proofpoint-GUID: dlDGDiQMRJdWigmd4nvQy5Ddu8okMZHt
X-Proofpoint-ORIG-GUID: dlDGDiQMRJdWigmd4nvQy5Ddu8okMZHt
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1d8eb5 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=KKAkSRfTAAAA:8 a=Gm1jezuJ2khXiIhmKS4A:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA3MiBTYWx0ZWRfXwhVwOwErpp5p
 yXyA0le7LK078/2BkEWVfYjKPy+ojK7AcGrjw5sqiDWwz4wHLg9CvpHKFmDJGHr0M1jq4BR5FPS
 D5V244fzIwByOPT6eLaMU4ZlIdbVag0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120072

On Wed, Dec 09, 2026 at 10:15:43AM +0100, Neil Armstrong wrote:
> Hi Dmitry,
> 
> On 12/6/26 00:09, Dmitry Baryshkov wrote:
> > Implement missing bits and pieces to properly handle P010, QC010C
> > (P030+UBWC) and NV21 on HFI Gen1 platforms.
> 
> Seems we have colliding changes:
> https://lore.kernel.org/all/20261202-topic-sm8x50-iris-venc-10bit-v1-0-34673a956222@linaro.org/

I'll rebase on yours.

> 
> But your adds NV21 !

-- 
With best wishes
Dmitry
