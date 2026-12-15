Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350076;
	b=jD8qehbaYAfdUdAGD2kvJbJcdQpLquNB+pBtuGPF0kqYfUe/mQ8VOoQTZeTdfXj5uw/q
	 FkUcg4DJ783D921NYe7VDf6POejYRlSTwU+GYeBjuXCvdBLqJ7ZdIuAI95Usn+Pigxa/Q
	 eJ3WyccEUuhu5F5gVStN8DvYwP0bDgHwzJNIUkw5elTvTJ7oS3jT+3+dgDkYC8CYlEdPD
	 PMIpHV4JlGcRw2FEPx4z4EWT59+9ME+HDluPuAvUSpZykMfEGR/Pt8FH7Wsfyw1Wi16Ep
	 TLEp7lnGUKpx0Q95E2Z8ATR2DX1mJzzt31BzY9YOd2aoO16mPRtXcyA5A8xDhh3wS2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=;
	b=Icru4J4KRw382CvoDD7MXi+MbxQviHzXGtDCAC8Ig6cRiwOJSLJM8xpKFNl4w8IF3qE3
	 wnUqHgPvozOx0okSNOhBnTmDOv/E1F1iRDSWX18BznlW/eCnkImSX12Swjtmq7aI98qQU
	 wc/j91PI2DSG2zeFBXSwOA2IKT862Cxbak1lCtbyCuLem/GxJBQkWMO1sdj1bzrq8amqN
	 hEvY6vyVfLjCWk44ei+mclhHqBULQzfyfHyuLS3h+u/NHsSDf1y6XyKPlo8u2/mG417FK
	 rNTYp2jilDg3chpZ3feBSCH80Y0QILAvM1cDojPMJuJ/gPtOPoP0Tqmajm9Mvt3H0Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F829ocWN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLq9PJJl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAD3606A322
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EAD3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F829ocWN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLq9PJJl
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WJS866884
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:54:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=; b=F829ocWNVTEe1jqS
	9HJPAKQXPqzNER4/fODVwsaEwXEjbqSmEvEYX/+dKV4CcI93rpn8FqJ5MqhSfX9b
	1fi5hdyXyROdNc0DEfoaCnNaaK3CFBA4zcAuBbWPgadcv0QznfUn6yF1DnidXzMv
	kfYA1nw0o/ebB95q+kkPqtkQ1B4UQ/vy5e/9ckp/3sTfihmI5bIjnXv5wanvpovZ
	buKEZJqMVfuGG73JCXBX2hrMAqaIc6gjFNU/srEE93moL79jawLrR2jTiw0oc2I5
	mlThwzi9Mvhr/6htl4JaQKvfGYvY95aY02HwBcnNFDJl/VUafzl/ydg96izadfTh
	0qV1pQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0ape2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:54:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea074cb4fso10965221cf.2
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 07:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350074; x=1797954874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=;
        b=aLq9PJJlGY4li6qviDHPN8zJk1yAzdZf2WpavonZsI0EuQ2SGxGBa0atYLQBrgVrEv
         w/sppcF15wVKmwc6Gy6UAMLuLoXunbCKF+/M4bAmwLcVTCDz7newGnTiuCr+aNnfx0Cy
         pU+PtfITlvBgjYwrzVKIBIzlldo9HFR6IjxYzUcyNrInzjSHlCj21FECTof+6qgAKAkU
         l/Dpt5GpKjbKY4M8jR+V9AIv2MEEnpAvIFa4hlNZz9SeeZ7vL5OIgUaqkZBevB0NjIF/
         rAZ7jholjuCYXU5lcU45DniddzZCnaBtdJR9KwDIwHKkAcZdhpiy79Ea79acl4c4d7rv
         rhcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350074; x=1797954874;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jyy9NObLGNr7kPLSRNH+PrKl/9cHCAHV+ktk5GZz3y8=;
        b=MKal7rsZuNZMW/V9Eme9d0H43S0AFSM7vxkRmTQ8wAaZfpEift8VrwOE3SWJ3Y29br
         XKqoMicoriYSYbCc3yjSLiczk9Uqcro0e4uEcfs8kt7EUEIVrUTQdD+SwmEJ1wpNOHac
         k3dAncRQ+Sn4DO6EIQVgmqXMVoOX4c36KMbgSPlcl4cXGgARp30BWHRmpaoJOfitvqty
         wCeOQAZl3UkxD0rS6oRhbrWcIL010sxc1fFZ34qMwjvllmplpGssdqsRIWAyF7RLvZWA
         RiFs8LyUUYXc0xYNn1x7r9DZXFead2mrAmbWGR2GIP1cRkZNLnjttlPlx3W1sxYkcBgR
         RtmA==
X-Forwarded-Encrypted: i=1; AL+hErFzGLRWOZdheIcI9m0edjKKTboXcej8NuxUlDk/f1swTxlrWBIfK0Z4r2guMcaPZrnBGvdXWl4VgZ4vfA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHCfIQyIFIbGFeMSRy9IZcxmbdOrNpgei9kyR5ZdXp8R3v6B1BU
	kXkWB1MTdLJ4CvYaskkhl/p3t2Z/sv1e46Vr5EB0xySyI2tgmhAb/cj8Lqr3ZWT4X92N64YBXoq
	O+gGAxelt3raJQulOQaE1fr2c1fjz3gTgdh6opxO4kyp0x3Z/KaCGxKLDXrv/Jo+X/Q==
X-Gm-Gg: AZFdTZft7nGUkOnVwffDGI9BbMIM+1whCFlQcNzxaWwgFvdiVHLU4PtKGOGbXQJCLtK
	WC1QHgumTW+24uLP1Z0xhh8tyXi2sIJipTkhS041RzFU8O6p+s6oU4tLg6s73liM6xUDUfrskHo
	lNHoGNT6s2cw1KVNk4tH8Bvd0zrIVGTnxmytwdABBtXunVWv2M4BEVdeYSgaBSq+1hTe5RrVufj
	0ByKbqBwq55ZpU/iWOcCPMyhW4BuiXLDOd1OQRSoD64X6RJszr0xrrg051hOnFYjQMlB4bzZFCD
	jzLusmycixmLLSN52Spi7c9nfOF7jAPVZyXvo0fKz+9/m6nNxHeS0iDUI5Klj5Ewmkuq0acQGIV
	jvQ0mOIIWfS/mUWncnWYfiqLuc2KoCs8BNzVJazts0WfoHkJeiDNYdbedUacZD5Lk1A6vt/Nn2j
	Q6vV4h4Jm1mrtJC/h0yRIkA+eVIwdAZw8xQO07LutQBm/waH8Su0aDAD+to7/MR2prh4OFBPdp
X-Received: by 2002:a05:622a:7b8a:b0:560:2e2e:fd9a with SMTP id d75a77b69052e-5602e2efe48mr42336501cf.49.1797350073795;
        Tue, 15 Dec 2026 07:54:33 -0800 (PST)
X-Received: by 2002:a05:622a:7b8a:b0:560:2e2e:fd9a with SMTP id d75a77b69052e-5602e2efe48mr42335851cf.49.1797350073107;
        Tue, 15 Dec 2026 07:54:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm556400e87.75.2026.12.15.07.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:54:32 -0800 (PST)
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
Subject: Re: (subset) [PATCH v2 0/8] drm/msm, media: define the UBWC buffer layout
Date: Tue, 15 Dec 2026 17:54:29 +0200
Message-ID: <179735004975.27374.15240727808991324667.b4-ty@b4>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX6enKxEEqCMgt
 8o2eGh8hNfajDVBuewIg6BjP+zP0ALY4y+FMI3Qx/kODjIslHsSVQEPhyVFoDGAxAb7r8tTGhLA
 Tjm+FCSjgQXv9cessgkILh83KQjW0Zo60DZzzz+mCggbtLdkiKgL8PZ2xHLtIApKWoy70IbQ6Lc
 cHDHMTas8rTgR8dzQY1q+TETCTHtsChvDxRWQygVD39f/ILdh4pCsQxuxvDQWQQdD8UxNv+xjCt
 l9Dd8aQF9ZDH4g17OQtVvrEbqBNM9GKUGXTkyen/DuTRdWpv6KfzHmOEpvIr6izYMJKCFGM2AhJ
 HbX6Z73yRSBYTHNTbWPenNGRGVBhcANx7cvuwxKqYxSlFyEsHf0YAScHr4bp2gZHDZaN4ORg8hb
 hYxr8na/VRhoXpY5VpW48s9PlO5JPryuw1VDAmC7HYiMAsp2YSmMnOYChI+ycGyA8TC8GdZ2oVO
 bVtnQp1PGjus6NjdqbA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2162ba cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=0ZTk9OPTGWwGhhKpy7gA:9
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX0z+GsFVBmaZN
 3g5wQQyiUiXzBV215aIvSAWeKrOtICrbrOBNhpFtj4QTdR++K0GdGB07wRlQrSBU5thA+9BNtpE
 YQ0Rjrg2AwO2UJJlTVthelfBTyAK+0Y=
X-Proofpoint-ORIG-GUID: A0zlaS0VfXvxATHJnBEXiREWMSaaaty0
X-Proofpoint-GUID: A0zlaS0VfXvxATHJnBEXiREWMSaaaty0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150063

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

Applied to drm-misc-next, thanks!

[5/8] drm/fourcc: describe the Qualcomm UBWC layout
      commit: 6362d9ef102b9333a5089f4ce2df928318817ad3

Best regards,
-- 
With best wishes
Dmitry

