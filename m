Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631093;
	b=Yao18mycpQNe0U0k3e8eg6UTTkd8g/yFFmBYGp9TikyT5lm/qQOqymvlfT7V4s23sor4
	 pd3hlDThkjnbm/R4CJ19BezQsdBV80uj0gGDVmY+vei2ZZie0BkUd763gfGeaMIHCw+V0
	 Uh4WfUVnlDZ4WehoVcCcSW80GdBuNrXPxzRQc5UnFPNYkIETmQeBSTNjfEMV1E8ztJdL6
	 VyK45rNLAkL2Z9HOFl/B2H8HkOReNnmnE6z4iHkXERFkI5nQj/tzwiwQ3zLeEhgfYW0Ge
	 tc6Yzu0ZsJL5bF/4OWJl6u0UsMOjfFAajMG7SkSrh45CnoAcTaEkdkRzRO+iXVC1fsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kbth4l1rGtWk4+kxikxZEHM6ZlOn7N2njaipHd3rmcE=;
	b=Fn7iWUvLQ1FOUC6ruaWeqstW7QeY2X3wbHwKDmhh11kaiwGb4Sm4naK9FyHxsO2u7+55
	 HjXDhXr8jRwMh/GjAAsrpVYTSstH0W9UYnj9MHdifY9zElt4wxHc0f2Uq/XOVDCe+GdBL
	 UM5FzU1o89UvWpN6BMJsKJB15hVo9Ax2S1sKSDN6pD0FKkhYs2oyWHiKbtb2qYRpXEDEf
	 PQVLJ/bsmuYGvMvMQjk4r3EkKST2ff0kxskTRreJ/UVxFMYGpvckeP9kEnSMigl3+i7oZ
	 sIQGr/G2dyGuuH6eiHKswTUuzrVH75IwL2kQn5lKe9Jr7/HDZiZFRr2o+BPvbTQpjBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZB133yyL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SgFjZ6tY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9D1606A326
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 08:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9D1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZB133yyL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SgFjZ6tY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k2V32543454
	for <linux-media@vger.kernel.org>; Mon, 7 Dec 2026 08:11:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kbth4l1rGtWk4+kxikxZEHM6ZlOn7N2njaipHd3rmcE=; b=ZB133yyLBoi+P8LK
	0kx07U4NLmnmK3DRIUUBlxPRtq4+AkpFuTuxi9C2/PRP0WyYrgcVkcwsrsjV7M8T
	dE29+BRN2q6fBL5xq4ugfXHEEsNq8nJ8ZqFZhLR4SwiJrXh6OugyDuElhl5CCCor
	BCoDvMyZ9JQKIxBVa9+B2VC6KU4ZC05NdRhE5NMLZkfS3BGOXXa7uOcEADyQqs/x
	hgdba1vrhawVLfCrcmapSuEWwKPxtJLZEF4h+cIcImqTDqGWQTeb5UF9dDxwilwX
	yDT78QvLUrVue6bUTZcovA8wPc8TrNoIeuXLxwpcdMpUETRq/RTqPIn+H2MCKMiO
	RNcBHA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtpj6p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 08:11:31 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so43541435ad.2
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 00:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796631090; x=1797235890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kbth4l1rGtWk4+kxikxZEHM6ZlOn7N2njaipHd3rmcE=;
        b=SgFjZ6tY91fDzZ/h04eoZCF4KBVxeWTn2Y2ZTYNi1GDpjwJmFzlXTx5ieS6Cl19NyB
         x/AGRvbZroShhmGsofyPlTawWH19dKnckPOb0ekbGd+xorrtzXTJssZqBMlC2dkYfwsi
         F2Ks93DtWcYrb8Ce8op62Dg2QGycr7ec3q+qWZKbua1i1GLMp4KRMMRUfLl9RW1a4VF3
         +Pm01eT4TpjFMDOCpolpSck0OoG8kUz1EmoyTJGT6Da+2FiZBZLfjkWL7RWYP85OukLe
         UEYG6n/YzJd4VKbdGELuwB0HfRTHpxnld/kQFf/NBnwcwsT3OcISStEtNA43uF8xZ/DT
         2KUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631090; x=1797235890;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kbth4l1rGtWk4+kxikxZEHM6ZlOn7N2njaipHd3rmcE=;
        b=kptUnb2K9ZPwgRBWexPmVxTphatXxtJsGqu4JQ114EfA/vVJvrAnGTcoGMiw7AJ9mW
         CWOR1eWUeED35I39VTJjfhl0/pEfvFLSuvBkDqOCwtryjDlkTGPXAmxLUh4AokCc82h1
         /rHYQPpIc6p/l+JbrojNyG2hTzjVgHCiUbWWk5BuFu8NyHWRhmlCmYKo/GkzUL1ZirNV
         Z6AP7MsjAv7wF+ldPG0FCJiWeVYEz+kKMjZ8BvmEVr7ZUWVA/Vi9NsQ/oJ33oNAQQgVD
         DKSEfeEe6Li237kn2KZFQu5CvFG6Xxqlri+8noJRUQcn+nZiMpTyNLq0NcVGWhqE7lB4
         /J1Q==
X-Gm-Message-State: AB4q+uGOUiWKc0zKFX6UlpCAxRuDUhN4z9zgFNlyrUdt3fUK2OO25L8e
	b+6nUV1M3oV6RBZs9H5NWeVcsPTd3WprZNuIl9ZJza4xXm40pEyfqXRbcbdr7bbKB/mveaaJXWn
	035ID4kSL3YT4gtpl7UXHdR+hRBT//P5jplGFkkWZgZG3hFSaiiys15lByvH9vdBnKA==
X-Gm-Gg: AZFdTZccjBNp3wlhKqtxrMXB1N/AXYFpJ+fzGUqEWVOAz/qQitCB+H/qAMQifvDTdh1
	md7WZXABll351RDCeF+7hz+t4MgumSCyjIJOGIZtuWYwD3g811Q9iEv1/J7Kyyt8ZjYYySoNiNX
	vVC6uKaj99DqIFFWAFJaxKJz2tkxPPLUD/oUARVFNkf5y2RGCyuN2KHq6XQP9XgAin4EOY5C4wB
	NNVcXSX0xPZuMnYsWvDjKJMyFNNCHTNhC1HH82sGouMwfrvUZpez9qRdnysl7N6o4V4lBYUHAdl
	cTN95hw+CWKm5wdcZRI5Hkx+GHNifgGKysCzrXWdyui+1KahhnN/pWu4d2qhf0WD28qj0uiYcfb
	4ZP8mAZ3d+xkJijM1T0bffhG+X5HZLY84eVEnoaiMBt0LylzBtQSfoOzGrieWCbD/7LpIPlzyYY
	CNSMA=
X-Received: by 2002:a17:902:da90:b0:2ed:21fb:e764 with SMTP id d9443c01a7336-2f1ba13c22dmr97789565ad.16.1796631090340;
        Mon, 07 Dec 2026 00:11:30 -0800 (PST)
X-Received: by 2002:a17:902:da90:b0:2ed:21fb:e764 with SMTP id d9443c01a7336-2f1ba13c22dmr97789315ad.16.1796631089829;
        Mon, 07 Dec 2026 00:11:29 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c626sm43216475ad.35.2026.12.07.00.11.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:11:29 -0800 (PST)
Message-ID: <f183e2e3-5c9b-40da-a235-764049ef5927@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:41:25 +0530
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
Subject: Re: [PATCH v2 12/13] media: iris: accept gen1 encoder output at a
 non-zero offset
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
 <20261204-iris-vp8-v2-12-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-12-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX0198TBsEPfzG
 Vhepydxlm9Ge4gvmJ8Sv2T6BZGsLFkeYn4LySbLhSFouau3FFSyt41ddiPZOglrNDjvAXiNkirM
 ScYQms0LGjnAqz0ysUwOMToGW+9s8hAAuh1ncAT8QoCgHIRfcJW3NFO0oxpcsQWTAUegTHty2Pk
 hFySz7baSV1dRuNEzFe3dfyBppKiZrv9DCK/A6YYqcZHy9zhxEK2NMCuDMt2xldeylsBNKC0wOc
 x0/rt2NbL7nEkzTfWeuRlkXG0O4cMpmIohcqB+PMU1nBVICumWkeFaGnCJ7Lwtb7abQYlR2Gv0E
 F6tOYb/+0gl9k9eWT7xA5TxV1J9Z4WBS332UC754xSoVNyq+cssN9hvSsrPoSL7eN0tLHE4O/vN
 t5VAIuWP3AeTlzsBf7i1sqSzDIoXAe3W7ZozVcsN7PNVywvoYlIPS1EReG0WAdp+UXCwJUhkP1Q
 xmbLbpKiDBXz7O3Lssw==
X-Proofpoint-GUID: U8PVQ4RipROVQvVvbkFGZfZZRHTfpPA_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX1JoPrOizNqod
 saT39sq1bbk45bFVKkdYEtIdfMUi1flmp9K+UAuamJGnHrS4SVd5P8BF+1pEKMPxQHjcgzcQXWw
 ijbnDW2ypllVyPwZ1O2x6sQEQ9h+BDY=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b166a33 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=FQIZhgJsgb4uwbOiQGUA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: U8PVQ4RipROVQvVvbkFGZfZZRHTfpPA_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070022

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> FILL_BUFFER_DONE handling looks an encoder output buffer up by its tag
> and by the offset it was queued with, which is always zero, and reports
> the payload from the start of the buffer. Firmware that returns the
> bitstream at a non-zero offset, as the Gen1 firmware does for VP8, has
> every frame dropped with "error in ftb done", and the leading bytes would
> be reported as payload even if the buffer were found.
> 
> Match encoder output buffers by tag alone and report the offset through
> the plane's data_offset, with bytesused covering it as V4L2 requires.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_buffer.c            | 3 ++-
>  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 ++--
>  2 files changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
> index b5588fd8997e..da8f3bd37f76 100644
> --- a/drivers/media/platform/qcom/iris/iris_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_buffer.c
> @@ -920,7 +920,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
>  	}
>  
>  	if (V4L2_TYPE_IS_CAPTURE(type)) {
> -		vb2_set_plane_payload(vb2, 0, buf->data_size);
> +		vb2->planes[0].data_offset = buf->data_offset;

After this, data_offset stays set in capture buffer. When userspace
queues same buffer again, I don't see it being reset to 0, so old
offset is sent to firmware in next FILL_BUFFER, together with
full buffer size.
Could you reset data_offset to 0 when capture buffer is queued?

> +		vb2_set_plane_payload(vb2, 0, buf->data_offset + buf->data_size);
>  		vbuf->sequence = inst->sequence_cap++;
>  		iris_get_ts_metadata(inst, buf->timestamp, vbuf);
>  	} else {
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index 8de6d86e7c66..4d4bd5fa92d0 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -533,8 +533,8 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
>  			if (!(buf->attr & BUF_ATTR_QUEUED))
>  				continue;
>  
> -			found = (buf->index == output_tag &&
> -				 buf->data_offset == offset);
> +			found = buf->index == output_tag &&
> +				(inst->domain == ENCODER || buf->data_offset == offset);
>  
>  			if (found)
>  				break;
> 

