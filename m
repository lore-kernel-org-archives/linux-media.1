Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287384;
	b=JQfaevQulNSzkC7k7UhfEVCZeQnXV3vCWGtafvgWh9kLSKIx4k6cM5AHBY7N5Y/izGm3
	 iUenvpK5C/SvgOt3VheC0JS4NY60CRSnCu++bTKdfWvC039NL70rnyNvBOt5KrJiZGAg9
	 TgitHOoZFQWhtyYQQ2pTrVW27RZYzyIcAE28hqWrRVweksBRzR1WJxcZEdwgG9KTfPME+
	 XMaZHpDqbg2HqIZpTKIDfLlotcGtZ2UeixgNiSMt/A/vT6yQRkcQ1smvB2idf56rt7dUL
	 7SqUm6yvwtj5hofkd2S5wlhBro8UqAAHbyokAbzuFcZMPOhT9drZK6KsJvaFhXiW6Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C0dvlxNdtXBQc7L5aEOHvVD/SdJJUebj7mvIl9PTGvQ=;
	b=B9CjFjF6BDo2hDcH3kcdl5BNnjdVsc9R1M8jD8SFwO31f8ESypHGfAG8ijZAVC/Yq7/g
	 R2ryKgef5+bdzfRY0Ik2rTTTfvAnwui4tOSqgMHN6fr43t420fgK6J10hiH0e00ydQasn
	 cAMpsHj3SvuHodjDuj8gNXwgNu/Q8v6zbGhpYMYZ5HU8G9RtVqL/XsusuwQpftpqPeo3w
	 a9bPUPf5GbBni2KIBoLA99SnASgsm7uijJ1bUx13wiCxaR2p5u2yIaLtOCleXbVeJai7s
	 DCXFjitIwzTxzFa3F64rIFIFnmuyQhun3MgYjEP1HqUSzvnzAlfP9Kq0XvcngsCrKdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KHlNbhAD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jwHoNbWx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3568F606A32D
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 08:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3568F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KHlNbhAD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jwHoNbWx
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36n5vp2593222
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 08:43:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C0dvlxNdtXBQc7L5aEOHvVD/SdJJUebj7mvIl9PTGvQ=; b=KHlNbhADYGmbB0sa
	XNXSCAHDUOwlayWIUG5uagIla1a7r8C1VwK03unH6C4bU41yuBSUU9tYHWf8xJmv
	5m/cInjusUKw9ab3iI7olpnQ/jr7F+NbWhHU1UNWTLCubV0VkTp0HyUhX1ujdGFk
	ItJtCitYHGuri43SOuliPO42qPJdXFdifp8+nkJ0MIWqO1f8lztVnonY1+JOymgb
	8NpL5vtXiawzyYNZtITdHGKG/yoakOndF3Ln/BmR6x5bSGlw0bEXKVuUNHGjCkcC
	rCrnSTi8VukyfWQOvnG3/0T1Pnbr3eoQTqGiMW2TGf35n5j8IYQS3XxO5DvOaXJZ
	Jaue4Q==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g40f2g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:43:03 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b587df8d13so337232c88.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 00:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796287383; x=1796892183; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0dvlxNdtXBQc7L5aEOHvVD/SdJJUebj7mvIl9PTGvQ=;
        b=jwHoNbWxgkofHYvJd2t7Sv4ZQkBWaPbWDAoA7TJhqbXicUjoWLWeOkciwwSjTNrie/
         Ww9ZNHnF5JtDx2g+EfpicVWq+QSZARl/XFv+dsO8gAOeVesTcclVyJjVzVOqce2zukOA
         3Ka9fjNE33PoGR9ZOECe8Y/mOvo4P2S13s2lur9b5gnvBB+akBxiV7BgR+IHEkA9U5fL
         TiIsJmxmIRFwMgQK3nD6JyiBEyp5zbmjOX5SJ6LL1/4S3LlUuST1NWcfvHHQrSgj3sxF
         WqBU3old5dOpAOiiUnXq6NgvM4W8nMrOQntqCV35UwFl94peQyfJCmK7b/7ahNdw22TJ
         vvAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287383; x=1796892183;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0dvlxNdtXBQc7L5aEOHvVD/SdJJUebj7mvIl9PTGvQ=;
        b=buR8HCI1PtN3pChbwPGt5A5vKelK07/+oWWraLIpYtDL4BLv3ZLP/62GC3nZ/viFif
         HE1pok6O8B1lGtx8ksyhl4zPY0An4dcxujsnjvRQQAJfOwTb2gURyIuzT7sqWpiczivl
         cMv1/xRqBkXoYCZvGs9wnapVFpi3+ZpG2/T4Ey+pFowk4nNr6/3H3ZsD+6aPqR21gCKd
         pATBqGPXiv3/eHmb3i8oEldReQoueWF1k/b/2Z2KXX+3xyfbO6La/9ISUu8CxMAP2lDt
         wRP7CCwJPtbFMhM2SgEVLPnWtNk6CCC/9x12ldxCub1dwHFhvZbyj+d95HEuxCv7KD4D
         35SA==
X-Gm-Message-State: APuU4Z+1UaBnMMYm/gpW8ujfxYL/UtrEdZnKdke7+/ZN//NanyWfxAFU
	h4qP5PHw7CLTBGAIqK/8KjoVSE2xkW1wI/9f90YPL+qMARSlTtrdjlje6RwVfBgPleqS0uD60Cn
	6wFr50D47/uSmUChX0VeI76Q60l+0dTuV//XI+5SgQMR0pJuQKoiv3+p/EUDjLe3Juw==
X-Gm-Gg: AZFdTZfXNT6KJvV/ASa5keGsPkGk/DUml5q8Q0s5AV/o7UWEbeZip2cCtv5qX2Ban+u
	VNnQq6lH9VNhwAqUM8Fw3JC8zdmcBD98Z7eDsh/ytrJQQQ32u0PLDYbkYsuMKV3Sxy6xIqM3C7h
	onUhVS45Nu2DTVF78C54SOWRRASCsabYqHAl3OEJT/m6AgS0obsPwYy387kCYy5xmgiseHQNVvx
	adSrbSmq9sUIUIRo2cM05PQK+JVmSiGIaD9UdleLmEpyhZu2VNtOV+3mdgui+MVMieM3HUKnk6U
	T87GovvWgcz15oKU696hImjgrXDE6drbVZUAfUgktJuYVzPn3O8Uf3+yNrQ78emlK1v+1WMHALV
	jpBcrBerxypecnPVRgrAlajFKZ0OPabh6CcsWMukmR+hExt8B4y0yCmnSWbCtWMqBNOFZwqyhzT
	Uiq1aTXA==
X-Received: by 2002:a05:7023:a8a:b0:1b4:4284:8258 with SMTP id a92af1059eb24-1b5ceda9ffbmr1534919c88.15.1796287382420;
        Thu, 03 Dec 2026 00:43:02 -0800 (PST)
X-Received: by 2002:a05:7023:a8a:b0:1b4:4284:8258 with SMTP id a92af1059eb24-1b5ceda9ffbmr1534886c88.15.1796287381889;
        Thu, 03 Dec 2026 00:43:01 -0800 (PST)
Received: from [192.168.0.172] ([183.83.136.190])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm163692376c88.9.2026.12.03.00.42.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:43:01 -0800 (PST)
Message-ID: <8dd555e5-2d71-4420-9739-49fef65238a8@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:12:55 +0530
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
Subject: Re: [PATCH v11 4/5] media: iris: Add HFI metadata buffer delivery
 support for Gen2 encoders
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-enc_roi_enable-v11-0-c00b95ea1b81@oss.qualcomm.com>
 <20261120-enc_roi_enable-v11-4-c00b95ea1b81@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-enc_roi_enable-v11-4-c00b95ea1b81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b112b97 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fjV5My6G2CU5Xc20peYewQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=6-UqXytDwC4VkIDxTWQA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX2PQWLlBdowk3
 soidUC/yL1fo1f2SZwREngpbJxkfNlHfJU64/6WHKVsa0G8dFl5GvpgMkmBmyaMo/ax8zJTR6DA
 vVC6o1smkigSJobSQc8ZgVv+JaSuyULsaGVB/uj+mNzvRJ4pT6ixOaUTa6zJ86WrdVNPu1CxtYa
 EB9y/8Na1ZzfDIh74szE1QYLBug2F5yqfFBejruti5nfHXX6dpYjBUpaitk1IdnjqzCMkV8ciux
 waP/Pr1A47NdhnoVu4IBjitVPg5daAm14wbRTYtM6p/8acQDSh9rUv5SY5Kz0IYLiEdnndh6K2v
 mkahQkQSPEohofCQvkJfE87XACUEB6JMygzg68a80SyUDI7KhgkPwzcAZWr836mELjp9FLoiI0K
 Gyfn/FLtC64NLXLIcKA7bry+MToriF43hMmqVjVR3W9PyKLzbFORMPx36H5V7z/YYyPFqrG+rWx
 AAXXze+uNJsy/QmGynA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX/VHt2HWVE++m
 OqlK4Af+WL6+l3RM/iFX+AWdtVY4Ybi5r4uRrQ4Kz1/VVbNgVCDNZfMowS/ZgtMDejtQy2wcNIW
 mfOZuDDZB0qguSGz9uVGwYbVRpMNBog=
X-Proofpoint-GUID: v4mbtPaC691v5JQi9StcOALK6XwEheAJ
X-Proofpoint-ORIG-GUID: v4mbtPaC691v5JQi9StcOALK6XwEheAJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030034


On 11/21/2026 5:15 AM, Deepa Guthyappa Madivalara wrote:
> Add the infrastructure to deliver metadata buffers to the HFI firmware
> on HFI Gen2 based encoders, used to carry per-frame ROI delta QP data.
> 
> Metadata buffer structures (iris_buffer.h):
> - Add metabuf_header and metapayload_header structs describing the
>    metadata buffer layout as expected by the firmware.
>    HFI defines (iris_hfi_gen2_defines.h):
> - Add HFI_CMD_DELIVERY_MODE (0x0100000A).
> - Add HFI_MODE_METADATA (0x00000004) to hfi_property_mode_type.
>    HFI command side (iris_hfi_gen2_command.c):
> - In iris_hfi_gen2_session_queue_buffer(), after queuing a RAW
>    (input) buffer, check for an available BUF_ROIMB_DELTAQP metadata
>    buffer and, if found, append a second HFI_CMD_BUFFER packet for
>    the metadata buffer in the same command, tagged with the same
>    buffer index.
> - Add iris_hfi_gen2_subscribe_metadata_delivery(): sends
>    HFI_CMD_DELIVERY_MODE with HFI_MODE_METADATA and HFI_PROP_ROI_INFO
>    to instruct the firmware to expect metadata on the input port.
>    HFI response side (iris_hfi_gen2_response.c):
> - Add iris_hfi_gen2_handle_output_metadata_buffer(): locate the
>    metadata buffer by device address and transition it from
>    QUEUED to DEQUEUED so it can be reused.
> 
> Reviewed-by: Vishnu Reddy<busanna.reddy@oss.qualcomm.com>
> Signed-off-by: Deepa Guthyappa Madivalara<deepa.madivalara@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_buffer.h     | 18 ++++++++++
>   drivers/media/platform/qcom/iris/iris_ctrls.c      | 16 +++++++++
>   drivers/media/platform/qcom/iris/iris_ctrls.h      |  1 +
>   drivers/media/platform/qcom/iris/iris_hfi_common.h |  1 +
>   .../platform/qcom/iris/iris_hfi_gen2_command.c     | 39 ++++++++++++++++++++++
>   .../platform/qcom/iris/iris_hfi_gen2_defines.h     |  2 ++
>   .../platform/qcom/iris/iris_hfi_gen2_packet.c      |  6 ++--
>   .../platform/qcom/iris/iris_hfi_gen2_packet.h      |  3 ++
>   .../platform/qcom/iris/iris_hfi_gen2_response.c    | 27 +++++++++++++++
>   drivers/media/platform/qcom/iris/iris_venc.c       |  4 +++
>   10 files changed, 114 insertions(+), 3 deletions(-)

Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
