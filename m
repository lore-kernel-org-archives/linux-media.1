Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216995;
	b=d7MlUjlXli/4x0tmGqMf8B4ki9auZ4sHNPNy+ZSagcqmUWLK0yzQQdr+XuxJrAe/XgRH
	 4UrTbllJc/vUJM+Y9cWOk8Nv6YguDIekWV04bTYO+EFwiAXa97sWvkg28mEB7GSHKV3EO
	 Pz/sidjZqKYtAv1h3lOuqjau+1J+zdYrOq0RXgG5AI7AYgGHRz5fzm0XXUk4qk80eiWZT
	 UY81eEgqlDsfBdENeC+BjQ0NTmyfz9T26JUTY9fmWZNbOZYe8EdMzVYwNOqbVL02NUtH0
	 lbmXUG++XZg0OQsaMNZ1Z3aIj94BsBpuNKxx7mp247IO2sG7xvnRuMbwabObP4V0Q8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WQ3s0NLo062O10HBQSLvAF3j4Y2vttu8nVTdOZ+CXUM=;
	b=H3kv6LtM1yWH2bvHNBW/fy3NAwIzvbJmG+X6d1eFxV8NN3qJHBMteDY9XceZnMsT3iAj
	 ooukzC/6kFwu8hC8t8pX2o9QM3JXvqeLQi8Zj64JWSQY29yjrdM/2S9rdt3KsNLbuO5zG
	 7lDSAMCA5iDRt/+MyS0pF17VvkvYy2o4b0ciCBws0wVeerkbjz1aFZTl5wQ4WAeTJ5Ykl
	 SuXfyEB1RKaMqKyFPywAX0t6XAMt5kcyNaooDcdFOFWBh2/pJXFOEgqNfmD18nTP66RO3
	 hDY4fIhpZLdk4ZZsF1fD+g24ckW2qskFpcKuecwRgTuwtz+16JexkiRc4xy8idY+t4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hdBoPfzi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y1T/njTR";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D044606A323
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 13:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D044606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hdBoPfzi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1T/njTR
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Br9Ji1543824
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 13:09:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WQ3s0NLo062O10HBQSLvAF3j4Y2vttu8nVTdOZ+CXUM=; b=hdBoPfziMvnwFAdm
	Y7+WkJSRj525c+WOSRdnx/Trcsd0z0qRXtJ+iJWu2wRfBRwf5id8JvLOwdCUW4Pm
	QsqnTHB3V2FcrbjgyGbbhsw7UwPVVaxnlpLXAkFRVQRkCV2RZcvgm0lMIETHEMbY
	09VPPSs+MgwI6LEt0CENwp78P0JGUmlBdRlxVKkMIGpMFoofVzj1isEnm2o5+wZS
	Ox0UED8A/szKOKOLfxexgeI3arISkrihJfPT+mui4QrtHEnA0B2gAQaFc9Vh/oQY
	0s8MDfAgAUgf9IFyrpOqGYpAFuVzvthI7iEmq/wmTToaqaS7V+6wEahJw3zRsixE
	TToQ9A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq08wy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 13:09:53 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960bd17b5so1989663185a.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 05:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796216992; x=1796821792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQ3s0NLo062O10HBQSLvAF3j4Y2vttu8nVTdOZ+CXUM=;
        b=Y1T/njTRtLNZMrrELt3tB1OapbntJQT+TxYaHUC4DIwXUV0R+1krhGksnuAXGL9qmT
         7CBwPKDOsl3lbqyK9QutJPKoJuLx3twQ+qwXfy2u0mpkbkrGOqN1Wow7wqMVo2eLsolr
         hxyDV2hJK6Is+/Ek6cL4LWYcNlp3E7h+MF650KDGXzRmaDek86kXZ91/OfMqxE0Lw7mJ
         2i9dS6oWDRnsYLCU4tVxvnBu/Tud5pk6tSAeVoEbxJF7FsERqHEgtJ3BiJw3L04JuApi
         3wgN+OrQvJVFJBebG1SGDuk2V3wKxgw5f+yLLoIrHEjhd3b93oOGDYz1t87rTvu1KXrx
         Kz/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216992; x=1796821792;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQ3s0NLo062O10HBQSLvAF3j4Y2vttu8nVTdOZ+CXUM=;
        b=yyAkeFTZtg8jXo+xNj4Bje/qw6Dj+MhHgLf9q3CobwhX7BHSNzTIvUG8nbRUO5k05P
         OrFu4D64DITiz0OHqldjJaJRKi4Dy3Ri0FelgCDlcCHIuAb9LCbwCJauwIhUht4kLLT1
         0SlAxLET2aBjL8T6CiKJF5pRPGgIyA0nQxyGP2QjM4YN0F8U5tz6TP/ptWDap5pGjV7B
         OOD+BiJE6EC7E0sLx1AlJLYSvMKdjVfZqsfD8ntrVrcx81RIAclQ4XHEen9nqlO+W7VM
         s+0JE+Y8H8HJhPYzwgZJL0//fxqA/12GBKLkU+nBXRSMSSKBNPkAryKw1hSFJj0km/KP
         zQUA==
X-Forwarded-Encrypted: i=1; AL+hErErMkOgbs7kLFzjuhE9dFv62f2qwE8v9TOvIBUdJAul0CH1z5sTKH29GVMlKdPU9D10f4UpG90REuxx1Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+GKou0lS1WRSHOx6IGWWLXesMxfl2Xda7VwydvM2Vr7wSkAdkT
	ONr/x67xw3MIgLIljPkQCDUXbqdI8+T1YrkzZmIr1NIl45kQ27ImLwixYS98cftNtHbvoFXjBji
	lVEwNK+SAiHhAZSBh6M5ulxZG0PUquXow6LRAn61JBp2Yxpm74gNgo7XMb0doOxOAvA==
X-Gm-Gg: AZFdTZdMjHT5I6GA+d2CezyFg30aU66aVd54bKI+IG694BRDigwgXcjE8FsZbE3E65t
	dMmvmPws8h7TBaX7q2BN0r+Wp/2A3e0iilc0Q290h38Vtbp+q2WteHMMAnMOrI8V0DcEjFBPH/O
	mX2Rk+pMrDM/YvEPt3tihfWC+HOXztEu3/q0pjm5uQPI2uBkxY2DkjUF6c/HkD6mOliCzl0vrG8
	C6P9rIVHphEb+1mlvl0bn3skFelTDvtRsD0PBW1aginRT72KMH8ktLuwmi5hfoFDahcKLHo3Cl+
	Mb2lfzdeQr1pFU5+YESV0oysqtqD1XgIvchG8PPYEsKL37QYGUpKIm40BI6+LKR6KA+6/xsPb85
	igR/mVdyLeXxQolZgYHMlLXpy1LONA7grE5HZ0o7WI+EK6uVLhYzqUZ6sWb3IayeWbcrFqWV+93
	chjqs=
X-Received: by 2002:a05:620a:6505:b0:949:744e:12eb with SMTP id af79cd13be357-949baa10b08mr7326461785a.65.1796216992333;
        Wed, 02 Dec 2026 05:09:52 -0800 (PST)
X-Received: by 2002:a05:620a:6505:b0:949:744e:12eb with SMTP id af79cd13be357-949baa10b08mr7326456085a.65.1796216991810;
        Wed, 02 Dec 2026 05:09:51 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88f148aasm444013885e9.0.2026.12.02.05.09.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 05:09:50 -0800 (PST)
Message-ID: <14663473-7502-43eb-b678-e894852c6553@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:09:48 +0200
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
Subject: Re: [PATCH 00/10] Add the Qualcomm Titan camera NoC interconnect
 provider
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b1018a1 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=b8lgRNNWqk-UJdx_lrUA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MiBTYWx0ZWRfXx03h8HQcoBpb
 FylBjXU2spudnvBfTd/S5MM1ihn6mvlp2gU/G/5og1DTjjinXoUyVOnPjneX1rs7tzrxX6IQiOp
 qZjcXxpBVPmu9LUca9hpm1Pb8hHzzcs=
X-Proofpoint-ORIG-GUID: HdJ-Ascek0BwPHbWU09gTviWMfKEqliN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MiBTYWx0ZWRfX+YvEK2tR8zpZ
 +h4LeAQfOXK0M33QnDD29IIrifyeRk9FayyAgCoIA5JPdn0q8j1hqS11IBgFhZ2/zYlYneQ7Aci
 tzXJJrgMsKBdStGpaW3cbt+rOC2Pk6f3YodJevEtpJ6UP8eGPCR7T8OmRIu9HyoxaXeOv6hhHiP
 j1kiqgP4tAJZf5rEAfN8ZBjS9xCY36lvboXXTR1p/7YKWApp0TOWqVmcnCjixqo9j2sVoQ5sr6g
 XZf+2WAZrswu9NqjL3+EGNhTpzR+1oG1Ki7jv2BeaUTMwRVBMXH3TLu0RMcnQhzaDn3XkWilE4j
 GzYR/gBCk0MWM4z6cBH4manRCW++mSqPildWRkNnmVYZvKf0VbdvZJUNlOer0FrO4PIR7DhDOB9
 2ikqLkdQMdlzBm2lMZtYSJwLF7x4DrOR+1/csjbtVaP/AuSviX6UY2UphKCRKFAwtG9uyByakWs
 VkSm3r7OL0MpVs2rTQA==
X-Proofpoint-GUID: HdJ-Ascek0BwPHbWU09gTviWMfKEqliN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020052

On 11/30/2026 12:49 PM, Atanas Filipov wrote:
> Camera drivers can set a minimum rate on the shared camera NoC
> clocks. The interconnect provider lets clients request bandwidth on
> their camera NoC ports and on the camera AHB path. It uses those votes
> to set the AXI and AHB clock rates and select a power rail level.
> 
> The series supports SM8250, SC7280 and SA8775P. The AXI rate follows
> the largest bandwidth request across the rate nodes, with a margin and
> a minimum rate. The AHB rate uses fixed levels. The provider uses OPPs
> to vote for MMCX on SM8250, CX on SC7280, and MMCX and MXC on SA8775P.
> 
> The provider programs static QoS settings on runtime resume. It logs
> and clears camera NoC errors. A client can use qcom_cam_icc_link() to
> resume the provider before it resumes.
> 
> This series adds the provider. CAMSS and JPEG client conversion will
> follow in separate series.
> 
> Validation:
> - Built this series with W=1 for RB5, RB3 Gen2 and RB8.
> - Checked all three bindings and the RB5, RB3 Gen2, Lemans EVK and
>    SA8255P Ride DTBs against the camera NoC schemas.
> - Ran sparse on arm64 and x86 and checkpatch with codespell on all
>    patches. There were no camera NoC diagnostics apart from the
>    checkpatch notice about MAINTAINERS.
> - Earlier hardware tests used separate CAMSS client patches. CAMSS
>    capture ran on RB5, RB3 Gen2 and RB8. On RB5, a forced IOMMU fault
>    produced a camera NoC slave error and the next capture worked.
>    Hardware testing of this series is pending.
> 
> Atanas Filipov (10):
>    dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
>    dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
>    dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
>    media: qcom: cam-icc: add the Titan camera NoC driver
>    media: qcom: cam-icc: add the SM8250 data
>    media: qcom: cam-icc: add the SC7280 data
>    media: qcom: cam-icc: add the SA8775P data
>    arm64: dts: qcom: sm8250: add the Titan camera NoC node
>    arm64: dts: qcom: sc7280: add the Titan camera NoC node
>    arm64: dts: qcom: sa8775p: add the Titan camera NoC node
> 
>   .../interconnect/qcom,sa8775p-cam-icc.yaml    | 163 +++++
>   .../interconnect/qcom,sc7280-cam-icc.yaml     | 160 +++++
>   .../interconnect/qcom,sm8250-cam-icc.yaml     | 149 ++++
>   arch/arm64/boot/dts/qcom/kodiak.dtsi          |  62 ++
>   arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi   |   6 +
>   arch/arm64/boot/dts/qcom/lemans.dtsi          |  58 ++
>   arch/arm64/boot/dts/qcom/sm8250.dtsi          |  49 ++
>   drivers/media/platform/qcom/Kconfig           |   1 +
>   drivers/media/platform/qcom/Makefile          |   1 +
>   drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>   drivers/media/platform/qcom/cam-icc/Makefile  |   5 +
>   .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 638 ++++++++++++++++++
>   .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 146 ++++
>   .../qcom/cam-icc/qcom-cam-icc-sa8775p.c       | 116 ++++
>   .../qcom/cam-icc/qcom-cam-icc-sc7280.c        | 143 ++++
>   .../qcom/cam-icc/qcom-cam-icc-sm8250.c        | 136 ++++
>   .../interconnect/qcom,sa8775p-cam-icc.h       |  17 +
>   .../interconnect/qcom,sc7280-cam-icc.h        |  21 +
>   .../interconnect/qcom,sm8250-cam-icc.h        |  21 +
>   include/media/qcom-cam-icc.h                  |  26 +
>   20 files changed, 1932 insertions(+)
>   create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
>   create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
>   create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
>   create mode 100644 drivers/media/platform/qcom/cam-icc/Kconfig
>   create mode 100644 drivers/media/platform/qcom/cam-icc/Makefile
>   create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
>   create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
>   create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c
>   create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
>   create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
>   create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
>   create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
>   create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h
>   create mode 100644 include/media/qcom-cam-icc.h
> 
> 
> base-commit: 3dd8c790a7b7027abdd568e36db5e82ffaea7c77

Due to changes in the Lemans SoC device tree in the latest Linux-next 
tree, modifications to the current ICC provider series are required. The 
change is related to the introduction of a new file, lemans-mbedded.dtsi

For the most up-to-date review of the patch set, please provide comments 
on the next versions of the patch set.

Regards,
Atanas
