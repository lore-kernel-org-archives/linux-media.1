Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108801;
	b=oyVSKSWWASJP8QxgiUcmB36XTwC3VvUG1ezz1TTX634BT/AvgVLLRYi84gJYCWdrkNHC
	 hdZiyYJr1WapMOoeMi76+TJXfOn2us6WbHmfeuxyn3xYD5iPCqDYiCOwfrrPUgz7uymG7
	 qTbWUfPEgE50r+EanHmfFiNepZPnPkPuHeZU6ysp7hGVE3ZkSBMs8tOctCnRitfmSahpS
	 1K5WRuy3i2tGJrfNW15XVjEYfCo0OjpdBjbtTHCnY0F/iQAz5VlpbFEhQjxKuX5iqsgRF
	 qVuRzoumdKCNte0p/5AQiW2j1+ev4JJvU9AA5SB47HIjSDiN0SIRtdP3uATbcooDkAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fczJVoObOFnqRMZPMwAbSSN3CxNCiebFoISYH5iNnkQ=;
	b=YgKfa8Jjfs6/t6Orh3Dh3ugfUeoLWc1BOTspIAL6HuTUIjyOH4N2ZzCJSeg63P8rcPhm
	 G3aWysMFIsILw1tbt4mY4als1cj0WMLC/gWBF+VZM2V+1QNQRbHTgmNZLgHq9wngcB8qb
	 5CYQ2Ik7vARSydVyyd70Dsi9hOfQaFUXQ1IuY4zNqBktTBAb+DmeHT6O8/g8Wg3xRumk0
	 xr1iINIPGS4707IMdimUHvcBY4TFcptHROuan0Nk+2VD/k63n/CRbe46RCgcJADdqGbEE
	 TFP1vrtf7CQ0MgO+IPXwmUJ15VT5fuyYq5t5V6bSKAcDkTrUXs6IBqm+d4i6E08tCRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C5+bbkGY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SPX/K9HV";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6AB5606A320
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 07:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6AB5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C5+bbkGY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPX/K9HV
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LKws1044322
	for <linux-media@vger.kernel.org>; Tue, 1 Dec 2026 07:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fczJVoObOFnqRMZPMwAbSSN3CxNCiebFoISYH5iNnkQ=; b=C5+bbkGYAUNQlb2e
	fNYh46uU0jm/lH2G826fzczVTtUTq8zc0C3h5YRr/r1F1L3c0XouFN6crVzielWH
	3qafnrxjtjcqpEW34hpzY3Cm0Y8gTtlTVjQeXUQDVNcRAuPGb/BbvSQiU1VV9ElK
	ZKg9oMAGpO/8FF0UHo6r+ErwGHIkGqNqRzGMagLWjJZkHR99nng5Eql45xYT7QuU
	MhxjyoyPtlB2i3HkLeHcOGB7PsGDQvgO2YUw2s0MDkmMJpZ+wADIR8qy0I32HzRS
	0SOE1WockBwzsQoCxoEewKi0Vpvd2B2VZqvdRJNDZa77OeysOCQYFyPHXswxPBX4
	7hLA8g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke31bqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 07:06:39 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c4e8b81eso663901eec.3
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 23:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108799; x=1796713599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fczJVoObOFnqRMZPMwAbSSN3CxNCiebFoISYH5iNnkQ=;
        b=SPX/K9HV0lrOoODnJAHxltOWxUrW5gpkFglllffp5ytzgGeJi2zvd+WdQ+fdupMdyv
         cXGV3yDgI9kjk0IfyvMaqNE1ZkA2nMtFSBgw08buRXzsoLrg5Y9fkjy+ddRsq1w07omn
         XPD4X+KApfCGoWNCZoDeMuVXqQLgbMkGYRqMT01rpWzVnTQTXWA7oWJQWle9aimvTHbT
         EpQPm6n7wcdcjoGel8SUHDmcZtlsUL+mCveycqznKdgph9ff4Dfoy/LCyUmCKFMqeK5e
         cbX2qg7uzQ7bGvfiEfL6rxbXMk4D/5tb4yzGTTeICLv3eZor/OLeENiQ6Lbh7B+ZwNTP
         MWeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108799; x=1796713599;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fczJVoObOFnqRMZPMwAbSSN3CxNCiebFoISYH5iNnkQ=;
        b=ybWWE8xEeA1vmPscy2xupaaefr1oo6/l2OzzIXavkQ64nhLmw9k5ivfp6yWpETIxA4
         hX/jtnXDa9oeatXJlraThL43h9KUXRc1+rTXsa9xXMbNytJTD+czxoSZ+oV4mr7Ple/o
         38n9kKmoGLbqWqEJthb2xL7ksPAyhY1qKpqcxCslllqCdP2eHKGhz0sdScMC6oHwF92g
         R2F4SiLxuHwiDOlOoV2LRB6h1mp6h+0tYFp0dgRS1GvmMznb6aOgDt5zM6GMI4nSUTmq
         yWDYcEiISqBmnizRGL1yqaRjJi5vsw6np6i91UY0QMQgckuuvYAfxquXgKSn7zZfxqO9
         6ubA==
X-Gm-Message-State: APuU4Z8gIuRj9aLT1xmBQjhRfVLAc5g561hGNU5hCt8UPHqu9vwLSbWr
	svK27HQMs6GL7oeuUzDiLexNEupRnfjImfbcCh1NgU+ZwUa39y2mr0YhlnZAgfUziS+uiY0pvie
	2Z1tQlRn1qCJwWoPTxpf+UyfrTgjWsPSTzuuqHiBRNGKeMtQQcDMwBqxiUFwm2djIlA==
X-Gm-Gg: AZFdTZcIppSsXX0kPU2rnycUHtB9YNeK0BRxr1D50huvQZkgpVISWIgeiqmhdJ6JJHt
	KRxO87wr+Rvg86v8T6AuX0D2vpjN4aXezgw4TE+ZSMAuMaC0wc0OxmWVt10yDkaabdPgN207+vv
	4888RJAT+P3GaMeTL45n/Uq6dzNq/w7Vj5wR1lKKgdXeFs5gSngdagHTax68IkTPvN0m+r/o4jn
	7OfAZ4aXlMarr6OnVBdpEQ+MP4gA3dT+lu93ksU5gVEb4tDnaPmSnUeGVNXi0ymxuGNeWF0+Plb
	Rq5NfEmxyYiKjB5SYIt7ujztX8I+eQwlOeN+KFYaKARDv6DPkpfLbckPSqKkAr8WVQZV12H5uDU
	B04YOtONF3qr3DoWEXF53J6gZDI2Sdbp4TD0oNtjgeoCP8Qcxylki7TmVRC6yF1M/j2TkiOeC8p
	6WTRoRBJtZ5JxqwRvqdwVX3QnZP/v/DdA8dJpO
X-Received: by 2002:a05:7300:16a3:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-3856ef457b6mr51331501eec.2.1796108798544;
        Mon, 30 Nov 2026 23:06:38 -0800 (PST)
X-Received: by 2002:a05:7300:16a3:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-3856ef457b6mr51331290eec.2.1796108794451;
        Mon, 30 Nov 2026 23:06:34 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm94146367eec.8.2026.11.30.23.06.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 23:06:33 -0800 (PST)
Message-ID: <c87618ea-a42d-4daa-80a4-26280477b0fd@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 23:06:31 -0800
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
Subject: Re: [PATCH v3 1/3] media: iris: Skip redundant decoder input config
 params
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
 <20261125-fix_dec_seek-v3-1-66c9889def2a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261125-fix_dec_seek-v3-1-66c9889def2a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: p3YQw4ctVcogVpRlIEQ-dPl737zdGPkA
X-Proofpoint-GUID: p3YQw4ctVcogVpRlIEQ-dPl737zdGPkA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX20UqM8qRHTIm
 cX4O1Co3CQcUv9Rvscy4Nk3i3elSJ+gyIhtxCbak8aqtT0gJERgxTdqvEW4SElb81h1PD98x5Cs
 PC2y3/jJ76AkoE/J458JgE1AwlBNRTssC7daQrkNDBNaB8njXQaJYjTkX4WUq4dLKSEtTj/gEiL
 DauY5Y6SpBP7O8oZaR8AcOsEuaNUrye8FiFm+bMUALQ27MlDWsSU9RXYGrGqJfST+o/99Tk7kIA
 wTMPjiOnWPeiKQPjQ8UbJ+lG12om5mfyp66Ep+1k+atEiaHZJ7d7kN8iHWsQlay9QjuRT5lpc2v
 HHhdTs3SzHeyaZouBpFg+UfluPlk2PbuJaH+8xqw1oysF8EMrCuMKAOd29wV1Z8GD/b8tH6SJ+c
 T8K3HDkeP1VwearEpQzJDTXt4Af3aI7Yq5ouMaaBfXVyjfmk0ubnKKSDJAm3vlRGNGLFxgKFEF2
 z70FVEiTMjr4ur9r1JQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX4/ojCX0JWImT
 INXdOYAnKucClWxvpebFEsD0mIDeVX8pun5qjN7pVb1IOhJkj3r4p2rGDQ3V9bf3GTyRaQ7Gszg
 RtP7HL4peR97rT14sdz0adpM1OhRVrk=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e71ff cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mlXsRdEEtOUYqRu7wIQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010028


On 11/24/2026 9:40 PM, Vishnu Reddy wrote:
> When a decoder session starts, the driver sends the input configuration
> to the firmware on streamon of the output plane. This includes the
> aligned frame size and the default property settings. The firmware
> parses the frames and raises an input port settings change (IPSC) event
> if the stream properties differ from the programmed values. The capture
> port is not started at this stage. The driver forwards the event to the
> client as V4L2_EVENT_SOURCE_CHANGE. When the client then streams on the
> capture port, the driver resumes the input port, starts the capture port
> and decoding begins.
>
> On a seek, the client stops and restarts the output plane. The driver
> sends the same aligned input configuration and the other input
> properties again on the same session, and the firmware raises another
> IPSC event. No PSC last flag is sent after this, as the stream
> properties are the same as the ones already running. The client keeps
> waiting for the last flag and hangs.
>
> As per the firmware, the input configuration parameters must be set only
> once per session, and not on every stop and start of the input port. Skip
> sending the decoder input configuration once the input port properties
> have been programmed, reusing the existing ipsc_properties_set state.
>
> Fixes: 025398e9121c ("media: iris: subscribe parameters and properties to firmware for hfi_gen2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c | 5 +++++
>   1 file changed, 5 insertions(+)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> index 388a36ff2b07b..fac61ece177e9 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> @@ -668,6 +668,7 @@ static int iris_hfi_gen2_set_super_block(struct iris_inst *inst, u32 plane)
>   static int iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 plane)
>   {
>   	const struct iris_firmware_data *fdata = inst->core->iris_firmware_data;
> +	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
>   	u32 config_params_size = 0, i, j;
>   	const u32 *config_params = NULL;
>   	int ret;
> @@ -693,6 +694,10 @@ static int iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 p
>   		{HFI_PROP_AV1_SUPER_BLOCK_ENABLED,    iris_hfi_gen2_set_super_block            },
>   	};
>   
> +	if (inst->domain == DECODER && V4L2_TYPE_IS_OUTPUT(plane) &&
> +	    inst_hfi_gen2->ipsc_properties_set)
> +		return 0;
> +
>   	if (inst->domain == DECODER) {
>   		if (V4L2_TYPE_IS_OUTPUT(plane)) {
>   			if (inst->codec == V4L2_PIX_FMT_H264) {

Reviewed-by:Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com@oss.qualcomm.com>

