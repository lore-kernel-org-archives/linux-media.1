Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014274;
	b=LPo1+t0nuO3dAD9mKAeeM1B6UnD1S96ci+o7JSxGErj9nJbLW/Nh50+lgJ2f5DEIPA+G
	 K4bo0+NbWPQiELGIs596soUzAYAkzphNHoxMgfYrvKNMeedn6aVdZNG2i/3HrtyhZXhyu
	 zJLMm5C3nMVIn+vZ3C/FEjnksS1FiTbIRp4n9s0TWGh6XtnhryNmhcdEnTbV5600CnhJu
	 JgbreCAZo7lUCyNtO1tvIQK9VAmREdfHbKt9arNN+uinWlKgtLnjjNqt4BgyN+mDx5F5O
	 /xdTK5CoDy/URp1qKkOsYWgeW9xX6M/liVk2wZshi/raCOn4+DEt8hB+yxINWVEb/GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=;
	b=owSnxKIFdIOAWFbcQCVCAbFFn1IzlKJOolW8cE1GZmNlrqQib+NO6wqKGVRwLgXA/SeU
	 gwC6B6OhPi1KiMpWO6E8iNC9GqwIr5bDkgQcpnBNzcxuw8bPC4d1JmGF/2oJzjB4c4n9D
	 f2A5t/uVG56NFNvnQg8yHvxEQeAy3CO8SQ8vkLuu1hHQJQPG3gdTjEAUU6SHJb/b7o6SO
	 /gggfrWDWU5RkZ9wk2G9ZtNFmycQq9TgQB8Rq/KNCGf7A8Yx2MzRo1sE4+DOEIQHr27uj
	 UrvjUnHdGHHEUOFX6KWFgei9dmazXHkA8uCoqh7KG8e+U1t0IcJ3yZnKRo5k2J+s89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KfKn66Uh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQHxgr80;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32238606A6A2
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 18:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32238606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KfKn66Uh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQHxgr80
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuGTW018649
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 18:37:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=; b=KfKn66Uh1SbGpoAQ
	hr7LaqhWPdUEe+jpaG0KNr/kXEo1SqRB4oJa7QSsVrUUDYk88utnvtBU2k6XJBXh
	52Xy06mq3Dvjh0gP8RKunV9atwv8Zpz4lCwmcgD7B7DamRbwrhp+y6dIu7YhBA34
	Pfuyo0M9L4CfTh8oLtY9w50F39/AiyuB7QHxWvooULo87SaMCg7IbcQ5U3bo354W
	9Mmuo0jY32KMUWF8PZGHggyxtDFegi8NBV9VT5oM/rwnKla/kr8dQLlALG2PpxoT
	pccvXL8lmc9IqTvkMhQxPmgkSk9HN8f0nxSh+1YwggV4Afl129NU95O8IgaCLret
	MyHsCA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgkd7s19j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 18:37:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3e7ba879so20398471cf.2
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 10:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797014267; x=1797619067; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=;
        b=BQHxgr80Gg4rLc/Vb7VVoDPieJRAfb8ucwiIobH/scPKPLK+8kBlzPLmxehwPBDQVD
         9KCTlzF03tisfHGO0qg4B/L1ltFnyaZ4dV94IFEiTTDrQeSi6r5/8PX2k9lEPa/nANpV
         u6QZ99N22rwJq5PpEFbgQtvaP7X6pJijMMVbxfECjWZEzMjcAj3LeT0y0rURSfcAMRQc
         xh2tTyJeUL8/g4YmunSMiq1cBGVy6RxAfkvBOgYRjZV4HevNaRLqVeeTMrWzeg8FMYhs
         9E6xdBlUq27U0HLdoPxUEpNOfdGApaIGYqviuDg2lrDNX4DZY3t3GeDL6Nans3ZaoNE7
         RklA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014267; x=1797619067;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=;
        b=Oy2LPAemijg9j2oOp7pmDVslwJig9WyOEursum/go1KqnLB2Hz5Uuup9cwrRuJZybG
         uLB0eWl6wnb2w48bBiGqRY2IljiXVfDwxmxqjYb1zCyuH53uNSrePf/hdCvFMvAb4hlv
         uGnhs0PshQhpwyZJx8bb7W9t9Qx+OmHFX3GPUQFXiBGSAr2Am2wgxSKnC+hR7yOpvr8v
         oOlT1XjDFFjY3MoQq9zFhk4tPEyZnWvD5kT9hDc/KTvi5xFMEWPZE9bDzIF2xFqN0REi
         5X6crXkrErm9sR8XEPHXgS6GQnaU/wFn+AVZSrOePcz6OX7ZbYXwPX4rR7KUwriBBDf4
         tUvw==
X-Forwarded-Encrypted: i=1; AL+hErFNXaZfhpdhQQ1UWUtu8SPjsxe/IIlqDFCmGIePMD16Z2bMXHZOTXtNtgpxluQSVgZLWD2F4gfBj8siiw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9lgJFaAFVWyozUpT8MaPXGYuYnE/GiqJR8vRu1oR/n3ziXs9/0
	RJMqLeUE4oQMnXiRPGPJB6aR66qye7a0WAN3UbsNc7oxgsUyAdShLnQ7bgpl/GrCCyzmlSVfYGb
	7yei1/HrmKQXkuWKS5hUPZSc+vnch3hQhGZlIzbDf7EhZDEpHFT7lc6O/xja3E6FLzQ==
X-Gm-Gg: AZFdTZcnM00BQ80rV7KH1UNNOMR25jIMqdddjZdocCpJDsgUKcKw4N7krX2x8yJ3MGC
	jlgkMZE0DcITFRqLSe9+X+7fGVqxmcsxUwX39D0zgAGedI+HpJojdUcy4H2kZdBrwqpRNUPZujL
	Dc8U+qYKg3WHuTUDdXUaNUT+NeuwGSRCv/Czpiv7H2Y1U9zCJnAzPKoDvpG8/xD+soUzfHF256j
	PA2vSUXTeXc9WLSVtDDCLaYNSIZ5ITDaj0wAzPj0b2Pfs+q0grRDetvSMy1JexGB7lOKLRns1eY
	OW544h7z79GRbOwbpUMgzsUoLjcfdHbmt0yHMg8kDbrBKxgxfrk8IADM7+7BXBvPeqJ6rNNxeFD
	6Bp5IodyTvvf/tdCggl/StdeWBptTJUtGgEfhn8YsLkI5xpZYFvMUULUoi7h/vbLPa5irG3Espm
	EQPjlO0r0FhiR7RnJRouLgQYZVB36+m6YVOJWLMwk3w+zIKHX+mSkeF7Oj36SEEg==
X-Received: by 2002:a05:622a:34b:b0:55a:5056:d3b9 with SMTP id d75a77b69052e-55e990ee911mr63622741cf.19.1797014266533;
        Fri, 11 Dec 2026 10:37:46 -0800 (PST)
X-Received: by 2002:a05:622a:34b:b0:55a:5056:d3b9 with SMTP id d75a77b69052e-55e990ee911mr63622261cf.19.1797014265897;
        Fri, 11 Dec 2026 10:37:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a67e41sm671539e87.83.2026.12.11.10.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:37:43 -0800 (PST)
Date: Fri, 11 Dec 2026 20:37:41 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <rob.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Bryan O'Donoghue <bod@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, Jordan Crouse <jordan@cosmicpenguin.net>,
        linux-media@vger.kernel.org,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Robert Mader <robert.mader@collabora.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Tupili Krishna Gowtham Reddy <tupilikr@qti.qualcomm.com>
Subject: Re: [PATCH v2 5/8] drm/fourcc: describe the Qualcomm UBWC layout
Message-ID: <rs5t437t347kz4adrmcy5wiogldszqyc2gmj75gevwtlpwoks7@37oetntws7dp>
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
 <20261106-ubwc-format-docs-v2-5-82949f88f030@oss.qualcomm.com>
 <CACSVV032apuRvawudR1ZhPPhHYH9Pkur0JHruN3rVcRBD9A_qw@mail.gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CACSVV032apuRvawudR1ZhPPhHYH9Pkur0JHruN3rVcRBD9A_qw@mail.gmail.com>
X-Proofpoint-GUID: yfrGmTK0lA8nFlwcD92TfBOecuGEFodM
X-Proofpoint-ORIG-GUID: yfrGmTK0lA8nFlwcD92TfBOecuGEFodM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX7j7b00ifqJfG
 qk8GqfpH2YKbQDlBZnXwW6Wv2t8QcvtepNjomVG2Pvm1xVgKyHSnXPeeyyyh9Sm3eZVk2EneOJK
 U6PyL8mLb9mqHsq3hxdadGX2qTpbTSU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfXyWryirJ3tUSU
 j+VeblrFjv74XUatWbDhwqqFhu0NnpxLH9N5Z2cfiCMJ2NUNzn8JzT6AfsHJ/jh4W8zAPXSEYbs
 w5i1JpTeIkVizMdIHolCG+QH9JC5HrNBnkgv29ruiSQRUFStOB4X1/Zaa8hFsYDSgX5lJRPu911
 amwH+RoF7DsokcSjiU817OZ0icG+dhYmmN0KpwOtrXh36r432cqh7j9fgVq8o7HvnYn58mnJEbZ
 CHWT7WsOzqzgrlx1icJ5OcN5RgA8Ps9HeKJZEUIt9/SoOfBbyX6pbmLrX6HdqntN4wVnn+nmJu2
 yQPnZPMbP92pOsjYWDqt3ZokDk1X1YqYDqmwAvh5Nki3RFgjL0viLqlfHF+0INnR2iiamIVnRQH
 6hBzwqD0QnAcrcperHqDLG7ipIFOnA==
X-Authority-Analysis: v=2.4 cv=MJf1C8Zl c=1 sm=1 tr=0 ts=6b1c42fc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=nrNJsVwv3dqPWtM2-JcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612110074

On Fri, Dec 11, 2026 at 10:05:18AM -0800, Rob Clark wrote:
> On Fri, Nov 6, 2026 at 5:44 AM Dmitry Baryshkov
> <dmitry.baryshkov@oss.qualcomm.com> wrote:
> >
> > The DRM_FORMAT_MOD_QCOM_COMPRESSED description talks about macrotiles
> > but does not say where the metadata is, what the pitch refers to or how
> > large the planes are. The msm driver derives all of that from the width
> > and the height, and the GPU drivers and video decoders allocate buffers
> > to match, so the layout is uAPI whether it is written down or not.
> >
> > Document it for the formats the display controller supports: the
> > metadata before the data in each plane, the tile sizes and alignments,
> > and the CbCr plane following the Y plane in the first buffer. The
> > display controller has always fetched it from there, ignoring
> > offsets[1] and pitches[1], and existing userspace depends on it: turnip
> > reports offset 0 for both planes. V4L2_PIX_FMT_QC08C and
> > V4L2_PIX_FMT_QC10C are the same layouts for NV12 and P030.
> >
> > The layout is stricter than the display controller or the camera need,
> > as they can address the metadata and the data of each plane separately,
> > but other users depend on it. The video firmware takes a single address
> > per frame and places all four sections itself, and the Adreno texture
> > descriptor for multi-planar YUV has only one address per plane, finding
> > the data after the metadata. Buffers shared with these devices have
> > to follow it.
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  include/uapi/drm/drm_fourcc.h | 64 ++++++++++++++++++++++++++++++++++++++-----
> >  1 file changed, 57 insertions(+), 7 deletions(-)
> >
> > diff --git a/include/uapi/drm/drm_fourcc.h b/include/uapi/drm/drm_fourcc.h
> > index 0bb049f91524..2c9f56df64c0 100644
> > --- a/include/uapi/drm/drm_fourcc.h
> > +++ b/include/uapi/drm/drm_fourcc.h
> > @@ -820,13 +820,63 @@ extern "C" {
> >  /*
> >   * Qualcomm Compressed Format
> >   *
> > - * Refers to a compressed variant of the base format that is compressed.
> > - * Implementation may be platform and base-format specific.
> > - *
> > - * Each macrotile consists of m x n (mostly 4 x 4) tiles.
> > - * Pixel data pitch/stride is aligned with macrotile width.
> > - * Pixel data height is aligned with macrotile height.
> > - * Entire pixel data buffer is aligned with 4k(bytes).
> > + * Universal Bandwidth Compression (UBWC), a lossless compression used by the
> > + * GPU, display controller, video accelerators and camera. The compressed
> > + * contents depend on the UBWC version and memory configuration of the
> > + * platform and are only meant to be accessed by the hardware. The layout of
> > + * the buffer depends only on the format and the size.
> > + *
> > + * Each plane consists of a metadata section followed by a data section, and
> > + * the planes follow each other, all in the buffer referenced by handles[0],
> > + * starting at offsets[0]. Each section starts on a 4096-byte boundary and its
> > + * size is rounded up to a multiple of 4096 bytes. The metadata holds one byte
> > + * for each tile of the data. pitches[0] is the stride of the first plane's
> > + * data and must match the value below; all other strides and offsets are
> > + * computed from the width and height of the framebuffer.
> > + *
> > + * For a width x height framebuffer, with subsampled planes being
> > + * DIV_ROUND_UP(width, 2) x DIV_ROUND_UP(height, 2) samples:
> > + *
> > + * RGB formats with 2 or 4 bytes per pixel (cpp), one plane:
> > + *   data: pitch ALIGN(width * cpp, 256), ALIGN(height, 16) lines
> > + *   metadata: 16x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 16), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > + *
> > + * DRM_FORMAT_NV12, two planes, Y then CbCr (V4L2_PIX_FMT_QC08C):
> > + *   Y data: pitch ALIGN(width, 128), ALIGN(height, 32) lines
> > + *   Y metadata: 32x8 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 32), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 8), 16) lines
> > + *   CbCr data: pitch ALIGN(width, 128),
> > + *   ALIGN(DIV_ROUND_UP(height, 2), 32) lines
> > + *   CbCr metadata: 16x8 sample tiles,
> > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 8), 16) lines
> > + *
> > + * DRM_FORMAT_P010, two planes, Y then CbCr, 16 bits per sample:
> > + *   Y data: pitch ALIGN(width * 2, 256), ALIGN(height, 16) lines
> > + *   Y metadata: 32x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 32), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > + *   CbCr data: pitch ALIGN(width * 2, 256),
> > + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> > + *   CbCr metadata: 16x4 sample tiles,
> > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> > + *
> > + * DRM_FORMAT_P030, two planes, Y then CbCr (V4L2_PIX_FMT_QC10C):
> > + *   Y data: pitch DIV_ROUND_UP(width, 192) * 256, ALIGN(height, 16) lines
> > + *   Y metadata: 48x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 48), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > + *   CbCr data: pitch DIV_ROUND_UP(width, 192) * 256,
> > + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> > + *   CbCr metadata: 24x4 sample tiles,
> > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 24), 64),
> > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> > + *
> > + * Two-plane images are allocated as a single buffer holding both planes,
> > + * with the CbCr metadata following the Y data, so the CbCr plane starts at
> > + * offsets[0] + Y metadata size + Y data size. handles[1] must refer to the
> > + * same buffer as handles[0]; offsets[1] and pitches[1] are ignored, userspace
> > + * should set them to the CbCr plane offset and the CbCr data stride.
> 
> On the GPU side we have one pointer per plane (so two pointers for
> semi-planar, three for planar), but each pointer points to UBWC meta
> data, followed by color data at an offset as described above.  So
> maybe for the last para, wording like:
> 
> "For example, semi-planar images are allocated as a single buffer per
> logical plane, with each buffer containing both metadata and pixel
> data for that plane.

As I wrote, this would break Venus/Iris. There the firmware expects a
single address for the whole image.

> The pitches[n] is the pitch of the pixel data
> for that plane, with the size and pitch of the metadata derived from
> that.  For fully-planar (3 plane) images, the Cb and Cr planes must
> have the same pitch."

The patch doesn't document 3-plane formats, but I can add it.

> 
> BR,
> -R
> 
> >   */
> >  #define DRM_FORMAT_MOD_QCOM_COMPRESSED fourcc_mod_code(QCOM, 1)
> >
> >
> > --
> > 2.47.3
> >

-- 
With best wishes
Dmitry
