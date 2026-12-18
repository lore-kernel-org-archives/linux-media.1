Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594328;
	b=j1G/1IDMar2Zw+GVzxWpLn2/t1px2Fmn9m+L1bLhnv0C8yt4jjvw7EOR6hhsm0DrilX9
	 bsS6KoaXvXs3jhCkG2NqVkMCewg/k7XHzHP5+T/VyUL54wQZyED8C34BfH3rOQsH5U9qm
	 daZF6szAMh8qtO/tmiI9xcO+uFk42BrVtziGSttQiWEqb9edpnj3xY1AWzoHI4eNSJu0V
	 xmiO4KCX/rcTPbFs3Vcesbhg12uc4nAAcopHbrWCzqrlJWaS/SZngVlTAmMkvHJEUiJG/
	 ZCmvl58LWW4rGmyM7P9VqLFZCbetnRWfRx2s9KnA4qT4Bu260P460vqNGNLXi7qNiKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594328;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
	b=Leu9iCsCZYvUxB1DXO1DWV+p1NbK3TgulXNp+9jP/J6ZY9SOrG+ciEL7rF+wy9iXGwRc
	 cj+oNuPWAX3PlpNcIRcvcgBIhghiJILodrFvmSqcZb+u9HWmNrjR7Ys/andno1ugPeflA
	 J4yHDou4dU228n4gMm4uz1MLgHuCWYrRdoS7tZF28BtHnwckttHI0KYuXhRexMmc8jVMw
	 ihkcrIU+WhTzo8wj8sMSCi/xUd2Eyqn+zAp7SswrSThBd9kIiepRJpvqaCqGkGxwpC8OI
	 PttQ16xh233VFrb7MP88hFhDBasdWJfDjtnq7dJkZbbIQxUhe439tWleNQywXbxOk4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfnLURZa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VsMwYKIe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E089606A32E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E089606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfnLURZa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VsMwYKIe
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfnnN3727571
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:45:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=; b=GfnLURZaOAYdHdLZ
	oaYTMVciUt4JC6xpFzfNZLb6hLJczh5IHf1RoHc+4OWE0tjO44+O5b7/f14zl8l0
	UwH8Dwp0VIe3waraimjeQbrTrQbxjnBJMEEg1lezI0LKqjT+JUlhlF7aickwpDme
	NNDAU3QMMUFWscHV/9skfmRdqvSKsr7Ywx0dvbS6J+KE2bC6xYuPfbkFe5TCIBxQ
	AWhnaty53WcVLOy95pjJf4aSyVSa/FVPfmaRtnYO3n6ShZ1FxAvnKtik9867Z6KJ
	UyGQwGHYuh74BqCILFtnNOkB28wZSIQwTC7HJpyE5ojM17nM72MRZKw5mrJ2Q3Jx
	AzVdDQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea988g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:45:26 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so3765211cf.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594326; x=1798199126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
        b=VsMwYKIeRc99ln5e5glgZav1djpdoqsNOSIb88kgGOXLzJfxGOTLrR8OHExOJgduDw
         tDj73QYdSInAXDpejM9iwLjsovVCXd7u23Lb9m6GIEawGKFkSTTvImLwNgO2tBMz8fux
         dKe4JKwZkOS2WLVdPWe5wutF4ly79ZnxDHdY3TiLh89wh3gNemSLroGQ9auVp54tTwTc
         mPHytqdNOVmNmvlbY6xtcjc6gQXfwBqhR9f4IWEJq3fteWykaV4Eky+/y/g935WB31Qf
         afRdry0W6M6kp1//g/IsEA5kT2qUmiQWRl0F7P21994hLKLQ4ihcIzYsRv93qQC23/BB
         /Hcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594326; x=1798199126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
        b=17v8E6VS8M4DjvzXIOYCC2CzLSfc313U0XMdKjAdTEyUgQumcglfc53TDfx0txKqAP
         UC5jgVXr2cu2Ls/688TbegL3rrkNFNse+wfK1pKA3JEA4kXpzZt3OLPJdJZMrToqrU5n
         par+mq0QNxQEcPsB5U7OF7DUENESOoa+aeORyMHmkKL/8fQ/7fY2YEO/BF3i+RsuKDpz
         Mh0VmtMxO0tnQDiSn/YwYMFwkXPDs4bf2RGluV42WVrcVw2W+KtVsY2xweJ9OCg0oxOG
         AzJVzsAAHJevQbfChX1t6WW+WmQmZT5KnjS3WuRMGOveDiqepBfymMusWWAB+dE51ia/
         ipZA==
X-Forwarded-Encrypted: i=1; AL+hErGiR10cnWR2pao1OGSUIGasUaC++jx+Yfb0itr1tZjR2xuleyg3xMRjaMynHQiRZcAA+UA9f/9uYS0sVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMGDTh5z72qvvhKF7+GK8M3nD7ysQuQ33AcIdehoY2E0uDdADk
	6BwE7rkRBu8udW6aACkLpf6/oAZiPi6zoHCijX6hdoTIw8BO2WA8cXYiGWIF+Ch/TsEqGH3StO+
	co9uclwa/3yOgyEHpVs33P2LTivyhnHpJQjMezzrnjEWVjglD2NUGcELFGQoWyoj8SQ==
X-Gm-Gg: AZFdTZdGmhgjsFHQx3eqaAqYZxKBVmTa7/MwxGJYIKa/n40HYs+6Q31L7TulWGsVv6R
	f075ORUGAnOazg//9qTtBjx9WxVB3Izk/lal4hW2Fd3fYemIHNL7ecSE/DWDKP8L1ZwwlSUkMNo
	d6RSyF548YrqE3Ej0tC2LommgCHehCfTp+LywSQBCTUgs3eGyK71edUq9MlJE8uMbNdjam2KiTn
	Hqk12oTlUMtfugxU1jh2IMslMiQyuXMH3S11foIBO/EY7UcoeKCwtfeW2FpAt2q3GgQ6sZL25cZ
	oJjf1EYQ/C1tw8hUETwCLb/ru+2cJQJpzFLAxC+ykjCXZ6Twrko4P2f1f4a/wi2wSp8pV977onG
	0WjjCtQa9HZ+mSNxQ4dZtTiasl33Op8gLTgBu/Alf7su87Ba7eFUBqCsPKMknVgFVz96vJqnXc4
	dLdQ7rdg==
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr90390481cf.3.1797594326027;
        Fri, 18 Dec 2026 03:45:26 -0800 (PST)
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr90389961cf.3.1797594325451;
        Fri, 18 Dec 2026 03:45:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90741sm260003966b.29.2026.12.18.03.45.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:45:24 -0800 (PST)
Message-ID: <8a5a222c-2998-460c-a604-0cad2376eee7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:45:21 +0100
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
Subject: Re: [PATCH v8 21/23] arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX/NKj9VCn5UpQ
 L9ggga/qIG1gKWQVDeaMS19bJuztdGMO+9rOOO91yZYK6eWmZE9aEOAFgiQS0wIXIIyKykD/bUb
 fKCJTqetBaF7YV0UNPKXXTYHhiXgJwR6ru/HgP8qMWrXHqnXWFZCmLQ4O6XPvXwOsdEKtVrNgyh
 g5Lcic98YfnGoL2VyHyFcdURODOsR9zY8m+QgG8BPF2/g0KDG+nVxy+lKG+X9TBeKaCt6iME8fg
 +r/j2DwoUnaDrdJ16uDXLVVhVBYEeIedAwnbO/4XM0Zj21aKxAlZTxuQAFlMtqt5GLNsAbsrOxJ
 c6A0LZuZYdWJcYgO+BWp5knhoBB39AHcw2ubrAboEm1jiFaltEQq9lHwKLjmjv0ReJ7snc4xBzD
 Z0yavE99wxW4IWUac3kEZ3QtpDq1o5O3gTFOxk3PeaU5iu/QiS5e1EmVUpnvveAOGcb6zovNAVZ
 elGvStpck1qsqrBN+dw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251cd7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=nzNRRroh5qzJuoHScxYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: RmgVFoxI8hEWgc-drbpJnXP7LuYy2mtE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX9bMIsYt83Pw/
 u6q8TLUyaHENPYoP+21IbdDKSE2U2IQrwG+PaxnRtyvBEXb6RDYtgFrFqEbDDSLtu8DchdMH2ID
 v2Vrgm4SjG9Nfd7+yxYyZR6QbOPDB8M=
X-Proofpoint-GUID: RmgVFoxI8hEWgc-drbpJnXP7LuYy2mtE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

On 12/2/26 10:59 AM, Wenmeng Liu wrote:
> The Eliza MTP carries two PM8010 PMICs (IDs "m" and "n") that supply the
> camera rails. Add the pm8010-eliza.dtsi describing both PMICs and their
> thermal zones, and instantiate their RPMh regulators on the MTP.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
