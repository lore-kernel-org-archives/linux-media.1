Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104792;
	b=gVqLu4mSQPNTZDqUU79aWhb4VlA8wsbt6Jrh8cOpstTUQyCGBoubQZCHLRjlzNhLIO3b
	 hSU5yR90bb7wI13h124JIXTloVKI0xk8mDQmbCW9SnxdeSBK545zjCxbySR+1PYb4lK/l
	 sc+aXBt7cucr31IeVJuZ3QEj4b1Ds/b0gJXjin82LAXO5s9jaJ1KbL7FjhbcfUsK96BYk
	 2DzhjYXr5lTRwS1GbSo2pdpYoNI8pa/0FKPejCpsPzQDyBa7rp6U/PO1C5jetwb2gmfcG
	 1YW7pYBfnpX9ayA+F6J7aHUUiVv1nUnDzJRDVJWKeSu9DbKuwb1sphB1ZorohpXfUsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F0dkwFg/IW31oHg0i6Ue3814wp7wSJD69eXVVYrYqj8=;
	b=pGB9NHIOZ3Be13Y56vq2sI7qYhYo/wL7v5KMcV3RX1wM0stKyr6nAn73Z+FtK0rL+m3q
	 uZax2IlvtotrWQwMmThip6+maMXX9hn31PbHrHpAqzDsYVhC0CCZfAfBOZogo1z+jxxJn
	 OzyDCw66t6Mp6DOEOIyFSOeWqGKBNNscihGQkeQDvNwUTlWQmIRzvtDYFchuse+wmEE1n
	 7mstrBVC8lpRY+VGEGFOKAOHSq9XrH4S8oi9p/blSzlGgB79hSGVL6aDBrU4IuVnnJZ59
	 L5IcPbufGmyksqT4V25mGruJXBJ0OrPxW/GKlUHw1nVR2tOEEn0sutSpMLngLkkg6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7fS8xQr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsLOEku+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF12606A31F
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 09:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7fS8xQr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsLOEku+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93jRX754282
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 09:33:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F0dkwFg/IW31oHg0i6Ue3814wp7wSJD69eXVVYrYqj8=; b=C7fS8xQrdQGs8Bne
	iJwBWDH0yeHD1SXzZMjC8fZPALheYwG8vDydqYapqasdIWx21kR6ctaPIlxo9H0h
	kgwGRhLhgtZ1VNPG3CdV7c1gbZlt/vKrrnwqP7SqPunHQFioeOB4m/nTwQUaW+CJ
	USyjKw3B/RaOCFGad3osNoXdhv7MjHXQLsHZs1+RX70B1Wh/y27oW5DEIpbaBn+y
	HwISHELgFJk8kv+tpDF1eWWFQ4zxao576kxOkQQE6QHb7Om5TL+7EUcosL8CjuP1
	C7N1DxWkUzA+KXm9tUUQkZywpWnFkiANajPls08Lhz0bE1+3KWPIcRAT+N4mdvG7
	DpV3Wg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxc3r8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 09:33:11 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e1b177df04so2031348b3a.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 01:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798104790; x=1798709590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F0dkwFg/IW31oHg0i6Ue3814wp7wSJD69eXVVYrYqj8=;
        b=gsLOEku+xVbqRRIoBCZQBQfSD+xxYgzMRsQQvGjxCCVN6iao3azl/mylb/x3+GCDqZ
         qUmv4fq8T8iyWDTuQhA95CzLw+EbamR7aR3gNFArowOFwpdf7O3uwxvj7uvELdHFz3H5
         K5gyxualKvUiEPG+BiPYtormgjxKs1x0AyJSiu+1/BnaKD3WIm9UMbQtrQdyjjf729CR
         6v3zyDbsQ+2302oZ1ARC/39PU/2544N9P57UY9GKp1DWFMbHDZOBlJ+nw++W/BoDimuQ
         95WNZT6hOsA9WyxVQtYAp2SsGCZqpul2Zv9RuMUcETs82GGOqhOrbBXIO/s9QB3CSFCH
         GMDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104790; x=1798709590;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F0dkwFg/IW31oHg0i6Ue3814wp7wSJD69eXVVYrYqj8=;
        b=IdHXvKQI4lwmZRe1jTktsWu8Ll0vSmDkt5chiX6dIysWZ3Cm2jSPlVyD41sXK4ecNg
         mCw8loBV/Ld6WbOjYJJbXZQPkKmZ+udKiruX5qDYZxVqDJY6miZ7faVPFcUHFfRnMHUt
         QT6M1ZhnuzweGmxG+9BmSO+lv3Pl/DGBWzUmxmy9udf4IFqcoJK2BO8cRwhFVd/UWCs7
         EybKAifyw3BJnSB9QmdapZshhS/6kU5TDQwFGcuV9Y634halbKNVTronV/iSeVQyr99P
         n4qzK4aq/vZwAQTItluzU6AueHycrXWs4hjFeFWONCaYTqudL6VM5ZAUQjwvB3mMUue/
         9apQ==
X-Forwarded-Encrypted: i=1; AL+hErHnAB0f4vhaTevuTU4+PfazM4/+N5gAY8e2axGK8IPKH7Soo8QXxGetRuxIhivVn4D9GmYWLwGOzM/7Ew==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVPKAfAup4r+IHfz5RqbXLtWKVeXyWsEDDirT07j4QewaDzbH6
	5zFBMt38chsqwxM5OmtGGeujF+BISVxhIJI4TNC5lTMBm+qOeJIetxC1Jp4mfhbzupC1o+7tU/i
	UiQYlFGCwgjNXfe3oLkm+InOE2I3IL9AcN2oE+/zIlvA14xxercOn6drscM3DmUfExg==
X-Gm-Gg: AZFdTZeM34R0Ovak0f0hogvCZT7PIAoMfYcGdMt+en0lcTZMK9H/7u88ZFrKbjgq3VB
	gF6NaQ7WBBz/MJRVHhq2z6kx5u+a5jMvvrJlOgLdeDiTUgjWlYIXBDO2/Hzvem8TA2jr26hrSo1
	nxtyL1d3HC70QUxbFmeLMihC9pXFSO71EgEFsTTMYGF5VFb54QgJP+67q/SRAjzPJZwkcHEQig/
	YAsX/5cvjjQOwaulh10ipfci4BWKGcPArb7lzj2zLbqDM5hlhcwumKNDqozXwyCCojuFPQDCO7v
	b31+u1q399L5KoJ6BYlURCR9ax6IUg6Qd83EeZwF9wBxxBz0aQPuc5X+nSZxJ+2HDaL7YYgKyLo
	0t/kMuCafjr8W2fhsS9MgjM8S4TKpw1zK7onr6ALuko/K5Z+r57/CdRHfz27eqgsGcE5ZnWgR0c
	a9xbFfO3YSwW/m
X-Received: by 2002:a17:903:234e:b0:2f3:fc8e:25ba with SMTP id d9443c01a7336-2f7723f3afemr66009305ad.71.1798104790046;
        Thu, 24 Dec 2026 01:33:10 -0800 (PST)
X-Received: by 2002:a17:903:234e:b0:2f3:fc8e:25ba with SMTP id d9443c01a7336-2f7723f3afemr66009015ad.71.1798104789467;
        Thu, 24 Dec 2026 01:33:09 -0800 (PST)
Received: from [192.168.0.6] ([183.82.187.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm41734685ad.33.2026.12.24.01.33.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 01:33:09 -0800 (PST)
Message-ID: <bc5a282d-eeec-4ed0-ae86-6ba66bfd8a6f@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:03:04 +0530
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
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261218-iris-drop-venus-v1-1-539945572c50@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: mw2rTk4EwuIV_dWqhHaeeXDxadv4z16j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfX9sOYa4PYSmBx
 goLgILKuNfnYcCZbAzrU0BtNsFHCQytZJea96d7oPxnqL/y/0/6toNBbZmnznceYd6ITX5uVOHV
 quEiXZ9UqK1bLO9HIQzYOJ7+h0CidjQ=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2ce6d7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Kw8OHdQ2vmpEK0yXMDyT3g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=bYSQy1lsrtOVeKe_M48A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: mw2rTk4EwuIV_dWqhHaeeXDxadv4z16j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfX/JSBJs+AZTni
 BPifCg3JpV7FoiTZB/oMUPT3arRNC5sCT//Rr3BMkXKQpwud3iZ5LhZLq36ZU7Iju+svqaClxvz
 UlMaXCpyXi8vJYfdvvO9jMiT3NubUKleGb/zrzEFJ1nRujOkO0At+uuRl2Lprr2iyxvQWLflLtm
 hwLhiF/x4tYDZON40n0y55nuPJkD2oSWLLtMemZrCQj5/64zHatwXVw7EjN47YhXN1anwf73iJL
 o39izyeNqljFvmqm2CIPvQ7qFbag7rUPkS+8VGkRqPSGoNnFkbLwYebuWD3NIbh9iWAhEVuTNcA
 hVmniH3hk6121nfrJ3XIVKuBOivsVFo1goXkefxaBzcWF+FtMt4MJ4WUzevcdG7gUYwR1O1d10c
 gHBMsq0dzjZUGCCnHscjo01N7AjXXZt1LrA9tLhwXnAiaqKN7RSrGA5ipjh/xVjB0NgB6POSm7+
 3+9PEBOxrl+fawDJq6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240037

On 12/18/2026 5:33 AM, Dmitry Baryshkov wrote:
> SM8250 and SC7280 (Iris 2.x, HFI 6xx) and QCM2290 (AR50_LITE) are
> supported by the iris driver, the venus driver binds to them only if
> iris is disabled. Keeping them in venus means keeping a large set of
> special cases for the HFI 6xx and AR50_LITE cores, which are not used
> by any other platform: separate register layouts and reset sequences,
> platform buffer size calculations, UBWC configuration and the minimum
> firmware version check.
> 
> Complete the migration and drop support for these platforms from the
> venus driver together with the code that only they used.
> 
> The constant quality bitrate mode goes away too. The quality value was
> passed using the HEIC frame quality property, which only HFI 6xx knew
> about. On other HFI versions selecting CQ with a non-zero quality made
> the encoder fail to start with -EINVAL.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/venus/Makefile         |    3 +-
>  drivers/media/platform/qcom/venus/core.c           |  220 +---
>  drivers/media/platform/qcom/venus/core.h           |   49 -
>  drivers/media/platform/qcom/venus/firmware.c       |   74 +-
>  drivers/media/platform/qcom/venus/firmware.h       |    2 -
>  drivers/media/platform/qcom/venus/helpers.c        |  104 +-
>  drivers/media/platform/qcom/venus/helpers.h        |    1 -
>  drivers/media/platform/qcom/venus/hfi.h            |    1 -
>  drivers/media/platform/qcom/venus/hfi_cmds.c       |   67 +-
>  drivers/media/platform/qcom/venus/hfi_cmds.h       |    1 -
>  drivers/media/platform/qcom/venus/hfi_helper.h     |   50 +-
>  drivers/media/platform/qcom/venus/hfi_msgs.c       |   18 +-
>  drivers/media/platform/qcom/venus/hfi_plat_bufs.h  |   41 -
>  .../media/platform/qcom/venus/hfi_plat_bufs_v6.c   | 1334 --------------------
>  drivers/media/platform/qcom/venus/hfi_platform.c   |    2 -
>  drivers/media/platform/qcom/venus/hfi_platform.h   |    4 -
>  .../media/platform/qcom/venus/hfi_platform_v4.c    |  140 +-
>  .../media/platform/qcom/venus/hfi_platform_v6.c    |  347 -----
>  drivers/media/platform/qcom/venus/hfi_venus.c      |  123 +-
>  drivers/media/platform/qcom/venus/hfi_venus_io.h   |   40 -
>  drivers/media/platform/qcom/venus/pm_helpers.c     |   25 -
>  drivers/media/platform/qcom/venus/vdec.c           |   70 +-
>  drivers/media/platform/qcom/venus/venc.c           |   15 +-
>  drivers/media/platform/qcom/venus/venc_ctrls.c     |   11 +-
>  24 files changed, 61 insertions(+), 2681 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/venus/Makefile b/drivers/media/platform/qcom/venus/Makefile
> index 91ee6be10292..ea532fbd7db5 100644
> --- a/drivers/media/platform/qcom/venus/Makefile
> +++ b/drivers/media/platform/qcom/venus/Makefile
> @@ -4,8 +4,7 @@
>  venus-core-objs += core.o helpers.o firmware.o \
>  		   hfi_venus.o hfi_msgs.o hfi_cmds.o hfi.o \
>  		   hfi_parser.o pm_helpers.o dbgfs.o \
> -		   hfi_platform.o hfi_platform_v4.o \
> -		   hfi_platform_v6.o hfi_plat_bufs_v6.o \
> +		   hfi_platform.o hfi_platform_v4.o
>  
>  venus-dec-objs += vdec.o vdec_ctrls.o
>  venus-enc-objs += venc.o venc_ctrls.o
>  MODULE_DEVICE_TABLE(of, venus_dt_match);
> diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
> index 59eee3dd9e06..d57d4a00f1fd 100644
> --- a/drivers/media/platform/qcom/venus/helpers.c
> +++ b/drivers/media/platform/qcom/venus/helpers.c
> @@ -329,24 +329,13 @@ static const unsigned int intbuf_types_4xx[] = {
>  	HFI_BUFFER_INTERNAL_PERSIST_1,
>  };
>  
> -static const unsigned int intbuf_types_6xx[] = {
> -	HFI_BUFFER_INTERNAL_SCRATCH(HFI_VERSION_6XX),
> -	HFI_BUFFER_INTERNAL_SCRATCH_1(HFI_VERSION_6XX),
> -	HFI_BUFFER_INTERNAL_SCRATCH_2(HFI_VERSION_6XX),
> -	HFI_BUFFER_INTERNAL_PERSIST,
> -	HFI_BUFFER_INTERNAL_PERSIST_1,
> -};
> -
>  int venus_helper_intbufs_alloc(struct venus_inst *inst)
>  {
>  	const unsigned int *intbuf;
>  	size_t arr_sz, i;
>  	int ret;
>  
> -	if (IS_V6(inst->core)) {
> -		arr_sz = ARRAY_SIZE(intbuf_types_6xx);
> -		intbuf = intbuf_types_6xx;
> -	} else if (IS_V4(inst->core)) {
> +	if (IS_V4(inst->core)) {
>  		arr_sz = ARRAY_SIZE(intbuf_types_4xx);
>  		intbuf = intbuf_types_4xx;
>  	} else {
> @@ -544,7 +533,7 @@ static bool is_dynamic_bufmode(struct venus_inst *inst)
>  	 * v4 doesn't send BUFFER_ALLOC_MODE_SUPPORTED property and supports
>  	 * dynamic buffer mode by default for HFI_BUFFER_OUTPUT/OUTPUT2.
>  	 */
> -	if (IS_V4(core) || IS_V6(core))
> +	if (IS_V4(core))
>  		return true;
>  
>  	caps = venus_caps_by_codec(core, inst->hfi_codec, inst->session_type);
> @@ -616,75 +605,16 @@ static u32 to_hfi_raw_fmt(u32 v4l2_fmt)
>  	return 0;
>  }
>  
> -static int platform_get_bufreq(struct venus_inst *inst, u32 buftype,
> -			       struct hfi_buffer_requirements *req)
> -{
> -	enum hfi_version version = inst->core->res->hfi_version;
> -	const struct hfi_platform *hfi_plat;
> -	struct hfi_plat_buffers_params params;
> -	bool is_dec = inst->session_type == VIDC_SESSION_TYPE_DEC;
> -	struct venc_controls *enc_ctr = &inst->controls.enc;
> -
> -	hfi_plat = hfi_platform_get(version);
> -
> -	if (!hfi_plat || !hfi_plat->bufreq)
> -		return -EINVAL;
> -
> -	params.version = version;
> -	params.num_vpp_pipes = inst->core->res->num_vpp_pipes;
> -
> -	if (is_dec) {
> -		params.width = inst->width;
> -		params.height = inst->height;
> -		params.out_width = inst->out_width;
> -		params.out_height = inst->out_height;
> -		params.codec = inst->fmt_out->pixfmt;
> -		params.hfi_color_fmt = to_hfi_raw_fmt(inst->fmt_cap->pixfmt);
> -		params.dec.max_mbs_per_frame = mbs_per_frame_max(inst);
> -		params.dec.buffer_size_limit = 0;
> -		params.dec.is_secondary_output =
> -			inst->opb_buftype == HFI_BUFFER_OUTPUT2;
> -		if (params.dec.is_secondary_output)
> -			params.hfi_dpb_color_fmt = inst->dpb_fmt;
> -		params.dec.is_interlaced =
> -			inst->pic_struct != HFI_INTERLACE_FRAME_PROGRESSIVE;
> -	} else {
> -		params.width = inst->out_width;
> -		params.height = inst->out_height;
> -		params.codec = inst->fmt_cap->pixfmt;
> -		params.hfi_color_fmt = to_hfi_raw_fmt(inst->fmt_out->pixfmt);
> -		params.enc.work_mode = VIDC_WORK_MODE_2;
> -		params.enc.rc_type = HFI_RATE_CONTROL_OFF;
> -		if (enc_ctr->bitrate_mode == V4L2_MPEG_VIDEO_BITRATE_MODE_CQ)
> -			params.enc.rc_type = HFI_RATE_CONTROL_CQ;
> -		params.enc.num_b_frames = enc_ctr->num_b_frames;
> -		params.enc.is_tenbit = inst->bit_depth == VIDC_BITDEPTH_10;
> -	}
> -
> -	return hfi_plat->bufreq(&params, inst->session_type, buftype, req);
> -}
> -
>  int venus_helper_get_bufreq(struct venus_inst *inst, u32 type,
>  			    struct hfi_buffer_requirements *req)
>  {
>  	u32 ptype = HFI_PROPERTY_CONFIG_BUFFER_REQUIREMENTS;
> -	enum hfi_version ver = inst->core->res->hfi_version;
>  	union hfi_get_property hprop;
>  	unsigned int i;
>  	int ret;
>  
>  	memset(req, 0, sizeof(*req));
>  
> -	if (type == HFI_BUFFER_OUTPUT || type == HFI_BUFFER_OUTPUT2)
> -		hfi_bufreq_set_count_min(req, ver, inst->fw_min_cnt);
> -
> -	ret = platform_get_bufreq(inst, type, req);

After this, hfi_bufreq_set_count_min(), hfi_bufreq_set_hold_count(),
mbs_per_frame_max(), HFI_PROPERTY_SYS_UBWC_CONFIG and
WRAPPER_INTR_MASK_A2HCPU_MASK have no users left. They can be dropped too.

> -	if (!ret) {
> -		if (type == HFI_BUFFER_OUTPUT || type == HFI_BUFFER_OUTPUT2)
> -			inst->fw_min_cnt = hfi_bufreq_get_count_min(req, ver);
> -		return 0;
> -	}
> -
>  	ret = hfi_session_get_property(inst, ptype, &hprop);
>  	if (ret)
>  		return ret;

> diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
> index 3c7c24dd7159..506866627f7b 100644
> --- a/drivers/media/platform/qcom/venus/venc.c
> +++ b/drivers/media/platform/qcom/venus/venc.c
> @@ -827,24 +827,12 @@ static int venc_set_properties(struct venus_inst *inst)
>  	else if (ctr->bitrate_mode == V4L2_MPEG_VIDEO_BITRATE_MODE_CBR)
>  		rate_control = ctr->frame_skip_mode ? HFI_RATE_CONTROL_CBR_VFR :
>  						      HFI_RATE_CONTROL_CBR_CFR;
> -	else if (ctr->bitrate_mode == V4L2_MPEG_VIDEO_BITRATE_MODE_CQ)
> -		rate_control = HFI_RATE_CONTROL_CQ;

With quality 0, CQ was still sent to firmware on HFI 1xx/3xx/4xx, so
this removes CQ from SDM845, SC7180 and older too. Could this be a
separate patch?

>  
>  	ptype = HFI_PROPERTY_PARAM_VENC_RATE_CONTROL;
>  	ret = hfi_session_set_property(inst, ptype, &rate_control);
>  	if (ret)
>  		return ret;
>  


-- 
Best regards,
Gourav

