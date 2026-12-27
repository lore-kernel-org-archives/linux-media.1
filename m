Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405475;
	b=AwZPCoKGmE2SkQ07LvbDay32wvI09grvEpvNmQfTm95y/5mNbRiGa+wAiqYDtFxHNuB+
	 Uwuns8SL7pD9IkK3Jx6H3VV5nSdDQOuYUG5ORR2Vmo48rC9rGbnYQ+/gKfCXNqwkIQXWp
	 Jzn6TEJHaDAZZlgtxECGVzIdVFjA/U9/9nmc2sVd9oJxAGdPvV5NkJlQHa2TpVS9zzKBt
	 NeJTraaFVmRlOjD/HQK/7yzQfWighy5CuTELld+kGL8sz2RGR1BIggYeTkkcIW4U7Z8FB
	 r4d/uHi7K+9TNFDMQW3CjB1sucOj92n8JPvySjK38ZsKgRza/iMg4OFlq9ZanUldplg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=;
	b=vESPkId0ixEds6ogzkvgATCQ0h7OeUDGldww2BwLReMM628sfe5ejI7Eab7nO/d8KZI2
	 lvHdUBdeIM5um9T/YqRZgsiRizxSe5mWMdF6nVp4D9cS7ugBNvA/ssosNeNLa4+mZx++t
	 zPzIVN232u1iHZL/wQRMu0LCM1frBltnSGgZMBJYpqydk8eRm1W+rG8zSsMB+FNGPQeYL
	 c7YWP0J5T+Pwx1TDKCehLSDD9ceWZw87tJs5Apr9fwblp5zPhlS9S3vS/YXcOE7oQVVO2
	 cTjaFs3huYY1WW+KLyDaOLA0lYmq2KyXMgK5GtiFd3QRz2gdechzhFjistgJO81wEbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m6q9Bl1Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XDdzYhIX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC65606A337
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC65606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m6q9Bl1Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XDdzYhIX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK1FYL1978172
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:04:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ztLyjtT6SpHzxTA1/+v3R3Md
	07Foay4psMCfWWUQ4r4=; b=m6q9Bl1QX97DV1BlOFy/6fqS9LflJpoaLbIzTYJk
	zWy9H5QhjxYDaXMebKjyRgC45nurk8Vvco8m3APpyLUuIa6QcvSHyod1u3CoT7F1
	micw3XtByf8r5pG1ajNloynMfPUStkibros2COslxXQI9h+CJ8rwif+qsm4c1Fax
	2MEdlmVQIaxmDKgXY5C+glKlgRP+cIqM4Vp8e45jpDsjXfxs1s7vCI6kqlnLNnCR
	sOtiq9jDPItRM7IAWuE9YIBKe/lXk7PHIhOhhyDr2xspdOy9iFJce895nE/AagO8
	qCFm5x5cAkNRnNo4Un3MLcOK6Y9otArZPYKRxcrU+DBxCQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fb8xm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:04:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9525571f5ccso288723785a.3
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 13:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798405473; x=1799010273; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=;
        b=XDdzYhIXtGg3m5wUVpYwo+PmgxWirUrHPhY7IQ+ktV9SPnGhesDuf5PVe7Vjsr6hOB
         2FKNy1Hz1Y9vQBoLrQvFMuJQ5fo0E3aVPlQEMj0SSCSpXIY0i3aLGnEE+tQaxQ6iGntx
         pQbxvCl+UbmNLwtoxfdfQ1X/HF3rsYVYpIWatYEdyUhjwB5ZCKm574XLVf2CqtXu5Zhm
         wpQ219/JXq3tc2wXQJ4nySmX4cug/nN0lwcLrALGqyTqFhwHeI1EYuSX2fENFExE337P
         UxaW6ZAZF8Jm4OoZUljSFQzqdBE2+ISGBIcupV6mCdaN3n1nZjWTc3waWyuEbZ1iJr/c
         DJ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405473; x=1799010273;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=;
        b=sP7JZxFt/LAWKb16cbt1qbl31DWwLTVcJ8MnYAYp8a9RfUnYoYOABivVTFQSQVqYMt
         RYj4Cu76M1x8AZ6LLwI3a1/bBZxepzqb7FzHf4mgfHYSsTJCYirPmQN306JpybAxKSk9
         a2mfvpeqQnvQbMmlInVpQ9OLxREmmj/Txt6PAL3TxWFizBRCMFD5+DPfKhk7oJd5rX5A
         rxhAm0m+B3fhq8qehZbTTmXbdBY8usNJTWbmccvtCVgYWm2DXWiBIHFSI/3/uwcLEoIO
         UpYCObkXM1PWM/TQNj7s15kLNPM3ZlNyMnYCp6HTGI7mQuMkXyWNqrwoT3ROKUaqHBz9
         AkfA==
X-Forwarded-Encrypted: i=1; AL+hErHY42peTHeaR1thafD51MgOVChZZoM17tKPW99IJm6FYnRPMJHvW3p+04YsVNt7H/dejdUH7H0nFijxAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGqAqxelNY9FivZZ7xINsQsK3SI+yq1bwoSLJttXiBkOfl79Fm
	qChe7T/w8nMzBZv+Vktig4aj92Z/mohtlTgTwn8gkv0sBhMHH7RN0TSN3Os7yh8VOsUcYknJ5Cf
	i4EIsYo3tHqGP7GEOJ1if0y/m0En7gOMpgSBYK961KoOeK54Fd8wHHuXqPxAETTuYsg==
X-Gm-Gg: AZFdTZfxgThIDwLfWMSZg72D3cl8KxxRMvq7dpxoQqLkF8utaFQBpcOG7J9L9cmCPt2
	Rix8AFkfe7/WrArFblZ6Btppsxy7P++gYHu7eB1Z42aUvXBzrk6loXxGb4/jzae8Yg0x0r05iC5
	/9GQ9AsvpesZVHT2CluV2WRjwj1m366cPK7u6SrYMqPz2eZBu6opYAhXK+zT3eq+82xwEAUaITW
	T/hBKUQCUougxFSPDeFfZy954eDt90UD3a/dC2q4kfBMf5BxZkR1SLxtwnTyyf1UZ3YXsFo55al
	y1p5nNJQEWZz1LIqsp94QQlxca/IAzP/UHQkkNkeUFR8QU6jyamQAlsTU3JF8rJg4iXK+EzoDkP
	jRzo48YfwIrtANNrbJLMNXsAikxSRZzZlZ1PKahhVIP1Nyx+nMOOUFZblD2Ey+2fbzRJyWMZNQ3
	VHBfrneoWlK6CNA547TaqVRXfBsGRP8i+k5Sz/D04+OE17VXnQ7uxL9hzNMbbhnW8DFnMHz/vO
X-Received: by 2002:a05:620a:44c7:b0:951:ff81:1d8e with SMTP id af79cd13be357-95627a356ddmr2936059385a.2.1798405473341;
        Sun, 27 Dec 2026 13:04:33 -0800 (PST)
X-Received: by 2002:a05:620a:44c7:b0:951:ff81:1d8e with SMTP id af79cd13be357-95627a356ddmr2936056185a.2.1798405472924;
        Sun, 27 Dec 2026 13:04:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf6ea53ce8sm54280991fa.5.2026.12.27.13.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:04:30 -0800 (PST)
Date: Sun, 27 Dec 2026 23:04:28 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>, Daniel Stone <daniels@collabora.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 0/8] media: add CI for V4L2 M2M decoders
Message-ID: <uwf3ct2fciitunzlejxwnbenocmtqnhpyvztux7sdziwukq2ie@4ingbfp4xzt5>
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
 <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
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
In-Reply-To: <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
X-Proofpoint-GUID: pTIXkmX482pn_Fqtfx8jeaf1jKJhNRoB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfXz73elLSdAWef
 TgZ8l5XE52R/KR9KC4F0wUZvxI1yoAykImv55lF4manfuiEm8OHPCKgPbZEAtyMioLtSJ2wQlRt
 Ontx1ZcFtlsIFzqn7TE+dq9DA0sVvxygPhap/cwse6V6PFsyZLPrvQ2KUJO2f02lQyb1gcwU6iB
 NiW/1BAwSI+msdloEnYPLO4oZraBoONG7RYq5X3F0h3Lz/M3YWOiAMgXRfjww7WK/yg1Hva0EJp
 9CKqEHsRNz/irHfPXY7/z/DZU3H23fDCH+LiGSEbTBfMs9EI97ny68DJPnrvD9B8jjXqHxpt8ne
 3PLbzy7fJ+Qv8q5NmOejAgy4E/AqbVDW12BHc3sD9REHFrukkIWbtED9Dj1MGQ81lK/BhZztihK
 0gxt72zpvAkqOeLaVBGwQjm50xKr2g/b26Jv6nmYSmF3kFhfUrk7x2b6VKrbMTYViuHS7iJqrbh
 AIghG/+MZRYPhzr3/ww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfXxHrLfx0J/adH
 F+IH+9WhMASm5g4kP42HNY4CvHuNHnS/kTUClntnYa+EWP5rWHBASnQ5AUJoeAe71kSc0XSGZwc
 qhpl2p67Vk30fM2MNfDZqRfYR1bC5Rw=
X-Proofpoint-ORIG-GUID: pTIXkmX482pn_Fqtfx8jeaf1jKJhNRoB
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b317d62 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8
 a=QQeLAh7waIJTev7zmgYA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270083

On Fri, Dec 18, 2026 at 03:08:52PM +0100, Konrad Dybcio wrote:
> On 12/18/26 3:04 PM, Dmitry Baryshkov wrote:
> > V4L2 M2M decoder drivers have no automated testing on real hardware, so
> > their regressions are found by hand, if at all. DRM has been running IGT
> > on boards in the freedesktop.org farms for a while through
> > drivers/gpu/drm/ci. This series does the same for the media decoders: it
> > adds drivers/media/ci, which builds the kernel, boots it on boards in the
> > Collabora, Qualcomm and CI-tron farms and runs the fluster conformance
> > suites through GStreamer and FFmpeg, with deqp-runner comparing the
> > results against expectations kept in the tree.
> > 
> > Each stateful decoder has two jobs, one for GStreamer and one for FFmpeg.
> > Both fail the pipeline on an unexpected result, a firmware crash or an
> > IOMMU fault, except for FFmpeg on db410c, db820c and sc7180: there the
> > firmware crashes at random or too many results still change from run to
> > run. Stateless decoders only run through GStreamer.
> 
> This is amazing, thanks for pursuing it!

Let's see if it gets any feedback from media maintainers.

-- 
With best wishes
Dmitry
