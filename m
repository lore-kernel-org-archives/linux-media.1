Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017312;
	b=LJKe9/4Iz7iaU26JzfaekBfNnGwmXTCgTeNJyyugMj94MMCHTAm6nLtyybJJgdJToBP/
	 G2qs+M112kwrbBiENdpg55j2Aevfcv0BCqnjfqkHfqbwpfFqJZe+aQU4SNlmt/sVwpHOs
	 MVJ9WwK5w1cRF5pshTQJc0xw3T8G10DEfBj3A4SA25/Uad0KXyycSl0DVjGx5xO+UOLix
	 189WQcr5nxOW+JSAo5HAQ+48fANRbO3MzmevEN9k/QHtyfQGwMb3Mq2wWYqV/8YF0LOVE
	 cd7cbfyutTuFcmKBWNK24+UIauTj4ONBxmTwOPxCXOVMQFaqwXWSvofwwZf5Ghg7P5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FJYQbVnd8GSFj5DDqenhsz3YZrhs57P7Klm68i1IuUM=;
	b=NtmWMvKcpcrI8aTuAlY+OgkoxlZBOljd2i7/ifRSoTkKHCrTlpSMfaZaa6dxy4zg3Ro1
	 kBAmL45gOEnc/Btw2lGwZiiWILOFL3W2dr9ld7z5BQadCtmxv7belG9tLUJj0WVG3zsZW
	 oVNt/eW7K3ugFKG/gBxo5DXR8I02hyMtzkbBEnIfaCgU0eM//TBcd+Jbjbj3279K0tgFt
	 Ezoy6zPmiPq4sXtYjHNOcgw+trYGU/iQUclE5AaQfAsoclGqpcOGktoyAc6/LLitRCT+x
	 xN1WrOKIcxjEctsL5aJbmT2sOlH60gY1pkTsUe4LkiTnaUFcV2mShNWP9GV8kY01pIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jptKdK7k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AwIGJUIV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFEC606A31A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AFEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jptKdK7k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AwIGJUIV
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGucqp1173500
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:28:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=FJYQbVnd8GSFj5DDqenhsz3YZrhs57P7Klm68i1IuUM=; b=jp
	tKdK7kZRNztzVRWD7HjWUlIdPqIXzMnittJaSY2+ChDMV29RZ3MeROEV2ANoICtt
	Dn1IhGcOaxMwTy8zWH3tC2xwoVy+GQn6cKJLyUT1VNLS1n5ha+hOrc0B0YLgBHhf
	YXb5L+Dlf0Ouo4z+Vo6c7MSTJrV9LHvKqy2q2CqpYfgcPvqUYsxK3Hd9EVAn3CLr
	b5DwdouV3SWx+/6H0wbzuapmXlRIAdcYkC5SLaPEx0vml0Jt8f9M9iIMG50c29/B
	H8Y6cC6i8V74N6LNFf10Ktw6yn35H201nHKhF9MFuaOIlBBeoq+UsgKVVYX0M5ms
	GawP5W4iHXhgf+Y6quNg==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt92yeh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:28:29 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-864316c3591so1352942a34.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 11:28:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797017309; cv=none;
        d=google.com; s=arc-20260327;
        b=JbWUMP0YntlTUiLTYsJDkWHV7l+7VppLOlud3S4sdQzbTQDY8LO1XSvYEjraUoutGE
         fKT4jZeV6NrxULBOB94xQnf0ngIlYstMzZWU8k4nlUDkpcYZEvSrGGX7JdLjt/xsw9YU
         r6EbWrbxDkGNFywE1TD6lUxBhpb7hnIezor7FgRGg6nBWqUQPRvKKxrCbH+GCuGYy+1V
         625qrwgVmYDstSRuPDrQK9x1gvDb4OUyCrbAmAhl5HcOLRP0KkMIMqXUWUT1J7moAKNr
         +S/29KGrSdlf9p5tMoQ8lE9We8BEDqYwXCEQyYW9IK5f8ahNGTR0k15HS3Wt7wtKrKwk
         mOaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=FJYQbVnd8GSFj5DDqenhsz3YZrhs57P7Klm68i1IuUM=;
        fh=+MtG+aF9BPUn8/+nwFKXnE5Vxy4NjOs+xFTcaB1nFDs=;
        b=N5KDidB8vWXj29Bz5LNSIcT4XkEsvVYpsBSZdHY2VVRG1+ohSd7jksjCJq57A6n+dj
         dsbbFYUgYmPDPKX69KKtca2abgvzkXtIf5klstID6fdxIragdn6PpvJ0pOTI8hJezUnC
         yjpuCrK0qm/MLRi7tz36MLyjKbIqp4AG8aG2OrBcg6ogQb6NCwA6w4lffoFRxtN6zkse
         5vjiGSnbXMW8Qw5DxYvp/jlPCYzzpGDLaoaeAGLf0xM7vWbomhuEclzRjlVSUGPffua2
         MIhV0fR/1vVCa1aTo4wgUHnCwFiq+fIKixP8yvhLPleXzHyPVDaQCYqQkNZuBDv68JXO
         of3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797017309; x=1797622109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FJYQbVnd8GSFj5DDqenhsz3YZrhs57P7Klm68i1IuUM=;
        b=AwIGJUIViHEyQMn5FqJXvsKQSgIm1WEBQPhlOFyjvJXOmmOoP59Gf+se3lG35mAjqS
         hyn1U9cWCxYlXWVv/QnshGtk87hHKSv3kgJi4K7RgkO4e1Ax43lxSJl8kcs5gQG0Ayr6
         sDbLa/fDvSrGLChtUObkjUMzvGYw/3T0v8w65Os0JO+ZgaFYAr5wYiEj06MmikL4Z2jb
         Zk7sKqHlWCEN1YGZIbRmdY4r3C4zIz9DrO95imspQ4HGUssJ0ESKZ77RiufsVydbCF1O
         bWpqCWKZliKwBfb0Mz8iVRTArTdJCWYOCzScotRIyNVKTec7Tng62ZakqcWAa+tWWsSw
         glcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017309; x=1797622109;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJYQbVnd8GSFj5DDqenhsz3YZrhs57P7Klm68i1IuUM=;
        b=SraQFdlpK/zSgxC4qYcRTKtvxGhNEHu7C83Yk2yxYyhKYh1sC854KgdT7UJxM88l2+
         pubdy2rwUCR67AukSx6rLxAGkOwVknt0JSvbgx6qOX6RuTXdBLbMkpy+t4x0+cRg2Mlq
         fr3LLvUfeRBa8PqgI2XAiNs2rZv3Hfia+CpIlwmu5PxuGU7E0TdBli/IP9Gv20QAcvD/
         /qgCHp+CvZRGWYOTCtrFWYLsHmbfZ19+YZ1JCVaghNZ+y9iOQQ8He54pQWmmZe5fLRFq
         CMv9+YJYdyWunOpPgc+DZE/q1G6JNlSvsDhTM5+bKaUOwamgTXbCMtIxDvU+3nQlToX2
         qSAA==
X-Forwarded-Encrypted: i=1; AL+hErEDsTkhOVYGdHS3ASTSDX6jceKdBtCk9H5FRshSTFPD44MW5ieyUS/yzXqZfLKz7b/MD6k4y9yuAeYNjg==@vger.kernel.org
X-Gm-Message-State: APuU4Z86N6uLuMf/oQdt3yKg7wEA6vSOT7vouuBT3erfd9dgcbn8S/hN
	ta/XRywelCeWGRAxokrIUXgMZwwyxzDHYe/96liU4Ff2ULBaZTELzSSbIXXwbfe2YSU+aepFsfk
	ynlp7Z7w/Zb6NElvtZrBAZPv2F+pTWgHHqr6qqH75emBWEo8i53Rdyx+748NNZMDAHb0/V/eh2S
	uGtwL97YKRCgeKMdANET9hNgjwZbz6Xbm0gqG35OE3
X-Gm-Gg: AZFdTZeneo5x8wXkBvUplm0OWLysT6U+Kq4RZmx16jCwDS4JfGgebrEIAJGNflT2Nf5
	axGGkNlFMeIkr/odSynSg7REtemphc4OPqkkse4U6f6osDBwO5RYMTcny7gunB99RnktxF9BYvl
	h4ISJ6bGFycAuov8XF77eW3QOJIeJ9oIi5kqu9MtHRJLpIBOT/2D/GAqJmY0kqeywLQzV/vv86M
	n3nuPriURmQi7JA7D9D1Q==
X-Received: by 2002:a05:6820:f028:b0:71b:4a42:68bc with SMTP id 006d021491bc7-71c4cfac1f7mr2715859eaf.70.1797017309142;
        Fri, 11 Dec 2026 11:28:29 -0800 (PST)
X-Received: by 2002:a05:6820:f028:b0:71b:4a42:68bc with SMTP id
 006d021491bc7-71c4cfac1f7mr2715818eaf.70.1797017308627; Fri, 11 Dec 2026
 11:28:28 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
 <20261106-ubwc-format-docs-v2-5-82949f88f030@oss.qualcomm.com>
 <CACSVV032apuRvawudR1ZhPPhHYH9Pkur0JHruN3rVcRBD9A_qw@mail.gmail.com> <rs5t437t347kz4adrmcy5wiogldszqyc2gmj75gevwtlpwoks7@37oetntws7dp>
In-Reply-To: <rs5t437t347kz4adrmcy5wiogldszqyc2gmj75gevwtlpwoks7@37oetntws7dp>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:28:16 -0800
X-Gm-Features: Aa3M54rLAaPDOeGwrjsGTiyr_CnMWnC7ptjfVRknxlBNHzBqQRxszRRcRFF_jXk
Message-ID: <CACSVV02MtExmtAgSzJs+VfHe+VuGk_DknLsgCC6_iSyo-EBEnw@mail.gmail.com>
Subject: Re: [PATCH v2 5/8] drm/fourcc: describe the Qualcomm UBWC layout
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        "Bryan O'Donoghue" <bod@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, Jordan Crouse <jordan@cosmicpenguin.net>,
        linux-media@vger.kernel.org,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Robert Mader <robert.mader@collabora.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Tupili Krishna Gowtham Reddy <tupilikr@qti.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX3itPH6g0dzpW
 2JhqtFejJMY/AHPP0zyIs8l6qyN7Q3xH3WFUdLCbTci80oaDPOJGy+0mpn3yIUwtLcRSkK1YLzs
 qwTJ+7AM1+FmqAHXKSqSSB+oeXghBzM=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c4edd cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=rxND7Fh6baBw_7W2disA:9
 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-GUID: vRlvuywCMuqluK6V--vhwKTYWNTNLTZF
X-Proofpoint-ORIG-GUID: vRlvuywCMuqluK6V--vhwKTYWNTNLTZF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX9x8rhS/HcUWH
 fbglfvxEb1sYJN/jharJoYvfIuXYZ/+GT5i+PjmxtQLUewyyClqsFih8zyB0MfvDsg7s6NobP94
 uSNiG1JT57+X4cXxBFfcA4VWaL+v0c/0+YLJEDZ3+XaJ2xoSfqEL2SrB/HwL2kk1btPBu2au15U
 rgCR4XWdp2udgHBr6fCTlyBb0JW9ifMvSg0qQcMJ3BUECmZ/pVM3ELuSBPqGCWzrXofYU5KFpYT
 6MmLEML6rliUTSmExpnd5w/HBVAGEYIEgK9qfLm3BtYO05g4G9OYucZo9o7n4v0jVldUkXycGrP
 ci+G671FcprYEWkuODE+orkVAZq3zhWhjLFDacY6deCV9/BKJAaRyHQVDcirsPmNjx2ZCtDXjLV
 NuJDZiE5lB3nXPMkoXSooPqZzklHklzj3Yx+9d/Rp9miMuecU6QKhi0rPz6NYeXrrWzDoXSth2n
 chu+EDCS7ymZB9pwkdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110077

On Fri, Dec 11, 2026 at 10:37=E2=80=AFAM Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Fri, Dec 11, 2026 at 10:05:18AM -0800, Rob Clark wrote:
> > On Fri, Nov 6, 2026 at 5:44=E2=80=AFAM Dmitry Baryshkov
> > <dmitry.baryshkov@oss.qualcomm.com> wrote:
> > >
> > > The DRM_FORMAT_MOD_QCOM_COMPRESSED description talks about macrotiles
> > > but does not say where the metadata is, what the pitch refers to or h=
ow
> > > large the planes are. The msm driver derives all of that from the wid=
th
> > > and the height, and the GPU drivers and video decoders allocate buffe=
rs
> > > to match, so the layout is uAPI whether it is written down or not.
> > >
> > > Document it for the formats the display controller supports: the
> > > metadata before the data in each plane, the tile sizes and alignments=
,
> > > and the CbCr plane following the Y plane in the first buffer. The
> > > display controller has always fetched it from there, ignoring
> > > offsets[1] and pitches[1], and existing userspace depends on it: turn=
ip
> > > reports offset 0 for both planes. V4L2_PIX_FMT_QC08C and
> > > V4L2_PIX_FMT_QC10C are the same layouts for NV12 and P030.
> > >
> > > The layout is stricter than the display controller or the camera need=
,
> > > as they can address the metadata and the data of each plane separatel=
y,
> > > but other users depend on it. The video firmware takes a single addre=
ss
> > > per frame and places all four sections itself, and the Adreno texture
> > > descriptor for multi-planar YUV has only one address per plane, findi=
ng
> > > the data after the metadata. Buffers shared with these devices have
> > > to follow it.
> > >
> > > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > > ---
> > >  include/uapi/drm/drm_fourcc.h | 64 +++++++++++++++++++++++++++++++++=
+++++-----
> > >  1 file changed, 57 insertions(+), 7 deletions(-)
> > >
> > > diff --git a/include/uapi/drm/drm_fourcc.h b/include/uapi/drm/drm_fou=
rcc.h
> > > index 0bb049f91524..2c9f56df64c0 100644
> > > --- a/include/uapi/drm/drm_fourcc.h
> > > +++ b/include/uapi/drm/drm_fourcc.h
> > > @@ -820,13 +820,63 @@ extern "C" {
> > >  /*
> > >   * Qualcomm Compressed Format
> > >   *
> > > - * Refers to a compressed variant of the base format that is compres=
sed.
> > > - * Implementation may be platform and base-format specific.
> > > - *
> > > - * Each macrotile consists of m x n (mostly 4 x 4) tiles.
> > > - * Pixel data pitch/stride is aligned with macrotile width.
> > > - * Pixel data height is aligned with macrotile height.
> > > - * Entire pixel data buffer is aligned with 4k(bytes).
> > > + * Universal Bandwidth Compression (UBWC), a lossless compression us=
ed by the
> > > + * GPU, display controller, video accelerators and camera. The compr=
essed
> > > + * contents depend on the UBWC version and memory configuration of t=
he
> > > + * platform and are only meant to be accessed by the hardware. The l=
ayout of
> > > + * the buffer depends only on the format and the size.
> > > + *
> > > + * Each plane consists of a metadata section followed by a data sect=
ion, and
> > > + * the planes follow each other, all in the buffer referenced by han=
dles[0],
> > > + * starting at offsets[0]. Each section starts on a 4096-byte bounda=
ry and its
> > > + * size is rounded up to a multiple of 4096 bytes. The metadata hold=
s one byte
> > > + * for each tile of the data. pitches[0] is the stride of the first =
plane's
> > > + * data and must match the value below; all other strides and offset=
s are
> > > + * computed from the width and height of the framebuffer.
> > > + *
> > > + * For a width x height framebuffer, with subsampled planes being
> > > + * DIV_ROUND_UP(width, 2) x DIV_ROUND_UP(height, 2) samples:
> > > + *
> > > + * RGB formats with 2 or 4 bytes per pixel (cpp), one plane:
> > > + *   data: pitch ALIGN(width * cpp, 256), ALIGN(height, 16) lines
> > > + *   metadata: 16x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 16=
), 64),
> > > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > > + *
> > > + * DRM_FORMAT_NV12, two planes, Y then CbCr (V4L2_PIX_FMT_QC08C):
> > > + *   Y data: pitch ALIGN(width, 128), ALIGN(height, 32) lines
> > > + *   Y metadata: 32x8 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, =
32), 64),
> > > + *   ALIGN(DIV_ROUND_UP(height, 8), 16) lines
> > > + *   CbCr data: pitch ALIGN(width, 128),
> > > + *   ALIGN(DIV_ROUND_UP(height, 2), 32) lines
> > > + *   CbCr metadata: 16x8 sample tiles,
> > > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> > > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 8), 16) lines
> > > + *
> > > + * DRM_FORMAT_P010, two planes, Y then CbCr, 16 bits per sample:
> > > + *   Y data: pitch ALIGN(width * 2, 256), ALIGN(height, 16) lines
> > > + *   Y metadata: 32x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, =
32), 64),
> > > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > > + *   CbCr data: pitch ALIGN(width * 2, 256),
> > > + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> > > + *   CbCr metadata: 16x4 sample tiles,
> > > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> > > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> > > + *
> > > + * DRM_FORMAT_P030, two planes, Y then CbCr (V4L2_PIX_FMT_QC10C):
> > > + *   Y data: pitch DIV_ROUND_UP(width, 192) * 256, ALIGN(height, 16)=
 lines
> > > + *   Y metadata: 48x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, =
48), 64),
> > > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > > + *   CbCr data: pitch DIV_ROUND_UP(width, 192) * 256,
> > > + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> > > + *   CbCr metadata: 24x4 sample tiles,
> > > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 24), 64),
> > > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> > > + *
> > > + * Two-plane images are allocated as a single buffer holding both pl=
anes,
> > > + * with the CbCr metadata following the Y data, so the CbCr plane st=
arts at
> > > + * offsets[0] + Y metadata size + Y data size. handles[1] must refer=
 to the
> > > + * same buffer as handles[0]; offsets[1] and pitches[1] are ignored,=
 userspace
> > > + * should set them to the CbCr plane offset and the CbCr data stride=
.
> >
> > On the GPU side we have one pointer per plane (so two pointers for
> > semi-planar, three for planar), but each pointer points to UBWC meta
> > data, followed by color data at an offset as described above.  So
> > maybe for the last para, wording like:
> >
> > "For example, semi-planar images are allocated as a single buffer per
> > logical plane, with each buffer containing both metadata and pixel
> > data for that plane.
>
> As I wrote, this would break Venus/Iris. There the firmware expects a
> single address for the whole image.

Oh, ok.. that restriction doesn't cause a problem for the GPU, so it
is fine.  Idk if there is a sane way to document per-importer
restrictions.

Reviewed-by: Rob Clark <rob.clark@oss.qualcomm.com>

> > The pitches[n] is the pitch of the pixel data
> > for that plane, with the size and pitch of the metadata derived from
> > that.  For fully-planar (3 plane) images, the Cb and Cr planes must
> > have the same pitch."
>
> The patch doesn't document 3-plane formats, but I can add it.
>
> >
> > BR,
> > -R
> >
> > >   */
> > >  #define DRM_FORMAT_MOD_QCOM_COMPRESSED fourcc_mod_code(QCOM, 1)
> > >
> > >
> > > --
> > > 2.47.3
> > >
>
> --
> With best wishes
> Dmitry
