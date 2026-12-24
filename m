Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082862;
	b=YkOAhYqnEPPjPJEv0Ka3GwPfRvkrR79V0/n4HxrlJy46hVcZBppNlhomEicUgHXh857Y
	 pfKUcO/Owty3VdsTjcQViY4YYt24T3MW6TN6OLy2KweQS787YIgrTJu5ojHZfZtAl4atE
	 SVsJ81qyF0/LEXV0Aavtjqne1m7OdHpeBsSp0ghsKQ0UxUohT/P8RkBeFyeGjNKv/0RTA
	 k+Dw8AccrvHCM2FBCy+FZzXj9ihrQYLxadwCJ07l2TcnLCQp7qIh/qTVbY2kKCvQBjksb
	 5iWcDSX64Am+yksZjD8JOuW7PyCuautuidFp2zA08P4yuEuynNtKq/Aqqn6/yQYRJWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082862;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PpOrm34y22nXGLouZysQ27xKVO4FYMSljMjseaJilVU=;
	b=MAOUINRBegrZyVgmiCyqCWp6LFNgazkjeMhhht2DkZZjz0kGo018w0dCr8w2ObrV/8ga
	 JLaL0zArhSw7Ruqqr2rVr07YvkHAJhzxaaf2ehtUI77QDZOo7JvSt2msF6wa1b9YC2n0D
	 HGxAhS9+JtE4KpsSDWTlmGQWYV2RFb/fvET7lPjhKk0rkDVhuPiIGt/eyuBKG7WqK0vzZ
	 6/ui5Sioyz35DxGUEV/vkoCg0/v+0Ax7TCXkHOtAhHfaoSM+QxJbc4JWWKMZXqUjmggzo
	 62pS6t35mkRHCGa0iH08F4FOUwPkwY8iTY8bvweKmBALmFX25RJft53ZB1gNyOIhikA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TuSK84Vz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D2Dxujjy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E0F606A31A
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 03:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TuSK84Vz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D2Dxujjy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aJ3x3212597
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 03:27:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PpOrm34y22nXGLouZysQ27xKVO4FYMSljMjseaJilVU=; b=TuSK84VzV9CT9ByP
	eH8yAovMdK2zZvS3dhAvBomvewE1R88tEy+0Cwqt+VSfjpCADEEmdK/+ddcJ9lqi
	IayHs2Xzo2PWf0MMdJlGn/W6ykgdxLWxfirFDztlP8vLlCs+Edf1GpIee18vQUSG
	88oDS1iOof5BmOjO13cB8EhzzPrXrjNuEAJzS5cav1gDw+hiytUQbtX6LnpXak2L
	lnio3+1GlmGea5phWDvO67fbgJu1VkQj3L5wpPwrSmfSxnkF/8Yz/dBWqqFDDItK
	trPbAtjYfCIMX3USzjwrF8527rPrmvmMXF9RKPiBnec9gf1Lv+8x5fMrElClPxFj
	464JGw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbct46y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 03:27:40 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2283d705fso1371771b3a.3
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 19:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798082860; x=1798687660; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PpOrm34y22nXGLouZysQ27xKVO4FYMSljMjseaJilVU=;
        b=D2DxujjytSKP6fyqkXV7usOZjjREttTpz2DoEhon5bI6Hl5Sw8QdTPhWAH66OY8QxH
         DIM2qJmCTMnv4BuEZdArSsYzCmlOv1CbGG3iq7Oe4xmB82TDJ+4OeQQZ7hAUGRlmOOXy
         Lu8Hp8/EDgTlgEem5lF2/x7IumSdMKZhn9PEOSioiNy5XOgd4rKz0OuMNBGwZUaIv5Ok
         80+vC/EWzDVWvvQVZt0xOuoar3tr3HIPS1KFb1oobl/i4BszK9QN9xVIhv81LhImoTF9
         uRtaiJljn/ykiQrY/69sDutPFvztjeznaW/AbfIaWK+0If3J9auNTew+NRFH0Ds6xoOx
         XEgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798082860; x=1798687660;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PpOrm34y22nXGLouZysQ27xKVO4FYMSljMjseaJilVU=;
        b=IbE4nJZkCcMIktbK0gv4iwULc828FuI+snGFueaWSmqXef9+MWljg85OixC0TyyPqr
         GqJi0JQEQuvvBzzeA71JUtTZgl006lmwhwT4wP/VFvVc2yeNAKsr+Na+D6/IHBFAn6eH
         F0Fk37qEOpDtXYQyLbXWDmx81GanxCAPE3/J0dXzRGUq0AjpP59r1wkW/GSVtD02f8Op
         W3KlYihK4RfesezQjAMDCoLoMU1+/uJRD3vsNG0An5iMe9rdV276sjsYmzPIT+TuMnha
         JuTKvAe2nygy1IuJ/UNZCxQKwWnoaa9M3KkFCiGUsZ/pCbIW02Ke0JA3Gs/pfYq+uA9Y
         qchw==
X-Forwarded-Encrypted: i=1; AL+hErGfhW/4VnQDUFspGMl+xFiVm2GFYWHJeIESHYTWewfWMenyqqbIYD+vekzAB4FDnkRAgyXdQCGxkoOZng==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFOTDEzqvTz4LC1fo0BvfDkoWdnsGusJO52CIQsTLXpn9yJ/Y2
	wo3FEVWlc9Dv+1baDTvvEHP54jvTwYOaNnCNOcX8cg8pTBSErz1IOHnPRxn5w5Dwpg3t0PzIz7u
	fD+I/nDRYTaq/lQ6pIoHfscAjpSpBQiPaCH0dwfPoH7kJGxuWPLfQWmC2WQ7eUS/yiw==
X-Gm-Gg: AZFdTZefZ981LPqRpKDCkyPv0HdMRIctaiiWBZyQG5Cz7Nbz62Vws6uOYLVnRE9hws8
	Ug3lw4+d2Wur7+ipNIbBoJfDHSCn4Ll+M8wTzwWy3d4b7GS6qZl1e/dA4It9zrnSdlVIp9sxmdN
	eV7Dnf5D2IqVco1Ab+midW1FZlGlqgoNAE10fAwz2dlXkQ/+QZ6295/BjBkcQPMhh/UcWsVy6TQ
	xN1Hqqr+5rgnRCRbCBnuHD91jVrmMRTrshvGCAz+fZFkIWIs+HrR8lfbSfkpKot0aJsR9PPQXj9
	zsOMuSQe7p6i/2aGLPb5PMm2Fjeto3xyJqPhMGF+S3tX7qvJl4hbtnoyxyimNFlg45k+Ow6KtqF
	8G7Phka8oSVKQELcwiCYFpKmPTYYmYaShF0PtbHSsrbTMEGgi8QP5bqdt+ufPWEyI6HOslXHHv5
	7tXuM6LSaQaQkL+Q==
X-Received: by 2002:a05:6a00:99c:b0:8e9:5d4b:4346 with SMTP id d2e1a72fcca58-8f274da62e9mr6422407b3a.16.1798082859547;
        Wed, 23 Dec 2026 19:27:39 -0800 (PST)
X-Received: by 2002:a05:6a00:99c:b0:8e9:5d4b:4346 with SMTP id d2e1a72fcca58-8f274da62e9mr6422388b3a.16.1798082859033;
        Wed, 23 Dec 2026 19:27:39 -0800 (PST)
Received: from [10.231.216.253] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm12139053b3a.22.2026.12.23.19.27.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 19:27:38 -0800 (PST)
Message-ID: <10afbdee-1e4e-41ad-95c4-85bb6b5ed4f1@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:33 +0800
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
Subject: Re: [PATCH] media: venus: Fix OPB buffer size update on resolution
 change
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Tomasz Figa <tfiga@chromium.org>, Hans Verkuil <hverkuil@kernel.org>,
        Alexandre Courbot <acourbot@chromium.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-fix_drc_issue-v1-1-b71aec516a0e@oss.qualcomm.com>
Content-Language: en-US
From: Renjiang Han <renjiang.han@oss.qualcomm.com>
In-Reply-To: <20261216-fix_drc_issue-v1-1-b71aec516a0e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX0C0gN1jmeRn8
 lpa3LGuWsrmegVSOf70EQn30OQe3sHFFTnDb/jErf5CVD/ABKUBgcPoCKEnpQ22hk8pDzlftkJj
 ShIXABxOcHJLCxvyWH4M9M6mJZFtexw=
X-Proofpoint-ORIG-GUID: EDzfcMhx5WWc_ftRwZPCzjkLPOZZQZ8S
X-Proofpoint-GUID: EDzfcMhx5WWc_ftRwZPCzjkLPOZZQZ8S
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2c912c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=yZoyXs4di9v815XzTpIA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX0isZSVDIcVy6
 LHLfed1I96QMSDaj/YTAGa/yY/1654rk49d3yZmLKTU8WMCEV9Ll62/LWnaCC1swdRFscx/tDq2
 cBm9zWZ8IHVGdBR8oa3QdHl3ZcMxyB336ASZD3dwXenl1ncrywu4i3Ae1jv6fu4YsWAn9MXTo+V
 kAywQIQHbvQrIoN3EzdsAqeDiV8juGjA3Da9pS0P2sqseo2veohpCumzciK7QUMPJkcN34GqVcA
 bPvtAEJh0pb8EhZOeYngxATo6VqnGCDpLHY+HZQcXFyQvRz3xoQk1rrYZZIMLCKD3Tgg2kL8vhC
 FNbqwmWL7PN/qz0yUY7UEX2A6YhyqAWcliz3cULDhmO6OAWaZEq0JRAbryTgJ6xruxfIJnvlE9D
 ArXp7Nhwfltxgpox3szmSAOExgupWHN7GSldrzS6WzS+ERKQJ0LXCu/a7OCoTzRbJmSrvQzdbzO
 H6soHNXBY3vRinHysHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240013

Hi,

Gentle ping on this patch. Since this is a bug fix, I would appreciate
it if you could take a look when you have a chance. Thanks!

On 12/16/2026 3:14 PM, Renjiang Han wrote:
> During decoder resolution changes, vdec_queue_setup() updates
> output_buf_size regardless of which output buffer type is used
> for the output picture buffer (OPB).
>
> When the OPB uses HFI_BUFFER_OUTPUT2, the new buffer size is
> stored in output_buf_size instead of output2_buf_size. As a
> result, venus_helper_get_opb_size() continues to return the
> buffer size from the previous resolution.
>
> Fixes: 130c0117e853 ("media: venus: helpers: add a helper to return opb buffer sizes")
> Signed-off-by: Renjiang Han <renjiang.han@oss.qualcomm.com>
> ---
> During capture queue reconfiguration, vdec_queue_setup()
> unconditionally updates output_buf_size. However,
> venus_helper_get_opb_size() uses output2_buf_size when the
> selected OPB type is HFI_BUFFER_OUTPUT2.
>
> Consequently, the buffer size from the previous resolution
> is used during capture buffer validation, causing VIDIOC_QBUF
> to fail with -EINVAL.
> ---
>   drivers/media/platform/qcom/venus/vdec.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
> index 4b8bd5cda2dbac88aac3ef638243ba8be1b6b45c..3dd98eea8911537c92b8887f2b8ba3a024c9f9d7 100644
> --- a/drivers/media/platform/qcom/venus/vdec.c
> +++ b/drivers/media/platform/qcom/venus/vdec.c
> @@ -1011,7 +1011,10 @@ static int vdec_queue_setup(struct vb2_queue *q,
>   		sizes[0] = venus_helper_get_framesz(inst->fmt_cap->pixfmt,
>   						    inst->width,
>   						    inst->height);
> -		inst->output_buf_size = sizes[0];
> +		if (inst->opb_buftype == HFI_BUFFER_OUTPUT2)
> +			inst->output2_buf_size = sizes[0];
> +		else
> +			inst->output_buf_size = sizes[0];
>   		*num_buffers = max(*num_buffers, out_num);
>   		inst->num_output_bufs = *num_buffers;
>   
>
> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261216-fix_drc_issue-4b9aef18b432
>
> Best regards,

-- 
Best regards,
Renjiang Han

