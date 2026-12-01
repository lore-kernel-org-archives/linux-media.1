Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138972;
	b=NdW15xLeUj3RHD/MLwre7C9d7mrP01MDu5UWhRCbWRQk4bGLhzfa9XOLOamSIADdRZ3K
	 XaVbbfNzuyYdNndtqANa+ZeUHZBRhgwR8XYW5+zLcqDtwKEX3Cj7D9FVcenDg8iaAKWqk
	 q6tUpoCddrbFmY46wHrcy8e7lzqgN71gbFoVXTHSPvdf/eaHwajPZ4k9Mzy+8L3iReoE7
	 FTf53xh9RtgxK5XhKx99x2UUOC/3jQN8K2UNDJbpEtiv7l27kMLV5kDpCqRaiBPLx/C/9
	 /kurJ4fs6FTvYL8QoIQuZMUZd7wzedR6xVMdERI9SSjnY3Bz/fVPnhjtyewQj3tq8cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=;
	b=JtQ2MJZcV6txiDD1cVa4B4HUtOLf9NggU1FkBYebBbm99Sv5KR7KkWnoo7tx2lfromWC
	 Un71Rhg+fVJDv03GHPEJG5BoWoKWCN9FGzITeCxypLFrHGS0c2wYstrK/1t0Nokf6Nt10
	 Ar7eJgxC0GArF/zl9aF1UitivI3pK+3ouCRbV7oHnTU+04Qs41hviFhHMr1gVBhveQi6D
	 ATmzMDPZaJXgq45N0zpc/QoVW4S7RAEg+xWwio/PDhFdW/jDHyrz9qtvo1HI4Y3Cs453K
	 e7Ij91qt3IW6EBYdsdH5hbvVr6ygPwu5cngXu6OlVbK8s/exAtLFjsKvSTmH9Dv5rUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lciMmx8i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFWo2FNP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A51606A32F
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 15:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65A51606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lciMmx8i;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFWo2FNP
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6eO12347298
	for <linux-media@vger.kernel.org>; Tue, 1 Dec 2026 15:29:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=; b=lciMmx8iIe/lvSDu
	dmB1y+pelZ7FLb0epaO3ZBGsFyTeO2SghcuiqYXpZQ6D+H+YyQ/ozZX8w4y5yfaJ
	LGrr1NWPkL+3XtyIar/KpfKN4C/nEz+KDxSBVFXU1sD4H11s9NJjoOwaVabQ3vKb
	h8B+S650Elga1UrY+FvkINkRBjT4xIpnCTRJJTC+pir/VmKmVd8TcnIzbgirqDN7
	G1jwQzNMGZKZNgC+hSGWBJjmfYkTkzNdq3P8rPjE867cV+FpY07t2U5Ti8RcrI0w
	s/uKFXpomwKWvetels1uAJgtEYCYWOjssKFxCWWf5OkFP45DaxHvfNCXRUlolwbC
	dEn5MA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj3rm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 15:29:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3847a8f4e77so1565023eec.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 07:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796138971; x=1796743771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=;
        b=GFWo2FNPFb8evjJ0hZY1MzHCJPWkQq7v4cTVgQQvZk7Ud1+BODkIDGZkw7vtdl6qst
         40JqWTVS+pKOw69EulSt3/9SMjMJ0HR2tTtM9pVwnB5tdr2HEr+eAuFy7dtaNuwGiSUz
         q6LIpJK4peOVEIgePSHqdpgND4/nLKRbmeLkSBTgNp+Ex3Phf3zO/0YnLf3ts4s8kXwE
         mJ2nocusloSIDcvqf8yF2USGdYQDCz5VrtpPrljp+Jc/GUpYCbUhoxi6RaL/Ew1HgwWg
         WGK5xN4Wk1NFFctEUgFPyJHw0UsaTRuGKSBRNKv3oRNon32qhSQLK9CCrHxLBf6rkE6x
         QiIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138971; x=1796743771;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=;
        b=a+s8lQw1+P5bMlz50yrscYUDQsCg+Mcn+oiZ0ThxEMikgblGhN2OtC2NGZ6RWyrcAI
         r3sDkjoXAZWS0gRjN0fKDGKxow8x97LcOgQ3i1TbFD745KyI6uR2kAYzAmfxDRLD8His
         8v+hQd8+ILTWNqkCuNZ38T7QeG4o3iC6yfuI00+e2uuytL0hdW+XYRb7nUGtSSi2qXfG
         60q27DW0EXryqMwpm9fDNbv1iTagp2qRQNSlJvQOieGKNvW+m7D1MlGAyqKh40d+Wqp4
         BPkBiSzuhcDUHkiW1aq0+XKg0opL0MXQKbG4dzwfessERScCPsAUALpPxpRv1NsFoHYC
         LAmA==
X-Gm-Message-State: APuU4Z83xqAxKiZ9+9Omaw1ELPh7qGTWcIhJ1wVjOUEYTv/Iw1kbTwI5
	dq/fph95Vgt0RAZtw5BI7qVNps+O755pXOFzcBbBVIm3DwtCIQYrrENKPRBQCkTLFGdkYk/fIOd
	CwQyjqeKF9KD7LwA1pcMBaDzlFY/QMM+NhLTS8xA/EqtgsDw/GA44Q7e56sq/S/pl1A==
X-Gm-Gg: AZFdTZc7szHqfbNkpYWUX1XFhC7MJhvZOuUy9OQWm9zNu/nq3MqEJhYXM7ZVTNqtZCN
	0X+0fcZ00Vhq1ZVHqhlpXJN1ww8zsw5QCJXzM9gmwEObKXszYVaROfl8ke9RGMtqQ3gNYU4i4ON
	K1U8PH1GCHbHqYByAx369qQwEgQAz5/9rLoDT8BMxBizctTMByJkNq3RAEvFKYai4675TjDCboR
	zv2A0dRtaP2KJJD4hWI3uMKdKGTIdqxooU2wPIg0qAn3/jpKoKkxhe6OBwDBqMNVQ+Y2ngoCQgW
	aEtKZiidRT81xUrnPFjcSIiMgCc+XtZUY/WwYxbqbVy7imYy2XtQYdYnrbgQJo55VurHbL/OfHT
	5lG37SJo6qzgstv3uUiKtAsAPwAgd/eFfeQUBDhDtkHfp7kwfhvcZL98MdjCBd1yFhFV4UShufB
	4rQsslCxXw/t5sDUYtb4Rxvv+XKQPLytdZV/Y=
X-Received: by 2002:a05:7022:7f12:b0:1b4:fc41:3b2f with SMTP id a92af1059eb24-1b5568a1b89mr51902884c88.2.1796138970456;
        Tue, 01 Dec 2026 07:29:30 -0800 (PST)
X-Received: by 2002:a05:7022:7f12:b0:1b4:fc41:3b2f with SMTP id a92af1059eb24-1b5568a1b89mr51902795c88.2.1796138969551;
        Tue, 01 Dec 2026 07:29:29 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm86463837c88.8.2026.12.01.07.29.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:29:29 -0800 (PST)
Message-ID: <32426ce2-baf0-4b3e-be11-ca7fa382123c@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 07:29:26 -0800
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
Subject: Re: [PATCH v3 3/3] media: iris: Use firmware reported count for
 output buffers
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
 <20261125-fix_dec_seek-v3-3-66c9889def2a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261125-fix_dec_seek-v3-3-66c9889def2a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: g9nKfQQqXVs6Kq9ehAjx3OYwBU3IrtH_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX9ijyIsB/wUVN
 AB5uNz4B+1MLc+CjjpzkUoYboK67cebZNT0kmGomEtd17Tq6jjXajYPagfTjG4Ve3m+/kYQrYbc
 5+UKAHzLT7lS/4tJyjx+HTi1SoNUsHNuFC4OOdvr0tcGClSNE+fOozv+/cLb4y+iFMXzz07woV4
 /ORiz/V5b2jhoGOtPKTarEdbS0fLSV32s4EsvGRx72TsJsHBu6Q/wPSihR2HmbQgEsjCDQWgHyz
 BsK/nh1cxRVpv6fTgEYpHxpsk9MqyTaMvgTmmr973MGTh94xLrYpSrEPms6xvyS+FtBKTZz2n3R
 bAVkBEkyNmhe1kZJPO/a8E29mnuI89TnnioYrQktXjOaVfaWPUgMiKHhCmirtrRA4rfW8Nq1GjD
 YFzzi5bvMoMS74oLHeltS5qNJavDXSJP1TU3m5YGUL6ZxSdI0FRKAMepyVw1bwU+BVqolxj77zF
 HE/aCiEZUYnu9viRS7w==
X-Proofpoint-ORIG-GUID: g9nKfQQqXVs6Kq9ehAjx3OYwBU3IrtH_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX94D6y6nS0gSf
 tGxsrF1s4QmCt3vsV9xJl3qTXLVdXtqPihIu9ANFUX+ZP6D58Mb3pqU8CPFbcPjQGlLJ/1PXYoy
 NfNWNIgGxKdLhFgKls3vsqBd7fcs5tQ=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ee7db cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9EQrpMpjZpN_LU763MwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061


On 11/24/2026 9:40 PM, Vishnu Reddy wrote:
> Once the firmware reports its minimum output buffer count, the driver
> still caps it to 4 for VP9 and AV1. After a seek, the output buffer
> count can be lower than the minimum required by the firmware for VP9
> streams. This causes the firmware to report insufficient output buffers
> and the seek operation can fail. Use the firmware reported minimum count
> without capping it.

The commit message needs rewording: ".. the driver caps it at 4 for VP9 and AV1."
"The output buffer count can be greater than".
Current logic chooses min in case of split mode.

> Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 ++--------
>   1 file changed, 2 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index a8170e5fa9e6..57467c952f42 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -2375,14 +2375,8 @@ static int output_min_count(struct iris_inst *inst)
>   	int output_min_count = 4;
>   
>   	/* fw_min_count > 0 indicates reconfig event has already arrived */
> -	if (inst->fw_min_count) {
> -		if (iris_split_mode_enabled(inst) &&
> -		    (inst->codec == V4L2_PIX_FMT_VP9 ||
> -		     inst->codec == V4L2_PIX_FMT_AV1))
> -			return min_t(u32, 4, inst->fw_min_count);
> -		else
> -			return inst->fw_min_count;
> -	}
> +	if (inst->fw_min_count)
> +		return inst->fw_min_count;
>   
>   	if (inst->codec == V4L2_PIX_FMT_VP9)
>   		output_min_count = 9;
>
