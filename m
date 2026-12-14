Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251947;
	b=3E/679FWO3BP9mbvg2OBWQYQTtVMNTh084nrDYcEx2q2wEJDiIl+jcrLUervdjmGVw61
	 IeqFg1bj1Fbr7kCm4/oAASqILpbiHGmpMIOO5eH0aOc1+kG3bmH4c97LdycVi13dtDQD6
	 mq0lnxtl6c9Ku+xAURgFK5OigHHZ23L/xUyml+oST76ziyfh1PfQiOV3Ey5OZcdpmXRH4
	 9bnfumjk+P1gCWrElH0+1s+kWzSeiSxvy76DQgF2TPMSjBCbGcm8UJf6kP5bTipA7NPdV
	 ebIAWA3uy12WD27rWqqgXMAljRtWX19usko22wdNKDmrl4cKekZCM1igVRbI8/XfI0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251947;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=;
	b=Z4qilxs5ceVvxPmki7kSHfLojkDYu7UODxS0c3QrBtAeJTQNGmLEUSCuddcLOsW2efnC
	 xVU16x1xdhO794TH1WEHjTO+rVN3eJoQqu0s5UNkbJD6AELUgZSoMJI3FISOHi5Fmtm97
	 7Y+D6RL4WGa5q4I8WmLMeFPbMCDzssvPRhLmb2VAw9Jpt6xDIehR8xx4qQun1dbwqj9X3
	 VSlfc8q8aI0ga+kvaGu5wUnVaC6cWXfVxgB/sZdy/ehialv+B6tnv676KggUWEq73G1p8
	 UPPIIbUZWttfQwB2VTODke+yX+s2HkXVKHEFqbqqPo/52RyI91zbkhiM9gsXVE8zdlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPji4AnO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MoKr2GDM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C273606A331
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C273606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPji4AnO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MoKr2GDM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHHhj039039
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:39:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=; b=oPji4AnO147mkVfm
	z2WqrZPCaGeKkvlcx21ZjX5rKBu0DVra/ieMtupKQc7eZqFv+hVe73Fy6S78s685
	zohwVjqOviRL+X52FNkYjccuIkpsgH3O2lzAlX4oJ2bpiPo5ZzlvPiGPuE0nt1GD
	Qa9qXapZjnI6aM0r9yw6eKvgRCD6DxQeQKO0HrJrm8IW+dMdJihJfTBKfeaZdkWI
	q/SUvkSkDojm3B51ko328A8R4ySD1zP1wpLeGH3ptWJFjknzOdxqr7mzUBH0kIVz
	6EVF8TcIAQs63EfxM7ugWfPhOn7VuSZgHblpn4QhiKKKRFDXLhp/HIQPPG4suwK0
	8FezfQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gu2m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:39:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so7067291cf.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 04:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251945; x=1797856745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=;
        b=MoKr2GDMumfBiMPoPMfBqKQfnaDQfF/nJaFjsQxdKfq+JOFE+uuOkmuxmhpDGdgBaz
         sM619LHwUCvshd1dMU2w2jmK/dQIVPRLQNDBq+QWp3DMDE+N/jzS28bd/4jeTqZA30Nw
         SX9zFN7PNwjL8Yo3W8wAAzvCw/H5UFnS8lu1dilKl3+Mj925O6vpo4TA9jF3M4DzdXen
         3jVuDCFQmw4bVrWMzb6LH4uQU/HcxIzXLhHjcSx6FSuqTGvLsTSHKdVkBbkjAE8FM1MD
         FJsEtmg9c1IicRNAxyz54fqRT5NV1AtaijT61ACWriOAqHzorZ/KIO6cGBhXxyAQ+8A7
         CFHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251945; x=1797856745;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=;
        b=1FbZyv8wksupQVktTuNLMQvudTvJTHuhxoXE6dVKcnCDgUhDLxNO2aG1FROwaSF8Pm
         Phos+v3j91x7Y3llPfvfP2wnfXCyVyiB6pGIs9JSuqwIVS1hCbSgZ/kx/2+XAOqIzKDD
         5y+Gue31WTagowC/bwrO1wlbRZCtsTum66/dv2QZcCT5dgFjNhz9/QXYG90UZadXltDg
         x51aWRxlBaxFBG1aqhdt8fhNJopORc4k4F2xlHiQxVzDqfUtvhXFP99/fVGzXdRZfwZG
         oos3rR9Lw4stmsADjsFdcw5VyBcyDhPW6I08CscJyXNaixBysoj4zTQ0MIdF7rQZyoUz
         kz+Q==
X-Gm-Message-State: APuU4Z98mc0/n/g9dOW4Jaa7o0rjBz8h7yMdAxzxbY4VKqSRYyk1zpKf
	rCGUk59/NNWiM66cAQE1wB5eMd4lg2GsFTgKlglY4ji01XUv6QZeJq5L0ZPzAs0u3X91dPZRm9K
	gKCwXie0aRyWo2O4lA6gxndmcz2Akfk9N5GzltBkx+zxlf+l5VnQcxrDa92KbNyDR/Q==
X-Gm-Gg: AZFdTZeXQwOaSwazrmXXJ0LgnByu8+CgalZn4e6spwCRhuHirjPJGUgN7DMIx5bZ81n
	J/bukgqOy1SRAkE0Pf9xBbwm706TZo8t1muTuFiOMfJtdjX02LlBkgxmEd4WkJ+Bk6SBUCWdT4o
	jtYgyqisV18JJ85L5Sjrb/R3IqTeWkPDgiD94cOAhGM+68rddP5GrVKAwDTToQq3Zlspj+9nyer
	Tg7Vu35Gr+8glOLJNvGadfhxLKxBIZOgRp3OGIj5AknL/0lc0acKKNrmxzsvJo9GT0tJrWq3474
	/t0HVQUprocjz74UxS+d3PT47goKw3mU7zelp5tyaiLQxWOYxAL84wmXFlo2Lr71j3o0EqAPBal
	174AZ5AEsKsmasYs9/wUd6Km2ggIPcCeB76mSIcOcrAxjC1G45hKwcXinuCUpoYoK8EbvxCE=
X-Received: by 2002:a05:622a:8441:10b0:55e:af8b:e726 with SMTP id d75a77b69052e-55eaf8be976mr110004311cf.5.1797251945203;
        Mon, 14 Dec 2026 04:39:05 -0800 (PST)
X-Received: by 2002:a05:622a:8441:10b0:55e:af8b:e726 with SMTP id d75a77b69052e-55eaf8be976mr110003541cf.5.1797251944415;
        Mon, 14 Dec 2026 04:39:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0ff7sm1290522e87.52.2026.12.14.04.39.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:39:02 -0800 (PST)
Message-ID: <03b7a75b-1cbf-40e8-b382-027f892121b4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:38:59 +0100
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
Subject: Re: [PATCH v3 4/5] arm64: dts: qcom: maili: add iris video codec node
To: Wangao Wang <wangao.wang@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261119-add_iris_for_maili-v3-0-d47d047a3f7c@oss.qualcomm.com>
 <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fe36a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=v_uuIaN51K7Rpv-7mJcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 0UeyA_Cs6brvlDNZOUH5XCd-tDvsSR36
X-Proofpoint-GUID: 0UeyA_Cs6brvlDNZOUH5XCd-tDvsSR36
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX2TX0gOWxqeXk
 YLr9kWjkRODyNaFJgaqZsLRX6V3AiYWl1rrbmUapquGPnSldoCQO6uzaOW5GOOwYmPVKWlmMQDO
 LBzm4qd4m+NQlqZzGlL8gsEG9wCVzbkr33L2POMNeQalFpTKZRoNMx6x17nGx+vjeI1Au759IW7
 r7BWGLt4lvUgWqtagq089ARaD4mbpZjEfDgDuswt9TfHpSVzTazdgCOAVXbfRhjoWbQ/CfJIbEn
 a4qcy/pvVpQEtQBqBoL5wg2FISpgNITb3IG58qjOq/+fSYZUTm1JdqVaIrvON21ETP80nP6kDt4
 JVUgISuFtek9QO+ogktTfrj2QMlBo5jZioieQ4jMmt3T87vYneAF7C8Htt5GC3tVdvVNEHMGWO0
 bqe/vhNV1khZvv8DgE+bgeUkRBP+M4J2vYwEssB6mYyU3TCWJxW+MK6gNGXpyaCG+KWBQpvro+s
 wUo8X5hT4/xZk0hrivg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXxNNnV7hgnlEo
 XZcV7gJgaff3Mv1cWqC71NO6syp3/prplB3t6ws6I3c59/dz8E6Lz1/6EvXKJroZMsBp9k+cRPE
 mtsdRVYA3ZYdJBxdYSISf4fOFC7wEGo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 11/19/26 6:13 AM, Wangao Wang wrote:
> Add the iris video codec device node for the maili SoC, describing the
> register space, interrupt, five power domains, eight clocks, two
> interconnect paths for CPU config and video memory bandwidth, IOMMU
> Mappings, and the operating point table covering 240 MHz to 1000 MHz.
> 
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
> ---

Please resubmit this once the iommu/subnode blockers are out of
the way

Konrad
