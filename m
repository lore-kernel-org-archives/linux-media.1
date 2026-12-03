Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287410;
	b=ydk2umwXId0TXlM1AcQ08WxLkpHjh1yTywNciSlSMOODjva/c7cgy4Nl24PPF/0wgv6w
	 H9IAz8evvUXI2ge57KCnAlg8uq2hEWibVE2aoumIjBOdRlz+94GWmM5EQrsw7s0BjWkhv
	 1IL2jWatvV98UCdp2JNE+gBMfrjQczg4M8zi4bLmoWibD2JeJ0hOxbqUIashQjv6EGs9X
	 /49ylBXSki5JocOUPhkgc2CC3Ghs3gRKXrNHcfhm2qWG4EIDGvjTDYKi9TGZy1kbz9JLP
	 C54uX5AYC7aj0r7o9Qk9yOSbugzfFgRGCJmst3va3vG5Ew1rgpeQ9+j5Lc45jmIQjdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ormvdBaFroZ7iobjF053Xl6oVWCIm4Sy6av+p/M6RxU=;
	b=jF9ajufe2ePK8OfjMtfB3zX/VsTxqU5Cl79HRkEUwnSHl3tyg5FAxxawzZM/aMODxB72
	 bO9BciJhj0hNCq0pnzifv1/2JllCSD1mOXzD5TqcjLGHtgpASWUYxEFvFpiaZU0HaNpGo
	 hvfyiUBVw3P2c8YI8YQIXrAZ+CHwQHPuf1/2s3bIBS8tRO/Hf7KS3bRPc9b1SIIfHiLBW
	 3Zvcgmu/BC2J6fxpH06xPx1BGlnZR9agTC6J4fNpuV5aWqCWpKWVnX3gOhIMnyuShLxSD
	 w03eAKUtJGZ6DHIQqR4hMplCCjDj6OQ7dc9unRBwfs/wY1KH7oV2+j911O2zPtc+0ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzMfXY8A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgT9Qysk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFD4606A32D
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 08:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFD4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzMfXY8A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgT9Qysk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B37mviW3263693
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 08:43:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ormvdBaFroZ7iobjF053Xl6oVWCIm4Sy6av+p/M6RxU=; b=RzMfXY8A83xe6r33
	tQP+KmxZhLP7mzIuO+lEpghW4mRPi9vAF4QXxFpHVlqr8zAlHaMnd+BP48o8tUyD
	pp1ybLiHG+j2EC6gYqkwJ0p6QoGXqo2AMrwdtciEOg2epFLVX3qQjD+AisTrNizv
	6Z8sdZdwVNmnWu49CHOqHb+b8RBkj6cK7+ZkyRoBUo6L2p7jgB+SylUAK1jcng4x
	0dt2uKXFP95VE9TVu+9ufF7/nmYZNsYKHDi+C91kYqPi+M33Z2VAfN2hwa4BNCF8
	QtQURiIuG5GMs/f0S5sBfuyF0FE6EwZCY3yCP2TS6lGKkX9mashIvIHF7G0XV7Zi
	SX2RUA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c987ch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:43:29 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b597143a81so4601606c88.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 00:43:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796287408; x=1796892208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ormvdBaFroZ7iobjF053Xl6oVWCIm4Sy6av+p/M6RxU=;
        b=dgT9Qyskrcq/hUF86SBz34XdRCj4HkwqxzqMBPXdn4xpEdAeFf17dGpQzaqRmhxXHN
         KiVoSivZjDvrZDn3UlX16fXg5f8vmc40Awve+l/9CesYYqeyzr5VWnyMFnHB1XRs+mCC
         pVW5zob5PiQ0smdcYb4VNMtLnW0LfH5OsmdkO9+Rio9y28diLnijC/lMkNhOhCNJzw5I
         +0yLEPx7923MfvVdwPZjxlw/iybtjoIbN+ZeEDkxbEvRMhV0xtkOfmTgMyXYzL8UmAj9
         olTbH0X46pahuUkbVDLrKe6FBQnwFL3eSC4OMC7wCCFdLh1DM+nFYSQVRz85mhaeuhGP
         E8uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287408; x=1796892208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ormvdBaFroZ7iobjF053Xl6oVWCIm4Sy6av+p/M6RxU=;
        b=PqvNYVcCkjNOQehc4mGOJB4HWTR6A9VBmc+qZ+AglbQ6oUDHCVwIb6lml8qcVjOhRe
         ZTBqQ26oCIURizgglVJX32J0leEkMqCRs9d1nsad8VaiKQnh2MRwI5RAtTkmemhhS0Gy
         S0SAKqoGYnC6Ze7tdV7HTBVM9vYQCo9tF+iGxh8pGkbDL8rpwkdtd3m+//7BNqr5Dp+S
         +6gujVZMxsLwidCiut+zm3XPTv6zs2a0B2NRuuzJ7L3XlWoDeNbjUEMWUi1Xuj1ZTX5C
         Rqo24+qWiEy0JNgXMAcv5/D5sWc8DHeWMtRfBm9EbnGsBtOI6ykuknJv6PosSWyKodcS
         dHaQ==
X-Gm-Message-State: APuU4Z/2354fftcq72kcvmh58KlR6m7jh6cDvjDf1NbdTVZX6IUqBzx2
	Pvpb+D7UDPVOltenKdCT+0GRPoA7L1GJ+QjIhm5nmvqlRw9oGCj52KGkmYk7xd064Bj1Xvse48L
	Nn8IZjye7K0U/Q2akBLSMZvylS/PGcf/tWWABdamZQTC6l0u9+J654wRjxCG3UuGo0Q==
X-Gm-Gg: AZFdTZc0ASf1mkvoe0mGqV6qRnBPQeQ2BmTfWEodXyQsj38/cERlh5aolsD/GPANpmK
	zpGDoQDuIYWWYmlQSoGhSotAT7hysILKm6qF7HIN2BcquAykqHa96Ipna9NB4eSD0vEjFvKDdt5
	S5as9gZkHiBCKcSJv3Ri3B67+hQnChLNXgoml7ai3+XXasdy9mityszrkQcFlCTKbrERyM4yyMX
	vv5WsCgWuX8SADsDwKvTCf2ayuEtG7gGdIA7DOBR3EXo9ZWatCkBWBPyytakZ8OXffBkIqJIWyF
	mxIUjTo55XCkHRCpOuU1vpydLAYt0lZPrLQRUbJ7IjKsobH40dfmfD/ky3txunqCfl+HDHJplSx
	OS2cbR5V5mxf5qhTV/T7da1Mdj6JDc8VkooQNSNmihhkKYYZZrqWwXyqo85rFU4j/HQfPe1u/ql
	pH3FVoYA==
X-Received: by 2002:a05:701a:8148:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b55689eac0mr40645042c88.11.1796287408387;
        Thu, 03 Dec 2026 00:43:28 -0800 (PST)
X-Received: by 2002:a05:701a:8148:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b55689eac0mr40645020c88.11.1796287407876;
        Thu, 03 Dec 2026 00:43:27 -0800 (PST)
Received: from [192.168.0.172] ([183.83.136.190])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm98647414c88.1.2026.12.03.00.43.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:43:27 -0800 (PST)
Message-ID: <e2c3e93d-0e07-47ed-be0f-d1f932c7be3e@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:13:21 +0530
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
Subject: Re: [PATCH v11 5/5] media: iris: Add BUF_ROIMB_DELTAQP metadata
 buffer for ROI delta QP
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-enc_roi_enable-v11-0-c00b95ea1b81@oss.qualcomm.com>
 <20261120-enc_roi_enable-v11-5-c00b95ea1b81@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-enc_roi_enable-v11-5-c00b95ea1b81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b112bb1 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fjV5My6G2CU5Xc20peYewQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=d8zwdT0a04e4utu9XCoA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: c_NxVGvmdmU-o4objWsMYdhQ7tniaQj4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX1I0Ve6eUgTYj
 l1JoEnVach0UqbAoWQCANmfJe4OOOpAnDk4K11dSuJJw5Z0gy8K8EbwVZB9cklmk/cEJefkqfLx
 4SGKxa6z/KrgC+1KSB1aG9uJIZ/TZS4Pgb3HLnhwgv3bmkyFKjdq3q9g0PD0z07fN+CENPsG/uf
 0XgJBXYxLfTrS1X6rSu0h8RUdoe/hiH8B6VnjpXDabYuA0AlDJW8ENz+iH8Xn3ctciPaAlLAcEc
 5BAeSeBX4NLGV/Krc8RTq42uaozMtKHOq2ybc+Z/xp3MfbQITA26uj8PLffnpnvbSSqP2pEqFf4
 P4VXp+NgghnfA4gY92d/qdYp/dgvilwFel1QSkqigN7Qns9tPCH1CEhG8cKT49NvjIKmHG4mv6u
 56kl06L8ZVBmwWLRK3yA5QPKCjG7rrG6565/SFs7R5FcEmroAf91CWNkDSObSN2nl0sZ+UgY0si
 1EdatQ2jEolRlgv4iNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX4RsMkZ+7dRho
 Mm/Pt5I2CdLXatmzjA/NYRG3914BDUbSzmuVlZaAbeMNZjZXkisEPIWM9xTtcGpXEAUiTF6SO1H
 S/7G7bj8eRuo32oH5hIiAyYVVmaECMY=
X-Proofpoint-GUID: c_NxVGvmdmU-o4objWsMYdhQ7tniaQj4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030034


On 11/21/2026 5:15 AM, Deepa Guthyappa Madivalara wrote:
> - Introduce BUF_ROIMB_DELTAQP as a new internal buffer type to carry
>    per-macroblock ROI delta QP data to the firmware. This buffer is
>    allocated on demand when the application sets ROI parameters via
>    V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP, and is queued alongside each
>    raw input buffer as an HFI_BUFFER_METADATA packet on HFI_PORT_RAW.
> 
> - The metadata buffer layout follows the firmware-defined metabuf_header
>    and metapayload_header structures. The s8 per-MB delta QP values
>    supplied by userspace are widened to s16 as required by the firmware.
> 
> Reviewed-by: Vishnu Reddy<busanna.reddy@oss.qualcomm.com>
> Signed-off-by: Deepa Guthyappa Madivalara<deepa.madivalara@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_buffer.c     | 114 +++++++++++++++++++++
>   drivers/media/platform/qcom/iris/iris_buffer.h     |   4 +
>   drivers/media/platform/qcom/iris/iris_ctrls.c      |  28 +++++
>   drivers/media/platform/qcom/iris/iris_ctrls.h      |   1 +
>   drivers/media/platform/qcom/iris/iris_hfi_gen2.c   |   1 +
>   .../platform/qcom/iris/iris_hfi_gen2_command.c     |  24 +++++
>   .../platform/qcom/iris/iris_hfi_gen2_response.c    |   2 +
>   drivers/media/platform/qcom/iris/iris_vidc.c       |   2 +
>   8 files changed, 176 insertions(+)

Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
