Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905757;
	b=Y2AQfZg3OsjtQ/fxl2e8cgBTmrCgpGy5/tyZ26sUYzq/fveQbAU0F3VUXDKw2iHDfEEM
	 ho7As59FRMS3oKK+l+RDda/DBsywy+tmF06/V2vSDS4ftYksb2h8yJjRxu3lr6ptGuOWi
	 bSwUdnhjIWbFwRJZpjTxF3NyU4Mt79AzoE9xVK0ODPu1ti/0iWlXIN4kCZi5VZqV4r9VX
	 O4ib8CQEgBzkuhHU+37vkYAxzU24dCbqILk4OPG5950OkUR2/5DtqVDFVMN44Jyoo20lZ
	 GXiY8VBBEOmpyFM1DpewPS/DcWkZZfF+CSVTrhEgg2CciFbo1KOcjsRgZlZ/PcS6zeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
	b=njbX9kIwTMbivoJEmXXTMXxIBxm2eNp9SzS7pGp4pVbjneEWP2ITpDrG1sIhpuXIhZ/k
	 1KabM32oaaHislx6GpmFBC55z/WFtCUvgzw/UgO8TfAbkfJym1Mrglkfy6wDfPoa4gjrt
	 +LTbSe7TkNHGAfQvQp0a3gJnDfTMFnNPW+sDpGkgY4KiERztLmhkpy2uDDCva5cni9jub
	 XGWG0BLeMAVY/h0jT8geaYqAH4RoOHMIi3dnrXPoK3ydKOW0xBxMqGc4PxeJ5DShq6oRq
	 Vv1NMYhNi8LN2VpAXB5QI7t+kVgDYxWSXwFCa4pTdbS3S2YPF1qIev7Bhyacqva1cHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVCU0m3P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bipE4YZ7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C95606A325
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17C95606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVCU0m3P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bipE4YZ7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6nacp2749071
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=; b=dVCU0m3PdgUASMXg
	oHX0MHvKgBhj6pV5n0d9d1mGnqQvbWNty8WQK5Sq15onrkCPEfxBYis7eqs2ovwf
	w6gLETOKay5vJX/+svNB3ypJzSpWFUBAhRogKqNJEUWEdgTf3rFWovXBXgBTesy7
	xohBjxPMKEquJmKjPEpIy6CShFA7tKkRTG4OFrXRZmbA9ypvxhAnEyKrL/gWQ2Dx
	3773tNtMbtaEMDkATawWidvxXTVSdXbmyMMek+5TTyCI80mBE1izR2dq9cu608/x
	suFYMOLhP5uz6Hl+mveOf9dzQr/Bms7AP9I6DczB1X94hMLRSIJJb164BCue1GQd
	LAT2Xg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bc5q7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d62b80650so45595471cf.1
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 04:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905755; x=1797510555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
        b=bipE4YZ72x+nitNldUoSK8YNu79MY9kWt4GluLG7v7+qhg/CmghDwRWIbJ+rNJfEor
         OrOKCwGX/w0RKXDfP2RzyiX7Pe4VuI4kPAlOl1INx91m1/Ex6FfIhfeYycmRpHA/0AKO
         XPk0qtB9ra+Uno55X13v1HyNvivmHAyH6mn60usCVHYaiGI3E2CA9BXt0o+OluQUnUzA
         +Tnj7hPCshnZbGmL6CKhvnL0/sYCn0GuZAwkmohWNqdX43bPtLIYdOlEm6GQFJoZfyzs
         Fu6zKdCqKgSAyEAfuw/gjR9s6Rsl/EQKZeCTmGhO0jQyJfXlpsNclKqPVOglXwmY3D9Y
         Uksg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905755; x=1797510555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
        b=bWnVkmqrobXWgtrL1DwqAnbNKsDiuDBhpD+qKmcoXUXC2slQA3J9HAkEwnwlB0rYq0
         rpwZaOlrb8eW/7wT9eniR/B3xGIf0V7C+wQ8k98mt+3ImlEKPR3rDIeQVh81MyXHRX0f
         Ag7kGU67jbQt0VyIRzNvemb5aQ6YaJiY3rQ7qKDd33C2pxuiFBheiWrNhqEeudVlkCWs
         F4MMqwwdH+RwuZYH4dyuS6VgGU28KDJs+UmKRJ9oKoXw9CqfK8y0UAlJDpJ/hvza2gRQ
         4G/MR2yl4hUnkAMadcDCRgbUzoTHxzQIJpqAk2dFJRQDfd4SwGe0UvJgChaJOXsaqlhv
         AQeA==
X-Forwarded-Encrypted: i=1; AL+hErGbJLmOwOEd0PJfkQ4z9rRSMULd316ieLmo/LKyKQu1Rv38tSRfVsh057N2apT0SbTDF2r3cG36UmNCzg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8b6p4Mwczrrqd1gZDWxdkkm5owjM0pGqOGbZucFaNrZP9+6zVv
	BHXZU/Fx3jTXYLrPsygxGbQxCXMFAJp4ZGjmeF/ckOqJDgGokmi9oJVX8YrzJnFvZQX763Weevt
	DlAdALnp+34tjZDvXBpEYbiszHpqulINOMCAc0BA9tT6G4TbqRTRgWpA5u2fQyGFGdA==
X-Gm-Gg: AZFdTZc4Ngy/NbmpTm9wEAP9YzvxXpLZc8D09HcI6H48XBgGSTx9+LdlzUOFbU1ilWk
	jj2M6BdK6pe/FettIOMSdO3nA7RYAh0fuOYA4Ay6upow3+yAxSFASRTWiksvlYpB+WkMWAxWxVz
	F0vSlzU8pa84XHK43B/UUwaqp5IrfLGRJGrESfKp92YsGQNdGR+v3YFI17NcQdRe9WuXX/OwMpo
	Z+uG423PqGkxV654dUdHs1Krn3gDs39Q54XfC5bpK9DASZ1BY1J8mRTm7iB5i+nbpNS5Zp00W1D
	TfIQ2dUVsSBegr2VrnzGzUfLFSM9etG1n8z0qBM2YmXaR4eaPB94BCQfuJ7tNwd+kLicENB8JAI
	Tt7EEP0yQyWqtoTEibHdkwbyWvEH6qf6CizNqKkMspvRsJrlTzSBjyak3tteeF4McAAkFqz3as0
	CfreN9
X-Received: by 2002:a05:622a:13ce:b0:55c:b800:ebef with SMTP id d75a77b69052e-55e7da59ff0mr86003641cf.50.1796905755251;
        Thu, 10 Dec 2026 04:29:15 -0800 (PST)
X-Received: by 2002:a05:622a:13ce:b0:55c:b800:ebef with SMTP id d75a77b69052e-55e7da59ff0mr86003061cf.50.1796905754607;
        Thu, 10 Dec 2026 04:29:14 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551dasm61371975e9.1.2026.12.10.04.29.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:29:13 -0800 (PST)
Message-ID: <9044ba77-b985-4f11-9021-99d84657c73a@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:29:11 +0200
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
Subject: Re: [PATCH v2 03/10] dt-bindings: interconnect: add the Qualcomm
 SA8775P Titan camera NoC
To: Bryan O'Donoghue <bod@kernel.org>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <aQxahBTYfnNKvb-vJJhSHhtPre8fdTAfRXAjhtQPqITsNUsf3qAdqn1sAxnufb3NxKpltXZ0D582JnXzOR9mQA==@protonmail.internalid>
 <20261204075339.4077387-4-atanas.filipov@oss.qualcomm.com>
 <ad6bde39-fe0e-4c02-b41c-3d75797396c5@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <ad6bde39-fe0e-4c02-b41c-3d75797396c5@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX3GmmM2Tc/9NZ
 TMi9yKrBhWFeaTE+/oT9S5i5QMZc4BTGeWdCiXlHxev/TWKOR3ozzKC/gvGC8yUsuP2xnfc2k3S
 JOiwLrL7MM/zkXp50ua5upkISjzQUmE=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a9b1c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=GcbJ7pkdiHHq6avSSUQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: nI09k0MJA2uHMKV0WReKBDq6P4n1NR9B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX+v+9ShGL7XPS
 GVWonQLsnijIqGZqVNh1YWriiyqI9IIwoB0dc8FfbgerHV5/c7Bq4V5xGkGrlmFwitKxOuaasV5
 L2O34tqKXJ8udgIaMsi9YCt/1Su0gdakezeJUBwE7zdzJAps1e9r8nRxsM1eYmIjyFkp04xNJbe
 E8YrNkuKF0Bx+jQ7w/646ZanxFFGZkL/Hse1mptcXWHbXjwFaQtHJUIY/FZvcert6twpQET9DSQ
 jCyEidor6eRGS7zofGNgjsiqYHh7QbOMu1ms85X4IMLSDUn6VQTKnNmWQKbvuBbkvF/6XYIv01B
 g3MI68zJlzfW6JpOOGIu4CCGxb41o4WfxM18C/GrzCdJBi2MqxfRGhYEcEZbyh2A1XrjyIiZrhN
 ecsuARWl88NQRjI34bNPm5hR0bH49ZTgdnU38Fg4f2TGoLARXrgSM3DKj8PBpoCOMD5GfufGUho
 FbHmIjy0/i9Mmh/D2og==
X-Proofpoint-ORIG-GUID: nI09k0MJA2uHMKV0WReKBDq6P4n1NR9B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100049

On 12/4/2026 1:14 PM, Bryan O'Donoghue wrote:
> On 04/12/2026 07:53, Atanas Filipov wrote:
>> +  clocks:
>> +    items:
>> +      - description: GCC camera AHB clock
>> +      - description: GCC camera HF AXI clock
>> +      - description: GCC camera SF AXI clock
>> +      - description: CPAS AHB clock
>> +      - description: camera core AHB clock
>> +      - description: CPAS fast AHB clock
>> +      - description: camera NoC AXI clock
>> +
>> +  clock-names:
>> +    items:
>> +      - const: iface
>> +      - const: gcc_axi_hf
>> +      - const: gcc_axi_sf
>> +      - const: cpas_ahb
>> +      - const: core_ahb
>> +      - const: cpas_fast_ahb
>> +      - const: camnoc_axi
> 
> Right so this maps back to the comment I just gave. I think one of these 
> clocks is the core ahb/axi confusingly core_ahb is missing from sc7280.
> 
> So, I think you should have an ahb, axi and cpas_ahb clock in 7280 then, 
> based on this list and I suggest core_ahb and camnoc_axi become "ahb" 
> and "axi" here.
> 
> ---
> bod

Agreed. In v3 all three bindings will list only the two clocks the
driver uses: "ahb" (cpas_ahb) and "axi" (camnoc_axi).

Thanks,
Atanas
