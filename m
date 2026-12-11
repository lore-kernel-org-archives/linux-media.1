Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966591;
	b=cU8u3NRL1B24oFBuHVXOg4QgWeCh78+k5jx78jvzE6qzb95S0EpQQNZ93ZklmoMIxNEu
	 2QNNF7/HN78aDKVf/vvqbq5Mngyc+kPne2z8G31+AtRKw3y2l5pF5Cpvr+ZYTXkLbbN8e
	 nbkNeAofnSRQXnNtv7yDgBqke3nVkW+uUIbEziMn3ttlSVEp/S9Qczql7wUMvMY6yv/NJ
	 ruMaFv5U+aCQiuP8fcyK4XoAc7UZDmpvetbitFZXTpkbgLUTM92tKw5UTrFMMC16yvKSu
	 b0UxI5Qpl7xLvj8yhEpEw1OGXL55HSwcm0hmLDEiMVPp7pzIMjPkWdAAKikUwXmTfaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cLhtHdmUkdr13IcuMcsbxgtJsKbifBs1fsiELHs4u+4=;
	b=XmF7fw85eTofDcoKxB0SHJP123nqFQlOm60+qKOYm9MZ2pBxGU3GAEo6rWDC2sgkYnMB
	 vyRP9k3YB1hKmdG94vivrrpfy+3Nk0jMRsblNUDxlVWOha20SXclMp/lJFkm/RDhjilGS
	 Jn6HxTkhlmkPEkiwVuuin5krZ6ToBAmBvHV8uoqqVQ+O/+eKhQ9QbxqqGSzz6mKx7GRuM
	 kEYYhY9zW+NyVVKt4Gn78ZyFNuVFt9YPYpA27ptS4QD07/F6f9kv9nIdB+R2QJVxNPOq6
	 vYmlCgwK+yGnkuqW4aUQYAPUeyzlj3Oh3grm8bkCPxnj4eq6zxQYHE1bYbSgYRqByqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iwUNJJD/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BJjdZxtv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A6E606A31D
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwUNJJD/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BJjdZxtv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4ufO02576906
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:23:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cLhtHdmUkdr13IcuMcsbxgtJsKbifBs1fsiELHs4u+4=; b=iwUNJJD/ralJT8qk
	Egt0nfNfPuNRNFwd6X5059d6A9XPr3Ir7G2sHIxGcpCB/svr1iE61qhnqNa+MeEV
	8u8X+3iRflP4csoO2GiOtdx2iMvgQeSmPR3FyQJwhWdkPh8H8t/PSh6ZULeDeCH/
	0LX4BwhgHhDBtAn4zkJk4vXAX5l7VeLMlzBkT4vAOhViHzmO06zFTlO2DRcX/1Cq
	HrIirzBplKwxyFBt30XCGY3eHdT4QME4n+aBsdFMkl0m6dnwv8P5z3QLK8zlMJP3
	tFnE7u2D7GtLUVKtYPaPvB+PwAgx4t/oyEPEw3rQoQGWPl9zaEsfAdItRDayR2P2
	iu2ofQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hthfw5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:23:09 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so1338188eec.0
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 21:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796966589; x=1797571389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLhtHdmUkdr13IcuMcsbxgtJsKbifBs1fsiELHs4u+4=;
        b=BJjdZxtvXL3frtDKMGqVKcmA6BtU4riGrU/O8yydeTPNMhiwn1svvrNpSD/bB6ZV74
         ikzzTHmasUJiII/LD6cugL91Daf5eD92AiglrX+5INw5JQJQLIgoAVj16DzuuHOaMugy
         p4THEUSmLZi68wPTR+1w8q58ci04p/lT3cMxdE1+f/Igib2o5uBItOQXR/tjgpPis14N
         3hv3YmjR7hAt8fDEXwG/VtRT6Nf4xRSnP8veW4WZ+yB8VQZfzz4ExW1vaRHEkoSh5Lyw
         PnMYtDKUAQCftcbYJ+iIeTTeX4mxI7Mca/etppA3YDjLSAPiCwNvj61h+3wmNdYzQY3A
         HA6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966589; x=1797571389;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLhtHdmUkdr13IcuMcsbxgtJsKbifBs1fsiELHs4u+4=;
        b=J0A5kgNZwOPfYeXhOZyMP9Y1qxPGHYIuZRQwcUkfZrgKIbWEdFlAZv4FjRcVNK+/hK
         CO3VQ2hAyQGXlsl6Bc6aaDvCuR704hxEhIViqgLeG5GtgzREyqhtbIjj1ok5xwocRZUh
         SoJ/G59gr8nKZ0JJ7pzQI6pxD2/ccG/Tkd1jt0xIP23Kk7LIDTIAmIsQrJOH6Q5+EJaG
         US1qU7DIzU7+RF/R8BTERzVHOswV9cYZF+TeX+cjig0zlYF0Ee1I3yrazOXZ0g82lnrd
         LcOZNVDP74IMRLi9rMzX3DHJ65HFgKj7ZZIj5cOLryZIZ4UuRyKbsfsopkSUI+A5o+oB
         hVZg==
X-Gm-Message-State: AB4q+uFxIUldzPhAnYl5MVpa4u517x+p//InpahawpodTkcHcOelPNEU
	3ZVvf1m6A47m333yuIp2nahK9zzhGkfwaA9Az0ZEkQfa8YhO9gJTuAcat6E5V22gKh29avUv8Mi
	lvMPoGYp9r1J2Od2AYgMaa5nKvsGoqSF74GWvFpYSdRRvAggiRUuRPDPi3Ma2WHYX+A==
X-Gm-Gg: AZFdTZerEV/gkeHdSSj5au0eq93lpqkAFpJqJerE3RQIJ+3EEJeHEV75626YnRdrZEZ
	dBZAAVCuCoBJLcMja1cc85yYsaFPKuys4NA4n1wRJbygmW+pHwLUMCTrhhiI5e7kvpjHVpmZDnF
	or2UrFOGLflf2pM8pmDOmw8ejOt4kaZAO6p8qx1nCVelEkQXXlrWJWu3TcimKFKD/2nXPhziRCf
	6psYvx/O6qHrSc1JNLgKkiuVEhB/qA5hTGFYhXQHB9/qvvKju1hVNg+DGW3RBz/r1ntdH3agTIG
	UisvU4K/iOnhh5cl74rl3PNqRULznIs9YI2Gm6wLCEJWxjlDA97Z/C3kxNAQT9OYAXUuYtc25J9
	WEy+CDFZUNWai54nMJm2edAmj+pv9cxG2NmpsXug2kksIqPp/GJti6HfI5ue4ptRtLUfFaqscEY
	+pBw==
X-Received: by 2002:a05:7300:818d:b0:381:c532:3d88 with SMTP id 5a478bee46e88-389e360e804mr1721154eec.23.1796966588324;
        Thu, 10 Dec 2026 21:23:08 -0800 (PST)
X-Received: by 2002:a05:7300:818d:b0:381:c532:3d88 with SMTP id 5a478bee46e88-389e360e804mr1721125eec.23.1796966587806;
        Thu, 10 Dec 2026 21:23:07 -0800 (PST)
Received: from [10.72.41.18] ([106.192.28.26])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460b94sm2941908eec.3.2026.12.10.21.23.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:23:07 -0800 (PST)
Message-ID: <d026bf9b-14f4-cf88-cc6a-19add8189aa5@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:52:58 +0530
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Language: en-US
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX/SHZHKfZsnSb
 /pbW2GnKur3/8iqnBOEnT71bX5Cm/GTqnInT/yt3DcU+8nW8bkj6XznHJEoZBDO8HVbf7ieP2a1
 8Y0wkcn0chQJHlx9yiIW0OrQXiKTZZT4xrnljc+abMrBUdahveHh/GEq5S6pBl9licNJq4wxW3C
 r6WYRlXLG2f1DDnfVWMXM2p0utGAtcpxWyTbgh/om+pLui3LNYswWZ7LVpyyZC2lLSDLVpJ6dHb
 YaNZSLQsHrQNzx/P170I+CHEolcRBMj8fdv0sevF5Z/xirglOR77MHGIhlD3bHOKEmlIbuLQft/
 Br9lbyaZ4+fbdpFLbz3TsAZXrbX9f1l4JKRKNEuHeqe4Xyf7SknANEHOxBoyF1tqutbExbMdKit
 pbBf5wp+4Fjt4gkCOw5vLd+Al67hDJlyElgNGZUI3CcE6iSEk6a2qqd4Z8oanLQvt50SsRX9AcO
 3Xdp4cdDykzLOeRifGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX3QWHSyZgN5JC
 kKcipWiwh3HNlG7ZiRYPUwkUfoVHop8xLZeGfi1lrjw0cFTALJW+4qK8O+GPzmklXSV/bPlpMqP
 yjwcWl1Tek6OSUjtTHuvaWfMp1ek/ZI=
X-Proofpoint-ORIG-GUID: 4SgDHP2DEMyKSMQ0he_ulYDHMFj6II8N
X-Proofpoint-GUID: 4SgDHP2DEMyKSMQ0he_ulYDHMFj6II8N
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b88bd cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=1DuSU5B78Ph5k4lPlK36nA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ybSM81NQoQgaoyN03VQA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021


On 12/3/2026 3:52 PM, Gourav Kumar wrote:
> The decoder instance init uses the format structures right after
> allocating them, without checking for NULL, so a failed allocation
> crashes when a decoder node is opened. The open error paths also leak
> memory. If the instance init fails after the formats were allocated,
> they are not freed. If adding the session fails, the control handler is
> not freed.
>
> Return -ENOMEM when an allocation fails and free the control handler
> and the formats on the error paths, in reverse order of setup. As open
> now frees the formats, drop the free from the encoder instance init so
> they are freed only once.
>
> Cc: stable@vger.kernel.org
> Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
> Fixes: 33be1dde17e3 ("media: iris: implement iris v4l2_ctrl_ops")
> Fixes: 397ebadcbc21 ("media: iris: reject open() when the session limit is reached")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
>  drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
>  drivers/media/platform/qcom/iris/iris_vidc.c | 9 +++++----
>  3 files changed, 8 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
> index 0dd33ff447bb0..2c7d173ebd0b8 100644
> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
> @@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
>  
>  	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>  	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
> +	if (!inst->fmt_src || !inst->fmt_dst)
> +		return -ENOMEM;

This introduces a memory leak on the partial allocation failure path. If one
of fmt_src or fmt_dst is allocated successfully and the other allocation fails,
the successfully allocated object is not freed before returning -ENOMEM.

>  
>  	inst->fw_min_count = 0;
>  
> diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
> index 2f2c56bf9122c..0be34d63ea022 100644
> --- a/drivers/media/platform/qcom/iris/iris_venc.c
> +++ b/drivers/media/platform/qcom/iris/iris_venc.c
> @@ -22,11 +22,8 @@ int iris_venc_inst_init(struct iris_inst *inst)
>  
>  	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>  	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
> -	if (!inst->fmt_src || !inst->fmt_dst) {
> -		kfree(inst->fmt_src);
> -		kfree(inst->fmt_dst);
> +	if (!inst->fmt_src || !inst->fmt_dst)
>  		return -ENOMEM;
> -	}
>  
>  	f = inst->fmt_dst;
>  	f->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
> index 05aab6e3005d5..b99375d7138cf 100644
> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
> @@ -221,20 +221,21 @@ int iris_open(struct file *filp)
>  	else if (inst->domain == ENCODER)
>  		ret = iris_venc_inst_init(inst);
>  	if (ret)
> -		goto fail_m2m_ctx_release;
> +		goto fail_free_fmt;
>  
>  	ret = iris_add_session(inst);
>  	if (ret)
> -		goto fail_inst_deinit;
> +		goto fail_free_ctrls;
>  
>  	inst->fh.m2m_ctx = inst->m2m_ctx;
>  
>  	return 0;
>  
> -fail_inst_deinit:
> +fail_free_ctrls:
> +	v4l2_ctrl_handler_free(&inst->ctrl_handler);
> +fail_free_fmt:
>  	kfree(inst->fmt_src);
>  	kfree(inst->fmt_dst);
> -fail_m2m_ctx_release:
>  	v4l2_m2m_ctx_release(inst->m2m_ctx);
>  fail_m2m_release:
>  	v4l2_m2m_release(inst->m2m_dev);
>
