Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602938;
	b=ArD+dwrrR/h0g0bl9xCeX/Wva2XifzyQRf7w8EjXb8YI1daVG0C24lypi/c/sgY9e1s+
	 +7KMeT2v64qthbWzwVv4spYb8PPp4sL0VtrSh4c7iSvNpYNlJtZFNitYO/q3knnxd+hwJ
	 KXzkOtV225+1VkTpDSVTGTayHHllmZBlWMR94ZtvKz2hBCBkukmcsUeTTtByWJqU+Ub7B
	 MpExRFXUA44wCGoGm87hXrCa9CJAyRSDhTHAnUX61w2v5B0dlFfzDS8QfOL6JharYARCh
	 nO93l8bxNTqOMV46TTBL6kROoSu70dUTpWG9TFLRfx0Um2KShJPADFGBrHqF3Y2yp9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=;
	b=2DeZdGKf8pnZqGo2Jz4g2ma7k0iJ5qMLkoQzicN4GHPjZj7o4TAMB4LpyTTbVcWJQG99
	 UV1iYEJWE9v2o2XhCP2YOT08ua1uu5g9PSW2iYszjjQbsDAz68y3NIOUUh0nrpEUAy1hC
	 fT6baLTYEapIwZ3UH9DagKWjL4fcWk2nZVEkCOIe5j6t49ArPL+ohXODDkGMy0/TrCehA
	 aLIHOdQtpAr6DgRCMNbSiKBpsQlITlQNPR5XTethFg0RF7NPNyzLWnorrh2qTHVM58pnk
	 GcmHhGhEMy+E/JYFoxgStkKtVeCXbUUxS6hdvjadb3rK6VxmYPRcHnQK2qgUDYev1Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SwPuMxGP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPIR+cY0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619F9606A32E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 619F9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SwPuMxGP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPIR+cY0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfnvE471605
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:08:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=; b=SwPuMxGPRkB5OXZX
	NDul2gQM7nCDcZIjXY2kYo3hupGFzn12283Bw1NVfL1UxRsuX8hBRLG55WDEUNiK
	VYpnSZSrdAkXrbZ6RQUH2YjALBVL28YIpV8ZefuSsARXdDgm0l+6RV6uPUIkGmMb
	SFAvoiaWAls29ger5ovN6sXY/R5gwkVKmF/0xn91UuSR0EooAk4FfhQQavJMjw7d
	ok9KztDQfcynR0N3LGBpQB7Bo1LFhLefNcoG+xrOn4etlUjawVXOX4FvYsLqpFym
	RBY9OoRpwUK56vcbpZREXu047VNvWl1pBAkcu6tkj7GX+xcaFaUVUMemU0BkY/5E
	dnW4bw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpaa6w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:08:57 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99f22dec700so35779241.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 06:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602937; x=1798207737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=;
        b=MPIR+cY0K2eS/lUsIVMmik8DwAAB5G9RsSqD+HaAXK0fgwVICZKxv/Qg+S431Gj+eB
         0qYGdrNdnK8M8bYm/SUSsgt/LoyleQKYovdmSefz7vvXQLNqg0uHvk4s3U4wRTRed9z/
         1jJyeDUZ2Ht/bW6Dxr+JhD7ixaIlun6L5pJcNqGDw/Xp/WGY0uyZgKGGDjqPyaR5RUWx
         Zu/3Rihr18zmbPrlGiR8l4y0lDRjRff8jscrS5QOrvULw6g3+PtPaIDHvBIPePzTNpee
         8zYkbQTJtj4hsGvvawQ8PQQD3GAztjwkvjm6ygoV5TqrRM6bTyjre1SDxur/PLQpm6NQ
         7OOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602937; x=1798207737;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=;
        b=manwFgM/YSak+fvQyhEZ972X3e/P9UsUsFamyKYHRcmOCsrrUh9D95mvLGtSqjdQq8
         lYmF5sZm0icv3eKTBdJYhbhR3nUkCDrr3IhKdEDmAK06aSJ3nkfY9nQJ3hB5CQ/VkQHE
         LplIOvcrhrNfZ0bdMB7Zp7isqIhUXYyS3pmfLjFC9KpLsEtZPAjB9ZnC8Mirth8tZmbV
         zrhG7N60DJwYBhvI+c5GJWsBKn/yeObB7MKWmB1uBL56Ft+rrGJzZhD7C7v/71bpuaxL
         F+OO/oOHFWDMZ9KszA7OgEAvzw9v6+3/X5vklywoHnLdfNVA/zDVgABqN6MOrsvkyDH8
         ceHg==
X-Forwarded-Encrypted: i=1; AL+hErHeRRrIT98RgJhv+1i57yYWH2I/fGmyFuZwA87S3H0E55bN5fl3l4ZLPMda3wl6D8lDQUAeqLhqIzwDxw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGcVKk3rdgx18wroptmDQr5Ya4iHW5D66FydAq62MJu9ko2XEJL
	1ynZMJqm7uq7bWdGdC9wv+JVzzOc5Q8jyAJVE/KxXf46YtHMTZN4pROEd4UK3A3qDt5iQq2ReIQ
	oQ/e8z+md1diMO+2wByOWHMzj/weQILpFKN++MOsue0Fl3hIfpQIxjnLJ4YXwfiCEFw==
X-Gm-Gg: AZFdTZf9dte36LoI4qqFkLCYLz6L+H8bX9bW7f0Vr0HRlpQjkM4yyBihKhpEGzjUIUS
	sCzFxBX7zPYir3pebxw4hok/sw0i1HUwgcVsyGYVm8zapF/Gmn7LWXJCiITHY1D2u1ZbEANb+d4
	QhI3InNs08wn5FYJMaoxeObmLHEjQ0zib6B/jRXbaXZv17o4FK5/U5mxfrSGxbRsQhxBG8ajdfq
	8k9VyVbYpKKkdshcIS2JbeRTzjK+gRdlZ9KPfA1XYrk1tYAUUOIhBypiTETFH+paz/GMXAqz8vx
	1989JfB0MMztM65lGcQiAlkujlYRnB+aEKYZwlipTwgLliYrBsgR7UpCGsQCdRuEts2/1MmKgA1
	b2woOIddtVIjLn99JKwE9xNtLfgXbST4nORcmbZdL1ZM85//ehJ10sytr+F8IHaVOiXPLyYfoa0
	EfXRXe5A==
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2936513e0c.0.1797602936564;
        Fri, 18 Dec 2026 06:08:56 -0800 (PST)
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2936432e0c.0.1797602936006;
        Fri, 18 Dec 2026 06:08:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm18159766b.37.2026.12.18.06.08.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:08:55 -0800 (PST)
Message-ID: <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:08:52 +0100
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
Subject: Re: [PATCH 0/8] media: add CI for V4L2 M2M decoders
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX9snoilaIvIAF
 tQazOj+iDqX86oGdAV5ZQ6nkQg6OMUILkUPJd6YiH4Lu2fANq9xB9hvtp6H6C6oPgmWkd17m5fL
 vmXoeplsLSBBohB5glkkLQXiEGytncc=
X-Proofpoint-GUID: tuGQU4ij0yQ6KioifJ40QemPAYzd37LY
X-Proofpoint-ORIG-GUID: tuGQU4ij0yQ6KioifJ40QemPAYzd37LY
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b253e79 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=e5mUnYsNAAAA:8 a=e54U24X_J-Gu5ZCBGYAA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX+K5A8oR4wE+e
 Enx9JcxkGEqF2rIIqZ8cx6GpvBq79UmQaslKLH3GxcXzkbQwRVu8DlIDkDNc6WoHPFnpCkfPLty
 +5eAKs64SZj42NqChdpliOznTnGmQ6JyoC7kFWHazdChU7ThNj2wY9KmAclRRrKLsa9wI5gGE3b
 BHTERaX5GsRRBkkzWLB/YPASFiwwLJsEOAZ5hoJF0Zetj5e/ttheZ+Y4cS19o/tJQlNxKPCjCsC
 7omWKpywr6rggnF1J1FH1uLhDACDMkvEVWZV83usY53SNh7A0NDbQpNMb/x7Q1Z6/8747nzSE5f
 QONfDGqoMDqAuKaOy0GBOtENaoi3XTIjaq1VvZjXGq2+Vm+98/mEPZJGYTSYTZR505dCeaJngBu
 bn/rajpbl8EXwV6o2go8g7uwRpupwbSg3rOuNvR1L01rDZ4w+UAF6BNicchitH4JlmcOa7ksdvd
 Lv4w+rPuJQa5q9DKs9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056

On 12/18/26 3:04 PM, Dmitry Baryshkov wrote:
> V4L2 M2M decoder drivers have no automated testing on real hardware, so
> their regressions are found by hand, if at all. DRM has been running IGT
> on boards in the freedesktop.org farms for a while through
> drivers/gpu/drm/ci. This series does the same for the media decoders: it
> adds drivers/media/ci, which builds the kernel, boots it on boards in the
> Collabora, Qualcomm and CI-tron farms and runs the fluster conformance
> suites through GStreamer and FFmpeg, with deqp-runner comparing the
> results against expectations kept in the tree.
> 
> Each stateful decoder has two jobs, one for GStreamer and one for FFmpeg.
> Both fail the pipeline on an unexpected result, a firmware crash or an
> IOMMU fault, except for FFmpeg on db410c, db820c and sc7180: there the
> firmware crashes at random or too many results still change from run to
> run. Stateless decoders only run through GStreamer.

This is amazing, thanks for pursuing it!

Konrad
