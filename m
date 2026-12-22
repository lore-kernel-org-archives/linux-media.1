Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797933258;
	b=oNNOwN5+qFWubVtzXfhy7MrPXB/LlTvYHWEI85RpRsNSWF3T5hWeIRvZtK79Ir8bMGj9
	 qZtRMv4SubyPPcV79oXiviL4AoWSV0U1KJWncVFmxECh+w5kp/NaVK8CWaG+o2V0+ygr3
	 jpx4jcEApdhVq4cFzFTA6mhY+UcS1+LNfbkmtXD/ibVQ0cOuZkVF3iAc7ApD/hbmA8RTT
	 bxqwxSI+BJkEsmGF6chjroC8+tA9UAg8donzDB2YLOemK47ex/n8mcQ3bYA243knYNmyB
	 ODZcJXRSbIFss3hKDiHZ4Vt0/ewAd64h4FH8QQ/eJsksFsPSlUdehoStPAoVrDDWvhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=;
	b=gGs0ZZvFAY5ujo6kLU0rRnjBpuraR8fUacl1RRx4y8EK6TWZKT5awmqlvpytBMZZCGox
	 mwvErCNxZnsvdMcKkhsfypK4XAKt8QnJxvhWARAFrZ1bJehDu+dMlSV3pZWsSyAwqrTY/
	 A1FJHiBY5voBNJLIbBgz69x7twdXLkZMbqRoCzigMx8Dp8WaHQt3ShNMCY1kCjPR1uHeA
	 lCCG5wior/AfMdns6GilsrLH8EPv6az5xvgGwQS8dsiSNFnaUjj6Mlr2Cck8ZCircgBKy
	 EBYNxAM8FNRSfdSQmtQTtz7qzSLm8faWtRxz4LydlxGyDGyW0IXffjhpas3/XE1tbAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DvkgXpNt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yp0dOVZg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BAE606A334
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 09:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26BAE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DvkgXpNt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yp0dOVZg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9ngxZ3412180
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 09:54:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=; b=DvkgXpNtMfNiDqbm
	WRQ+IOJ1Wcu4TMiEOWcVu3gidBJWd5GtM5i7CQ5fvrm7kBVc9Ie/PVLnejZ1cknt
	dWTVLAYvDTlsmPvXGwCe68b835Vl7jb909316vmgIr7N5Da4C8/K4yPvzZQnQzrK
	HeR1MUf2+EJWZi9ZUWFU5kodNS6jJAZwetKxoCktMnb1tNKKFa9jFK9f7zR71Gko
	tkM2VY/v6vwiyPCJ64HOeGCiSTYdMeMOVbho3SXVj2DLMJrGewRHjlU8cbfR0R9g
	ofWR3L8nnESmznsTZC+MzuPgV38YXx9a1DBAF2A2CYe3Qb496ms7Y4LMV7U91lhG
	W70K3Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww00jv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 09:54:15 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-952cd9b0194so115839785a.0
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 01:54:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797933255; cv=none;
        d=google.com; s=arc-20260327;
        b=H47enm5S7Dop+gtmANB378AQNUYcCznPa05+c1YqMnLPZYIbgpKWHb89ouBQtDReQP
         CV3F895pLSr+WTCojMQ98YWaMGaAYcT+mN9MQoNC0VXDx2WGK0mbfo9XmK7M9vGU8SBB
         Xfe2zvd/xdHKwt/KMvKtmcHnaUplwmEA//AJzRVT9OvznT7L4aN1ea3AikukS+cXQ9ne
         XyPj6f9N3lZk7IuuznTPL9yfJgXcO/51bOdo1bRE9lQYpnyIILJuxIAVuH6RHdDfICCD
         FTem/nON8t46AJ6qKsy9iAjJQ/v2rtvY+wanPLB76bOrbZ81WZtxa1UKmERHSsXLxB5v
         0Z0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=;
        fh=mP4+bH7//6eMfuR7rhEEe8Wx5uB+nclSzKw4S4XOdo0=;
        b=MOxRLGnocfimEgBj24S+7n3BZ7xnjzkvJeD3M6ubAwLLtHc4qSuSUQWHWImLuCIO9t
         1i2WtCg1lNjxuv9Gg9/IuCJvI2INlK3dvoHL9hL8KXLAi+2TYJLGmxuEvb/c/OWIJVLm
         GldtIGSDDCIsFt/DpzVi1kJqdTX7LM7BFPAG42TLxuP8mVmukap7MSy8nSFgxWfCQFOR
         toBbireCDqVJC7YhJrIdKZRvAuncQNTYA0tdqtAxyCNnJfaL1LdsJA9QmZ/bvI6sAVvN
         u3hjdqDHquSXOGMybZMLTtjNVJbnIDZBllUBd/tjgKbKVhLaDFHjbjdk0tYbBy0cnpUe
         3yhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797933255; x=1798538055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=;
        b=Yp0dOVZgnbC9/zRKXw3IdMxClVEuEA81iMJ74BIKkeedSK89wvRrqyykTRlF35sLq7
         F0wUoHT6QucFeQL2a338DvNEnRNK9mSaKVDOOq8cG6kyelTStYARO9BE/7WmlfyvEB/9
         XWQm2plmWUI/T/OZ7iJ1gHZh4EnqtKgQDN99OLYV8PwSdopn9BzjVIBuQ9c+BDuyjRwN
         Gf429cGqrXg+ev2ieB60jiL+n9CzJIzKDOHLj4xBcf3a4m52ybwqPna6MMtTMo5BfFQQ
         8ygGsdXSwlLJOW0LO6HznPpIYS4PJuCUltmjlmeNB5n45jd63vLkn7La8a1VXsmQmq8h
         qspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933255; x=1798538055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvQIwO4AtiulxaEV27PfBCwnMF3N7PKLPP/gLSeqOEQ=;
        b=FHcbWMi0SkfMtHA0yftXopC6XhG6rwLN1Ru4CIahGpoBDJswS4PiTMIeNRPDfVOmfN
         mIH8QdXI3QZnHzHKdv4yW/UZI0oiBCUrVI1gKZiabrn2xsEwz9h2Cw0tLNm1Z+smWsNi
         6gYn50QaMC9LQe8tyj8ptIXZ/E5tgUBf8Su59ZU1PruxjKcSzKIB/f+DPYPBksQK/oD/
         sQmo8EpEQ3lkaK/98y28FJPZA9MRT0pMRpqdU7Fz8WzC+xuKBAvHshXjgiLqV6maTO1j
         EYPCYjiO4OW2bksGI530WqQVUMxLJzBuu6eXoyXhn/hhL2aME1y63N7vtVj8SR2mAu+Y
         K6cw==
X-Forwarded-Encrypted: i=1; AL+hErFgLvMWj2R9KEO9z6Aa5vO129HdzZ29oo5DxvTcphdiSMkCRO4MjztulTsfq2l04LrOn0lG8dVfAE8Qpg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE0g/bYPwNMLxkhkB5jCYlV2UZtWhbrm3LTUE/vlZbLyiNySb2q
	A9eRjLLlMyxIEnYANO0ZzSZEJhVKq3VemQS34cwSMHyN2NkVegI+ftEEHOoVc1+dCycMTkoZQpA
	5WBiCKYMPzzh73vmSAo0LtlH11e6L0ozWEF7YtrK7fJOhMQlq+ZlhwM0TDZwF+gsfvYtOFqNfEM
	APBB/jKvShLsmgpnaKmuLBWjNNZHBTGTZtRyUVtWJw
X-Gm-Gg: AZFdTZf49cebI3W+zgSPwzL9skreqGbuemXnGHCB13Be7kVvy8MYXTpcqbGtv89Gyh/
	zuaGMIpcVHyU4vjwdB0ziqaVyG9f0RBpmMnpr74BdVR0lNeOIyUOvlh5m5Vt+Lt4S6Y36eHsZ1q
	r73gp4lA1oFXwl+zgJ19Ps9ag6S/3J9+xrAgaJFdh6NUaTapw8hDkSgRli+1HvKxwiZFokzrBSv
	Wtat7EJ9nm6qobx4fYwoEU6xgpoCsS/2SYePxem21ZqvTeiyPvIIEa7qmvrz8UEDRIbx2XpU2jX
	nhjo2Px7n6ksoA2FhOvPPMbfX+58eMbkhWMrh7U=
X-Received: by 2002:a05:620a:17a4:b0:939:6dea:4f1b with SMTP id af79cd13be357-9562c9bdd9cmr217887985a.49.1797933255358;
        Tue, 22 Dec 2026 01:54:15 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:939:6dea:4f1b with SMTP id
 af79cd13be357-9562c9bdd9cmr217885185a.49.1797933254862; Tue, 22 Dec 2026
 01:54:14 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-fix-camss-height-clamping-v1-1-08f4bd28eec4@oss.qualcomm.com>
 <7a3f240a-2cdd-4f65-80dd-1d532ba51f4e@oss.qualcomm.com>
In-Reply-To: <7a3f240a-2cdd-4f65-80dd-1d532ba51f4e@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:54:04 +0100
X-Gm-Features: Aa3M54qaSFlgnJtDdd0YuSRwlRxfWP_-AZRQSLE9oO0BdZ8OmjfdUBXH4opo9ew
Message-ID: <CAFEp6-0LW3rMubDxn3BCr+3OCYEyu8ew0rn7B78qkvegwGTayw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Fix frame height clamping for
 line-based video nodes
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a48c7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=yi-ThM2nqcnrYOoldvEA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: kU6xOIyPw9UM5UGEEuZ4-g8F2t4aX1MW
X-Proofpoint-ORIG-GUID: kU6xOIyPw9UM5UGEEuZ4-g8F2t4aX1MW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX7KoG/QmBIbtn
 2N1ZJFudmtaebyEK7KlAEC5ZMVrSTHQyBveMK6f9heGHJNMNsq8Zznu3xBSBpthj3dgLRkBzC9X
 uogBJSUSIPHMfUx4x04AbuN1kmw1P7E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfXxTCDUPdOFr2+
 9Wb6abQ5uEpomt82Ofmq470NECcK7FZcFpt8MZBeUVn62vmBhMTUFi0iL3qM8PwmVb6GMHGIeuy
 bESD2be2b2URsVacOT+JmySjC7KKrTuUpIf+OWE0RftUz6IWLVaGl0SJDfBXryVykJvJxMST8YE
 WJKouI+jNCZAc3atQrIRx++4mJlUX50eFz5/5Nk8yaTt/4eyXJDJ8M+I+S1CJvX5ZwdPiE0pGEe
 pxte85Zq+4xRe/zGxKtFA9Gs5oHH6aGHUZSJvTUc/Lfpy62zMoPV6FTMWAKKeT6tNpcHXUzmlzl
 NpUaSA/ocOFSfOYGsvKuRl5UNsmJwzpWHS6P2XcRuIvrfcxniQ3qZeLvgvwyT3nxrTj+dCmVOkw
 uwM6IMBbFABACrwF0jyOaSfx8y8yfxYiv4ReYuSg2VRmm4akELYQfF2hmmEZmzjpW5nmKTda39g
 fBphWrQOl/F9cd8+otw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220022

Hi Vijay,

On Mon, Dec 21, 2026 at 9:55=E2=80=AFPM Vijay Kumar Tumati
<vijay.tumati@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 12/21/2026 7:41 AM, Loic Poulain wrote:
> > __video_try_fmt() unconditionally clamps the requested frame height to
> > CAMSS_FRAME_MAX_HEIGHT_RDI (8191), while for line-based (PIX) video
> > nodes the plane sizeimage is capped to CAMSS_FRAME_MAX_HEIGHT_PIX (4096=
)
> > lines.
> >
> > A line-based node can therefore accept a height of up to 8191 lines
> > with buffers only sized for 4096 lines. As pix_mp->height is later used
> > to program the VFE write master, the hardware can DMA past the end of
> > the buffer and corrupt memory.
> >
> > Compute the maximum height once, based on the node type, and use it for
> > both the height and the sizeimage clamping.
> >
> > Fixes: 7b4aff6f8104 ("media: camss: vfe: Support for frame padding")
> > Cc: stable@vger.kernel.org
> > Link: https://sashiko.dev/#/bug/linux-3a25c105-f8a3-4839-9583-7899449ac=
f5a
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >   drivers/media/platform/qcom/camss/camss-video.c | 8 +++++---
> >   1 file changed, 5 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/=
media/platform/qcom/camss/camss-video.c
> > index 678d1cae8dae..02f339ace4a3 100644
> > --- a/drivers/media/platform/qcom/camss/camss-video.c
> > +++ b/drivers/media/platform/qcom/camss/camss-video.c
> > @@ -476,6 +476,8 @@ static int video_g_fmt(struct file *file, void *fh,=
 struct v4l2_format *f)
> >   static int __video_try_fmt(struct camss_video *video, struct v4l2_for=
mat *f)
> >   {
> >       unsigned int alignment =3D video->bpl_alignment;
> > +     u32 max_height =3D video->line_based ? CAMSS_FRAME_MAX_HEIGHT_PIX=
 :
> > +                                          CAMSS_FRAME_MAX_HEIGHT_RDI;
> >       struct v4l2_pix_format_mplane *pix_mp;
> >       const struct camss_format_info *fi;
> >       struct v4l2_plane_pix_format *p;
> > @@ -494,7 +496,7 @@ static int __video_try_fmt(struct camss_video *vide=
o, struct v4l2_format *f)
> >                                                 1, 65528);
> >                       sizeimage[i] =3D clamp_t(u32, p->sizeimage,
> >                                              bytesperline[i],
> > -                                            bytesperline[i] * CAMSS_FR=
AME_MAX_HEIGHT_PIX);
> > +                                            bytesperline[i] * max_heig=
ht);
> >               }
> >
> >       for (j =3D 0; j < video->nformats; j++)
> > @@ -515,7 +517,7 @@ static int __video_try_fmt(struct camss_video *vide=
o, struct v4l2_format *f)
> >
> >       pix_mp->pixelformat =3D fi->pixelformat;
> >       pix_mp->width =3D clamp_t(u32, width, 1, CAMSS_FRAME_MAX_WIDTH);
> > -     pix_mp->height =3D clamp_t(u32, height, 1, CAMSS_FRAME_MAX_HEIGHT=
_RDI);
> > +     pix_mp->height =3D clamp_t(u32, height, 1, max_height);
> >       pix_mp->num_planes =3D fi->planes;
> >       for (i =3D 0; i < pix_mp->num_planes; i++) {
> >               bpl =3D pix_mp->width / fi->hsub[i].numerator *
> > @@ -541,7 +543,7 @@ static int __video_try_fmt(struct camss_video *vide=
o, struct v4l2_format *f)
> >                                                 1, 65528);
> >                       p->sizeimage =3D clamp_t(u32, p->sizeimage,
> >                                              p->bytesperline,
> > -                                            p->bytesperline * CAMSS_FR=
AME_MAX_HEIGHT_PIX);
> > +                                            p->bytesperline * max_heig=
ht);
> Is my understanding correct that pix_mp->height represents the image
> height (i.e, number of Y rows only, in NV21 for ex)? If yes, this image
> size clamping based on that looks incorrect, if this is a V4L2 memory
> plane consisting of all the image planes (Y and VU)? Do we need to do
> the clamping based on fi->vsub as well, like this function is doing
> above? Btw, this seems to have existed before as well but we could
> consider fixing this, if we intend to fix the buffer overrun fully.

Yes, at the moment, clamping is incorrect for semi-planar formats. I
think if we want to go further, there is some cleanup to do in that
function, will do for V2.

Thanks,
Loic

> >                       lines =3D p->sizeimage / p->bytesperline;
> >
> >                       if (p->bytesperline < bytesperline[i])
> >
> > ---
> > base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> > change-id: 20261221-fix-camss-height-clamping-4f1dadacb4fe
> >
> > Best regards,
> > --
> > Loic Poulain <loic.poulain@oss.qualcomm.com>
>
> Thanks,
> Vijay.
>
