Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630438;
	b=Ej1S7+HFlb+bbuGNvC1fjWk1Y9QDHdXXn3mm1OizaGvG+cp4LwOSPRkmK8ONNokbLzBU
	 bMw1L5jDxEqcem6bGPeVhlmoJv37MeZHxtVaEBBr0zl1ye0OTJ6vAVGVovUbRmj0B7bBj
	 QuNBwZFg0Ec6+1el1LvqhZ4qzDU1UsTo3v+z8a6H/8vefyJrMqTeD14N9zHH9xyYRec3X
	 BeHS8YDNJCKoJ3P2kkz+6Yhc0nJAR5rNNjbregIpGRrnlUELPFEdz2SKt6M5sETXPDukV
	 LQ1obKHwv/1Uvl1w8g4PI18Ooitd5LJe4hhdlHPeCvj7IkHpgJGYj9DfOpsnJIevYng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T2qIr+I63cqo2e1u5aH+CR+2lJYCAkUxO5rm1JZLUck=;
	b=zcJUz9VHKT+lsZqqYYlr8IM/yt66sJeN+f3sn4iAHocDFoJNTBPqL9SUtASCZoAONrO6
	 q/rQLmo7/Xegekh10c4WOGw7PfTqMZSdA2+JYT8asq65AaHihmfBnZyB97MPDvsI+f+NY
	 mRi1Csy/vB+eRhstMHjB9+UfHuu5hFVXRVeI7GbDgKA1108Psj0HM8p/3wH8Qnew8sWIL
	 Ij+pXFDxXrGr9Rr8UiFcEX0vt4Gz2An7CVO1KOMyOo5E6CYK3KN2goz6pEKAHkMX0q+DE
	 mUVVnjm0FtmiOhhoOp2S0ukl8yjFYfPtuEgNxRLqVQehK2VtQsNhSTd7GEeGq2MB6cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YkiMJNFR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=USYLbKTA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEE9606A333
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 08:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EEE9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YkiMJNFR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=USYLbKTA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kQTm333806
	for <linux-media@vger.kernel.org>; Mon, 7 Dec 2026 08:00:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T2qIr+I63cqo2e1u5aH+CR+2lJYCAkUxO5rm1JZLUck=; b=YkiMJNFRKhs//YRA
	NVHfl1Bmz6Qzx+Hlnu07caYkj45A5fqxXEA0eYi84rh3S+KlXTNJ/SjkxWMwBHgc
	IPZ3kr9+anUCfl6fTiPZzJz7pUSIwKEj5Xb8Bp0fMs0hQ73WWwXTzd00SXwp0OnE
	RyY+n8dlnobz9aNXWtD+Q0c08qugUC9QLGL8e93p3hWWTW0uzRS/fRIZ8HzODpae
	15ku937vew4BhEnTLUU+FU2QGxQAzEveZi4GlI2l49RDwvYvj5uFXzQN9V96cAco
	7R+O89+swxkAWKsdwvWqr3ZF4jQuyK67NaduTPw1yJSIvHkU0MoR82JBiyVxujFE
	gKyvMg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9gf0m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 08:00:36 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so23040365ad.0
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 00:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630435; x=1797235235; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T2qIr+I63cqo2e1u5aH+CR+2lJYCAkUxO5rm1JZLUck=;
        b=USYLbKTAuojnAjiCsucTJgr1ydwOXixCdu6P/UKXxrrDLL+fdBx/VUJgWTO02v2Ppt
         3jL3+/GQ10ITsDZrRZH3+bQGUZ3pxz4Xx+BJkOLqlMtH8wU/+rUL4oBjZm7/aySDPHCQ
         L5KesE1UFNldA3xVgBd4xQWI/So3GkvqjcqK1Qr+Rwl/PhAKGfpiiJmzVrVAaam+LuJy
         SOQK/i34KWwtnPVDfpu1CJ3kMEqHvVxlOwUX/TV6RTSxd5/kB6e8SRjuMLI4aOwi/0YH
         rGgVOYVTdfIN3mDdf3AstAbxLVYuUUjLmeAJuHgB7i6OjxNWkO0AWtcWIunzSQfPe/H8
         pk3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630435; x=1797235235;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T2qIr+I63cqo2e1u5aH+CR+2lJYCAkUxO5rm1JZLUck=;
        b=W0QiNGOygViuzGmDoWJ7nVORBZBIY7MkfcmRd9t8mEe6DqBua8PRJpoRK684zfj7Ey
         Sp1CTMvxA5CYxjdovNmH/y0Wl2jtwYzVUy3+NIseaP4ezIZ26tuh26fVj30q2Kznb+LT
         cwsy9NO+oOMFw486UY27qbC6rw6yK3YUkKZCDcMtSjWfbYmp7XMJaL7cwOQ4w54USLfJ
         U/pF2XxeKjewgciAG9+a+ciWMM6qqM7xT+Pmj5cC5VksZ9ryGf+IiaOtDLnT4+1qqtLh
         EoVHGmFD7yYBoAtVYjivl+PesbXpeXsgoV8d4X4L/4IADWgwNNi+5ueC76PgsbAoMUsV
         qRzA==
X-Gm-Message-State: AB4q+uEsUxcgrkaoLKu/a1zaWxNIz6/mUtJIAspfFMiVGW1Hf14Co2ns
	UxiVcDx91uIj+B4V24xHkubh32D6K13qrDwvdlUazzQ0mCDB9ZvvF0LN0dCaZwNdMGMpi51UmEo
	L4y1OMp7ylUoYOoJdy2HnkkCQhrHTEC1OsBA5FVhjuGjQ3GLdH8oIq8D2XsOUdM8SoQ==
X-Gm-Gg: AZFdTZcFwgD/luIKWRhIcF0ic7R1xFPCLzjXwMaiXwbwlv/beYmhMyTjbnsHl/cCj2L
	Y/Q6DD+CjVfxEeu7ElNvHibuJj5/yEtATfFJsW+8LaS+VoDEJm7aY8a6TaTfTjX1GqJqzNyJoUs
	Pp0dhKBTKPqDGQm/g3a2T+FQfpLkQPEIu19B3vx6CSNpfeos3DzA8AahvqnLQB40hk42GheL8un
	p6BUIx3qiouNlCiIrRWimXIhURkVMlQj8HwSuE0oWlRHhBAQF80wnrZFWZB0s4PbwkoI9u31iK6
	8q2jFHCZ5mkAsP5VZHN68ikpkJhVzYSIEjbmHMSY3gtZ0A98Tn5LeBYiKjf7OtlsyK0tUgDNXQf
	UD+1TMrIWT3Xiw87uDV7nC5587zfQVhqhYlGuEca7QLY0VTsUmgdZKjs04KvyXw2nDkg9QPcET2
	Y4Jjk=
X-Received: by 2002:a17:902:e844:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f1b9ffe454mr98599645ad.5.1796630435052;
        Mon, 07 Dec 2026 00:00:35 -0800 (PST)
X-Received: by 2002:a17:902:e844:b0:2ef:e97a:917c with SMTP id d9443c01a7336-2f1b9ffe454mr98599375ad.5.1796630434439;
        Mon, 07 Dec 2026 00:00:34 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963001sm43519425ad.62.2026.12.07.00.00.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:00:34 -0800 (PST)
Message-ID: <46cf4201-3be1-498d-ac20-97861fab5168@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:30:29 +0530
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
Subject: Re: [PATCH v2 07/13] media: iris: support read-only controls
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
 <20261204-iris-vp8-v2-7-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-7-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX2eeUqFBnu/KT
 eYLjjmzVpX0YQ3bP0zPKMflxWbKF/yb7n31otV6Na0BBji+3c2YQO2hlne/Xz+mEnsIWdGis5ep
 dCz0lHCt1SexASO4QtLSwfYBDocyYVXm7mzNXTtzZ08zPmxvhI/7p8Xk0i9O0HE7gYLdAkVn4n8
 VGMgGYlb/pgS0B17KzjkpzSzCmyhnWzhCtI2tSIlC/49DwoLudyJJRPy6FFnguWcwJN8FOMxn9V
 2fbeOsUR7FTTlhIWN2R+3CGHk1Bywnus1R9fprBLpSWh/GQzj6F6e22kKussLNB/lrZvR6KgA2A
 Sy5GoIiBiF5Ql4I+C7XWkAme7104IO2cVs+/pPB44z7hAhW+0OvO2P2IS/b3oKVdL58V+pUUZBg
 fbgcZCDodU7sb2HdwAklXD+SYocN4ozraqVOOxRVGQtZUgGKhyHSZbpixA5qYQBYvdCssYLc9K7
 TMo7AsXDDKebNyhnmDw==
X-Proofpoint-ORIG-GUID: MJJFMIabHHOgSdMD49w3ZwNplGYMADrc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX6KTtmQs8oA53
 KHIdT95l9FHgxuOdZjw9vBseIFW9jrrqpZcHLoRRTZ40WXchjsDD1pnat+ok6gYsLrb8RvsAGzO
 M76bEp3cfD5p9nGAv3hgaW9GztIhtv0=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b1667a4 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=T4tYPzcr2Ve8-DVbrlEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: MJJFMIabHHOgSdMD49w3ZwNplGYMADrc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> Some decoder controls describe the bitstream rather than configure the
> decoder, for example the profile and level of the stream being decoded.
> Userspace cannot meaningfully set them, and the driver needs to update
> them from the parameters reported by the firmware.
> 
> Add a CAP_FLAG_READ_ONLY capability flag that marks the V4L2 control
> read-only. The V4L2 core already rejects writes from userspace to such
> controls, so the only updates reaching the s_ctrl handler come from the
> driver itself: store the value without the streaming-state checks that
> apply to client-set controls, and without marking it as set by the client.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_ctrls.c           | 8 ++++++++
>  drivers/media/platform/qcom/iris/iris_platform_common.h | 1 +
>  2 files changed, 9 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index 4f2633bbb49f..f1903e028ea8 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -331,6 +331,11 @@ static int iris_op_s_ctrl(struct v4l2_ctrl *ctrl)
>  	if (!iris_valid_cap_id(cap_id))
>  		return -EINVAL;
>  
> +	if (ctrl->flags & V4L2_CTRL_FLAG_READ_ONLY) {
> +		inst->fw_caps[cap_id].value = ctrl->val;
> +		return 0;
> +	}
> +
>  	q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
>  	if (vb2_is_streaming(q) &&
>  	    (!(inst->fw_caps[cap_id].flags & CAP_FLAG_DYNAMIC_ALLOWED)))
> @@ -406,6 +411,9 @@ int iris_ctrls_init(struct iris_inst *inst)
>  			goto error;
>  		}
>  
> +		if (cap[idx].flags & CAP_FLAG_READ_ONLY)
> +			ctrl->flags |= V4L2_CTRL_FLAG_READ_ONLY;
> +
>  		ctrl_idx++;
>  	}
>  
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index 30cfa3d793b2..47bca539d50d 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -223,6 +223,7 @@ enum platform_inst_fw_cap_flags {
>  	CAP_FLAG_CLIENT_SET		= BIT(4),
>  	CAP_FLAG_BITMASK		= BIT(5),
>  	CAP_FLAG_VOLATILE		= BIT(6),
> +	CAP_FLAG_READ_ONLY		= BIT(7),
>  };
>  
>  struct platform_inst_fw_cap {
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
