Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947642;
	b=OQ0fu3N57XhmDG6UDkRp/fcZ4H8k5w/i5SaxkFE92plkKcIeeb7LsdDKDv9jxtpowX3v
	 alfvDfWUyGO/oAj94t1J35bNB773HLPYUg7s7cOiBzcDksZK2p5BOGoW7O1yaQrMPg/DM
	 iqKBw6wdts+YI6ciDLsJO/If20qwhiuydYGmTOMaVhG6w/MX6uFXaUQ4elekNN1BMCUWj
	 t1Nb/hTNISCxzF5Qhfr1l2+wEZyHiOgl6NedLT+wuk5T9tEnNTEic8WnxMulGQNSlgsm3
	 qLiLsiP1DS9oIShGex9aBBzNiglr5svzx4FdkkucfYkZPVr3a580fMdIlZrRTBc/vTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jhuYor2Od/XZiRWISydoc6XmnOga/FdQdIsKJVtDW2s=;
	b=kaZct3OVyd+OyzSYl/tmXWxrfBeL5S0Xb34vMCwhvdQ6137OXqNUuq3YRf03cLdpB/8f
	 vlRX1rnDciMXsdx5ZJWnJOBjSz5NgQ7bPeZ5WfHWd4X1EK+gBlMZiOpRGGpAKN7+RhPU1
	 mUAsfnBPsz+pu1+V2suuoCw2vZH3yBLNkkxiT4SzVm8Kcmgz6fctmfR5IKVgex2riwZGW
	 k+rrEW+5GV5bh4ukwHgXGGNHjcK0L16iRVJ9VmMp41PMspxRdfML2eqD2qt/sOgURjwLm
	 qhnpy/a9lXwjzRAeYD5+Li6pPHphdZm7QdlUBxsj+4eBMt0c7O7pDitFfcOkBcV18RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAm5Wplc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JJDt8buS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D304606A31D
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D304606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAm5Wplc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JJDt8buS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAJk1IF1778144
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:07:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jhuYor2Od/XZiRWISydoc6XmnOga/FdQdIsKJVtDW2s=; b=KAm5WplcpwGVi+Iz
	R8NnW2KhfmXL5AdSwMCRdWpLzD8YYzkFbbDwbWtgulS3H8xp50sAlbNAmYKEk1RU
	8BJUMjsyvfBrOAzYpFDARpSIr5PQ3FJps2cjmLPIP0IOCkLorqdYbdBLwl3VOdZx
	OTHv0YUuy9RlkectttP8fs6B14Cty/Sr2hCc0d2MPACO2MaAD839S369nxMCWy86
	/0GKCbe7SyTZV6D55omMUZemzQfgnA5uesh+IRvArj006YdzAvU0HMtnPuzzM2+i
	Pos9TLkJPA7Ru88XTlYsDwXME3fWDM6oqihlI1+LNngfJcdmMHnSKOJ4Uz9MF8zH
	YQh+7w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd8utv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:07:20 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f053ce0234so572575ad.0
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 16:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796947640; x=1797552440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhuYor2Od/XZiRWISydoc6XmnOga/FdQdIsKJVtDW2s=;
        b=JJDt8buS02mlFdx0+v5T4kHC3ia3bng1WP6aPxCc8G5GKY271EP4fuB2yJR8DbAoHn
         iepNXbXT57Vi44rap36I2ou39OrVcRCqFy/4lISi6I3qpA0gLBCon5BQLRQNSiAxp0bZ
         3LJi0keQ32uJ1ZRf/heFTbs7Pvia/bS5WwVel5KPhy6wg9DurLVqUkBGjhqeY8nicPV/
         +EeFCRXK9UK64bsfQUX/kdJ+lu+nPhDqBCCu2lDN8KRkcj4/Ft8DaAUF94Fmq2ngqMc/
         jRYbe08Rpuv+jB9UE4TBGVMcAE75DaNv1l1jwW/Tf2nwp3Clw7rcnIItKdBO27gzYOPk
         0ZOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947640; x=1797552440;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jhuYor2Od/XZiRWISydoc6XmnOga/FdQdIsKJVtDW2s=;
        b=Htkt4K89OztYdrgvBslnZsFwL6MdvvN2j9/QSEqKkrmh73DJagloJRamoKCTy8xse6
         ob8kWDKZHjPCUd/81jwOZtPrrNfYdw4zYp3EsjyhnSdQbmPo/Ra98nHFr93BLJWSimOv
         pTA3/lelXLLp3ynoARU53ewCWLc7ZD/ZPMdLAMrpId4AhooOL9LOHLHwbH9/cmpXwOp5
         Et9wpkczu81SjNOetoAOC31gzOslU5hk39aOrwsxBanqywSJyCIt5G5O9Av4FlVCXejf
         DQFt8bBoHpjWNU4yA0el+tPQ4GI9QTwaQeV/168Nhwpg2Pu/ROdG3n8+8yfvpEd4JAfo
         zz6A==
X-Gm-Message-State: AB4q+uF4RNKk5k9tFR1YdB2Vk324mDo7sIPNmV8HocK9aVmw354ZWDKf
	WznEMsGQ2jjIKOTR8vWMz+tAFcDt14omMasTr4K1Fbs0HLyM7c7Z7lrLDTUY4LieRKP7+swC2QO
	ksvyemuVE6TML2Hqn9uNr+CBtr4LqNW3QhOsuWh2GTD6qkuKdQ/uwAkhzzDQX0Lc1jw==
X-Gm-Gg: AZFdTZca4ZRQkO63jaCsNdiHzYOG1J0Pg2kxz8uy2eFW5XFcd9HQv4oEBqNpeHPkB5S
	KjZHgNCkTeelbRdu7nLJSfKib50aEsANLxVczHmnK0IMI3/efPgAKexud7dZBNgigKcL+MiGvDq
	aHprQl6q62MeBoLlnZSXaLjLV2Q/UoO41PYC0RkqiMFmqtOGOIZMbXjVC3INH8XFe4C2a40lsMs
	8jdInnuXhPDJCQ/8qnrLwuMzFEOUh/7hRcT3HS7OtPJCuDzcQk3M32HELwNLigJeC39eSRkbkmz
	2foWSk0ZKdQPietUfhgpOSPJ1miiFfFRX6y6vOP7VAFGgkmbu4S8cnMLbQV1QPytQD0qjhBxzm2
	Ozaxx1bqWdoTfqKSIXE3CtxsCjlTPiVe1nPg/srxnwX6/RKgt3YQ5i8XgH3b3i9XvGT59wtXlu/
	fga/TCIOCnhjKDdF0iXmi7HxKGQJCOvDwB4L4=
X-Received: by 2002:a17:903:11c3:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f47b5977f8mr16044805ad.1.1796947639607;
        Thu, 10 Dec 2026 16:07:19 -0800 (PST)
X-Received: by 2002:a17:903:11c3:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f47b5977f8mr16044195ad.1.1796947638966;
        Thu, 10 Dec 2026 16:07:18 -0800 (PST)
Received: from [10.110.98.17] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b670fsm3189955ad.70.2026.12.10.16.07.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:07:18 -0800 (PST)
Message-ID: <396b6b6d-ce98-40f6-9b7a-82961a113a60@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:07:16 -0800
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
Subject: Re: [PATCH 3/4] media: iris: Return the real error when the m2m setup
 in iris_open fails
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
 <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: bK3orDoDL1HzCudyhVcwLBNafG0msYT0
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b3eb8 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XsAy3nO2LZ-rBIsHjW8A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: bK3orDoDL1HzCudyhVcwLBNafG0msYT0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX+PtXAvELIqME
 o2ZoS9piRWq68yaH6k8knzLmVReroTkuAWOwTFYQRcNn2o2Y2IxrUd4CTKJMksPXvhA+IZE8XeV
 4+zu11IU19ifLeZgOWFupITmdWYPiN8l0HWmUb2sRBFsRBPNzBYH1gU3wT7Qi9kb2R4TBFqkv6n
 gh7/azQczeRils7WqKXKmeq45alAa1fKmQvO0nXISryIwzj3m8udbifKyWtcMgRsLpDSiAm0RHP
 8x0zEk7gDhLmEfiKfs8ECkLDai/d8c99zOHJxdrLVojQi9PShgtmLZppRDovXFL7aSOYExNJWPy
 wcP5TFDBURLOFcpPjNB3FDpIN11uxmB/V80IUa/nYx/sqbH86VkGXJwDhp8JTCrYsL5jdkqOgeZ
 eT9yYx7pNEwk+bUfFSVUfFBGAMw0MhceKzBdDaB6WZmwD84nyZwmV3qaJiQ7v9gC5EXXQUbsspg
 qqXwCzza/jB8U3IFVmw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfXxdjYVkTmrpPi
 YmvdxjTTeFGMKeh87itBbOqgc6Omyz863+GzxIhuiJgofR3mReKM/nSoeIB1qSLv+YSPawJUPgK
 e8MscyBnXXKW9GtAlrckvsP943cDu1g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000


On 12/3/2026 2:22 AM, Gourav Kumar wrote:
> Creating the m2m device and context returns an ERR_PTR() carrying the
> reason for the failure, but open replaces it with -EINVAL. User space
> therefore cannot tell an out-of-memory condition from an invalid
> request, and may treat a transient failure as a programming error.
>
> Neither function returns NULL, so use IS_ERR() instead of
> IS_ERR_OR_NULL() and return the error from the pointer.
>
> Cc: stable@vger.kernel.org
> Fixes: fa186c97e3d2 ("media: iris: implement iris v4l2 file ops")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_vidc.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
> index b99375d7138cf..e7e58790375f8 100644
> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
> @@ -205,14 +205,14 @@ int iris_open(struct file *filp)
>   	iris_v4l2_fh_init(inst, filp);
>   
>   	inst->m2m_dev = v4l2_m2m_init(&iris_m2m_ops);
> -	if (IS_ERR_OR_NULL(inst->m2m_dev)) {
> -		ret = -EINVAL;
> +	if (IS_ERR(inst->m2m_dev)) {
> +		ret = PTR_ERR(inst->m2m_dev);
>   		goto fail_v4l2_fh_deinit;
>   	}
>   
>   	inst->m2m_ctx = v4l2_m2m_ctx_init(inst->m2m_dev, inst, iris_m2m_queue_init);
> -	if (IS_ERR_OR_NULL(inst->m2m_ctx)) {
> -		ret = -EINVAL;
> +	if (IS_ERR(inst->m2m_ctx)) {
> +		ret = PTR_ERR(inst->m2m_ctx);
>   		goto fail_m2m_release;
>   	}
>   
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
