Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313715;
	b=Cmp9N7A2F/73luAK7tk09gZTrZJXXXxiwluxN22LccOuEvHOQjxLYmM9EL1zpNFSoF0L
	 ODF8vFvW6cFvFAMMi7Bxp7TCtjccrXk+j2qG2+IavarTFGZORLrENH2YqTRrmci2Opw7a
	 8iIpVJxQCJrU6T1UhW+pVSz2lm+qCqh0Kjf3RsEC1y4mafNPyuPte6jeSdAsw5s95pRu4
	 1kC0wgIPSI0EPgvmr+hjaMQRHX4J3fXgNrclJizqPmmcDd+3ZKoHxUV/h0v3r8Gqc094u
	 F2Sa0H7Cmlvv1ItQ6YElUY8Flo9CUliiYaNCoqKmrXDH0lfTLd5Qdyt10t3MpmIm0uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZDQqNx1iZ+6l/LykX63jAQTw6ACeEx56BJXH0p0cnDA=;
	b=qAS8FE9EhLklPee18gpdV4mhxAbvyjJ3yThNe0rXcaqyq5tlEXP3xqWQdGH/AacBo96Y
	 GyVj7M6GVLPhr3fEAlpqie8XQ7jPK651tFtJaS14tl34c1faK2PW+ZRqt/uYwTQmnOcGB
	 cyy6RewwAWKV54rj37d+G6yfrfL8+4ah3NuOltXN8gX9f7LsBSwm/aIZ//FNsoGoWNyIb
	 EY1da5aUA6XNoHX/T3839j5PPtAiFa83qSMMGVCOHV4Wi86YtKDcvoJekDoEa2OuKwX15
	 WvUqVkjKRsWgHBMgTq3MbN8vQaIumDR2xq9r1kX3K3HmRPaL3CXRWdJIwJ/Vsq8bs3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rkt1XyZl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TeIuFKXA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A3E606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A3E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rkt1XyZl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TeIuFKXA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fn79k1839019
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:01:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZDQqNx1iZ+6l/LykX63jAQTw6ACeEx56BJXH0p0cnDA=; b=Rkt1XyZlzF+RlP0o
	3mfuQHoJwV0bQySOjTivuaWp/nwEIM/u7HWB/I5Y9P5NzrlwbgAmHfXJoVCH8l28
	Tsc9J/LVV4jVY3Zp5xFFUa2VE/MmQU4N+kteWkVlV7aBu5SNLB3YKFRcbHnMf3c0
	k466+joaAvfHtoVUplZ0AX/sbsYmaoaiHkBo1SZEuBxbUzf1aVoloXvNee3/ReDm
	m07DGwyQ1sI8bjmMdGB6UmQZ6C/CNpTWEYJJ3HUYiY2V2F5GIjwM4oF81z7jom3u
	rv2+Fn7hDaum1gzJIrnlJBvPtimlq3xNuMJlssxFTKA8eWni/XxViovpC662OtM9
	n96U5A==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjducu7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:01:52 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b501e92b97so147268967b3.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796313712; x=1796918512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZDQqNx1iZ+6l/LykX63jAQTw6ACeEx56BJXH0p0cnDA=;
        b=TeIuFKXAsBT07FRXipixUsOZAH+wJ48YtGVvtEqtX8IXoGcBsWkzAYnVOUHqJkuw1n
         md+eHk4xmHP1+2UEJfp8xcKduxEEmCnkwB0eNwRSwhV5gxdEiaYwpnpAzfYhylCF97/U
         FC2kecwsKk0EvlPHsjqAIl3kBCGH/MRefm7cw7KD3QnxYBbL7LAlrFWd1M56bpuuUIHV
         cjz2BeN4QtuJjd+12IqPZyp3GNjwGLnkyzUs6TdIzPHuj1p3y4s3p2wOrx0GxmHHUsuv
         4OPXJdI4QnSetG57T1+Z0hZOmoLOyLzyQfFaBqnyRAgLbqB2mTyqVC8fdWBxLHzUwWUN
         X1NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313712; x=1796918512;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZDQqNx1iZ+6l/LykX63jAQTw6ACeEx56BJXH0p0cnDA=;
        b=zZefsVO8pdENr35tGp6Qbwef1JsmAHLyrrTs7tuy7HqUe7PQ5uFIglN2PZbFaySEho
         b/e4JP9qLLHtk5FAGrcUP0u/7NxFKGYKwLf37kv29m04+kF1r9wCvOM09GPUT/F208Ms
         6wQhhkGu13m/aydCXqaElmoL+nGUFftIhr2qk1pr93TqIAsACbYctglfGap6thld8GaK
         ssw6F2AU2Hqm5mKtH5eF5A1v5vVeQPHp0v8stfL5s9ENmJr4/ErbXq64fCZhmq1NMYQ5
         PaIz/uhqBNca0pvchIGhH+VeVFQSE15Nwv+bGSTwZk0K3H1dKl1qjEaLGi+iaJhp2wAA
         +jmg==
X-Forwarded-Encrypted: i=1; AL+hErF3LPdPmpINl0Me9fF8LxmyRznje5odlsjb+OyLd0oNvPbYFf+mS//ffY3x60RvmQ3ZMD4/MP6IQOPnyw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8G6S+vKhgVT4ojMWcvDAOAxIefCQPknszX4VK+urm89dvOHm4s
	feHHgBVdv+nWTvDE01XxBXjZfeIquVJO39+GMMjPfEE4lQf1/TnsTwDyWZFA4dm9YYY2NzSUGBr
	jMAJ2EES8flktGO89mtaV7P5LRJHbAv0oxJhsqgf0lU4ms3AGu/7U+ivIK85yBjPmRw==
X-Gm-Gg: AZFdTZfkWs1txopQtCSo9j1OlXII3GPmrBL+ejBkiLQCfeUSSxQBlLaQ6a7wgHH0mDv
	M+8Iu/rmsBVjC5GXwLOeBP2i4EQQHo73pVF85uZ3NHiSV75WGKVnapnbkozbSYXprT6RmGgs930
	ofZgfft81it4/RGF54+y/61+F6KSwwZz42SvnvfnEHOpPEkqfd6CdregWAUB50k/xTbMe35aOrS
	41vx+XjN0bbbyfE+4IB/maOQMDM99k1/UYDR1R567/ErPzfF/4HksOf1i3jALSNZzgKcDsgVdtL
	+TjHfuIpo5aY4vHSKG1X+MPIYjjriY1SvLfOsAnyJYwx2PmquHWeTXCi8G5PADAuclZJbjY5yjZ
	KADYMmwpxGnqLdu75jAD/rY8ANpZkPjIu9Enb7CVJ1s1Bzlb5npb3XyOwxVoPCAqOI+Uoxqfafx
	CLpmv+6JjSvqs=
X-Received: by 2002:a05:690e:43cb:b0:67d:a6fc:6bbb with SMTP id 956f58d0204a3-67df44f65admr9337649d50.87.1796313712092;
        Thu, 03 Dec 2026 08:01:52 -0800 (PST)
X-Received: by 2002:a05:690e:43cb:b0:67d:a6fc:6bbb with SMTP id 956f58d0204a3-67df44f65admr9337611d50.87.1796313711626;
        Thu, 03 Dec 2026 08:01:51 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm86818855e9.10.2026.12.03.08.01.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:01:50 -0800 (PST)
Message-ID: <19e03bd1-7532-40cb-a751-b01b930b7073@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 18:01:49 +0200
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
Subject: Re: [PATCH RESEND v2 03/12] media: qcom: camss: Add streams enable
 field to camss resources
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, Hitesh Patel <hitesh@ebytelogic.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
        Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
References: <20261125182326.2767771-1-gjorgji.rosikopulos@oss.qualcomm.com>
 <20261125182326.2767771-4-gjorgji.rosikopulos@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261125182326.2767771-4-gjorgji.rosikopulos@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: X5oCfGDrf2Yfb4XovK7lQ6s4xCCJ6PYK
X-Proofpoint-GUID: X5oCfGDrf2Yfb4XovK7lQ6s4xCCJ6PYK
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b119270 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=gmv_cWQL6D0Jf28gQFwA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX8npkSOL+xopJ
 oIyjAX2ZcIDK68rI9P91wL4E0tiH75VurMSDvclPKwsVLbjDPAfUUX/uczauL5o7tdbOBWfaLrZ
 iMYHdKUuMwNyf5bLZhvbHWTX8jPx8E0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXyJ5DEud3vgeH
 pTdjJhIYx/DXHbMhBAs65SjupvpcA7dvPLGmowxDeziuUC0QVzuvA5cTMFu7XdrAluCg+kMKeXW
 sDC8Hfuw5iayDW/KyhVrDRImrXB5fZ45YGBuWRdZT1QygL3t0eAK0o0uvWZ65FaaBv1tVFpzvvk
 xRS1mWPRnzHWXMqjMh4+EeWiqqe2MuoTG+Rwl+ltcwtGBl9NrMewaR0VJXtld4M8/9r7+QHVOuy
 k0Qo5k1nhpOZ45WjQfEnMjBv/HzlNp/lVNdb44PxjOhhlRI5Lxq1ASf9wbRbeay0xSzC420POGT
 tJSB4FXcL26oOdDKpqfnOtnH0dZVYSCl1bnTMYXPkmF1aNA6qMonc+Zeny2c/PPNeWRvgGcJ9BJ
 1L6sqnHeejHhAcusBvMdgrVor/OywnKTho8LezBcowYy/7+mtVLMqNB2GqNG0qqMc0qC3jDdp0K
 is3Z5628tx6qGOu+1Ew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030062



On 11/25/2026 8:23 PM, Gjorgji Rosikopulos wrote:
> Add a per-SoC streams_enable field to struct camss_resources, used by
> subsequent subdevices to select between the legacy s_stream()-based
> pipeline and the V4L2 subdev streams API.
> 
> Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss.h | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
> index 7564a7c46fa2..621ea2e3eba1 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -121,6 +121,7 @@ struct camss_resources {
>  	const unsigned int tpg_num;
>  	const unsigned int csid_num;
>  	const unsigned int vfe_num;
> +	const bool streams_enable;

During the internal discussion we have decided to use stream_api by default. 
This means that no need of additional flag.
The v4l2 is backward compatible so everything should work as expected.
We will need to test on all platforms we can test and most probably
ask for the community members with old available boards to verify this patchet.

~Gjorgji

>  };
>  
>  struct camss {

