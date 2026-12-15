Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323864;
	b=aDifTEPSzTjlL4+YKdYNcbFM0/yXfg7iiqEDE197KtIBb8X06/EDraJfA+5gGnNmt2pg
	 ck7kzengm0sqVuTDIFGgkvP8I1M7ChzpmNMLKFOv5rzFo8GUiIzGHjU3zUHDAfj95EDpX
	 2bm8D+u6LGbntjU9v8cVRrQPhwUZ1aC+7c/UnafjNwbD7QvQ85zc9v1bcDdgWgWBIBB6v
	 Sf44BDozU7G5RBWr7fXUhNGs6VeobcJj61WOv7nOV5UiWs/AMDhGuca2pzi5+sWcFQ3YB
	 4PLWutlcD9apajBJwJO4FEl379LfafQQkaJXXgL6/Dyyoa6ZYVd48q+z45+v1TimxoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dDe/xH6/AO5pL4G9t/NlTKJl9WwLlNQ/XVg1JqCKS8U=;
	b=eAbN21m1avoVlgAs+OusAThey78eOvSb78UzezTs8Na1bij9hw4qmsVJnoTBb06C9dKd
	 GnQ4lOj6wDJMbV/ZsSDW9h2/sKfuuzf6g7TBBh8TomUf1kcA2T98xVxHhwkskDI3IOo3K
	 YRi/9B4Tyd3ni6J1tDzfJqjF2KAya3VdhN9/DXqXhJTFqKa7CW9DwdoOImBTq3zn7tWlQ
	 +IHw6d/TlHz+LLlCQ2mVEqhfEfhY3eXAimwp7j79vxUqz+IOE3ipifrWq4+43bO63UyQP
	 Rdkb6qjOgHhbNODj+PWp9sA2bI3gg9Gld4SF9JiN4ZO4XPqrcgMpJgZ4S+xpgIy2vVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Vx/LBTRt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="JhEgA3m/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07E4606A31F
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 08:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vx/LBTRt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhEgA3m/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3Gd9Y726341
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 08:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dDe/xH6/AO5pL4G9t/NlTKJl9WwLlNQ/XVg1JqCKS8U=; b=Vx/LBTRt406gHySl
	RzFhedacpnr7Q6QL6k5L0UhnLjGgMeyHDHbfTsJKo/MxTC3pDCKlLGLdP19P6WeL
	P2P5x/po6eri7zQP8Sg4GEInLANZkaexejzRAV9FDPCC7930oktoObOaTig3gtNb
	d3ihKMTB1FPdXPDgi+1sI4I3uwQGHGOlsOxgMsyFI4qzChThX4jUDFYRld+Xqidv
	q8evat4cQT+XwnznpwHbwQ5T/fx1X/aMtsLjPzmiQ7YmMS22td83NS+JihS8670x
	aZS1lKvayW9Lc/aCCMZFvFptDWk+d3ySIC0VEpRj3EYpqUC+1dsHO46QOnFBASYR
	HlKIuA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhsmnv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 08:37:42 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923d6121736so11263506d6.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 00:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323862; x=1797928662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dDe/xH6/AO5pL4G9t/NlTKJl9WwLlNQ/XVg1JqCKS8U=;
        b=JhEgA3m/T0yDpq8Ec8YyWPyIpSSb8Q2hl7a0P/tJoqaRN1mVUYKUWD0Jd5H/M/Pvy8
         aTzg3N387Gx5l312UO4g1rsPSIENuFqNrBKZW1BKa9Bj2efceSDYbTzLreqqYlP1+xHZ
         CxEGi17A689wfyncxrzgBYQM8z6ZaE90vKExTroIUjZML/FQ18T1pYDnzlnyGRyUGoj1
         zuURFPYKypMMoRoqo6gwEEIe+ipmT7qRrtfPz1PgQ8/h81ZN4qOR18+UyA/Fu1TT8c1o
         CexpADvq1tQwaBLdXUzpMW+jA/TyU7VC3yS/+M0bFmRTncxSVFVsWyXByUiWCzJ8u6Lk
         ws1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323862; x=1797928662;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDe/xH6/AO5pL4G9t/NlTKJl9WwLlNQ/XVg1JqCKS8U=;
        b=R9M4bjOp2LjmaZc2cHmMu/Fbxf4kuHAqEVZ1UUt3NcJ6UsnWqfd8VJsYoXJbcfiu5e
         7dObR8YGtbM+ThbqjmrE1p+8TxtsxLLLwNKGse5TCsQjbMWnNk6ZzxduMUVUKBgEVVul
         Qix4TyOx7Ng+FTvmpBzFqmuK1M1jGKI5Xu1A/IwYc0E7G6XuA2n9cbip5DdslftS/D+X
         bwWUdQMjXvZSvRdKLLaizs+Mmu0TnblKhz0HCF7fUenAnBA3/mtu286Te5ctaxC1+aF4
         5C+XHwpomMpsjWg1tTPwVXWr8p2IYddlwnYc7X6N48S1z3bnsgCLvtu5jdGF/RAyYYyk
         vWoA==
X-Forwarded-Encrypted: i=1; AL+hErHLfEzW52E8EG2d43yN0iqEJVCLA2Ipyl1nbOkf/skwQmYLW5sT5J+gmy2pyL2ZeNDRDQYMrfVTyDJCxw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/JVDdLbzARcTZCVbGR+Iau2xCpfiY5j4GX3xnpVbw8vHmdtCpf
	3MYfE6Wr2jn5RFPWOOPx2KJREF8aiUQldt0YJdx9T1her0bfVqmwAzJ3yp89eEVO5trYyPd8Acx
	PJv0g51nVOQxNW4f00T8BqWGk5/qhOhWFgofYV8IDa6ykt6OR3hhrDb/cCdmSO3JARw==
X-Gm-Gg: AZFdTZcxHHqf8ofsnYBV11jtknmcelPurEP0E5RHeH+cJqSOBtU563TaoSaImkhYArD
	OlPo2bQ7k1tASyLHYCnI8Qw83GMDhu4AiFB4e4e6Ye6sfkPgg/6Y76ipvLQjorIVVvb3uXCYZuu
	89IQxPsjhQJly+sJ9M5NGxeGnCo9JjWmEW9qbDYgPhVcdHHubsVkUMyDhZYluvmo+qBu8v6vE99
	32F5sMNam7tYkQem4qLxhu2Pmr+Hdr1Wx+xlwDVIgESVF56NbTAjqPFfL9Cuj2H2VlQzkwbMtNU
	7XXv/2xc5auEobywFLbvdh71RkPVspP1LraPRo9XKC0f/VxfsVCr3Em4Gngb/kHk9D3CIFb56M0
	X4UeDxRaROOj2Aq8Lrq8DWYHfAi3BZdVPGrsPgVoOBSTkOon+oZ1ITtRPITJQg0Mj9Pq1r0ygtK
	Ryvy0JTwoQdZeYxw==
X-Received: by 2002:ac8:5a14:0:b0:55c:3b4b:45 with SMTP id d75a77b69052e-5602fdb7f9bmr30390041cf.24.1797323861848;
        Tue, 15 Dec 2026 00:37:41 -0800 (PST)
X-Received: by 2002:ac8:5a14:0:b0:55c:3b4b:45 with SMTP id d75a77b69052e-5602fdb7f9bmr30389801cf.24.1797323861444;
        Tue, 15 Dec 2026 00:37:41 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f8794sm32047166b.19.2026.12.15.00.37.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:37:40 -0800 (PST)
Message-ID: <16b8daf4-577d-48bc-97fc-80d46a31422a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:37:39 +0200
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
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <179730876205.3750818.10757791282486815026@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX9vay6hof3l2p
 Y5UVMaEMX2v2d9jL5DzUJhAXa7VR22KE3QU/alMqHUyNqmQrXuA5tQv1jk/H5SZk9AFhujlcLX0
 IHVZ63C0AlI9vfCXECTGBSn+a/vnU0VRa0U7x6EQbNQFhSxDCTwz4S1eyr+dX+284FGzzGXt7Ph
 IOSdWO57a8F4VtGd+h0YyOIDrhX5VF04xP3TQ5shjeEwQq66eg4WUOoAFo64jWYrB9iJRuBBlhW
 PELQKumn3fJRRwnfsgYje9/wj07mZayLg/412Th7q+kOFhEcqGFqBAdM7uRaNIPS6Id8KxYkFxd
 C2oINds7iCVllgQsKpbg2dJiYsDmK64dbinr1KtNliFsInL2fIAWDftXQcWBvdwdyEpfhGOiAvb
 TYReXODwPb/STf09QuQ+BGPVI8fsCIZrOtLnirzgnAbfqbP5fBXHfGunExG4CMugywhKXvzZ2pE
 i3ShKVGQdLBkl5cU6Ug==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b20fc56 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_micQMDAO-ZVZRlpQbYA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: inF-kj3izyt9fVsfxx9jYok9WiribGol
X-Proofpoint-GUID: inF-kj3izyt9fVsfxx9jYok9WiribGol
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX/sswm5ubq0kN
 YdX36sldM2v+XmkNw+d59wDsqn1dC9dIbq65jxHSY4aUF3iueaWy1rVJHvKYd83AlGCItIMtlz7
 DnEaZnTzg3SVX9lOqEavvCpD9DsP61I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

Hi Qianhui, Vijay,

On 12/15/2026 6:26 AM, Qianhui Xu wrote:
>> Does this cover multi RDI concurrency on one CSID, where the sensor
>> and CSIPHY are shared? Say VFE0 RDI0 is already streaming and enabling
>> VFE0 RDI1 then fails. Does the error path walks all the way back up, and
>> since the CSIPHY and sensor were marked enabled by RDI0's start,
>> will v4l2_subdev_disable_streams() call .s_stream(0) on them and
>> stop RDI0 as well?

Stream stream api support address this issue. And i think is proper way to
move forward. I plan to remove legacy support and enable stream api in
all the targets. Please check my patchseries, the v3 will be posted soon:

https://lore.kernel.org/all/20261125182326.2767771-1-gjorgji.rosikopulos@oss.qualcomm.com/

Concurrent streaming and routing on one CSID with multiple VC was tested and verified.

~Gjorgji

> 
> No, and the stop you describe does happen.  VFE lines are separate subdevs
> (camss-vfe.c) and CSID has one source pad per VFE line (camss-csid.h,
> camss.c), so the RDI1 pads are skipped as not enabled.  CSIPHY and the
> sensor have a single source pad each, already marked enabled by RDI0; the
> .s_stream() fallback stops the subdev when no other pad of it stays enabled
> (v4l2-subdev.c), so both get .s_stream(0) while RDI0's VFE line and CSID
> pad stay enabled.
> 
>> Also, Nit: other camss patches use the "media: qcom: camss:" prefix.
> 
> Both go into v3: the prefix, and an unwind that only disables the pads the
> failing start enabled.  Teardown of one RDI still stops the shared PHY and
> sensor, as the old .s_stream(0) loop did; I am not changing that here.
> ---
> Prepared with AI assistance (pi coding agent); reviewed and edited by me


