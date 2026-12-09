Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839248;
	b=cm1FUD8Ppy7ii9u9nWbaRiTTJEG2V97n4VvLvYr0v9NqCzWBTPD0MfdvHtKdoo7fxDxl
	 bHgzbJLumjYMZBgwRSaz6l/dBlmsHecxER2GNnlzx+ksi/9EUlOEhwiGmPp9jYgQ/ncBa
	 hUUNGZ89kQFgo0mtwhPTTvWPD3Zu3GsRFdxQyqj+5cZOvh7wxGxSJ+HPFpc35ixdtzAqO
	 8h7GEokAC08iqEs2Y9vV1Zs9GkcgiI7sYbCv1B30zlklgeR3VMA/QfyHWQTt8l3IJfHDW
	 7ClbVnp1GKJEv4Lg8unl1IIcGt3JsdqR/qPVq6rtfKg4Et8dZqm5DB+c2SXL4Smoikw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839248;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=muUcCpn2/zOksACcEU49dAQdeJrL8Kh1Z+SH85zlJKg=;
	b=LP8U4FiGgGYtmTZA/YqUpYakusEg1Ek+0ul0nYk7AxVC+I+Gw/fh8piTnq1DwIq3+e2+
	 NpIiDi7ifrr1OimVIq5HPmMrX9JxpNl28fMIsNhGvDpOcgLKP65Ubrvj31glFgNup2BdB
	 eq5pwDJLUT5XX24x9IOFLVygm7lQFaoGAE3R+7XZWJRqzuLY6fSU/V4r3eRNsf3i5mJ1n
	 f0dirmJ1x8ElpbhAbpdhb+3xjfr/efX8DGv2ShkMEWUNEF9AeYg2YLalb4cdP7QYFcGjl
	 S2Qm5FA6jeeRLW0WCXyU47eonuZSwGj7IoRFgNbo0bLzn8cw9pMofVx8WbN6lgkIwcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0xmcUBv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZgspPoLY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5A4606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 18:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0xmcUBv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZgspPoLY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H5qcD2749072
	for <linux-media@vger.kernel.org>; Wed, 9 Dec 2026 18:00:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	muUcCpn2/zOksACcEU49dAQdeJrL8Kh1Z+SH85zlJKg=; b=D0xmcUBv4mS2NLXe
	CBOFMbLgp7RTxxfwUTBm+PbX4vjBRUOqMRzgXm72BJGFAISxri1icMa7fxoDgRqR
	lcBSbB8SqkIALuMqwC4gzIvnXLRkTcmL7MsPlKAJVcxOUKdNIRXwpGjaH12yUbs/
	9QNerZUC8SLfvIpwBe+mZYXqvr5ph3yriltOL7+rRcvqjszn7plBjx5qLz4HBAn/
	3IXWsZkbVAP3QhNjzbGS1PfV2mqtsjNBiQQ2ShHKfd9712vuTR9Qz+ARoWcjCy1b
	7X56TrcMyZMb38HauFZB9fxyAp/yNNTdtzZlZkiRZjRDjRg4zYfaxzj7XtxJYe0P
	x+ICbA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b8bxs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 18:00:47 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0ea256364so90326b3a.1
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 10:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796839247; x=1797444047; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=muUcCpn2/zOksACcEU49dAQdeJrL8Kh1Z+SH85zlJKg=;
        b=ZgspPoLYJjjGFD68FNZZaWRmS0cKCmUe78gKaJqmKIxPCra2LOYxejYrpeBPqD8a9I
         K0r1WbgpUoIn1O7Fzgv73aNni/nuOyGjO7W4q/xRa4sKyRoLVe9osC4Tp/hC3pM83QDc
         UqawJNOgVBxcEjZR4YRBEViMXGxb/aMZRC99u2UVrGQP74UBcerdUw5pUJAcIksRIG+f
         j6HbiDM0IxI4Zq2KLcd3ifXs0erscrHrjqYMyg2RheAixxgRq0UjO+M4ITkOIoGnbnvs
         W8sEpt1UI+PfgLpJVKC+Wzg8bufnZmKetqO4YKyNWFBx3HmeMJ+oJlKFWtkzgYwhqN+I
         lQZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839247; x=1797444047;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=muUcCpn2/zOksACcEU49dAQdeJrL8Kh1Z+SH85zlJKg=;
        b=TS1GwhvOEV+/c11qJcqecQ1/SrPDinkUTuX7ZQhq1h3YFvNTF51Kudt22WgafWs7pC
         LF1I44tJFBBMhm+fVKhB5tJZIfSk/Gg5rOOG4PAn4BY0a0iLhKHZk78qaDpF59gJDDHe
         UYNIBz4prLj+qZsrUCchw8POsIZvVp42hvCejDuaMLqg8hfz6drUt/8GDpbA+vCEcZQZ
         ev6O2wcy88rxdXMnpCwGW5lWcOQ7CG+Gf2G0uP38U8OfSwF9OEndghkNy7vlBkk4fj7l
         IGxQiVYW41ReWD+R/UddGhI19BJD8DiRSVBl2SRj+CtBWaHNeptwDI+5FQx30A5RXCKT
         F+lg==
X-Gm-Message-State: AB4q+uEyxAII3znIuFVyuV0sdrBGfrIRHeOPQ7GoN0vxWDmHQ/P92RiV
	Z9aaQiTFC/Tu4YOXnnJLOVP/prs/ZmNGCm2jB62dgbYYCZxlxdW+OrxDxKw+gjgn029TN3PtWYE
	uW+uSlv8J5XIxxM3g9UonEg430bOBCDa/v4+5Uf4fcuiYxgIsGhp/sjebrxp/d5gBitcyfTpBNA
	==
X-Gm-Gg: AZFdTZebO4CoDtoZKUa9QSPY3ektkARq2k09LQuA+SDRdq4BuI8oPnxcT5pWquSQ+Lw
	7LziA4ufZDPD+KuwR+y06fpRPxWl0SBOgMCp4/y+7oIb4Lan3Y1Al7B1V75A9zT9bS5NhIjz1Gg
	auy8sg1BkyEoidySubHPcUUPR7TXyS0JTO+PgcrBzUvT2zUymkJZ/1zzNHdSHl3iY+MIFOksj0g
	1zIWaTtBxzALZZFcfwILhi5zn7lE6owUBFnkXGGKmzSRDaxxqoEPwVlqo6HmYyPRZVeMmBhZJf0
	OOJ5+5n8eqbfqzr7dgQa3VfJhmTdpzBWuhduIzhgN/IxvN5XcMQIg0PURO/xn3hwIVp2EpYjNhv
	3hIqQJRBi/WImXDB2WMkzod6S0Xueu02d6pfZaonkoCg3asSEm2twaeCrJpZDhdGwzDMVs4fmYR
	5BU5KwfavXZYEPWQkNZJnMF/sOX03R5gldKg==
X-Received: by 2002:a17:90b:524f:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b880af852emr3634702a91.5.1796839245304;
        Wed, 09 Dec 2026 10:00:45 -0800 (PST)
X-Received: by 2002:a17:90b:524f:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b880af852emr3634622a91.5.1796839244618;
        Wed, 09 Dec 2026 10:00:44 -0800 (PST)
Received: from [10.110.97.41] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc865aeesm2191467b3a.47.2026.12.09.10.00.43
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:00:44 -0800 (PST)
Message-ID: <f598de16-a880-405f-88c0-b6da222cd5c0@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:00:40 -0800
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfX/4P0bXw3HQbQ
 aUhfINjiSq2/FCNzh6Vst1sNAAeXQk7SCI3lzguvRjGd7m2ubUYFdnojTkToBPJZdnBrf7Cl3C8
 CeQT17E0ut1GsblA7SrOAfayY5eSvRo=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b19974f cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=heOHQ0Z96kOp98MHNdAA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: tqgp9w1D-60AB2wg-rTJc5H1xYdcEmBZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfXxyJxjJRdW4ug
 X0POKhYZQD4jSvEduud6K2Rolx/rvb6RcjIzxP/eSoOJBHe9KdpspZ2x9IwTbWbmzaOJHuWPbUh
 lExr2tzucGSZZLPobHtWB0WhSwxxePj5ar6uhBWP8x1ImtGkpfzUv4VuFbZJ1Gu4OMtqWpK1i9B
 +njDr5fWGpxtF3b8Ebxq09wk8pDFdJ9e5m4hVVIuG4eG/JmiyatOy7xT/23zmk9iEenAHWc1THJ
 04XQ2O7QiKeaBaqLQ8eZvYCea5MoKJcBx40FF7yDr+InOPbVbOTTXk+neX3EBGYhjqUB3Nd9qFS
 d4E+UlhdCS+wXa7emZEBR95ZbJYXms7rUAC0uFrxmRz6qnP0K47fh6eHWaP9afF5xDvohkZ6HSx
 qx1DCDye0uhESV2qIJbB5auIZsADv8Uw7YKXz/9tXNnTLkP0R81nv5Fbw6O5fT5WpMzvw1PdZBF
 MJNFZPcbeleSYLDjt9w==
X-Proofpoint-ORIG-GUID: tqgp9w1D-60AB2wg-rTJc5H1xYdcEmBZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090067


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

Sure, will do.

