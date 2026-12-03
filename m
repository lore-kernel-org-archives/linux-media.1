Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287355;
	b=456fOjj4vw/UUaZo4kGIeoi1gfIX0zX1Bl4kwFuzDdjjLhC4md8SJFnrFi27qbEAhIWA
	 L7vRqlbhaK/B9grEJnkAHDG/j8wQ0QaUIhuOmSfITr1uG3EZiPVo33DmQOOjqncqa+gli
	 3n4TkAIjhHgLy0k3wUFiYCvlatF70w+DxEl1M3ZCTlCTu7KiuIJ8RaIe3a2dhyFEzHmmy
	 yqD8i44GMfWSUCw0JQ0TjP1z+8zJDv3nq2rMIzqbHLU1giFBe2xn2sFMZy8oVG4HwGpVV
	 xpGEl6S5tTqEo5mzeTo18zKB+jX37E0K9sOECcsHB51hGWTWQX7GinX4Dh4R2j0KncA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KZwJVH96P0VYHczrS0GGvIZUGqUynk70pnlLreGeAlY=;
	b=ifhj530uylbK172/zy3+7ZV2mDt5aI21rvH6ApEvLrFYjj7kFhXV0hp1a851a9vySZp5
	 zZmGUJRntf0JpzidaMUMb15Xz/cHvXOzQvKPZD7F6dovhFLxymjhyXvsnw16AJ5uAy5Rt
	 hrWttq1WYvrfmDIzoAX5CzshR4DuqdY9SetjqAuk5tos85ImQYWrVLfBMjhrpFvVRSlcE
	 U9f2afH2MzYMd15pO9X2QWWexsr+GCAXfga5JJy6801MOKLyoHc46e6VJPHseUbVdbUq1
	 Scj/eOdzDvS0LXb8QsroH7vX+W51YDD+jeskwVxa8AcjZW3x8nx47GlYHuX3UTX8EIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Menaqs6p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ONhklz/2";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE70B606A32D
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 08:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE70B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Menaqs6p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ONhklz/2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jwJR2837700
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 08:42:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KZwJVH96P0VYHczrS0GGvIZUGqUynk70pnlLreGeAlY=; b=Menaqs6pSIe/u3o5
	YZq9sZCLKsxw4HXgTdVZ4M8B3PjYw4sX9ymwQWUX/IHEpYi4fRVgbtq/brbJN3sk
	PCR7iUnwPBNbjHeBbSpd2R0cRl3cBwa4W3eWixjq1ZY0HDiH/S4wKxvFwYC7+bBu
	FdEwpfFYy2ofqsfotq2KsNtPgDJWORh563Qt3GiFzjVKyl1TEhvaY5psqeIxAKZ/
	1jPlAdSZJaRO76iImqsdy0yC7mDJQyJII1qFYAd0WY5l7s6nqrk/e2pLIwDhwj67
	mPNbQXLtRNr+KEhey4JYZBcBGrzxTmeozZA+w7tYGd3PQeGAFevE9KW5WFW06Q5H
	KSCGTw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78usv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:42:33 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso20654741eec.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 00:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796287353; x=1796892153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZwJVH96P0VYHczrS0GGvIZUGqUynk70pnlLreGeAlY=;
        b=ONhklz/2RVBeLZ9HX3UOLdFE/OE7qRVixv9AE7aQJPP0vA5kMtlf+Ihfiy6Tg5szsH
         qxoztPhtAMJ/TRPOlc7oac4SSBRMjAzn6Dw47IWqMp0GD42ILad0kzmZmGMOCo31oChZ
         qekk2gB7/GjtWVWF1el9j19R4O/gylYc8jUrlN2qWqNi4Oa3X4bEtqJz1t95mjksdC6K
         kokisqi+tWx3QvPRNY2HYh/t59pZ40GWXUVbdZXuqLbcxrArImGCcunZVOKtNvEWxWD1
         Skt+i1lvw2CLRM1XaqtrX6OzKMcx3TTwEVqiSyqk2nWtnu1gayQ4J4m8WUXlkstwDAYl
         7e6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287353; x=1796892153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZwJVH96P0VYHczrS0GGvIZUGqUynk70pnlLreGeAlY=;
        b=zC/RokIhbc8237vJnbENSNgthWktuRWFq/7swzIdVdhp6lo2AxHtnYHCJtxGhy90pK
         GHh4LVy1yTxDG6BHoTKT0T7FB+Bu2Vxw4kBQ61oKTg3IVb8E1TtLocOYNRca8ZWbkHkf
         RkSgQ/54Vt1gk+mbIadGHqTvh1X6ibeB24z4SD03nPG7AuSx7nxKjogSdb4WSKt9PQuL
         BjCmKfB3KIu2wBESGUGsIzNF+bI8OpfbuawOx15HOqv9GDWyd5W9b0gQDFN7waUwByfz
         fsVZPOVNGNN6kCVgehlYg4zb1MYiE88CzI7KvVysW51ytVIyVgB6P/vAZVK/O2QOObYq
         NZPg==
X-Gm-Message-State: APuU4Z/R7kqogVwDHbrwy8nbZvYWPr369WE1uWnAcbfOFJBRZnUN4qcc
	FqxM2WwWw6311B9bHxDFDMhfi0+uBsq0vInFO55k2HkvnUCLjvjPzCIEDSCz7fRUy6oVFtn8kO8
	S1cSLJFVwRaLMgpP5m8i/fDYOZRUp6FuSzEfSUvoyJI7FJk9NB1YpLqDNGRjptrMleQ==
X-Gm-Gg: AZFdTZcwJEhp/eK7oD3L7ge8LpYSXHlEXawH1MK/nSpnxqNtHqRt/8Dax5OSej4UOKc
	caWYYpC1prDA3Q+FqbyDLHC7tx8tM9btWURXXBtgUx595jspcYmGkOQPBGFODrbLpEWXW+txOyT
	4Elq4/xFUUzpALpEs7RBg3RJvyRFYFfu0JkCRIPbiehkPdpa7kP5IzLfMVjx7zEhy0RfxRB96F+
	alShyl8Yxmj9U3B6RPjyigNOfUoueVBzuQ+lzcavCD/KN4Z1zCVOfmhHm99SN2cUb5yj/0L+enP
	700imf0CEUmEB/YX/IMn9NI0CWaX6iHEiuI/b1uNi0TvRfUSIJNxWZrliAu44ro6DWm8s0fZR6J
	k3sTRIU07VAFO94gvXcRN60ariCIQXotijmkouwpv7bXjOlLYFur47thKfZvOK62Rb9OGNMO0H7
	WLm2SUgA==
X-Received: by 2002:a05:7300:10e:b0:386:cd61:23b2 with SMTP id 5a478bee46e88-386cd6124c8mr27532195eec.40.1796287352621;
        Thu, 03 Dec 2026 00:42:32 -0800 (PST)
X-Received: by 2002:a05:7300:10e:b0:386:cd61:23b2 with SMTP id 5a478bee46e88-386cd6124c8mr27532178eec.40.1796287352093;
        Thu, 03 Dec 2026 00:42:32 -0800 (PST)
Received: from [192.168.0.172] ([183.83.136.190])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38747a7067asm3673807eec.12.2026.12.03.00.42.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:42:31 -0800 (PST)
Message-ID: <9964cc3c-d12a-45df-8693-5614bc8578a9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:12:25 +0530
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
Subject: Re: [PATCH v11 3/5] media: iris: Add ROI delta QP control support for
 HFI Gen2 encoders
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-enc_roi_enable-v11-0-c00b95ea1b81@oss.qualcomm.com>
 <20261120-enc_roi_enable-v11-3-c00b95ea1b81@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-enc_roi_enable-v11-3-c00b95ea1b81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX8WYBf5RUI9yS
 Z5o69SvZXCiq+pWPnUpemAoaaLEGJSXlQOrbvKBL/5mFhMDB5y1hO8Cr/LZ1lblqJG9Zb0HyFAr
 vNT6rYZ31qcxtPysWsqaqUnquLmB9kDJioWHMEq3YLm4Ijauntuc0OhGHryv8q/r5wjDM1Uopn+
 75ZrAIep11wMxLDBY4xKTq/FKgwOR0TA4LERr6NeFWLDETyla+1uXyBxYTBxvTCHsJnm8GiSMnT
 kncei+Gth3PgW3XKSZAg2oJb80sCSW37/XPSmxGiCbbmoj9D1QWdBy3PBt4xAhGi4X4/w/D/hBs
 2E3HbEXOJIdyLK5VG2cJQuierOePaM9aT0M9fjpZO1LQbTXy7fGGqEU4uq0mi5xjczSZqa/ktuh
 nyLlR4zsjiUybuahPdayw58S4gXDlq20jJbYAa8mjQst7ekAPWR9IGMrV05rWeJEIRfUNSOyxmU
 s3go/fEUTkniXPOrjxw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX+O3VEp0PZtVx
 e+wLvyBaDZf0C/w0wJRn+Wil3UTnMG1bzN941cBDkC3ZPrTByOEmRr4eoGHlW/nlL/VdYrVMVz0
 R8RwMO0aDbwJGkPevmTJRn8NgH8h8ok=
X-Proofpoint-ORIG-GUID: EQhjj-Y4X29JDQV_mAoGmnEuSIvmHCff
X-Proofpoint-GUID: EQhjj-Y4X29JDQV_mAoGmnEuSIvmHCff
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b112b79 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fjV5My6G2CU5Xc20peYewQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Fcvis6eYKNI3zUu7-0UA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030034


On 11/21/2026 5:15 AM, Deepa Guthyappa Madivalara wrote:
> Add ROI support to the Iris encoder driver for HFI Gen2 based targets.
> 
> - Add control infrastructure, ROI_PARAMS and MB_SIZE capability IDs to
>    platform_inst_fw_cap_type. Extend struct platform_inst_fw_cap with
>    p_array and elems fields to hold a pointer to the per-frame
>    delta QP array and its element count, set during s_ctrl.
> - Register V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP as a dynamic S8
>    array control (max dims = 139264 entries, supporting resolution of
>    8192x4352 at 16x16 MB granularity).
>    Register V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE as a read-only U8
>    control; g_volatile_ctrl returns 32 for HEVC and 16 for H.264.
> - Define HFI_PROP_ROI_INFO and hook ROI_PARAMS to iris_set_roi_params().
> 
> Reviewed-by: Vishnu Reddy<busanna.reddy@oss.qualcomm.com>
> Signed-off-by: Deepa Guthyappa Madivalara<deepa.madivalara@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_ctrls.c      | 70 +++++++++++++++++++++-
>   drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 13 ++++
>   .../platform/qcom/iris/iris_hfi_gen2_defines.h     |  1 +
>   .../platform/qcom/iris/iris_platform_common.h      |  5 ++
>   4 files changed, 88 insertions(+), 1 deletion(-)

Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>

