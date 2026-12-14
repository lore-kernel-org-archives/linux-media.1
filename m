Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261019;
	b=qFCzWu0UoaOaya0HJ1hh2UpJ8ExXi167gwz6X6lMaDgV6n623kKNE+7uSgipO4LzbVBX
	 YZ5zMNfVj7GXfADrx5oA+lj8oqaiv62bBLO5s4zNTlYtaM+rVGkJjPrGqvD93mk3V6tg/
	 o2xVqzD4TPYdtpVdANLzh+f6dwx2NwsGDFmN+9LIR6S8hfJWCg3zlXQJJvf1NvrhkITeZ
	 3b6JsXwrcfW0tz/e9JAABxC83s2x3g0PmgLxhz4W+n3RG4Isqpx3R1R1iBtEgRssjc3kv
	 Jin7LDByXn4h4ghhp9MAig0ZxFlo4YvErwgR0cz7PwzTKbnpR1MFC03biisBvcPWqqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
	b=UCFxMpX28Y8GN8TxJvr6ESHkKP7J5emKq66GEzgXCB4WZurNalSkKKHjk52B9pZEgZgm
	 o2yRVNRDNGCMJoUhOdGtPfmFN63d8KHElyBs4hpyqkfifarjTR5k4CKpARdN5oOiW35Ss
	 AZhgheP96lb40D74V+jx12InO8zU8NSqk8O21JfrWN1yjww1YhA0BcprGOonOlLJh0pj/
	 T/reNIwlZGpQmeQKEcNNi96NIQsOb920ddZWqr9iaA4rWEJ+DXX2K3uLVe06+ny6mn5Tb
	 osEQ0GTpL++ren5PepOa/F1KkKMc/HWOq5edj/DYEjX9CTwG7HcgvcLjjm216EQk8nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MOLaSiRq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbrR1som;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A685D606A32E
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 15:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A685D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MOLaSiRq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbrR1som
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkJfW1531235
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 15:10:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=; b=MOLaSiRqRvdgoVt8
	yMkMyKSUP4SE1eqhcjGi6a1Om53Gh+puC3EaUVTpSouO+JuVjaUEm/JxCmidRTLa
	brH3HxVshqcScjdpDARvHx8+JU7vKDxXGo7ywWBZHo7KcmlrjIDc7RvAd7GON/jM
	Fo8WAlLOSW+M6yUl2375ArjV+IhilQRKkAqctIXnAvL25Iba3ojl7ara6KZFtRv5
	P86NX8VtJDaOV/nuAeEHAuuAEp0ZXcmuskSngYtVuQAHcKnsiwjSZ4RoM2DrTeEd
	WMYaN5Ef2OCzq7eKBjXj7ZcbpjxCR8E2Y/3jGVxBmH4geiOT4BdJaoC4ceIag8ia
	8YJsWw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8vtp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 15:10:17 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso4957826eec.0
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 07:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261017; x=1797865817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
        b=dbrR1som5J2dGjmwbwVOq9hG8cGGTCnJGu8xdmilFPjKePt/gGNwr/TgUSc3lMXaiI
         ZhnC+5NAPb97cmJ2I3iqUWGYCQAzEHmPGTUM4m0E6MVIbKcIChOmNwWyceb3Mfsfg24H
         5okVx9l5kjs5ltnAOBhGILMRBX/13Ya6Cv3IlcWCpHEXXzU+CXo0UnrxnPaPgxCzet5E
         xiYD+7e4KgXzq2DcdY4cE17U4s7ErA9krOS9ERl4gVengzZmr1IhEj8jJVD0gROAgD/z
         EC25ZacDAt1g7DbVqrUNk3yZXhl+IZ1JlneH1AM/0Bg1uwC93Idl/HK3fylqTOgosJ26
         68dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261017; x=1797865817;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
        b=lbEE0d578m8QNDz+RRvEQ4K3kF2i9K9PFvTT+5lsY1gaypS223AoiGsvzLGUANmE7k
         PHKKhKV9h798QpE4RbG6eApKqWt+ArMFqjziHpEPJdbV1EankJORNADJLZY1lcPmsMxa
         3rTSa4EptmcAQKD+VM1Ij9cb0LSVNT2x74uHm11KMWDjd3xW4ktavP4fJIVP+K9Om0eZ
         Fap9oqTgOEi5hI0fQQUhhfs7R6GQhGKu7A4g9wNcGE7iaFaNb0dLHQ+RqXHVlVPD2sqU
         2ORVQapv+Naw08s7G8NVt9/N2WN35khjHa0/yKzEr0AanqMMn1krdtuARdWKMNs4ch4O
         N2pQ==
X-Forwarded-Encrypted: i=1; AL+hErH2UvchEadHR0aYcrifoC82OqbwsnQYCkHdyQ1WAArUVQlH1dOXdVzwLKNFXsD0Piev2QS5hHNx1BFQyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEaruFLcZa6y+uGK+gnIjx+wXFzO0l8MG5OSj71+YdcnmvjDQ/F
	qpYfCKHSQbe2M0HLXojLJrgcjp9kL6UqtH3LfbO9o+Rs2pkRf5DMnyBMXoOJrwbY8pcw0tmH+sO
	sC9Db3/WNxhsZWsiv1LsjhCkefnoY/3bHgq5e8nT1zDkYirxiILCdBOAXdmNCE5QMHQ==
X-Gm-Gg: AZFdTZecaao/0sMnfYB71h5g7z7IKATWBVjvhC9RycEDrfyO7aBCZ4lN4QyDYyK3uzt
	TaerAQrcV1wRUPzSITxp1itFvmam2/7LWxr4kPnoPi7g5oVC6p0KigdxZxTGKAZcyhghpPaVIn2
	Hjg7scq6sNdwUXEQFdJstvagoSkyVG5xKcOParsBIvYSOXOWYxVFcw3Eqrtd9uj6ovKMuCqag5V
	DfA0gbqXw75c226hBZfZEWnVlQUHqXjH3vauzb77Qya6tpcndlL/oGyx/kzBgs6ja17DKRSgjCI
	HLfHQpBCF6yLw+ts9Yzz1lY5GIWuTgucOeDVT5BXSuKUzdrD/pOxfY8EIbKdiSD0gkNscCWvIWe
	WGXvns37zRn4L6p4H0YslKmYHljW0cdlPjRVb9FXeEiECAiqhZUQvJQByztufjKqrubw7jQkqV9
	PfuT/H2BbpF3KZVIADndd7yi3BzwHatB6rRY55GzXVZEWQ
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr8814430eec.17.1797261016569;
        Mon, 14 Dec 2026 07:10:16 -0800 (PST)
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr8814363eec.17.1797261015592;
        Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm26090868eec.9.2026.12.14.07.10.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Message-ID: <16e8c6b4-d9db-4a0e-8d18-72f7d3a4694b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 07:10:12 -0800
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
Subject: Re: (subset) [PATCH v4 0/9] Migrate PAS clients to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: Bjorn Andersson <andersson@kernel.org>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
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
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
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
 <179717849287.1234987.9934051881040464121.b4-ty@b4>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179717849287.1234987.9934051881040464121.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXxO5uqHzdvip6
 rnzpp7h733N3jYFQ/Eqo4DQLArpVD/pKbEvctGd6azPSt1wJvDV5+C0DWbZjYwcpJElCRbF3RgL
 xgIVFfvi3j68WEmeEXI5uNmM4MouwRdUwN94nTzvI2AmC234YA4urDgdnHG+hutJDvvnkD1uII6
 4+ST/tq4Y1FcVEZZu+D+kupmjRL8Iv6bWOUM+zoTnp+LMeIKYOOV0Y+yE3ee7qujCzcI00CZsWi
 hMe+kc00waxe2FHagsrLYDl2Sjico0o5AXxvWZr4nDKgC6CZShBGZPt9+CVZreGp4C8LDaj24ns
 CCqICrWksTsNvnIXd6lUpuBH4kEvi2mXaTKNhmSBZrZd03uPWIGf2WPNOJAmrmDu9eEBgBHwNge
 nN71jNeOMNkLhsqQbZM9Q7VILrR0OvybXoIxHGKaXS5ndUvVi/nNkf+n1YbUJNilmZZWYtLjsSl
 t4UIUhdUivmhtjthNdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX2KXAxrqoXlmN
 8icblCKBAJLaHNLCTjkJnjQQq70emYwuKnwIq9oGE9TzZdu/a+kJ2F4xbFY9GeXjGBWRpA0pHJc
 L4+xAGORL91wjNDXCZTpAP6azV8mZ20=
X-Proofpoint-ORIG-GUID: tifOy3YXZOPKeHhJIFTWJh7Ggu8E4KNm
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b2006d9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=mKAEt_WvBhxFOPF00ysA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: tifOy3YXZOPKeHhJIFTWJh7Ggu8E4KNm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060

On 12/13/2026 8:14 AM, Bjorn Andersson wrote:
> 
> On Thu, 10 Dec 2026 00:54:42 +0530, Mukesh Ojha wrote:
>> In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
>> public function, migrate every user to the new PAS context-aware API
>> qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().
>>
>> This series migrates every remaining caller of the deprecated APIs
>> (qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
>> removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.
>>
>> [...]
> 
> Applied, thanks!
> 
> [1/9] firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context
>       commit: ca0bc77b0b8a8d9714a42c1fb2596ab90392ee76
The cover letter says:
Requesting the Ack from subsystem owners to get this series merge
through Bjorn's tree.

Will you be taking the rest at some point, or do you expect them to go through
the individual maintainer trees? (I've acked the ath12k change).

/jeff
