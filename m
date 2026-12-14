Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253099;
	b=UPMfSdAI/QhTDuhPh//qdsRrqzxnYaxl8HsdCbXdViXlItKenO4xI0++coQQ7eJ2b8Si
	 Mo7XtKitKidLgMUmGcX4yQOoT5n8na5NUb+4EGjkjOJmmKSWAw4EDQNOOxWuqXC/1ILN3
	 PuOpqwtYbcFNBcxJDaSYHq7DCu4TCaJ24t1gR8Po91FgZjB6cWDlBTtVWWJKZ0CNq4awl
	 qwfraYc5f7FqCcl0OQ2McYgUKFRaNyd67A55SD3++t0YyqkG4gnnA280IHgl6WhwoPzad
	 6gsWCCTqXcLHRdFI8N6jHDpsmDoXBPLDeCWmjWxOowP2be2bgcoCxofr5a15PMPtwMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253099;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IVO5nypTdPNGNv/ZdII7r4Vgbi37SO8G4t8qQh4mW5U=;
	b=rUFfEz9dOTpsrm89b5jvcOxNT8HasymXz3rQNEw+hmpRE/8ZZEl0XElHr7CFGbqx4oyS
	 v06ZA7X2m/HQlHtGeKiVKUG/e65Ebxa2rWaHmsr3g8f3ECusw64Wp9gXGlXH6ZijzJ+XQ
	 EzSCxCuBv2+zrOmnRJS7bJA4MoD/dT4QFjDlaimKvY4K5qcxPmEmE/S+uNtZqAzXjXNJf
	 bll097G5lU7gIaF63eJS31FqMsIW3NFHdoVVqgcV1r9OkuoWDC4hnk9Zr6UWpUoAchhsR
	 64hfSRLLvkDWbMlJk/oMmJysC19jK9jiCHmOvtsf8KDX9pcQUEzLd3r8yjurNplXPBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PJxRJvC1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPXTb4z4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226B3606A330
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 226B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PJxRJvC1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPXTb4z4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHFQp1079025
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:58:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IVO5nypTdPNGNv/ZdII7r4Vg
	bi37SO8G4t8qQh4mW5U=; b=PJxRJvC1u1Y9n6tMPZbCKcKB1uWTBrCr3MsFAE79
	r6Ir7YdQobTaWDawE5BPoLPWJRJX0thXjwH7+/3d8M9rJbvSL/QXPilNG4lxZvcJ
	nvijWNVWKAoMOf1hBG2nTdySGl9x88ctiNm/z0AZkP/KCXo3fpcNuLI/UgPkRKFr
	goN7Yrtn9If+HSORC3o0exm3ZBcXxLsIQyOvtknw4TEb6SB0QG8H4vlAXpErGJlS
	dD7/vgE37axc/r5JQ26I2b0XCOX7RMo3SdNCcOEjJYyywv5ks2j8iFPOgcfAQo9c
	dyyCsyP3Aen4yOgULmjEBmJaQn2FU97crrOYhGG52w47jA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grcc3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:58:17 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc10da5ad4so627100137.2
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 04:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253096; x=1797857896; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IVO5nypTdPNGNv/ZdII7r4Vgbi37SO8G4t8qQh4mW5U=;
        b=fPXTb4z4bxmngtlV2rETwQqE4AioQPu6gbpua6gHomQ7QSeZmVEN1cMgNqc9RogZBU
         0zzuoK9/ziilg5OpXScdlgGESGkvelUvTl8b4qSBmgAC4gZtefA2m+Webji+fDi1jFOA
         8yvWvJfnNuOwUlVZ1LXwh0yPHWNSUKYRL05L2WqKsbkPxkjsVlrE3DrVS92RynfdjKAC
         5s8kVUMndmAkXNFnMwbqOznOL6XW206SDggktg/ZlCZVdxUTK0QaC5hrs+nhb3Lsvp5u
         870rPnwWjfqoeZIuh1njzcQeom438TJRkNnsUis0sLhVCkeqvC9FmXZ+ulO4ck3uzrWn
         3c2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253096; x=1797857896;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IVO5nypTdPNGNv/ZdII7r4Vgbi37SO8G4t8qQh4mW5U=;
        b=vxP9tENspLo5F3aHng1mMDZKhoHcLmUQvOo7SivA18fVVSjxJIuqJb2b+DLIIwJi4c
         fD9DuFkzPtTKNuMSQv9Zl4I8nZ74HnE++DDAPE4L6KvAXdAtRP0UVUKCqs2Qo7u/CnYw
         ym86DrlhvCKELsSrC5+63fdTwwOwpPhHrBNrR9IpACjd4t6eYSCuKSg0NydOvCUChey8
         eldpK0rUyUrCzn3lX2yPgVYpgXOt8ARYI0H7PFOEOflW5poB8IFDpqMVapg2JAP/7uu8
         KQM8gRLlPCXC6/2aOD55R2DTNmWDnR1jZHAEaTX9O8M8822mg9/GcM6b004yb/OtjgAR
         kOuw==
X-Forwarded-Encrypted: i=1; AL+hErEqzWDaFQcHYtaRmx351hWuz7qg2yEWUGsE0qvVivxpfC8kYmgdf157qXZEyojSTgLgEw7++4IK56zqDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFCg2yOUCZoWRwr+mfKkLCQLYkh4PHaeAYonllzhPsqzV1fV+ot
	IeI5qqzk6/hsAFHYN2uo872XN9CkRqusvTSkTTYINrS1KWjPEG1f+z7tyUqL9Ucx2oSyGajD4AY
	kubJJpl72D/lXs/CkhD7mTPPl99kaa3xcnRhAOT+RVuoqR4tCxbRjZTFMpIw8+M/Epw==
X-Gm-Gg: AZFdTZfQ5u3vzOSkQjWzoWfGPSxzEwJfc2lGPJ6mHmVQYX4IyqrBtvonK5u6FVN7NmB
	KvC+2zKbj+bF9m7dQt+tqN7nDQZ7BVVN5qTNpv5OPWoeygVf0qpnMcHjIOzpigJtYosJqfvGb1x
	YRF0OO9srWxdVxaMj6gVxomvdSj0CM/AB027/7xOAqp5Qb8KB3LMeR6aeYoylavJNO+HIzHGJpS
	JywacZwTiPNH7FCINSGjRsTT5iR6NGbCfLuxGAbxweWSN9DyCKUXnDBxfHo6N7HcGJj1QwL0194
	wvjomTHJdeWZZlWNTfLJx8kw1U+oijGOA4bvp4qUmW1SigZpZBfjr0CgmF2bvDfBYBgluNDCOoR
	ZLBp+qRVGcKMccCvgktvc5V5nCQBAzBGMUHGpNRwzMGM0HuVYjvL8Pbese2cpEHT/b7vZ5bGm
X-Received: by 2002:a05:6102:148f:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7db8e17f96dmr2873913137.33.1797253096193;
        Mon, 14 Dec 2026 04:58:16 -0800 (PST)
X-Received: by 2002:a05:6102:148f:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7db8e17f96dmr2873895137.33.1797253095525;
        Mon, 14 Dec 2026 04:58:15 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d73add5sm10439682f8f.57.2026.12.14.04.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:58:14 -0800 (PST)
Date: Mon, 14 Dec 2026 14:58:12 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wangao Wang <wangao.wang@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/5] arm64: dts: qcom: maili: add iris video codec node
Message-ID: <6skysjznevmbextzvjcastjy5sl666lgtmujsr7uoi7mv7jxwl@qoog2rvdwtt5>
References: <20261119-add_iris_for_maili-v3-0-d47d047a3f7c@oss.qualcomm.com>
 <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXytT6JpIeU/6R
 GiDKCE1DNL6tn89fgk1g9ona3AgG0PFTsHrArfIH8sNz1loZm/zgkLUdviSvPFXrtPbyc6iH9Sk
 9JqYw1wIr3bdXuAH4B+wqrlGMmtprNGcdVArwEiuansqHsTpqnziZp6/UCNFWPZJfNwZ6zzOz2u
 fWZsBasAyVwPukj74qmqD2aUQRQ0bVgWAyunat3JlKxuszJZ780uehLb1Bskvp9jKDF64XZnoHv
 esLcaAI3SG7KCE844efNvURFsNxWPL1ykOMGEWHmsPDY+9P9+ZQ/uBvfF63DcruDceVeIRAelm1
 usJ7xIF7wizMJ8jirbhq+Ntq1HhUhleg+wWNHnXdqd/4bq36TO1JsI8lTMUPaSERqH27xyX6kjT
 eiuVX0FbIrPUJUS6/KOAZ1y9A2X4oaJHsWd8MbPUJTlrK6PTqXdWGNMbwHUtSlYZRyAaJdzTLD1
 LntlAAn26LZeFXs1uKg==
X-Proofpoint-GUID: Mwy92MHvCmz4_NDi0KaLpeBFLzBhteUG
X-Proofpoint-ORIG-GUID: Mwy92MHvCmz4_NDi0KaLpeBFLzBhteUG
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fe7e9 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=PZS3lQ95PdVc4097KfsA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXxZE4MOIpHuig
 CsUNQk+VziSbIoDxAeI786xfASc6WjxCpPjHGnRqFbMhqffTTIPvv3rUggyWy/mgN6pzOhcz05o
 p7CdbSYopuSu6dWukWLXSqL9f5zV2Cg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 26-11-19 13:13:27, Wangao Wang wrote:
> Add the iris video codec device node for the maili SoC, describing the
> register space, interrupt, five power domains, eight clocks, two
> interconnect paths for CPU config and video memory bandwidth, IOMMU
> Mappings, and the operating point table covering 240 MHz to 1000 MHz.
> 
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
