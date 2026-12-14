Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284255;
	b=npzaCPLhRRrICZeezJXjv+FSCLGpBLqUPbt86hKdgJtDjgMoTRENOBHCNsSfpt51neb5
	 DYrvIYGj0u0tD+lxRv+EC2PnQdAEL0TrfKeQEdlcgCU/h84Xv+hUjwumr3dTAfjKLpATu
	 OJAbVRRIla1YqHHc2CyG7yORzScFlWJEAePd8zxxTxKmL7I1zvfgHWZN9HMbuPGolqr/J
	 kr8bLfzisDA5NTIjodttG5cvXWPSh0YTBWNCGUzjbo47FkTzn5sV//uH2eNUsH90OwGNQ
	 V3yozYmduhRNVmjFyojsGR6a3kqFZ0QAMdrtNBOjMUSWePzSoZ1L57W9hGadhyxQPsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RfnEj5LGPYUmWDCdFIZp+6R9wem1rRlTk8W2zFExw7M=;
	b=GJ937kQrXPXvsGbs+t0bYp5zVgZgRrLau1v4ps2bT9kBh3xLzIMmuUIoxUMAihzvYpmU
	 D83bF3r8VHRzkgAymLmX7M2gQU8/z/8MQtvXLh7jrP3/PYmjFshTxeDLTYDBk0gS3Fgkj
	 B4QY2Et8nFD0FK+c+G/CKL2TRTTYQ5YrpgCJRFGzAY6V/RWzEjiNGpCK6k0Awk84yTnX5
	 GVVYuxFpkJ94neap1dVz9dZFihzASQ/w5e4AfojRPBdEUtB7YMmdwiUeZaiy4XEPbZxCc
	 2WRQomT1XE/6YPhN+qWs9M+aqkkcwYLjezqxZhbULMN1rTi7iaan6Mh+ZR9/iZ39VCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KBAg4LcG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jEywgIDH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5859C606A684
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 21:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5859C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KBAg4LcG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jEywgIDH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK92nT349135
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 21:37:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RfnEj5LGPYUmWDCdFIZp+6R9wem1rRlTk8W2zFExw7M=; b=KBAg4LcGR/P4LEma
	T0CeZvAbFo+P7O1VfWHyC1rVyx6HyQPgmIjOviulTPTPOW8O8eofqlMHwwIKm6RG
	eebMDU4zQY+LuqJnrihczKgjynYVRTR1Q2Udi/xtiwvsYmWRzdK8H5DqV31LC7Vf
	+SOoaNPvOnpV8VKJfd6ton8/qM53QffDXvNQsGd3oXiMMGJimy9TKovCwp9oeYVi
	yrOtdwmV5PWsOtQf0IyoGvQwEtZvwY3aErnmRV7mNfvp0pYJJC5s7mGVRsG7Ncgb
	BXIwkGUwaoGbHbboaoY4dAcHBp2qmji9vLByF2hAyHECfFdhVk5j3o1I8+swd6dy
	dNG66w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kthtm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 21:37:34 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-387504e12dbso283520eec.3
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 13:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797284253; x=1797889053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RfnEj5LGPYUmWDCdFIZp+6R9wem1rRlTk8W2zFExw7M=;
        b=jEywgIDH44oU1BEg6jXr8m4paoE59Zq+koX9oRVc35VjTJIz5fEcsYcvqEJSIV4owk
         lUJMxispjeU998b7UG2DzxpvzTub8G/KrTB8c5pADRRyp9u1UGdopsx1+n00wMgQ+OKP
         G6D4uF0lHteSJAKjDr/ai0oeS92oDHn7hQcqEzAafi1ESLKXjLQF8zhC5wkvDsRESREn
         pxNvtgAHaKvcX3OWTvHGyLNG8uKM9Ks8WTylsSeTbl5WdKx+tHrZbY/tJ7EW4dBiXGG7
         lzuVXFFOMi7gv4ttNPKy2uge+THyxBlgCkmLvYxwGvLyGs4lwueKZYlzqzsfOGCS+Yjn
         Oqhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284253; x=1797889053;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfnEj5LGPYUmWDCdFIZp+6R9wem1rRlTk8W2zFExw7M=;
        b=IBgFoeyYVLVxiGXa7tg9GBUEliHRJGXQSCwxIY30GDLmi09BRHZtNxDqosrdCTGh4O
         +efxETOaB/KX3+Ke6DMWChTzouw/cBi7EJ8eKLJneycUeYrQvMU8GYgpZiggrOindE3u
         p1KYjzSHIRI127uc1ZI+h5P07d/gu/pJFDo/yBGlTB/0ZGBdU2yrDSKwouG4++b3FP1N
         +nz3eqbwSKd5dvPZf488Y3RSOYZUZjP/mQTgiN809RY66reiJZavnZiStb8V0RUICJPC
         antPG5vhjH7Pz7WUSFcIE4YNmdnysgBzdt+MdZ6gXjb98DGzK8rztW96GfYoIuUXrjej
         zyUw==
X-Forwarded-Encrypted: i=1; AL+hErGTq+RThTS68etHfspqfquG73+feqqCCHSjOROb/U53ae3h2ojBUA7yBL4tB/2Absm1zAdOvun/3FhvLg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ox/tytmTK2UAOgER+P0yY5DKPX5l8a+EuhM8knj8hIHNFh3K0
	h4LujtE36sXTzM6sROpMcrGfXqbonlAbGbctfsd+DgmRMeNOxKvHa9TUgquHwRAHtLmS7vPdykg
	pZI8TSQsyXzhLb7I/YaiWMSonN6qo8fr6yentJS5YCYDL4slw2hTTVvUC0xpyjHb15A==
X-Gm-Gg: AZFdTZcqM7HB5yc/XnbQc8IGrpfMp4oZdxy0aoL35yL9MzxovO1V8dOtMAcbQQP/8RC
	YSriqWiIC7qKpOGCTmrUeAv7dTkmGYPhzQ3Gd5fG6K2vc306OsKbkzNvak75euVrkpxbzLhRsWZ
	jBDPRxKz2yX2a+kl84q7m8Lj0Gs0GtvyFUF+2vamCx2RAWYVHmAJEsbf1Vkd40qoSC7JRv9tqxJ
	ySBfag7vrWK1SDW2ry4QhAx2jXtYvgrSc0kjM6h1fxDMWbqaryOttitZ0Erp6etpF1Oq8n0UwqB
	7ztIZci2ZhFH3mgEYZJxEk4ZrSdpVUO6FInTztoMg4qly1Ph8sBagtYjg4pAIVQ2J5cf5B5Ao29
	BqcZvvP4z+OAO2WWWap3e0rU8KWM2czJfxAUmSmInk/PAWb/sIyVPFk6B2EbKJJ7SZ5FxAWiSNQ
	6YE0/2cAOsYelkXPlTJMZm/9AnyzfLY8aOXA==
X-Received: by 2002:a05:7022:b146:20b0:1b7:7f2d:b84a with SMTP id a92af1059eb24-1b77f2dbe3fmr1794062c88.2.1797284252862;
        Mon, 14 Dec 2026 13:37:32 -0800 (PST)
X-Received: by 2002:a05:7022:b146:20b0:1b7:7f2d:b84a with SMTP id a92af1059eb24-1b77f2dbe3fmr1794035c88.2.1797284252202;
        Mon, 14 Dec 2026 13:37:32 -0800 (PST)
Received: from [10.110.6.254] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm24598215c88.9.2026.12.14.13.37.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 13:37:31 -0800 (PST)
Message-ID: <ea328673-60dc-4eda-9ea7-78a151b6cfc4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:37:31 -0800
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
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <CABv75mK8_vDwhkB_+_X9Ek5XRX6aNdUCiZmUwYFGYP-aAkM2aA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4NiBTYWx0ZWRfX24C7F15ejrL5
 hruAi03SIPTwzBFN1pgdhqVFp9Tu3QRehNYyegAR32olEZtzPQasRWNcRUYg9ZqtXGPvyokg3ke
 fzV/7I+dYFHgTEfAlLLEnIG6+O2GxoMpbVtEh3q/tYT/k3XU72mqLfDA2m5ZtU1vFvmkVL28cHE
 XfYelw1XIuqBpPm4+srIEkdl8vo8EHpeFC9RipP4sUDBei9lDG7RkzMg8ahcIogaGL86Wi+dGU/
 6keBufk+DypeiXj4HxQg/wa/iMuFbbIGB4DXI+TfIqfuZmd0bjLE67Gphk+4heZIFdZMS1HDse5
 eMZ1oNa5+f6QQx2fL9Qt0TvCtznwcjDsCP43HA5Ah7jbp5vrOk5/IvRDM1TPDxAvQO7277tNezB
 Cwg2mCcz9q17ZW3JkYOyRmhzGZ6ekTP1xd7dQzUzp/KRN3kvAmcLxYPY9aDCxXkd7jOE4MCArNX
 7IlThzlm9KKWfyQqDDg==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b20619e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=yMhMjlubAAAA:8 a=EUspDBNiAAAA:8 a=RhQssm-hi6u2koDlglEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: AYmbjVLFuOzdP0k7p64AUqK2bViPbtdN
X-Proofpoint-ORIG-GUID: AYmbjVLFuOzdP0k7p64AUqK2bViPbtdN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4NiBTYWx0ZWRfX9dhRfHwCOVWI
 Dvgb+geROHyxPvx0LcWCS/8GHsgDyJNkNd143rm2JFsomdlvFtQ+Pd8QrpeU3bqjb1MhgxObQJg
 G4dc9UKwS5ydbpg47/Rr6+FGbBqd488=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140086


On 12/10/2026 8:42 AM, Marco Ribeiro wrote:
> On 12/9/2026 5:50 PM, Deepa Guthyappa Madivalara wrote:
> >> 1. What does WRAPPER_EFUSE_MONITOR (0xb0008) read on your board? On
> >>    this laptop it reads 0x88000800, and the aeb98f00 firmware logged
> >>    "Configured core ... is not supported, Monitor=88000800" in my
> >>    first mail.
> >
> > Its reading 0x08000000 on mine.
>
> Thanks. So bits 31 and 11 are set only on this laptop; bit 27 is set on
> both. That means the guess in my first mail, (monitor >> 27) & 3, gives
> 1 on both parts and can't be the whole story. The firmware's core check
> may look at bit 31 or bit 11 instead.
>
> > Where can I find this fw image (video-firmware.3.6-aeb98f00) ?
>
> It is qcvss8480.mbn in Microsoft's Surface Laptop 8 driver and firmware
> package:
>
>    https://www.microsoft.com/en-us/download/details.aspx?id=103325
>
> Inside the MSI it is SurfaceUpdate\qcdx8480\qcvss8480.mbn:
>
It would really help if you could give exact product link. The shared 
link just dowloads a pdf.
I tried a couple that don't have the one you are pointing to.
> QC_IMAGE_VERSION_STRING=video-firmware.3.6-aeb98f00ce9fd019d4902f480bfe2f73a56f7c4d
>   sha256 322617c9a755d0d9a37edc303e9aff66c9e03c3ba80ee58af552ea5010016f20
>
> The ASUS Zenbook A14/A16, HP OmniBook Ultra 14 and Surface Pro 12
> driver packs carry the same build. Since the hash is a Qualcomm build
> ID, it may also be easier to find internally.
>
> If it decodes on your board, that would point at the fuse value. I'm
> happy to run anything on this machine: a different firmware build,
> driver changes, or register reads.
>
> Thanks,
> Marco
>
> (Investigated with help from Claude; the measurements are from my
> machine.)
>
> Em qua., 9 de dez. de 2026 às 22:50, Deepa Guthyappa Madivalara 
> <deepa.madivalara@oss.qualcomm.com> escreveu:
>
>
>     On 12/9/2026 8:45 AM, Marco Ribeiro wrote:
>     > On 12/7/2026 4:10 PM, Deepa Guthyappa Madivalara wrote:
>     > > Which version of Glymur patch was used here?
>     > > Any reason to choose an older version?
>     >
>     > v12 of the Glymur series (20261125-glymur-v12), with v7 of the
>     context
>     > bank series and v3 of the unbind fixes, as backported into the
>     > distribution kernel I run (Omarchy, linux-omarchy 7.3.6). So the
>     base
>     > is newer than v9.
>     >
>     > Today I repeated the test with no local driver changes: that kernel
>     > now carries your v3 patch 2/3 as posted (the v4 2/3 code is the
>     same).
>     > Only the device tree changed, to enable the qcom,mahua-iris node
>     (your
>     > 3/3 node, plus a video-firmware child with SID 0x19e2 for EL2). With
>     > Microsoft's production firmware the result is unchanged:
>     >
>     >   qcom-iris aa00000.video-codec: firmware version:
>     > 14:video-firmware.3.6-aeb98f00ce9fd019d4902f480bfe2f73a56f7c4d PROD
>     >   qcom-iris aa00000.video-codec: session error received 0x4000003:
>     > fatal error
>     >
>     > for H.264, HEVC and VP9 alike.
>     >
>     > > I have used the vpu36_p4_s7.mbn available upstream.
>     >
>     > I think that is the difference. vpu36_p4_s7.mbn (vfw-3.6:rel0049) is
>     > a different build from the production image the laptop vendors ship
>     > (video-firmware.3.6-aeb98f00), and a retail laptop only accepts the
>     > production-signed one, so I can't load vpu36_p4_s7.mbn here (-22
>     from
>     > PAS init).
>     >
>     > Two questions that would settle it:
>     > 1. What does WRAPPER_EFUSE_MONITOR (0xb0008) read on your board? On
>     >    this laptop it reads 0x88000800, and the aeb98f00 firmware logged
>     >    "Configured core ... is not supported, Monitor=88000800" in my
>     >    first mail.
>
>     Its reading 0x08000000 on mine.
>
>     > 2. Could you try the aeb98f00 image on a Mahua part? If it
>     rejects the
>     >    core there too, Mahua laptops will need an updated signed image
>     >    from the OEMs, and it would help to know whether one is planned.
>     >
>     Where can I find this fw image (video-firmware.3.6-aeb98f00) ?
>
>     > I can test anything on this machine.
>     >
>     > Thanks,
>     > Marco
>     >
>     > (Investigated with help from Claude; the
>     > measurements and log lines are from my machine.)
>     >
>     > Em seg., 7 de dez. de 2026 às 21:10, Deepa Guthyappa Madivalara
>     > <deepa.madivalara@oss.qualcomm.com> escreveu:
>     >
>     >
>     >     On 12/3/2026 4:02 PM, Marco Ribeiro wrote:
>     >     > Hi Deepa,
>     >     >
>     >     > I tried this series on a retail Mahua laptop, a Microsoft
>     >     Surface Laptop
>     >     > 8 13.8" (Linux at EL2). The single-core power-up works,
>     but decoding
>     >     > fails with the production firmware the OEMs ship, so I
>     wanted to
>     >     report
>     >     > it before the series lands.
>     >     >
>     >     > Setup: patches 2/3 and 3/3 backported onto 7.3.6 with the
>     Glymur
>     >     Iris
>     >     > series. The node is qcom,mahua-iris with your clocks,
>     resets, power
>     >     > domains and OPPs, plus a video-firmware child (SID 0x19e2)
>     for EL2.
>     >
>     >     Which version of Glymur patch was used here?
>     >     Any reason to choose an older version?
>     >
>     >     > Firmware: Microsoft's signed qcvss8480.mbn from the
>     Surface Laptop 8
>     >     > driver pack:
>     >     >
>     >
>      QC_IMAGE_VERSION_STRING=video-firmware.3.6-aeb98f00ce9fd019d4902f480bfe2f73a56f7c4d
>     >     > The ASUS Zenbook A14/A16, HP OmniBook Ultra 14 and Surface Pro
>     >     12 packs
>     >     > carry the same build. It is the only production-signed
>     build I could
>     >     > find.
>     >     >
>     >     > Result: the firmware boots and lists formats, but every decode
>     >     session
>     >     > (H.264, HEVC, VP9) fails at stream-on:
>     >     >
>     >     >    qcom-iris aa00000.video-codec: session error received
>     >     0x4000003: fatal error
>     >     >
>     >     > In an earlier run with the same firmware, a host forced to
>     one core
>     >     > (vcodec0 only, HFI_PROP_CORE_ID = 1, as this series does), and
>     >     > HFI_PROP_DEBUG_LOG_LEVEL set, the firmware logged:
>     >     >
>     >     >    vDec_SetProperty_c2(2421): Configured core 1 is not
>     >     supported, Monitor=88000800.
>     >     >    vDec_Start(2951): Configured core 0 is not supported,
>     >     Monitor=88000800.
>     >     >
>     >     > WRAPPER_EFUSE_MONITOR (0xb0008) reads 0x88000800 on this
>     part, and
>     >     > WRAPPER_CORE_POWER_STATUS (0xb0080) reads 0x2 with only mvs0
>     >     powered.
>     >     > With HFI_PROP_CORE_ID = 2 the firmware accepts one ETB/FTB
>     and then
>     >     > stops responding. Microsoft's Windows driver ships a
>     separate Mahua
>     >     > description (qcdxkmbase8480_ma.bin) with HwCoreId = 1 only. My
>     >     > unverified reading is that the Codec2 path compares
>     (monitor >>
>     >     27) & 3
>     >     > against the core mask with the two bits swapped. The DirectX
>     >     path Windows
>     >     > uses doesn't run that check, which would explain why
>     Windows decodes
>     >     > fine.
>     >     >
>     >     > The vpu36_p4_s7.mbn in linux-firmware (vfw-3.6:rel0049) is
>     >     test-signed,
>     >     > so this laptop refuses it (-22 from PAS init) and I can't
>     >     compare it.
>     >     >
>     >     > Questions:
>     >     > 1. Which firmware build and EFUSE_MONITOR value did you
>     test with?
>     >
>     >     I have used the vpu36_p4_s7.mbn available upstream. As
>     EFUSE_MONITOR,
>     >     is read only, I have not modified anything from driver side
>     for this.
>     >
>     >     > 2. Is the core check fixed in a newer production build, and is
>     >     one going
>     >     >     to OEMs?
>     >
>     >     Patch 2 of the series already includes the fix for choosing the
>     >     right core.
>     >     The session error is resolved with it.
>     >     I have verified the build on Mahua platform with a yocto build.
>     >     I had Glymur V9 as my base for first post and above for
>     latest ones.
>     >
>     >     > I can test a firmware build or driver changes on this machine.
>     >
>     >     Can you move to v9 or later for glymur patchset?
>     >
>     >     > Thanks,
>     >     > Marco
>     >     > (Investigated with help from Claude, an AI coding
>     assistant; the
>     >     > measurements and log lines are from my machine.)
>     >
>
