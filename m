Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797255260;
	b=lqkceOAHhdEf5FqQjRLncKy3eF/Azl63PH4kKSFNrXZ7zeY7g0UP9SRors2jb9Y1p2KY
	 RYu0KNy9L+DGmAf417GtxLJzuURP8RAmslo3TABR+p68pHf4+TrrB2MZUZOm9467rA2Xx
	 i+Ge1NyC+k4oAHj92FtS5wRAdJDbHFumL4sT89tDduKtVvFdoc37ou0byhkQMha6lf8g1
	 KNitDQpOFYP6/QiLz2BOJpp5ekk3dAeJ+WBcACoa3HmKll+2M8nkDf6zkkrOoyk51Yl7L
	 n11BW1kfpy8XxC1npDzS5D9jtFTj9EYsT0p/KXLYAaKGP5LQMBcKB3Iz3rlTjp2RM1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=;
	b=JwSYbs6si8mr/s0xWKnjkXZU4h0JS+0fIkjnGhlWOh7mvdINdYGjCmthi7hP8Ucp5TJa
	 Qb57NTwifFlv6CqIy9nF8UEYZx5diLX9tDlhi0rYEeLhtnzB63dIn7vqGhzm1UVFk0wxg
	 AkTr5QmzTk+vC9EGFcLzkBxQUYav8OFiR+vvLP9IPTRSEoMblCZd9AD0q94d6qiD5RooE
	 Hb9azrQDuO1ChkGfd6D9TOkRsi3qMO+ru02oTbBo5CrDjwJc9S62qQl45n2WMi8hMiLmE
	 +nDV6IIbBjjOGOD3jI6cLJsUZGRXxfHLcsTMdgKpHX3f3++wIuZ+H4YmQGTbZ9qGq8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WLntJ5/u";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TNHbWbzX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B4A606A32C
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 13:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B4A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WLntJ5/u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TNHbWbzX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHELh1078983
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 13:34:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=; b=WLntJ5/ux8sGSWSy
	aS/3nA/dAh5CzMC+SBdYc5/XW1yCHDhyTWaQtNYpT2hC83nuB4ivHKBgCQk53fuR
	/LrkcWzbF/DVaolO38ELZLyQsPmSX8PsraddouLi9gUkXPLrC1yLBukvOzlF4kmp
	POdFd8Hnc7yidf5pIXYS8qL04UdQ0njMsmY+By2w62TvgO+QqWhjHBAp1NwQbNmo
	Fq3lCXE5bJkYIYiEz87q4ZHV7L/u9dFCA1matfDALknS6QGNZQlCBL6WsvgZ9fS6
	SY7pCKla0Yn9yZXTJwDnri6wPn6veRXe3qGA2T8jjbTd7aegtFLy2BehHPLGq56+
	jB27Pg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grgbw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 13:34:13 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so1086967585a.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 05:34:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797255252; cv=none;
        d=google.com; s=arc-20260327;
        b=OxApOpODSn8dVR7rFUf4lIz21TP7cu1lNJEyPuOpSi6yQxuhdsDock8jJqreCyUDEW
         J0W84Axbe04SUBKNctZeYVS+pPelqzuQhcnzLZnMgRLqOgkuwNn8Q0fAWuIvy6EMOdRX
         1itgFKjw8/QmcYzf4f/ovqxkNEwT5ESXMqQFC418roykfGYzSpniGzuZSwdEsrWPFoYg
         iOTcBn7V82M+rZADmEkwueZ22ZDqqO7j3ru8l050csnvdOXh9v2vTx+boDTCxKnaIQv4
         gDBMTwcp9f9FMBY1WSr8GJ1amSIrHZh1pdT/ZWOq4qGVCrR7K6P+am1pKV1wHuqQtWL9
         8zmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=;
        fh=PSxAFHHPp7TLoeppLdpjeArXvDtfgvvM4t7XSsi0f4I=;
        b=F6DZj9TZQSfjG1LxSLdYDVS60vDxZD528ct+dpAjN97cjtVDfg9vo5ZdjgUauo/y6H
         JcNSRkdKeDXqXdAbTXBv30USKiQ3J/WO+jhbflMNjTvvKOT6mvZHXo8kULohQn6ckTVy
         8HhGVK8ig2GxpaIYaVKEo8q+4moTGdbyr3O3gR4IIxEkSQgrMqlMcYcF5vxosisczVeh
         INBEJBkArJeFQXvegVJ/VvDYAuM8BoulfEr81cWBarq3DIfPkmTHneOGDdJQFhVmb4+F
         TRMUDNDfLvVKu5uPuU/q6TT2wMkheoGym6Tr5JCkm+75MQITipgX3m7M0+r8p9DFCp4d
         3swQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255252; x=1797860052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=;
        b=TNHbWbzX2Hpcs+EGSOB5lq9iDwcbqmjMCPnc8TjTiJaQfvjTDogg2Ev5A+q3i+LJhJ
         YqrSk/lPiJJ1z9qlAV4uiAJPj2sVIm0ak3qNvwT2xOEEO8NXXNDyPhw3Z2nLXnqGnbQZ
         mGrH71clIjmfeIVXQjBz5p8iuUkWUT2cY206lVSIHIlL3QfByd6jhnrGxeULoRzpBIkW
         pin2aMSXE2WKL9wJv1WHMjOYKEWTwF8OZ5zyuph/47NshNVM/yLYy3PpRzxmut684NWd
         KNIo7uvUZ1AQt8hbQXErespv2cRdPwvb9YlfyL73E51bnuSF2FBRHUp8qpAq9PCfLgtb
         TI7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255252; x=1797860052;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=;
        b=bgvfm6TKjZYRTS5O8hFP1JYieONfvfuvGav5iSRwl65+7ggvjhqHlBBljDquhHhbXx
         XuMQEUCQ3oWCiVMEEPmwl4zOZTF7LssOH7BCrkMp1qzaJFiHtR9MiabyHpRHQVoFbMh4
         UOyh5QtqwygXw9wGBUhYMCpyVJMpu8LPAWnMO/fiA3ch3BZ68mF/5LUzvXUNbqO/D0iQ
         3IOpPAxrLUAemRb5wAqENncHO5XZjLbyCrX/S2E66+Kyaz0ARSFzgA+yStxlatAQXngf
         ivkYJdXg2tojNaXyfACrVjLCgScO/UTbwuNl5DU7NBB//qV1+dRHRZ9zYKQdQWgPvcg4
         Y0fQ==
X-Forwarded-Encrypted: i=1; AL+hErFDTCCA83xPXP2608RYekdItkka8jMvu0978Q+8+zTGd2rJBxxIP4uXlzkbd06NlKTBZ6SU6VRXK0lf4g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9e/2JmA3cdw8SyXuW3VaiwEqWeq/MBTYPr0R61t4iqSspfpxqC
	7R3E6etZpi/sudFT9MjXtYf2pdS5ndXfIhBKXLr0BuORDUbAVqKPs4qwj9WMkdW7lKLKGf6WzpO
	ctdUuo9hVeJx/rFnkMthaAFj9CEc27wuyXD7OuC2rFe+Qh+v1Q2BzPDhIDqv957tkHExXKUnFFv
	Xg8Jue6hot6tpyP3KKFM1NXDZJWwgaRLTGXwuZghYE
X-Gm-Gg: AZFdTZfjUT+MprCfgZCtM9KhkzvH1gRguq6AfwebjXMyjh02lwzTDjrLKxNAtuQJTUv
	qvRxbP8KI2wbeemvCLlJf1vO0LyGJwCUL+FxFOeTTmtAKThF3cIOHH+xna76D3amZ03qMWI2kYD
	twXkaXg9l77Okm52qayIu4S8JxusCk9aQe0RbZRTQ3V8TRKT1d2uvK+Y13Ggb18+mA/X/H6Lfy1
	/M/9cwSierBBA+a7WlIk/FLwDpQ6O7nWVxP3eVAZWIq+R+7KjclAZmrOpUbbxJRT8I7sNP6UTPx
	YXdg0QLTPMVdJ6tZhQSnZ4apnXvPAM7h+lUiJTk=
X-Received: by 2002:a05:620a:2ad8:b0:94b:3ed7:1ffa with SMTP id af79cd13be357-94b3ed72709mr804921385a.51.1797255252318;
        Mon, 14 Dec 2026 05:34:12 -0800 (PST)
X-Received: by 2002:a05:620a:2ad8:b0:94b:3ed7:1ffa with SMTP id
 af79cd13be357-94b3ed72709mr804917585a.51.1797255251895; Mon, 14 Dec 2026
 05:34:11 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com> <DNKD8O8YBEAE.1P53T18JJ5ZQM@fairphone.com>
In-Reply-To: <DNKD8O8YBEAE.1P53T18JJ5ZQM@fairphone.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:34:00 +0100
X-Gm-Features: Aa3M54ok07u6XrXxNkYvTSSUc5FWS_-Y3_BosVW0YNU0IcYbiVmBpqxZPNfzYyw
Message-ID: <CAFEp6-0dYU+oMYhzxE3_cXfw9jH50jXi6TqwMF6GnX6jXVSEEw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: Luca Weiss <luca.weiss@fairphone.com>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        David Heidelberg <david@ixit.cz>,
        Allan Siriani <allan@fatecpompeia.edu.br>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX0fVElc7C2q9c
 DGpSVkRP8MCF2rbE8ugkFwkyt11sMJs90M9hgM+NPsib3+mfbSS0Nr8HmSgamZ0OUl1vWq/4x3y
 OI8dquWr27MHxy0Ed/OXEoJG+60UZlBz9yEdIJ/yFCIgZTk8kGNEmKDSAFIjbY8DD9U4zPUsjav
 OaIrGzHJjInHlADd4UYcAjYnzlY0fg6mwcbniqLdfRBzdWGl71aNF+7se9rSiJF57wpGM3ynhbn
 Sq4ZLswnVcSdvZhz1gRjlh8eEp85Tf0p6oW1wGWvROCAjstAH11TCVZDLL9SbWGwH/Z/sFb0Fyv
 cJjcd1dbMhcgHvhp2qbrFJu6eVDx6pHEDecqBNi+ttCgZYNMM9HcQo3qE5lw78QYdW0qe1S6QR/
 y4CuAi0+5wPZtTNrdcR0XFaS4AUqSRkH7smF/g8q4aPfxR9bsB3H4LshmJOwotFr5ubnIqlXMTB
 L+tUc4a3f7qc8JIz+1w==
X-Proofpoint-GUID: G-L8Sx1iW-Y7XByISCNJOsJJODLs_djB
X-Proofpoint-ORIG-GUID: G-L8Sx1iW-Y7XByISCNJOsJJODLs_djB
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1ff055 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=40pjNWuwAAAA:8 a=NEAV23lmAAAA:8
 a=YAyIRdgMAAAA:8 a=6H0WHjuAAAAA:8 a=mk_zdDD1Y3Vk6S99NqsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=coQwfJANHVg1YNGTr4By:22 a=o1rO4XtwZBNj6n05oSJ_:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX70X7cpslGmLw
 zXXFL4N96nbZPJZ5fcGRARuUODumRmKsjqSkNU3clgmLpkgls+cQkPs+rIB96vc/y8LqMhAUScR
 S65F0FypO3tQ/AF/E43KQumiPdxDUbs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140053

Hi Luca, David, Allan, Bryan.

On Mon, Dec 14, 2026 at 10:59=E2=80=AFAM Luca Weiss <luca.weiss@fairphone.c=
om> wrote:

> Funnily enough, most of this commit is what I've had for msm8974 in 2022
>
> https://lore.kernel.org/linux-arm-msm/20220522162802.208275-15-luca@z3ntu=
.xyz/
>
> To quote myself from then why this change:
> > Taking a photo without this works but is offset and doing weird stuff.

Thanks, that's interesting, this is kind of expected as we don't
support non-contig/segmented buffers. So I guess the write engine was
writing some lines at the wrong location/offset.
This is also why I'm not super comfortable with reverting back to the
old behavior.

If anyone wants to try this kernel change (allow_cache_hints):
https://github.com/loicpoulain/linux/commit/19228c3d9c57a21928b7073a1957fc4=
a34df9ece

Along non-coherent series support for libcamera/softisp:
https://lists.libcamera.org/pipermail/libcamera-devel/2026-December/064440.=
html

That would be super helpful, it should fix the performance issue
(non-cached buffer) we have with contig buffers.

Regards,
Loic
