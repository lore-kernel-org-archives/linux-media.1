Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839187;
	b=S527rXqLTdlNwXeNEzaSWboxCDQDbHxEF90QhUWDSseyqbId6BIFpWeQKMwdVxTKa9Id
	 +omVag4arpXJHFBi15GlitozEy6esvWPbBkoOT6/qfqlzpF3lLTdJTiZwIOzfRznooCJu
	 LimJ9TiQsHerpet+kuE6adjZ6gy0WGWoZ1Z+xzBpMPOcrvLCSYU9tczPHjBwnqnJ+Vf2D
	 f+hgMyMQXaFACBpkIhw1zmYiKi3Qb/WmwlMyYQEceAKIIOMLKsSfgwyXf3QPk2kDbASSa
	 7IIf23RHDdKZgcKQiJzIFGMpSa5K1gfmJYfWqVQuBoX4+sloxK494tks3sLzN/mezDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D2eDnMnjfxAqoZzfE2bGes32ZXLS7QcIdbywPDigcfo=;
	b=p8Ydv2iHEZ14sE+nsuAcVFR7A43VvhXNxqGCWHebrbs4pDnoKpeKby0tpXN6yPSGZrAl
	 0pDWz4uP3txT1VSkKremei8n7GqQvdFuDYU6xUH5a/r6PDc+E90n9T/0xdQlcDqQOxfGJ
	 KRQy9LNWi6T2zweTaIeT6NwBDHxgUs+6U+8266elGcSiXI67uxnoHfD/IoRpGkR8Zwype
	 hGKq6GfineinnCYTlEzD/UMsDbnwqjpZKul0Bk53XoGcnDmtVZlYp+zAwLmGf+MM1e1gr
	 WyzEaxxzqz7qvsohF1QegRY5Hv0YuGvHncrtcKh56rr70j6H13Q0T8Xvwe3SS5aFmlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H3VvQKYd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="P//AzKOQ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CF9606A323
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 17:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CF9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H3VvQKYd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P//AzKOQ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EdvfF1658565
	for <linux-media@vger.kernel.org>; Wed, 9 Dec 2026 17:59:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D2eDnMnjfxAqoZzfE2bGes32ZXLS7QcIdbywPDigcfo=; b=H3VvQKYdWW3JNCmH
	T3HLD/8GVMuN0lmYbjmRx+FYKN9BxQBk32OFFE3p6JEzo33PemBf593U2pRiz89y
	RWE64qt7yeoUdjd2ZbMuKwqpVLJRciint9ML6d4ETBdFr63rVP5ndzqlS1N3HSgV
	O15+dh0OhwPWnE7JsXDfhoJKogTHYrI1ywMI9jBxmP9GQcNukcQ042wAyGM5vvt2
	pLtcfeaTDEHaYlcxjyAUUaUeHhRqFly7IjfW+54nk47VP1wg5Up+TEErPkSGGDCP
	ylforxMKxrgZ1MMOCbwTIChZ6Ni2e7qYDgMPG+yvKtbpRjdUzQZyO0MCFS0BgMn8
	TTdmag==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv94h7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 17:59:45 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c1cdccaaso143252eec.0
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 09:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796839184; x=1797443984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D2eDnMnjfxAqoZzfE2bGes32ZXLS7QcIdbywPDigcfo=;
        b=P//AzKOQtiR3O2AQAuwdvcWfRha8POnWK+LEdMhWci1oqAblUA5V91rtWbpoB4e6K5
         5GLvkGuFSma1WWrvBKNRzE1KvnPlujK3zi0G6S2sOF8KbgCm1wa4HFdnyoZ9Ofon44h9
         ZcRXeMUUTUaxTxugl+EpJqeELJrkuDPoqbxwXQyJ+MxUmN7YKQ5DvlTJdGaM3nUxhpq+
         MWSc7IEgh6fsAx3Qhm4pFb4dewJJDZKMoXrRPak3GZlIKMOL8qKE77nUCCMNnfC5f2+s
         ESPAWrpxe4oewhhcAde4oOZRInexNzwk7reKIdBLXLVKxtrqMrHARBL2PhZx5TxF5En5
         b3jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839184; x=1797443984;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2eDnMnjfxAqoZzfE2bGes32ZXLS7QcIdbywPDigcfo=;
        b=HQ8R8DLpds9FNKgNvGdv6X9Nb0sfKjCclZJjcQBzH6Ld0UJxGkGmJuRsoALNxOiY66
         27VYOo2UJrX3zossGJcOtPUjkO/orkvv0tkD5bcJzEscxzAIyTv3RGyYwy+xK3tWHYjg
         JtvE+Ut3GaRQI/OstKA7aokhHUjRjlSiKxTgCQ1g3OTXmgjKIYubr/O6Il89bEg0nq/y
         /GrnJzEu5lf2IlJlCU/VX8/cxXXr6Ls3BDHOHAx3nNXCXmqQMBKiXVWAGOOZkVMEPxX+
         xPN3kraLFG6n1E89scVaKfv10vya/GbxEJ0PDSfCR4djadIFzAy1s+SmoxKUsFK5QxaM
         fZaQ==
X-Gm-Message-State: AB4q+uEDlAV1lWbpi+oK6kUXN68e+b/k58MS4RyuUEZDDhaKvphsftU9
	IOS8KL18mO8T3wlPqhOqibMOsTGfDyrVvmkitIDfeOShcG7ZjC7uFIziidj83y32jO+k/LjXLt3
	EhP9bUflLCPF7LwRbhuVUOtryOXfwWH2akni4RBa1vlnF+fCJB2yt/qLJ2zDXskGaIAbl8xiLHw
	==
X-Gm-Gg: AZFdTZeGovknQv5vmw2x/vmquBECmkr4TRfMxDJRs9YqnOfzw+oVUWnIgKl9fd1OBHu
	g8Kq5Er8/0txx0XPJJyKnpLuGPF5/1BRRjzoyuzukAxhngSS7nhHGKFg7bj9fvIKKj4tmXihot7
	Vaw6eFA/PIwX7cPEHuat/9XgvfJ7oeWLkZi2HkYDUtw7kYLYdS6Yd+rujs/+X9To7+rYRuwwg6t
	CY7bcVDemKe3BpnKuI5VFoN8sv3a89J9gbg5cPByxtdGwtJqQELUq/DkhAb7S9HJC86PaeFUKgL
	ZOGmEcbitLCFdWWCLArxPJX2YJrlqzg/ng/v7xt+kGJZWjwXO5oYFX51cNJ81i38ZgGSqieYIyZ
	JZdncNILOOGPV5sBdx8fuRzgdN2sEfW73ch99YXj06BjPAW0b4ewShu8GAGL5XayC/t5S1LPg+v
	5d0kKETQX36y1GVOiMLnlpJeoOB2GBmI/Rtw==
X-Received: by 2002:a05:693c:20c1:10b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389c3bd3cdemr2814548eec.2.1796839184393;
        Wed, 09 Dec 2026 09:59:44 -0800 (PST)
X-Received: by 2002:a05:693c:20c1:10b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389c3bd3cdemr2814516eec.2.1796839183856;
        Wed, 09 Dec 2026 09:59:43 -0800 (PST)
Received: from [10.110.97.41] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm10959151eec.18.2026.12.09.09.59.39
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:59:43 -0800 (PST)
Message-ID: <3436df35-9bbb-41b8-b5b0-4f8f63530024@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:59:35 -0800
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
Subject: Re: [PATCH v4 0/3] media: iris: Add support for mahua platform
To: linux-media@vger.kernel.org
References: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
 <20261209-silent-outrageous-termite-c5ea8e@quoll>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261209-silent-outrageous-termite-c5ea8e@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfX4bHVOuGwsHGC
 KrtS2cEfdsn19PVnCg05zxuviCbZdkC0kprE6VBVGnkhZ3Q/2+0crD206g7eXGWwfXw+0wWoZ84
 CtVUhr4LlAWjAVBWxe0cvKdDnC5k5KE=
X-Proofpoint-ORIG-GUID: MZa0I_slgRTplERF1TbOwrhGWRcozJRN
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b199711 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=heOHQ0Z96kOp98MHNdAA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: MZa0I_slgRTplERF1TbOwrhGWRcozJRN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfX/Uhb26TgGtvD
 sQvBmOY8V9H4gD/55FSPNUPgZ7EIZkoaQwq8BPIvL5I4mCXls3mGf2PO2gPf6Qg4WOyuYMB/uJp
 UVrw90lcCN8/I/a50vPdjcn0HTKrlPZvHrEvuwamGcWuM6xgwBeZwKCe4WhZjXwYt245WgEjd82
 5WXq6aTnkd13gfrkUCC9l/LD5w17WjyZZsZM06tDN4Qz/r3umh3nNVmNtlZJ30p1yeuYYitlid5
 fwWdQfQWmYxYbuaX9I/qQJXbvGBWxMqDP0p8AWWPCm7sQHzeykA/O9L1oog6wpjKsWZX+KyKSr9
 PCe+WcMtwXl5H49RsLvLsiMsFOWprlOcWAPT9DKNxFuWdqAI34aMfBoLAM1zy7fqVMVGqVGuf2a
 fL1Z6r4tnCUkvBThklyyMpnd9pMWzgJlFo7ggbvEq5CXt02QVQ4kNL3yjkGLIxYZUOFTAQjgts+
 1kE2+ZeuAs82EzhOEmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090067


On 12/9/2026 12:06 AM, Krzysztof Kozlowski wrote:
> On Tue, Dec 08, 2026 at 05:05:25PM -0800, Deepa Guthyappa Madivalara wrote:
>> Mahua is a derivative of glymur video accelerator with single core.
>> This series introduces qcom,mahua-iris video driver support.
>>
>> This series depends on the Glymur Iris enablement series:
>> https://lore.kernel.org/linux-media/20260917-glymur-v11-0-e0c8bc914742@oss.qualcomm.com/
> Please post it when dependencies get merged. It's way too much in-flight
> patches for entire Iris and camss.
>
> Best regards,
> Krzysztof

Sure. Thank you.

