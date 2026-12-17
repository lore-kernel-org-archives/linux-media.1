Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500097;
	b=5Ivqt/gYnL5BsVTPIJFQMxPJebcPvMbPG9uCV35Dwg5ZrrYsm6BAEQTh1IqFCgGuA5i/
	 Wk85HgMk1mHRI62f/CixXCJRxl49YjhBhz0KZkGJe3thnYnBwOAjEZNVLr6lmHhyCUjKN
	 esvdvRPXDFzvK3QeylLNIOALhxLqJmx2LVvfBkWgZSaewC7DqJi2jJFCZQo4Belz5OGr3
	 2OxNxcx6GKJLWKIBitmKDJlNEBQhw8OK/J+yjgW/aTDHK64QogHWWr3cc+F0wZdEIapdw
	 ldYrFh1w6TurZv0OmtqezWhxPB1ClrnJ2kLbn5RiBAKjxKbgCaL2+gLya+XjzrcVEmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=;
	b=ZUYEqa85tGn46H2mwyER9d/MNjaE0PMSXoy2OEk4OB9M0f6mbXIfnhWRiKp9sY/mlo2A
	 8vzxncsVlIIVBZGzLBWaxL+yFqr/DMTUwnUCXVHEE7ERKFnbz71w8LIIkc2TUemNW5GD0
	 M3U4LWGS85IXZ25o+0urhT4GyVfAFvWIboQMDNw+00edxO3QsOOybFSJa4zeLL1fTml1M
	 i1uRcdAucD+gN6Zo7bSvVkEb9m5rddgaDGySINwZZShGIw7SnI6qSBkMU0lJyMh/dfQ0i
	 bruM21XlrbuPR1X9+1zSKp2pRnF1zv0UQCGmAN9zHVC2bR3uoMcVMPALfimP85dfHlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXOrbKmu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3tEH3Gk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE47606A331
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 09:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADE47606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXOrbKmu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3tEH3Gk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2eX4071304
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 09:34:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=; b=FXOrbKmuWK/pYFUm
	Pv+AdIhpEkLlDOlZFNetLT/3OEo6RQwTuI+yhC/tSQgoxNRSgEx/I7zSh+MSARnG
	/NgFAchdjcrNE1NTn3X4vGnKhvQd5DF9eOjTK2pz9RRNVLiV8fssH36/SabTBmpK
	+adUeiMvWcAAiGEr18osWSEZpWuJIfwbsokc8M20rlFYlSSr7AxMza2pUPd4Y9e2
	hIeKscrsR0V5eSscTidiHqr5eQkC9c42rclkma3RDUQSSACxheH+VBQGW8r3/hOi
	5m/JJt5/fnxlsoVqjvXxh1bcoVgoZ6d7+ZnuE0F1jDpI9+WX3XgvnXFQg19QUi7f
	cI3zzA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h4b6w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 09:34:55 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e7c8ba388so1110751cf.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 01:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500095; x=1798104895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=;
        b=M3tEH3Gk528Pjx4F3HrjlttYgqsEuNPgoR8dd3vg43MjBLt6yYpzQHg67J3WPeeUjH
         gWcprFgnM2Bnpy5aXEkRaSNrDNj3O9/uuiiILmR6S0Ru4TBLtMWWFUDel4RW+Gre6qYm
         YQoc7cF3Arj7YfoD0uA+MnhL12kOgylKvwM88Ag+FJNIhh6glj8Vf++b20lm5ntAEWP7
         VrhvFTh1uq33QPanFNrlUfKkuF7Bnnc8UpAxPZcBKB0FeMUBSWWn8+MW3Ha75aw9X8d2
         HDFtO/SBptRdIMkIR1YGm+Az7X5CZ5N/AsHvK3Z5Al/riy16kBnuBM6xJ9ui48UD+aHE
         3WlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500095; x=1798104895;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=;
        b=OjU+BdZKWKAnF0IpLin5hszS4A7rsyryK8q1rlCyS6WNODPyGfeOm6C5/4H4b+FfNi
         2ME8lKgbZTRScDD0487aJU1iW8FflVccxknSBDOYak2kH8Z7mMXwjajyPhvou/xRoISD
         s/hhve4Nk2w7yWXnebYIIYrhDoAKSy1Ne1O+l02SH1H/yIQX22pav4gtkkRyuRlsF443
         I9Y7/7+zeZBrIrfTEugmJm4YgGrT4Z5OeOcw/zb9o9AWZ8F717wB8+kO9eBMEMlxWd3D
         Vp8uTx75hpgLI07JVsNebOrKUUOSBYq7In6AR1UhhhHtGdpEOZ7/UeGdtKx2cqa8IagW
         UeFg==
X-Gm-Message-State: AB4q+uHBsWkzAMRvDh3UH2YVLdzlPQs1q0Hy3jSbGcxmFvKx9YhT73Bp
	fSMqYaoFidfTmxH4+OiU75LbucEO5tiTPRVKj6HUNq+Rum6DPCTJLYG52KtJuPsmcUZZrmOJ/O+
	GfJzhAlYeMBkaRyOM8iUDbtMm58yt8MrP7xi6TMVO7UrJq4FM7LcH005IFIz5fochNQ==
X-Gm-Gg: AZFdTZfumxO79bL5plIltVyIG4XqNFW+UKP7BqgV+EN52OvIfy82MZKjsNfqIvw3Ivi
	z+O20dYuwVdq1UK06sDPogNL8o+B6H9mHyWKcfOfhTImzb7xj/IzecwPLPC2E5cwkc5T2iNkT3X
	MycC0/k1dKKBOkZPysxb8H/xl3TRtximiTuxWUuvqAcKI6JCc15vRL1hM3+q+6PFKFZV1T5pDG1
	enUkY3scJFxE8dESEySF0DdLQ69PJN9rvpLkyv5jhzt0z82JfNM1+s/FG80bK3rwjD+nZAEwXVu
	3xH4nNOJhB0VyqGB/iOLvYiWkEI1FpohYK0Kam48kb+21Gg7jX5cUMlvZW4+7ZUo+XraQaOC+jw
	Oq5xZGa6ocG9YYXTffFhaxtZAYVo5NralukY8HciUowroEk2wTIZ7+mSbQ98NZmnJdj02lMhvqT
	9qz1m1Hg==
X-Received: by 2002:a05:622a:8595:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-56050a87729mr19587831cf.5.1797500094897;
        Thu, 17 Dec 2026 01:34:54 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-56050a87729mr19587431cf.5.1797500094396;
        Thu, 17 Dec 2026 01:34:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f17920sm154081966b.84.2026.12.17.01.34.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:34:53 -0800 (PST)
Message-ID: <93b2dded-7ca9-4b38-a242-97dbe1d26e8a@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:34:50 +0100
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
Subject: Re: [PATCH v5 0/3] media: iris: Add support for mahua platform
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX66buEPgWxmmx
 kLoSzMAhmb3ljFSFh8swueTUOXaUdHGbonX3ud4F5wyaIgqlvRAwzhC8AJ5vxpi6ZuPfEgOpf98
 6xulPJpbideIAkPcDJDouQykVXFUlDQfBu+1xFo6I4jOhqBEfUEDzOlpYmzwx/VdPrXtJ6eu6Nx
 ty2eoLk9f1fnri0jTwhc/5ImVfePnOKnspvZT5h/k1pbvhMVOkwoAPu5z4CdimEHVuLrKlaUcko
 kkHdBdYb6JbIe/gw3PT2trxoCU13cg5SmUZiRK3KPECnftf1+MPxLTjACQtLsYvDUa7YR4Fde9i
 FiA7h+vMEVOWxnnUTu6Q1YWP1flHBOW1usSSyf8ba9kPI76Jftyo+QwbWhrRO74cOU/L5egMQcZ
 14nSRNIfXUy5ghQdJl8fJ0+21dXkYjxsl0z02zsXwl6BKmlMCvuWDJ++EBbHyrLYCh5Koj/gb+T
 A0FJAosnX3nJaLIi+ww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX/3SSqZRmfABI
 7nhrRdwU1JKgSe3nzu4SOLRgb5p9y2jukE9iJxAKmJg4XHua7HDHgZAP6Iuz6miNgViBy5rtB6u
 8DXWCI5IkJ/3i5CmCOwjXMd3/Wgk+24=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23acbf cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=zsi_aElMClTMOsyu0mcA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: K5WAmkJD0RDbL9UJFdU5dxtcV3L_VUNh
X-Proofpoint-GUID: K5WAmkJD0RDbL9UJFdU5dxtcV3L_VUNh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037

On 12/16/26 8:15 PM, Deepa Guthyappa Madivalara wrote:
> Mahua is a derivative of glymur video accelerator with single core.
> This series introduces qcom,mahua-iris video driver support.
> 
> This series depends on the Glymur Iris enablement series:
> https://lore.kernel.org/linux-media/20260917-glymur-v11-0-e0c8bc914742@oss.qualcomm.com/
> 
> In particular, the qcom,glymur-iris compatible and the corresponding
> Iris driver is introduced by the prerequisite Glymur series. Therefore,
> this Mahua series must be applied on top of the Glymur series.

As I told you the last time you sent this, we can't do anything
with this submission for the forseeable future.

Please resend once that is cleared.

Konrad
