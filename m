Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490930;
	b=NB2I5j14+aG6ko5TFYWfYgyHsoFgsD4on1UxvJQH6Z70CvUOVwoPqvitPiI6z6n6OwCH
	 Bdk39ByGhlUPwQznNj7MZ1NQ/y8K/U1OHvlfVLZyYGwaU49LlwzLU/Lw87UcngW7Pungi
	 bfh8paMqN1CsVT4JfvAwkxPFMqpw2whyyMTF2yERJO1kNw9NuFpmcxTdLzHa/ZJUHJgsl
	 LoPat3u7FgZzQqoT38D62LyjWezCBN6bofPHrfIYuI+sOBieb4fczOwQkfsq+P06xLy24
	 R56nY6k9uns0iyS9+5tSRv+EqLrJqAldvs5FOwoF6efmjtfDWUtl7kvozVA/BjhiHrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ri6yq21s9MB4NpJC+bE5OvhRpATzPpcnIovmRtRscN0=;
	b=kA6ciVz9F8zsYTfiLxKaA7Wv/oLYZ/asbjWP1KsyeKpKfMIITfKj59rn2V776INnY/fE
	 ZGc4rTZN+a3K8wWAC/lbI30HMMYb0qia1dNZ9m62l6v0q3JUWLBG9VO+/JJFBCDzA985v
	 FlZFWz04NaVNAkbXrBMK/Tsr6eM6uVx0IR/Y1/EPve+4oU8eJSYUYaqvJfhs/qaenxwV1
	 yi1qAuKu2DHfK6Sc5tDLdI0t2rat9VjLUTydX7118y86zl7ujEgB3h0vDp5EkyamDAgiB
	 um4bTWKOsdmx9X9zAPFucU/Wg3Ix35TTJKQirapXzIKK8Wnj/ZvCmytzTkrbdSq87ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FEwycj+d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bnrY/OPc";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADE8606A31F
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 20:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FEwycj+d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bnrY/OPc
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSJq0Kv2957067
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 20:48:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ri6yq21s9MB4NpJC+bE5OvhRpATzPpcnIovmRtRscN0=; b=FEwycj+dHXzsolTH
	pKeF7xHFfOLsoYDATgg+UWZj14vPqmsU5Q85ifboPSFnMP3hBlgvLI2xIP4YJrHW
	2PXZtleD9U7gXkbBjz8t6ezrhB0h+vxuvZxw7VKpSN+nlqmSncOTIFCasXBi1rf7
	VkEE63XvIwxW1+hJXXCqHpsGt2/KI0rY+rZZRLNDHEZ5ozab1A/1dT7TuBlHhNyl
	cJpBXfTprTa0iSrGyesxCOdKZNn43d/BWqyM0lXPtzAY5QLpKJ2+OApEo+2KIZ6D
	fse0DszyztKI3XOZnGjSdigimaOf1U1pHWt1TGDHbHB0nveeKP0UTKTQ5LKc1xF4
	fZebfA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs0j38-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 20:48:49 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95275a70b81so1061038785a.0
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 12:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798490928; x=1799095728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ri6yq21s9MB4NpJC+bE5OvhRpATzPpcnIovmRtRscN0=;
        b=bnrY/OPcsJOb82VWSNN5SDeLydbTFstqp6Hgfg80y6yqrE4JXB8s325B3KSa+ukZO8
         ba2q7xSwSRybA1m/FLWMnk5CngfsFpcxaADq0/NGeb6eM5FiiPIsb73NZowmK3eGDzWL
         +1kAt7Gw0RZaANhXo2hG7HZZXjqh3pZh+a8AFAtfYie8ewVsNKZd4dmfsbphfKbuL2tf
         VQIjYv+CBx443jXN+JxpH0XQ5aXBk9gWGedCPS3CckS2BZNjeZvtBckLlcI1ust3Ewl+
         FySqLxY217dmynhLb4u1aKOEG6xS+ppX8OHo9tojpzw197hOK+aJOHMEQVx9rMpR2cbt
         rwUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798490928; x=1799095728;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ri6yq21s9MB4NpJC+bE5OvhRpATzPpcnIovmRtRscN0=;
        b=GC9vYNZKTVYcvyDsVcMDxYH2ycX97OYA07F2W5hlpgeOUU6xNZoW61fme4sbxH3IyF
         pO/dfFz0mAoOFIkpVKedIubLVRpiw0BH7XURtLGszOo/VmW4QGiF3hRxqDIZ5MwBiyS+
         R5jSZSa0rd1w/1QrCyfNykEVUbUSQ10Vyb/v3Ke4EZnq7zYVJ1MpDlaHEfAEymPtkNAf
         fRWH1+qcfs6yMsPnqEO9rhuOpv2V0FjtcWPNUr3CZ5PSpcwg21gpV8AdkpCWXjiuX+Us
         iZAo+rSOkDSI/0mVewsrQKbPDUWBeL9BqeN7R1iVhhbf708r+Mf9yrscCLDHWjkANVEW
         NM6Q==
X-Forwarded-Encrypted: i=1; AL+hErGX+1XW0BSv1zLsyC2YOw7xdHeZ3maPKpE9bAPo1sZdMxbQCdF3JDApJ60G15atPrJ8DGLExI0upKQ8rw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLPWgEvGSkArS5Dlk8YZ+oo0rQZvjAizO+HtfSqwL46rHn9bAR
	rpKBStAD6Dw9CcVisSsV0GWR92EApMcfCVZBORqEm4Yrf70D9sZYhPjyRSXc0KylJcL+GnBUwxe
	MN1WqTKIscylOEepWLOK44ugcCCzHjXPL5pFiBopPmfBC2dyBEFLJsuroEXkNjUdZrmTlvN+gq2
	A+
X-Gm-Gg: AZFdTZcEDw4fVGwbVIW0ItdsiIRO7e6ZBxh690dLPduQELyG/qBw6bTgvovB9EK9IN+
	TlKPscuECAyMpHNZi75usnvz2ADNFcHbLWIAOBMGlKEAUqZSkl2mrUGd/CN0yqlgY5WnUmL29Ch
	EE4Y0/KT/YM5azDwhNqccxrn3pjfQh4g9CV9ZieK2hY6N7a1MNBE9LOnicLE5MTqqElcoNfO37v
	TcdK+EBUMdW8AAExVsk4t413lZJFO/HaF/VK1arIumpQjFls6zOa9PeC0alw1TaLWMaLWR5ECW7
	ZPJxkhXvgU1UmzTSBs2p3WVsUi9EfTiFZa8/KQeKzdPFZ8pkxqnvIiTMjBwBPMZJNQCImMhAN76
	LET0Bq4Y/cRhBT2+pyKFlAS55m3SbiWIEuuibWyaHwSUHRAIpr48ROtYieTjG0UhM/07+hnSNYA
	/X3wwLO4IjwAgO4X4WGUST9DcjW3t7IGns/ZJn4TT7DvGdMCcDSM816U+9LbMiv1VoGyu/Ph2E5
	ufC7XSWHQ9qUz3uxa7+zvJOLvmzMBJD3f5/oJuCSGtcfheJV/+HlLM=
X-Received: by 2002:a05:620a:4710:b0:954:a700:4642 with SMTP id af79cd13be357-955a2924381mr3976448185a.30.1798490928272;
        Mon, 28 Dec 2026 12:48:48 -0800 (PST)
X-Received: by 2002:a05:620a:4710:b0:954:a700:4642 with SMTP id af79cd13be357-955a2924381mr3976444985a.30.1798490927765;
        Mon, 28 Dec 2026 12:48:47 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4a6sm818859566b.14.2026.12.28.12.48.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 12:48:46 -0800 (PST)
Message-ID: <70a3c49d-2f69-49a5-af43-48cb9ca4e134@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 21:48:46 +0100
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
Subject: Re: [PATCH 0/5] v4l2: Add v4l2 mode-list sensor helper/framework
To: Fabian Lippold <fabianlippold1184@gmail.com>
Cc: Hans Verkuil <hverkuil@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        linux-media@vger.kernel.org
References: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
 <20261227112902.73963-1-fabianlippold1184@gmail.com>
Content-Language: en-US, nl
In-Reply-To: <20261227112902.73963-1-fabianlippold1184@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA4MSBTYWx0ZWRfXzc+IY7MO58nk
 ToMBPEzGcJHgwcJR6ARH616+Zjs9XRTLWrBkjR8kjSFu3bjJZsJAJ4LN/xtgE7kiQGrvtpRvnCm
 PCAE8/vE+QHnv1W9XCkHZU1QGDnyEyU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA4MSBTYWx0ZWRfXz3VRtnHZ/gkp
 Q9zUxV2fLxvqjPPBShbZ16MFX2vLGT8kHeTGi/vb4DHFy1cv88FoRiFYaVPtk/Iw+JWsOZ0zfCe
 YobzaKbaL/z+tyk1xPAq8359PaYJ/rYRCFua29R46MtNUrToN2NeU0xZZePkfFMT1ACVdxVz1xN
 MZ8DfaQk8ABrXt+HBJ5ihXOr1b1R359WJuo0fGv+BwxDOVLv9DYadRUg69S5zPcQGxvMve5DtyP
 uQfi8pvV+yAMeIudqmXlAezsw8B3i9ZeYiA3u2+uDy1J3EFC//n9ziH/Eb8On0zBps5VrkBJLMe
 0C7hzoJlNDQfT1p/GyhYWE/5wXJnrMrSjghuuhhX1Bj9Y7TJ95SKwzkuHmaqFV/pd8xL5/HeWVs
 PVqWpCd6Fvc8sr5GRmO1dkpXQpkvvntjU5uHWs5PNaBuZe+BG7cu02Pp7Z8aY6anQgrRQZRitt6
 xCI3ZiPRwVSDC4ZoB8g==
X-Proofpoint-GUID: 0iDqhgXEvQqE9Dg2t_ZzAXDlfIki9Vog
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b32cb31 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=dCxoTmScq_pjo8jnNaUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: 0iDqhgXEvQqE9Dg2t_ZzAXDlfIki9Vog
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280081

Hi Fabian,

On 27-Dec-26 12:28, Fabian Lippold wrote:
> Hi Hans,
> 
> as promised in the OV08A10 thread [1], here is my feedback from
> converting that driver to this series.
> 
> The conversion was straightforward. The driver went from 910 to 546
> lines, about 300 of which are the register table. It works on my HP
> Dragonfly Folio G3 (IPU6): streaming, the controls, v4l2-compliance
> and libcamera. I tested with the helper and the driver built out of
> tree as modules for 7.3.10 (the helper needed a one-line adaptation),
> not on the base of this series.
> 
> As with the driver patch, I used an AI coding assistant (Claude Code)
> for the conversion, the tests and the code reading. I checked the
> points below against the code myself.
> 
> One real problem, a few things I noticed while reading the code:
> 
> 1) Sensor stays powered between streams
> 
> With the 1 s autosuspend the sensor is still powered when a stream is
> started again shortly after the previous one stopped. On the OV08A10
> such a start delivers no frames at all: with back-to-back starts
> every second one fails (the start after a failed one works again). A
> start after the sensor was runtime suspended always works. My v1 did
> not use autosuspend, so the sensor went through power-off and reset
> after every stream and I never saw this.
> 
> What I tried before writing the register list on such a "warm" start:
> 
> - nothing:                           every second start fails
> - software reset (0x0103):           no change
> - 20 ms / 80 ms delay:               no change
> - 100 ms delay after stream off:     no change
> - 1 ms pulse on the reset GPIO:      works every time
> 
> So for now my enable_streams() callback toggles mls->reset itself and
> then waits poweron_delay_us again. That works, but it duplicates a
> piece of the helper's power sequence in the driver. Would you prefer
> a flag in the desc for this (something like "reset before each
> stream start"), a way for a driver to opt out of autosuspend, or is
> doing it in the driver callback fine?

I think this means that there needs to be a way to opt-out of
using autosuspend for individual drivers.

I'm working on a v2 of the series I'll offer a mechanism to do
that there.

All your other remarks where also caught by the Sashiko kernel
patch LLM review-tool:

https://sashiko.dev/#/patchset/20261226114140.45586-1-johannes.goede%40oss.qualcomm.com

and I plan to address all of these for v2.

Including trying to address Sakari's remarks to try and make
the framework more modular to allow individual drivers to only
opt in to parts of the framework.

> 2) v4l2_ml_sensor_set_crop()
> 
> 	crop->width = width;
> 	crop->width = height;
> 
> The second line should set crop->height. In the same function:
> 	for_each_set_bit(i, &desc->binning_factors, sizeof(unsigned long))
> 
> The size argument is in bits, so this looks like it should be
> BITS_PER_LONG (or a smaller constant).
> 
> My driver sets mode->crop explicitly, so it does not hit this. To
> confirm I removed mode->crop from it as a test (3264x2448 mode in a
> 3296x2480 array), VIDIOC_SUBDEV_G_SELECTION then returns:
> 
> 	crop: left 16, top 16, width 2448, height 0
> 
> 3) v4l2_ml_sensor_enum_frame_size()
> 
> 	fse->min_width = supported_modes[fse->index].width;
> 	...
> 	fse->min_height = supported_modes[fse->index].height;
> 
> I think these should use supported_modes[i]: when
> filter_mode_by_mipi_cfg() skips a mode, fse->index and i differ.
> Again not hit by my driver, it has a single mode.
> 
> 4) Questions / small things
> 
> - init_state sets V4L2_COLORSPACE_SRGB. For raw Bayer formats I had
>   V4L2_COLORSPACE_RAW in v1. Is sRGB intended here?

SRGB was copied from the ov2740 driver, but your right
V4L2_COLORSPACE_RAW is the correct one for raw sensors,
I'll fix this in v2.

> - The OV08A10 counts exposure and frame length in half rows. I handle
>   that in set_ctrl by multiplying by 2, which is simple enough, I just
>   mention it in case other sensors need the same.

Right, some sensor drivers allow exposure setting in a fractions of
a raw, but the userspace API always expects it to be in whole rows.

I believe simply adjusting this in driver is correct.

> - desc->cci_lanes_mask describes the CSI-2 data lanes, the name made
>   me look twice.

Suggestions for a better name ?

> I will send the OV08A10 v2 on top of this series once I know how you
> would like 1) handled.

Although I would appreciate that I'm not sure that is the best path
forward to get your patch upstream since Sakari's initial response
to my helpers has been somewhat mixed.

Sakari, any thoughts on this ?

Regards,

Hans



