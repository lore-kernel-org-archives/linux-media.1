Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447693;
	b=0/tOKN2+omxEvjzFjNAbB8wZ8yhVT2LA6hxHE/cGMVu2pwgr7kUEj3edPSkXPyL+Wmw9
	 m39SY4GSa4QN6TyhxmpyjYBcr3VXxiULU+gLt9o1vC/nreTkdidPaEztd/vxpCM3L/Eom
	 8efUCFx54WSEsaLzPHFz6fL81lH0+ij9hY4MosXrxunzvl7PxzSrXOctJ6X98oBzdZhJE
	 mjmwkjib8QXxI6VZ983YxqeBiyPdKgnW2BX2QHVF2WCycFhFBdAaRmMjqc3/wWh7iKfJY
	 Uf7Xgxicw2DOLsVCrGuDkI5YFL25GSzvsGKeY+aZ01DjwG8E/DzztiGOnkuF15QtjYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V88+YdIITAkIK1NNgkhTnUd/zydpnRIIG8CxUN6POhw=;
	b=ux4Rw3mOmeAOmMc/reCLgweCVtUkt4N8RyxY/eEMUXbgNYJaw/q7BbVLTPlEdunYaXUm
	 9BCWyOYzZRo9g4kEIFB0LOoKllmxNlEteWoNWtI6liht+7gOtv4q4KmPO2/WQq1m/JaY7
	 ok8zj/0O9yCPmQENZch4LOk9ylY934fJzV6TZJ/j+JPoN/tdIXSMfZPr0mpfJygpnanIl
	 KL7bJuC7Q/Lhylns3Nn4r2ovcxq0oeys/k5Mm5I/toSqXiQz05vF8xPIqBMg7B/js/pSu
	 AxaG84vAEJKTlNZoQSPa12TsQ8TxYuEWnFQh+/UGiP9FjajTkay9s9pfMSmMU5cRz+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rx0CX321;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XjtC87ig;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79B5606A31D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rx0CX321;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XjtC87ig
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpNFr3501557
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:01:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V88+YdIITAkIK1NNgkhTnUd/zydpnRIIG8CxUN6POhw=; b=Rx0CX3210Vm7pQ0Z
	UC+E0L7SunSWMRyx/P6HM2allnIQQunDqstaI08M8kxki5+UhrOcnAJVoEGAefwl
	28SxRGSwx9jJfhPhyDrH6ViyPHOe6QZggNi79nYi5hcnbWGZ29st1+k+7kETsmDX
	ia2IaVv07ZXoYdKces0FYTnWurDfbZhBr/Uo/Flz5OcpOhKk72AmceLhAg6Vo+IO
	1g3uufTpqVCh4BL0hBhvHx9Q/vgH0Hl6fKfXCGJIpg+tgMRiHR1cGARvPAq95G/E
	Oc+p9VBdeE2b2577aoBpDzXzQdXmSWM9HBiOQcWZnyVTokulPKsxcNdzcCmMmY/4
	0HyRmA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46jhh6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:01:31 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a20873e1cso159243eec.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797447690; x=1798052490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V88+YdIITAkIK1NNgkhTnUd/zydpnRIIG8CxUN6POhw=;
        b=XjtC87igx6ubO2bKMBmLYBPVBHCV764zWrlgjoYR5oXMfbYf15tAOfYM0GC2b/1TRV
         RE8UUT4wtyN5qd3AyxXBIDFD0QyAtBT7sRdTwFYTEA+P1kECJMXgQLcVW2/kdC53qD7m
         6922xxRJ8BA9Hxt6Te8zWYhD2GUHmXCOaqmFjH+XjvggZ5x+Q2Xcv4m4ujXW1Iq3MWfI
         CstwpWVmzmgxezA5MQtIaUYPZ41qc5/Jk6ESMY2MI+DQUTFBI2ePo5SXVRHw40zmNYqz
         g1ewnZrxZSUIK+vl777SvZhTFZKECnf10j2ZkpMS3HLKHsNDWLo+IdZQHX+t9dp2I7lU
         kf3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447690; x=1798052490;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V88+YdIITAkIK1NNgkhTnUd/zydpnRIIG8CxUN6POhw=;
        b=Su4PAPnoy6KABOrmoQPhjUeTAb9U0ObnqUWXK4L2tZzKbdhIF8X5NyYBMQ1kvSCGRh
         19Tp7S1enbmYLV4vRGxUBiiysp4dE28RCX8o3aUzaBUf3GW2lJveDvfJcXZhnwFyPPnB
         G+Rj1I1hjJ2cKmgUM4po+I7s/LqXcRTri4iYWlP0L7a14hKUnlkCoIRUVZrCSj7bq9xn
         mnQtRvBdWAkXjWfLBqMSPehK6goEB6SIqQDhGMyNtgbc5H+YAba5mJqwxXKEUxshN+Om
         uVcKlFB29pTli6Os2FxVWW9xejGG3Dl/YDskGt+VaZ3Qx5zVMFt49H8XDi+YYb4lPLWU
         ypsg==
X-Forwarded-Encrypted: i=1; AL+hErFUU2hPdZpFv7So4mKCRrmJqKSrPozyhc+MJxsQiHlE/oTzudqANZM4NyvCfFXz3FZsIxS02a6CpCG0Fg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzLpnQqkVkw/P/DD0T9R2JIKlG2cW/9RZcpgC5lq6N/KMLgh4S
	PmFL6qeVUj24mlsRfQnq6aTkrSgCsEiQdFspTHo0oX3mBGz+mCC1ESps43+RVj8ihOqwvfRjMV+
	bO55e/J24OUrJnPGngg3nenki9cP5GzuUxVwt5preQs1vw023u7ageI+uiH43lBcFqA==
X-Gm-Gg: AZFdTZfsjyho4jYKtstdUteP9p5ti7XvP8qmWsWZoO1b1SFgFMg7tdOBKbmoKGwRMJy
	aZs3RnZcEpZUnuY9eRrLDEgtuXbjFTIog2Sg/caUrdfZh/wtk7gXpp4LLEAg/AZqBaySvMKIg+I
	PWfzOizT6ACLPYk5RPPejCpv4zIW7Zjwe567zRA53OX49H0S6WKRRkZNwvpOvsdYGtoR2io0KfT
	SQc5/kPWFl+Nt1YoAwvvbutRBA8RB+cfQkQS0pTrqBNBDuqerexcpDPW56jnPEeyWatcwg9hcC7
	SC//E50+ZHX8JY7nTz7Y9tz2M6Smx+NkKN5vHghElBje37S+7iXcVzj136euBnvdmeUsiAxDFIF
	z77KIGIX9FlLK9EqJDLgmPEe5gnEYuoSbija0F/lv910iTFQ7AQTVHkHOmZ+g520R1U+wtH8tL3
	hf6rV7iLHzHCIe4brPDFBhh+j/X+uJ5M1C+HFkZTVkQI23Nw8j
X-Received: by 2002:a05:7300:24d4:b0:381:6297:8f99 with SMTP id 5a478bee46e88-38a545bb83emr4808100eec.2.1797447690104;
        Wed, 16 Dec 2026 11:01:30 -0800 (PST)
X-Received: by 2002:a05:7300:24d4:b0:381:6297:8f99 with SMTP id 5a478bee46e88-38a545bb83emr4808037eec.2.1797447689027;
        Wed, 16 Dec 2026 11:01:29 -0800 (PST)
Received: from [10.110.124.167] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm14051896eec.6.2026.12.16.11.01.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 11:01:28 -0800 (PST)
Message-ID: <7c6fc267-093d-4dfd-87f0-4fdd722b2e92@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:01:27 -0800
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
Subject: Re: [PATCH v3 0/3] media: iris: Add support for mahua platform
To: Marco Ribeiro <marrbr@gmail.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
 <20261204000237.20645-1-marrbr@gmail.com>
 <275ec71e-7449-4e56-b1c1-a6b8e86ebccc@oss.qualcomm.com>
 <CABv75mLP1n9jQEQS0XUNXLcmEXyvrV48oP1egdP5aV+SYDEupQ@mail.gmail.com>
 <2225b49c-6c4b-468e-9872-8b0becb846a0@oss.qualcomm.com>
 <CABv75mK8_vDwhkB_+_X9Ek5XRX6aNdUCiZmUwYFGYP-aAkM2aA@mail.gmail.com>
 <ea328673-60dc-4eda-9ea7-78a151b6cfc4@oss.qualcomm.com>
 <CABv75mL1azRDSCJtYOKx+1n5KSbefN370r6_YOJNj-xVtT126g@mail.gmail.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <CABv75mL1azRDSCJtYOKx+1n5KSbefN370r6_YOJNj-xVtT126g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22e00b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=yMhMjlubAAAA:8 a=EUspDBNiAAAA:8 a=NEAV23lmAAAA:8 a=xFqJyBD13KkiN6My2WoA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: NDh00Nr1CVpC7900UbNIRCHQFhuPkwme
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NSBTYWx0ZWRfXxJRRRnCU/c+P
 Wl38bB8ztbfJMtgSddcudiBBtV6JjiB5+o0tnZTjLbABLO5cWn3gHrG6DsrZ0YkBFQh36ZDbV3N
 qDsBslEZGYPYgk+uXJjDvFVsfDw2T3I=
X-Proofpoint-ORIG-GUID: NDh00Nr1CVpC7900UbNIRCHQFhuPkwme
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NSBTYWx0ZWRfX96cxz7Rknwpd
 LFZuF7Z/LwadWt2hq/ni88eL5XEmLqSOO+z0jGmikFoWYIiK86JS7qdEPByE/TSBXgy/7JGswS+
 bLKwQEuSAWMkPS2P1ilPaNmgKRgXqPUI2VPH23YwWkpohJ9Q/jnFtq741lleT8cfCatg008+kDf
 WAbn02c2tNhZVuC8/ktl2xMMBXjKseoxd11hD2E1CipDX3RLFuCv/tCRKO1ph+/nLSz+wOxnoTQ
 AO/HYt4oGxfQDxe3lt315nC8O1QzhSfyRvpLOcm8Pz65DT/Z2aF5/3oQcCQDA2hfaqke3T3b6Go
 06TXU5scN1N44L//KEPR0ywoU05aW/1tMPhCienKC3IqqnkpVUNnsNPQ15Q2zpH8erAsV4lfxdd
 yDTij3Y/lf4fKEN0fR6MxSj5v1+sYCpASZjkYuyafWJFvIdd9AUiIy1+Eiz0Pcyk1hyybE81p62
 ofvRmeOrRTBq6qi3nwA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160075


On 12/15/2026 3:17 AM, Marco Ribeiro wrote:
> On 12/14/2026 1:37 PM, Deepa Guthyappa Madivalara wrote:
> > It would really help if you could give exact product link. The shared
> > link just dowloads a pdf.
>
> Sorry, I pasted the wrong download ID. The right page is
>
> https://www.microsoft.com/en-us/download/details.aspx?id=108705
>
> and the file itself (693526528 bytes) is
>
> https://download.microsoft.com/download/912431b4-2920-4990-8b62-50b573263fda/SurfaceLaptop8withSnapdragon_Win11_28000_26.091.10521.0.msi
>   sha256 e888288deb0e5f25322a118d2b36522df06b25bd56be952cd6fb7b6ffb4f20a0
>
> It unpacks on Linux with msitools, no Windows needed:
>
>   msiextract -C out 
> SurfaceLaptop8withSnapdragon_Win11_28000_26.091.10521.0.msi
>   out/SurfaceUpdate/qcdx8480/qcvss8480.mbn
>   sha256 322617c9a755d0d9a37edc303e9aff66c9e03c3ba80ee58af552ea5010016f20
>
> You may not need it any more, though: the laptop is decoding now.
>
Great!
> Since my last mail I found a second production-signed image, in
> Qualcomm's own Windows graphics driver package:
>
> https://softwarecenter.qualcomm.com/api/download/software/tools/Windows_Graphics_Driver/Windows/ARM64/2026.10.1/Qualcomm_Adreno_Driver-v2026.10.1.zip
>
>   qcvss8480.mbn
> QC_IMAGE_VERSION_STRING=vfw-3.6:rel0048-dabca6f447e90379a5ba59dcecdedbb81ec9567d
>   IMAGE_VARIANT_STRING=PROD
>   sha256 f6f275d4dcb47a9da73270234bbeb8d289c7d95c3106bc33619d62cc72186b34
>
> This laptop accepts it, and with it your series works here. Nothing
> else changed: same kernel (your v3 2/3 as posted on top of Glymur v12,
> no local driver changes), same device tree node, same EFUSE_MONITOR
> value (0x88000800). H.264, HEVC and VP9 decode through the GStreamer
> V4L2 decoders is byte-identical to software decode at 720p, 1080p and
> 2160p, also after a suspend/resume cycle.
>
> So the failure of every session at stream-on that I reported is
> specific to the aeb98f00 build, which is the one the laptop vendors
> ship. It is not a problem in the series.
>
> The distribution I use (Omarchy) made this the default for the Surface
> Laptop 8 13.8" on 12 December: the series, the node enabled in the
> board's device tree, and rel0048 as the firmware.
>
> https://github.com/omacom/omarchy-pkgs/pull/5493
>
> It still decodes correctly here today.
>
Thanks for trying another firmware.
> One smaller thing remains with rel0048: ffmpeg's v4l2m2m wrapper is
> intermittent here (occasional 0x4000003 on H.264, and "driver decode
> error" on VP9 even when the frames match). I haven't found the cause.
> I can send logs if that is useful.
>
Sure, that would be helpful, while I try rel0048 on mine.
> A question: could rel0048, or a later production-signed build, go to
> linux-firmware for Mahua? Retail laptops refuse the test-signed
> vpu36_p4_s7.mbn, so today the only image that works on them has to be
> taken out of a Windows driver package.
>
I am not sure of the process. I will get back on this. My assumption so 
far was that
the upstream firmware should work, as it works on mine.
> Thanks,
> Marco
>
> (Investigated with help from Claude; the measurements are from my
> machine.)
>
> Em seg., 14 de dez. de 2026 às 18:37, Deepa Guthyappa Madivalara 
> <deepa.madivalara@oss.qualcomm.com> escreveu:
>
>
>     On 12/10/2026 8:42 AM, Marco Ribeiro wrote:
>     > On 12/9/2026 5:50 PM, Deepa Guthyappa Madivalara wrote:
>     > >> 1. What does WRAPPER_EFUSE_MONITOR (0xb0008) read on your
>     board? On
>     > >>    this laptop it reads 0x88000800, and the aeb98f00 firmware
>     logged
>     > >>    "Configured core ... is not supported, Monitor=88000800" in my
>     > >>    first mail.
>     > >
>     > > Its reading 0x08000000 on mine.
>     >
>     > Thanks. So bits 31 and 11 are set only on this laptop; bit 27 is
>     set on
>     > both. That means the guess in my first mail, (monitor >> 27) &
>     3, gives
>     > 1 on both parts and can't be the whole story. The firmware's
>     core check
>     > may look at bit 31 or bit 11 instead.
>     >
>     > > Where can I find this fw image (video-firmware.3.6-aeb98f00) ?
>     >
>     > It is qcvss8480.mbn in Microsoft's Surface Laptop 8 driver and
>     firmware
>     > package:
>     >
>     > https://www.microsoft.com/en-us/download/details.aspx?id=103325
>     >
>     > Inside the MSI it is SurfaceUpdate\qcdx8480\qcvss8480.mbn:
>     >
>     It would really help if you could give exact product link. The shared
>     link just dowloads a pdf.
>     I tried a couple that don't have the one you are pointing to.
>     >
>     QC_IMAGE_VERSION_STRING=video-firmware.3.6-aeb98f00ce9fd019d4902f480bfe2f73a56f7c4d
>     >   sha256
>     322617c9a755d0d9a37edc303e9aff66c9e03c3ba80ee58af552ea5010016f20
>     >
>     > The ASUS Zenbook A14/A16, HP OmniBook Ultra 14 and Surface Pro 12
>     > driver packs carry the same build. Since the hash is a Qualcomm
>     build
>     > ID, it may also be easier to find internally.
>     >
>     > If it decodes on your board, that would point at the fuse value. I'm
>     > happy to run anything on this machine: a different firmware build,
>     > driver changes, or register reads.
>     >
>     > Thanks,
>     > Marco
>     >
>     > (Investigated with help from Claude; the measurements are from my
>     > machine.)
>     >
>     > Em qua., 9 de dez. de 2026 às 22:50, Deepa Guthyappa Madivalara
>     > <deepa.madivalara@oss.qualcomm.com> escreveu:
>     >
>     >
>     >     On 12/9/2026 8:45 AM, Marco Ribeiro wrote:
>     >     > On 12/7/2026 4:10 PM, Deepa Guthyappa Madivalara wrote:
>     >     > > Which version of Glymur patch was used here?
>     >     > > Any reason to choose an older version?
>     >     >
>     >     > v12 of the Glymur series (20261125-glymur-v12), with v7 of the
>     >     context
>     >     > bank series and v3 of the unbind fixes, as backported into the
>     >     > distribution kernel I run (Omarchy, linux-omarchy 7.3.6).
>     So the
>     >     base
>     >     > is newer than v9.
>     >     >
>     >     > Today I repeated the test with no local driver changes:
>     that kernel
>     >     > now carries your v3 patch 2/3 as posted (the v4 2/3 code
>     is the
>     >     same).
>     >     > Only the device tree changed, to enable the
>     qcom,mahua-iris node
>     >     (your
>     >     > 3/3 node, plus a video-firmware child with SID 0x19e2 for
>     EL2). With
>     >     > Microsoft's production firmware the result is unchanged:
>     >     >
>     >     >   qcom-iris aa00000.video-codec: firmware version:
>     >     >
>     14:video-firmware.3.6-aeb98f00ce9fd019d4902f480bfe2f73a56f7c4d PROD
>     >     >   qcom-iris aa00000.video-codec: session error received
>     0x4000003:
>     >     > fatal error
>     >     >
>     >     > for H.264, HEVC and VP9 alike.
>     >     >
>     >     > > I have used the vpu36_p4_s7.mbn available upstream.
>     >     >
>     >     > I think that is the difference. vpu36_p4_s7.mbn
>     (vfw-3.6:rel0049) is
>     >     > a different build from the production image the laptop
>     vendors ship
>     >     > (video-firmware.3.6-aeb98f00), and a retail laptop only
>     accepts the
>     >     > production-signed one, so I can't load vpu36_p4_s7.mbn
>     here (-22
>     >     from
>     >     > PAS init).
>     >     >
>     >     > Two questions that would settle it:
>     >     > 1. What does WRAPPER_EFUSE_MONITOR (0xb0008) read on your
>     board? On
>     >     >    this laptop it reads 0x88000800, and the aeb98f00
>     firmware logged
>     >     >    "Configured core ... is not supported,
>     Monitor=88000800" in my
>     >     >    first mail.
>     >
>     >     Its reading 0x08000000 on mine.
>     >
>     >     > 2. Could you try the aeb98f00 image on a Mahua part? If it
>     >     rejects the
>     >     >    core there too, Mahua laptops will need an updated
>     signed image
>     >     >    from the OEMs, and it would help to know whether one is
>     planned.
>     >     >
>     >     Where can I find this fw image (video-firmware.3.6-aeb98f00) ?
>     >
>     >     > I can test anything on this machine.
>     >     >
>     >     > Thanks,
>     >     > Marco
>     >     >
>     >     > (Investigated with help from Claude; the
>     >     > measurements and log lines are from my machine.)
>     >     >
>     >     > Em seg., 7 de dez. de 2026 às 21:10, Deepa Guthyappa
>     Madivalara
>     >     > <deepa.madivalara@oss.qualcomm.com> escreveu:
>     >     >
>     >     >
>     >     >     On 12/3/2026 4:02 PM, Marco Ribeiro wrote:
>     >     >     > Hi Deepa,
>     >     >     >
>     >     >     > I tried this series on a retail Mahua laptop, a
>     Microsoft
>     >     >     Surface Laptop
>     >     >     > 8 13.8" (Linux at EL2). The single-core power-up works,
>     >     but decoding
>     >     >     > fails with the production firmware the OEMs ship, so I
>     >     wanted to
>     >     >     report
>     >     >     > it before the series lands.
>     >     >     >
>     >     >     > Setup: patches 2/3 and 3/3 backported onto 7.3.6
>     with the
>     >     Glymur
>     >     >     Iris
>     >     >     > series. The node is qcom,mahua-iris with your clocks,
>     >     resets, power
>     >     >     > domains and OPPs, plus a video-firmware child (SID
>     0x19e2)
>     >     for EL2.
>     >     >
>     >     >     Which version of Glymur patch was used here?
>     >     >     Any reason to choose an older version?
>     >     >
>     >     >     > Firmware: Microsoft's signed qcvss8480.mbn from the
>     >     Surface Laptop 8
>     >     >     > driver pack:
>     >     >     >
>     >     >
>     >
>       QC_IMAGE_VERSION_STRING=video-firmware.3.6-aeb98f00ce9fd019d4902f480bfe2f73a56f7c4d
>     >     >     > The ASUS Zenbook A14/A16, HP OmniBook Ultra 14 and
>     Surface Pro
>     >     >     12 packs
>     >     >     > carry the same build. It is the only production-signed
>     >     build I could
>     >     >     > find.
>     >     >     >
>     >     >     > Result: the firmware boots and lists formats, but
>     every decode
>     >     >     session
>     >     >     > (H.264, HEVC, VP9) fails at stream-on:
>     >     >     >
>     >     >     >    qcom-iris aa00000.video-codec: session error received
>     >     >     0x4000003: fatal error
>     >     >     >
>     >     >     > In an earlier run with the same firmware, a host
>     forced to
>     >     one core
>     >     >     > (vcodec0 only, HFI_PROP_CORE_ID = 1, as this series
>     does), and
>     >     >     > HFI_PROP_DEBUG_LOG_LEVEL set, the firmware logged:
>     >     >     >
>     >     >     >    vDec_SetProperty_c2(2421): Configured core 1 is not
>     >     >     supported, Monitor=88000800.
>     >     >     >    vDec_Start(2951): Configured core 0 is not supported,
>     >     >     Monitor=88000800.
>     >     >     >
>     >     >     > WRAPPER_EFUSE_MONITOR (0xb0008) reads 0x88000800 on this
>     >     part, and
>     >     >     > WRAPPER_CORE_POWER_STATUS (0xb0080) reads 0x2 with
>     only mvs0
>     >     >     powered.
>     >     >     > With HFI_PROP_CORE_ID = 2 the firmware accepts one
>     ETB/FTB
>     >     and then
>     >     >     > stops responding. Microsoft's Windows driver ships a
>     >     separate Mahua
>     >     >     > description (qcdxkmbase8480_ma.bin) with HwCoreId =
>     1 only. My
>     >     >     > unverified reading is that the Codec2 path compares
>     >     (monitor >>
>     >     >     27) & 3
>     >     >     > against the core mask with the two bits swapped. The
>     DirectX
>     >     >     path Windows
>     >     >     > uses doesn't run that check, which would explain why
>     >     Windows decodes
>     >     >     > fine.
>     >     >     >
>     >     >     > The vpu36_p4_s7.mbn in linux-firmware
>     (vfw-3.6:rel0049) is
>     >     >     test-signed,
>     >     >     > so this laptop refuses it (-22 from PAS init) and I
>     can't
>     >     >     compare it.
>     >     >     >
>     >     >     > Questions:
>     >     >     > 1. Which firmware build and EFUSE_MONITOR value did you
>     >     test with?
>     >     >
>     >     >     I have used the vpu36_p4_s7.mbn available upstream. As
>     >     EFUSE_MONITOR,
>     >     >     is read only, I have not modified anything from driver
>     side
>     >     for this.
>     >     >
>     >     >     > 2. Is the core check fixed in a newer production
>     build, and is
>     >     >     one going
>     >     >     >     to OEMs?
>     >     >
>     >     >     Patch 2 of the series already includes the fix for
>     choosing the
>     >     >     right core.
>     >     >     The session error is resolved with it.
>     >     >     I have verified the build on Mahua platform with a
>     yocto build.
>     >     >     I had Glymur V9 as my base for first post and above for
>     >     latest ones.
>     >     >
>     >     >     > I can test a firmware build or driver changes on
>     this machine.
>     >     >
>     >     >     Can you move to v9 or later for glymur patchset?
>     >     >
>     >     >     > Thanks,
>     >     >     > Marco
>     >     >     > (Investigated with help from Claude, an AI coding
>     >     assistant; the
>     >     >     > measurements and log lines are from my machine.)
>     >     >
>     >
>
