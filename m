Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503586;
	b=4nqX08O6kJThEEyx+40Wswp1vRstHA/K5f95NXF8ijQsMxdb6LTSobTBoJCSOXwPc8gI
	 AiRZUaeIf4ZGkhksIIj0qGS8eCBRCBL7JQBUCRTNUJT+lJf1FRc6/9Tx5DDGolTDbXDmK
	 mnDAy86Ra5a+Y+T1qivRu8D2YyN8cKMHxn0Qkqg6eZEaKBeYlKvJs+njI78thKI0dype+
	 U+lDF+Bh3tHfEfcYrF0scQYD243IjWAqZv8fPkU7ydrxSzibVpFQ8Y4LKtvfvLzSPQaRQ
	 c0nuKFjUIQrKyW8PJqydoezrOsgC7tdu04juO0mBLIkZLD5D2p38sBB6gW019FQjI3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
	b=nzh+nMNzqlfhjNgksz1uI/BUqK5LTNxFZMr1ZdBmhQ8hm62Vh9GlqExEHUn4IYPgLCqI
	 ZtT652Q68YqBMH7K8lvrwLrXCbNj9sNCuWbwhpMe1wJak//bQJssgvxe/L7H1cevNWEjU
	 lCUMXq2N/Q/MvbNy+VsC/TLqZxXt8ukpZHqBai/Dun8hQbDh+3vR7WXqVWkWGA2Jd50P8
	 ejGh+Y1kDU0mN2gCJdKyRL7kmvf1BUBKpjkHh+mErBN4QNFcfZ3JXDV3hGT0+X3NAmLWf
	 pRBcl15moCv6Jj24utgwubioVId8nUpLjQTO31egw4pfLAZDRIKJlKSEAl72W2CHXcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTNL5h7s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4sXpNLw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51A9606A32D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A51A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTNL5h7s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4sXpNLw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c4Jc2395560
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:33:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=; b=UTNL5h7sbAKX7C2c
	zHbRz/gBZvH60TKqwH6tQBGM6nigx8ncCWRtNkZoe5qRC6ysruGy6E5kfkG5fGe2
	BFKtmvSvE09mNgGcYywdg9WEUsHb6gTTZHwJZCAuXoz7oAocWGTsaSdWZkT15ZY2
	oSw58U6Bq1Ustt3OPjE0RGQ8f668qNv7We0qM2zFTfa6IX2yZp1nbvwoKCiP26U1
	lo05lR9JtyeEUs7nzQBt2RBf38/fUTF2AZXToo9DpsbBhdvgrN2k1r122xpUh6dB
	ttg/ty/Kw4OXVZhmRIdc+E762nL5JaITiRqinNhx22/T/nSFRbSovaSxYo2zRpS9
	9ehWrg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxku1u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:33:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e8dbc494bso15843685a.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 02:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503584; x=1798108384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
        b=h4sXpNLwTrq6gmOW3QWILGIBfhq5tYDr7P1ioafMxEuRRs2lQsVL1J9LPYPy5IXRbT
         8rnaAytjbUtgLsCi8ANuBY/6LhRXnLNnchl0dBZi3Ao16HckmJUAOvE5zrAud6KZOzC5
         BpQm5G4iueNckhnMQgsPMbivPluyOrX9eOFFPJeoGdS4g0jmjN3uO6t49xD8ZDuSAphi
         UdoZ3eob/PiklRxxGeVl9xnJhbKtBP+44c2EVYYgC8/YWBm1H4XuhCysejH02o6aoXdJ
         kWglQ0HpdovkXi47oDVgGCxFIyY48zpNuAn75mwOqBX73koa1BEGrL2z8KddOOYKbbND
         MzHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503584; x=1798108384;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
        b=zyMzMbx8hpZRk5QKXZIxVLvDrSaR0JEMaQnfEtvqQKU1CkMtillZHCTAb+t+b1/tjw
         ZaIaMcf6KOkYqWunyGVKkCSJlC5EALq4SaMl1ZnDnWchDVdVbQ7lfDcejfh7EO6R3Mdj
         sTFmGgsesXx5OZqKDmbUpHZhsGOhdVcwXEvwnnojRl4/c4Z7dCZo4r3r3nT1jJnR7gML
         0xXFqCNzXfa8g8B4qcU0efVjM3xyrDf0/+cZ/2zuWKyjrKE5BHX5dWP2AagZlPuadoNH
         gPk/vkdSOHkcw/K+tvkqxtTvMneFOBHjh0jp3HEBEfKbenczwv55HY/BpBKadhCBwJNg
         fn1w==
X-Forwarded-Encrypted: i=1; AL+hErFmW7p6yAfvpTGVsGWw8Q4JAS5XyUefFkuEk4eBCq4VwMPGtqDAGGPRT1NBp6YJoyuDN8NKP6j36Eymyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWMcq/nvXygMh83Q2dKyuGEFs3pboWiXxBmEqjOiLfKok04G/y
	OBe/+69UvA9AmJKKf7dQFw/9uvFClXolqZNb5t7fJRIAHD8UF/IxaV1giCZHG4paJsTU2CxrbBM
	HCrX2hDNdtwj4hDljgfkIWsScsqLN750npnhdhSXtPYKhkRppyCFvwXNt0fUiovAwJw==
X-Gm-Gg: AZFdTZeLcKC4ldd+W+8E9vCpx7QaiMvhNZsBSxbAeY+088GPrgYlNHMblziJOdnztcQ
	hWLVdvnAllxnCdQDGsKUIKXZ8UCbQo9RpmnYGr/1p4VISBWHUmLG1lLktTmsS6b3075j65Wqzog
	VlMX0L37PyXG15MBON1HACqPIb3b9AnKAiYWlDgW8SCAUpcSOojEaQQEQKme4w5zdZkbmmMbb0l
	5KndQU15WZgSdFKLyMerkJZ4abrTmgSyzC7cJ1rJv/YNKoqhHru0YudxDH31eB+922FgPcs8iPb
	hb1lSD2/loZYu/II0ZN1U0PEBUFanaw6K9KXalST0pC6HqOD0GxaJZacxzEcWwfsXp7qSbjtMDv
	qxKQCW/EQQpwX0TBWPo6kNHGDHJmGD47MrKxUQbi2z8UeH79sF3gBTP3o1c6a8QaoJ5n+TEfbqS
	54GiM7wQ==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr200715485a.6.1797503583802;
        Thu, 17 Dec 2026 02:33:03 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr200709685a.6.1797503583276;
        Thu, 17 Dec 2026 02:33:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm2807363a12.29.2026.12.17.02.32.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:33:01 -0800 (PST)
Message-ID: <0d1d65b1-c9dc-4882-9e69-fa799645c4e7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:32:55 +0100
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
Subject: Re: [PATCH v4 0/9] Migrate PAS clients to qcom_mdt_pas_load() and
 qcom_pas_prepare_and_auth_reset()
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: j_c-mrohuflRFJzxfrrB91i2h9dpSc-K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX1MB7lz8HvytU
 tPzR1mHqTuq3wSMYoVm6GNr3ElqR79NLk/phMJTSryJhgDO0aSLkJsAb0h+HIjqNwTnVt8sd93o
 RbJNTeCI00BhvL5HASkXHDKF+oa6joY=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23ba60 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=oDnw5ChOTzSnzWG-7g0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfXwIaozKW6yB5y
 8TwTcA2vr8KGX7vc5V/XfOApp96YKvFr6wj0GumWAF1stuYfBwCIqLpOKkvjGnpaWphdoc1v/s/
 920qwnA8MPivTQNeJgU3j1APSleLtmXf4fzIIdi0wEwAVUza+9/636OPfMbjCdn6FDBykQ5e/fC
 DqJftVd8jXZ+ni5l7uvPO+IRtuRvYPz7XAmL4jZl+V/wKH/QcFrO9Zx8L5j01YlXVLlOinAkjGS
 dzze4anfshl3gIwdMxmLLWwIkTuZ+aLxIffgF7s6VW+EWknDSAxCJHBoZVJzlKbhINzeM1MjI6U
 egA4oXY8o1VJ/7V7WHtC3oUk2sY9BhM6XbMnvQGtmROnoxR5MB3s7eVa/xjcAoTJVIgSacFsLET
 f9nwZkZHlUrBSmbqu2QT/cCvGSnTu/6R5b905th0kyCb2fWzktPy+s3NEHdKFO2H4mrD1UVLIZs
 KJnwVdI6NNBCeYnCtEg==
X-Proofpoint-ORIG-GUID: j_c-mrohuflRFJzxfrrB91i2h9dpSc-K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170041

On 12/9/26 8:24 PM, Mukesh Ojha wrote:
> In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
> public function, migrate every user to the new PAS context-aware API
> qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().
> 
> This series migrates every remaining caller of the deprecated APIs
> (qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
> removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.
> 
> Requesting the Ack from subsystem owners to get this series merge
> through Bjorn's tree.
> 
> Changes in v4:
>  - Addressed Sasiko comments and added new R-b tags.

Sashiko has a number more comments

Konrad
