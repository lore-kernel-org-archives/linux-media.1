Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514713;
	b=nyp83Uyle6kDRaTzN3JRNEpJlGES7AZFfCciICxr7XijFS89yy3SGxKZz7TT+CKfg2Wb
	 aQo7K0uPuf3d1+6Ai/0IhIIm/TfnkUFSVlWoaBOyFvKSH/3kf1u0oRxTEx+03OOHi9Cd6
	 SU1MLOBfJAHGc8VzmWXv9oxcOiPM4BbJysKdRkh1yMTZVyTG176qdqVz+BGXwSaWqoV80
	 9yjUTj/nHovcqBfW8d3jphjeP3kdw+fImmw6Yemcr05adq2ebhb+0Z1Ny9cw80Cfisqui
	 G06LTtTy0gf2gwH9u90Lky4q/RxAdoRu7TJ/a9iUo3EyqVhmua5KrSPf1J1zxS3jdLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=;
	b=3GKLUbYui/wPyYtvgp/0jbyfUL8umRk75aHInmL0M7RhEWf0xGTtFWCPdKL6oLPpMiZA
	 PHqyQ2p2NZ2D2vKUBrzAchr943z04lHNNHy3riu5e9tLubYMh29S14sHVbznZynxUTUJT
	 /7nAWbatEzg5yY3tUV0hZy44Tj2JlJ13oNbF7jEEDMJ4HR4tVKbAt672XZM62U0lQt3vR
	 PDJjrzaudflK0CRBkOvZ8ZPyS9iT4tUl6z8nZiBGA+gXpL0vrwlsWhHJbh+iChYIajm+s
	 UC3btwnB8Mne1CcPL1JHLOmvWrljduyxwH6ZSDt0V7iFP1Ki1/Ov6Mu6N/j2joHNdsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKsd+yZY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cStEMUdl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913C2606A323
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913C2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKsd+yZY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cStEMUdl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQe9p3295516
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:38:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=; b=QKsd+yZYhIN6rpKS
	iov5tG4xEGwEXZX/3STlsOsr1kYXJKX2MGphHQNdQHa86vmzixf/H3lyCEOnIgip
	mNmkWKLxbigaDWC6a87jUx1AqMUB7tPSQSE1Z5IXN84rOzMnxuENgsUk/gIPto3b
	2hac2yzBzNTQ2P4bn4oiipSGU0o0C/By1ksr1R7CykGs0mFbtavEoWfTX0RSiu09
	11uK3OFkznjgIAn20I4UyCU18Y68ToV4kBSa+vXUnWzeC4vFgGMoirO8OQdCH0CT
	tRk/iBKAsEomDuBBq7u/7zPskICla8RL5k5I16WciIGq+bxKRngkazBFua47nxty
	LTsJRA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e44mk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:38:31 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc0ae52207so15985137.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 05:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514711; x=1798119511; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=;
        b=cStEMUdlU078fNozKH6wOUG12NlugoXR1NEd3/0sl+SPp+BTHE0VppoVPM7WqWDIkR
         xxhYUvjksTCqIj9VayDyDyGXuxs5pkK0ZRj1bPpIyd/sXDqEcWLc28AaZr60aiVxgAim
         2MmWb1oxudXaSH83lp6AaiCBckEtIt9qjcF4zEsWYQbZ0DKrnHN0uA6H0HPkniu0/1OB
         4sHVq6eBJRpK8QqEgPKZ85SQGgOfKY1t+pzeAPNzA3Kcjmy/UDh7nKO/69PNQiIWQOaK
         QVzHZFz90yKpi0yY56CvAWum6sIeopf6Rja7P4gaMPcW6bgd5aKusi/IvWlgK6GabxmN
         OXxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514711; x=1798119511;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=;
        b=C+O46ZQ81mkH9kSo9FFkXfwXC7gPgg2STUqfVEVaTa13d+1kAe7pXAQBK9o/D7p7dV
         gmCiY/coRBvgBtqSOg/3U14rFezMivdBxfmN5Rrt+8BMvQcDnTAORHFTLoa2xhY+kknd
         MC2n2aSGLHsvKXDx/XeGziPvFpIIPez+uf82OsDcW4xdStBbcaT0RU53KHgMyNt/9dBq
         3/UTE+K2SjJ1e/6M+OLI2CHCY+fp+rTJtQGzFENUyeWZ9psFq3Ub4nEN+HmZ/CRQBH99
         NUZIqqkhwE3TNi2sBkDooReVQB6Qb4DR83nyCqmcKqZhk/O2kSdCB4HxTaDSMHuR7Y0W
         jITw==
X-Forwarded-Encrypted: i=1; AL+hErEefJiqhDM4zrD0Qkt+hb2L1HppY82vkPBVxiVZhzegQ8Ru34NKUZyOKWtl+M2eciUFVO3c7vXcEEXYJw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgOR40jFkXqdvCPLm888k+DbjZajiV/6pXftyqF8FNw7smdXCq
	yiwR+ussjsyxSBc1CZdDpUnP4vF0QCr9gSfOk6Ssh0gPf6Pxp2O2y17gEMtwW2/ZtJ3nMJv0Rqz
	Uvr8JOR+n0ipm+yAf1Il7xbKcVAPXZcVV7qQAopQ9jMVpZuSOhGqZnNi0PqlarvuIxw==
X-Gm-Gg: AZFdTZfI2DaCln6CDS2zgd/MnHq3e5s4JG5hlkkdeOxhsyLIJH3kRtjnSJpBYVzbYqt
	AZIiGCWGJy/AysYlOfIqHqcLCEIT4krjws2NSXL6IayC+mK6t7pRjUXvPJx649Bajadt/jKnrEE
	2qYQLbfAM/SofMjxKfdtG/gWNLzYECmSXCEcRI1hPUzrHctLNZQYda8/iI3fQZyDgDmqFM7QJeI
	YLHFGUyJqjcNiHxDQO7G03NkFiLbJMIEELvtUJ3sMFDNneBZ7M7lXnS3xg/QlcNLi0kMVkeDos1
	P5U9DflMo5T/RJ8ipHVCn7t0T19Qkg1daBKY/QGkYSXWWImUUVxo42RfozLqZFZYa+eSNTNzcy4
	yLipgqzF8cCFcKnqq432cJBhXEHmOv8mYA0ZfWFX7GsM4zV4t9nZq0VRKHBEBZsKp7JvpMuW3ED
	3R4Fbbjw==
X-Received: by 2002:a05:6102:a213:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dd6c1ab75amr457192137.2.1797514710734;
        Thu, 17 Dec 2026 05:38:30 -0800 (PST)
X-Received: by 2002:a05:6102:a213:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dd6c1ab75amr457168137.2.1797514710272;
        Thu, 17 Dec 2026 05:38:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650edbsm2843995a12.9.2026.12.17.05.38.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:38:29 -0800 (PST)
Message-ID: <12ee505e-b913-4c00-a37b-c2de85a14885@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:38:26 +0100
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
Subject: Re: [PATCH 5/7] clk: qcom: mmcc-msm8996: enable runtime PM
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23e5d7 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Y0N--b1nxQ2MQVehcAEA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: XpIKLAoc3YlGMMgXTAnPAzcAdiuKogNG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX+c85swITIKWW
 Cp/PijU2bPu0WItvBDznDPlijl/TpNEt3cxaZ6A8uURtLPmeLzwrssBY/6tcPMgnVH8fm46pYr0
 zk5wstQRCFyMKSsuKUOGlFSfiiSAJ00=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX+FpzS/c335tr
 OvP83Kkty7daVGmVI5l+La34elSJZDtB4BFbCRd+J2QJn/BERRYKKxa6cffKRK8cRZuOKTSDE3V
 MwXQHYPh4rv5whmLh9KSe2dQDWtf31ID7hYQiwp7fRyLRKPqMudSfprUW8w3gdRFdNjvhvMPN1W
 4MVcBfK9FPPgZjyljjvMJiS0mE6+LoDPBBloZmoJxcYoEhgjgTrGtSCknb0AiDD4Ss6yZnuERB8
 yZJUed132EL45R4wdL1Ykcp5tC5FojJk+wHZkKy4mt/4A+F+BXJ2Cx6orfNmJqZeacdAIbhcC2C
 B9cBp/osd3MqBJa69tyilKu5Gewsa6MtyZk2TPQ+kbnhgN/GJsQ88VtrpQBbyXV2Ec/JnPRt4Nb
 FR57FLEKPXYfmS4tdwMaNWB4nPTOrikcKcE6uZ+GosWYhYwzEhuGNCikQ6n6r0zZ35qyXF9Atm4
 2QXGypCuaxQAmaprfnw==
X-Proofpoint-ORIG-GUID: XpIKLAoc3YlGMMgXTAnPAzcAdiuKogNG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> A performance state the video codec asks for travels up from VENUS_GDSC
> through MMAGIC_VIDEO_GDSC to the power domain of the MMSS clock
> controller, but the controller does not use runtime PM, so it never
> holds that domain itself and the vote does not reach the CX rail.
> 
> Enable runtime PM for it, like the newer Qualcomm clock controllers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
