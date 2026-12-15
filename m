Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334225;
	b=hkTthSpy4tqihMsGgkc5sf2PTHmjl8mxx9xuBBXhX/URCwWFtlhG0ZxD/CzCL0fRDBhE
	 dyxT6mn8TT1VxTm1bm84CuLFiBMhifqax20QSHUT7+4luyXcagPoIFkwozpSDXa+uRb2x
	 yMV4Adu6ZII/rj1FY/iGpobje+5S6m5KfdR5FTcnqb4EFxiDpht8Od34VzJ//YIwh9dar
	 OAq9lg4xVa40Ljf9r30TixF+5jrgGQD9Q8YqCvKwtjQPO0LujdNXmHbdxX7kHgWIu2f5i
	 3R+8wYvZo1eLmv9SOfeRtNstDbNS/Ize4FtL5IeS+2rumwlronujjTAUfaHBC0tnH2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m5qkY7UbcYBbL99rc7U0muB7S79Qry+yqgTxRUM3gkI=;
	b=0QOlIL1mC7xiEoFl4LowLJJybZyHPvjzcQRtfkvYH+MjwiJ2qGP9g+CQQBqKsmwuPyBz
	 AU8xYQa8Y5rAAA9SMffHOLW52E6kpx0LuIQqBg0qJcn+GG8oTsntDA0sR6JPsg/p31nYm
	 plGe6HwU1BOuVLscVI+otEMgMs7Ql7O07N4d96DYJI6+jRGK+xNR8wGigjP85sFu14jBG
	 Dr6Yu5kYhWwGv70z46QQCLN9f3pa39qihlwXQdOhLvzWxmJkc5FxrNXQPo5AbiNbSy25W
	 2A40mq80wzoV62N5O6FXvaFVVCwGnscdqLGmdcrdR0kieEkia+83oEcIo6YT7cx2uPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TI9/c0+I";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HLSv+4Cu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA59606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 11:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TI9/c0+I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HLSv+4Cu
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9LAYG726361
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 11:30:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m5qkY7UbcYBbL99rc7U0muB7S79Qry+yqgTxRUM3gkI=; b=TI9/c0+IJSXdYFmI
	ZGNl5o35hEm+6Re376PCsMMo6I6wcuPs3N+rQecmoYEelsPWjPW3wz95CUX/eZNg
	BXdkfNNUVQbEJE34oxprkjUlAoPq53e9dAzozj4LUdRMmlQzn4r15mIlYva3lJ4h
	HYdHENtLtWGjQCTe3xLKmJZCChLEHRgFIjwk4kaZirXqWdxK87ZjmBm+qebDkatq
	17iwQB2uu8Ry5/gyHpl9VgQq52yTwNdptKo9wbNkqbVSnerFtU98jhDC1A4FeKo2
	8krB8OcEdUgwka/uswWz37BCYR8nP9YHWIDq/z0sXB61fky0nfJjFzCTZkqTMEAd
	r6qfMQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtg0e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 11:30:24 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602169ed7bso12527131cf.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 03:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334224; x=1797939024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5qkY7UbcYBbL99rc7U0muB7S79Qry+yqgTxRUM3gkI=;
        b=HLSv+4CuxMN4J3bF1fk2rmUAaj9q8pAM7wfemCs8SjDj5DIrNE13R+9jTcpuBQIihu
         nInKDhcedHKBXhY95ZqvZ7fk26bUEfp1cvVnuyoKuatkU46xPYYC91f6/nMqumV758nd
         5vOkyupwe47DCGqEYGF7Ogpz8ssf2mJDH+rHnQzb3pnULN5RebWet9VsK5klXsvLxEH9
         Cc7Kt2DxdEqIv+qqeVYQ2zNl8iuok7RH7+EDbHJWEBOmiQVyyvGDAq6cHaXy4ajADBms
         zlxE9L/mcFBb3T+aVaexjB2tKHsQx1Cqc5ggsjHTwsiiGuqsNz7G9Adj2RCOdgB1cfeH
         qhuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334224; x=1797939024;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5qkY7UbcYBbL99rc7U0muB7S79Qry+yqgTxRUM3gkI=;
        b=KvRCNPYj9/9E7eJhByczf/S24upzoKkt01JouFxp3hrdWe4uRSgZvSfQshNHUkrz+T
         zZ14Y2lohWGQf6FZVInnmeV60CBV3JaSOChWJcgcwb0FXDVEHq6pD+7bzXTu+MmcShcb
         8QVJKOYQhVm0kVGHd1Y+cz42bRD+6U4MZi/YMKX20NCA5nDxreXGxhoHz/yDisPSP2py
         8yOdTm8LXgBdNoCkhd9xBmtaoBoUJjr1e0RZ77HucfgM12Ys3DkIBT+fAkJhVJv3k7Z8
         s6/fX3oveYbR5eCrnWjDBmvXltpUDETadU1c0aMFEJV9cBRBVgjzN9X5xyJ4JQdsQzpd
         F3WA==
X-Forwarded-Encrypted: i=1; AL+hErFrlTuKUfYq/Dc76wPqEK0wGDHMOEFzzLlphpTnKsq1UV5f8LRraUb9sr5IkB17GbmKuJE+tEPHt1n6HQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpDxznV9da7Gdz+UBWuC+hJkpHHRu6JWVE6/BlhyWN/slGIEIu
	PLUch1pS0kUvpSR9AINqBnONEMV4YalEdNUMy2Rq+NeiPrm3gj1Idw74u4wVrEbm11t09ZImZk+
	yrxzVTAVxBejKKhcP/oVYMcs5K6XX3Lm8i01LAVPzdW2eoVXeSkTySwYuUqiZhcZChupy1HF/sQ
	==
X-Gm-Gg: AZFdTZf3RHC4UBgUfJXELmjPyopJoTS0LHjscvM3af8R3lAFyMmpKfK8wTS1YXLsrGi
	W4kmo9C/P8pwr1TAcKKdhT1IAQazddeKsX9EtLwvy1F7sKgvicjYX7g6+BhlbAv4ZeIZhCpJdSU
	3wtWWzxLeAP5w9inUXd1/GZSE+Fzy+bIvymL811dDMT4PzlWpkjxdJ50PZC2JYUaRf0rknhH8yH
	/n8fWrdS+zHRjEWdFcPLvN6yC9Mkl0c5zGVYkCJV3iEpF4Grm7k1sjL8PwTUFUwPcvFPbOQZuF7
	rWXf2IWT3xc+IuEtd3GLIEKwMwNBPE9fnSVUZvwZdTpnx9wC8WW/qBdOX7N97c9HL0I1QzjNyS/
	ejfOeUmViRprH2DOkw6dlsm+/b/Ngwyz0U37zneKgNBavQqLMJBIlbLd36kbk+ZRZafezHV8Q9y
	TY7ld77RLuUNNlIA==
X-Received: by 2002:ac8:5d0d:0:b0:536:252a:dbf8 with SMTP id d75a77b69052e-5602fdb81a2mr32246361cf.14.1797334223315;
        Tue, 15 Dec 2026 03:30:23 -0800 (PST)
X-Received: by 2002:ac8:5d0d:0:b0:536:252a:dbf8 with SMTP id d75a77b69052e-5602fdb81a2mr32245701cf.14.1797334222696;
        Tue, 15 Dec 2026 03:30:22 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm562607a12.34.2026.12.15.03.30.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:30:21 -0800 (PST)
Message-ID: <6162175d-97c9-4655-b404-0467daae7fdf@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:30:19 +0200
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
Subject: Re: [PATCH v2 2/2] media: camss: video: factor pipeline stream on/off
 into a helper
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261029123107.28705-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>
 <2390bf61-4e0a-4316-b147-18beac2b87b3@oss.qualcomm.com>
 <179730876205.3750818.10757791282486815026@mail.ustc.edu.cn>
 <16b8daf4-577d-48bc-97fc-80d46a31422a@oss.qualcomm.com>
 <179732818987.2283109.9290228283533765433@mail.ustc.edu.cn>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <179732818987.2283109.9290228283533765433@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX9B1VLJV7dRWZ
 H8pkyAIFvRexWZd3FAMWr91Rszi4Y+PCVGPVC/S8hoj8GOHs5hHbjPJykqZZvBHdLkbKSa+B0Oh
 O98XN8YIFeSmPXsyfKiaTudICGCVVFZI5Pwg68ivMNZ7BYn9F4eHy6eRMmpaJLXPNaAOz5GGUDM
 sIe0slMtpMuKG8RKpC211f0O7CtEe81dMGWNnUD7a9GEjkURUmaLbUudODjoz3zKR+rQ1jdJJSA
 4b1KCxWTB2h9k0QS4I9XcSvT3sMjs5HxWqOYH1l0CZjv81r59LrD7B+iimN0n9PAUbLhcOAjkq7
 0xjKhye6rrvMD5FAnXSPJYRB7ShxfBY45tjT/7DiyyihAXNsrXew6/nGHFdNFrERrgFUYtGQxf3
 V0mYeC5Puj0h3GiHQeJDCG8cbX+KLpEjAADpwQqdCHCKtn2aVDGx6Gs0896zxJYtfuteECWL6ny
 SVMwQAjVEtV1429I6Yw==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2124d0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=s1e1fveLiGm7zTVKWJ0A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: q81dl6aaCHB8PVAyMnuC2yCaV1xi6edC
X-Proofpoint-GUID: q81dl6aaCHB8PVAyMnuC2yCaV1xi6edC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX6ALGIGMMnXMZ
 +MX6KmVdo945hrq8XOFEZBZTTN4PzXdijKOLA4DjW+JgSvY5SNg4q0bgjvIto4CZAQQLQaeobLa
 WiMzqqkWRHaOKIcaw8522VKPzoZYbgo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150045



On 12/15/2026 11:49 AM, Qianhui Xu wrote:
>> Stream stream api support address this issue. And i think is proper way to
>> move forward. I plan to remove legacy support and enable stream api in
>> all the targets.
> 
> The 06/12 CSID accounting covers both halves: with RDI0 running, RDI1
> propagates nothing upstream; a stop reaches CSIPHY only when no source
> pad still uses the sink stream.  08/12 and 04/12 undo on next-hop failure.
> 
>> Please check my patchseries, the v3 will be posted soon:
>> https://lore.kernel.org/all/20261125182326.2767771-1-gjorgji.rosikopulos@oss.qualcomm.com/
> 
> That link is [PATCH RESEND v2 00/12] from 2026-11-25; no v3 on lore as of
> today, and v2 only turns the streams path on for SM8250, SA8775P, SC7280.
> 
>> Concurrent streaming and routing on one CSID with multiple VC was tested and verified.
> 
> How did your test pass v4l2_subdev_enable_streams_api?  It is still a
> static bool, false, in v7.4-rc6 (v4l2-subdev.c:59): S_ROUTING returns
> -ENOIOCTLCMD (1073, 1097), QUERYCAP drops STREAMS (717).  Does v3 set it?

I am really not comfortable discussing with LLMS. So please check your statements.
The v4l2_subdev_enable_streams_api is used only to enable userspace to be able 
to set the stream routing. 
The driver itself can operate with new stream api without this flag set.

~Gjorgji

> 
> Your 09/12 rewrites the same two camss-video.c functions, on the same
> pre-image (0852eb6f1315), as my pending v3 2/2.  I will hold that patch;
> my v3 becomes the csid_set_power() leak alone (parent_dev_ops->get() not
> dropped when pm_runtime_resume_and_get() fails, v7.4-rc6 camss-csid.c:697).
> ---
> Prepared with AI assistance (pi coding agent); reviewed and edited by me.

