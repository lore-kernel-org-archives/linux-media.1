Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD2D606A32C
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 07:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD2D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXUA7Wp4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeCDZiQz
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jsJX2205434
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 07:25:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8OtS4mpt2xUUnTQgV1yWNDlAHUGnG4zCvYiA86/8d5s=; b=SXUA7Wp40RCr3yv7
	wFXjyt/dXfyH83fHbdb9rAZbPOvSaVeEWhKpj8gKwra2c3BOnoWE65khhFEPmY/Q
	hIwRIzqZG2EENwm9+FITIB0vAXBkm3WDrh5xg99OH4hEky3DIRazMX/ANp+N9tr3
	KcMWo8s8WGZTW33QqK4/uqZAsQry1LCMxsHqBA8tPBe5+uXe4lmVlR4XhHWw3Bjj
	Vs9Z6WvBeCP73gsoPrw6gFCmiE5rs3wS4bYbn/CWrzW0Hoj4zocoq6ESkcXPOZf3
	TEjjReku3/yY8edjubbVHLtP6YJyZwwWti9POiIsBTL6NtYa2JTf18HNXYORO+0E
	HE1zMA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g8fmb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 07:25:03 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so5584958a91.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 23:25:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796282703; x=1796887503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8OtS4mpt2xUUnTQgV1yWNDlAHUGnG4zCvYiA86/8d5s=;
        b=IeCDZiQzWEmAmf27XZIm9cALiPByteaI5D3PQga4fB3jyGNH7AaZ6EKF1UGSt4ncOg
         DRRcL8clUHeDc75qZ9Ha4WeIjOVSBCrF6A4+C1u8aZqv8HpaUnoXSIybh1CO8C+EMaTn
         FeAtLH0lsLhpp+piyqoPLSz0fVxa3q71PLxCqVRgTeN9FSiC31nkSHxjVmMsGK1fKGCs
         zd+tGs2Z/VqiO1javrQr1BFBvkI9cKOxHj3OwJBlOQjsZGvc9++j8mRmJQ/ffFPFCvNG
         dxU1hrxy1HuEPQFvrJWCItf+NvjAe5G4IQcXvRrLm7BrfqLAhKBh5k1Pno4QJCWl+1P5
         TpDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282703; x=1796887503;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8OtS4mpt2xUUnTQgV1yWNDlAHUGnG4zCvYiA86/8d5s=;
        b=yC+XYQlHUMFSrURSFPQVjrocCnk/c5yNesOJH7aEZhrvPlLDEkC/9vjvV/jwVmtGVC
         L3yTTiugephEtY0itPEZI5PkZox32HBgiVr0Lcl1PAldE4Q8YrtnfHi/pg12VwC+NwTQ
         50EA2vfr1gZI3VNcu0zBP39MICyxFleAur6k+bw4eHQ7BhF2jeQNRWLsysLhdBeei4Fz
         XJmWgt71dt5qetZhFJ0pH7pa2MzvX/pnAkykYS64f5NAox0TuHLSZ+pto7OUFKZ+Hstk
         cl1FVkGuxO4zPJVlljOutNHJQHLn1sF6RD8e3skENEhf65xfOI+lFNVOfGsGz9BCtQZU
         7zpA==
X-Gm-Message-State: APuU4Z+dbzAW6EPhM3vDFAdlPgUk0o5kxfqMpOZeHZZR3yLJIxG25KYs
	BMYeaNhZ7Y1jIFYQVYKdQOd8Tpz3xZY+t62AElGDGFMEV+iS/h4r5qi9K5lsaLi7Kdjbs8SpoEq
	5cNVHx/eZvWn/7MKBdlIlxP4nrdDZfR0pkji8Lm7qfBsDh1qoh5CReu9e4QpsRO/tWSWcsCTWoA
	==
X-Gm-Gg: AZFdTZePbvEK7HccnWWjEHE47O6lpd/byRaPJrsVU+VCLH0kmPTg/By3tr+DTgqWHsC
	3XF4MO3Mjkh8ga+NbFWbESdupQEX4aPk9/dOGXFUg/HGQOHjYcpTeYHhK74gZwxdVva5wj0InFx
	1bsmcTd1HWxwJh+HdU9rigtV9loQzybKxvqd/w0axV60yc3cETBU8q1h7EM4lOjTIdc9Wi+bhJw
	z7I9Lw0l0jioERrmZFDYp/GkBLmDne0T6tDCBjlm/xdsbW+QzU1uNfYJ1ol+5OuyttRVL9RqZxf
	4A6FLkvkeTtGUpN5q8eYSyOVxO9kiGaeVh6BcxwvXprnY90cztTH0CvvIJas8F6aWTh69t4Fm3q
	3av+UIeWbF/SesUaG4/eoW3A4ncumT2rO9MxXRgITcO/Be7pmVSk30e68U2pryhBtrO7GbpzPKD
	nL0VA=
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr38713810a91.40.1796282703307;
        Wed, 02 Dec 2026 23:25:03 -0800 (PST)
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr38713787a91.40.1796282702765;
        Wed, 02 Dec 2026 23:25:02 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm2903758a91.10.2026.12.02.23.24.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:25:02 -0800 (PST)
Message-ID: <3244ebab-fc08-4dff-a3f1-07a8ef21f7f5@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:54:58 +0530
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
Subject: Re: [PATCH] media: iris: fix ltr count rc_type validity check in gen2
To: Wangao Wang <wangao.wang@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261029-gen2_ltr_fix-v1-1-6d5518d59b9c@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261029-gen2_ltr_fix-v1-1-6d5518d59b9c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: gU-n2t0tesZLRUF6ItDAVx2NEzkhX9iA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX4E9s6Bs3hv4x
 DMuy2rHAyaK1zT7xogu62QrnWCUFxi/kfWkrYMz2mzUqCdl6a4vf5Oc0p02vmcAO9bsU0fb0TcL
 mQ/1lXC9NxjY+30CfrRQcQCUbuX5wH32KrNZW4v1s88tkqWoO7qPfPs9YbUTPr7A89NzbwWG1n5
 eFvk1phkD/7OoeI8klrQvg2JG3TC4gShZfo/Xst7T2t1bcr9UX8prLPP2czppkEjP8Fjmgz1TPV
 EWjPm8A0jGn6LnE3RByUaK5ii8pTx83xgdWBhMfTtWTtGKDfzap5qG2b0QZx9KQyKGmI1Pkd32f
 CLuYaRDbT564OA0gIIBG6nXC10WqXznhu3ySe6OTnSh7EOUo64AgR3BIoFvx2FHvApcfDWzAhSo
 PHKXfxalWuRagAiuCaZ6oDbYE/6zSgXAYZzBAg1QuPOCXLPP6ZcPSzUPqNRiCS6B3xIjGNWv+d/
 Ti4mSLBruNSqo3oRobQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX7e2RSZhlgI3D
 G5O6wpVCBTD/sL3A6ulfIXXai7brQLZaW8wfBG/H+79aiFWgUMIXvaW/r8XMk5a0Rrprpr0pC73
 V5eiNEKgQxiWogmL6jTL0vjfQ86UDbE=
X-Proofpoint-GUID: gU-n2t0tesZLRUF6ItDAVx2NEzkhX9iA
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b111950 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=1iADyuvmqGcoUNTKeQ0A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030029

On 10/29/2026 8:42 AM, Wangao Wang wrote:
> The condition was inverted: CBR_VFR, CBR_CFR and RC_OFF are the valid
> rc_types for LTR, so reject anything that does NOT match these types.
> 
> Fixes: 6870381285b8 ("media: qcom: iris: Add Long-Term Reference support for encoder")
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_ctrls.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index 4f2633bbb49f81f080ffbe91569d38e954ad15a1..2fd5cec16faebeabe69b836679db8cdbf89b4fac 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -1279,9 +1279,9 @@ int iris_set_ltr_count_gen2(struct iris_inst *inst, enum platform_inst_fw_cap_ty
>  	if (!ltr_count)
>  		return -EINVAL;
>  
> -	if (inst->hfi_rc_type == HFI_RC_CBR_VFR ||
> -	    inst->hfi_rc_type == HFI_RC_CBR_CFR ||
> -	    inst->hfi_rc_type == HFI_RC_OFF) {
> +	if (inst->hfi_rc_type != HFI_RC_CBR_VFR &&
> +	    inst->hfi_rc_type != HFI_RC_CBR_CFR &&
> +	    inst->hfi_rc_type != HFI_RC_OFF) {
>  		inst->fw_caps[LTR_COUNT].value = 0;
>  		return -EINVAL;
>  	}
> 
> ---
> base-commit: 6d0933ae9d46674a6ea63a87e9e9ab4e662670c9
> change-id: 20261029-gen2_ltr_fix-0a9b18cbe94c
> 
> Best regards,

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
