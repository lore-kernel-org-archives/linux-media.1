Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347179;
	b=SZdj/Eq+s5ETKo4TauKycMtw3mcG4qN6ZBTvGeTmznFa1YYLu0YdMVNTiuOmchU08nD1
	 6LuqxkjjFRL6PJ1UwapWnUKU/ZtxVRcbPU1guaDO6mXSae/Zaz3/VYBnTK1pLPQG0SRPH
	 7ye0e9uVSQqeUZtaXSAWf6HrXVUWvuxutbA5l5rKvoOpNWC+ov3e2xxjOuCU55f6iiKbm
	 RcEXjNpGWGyb6rpIz74RkEwIQGWByakMfJNJFp6xAr5oeBsuKet5j46D+XWIu9DVJwy8P
	 8vRZ4zIQ+vHkFcO46zMbfUqJqKES+ZvOsn/eGmCbJOFYaYC48XlyZnRCRzVTNoJ77xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WNf9YCrGyOJQyJDohHtc2cFkidBqTlqD3oMLnd8pdqs=;
	b=BFwKyN2+RW+hpEnOrf+EFR9my6C+Pf0v6sOqCPbi47vslgoqZIy2qOdqtAvx15sXJhZf
	 g5hl2xYonZRu4pWR3Gy3TgawXd4PpHGnhy1JUQHciY3C6v7JSGK9jOR/XppTO57qWtftJ
	 h9aQpj2ryB8VRlKWkVFJmFc/lshEm64dPPVGJqK5fzljO/qLNq8JZUcmJW3HJ5SehWAWq
	 /Ao6NXeZ0rr7i0nksr5pzALNtbpjdGpgvcRF1Xi8JvcHvOsJfLXMiNDad5zIXAMM19ZeX
	 yaOKMkhZmyjP1Mv1yoKBICSrihAijSJh4UMjqHYt8OJP2rN3qNrHir8M6pbAUeGBN9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="oGE/ZVk+";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q3w6ulki;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EDB606A31F
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18EDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oGE/ZVk+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q3w6ulki
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1DYU2602859
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:06:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WNf9YCrGyOJQyJDohHtc2cFkidBqTlqD3oMLnd8pdqs=; b=oGE/ZVk+l3I1+vxF
	rkcGPKN/w5x4QMIaBNereUr5NxXpJoIJSKwzvRiuLGJO0zQq9ScfXnox/s6QC0Ym
	bgBA/kP0RKICldV7ZV4zj0wpSpLrTEqWx+T/E/91EORBEYMg050XGTnYfzaNuxPZ
	BmTKBDyOQC9hqwZv411KubBvMJgmWShSK9YD/XbCKYYtxPJn4a8U+ZuGW2GUytyi
	2UAglQyGCVoXlhOHaYexSlfzHgIFUeUNw5YcSXUwBuU6CMJo/ON1gT3cap1uo+wj
	4VD7SOR0IpqJ1eSbHpXgL489VJpeO9mZj5M+xxMBAXGqFwXdP/j4eX+YqGkEI5Pu
	myozrg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma269k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:06:17 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f016f59024so239687e0c.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 07:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347177; x=1797951977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WNf9YCrGyOJQyJDohHtc2cFkidBqTlqD3oMLnd8pdqs=;
        b=Q3w6ulki0UobbW680s2GwtjuRJUdqGkN+OGJl15GyFEbGgXq1W68eZh3PVNPeQsW1t
         pFiFjwDRlanar/83Hnu4E3JMUr3jwS4yg746UX2PcQAsFtJnfXjcMQk0sx3g9+lgkd4M
         CiEwQk7QyoARtGAT5XvAntiRs5H4vj13lwy8ftXBYzsHpeYEJ/3CDTT25kkc0hWdCDS1
         mDhEdl1VjRXGAMXysAHgcG4WMxLxU+8U34zJDQioCULEQzhkBBDYmNv8W5cHjsJCTnaQ
         VKA3//lZ2ZGzDvH9RzLRbzuXDP0+Xje8MTQwhdaA++BmBkFvA7iBHOv/W2hS8CcNVF21
         hiSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347177; x=1797951977;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNf9YCrGyOJQyJDohHtc2cFkidBqTlqD3oMLnd8pdqs=;
        b=DzSZKNd/phW9JwgwbTE3K4NwDrCaNdkTbgf153Gvwh6OytqzMS72ZLyqXfmXpV9sIx
         gGYgBf07BdPljnFuwR/CSKvPCMzPMZORqVCzikQTccp7o6r2EoAxBZb9+iDHJSw/7Z5i
         cmCZ7GAjSYo8Kz05lQRWwiX3jLpoqbIr85fzetxuHl8CZDNFLONn2hS1bJ6houQ4c1og
         McXKpVUoOZOIWizy0XNi+jsPNCiAvrmT/dK7rQby8Qqf9GyQq6o82ZH1HeIhFznktPky
         VYjf94vx83Tu42NOQkxyavgtmzPhypop+6BZ3u6wkJLG6CTNX3f+rCmJYWq5N7hvpIRE
         3cAw==
X-Forwarded-Encrypted: i=1; AL+hErG+g60e4z+8itmOLRd0b+zCQ5qVvyWj5CtkCjRS5KniSkJFzLxyCTKlLp0e9KHFClQBkvbtrIHs72SfBw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6Irxpyz+dldZ02CsrcGCzq8Ejd7gLPlUZz/nKKKpmbo/i3G8n
	Wubhu3P2TEP5ZRxpR7dSRVbnmxeo8F9ULdzw9uoXstK/Qy1coJqHjDb7QMkwkIioCY8a2btXEks
	jefFPYRhbVuaSfbzCQoc0fXJE0p9w5uEOvPdskv+IfAG0XxXl2KthJI4S0YJXfJimcXlxqPz8Vw
	==
X-Gm-Gg: AZFdTZd2Tuf3OCBl6W7c7z4+K5oUx6Yi7Ht0lKQwcLTspcGY2a6JFxsGC3JMWMhTlRd
	PJA4iwUTNsiobEfJry+FdTUXp3LLVsM66qYj+4dfC6n+y6olexNbuwXLPNsnm2u34W7mp0aWIUw
	ts0Lf5Iq+bCYeZ2TLnU1gU8WIistS4DX8XUfwk1j2aPIEBoBXaqo5AnwHMYPr1M4vXslXCVMdK8
	YCGfFhlw8zlUtqIwlv6m5k65667ncPSIUX8o053mVX+dHf+WhbOJ5x+7Q1qfEzY6nMOMtNaD1N5
	QQ7uZqLCplm0rr9HDW4WF2cy0UIbEQojouuH1wJIaWI1KW/BLPBDTw6ZNY+5XX63bFB8rNM7k1l
	TK/J7kaR9N9BeihTX5/UD/DH8ykVyR+9fJZc3Fl4GKoqc2yBJwrk6wgPFxnk08Kjc0ERmBbClbt
	bfOrDHX+EpT8XV5Q==
X-Received: by 2002:a05:6122:e265:b0:5f0:52d8:1b69 with SMTP id 71dfb90a1353d-5f18023cb83mr4387872e0c.23.1797347177143;
        Tue, 15 Dec 2026 07:06:17 -0800 (PST)
X-Received: by 2002:a05:6122:e265:b0:5f0:52d8:1b69 with SMTP id 71dfb90a1353d-5f18023cb83mr4387811e0c.23.1797347176584;
        Tue, 15 Dec 2026 07:06:16 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm69751766b.38.2026.12.15.07.06.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:06:15 -0800 (PST)
Message-ID: <65f8272f-2333-498e-99cb-515bf6e19f36@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:06:11 +0200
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
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261029123107.28705-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>
 <2390bf61-4e0a-4316-b147-18beac2b87b3@oss.qualcomm.com>
 <179730876205.3750818.10757791282486815026@mail.ustc.edu.cn>
 <16b8daf4-577d-48bc-97fc-80d46a31422a@oss.qualcomm.com>
 <179732818987.2283109.9290228283533765433@mail.ustc.edu.cn>
 <6162175d-97c9-4655-b404-0467daae7fdf@oss.qualcomm.com>
 <2a2dec11.a038a.1a27a08dc00.Coremail.xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <2a2dec11.a038a.1a27a08dc00.Coremail.xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+Xb002Vjp8EL
 +SvA/lXPbh2UoJnFCBLs4/utuTe+XHZF0uAQVTV5oDhh6k9SZSZcCk09KzdvL39OQ0lT+WXZSVS
 y5o1MEanR+ZC9w0ggUQ9dm2wxsCWP/0=
X-Proofpoint-GUID: Vsf-ouTNlFLmjzChwCxJYJ_Uag6focNP
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b215769 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=g6Q1Gx0VXJbf2Vx-ptEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX38vzqLgCnBle
 OlGCF0f6APLeXr4MC/7wnjT8TvaAJJQy9MEO8EKLUpDqLs/SMFMTyur4g6JiD7PtNdx3X+EzmpD
 GaQc/rGpDjaVWnABYrb2VWEXxJIM4Aiv3rR5dzJQg4n2iNwF8BXfp3rPampkZMovS6T4CyjOqMt
 tygZw16TXxswgjBH5uHMNNNitbF7EhyNwoYhvxpzDrYTErsfZSTwXq++S9qT6xLPS8qIfN72r4h
 OENSUC/NKvjvEPM57Jn37vMfnXBW4BUhobbvPHcr/wRE9XYRc+/QR2GiNBNQ9vBi7DhQ69RzN3e
 4yKi70q27QVNSY4JMd1E8ed8NHdCIJs2lfUGLQEnrO+PkySZyO7GQ81a124M+t4vuSWtS+6sgJx
 OOM+G2/Adyr59duGJGifPrzICdXKg46QVPdRREzeugKZo8tSV93xr1VaBR0yfQuvxuPMs/ghY8m
 57fRrZaHsf18wpaN8/Q==
X-Proofpoint-ORIG-GUID: Vsf-ouTNlFLmjzChwCxJYJ_Uag6focNP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060



On 12/15/2026 4:08 PM, Qianhui Xu wrote:
> 
>> The v4l2_subdev_enable_streams_api is used only to enable userspace to be able
>> to set the stream routing.
>> The driver itself can operate with new stream api without this flag set.
> 
> My question was wrong: the flag only gates the userspace routing ioctls
> (S_ROUTING/G_ROUTING and the STREAMS cap in QUERYCAP); v4l2_subdev_enable_streams()
> itself does not check it. I have corrected my notes.
> 
> I checked the current series on a pristine v7.4-rc6 tree:
> - v4l2_subdev_enable_streams_api is still a static bool initialized to false,
>   with no module_param (v4l2-subdev.c:59/717/1073/1097/1190). So turning the
>   streams path on in camss still leaves userspace routing gated. Does v3 carry
>   a v4l2 core change to enable or remove that flag?
> - Applying RESEND v2 on v7.4-rc6: 01/12 applies; 02/12 fails because
>   csid_get_sof_seq(), csid_frame_sync_ops and frame_sync_en are not in
>   v7.4-rc6; 05/12 conflicts in camss-csid-gen2.c, camss-csid-gen3.c,
>   camss-csid-680.c, camss-csid.c and camss-csid.h (the
>   __csid_configure_rdi_irq context in your base is not in v7.4-rc6). What is
>   v3's base and dependency status; is it rebased on current mainline?
> 
> Two code questions (I am leaving legacy out since you plan to remove it):
> - TPG: tpg_init_state() sets both sink_pad and source_pad to MSM_TPG_PAD_SRC
>   (pad 0), which is registered with MEDIA_PAD_FL_SOURCE only (camss-tpg.c:490,
>   493). v4l2_subdev_routing_validate() requires the sink pad to have
>   MEDIA_PAD_FL_SINK (v4l2-subdev.c:2189-2190), and the S_ROUTING ioctl does the
>   same check (1122-1134). The default init_state path bypasses validation, so
>   it currently works, but if the routing table is ever validated or set from
>   userspace the route would be rejected with -EINVAL. Does v3 keep this route
>   shape, or model TPG with a sink pad / different stream state?
> - VFE: VFE lines implement enable/disable_streams but do not set
>   V4L2_SUBDEV_FL_STREAMS and keep vfe_v4l2_internal_ops with .open only, no
>   init_state (camss-vfe.c:1989-1991; 07/12 adds init_state for TPG, 04/12 and
>   06/12 add it for CSIPHY/CSID). In v7.4-rc6 the core treats a non-FL_STREAMS
>   subdev as implicit stream 0 (v4l2-subdev.c:2311-2319, 2346-2351), so
>   enable_streams works. Is relying on that implicit stream 0 path intended,
>   and does v3 keep VFE as a non-FL_STREAMS subdev?

Thanks for the AI assistance and analysis lets move the discussion in stream api v3.
I will update commit message for sub-devices which are not supporting stream routing so
the things will be more explanatory. 

BTW please take some time to understand the code. For the time i get replies
i understand that you just copy what AI is answering, we also have agents and we can
get those analysis by our self, anyway more info is always better...

~Gjorgji
 

> 
> On my side v3 is just the csid_set_power() leak fix; 0002 still held.
> ---
> Prepared with AI assistance (pi coding agent); reviewed and edited by me.
> 
> 
>> -----原始郵件-----
>> 發件人: "Gjorgji Rosikopulos (Consultant)" <gjorgji.rosikopulos@oss.qualcomm.com>
>> 發送時間:2026-12-15 19:30:19 (星期二)
>> 收件人: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>, "Vijay Kumar Tumati" <vijay.tumati@oss.qualcomm.com>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org
>> 抄送: "Loic Poulain" <loic.poulain@oss.qualcomm.com>, "Vladimir Zapolskiy" <vladimir.zapolskiy@linaro.org>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
>> 主題: Re: [PATCH v2 2/2] media: camss: video: factor pipeline stream on/off into a helper
>>
>>
>>
>> On 12/15/2026 11:49 AM, Qianhui Xu wrote:
>>>> Stream stream api support address this issue. And i think is proper way to
>>>> move forward. I plan to remove legacy support and enable stream api in
>>>> all the targets.
>>>
>>> The 06/12 CSID accounting covers both halves: with RDI0 running, RDI1
>>> propagates nothing upstream; a stop reaches CSIPHY only when no source
>>> pad still uses the sink stream.  08/12 and 04/12 undo on next-hop failure.
>>>
>>>> Please check my patchseries, the v3 will be posted soon:
>>>> https://lore.kernel.org/all/20261125182326.2767771-1-gjorgji.rosikopulos@oss.qualcomm.com/
>>>
>>> That link is [PATCH RESEND v2 00/12] from 2026-11-25; no v3 on lore as of
>>> today, and v2 only turns the streams path on for SM8250, SA8775P, SC7280.
>>>
>>>> Concurrent streaming and routing on one CSID with multiple VC was tested and verified.
>>>
>>> How did your test pass v4l2_subdev_enable_streams_api?  It is still a
>>> static bool, false, in v7.4-rc6 (v4l2-subdev.c:59): S_ROUTING returns
>>> -ENOIOCTLCMD (1073, 1097), QUERYCAP drops STREAMS (717).  Does v3 set it?
>>
>> I am really not comfortable discussing with LLMS. So please check your statements.
>> The v4l2_subdev_enable_streams_api is used only to enable userspace to be able 
>> to set the stream routing. 
>> The driver itself can operate with new stream api without this flag set.
>>
>> ~Gjorgji
>>
>>>
>>> Your 09/12 rewrites the same two camss-video.c functions, on the same
>>> pre-image (0852eb6f1315), as my pending v3 2/2.  I will hold that patch;
>>> my v3 becomes the csid_set_power() leak alone (parent_dev_ops->get() not
>>> dropped when pm_runtime_resume_and_get() fails, v7.4-rc6 camss-csid.c:697).
>>> ---
>>> Prepared with AI assistance (pi coding agent); reviewed and edited by me.

