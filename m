Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117467;
	b=BqxUxVX4kx8mSO2Vqdi2GvbAA9vfl0Q5bMvgXBHQ2PLmHpxSmE9OE+mt38ckVgt1Zkp6
	 h15/GKFarFpuKJWb3LthGMyq0bmRIk25gNFhzbdUbwdPOsnpKXum99QZ3T+CaQlxrDOfU
	 fDAB2FrHlH0fE99xJz20fI+2jO46WyJ8O2Ed6b5a3Y7r64c/+Ae6qIl848SkpxtWKEg77
	 8uHrltSsbhdQBphT5OmjmBOHKR2kHqlaL7irIR6pDcqIBrYvTLiwqVgVq7O2vRzBxcNvV
	 eBvi9MHU+3FmOeovp2TBNbNYHz+51ivOhtfjs7dmzN8SS7Mq+643AigH8DyWBQLjU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117467;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=;
	b=b2kmsXGF1u77PEazngiLdntjcKKWHtlxdfyabsHEHwbLYWItizT6iMvI5Cb1Il7hnznb
	 fHcLUY0XLNaQUKzGJ92sS023Ul9R0uykVSk52oDhq2zJHBj5U/0Oqs2F3uU0SVPUm+nEw
	 IKlUOGcB5xix4RmrHjIGmTkHi6H7kwWZzSfjHM5T5eVCvSOQoyuoZ6AEQVBVF4RNVvcMA
	 GFZiB4hZ/cXSEeMb5JOPodxRxDE0PhJAEgMbfjlyskLAs2M5ifi1jLpokvnOrDv1OaKzv
	 nnd1gF/R7XvzS4pzOhnmEEU4fXlcmAZ2jMVQJ0nxfdA6LjAme/oZGC49doN00wO9p0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OkpVPlvG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kInpTjaO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67466606A33A
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 23:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67466606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OkpVPlvG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kInpTjaO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbDF0829983
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 23:17:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=; b=OkpVPlvGA1f0zkRV
	REDJzhYdkmbvoPQmlB9/8z/ESrTo0cl3OUYkw6l+f21NPoz/IHShPAzkkrs+yLV4
	q3rIo9hqEdRUhuNC7Q05CTLADymdP5zxaKGK78X83XeaKrOAjE9UcZ7rbQQjf0Ak
	yshw+ML1dU9Ylc51wZaMxf0CHEpAFoyBDC58UslzoxU9PEiUAwXTLh9Ck7bGHpkd
	eAOHYlfxlTZq1iiAtcuR18ZiHBQ+/CzBC8QYSWcbG5UtNmqJ18CcH95gzJ1hPE1l
	1db3maV+y5obhTGJTKCcKk6e3IBgBQ0Y9subgWgKlxR5XP7hH2UbRbLQix+iaJmB
	M+Dzqw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh9nnj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 23:17:46 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eac9b7e31so8041111cf.3
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 15:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117465; x=1797722265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=;
        b=kInpTjaO3Dt3MZw5boE+Tfb25HRAUFOh9qVgrwmNfEW5ZmsYob6IoU11DVHoEDt6Hc
         2DeiosWC+9HEld+ROL66ZewndzB8jOICY1PkPhClZprUTENcIwwlCF9tCyuh4tlMaxkY
         253Ly1+UKPFuP0Gd+y6C+rVtq5uaeadIh5Xo+jKFu1ce7TzVCtdFEEQomuakR1fkm+xq
         24loUpQM0Y0pBVf509PNOYdJEEAE+tB0yYiXbW0T71HNeSZyLcSTvq4MWtR1XUflYhFA
         r1vpP9a0UoqiinccH9Y0igW0KEBqBvvRhodMKHP+f3dqKakqJ0ZqfOIw9a3h6NkBI05d
         u/vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117465; x=1797722265;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=;
        b=S8YcT74Aqgy2m1oJjZNwUiAadIdRkYym54FhWc/Avee2lKp+MOIW8SJAQhGx4Zvvyq
         MNGCUFFWAg2KtEM+8IkWI8cH13bpOz4/cMWQT+53WsGYK4FLsk0NfndzWyt0UggX2pz9
         vVCZoiCdytV6/a7nnKgcxj8XxWZjrUntV4S5lHGACq6cg72+5fRdOL297E6iRWZ506RF
         NNEziWJqmsFpSHPM8GlmSUJ3QtaWPgH8/gHJIezZ2yQmyAQIVGhuiSQo1wy9IjD36YR/
         /mTGsYhDwGrI4Q6eXKGWp6K0FeWGWJ528LeZrqPJ6z1zBqIQP4KOtaQ/ZU4f8M2P/knC
         Twew==
X-Forwarded-Encrypted: i=1; AL+hErF7HUJY1lcEADzlYNuuuwvmDAczim15r1lGXN6Z02tioeENrl3/ZxhHPYwfKOWBf9jtg1IjjP+pN5Zi3Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z930zZVe/vjkkEm8wpCViEtLKLEQwo55jw12MQW+c6A95N/Uha7
	3LKTuXon1uIycKlMZ+mHz42JISO8Ze5EUgmq1W2IlhRWo3HrAVbQZ2bEAxJEv9stO3jpbbtgDlp
	GNthxfraj/gEwRwmjMPDzxU53cu2B3Dd8exRchsxAMqe7XuxkObf2lqMDSM+xI2TpxQ==
X-Gm-Gg: AZFdTZdadK8DqGFZn+njPZmjbvZMrnL44LWSA5gMtEIxYRAPiiG3DqIoTi4k3npFpLG
	72KiHz0QJT7395Ays4zqhl94XJbd4jnJg9DgwWfT0BYRYKgle9/iCiA7qUaXbn3rWS+Hkduovxs
	gqNLReyQuX2Lpdo5CjV71akD4zVWn8t8pmUZBlR9m6HSLv1XElmatjo4W5+vQ/RAi8xq9wtHF7w
	192Acv5gMWkWdC/8VXGkCohyZ+2cIF0zcTJB3ULA8dKcgu4VQlt6aFb+lgdJBu1esytKGijFD3w
	Fs5I898f8ne6TNkVZJYcqBvBdR8zeFpgYlsXSIdswtvzpyG28E7pTJQ/1yWDtnZ4hfC1/uoXfKz
	UTUmilWIqZAFJYXYZ2oO0Um008JpPl8lGVHj5rP6hIR2XRcsadGBnCiK8iPO3EzHheQL487xPhM
	pg62VHG5Ued+Wl/EVVWX+0UKXDADB5YSXd77HkuxZLtcp7RoC6/JHB909ptrsmuw==
X-Received: by 2002:ac8:5a06:0:b0:55e:19:4bf5 with SMTP id d75a77b69052e-55ea9d9aac1mr42906751cf.36.1797117465481;
        Sat, 12 Dec 2026 15:17:45 -0800 (PST)
X-Received: by 2002:ac8:5a06:0:b0:55e:19:4bf5 with SMTP id d75a77b69052e-55ea9d9aac1mr42906211cf.36.1797117464886;
        Sat, 12 Dec 2026 15:17:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Bryan O'Donoghue <bod@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Jordan Crouse <jordan@cosmicpenguin.net>, linux-media@vger.kernel.org,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Robert Mader <robert.mader@collabora.com>,
        Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 0/8] drm/msm, media: define the UBWC buffer layout
Date: Sun, 13 Dec 2026 01:17:28 +0200
Message-ID: <179711279295.3092400.3943311834762110019.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/iS8DWeP3j/V
 aVSUC3Zp99gsz3p00XK6lE67ZukSXbZ0hm4h9CQormRc4XOZdVD8st5UqfCdv5h5hii1/fRo9TY
 dUweXy0tUtOoychokVHod8mdxxhIS82yZY2ZURECNCVmSEcYMLz0JGNpsAX68T8bx2Ripjo/bc3
 97x4/+6guEhT5nbvyyOEVy59vjLbHV2iLSLWacA9gpn433eVBpGORovrRk8DdBnM6Mb8VhzEI2K
 s0HVR9LWNrZPABsdr7hqAERnK3KL0lKO7Wi4aqM4mxyB7+urPK7qjvxhnlADJV7gYQDaoqeLwKf
 sboowlDX3fTlZR/VI6ehMX+SfauWa0boFy/UbZE5n7XAgoibUDOegCzbB5cHK+c4oGZ5jtK5+K+
 TRFcbwHLnRtV9lfTfacy+dO5oJdjwfzHxhRcI/CkhCH/cU4MoTksPaS0PSoKfvVS2Q8Kg9r5/AE
 4PzgvuwdNE7mBi7VgSg==
X-Proofpoint-GUID: zEkMfBNddkwKiQ8IZQbqkOsU4B9vhBz3
X-Proofpoint-ORIG-GUID: zEkMfBNddkwKiQ8IZQbqkOsU4B9vhBz3
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1dd61a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=e5mUnYsNAAAA:8
 a=VhSX9JCd_iNTrYLwdgYA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXx2KIrkmym2RL
 HUkPQJDQhKrMl6RG7x/Gp838WyTY67aoNpoALkbYM5k79bTiK5tsG7E+2QsnO9vG17RPpaiqEd/
 BnHXJ8X9ojU2l7QGbAa0vJPuIJq0G7o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 06 Nov 2026 15:44:06 +0200, Dmitry Baryshkov wrote:
> The layout of UBWC buffers (DRM_FORMAT_MOD_QCOM_COMPRESSED, V4L2 QC08C
> and QC10C) has never been written down. The V4L2 formats are documented
> as opaque with four or eight planes, the DRM modifier as "macrotiles".
> In practice the video decoders, the GPU and the display controller
> exchange these buffers, so each side has to reverse-engineer the layout
> from the other drivers. Nicolas Dufresne asked for a contract to know
> what the V4L2 plugins have to compute when passing decoded frames to
> DRM.
> 
> [...]

Applied to msm-next, thanks!

[1/8] drm/msm/dpu: fix the comment on the RGB UBWC plane count
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2dd9576944f2
[2/8] drm/msm: separate compressed P010 and P030 (TP10)
      https://gitlab.freedesktop.org/lumag/msm/-/commit/b8b306228301
[3/8] drm/msm: move the UBWC plane size calculation out of DPU
      https://gitlab.freedesktop.org/lumag/msm/-/commit/73cd3af2422d
[4/8] drm/msm: check UBWC framebuffers against their layout
      https://gitlab.freedesktop.org/lumag/msm/-/commit/5bdd4ddf7565

Best regards,
-- 
With best wishes
Dmitry


