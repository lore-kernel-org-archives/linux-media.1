Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275384;
	b=x7FyhaT7ngbN00m1UdI6m9PjvBqCwgvgJtulX7rvqcIhbpZbhZngVg/PuxTICYN6lG+c
	 LGbNwmm1qJxwFsXN8iasZv2ELYLjHkSqX2O3Cc+wr4h37AXoccCHex4jJR/tDRyJHIjMM
	 tNKRomkdklr7CoW/f3Jk9zl3+7Ug5r8XMzj9ors0jLfcEXDL6twDsoaTqMQ8Xbna7UzNO
	 NZTX+LvMIwkFasRRqphp5XpIgMnPOI3vHGfRmQ8WeFHqtuL1eopjy8RKlzIU4eH6HFgth
	 ESqTRDcbd9dLIUN45W9T4yxwL8OkA3OJc8+KgTiRVJFcUbVSgSsxLMXtZcSlxNQ4SKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Jyx7Smk9NHqC9epJ54B0hiFeLXFZ9jwVFeKm7eyFCyw=;
	b=iT67IkLWn7j3Cud0SfpGiN73udzuhfaKMoBw+q26Qi8l4ANwHu4MlSaiJWoDGxHeIU5U
	 SVpM+qmQYFB4susGx3sBtZ7LdN3uxOqDZUViADc5jBFHqhxNniqVmMedklyhRVblJp8nO
	 PBTNr/z952CaTQ3Zt1lGXOjAgFr/+ID6zrar/XOVOT7a9MI6IxVz+DdrGSg9nqKAJDgbh
	 WIPKHECDOToRQJkMOhNdWxzidAL73n6rhi4KUydu+pwTl5MTFz2GR+o5D5NJdP8qfBZ9I
	 O5ploj3FcYjCvWr+0NVx7kkCBx+37F7EECwv/8dKYcy5OekuOGxjDg49VhR5bJ5E0gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NVwo/8SG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AlPRGvTQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD16606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 19:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVwo/8SG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AlPRGvTQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB8uC3972052
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 19:09:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Jyx7Smk9NHqC9epJ54B0hiFeLXFZ9jwVFeKm7eyFCyw=; b=NVwo/8SGgP9rwBC1
	rjMWNB9c46bb8DSxq4LBZsvxz9InkvBp1HEGJ18qssFhZAcWaslOysLnMjg6HXYF
	YYfKB6tJ7K65n/pu1LQEt2PvxFQRZClg5FMGYwt6Oy6FZQk/06k1PyCrUKV/Gjlz
	Zh83E/SWqRZIIxgjpYYX6OC2hkIt4HBezcs4XafQXn3Y+/HPHRO0qBYbloKKOjht
	E4+4jI/zgVgRqaLQzNvMZeAPFBQFhkwMkauuX0X7FYUJ5EFngvgYU3cGg5gKz0qW
	Jh+wBwR3kHr5Sh1SahD2+oFVTiFhhEl2WhaclYpNCngtkmxNQ2v8dRGNzffS+DEy
	+lxx1A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9afxd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 19:09:43 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55bb7f70b06so5459481cf.0
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 11:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797275382; x=1797880182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jyx7Smk9NHqC9epJ54B0hiFeLXFZ9jwVFeKm7eyFCyw=;
        b=AlPRGvTQWdqsE1PoboCyafqbSmDM4c+qKd9p6JF3Rg2aY4pmiN3wsqZ1/SNPxHYucH
         K1rYLen4Q+NNDGLGaPzxP67UWflnfRwyOsuCP1X0Nx3Q83KV4SzOpzWCEPNicASS1UKS
         sqeBFPW4qBi24Hr+hoNHbk0rVdp7t3fDxDmUQAfeKqxHy5E1KCu2rRBI7mXn+jvAoa0G
         NPxR/+pZL3evZX8BxioV11oBfnyCQoplsMTlZKsdLZ1HRZKb6chlrULem7h5bgAcAJJX
         kcS87aOgWOnMIqp/wYSF8k6UD6e6P+9ZVjzY65v9psjSsk5ty0+pI0JTPVkB3ttJ7pao
         CRXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275382; x=1797880182;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jyx7Smk9NHqC9epJ54B0hiFeLXFZ9jwVFeKm7eyFCyw=;
        b=URO5du4Ofds6T+uuNUt3ovRGzocCHhxMIedfltjRxk0/xHbKzQHvrztR4r7AFEQiMP
         TGnhi27DrvhekKeNL1GAcuVWJLSGslYvjRJDpSFCcO3CRaURn2s/qUM+w+2KhCx+D8iO
         mfKf3bmM6C/qnh5UoOocJkWvERYzugG8L4SbeqlKzsG3auMUOUgRYvD3dLeSg93Uhy3y
         FAfDVbHzMw27Q4N+u2UB/51aKxN0Ou9vQzQYi3VHnteijoUiR3FcQesjOeeuokrUjXOE
         QnJYf7SiuOU51wG4fQrWvjRAGmQ8MTMeimBq25eiQo9LZWZcLHKM1v1YekJb6Fy8n7e6
         UE7w==
X-Forwarded-Encrypted: i=1; AL+hErGIIm+kEQ2n4bvtxlI9qeCSPl34eGVf5U7tyHa6+K2yA7ksgF6dnYA+SqCxXWFYMJ+doGpJM4xdR/OJQA==@vger.kernel.org
X-Gm-Message-State: APuU4Z84GYTF5fbwo4uLnhRkwemLs4G40jVLTXHvUWCGq8trOGhB7ksY
	QCke4ZxCf/hEPgTIDgWkMlBBNNjk8tt9KbSk1DuZwhBqnA8DwbrqFVMTJFrTTxNemTT0ECPuh5L
	hqe0V0tjhhARFe8pUpN/Hke4WXlV4qasb6BraKZKJ5dfT8aEmHdSUu+wni11exs0yTg==
X-Gm-Gg: AZFdTZdL4QSRzksutrSIs6RINHQUZ1BtDAmgLiSnzCQye+c7JTDdJgg5w/ZwBFe7JZR
	BJDnZsdqY46L28mXEH6PQW3zoVyWBY+eEx5MwB/1z0L8BqQommTjslJliWoOSbinfm5UEhA3EGl
	GY8WM2nAjWI+G6rvPrJ2/ieBfuGjUpyBjq24tOMbfMVjI4FOxinWUcPWE/AKjNME4C+kJCT8v5D
	D6neT8kAtn3CP6CYrwuLGn95YMzmABVkXpPVZFkvwH/Ynj6LUYjW0TtW5TYcIH883AF/us0BYzJ
	Whz41Hl5yf4q10XB9rQrQ+mMUjR6BoRK76hsUo4PBc6r4J/NKHuoImFVMCtC7NsXTgTl/IuxmSr
	gE/u2n1WcHepzG/+C7es7uQUsKoSgG7hByYvxKHaDzYbn4lNhEXtodeih2lBkenBj3/+BhC4PUx
	GecUI9JL4qPMnV3YraSS5p1Vbd2AGyHIHGxWkpAI4nVkzIqpYubwoELvx1a0W2e0alKPtm8VOcK
	7nqRK1RajOt15izpdAAZXOYQArbIeZl705sKckL4P9zMXqAqAEiEA==
X-Received: by 2002:a05:622a:228d:b0:535:a5f7:d598 with SMTP id d75a77b69052e-5602c1fccd2mr15906821cf.39.1797275382128;
        Mon, 14 Dec 2026 11:09:42 -0800 (PST)
X-Received: by 2002:a05:622a:228d:b0:535:a5f7:d598 with SMTP id d75a77b69052e-5602c1fccd2mr15906381cf.39.1797275381519;
        Mon, 14 Dec 2026 11:09:41 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560168125csm216508166b.3.2026.12.14.11.09.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:09:40 -0800 (PST)
Message-ID: <7d5456cc-b137-4ec6-bfe8-2911b8329098@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:09:39 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH 1/5] media: v4l2-subdev: Turn on privacy LED _before_
 stream on
To: Joonhoe Kim <26rote@gmail.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?Q?C=C3=A9dric_Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>, linux-media@vger.kernel.org
References: <20261208193448.28807-1-johannes.goede@oss.qualcomm.com>
 <20261208193448.28807-2-johannes.goede@oss.qualcomm.com>
 <20261211090034.12259-1-26rote@gmail.com>
Content-Language: en-US, nl
In-Reply-To: <20261211090034.12259-1-26rote@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b203ef7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=6d2SkeKwyolpGSHBgh4A:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: MKYCJbP_Vv-nDxNd7myS-385hM6xl1Kh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3NiBTYWx0ZWRfX1DeBg3Jf8oFH
 aCQ+kADZDOPfrVLlGOB1+vcUgzb6DnozLBqa46bZ7C+o9tcEP0yfS0aYooLLNn1ZhLgIQ1TZiqL
 LdX5nd6+jM9OFs3fWAbBfsnOQgNFqXAUIESDutSpw83xqYa9K8uQuNq2yK8kc9xDmVkrfVSgdjs
 oF/yx3+qOerPL4+BUp4SBAFWMtNlJ46JshBL5etBIj54WVTVuDAFc/aM/lkz9hVti0bbEZMSCcA
 ad4A+5gh6dmsxHvr/+yAghq7hmXRecmZb0mijDp+xswSPnF62XbOF0+By4KmwpTyeIiKjBpM+sK
 D6GQakeu5wztotFgxhXjBdapRaPppGxAPI18FWB2yMDFbLR6yUwJvhb0/k/NB5qaOKa0t/Zaj2R
 y+EU9NACVwYr9JxyEkOm8wH7mMTTSQQRxUO47CbCWvj4/L26/mYu5rzC9obL1ILF/wIoa8wEprP
 GV+j1D/r+s1I3lFmTNg==
X-Proofpoint-ORIG-GUID: MKYCJbP_Vv-nDxNd7myS-385hM6xl1Kh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3NiBTYWx0ZWRfX5vsDCzmepVn8
 77hn5e/SJ0AfZf00iJ3GlbqqIf6ou4391m0YQDJUp8V3x8hkCX2JVYcm4fkDfuzbxNjPeMZAKrT
 cAziTThbStvVghyLjFUMHiHJ8tuLvEA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140076

Hi,

On 11-Dec-26 09:59, Joonhoe Kim wrote:
> Hi Hans,
> 
> Thanks for this series. I tried it on a Surface Pro 9 (IPU6; ov5693,
> ov13858 with a DW9800W VCM, and vd55g0 from Sergey's v5) on top of
> next-20261210. next does not instantiate this VCM, so I added a local
> ipu-bridge change that binds dw9719 to it as a dw9800k. The VCM and
> ov13858 are runtime suspended when idle and while only the VCM node is
> open, active while streaming, and suspended again afterwards.
> 
> The privacy LED stays on after streaming with vd55g0, though, which uses
> enable_streams / disable_streams. The sensor is runtime suspended and the
> LED is still lit. With ov5693 and ov13858, which use s_stream, it goes
> off.
> 
>> +		if (!v4l2_subdev_is_streaming(sd))
>> +			v4l2_subdev_post_stream_off(sd);
> 
> In v4l2_subdev_disable_streams() this runs before
> v4l2_subdev_set_streams_enabled(..., false), so v4l2_subdev_is_streaming()
> still returns true and post_stream_off() is not called when the last
> stream stops. From reading the code, 2/5 and 3/5 would then also leak the
> runtime PM references they take in pre_stream_on(). Moving the check
> after set_streams_enabled() should fix it, but I have not tried that.
> 
> One more from reading 3/5: the loop in v4l2_async_unregister_subdev()
> uses media_entity_to_v4l2_subdev() on every entity of the media device.
> Some of them are video nodes, so it probably needs an
> is_media_entity_v4l2_subdev() check.

You're correct on both accounts

> I'll be happy to test a v2.

I'm sending out a v2 with both issues fixed now. I'm putting you
in the Cc, please test.

Regards,

Hans


