Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436148;
	b=wTLnBVYnm6RB+xfJP3FMae7Y/XhbWH20XKYuKo406+IYRpMR/d9TBtQ+sXHpqLBaAuTz
	 HUP7nwnbUfGu+Hwq/A72ZoiXgH7sh2Rp1p6LZLlyA/nN44M66EbE2x1cLRUB+ZTiWAhPY
	 WAIbesSQKjx3diaEgDQkfgOLQOZJelOYKkmtPubEmEOWFkNClblQ8H779PXwL4SLXdwzm
	 TVsvjYUKlrYDXanZ1eUMJPs20MRFl6hFLZj1LCVXyz4vBU6XMPn3rVeufzPfwc2bGQLlB
	 Nu8iJNTREHiIGEOFtPl6BTuUmF9pdhVdIVtka3e9bDzALAoGJ63hkEPIu3D5Wg+NYZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436148;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Cqswp7es6LmfwJm0/8PgjI2sZh8972b4mov1VN4B1nQ=;
	b=IcpZly80Yek55NVl0j6LRneEgnD3BmDfrU5Fw7PXAMzTAZx2rLVjLkk2LUoOWSihP2Wy
	 8/UseuJXumz3tPPsWdTa9YYTXdgYbLTjzreILQiEW7dbo5KmdmTY+Vs9kH77NPavcFDlE
	 trOT77Z0NkzxIrW6A5xlJh0HcOj9mHemOvh+bmu0xMLCVtCtIJ5OTKDu+87Uu2CTb/9xC
	 0N783gq6WjZIajIDqcFNLgDtKixG77r7oIFbmvjI1jbhuBlNHWR7zMXg1Xe7oVKZiAd5H
	 ufeBFhRHwwXu/9ApuK5lrT2rzXm7MB7dJ0uJlQIS/0ZdW2FdHtCw51CrrMbjt8c/WQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtWUfvEk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UoGMPeZX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DC4606A685
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DC4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtWUfvEk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UoGMPeZX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p3UH106378
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:35:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Cqswp7es6LmfwJm0/8PgjI2sZh8972b4mov1VN4B1nQ=; b=LtWUfvEkU+MjQ/e4
	+fXn1XFXLhyV+jcSMIHmKiBss2hxPE86MHYaBpo5m8aqbF4GFewepEsTP5idHCWn
	1R9JNB2y73CJOScb8/QU5Rp6dl7rHBkEc3aQ/uW+locSud+jdvmjMjwgP3O5OYKL
	1YGZXRSmJQPE//bjfYL1uW97aapxc2dr2xYlTCpNsdvHrLhUOFwlUSJG1Q9wTHX0
	qz5RpDMhLHtQB+vR7x2ghufDoTm7i/NeVJ/lH3jT8LalUaxPyxdMCsapEm17Nvcb
	N57FmbB6+PgnIHqcxsRqGgqiosWOiuZZPuYsmSrg28C/3axKHf1qToBOb2yZeMyq
	ZHKkzA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp48y4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:35:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb8eb1aac5so3232278a91.0
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436145; x=1799040945; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cqswp7es6LmfwJm0/8PgjI2sZh8972b4mov1VN4B1nQ=;
        b=UoGMPeZX9OshKM2ACzDRRApTrK4Y20+eADZVxjzA73ntGoYmUiiAukKLSpXrgkB30o
         DUCMfS1klAbXqM7aCQ0Tg5LZdvDQ33CgLYyrvvAY7YF1bB3aSE3L/uHQRH9dvmR6jwrK
         D4iJk5zFQMs7SaiEHYMUDcytDFMAfi2d20Qi3Vbfb/WoB8pnYaVfxnWJjqVv6Fr+B0rK
         GRDR9FxklTIGWZg2EeeP156I5ge8T0wvclR4VOevPVc85iNhUMlmOOQqrgappK+ULpCu
         8ry+oXwf8fPOkEo/OcVMINSX0QU21J5apA2Ps96/+JS2sWj8ZtQi6vJTj3UIzWsmBkpZ
         Qfjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436145; x=1799040945;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cqswp7es6LmfwJm0/8PgjI2sZh8972b4mov1VN4B1nQ=;
        b=vB7naNdeoJK5Icy0W4BdvUAxewPDc3Ui6cdkxLqD/inHbfQxb65r743L6xnhgNphIY
         vDVlACWbAvpoTw8EhPSIzmf5bSTQUR5EajeqFaKK1MezK0BdHf9rMPJM4am4EPyQ+lI0
         rSQ8Cduraca00HsIWKjM9snVWgTaT7boNUCRUVT8DD8EI72tMu3TMcYPYwMirtpXGFIG
         klJuv/+mpz7pqbzGLutGhzQ2f3Y+87UuPFFsn3jDKBG2+pKTQAiSTzjsLjUwCbOvG/0i
         SrRpFCmA8E6I+oPCLomrlCcxWE8dcm2fZnLRBP2CAq+/V0JDxHaaBpnedIaC4WuidwQX
         yAQw==
X-Forwarded-Encrypted: i=1; AL+hErHxEjd76wTsO+vR750zjetrIHEbIYoA7T2qEQfAnwI94uHQig8OHlaE4gWsTwBbC9RE7qvz4jy8kXro1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHNEOD88hviowTIKPT3RCu4/MohzjwaSQC/78CqmY5oMXNfADex
	OiW5NRmoCfbd5DSZkTk24uVLBGUKbZ1FrZsVIUyHc4aBlx1CKdXaLwP3skoM7xRN2etuapCIxKW
	suPYjGvBpVLOw+bg2Q9Ak5wUkPtDPooYZdqhVDZIAMcEL0r1DyQrbeQsINeLRcA0x5A==
X-Gm-Gg: AZFdTZd3bLErSaoszLG1eRhtLZWEE1vfuC98ZPlyx9GqbjFqeRlXxJUeW0ohX9GFZQO
	grkW5O/QpAy89c1xbdkmCmpjAXwQsGv7tX+Z0QrCbUDH4Ph6BAvGlVnWqB817Ki71tPhzDASP9j
	0Q+Wgi9Hw1a019AIOXEHvYMsolAwq4Xf4hLPS8bqQMxOXkyJydjQBcpKSjc2ksNYOie3q7xjD/x
	rAorZwsAGZ9WKrv/MX6kGVCmP8r5gq+PoHcBnT1+9kcPfQZ6xGXM/+K/fYxffb39n5v1g3pjy1h
	8oFXECiUJ2v7HQDSyRMOR2xE0FgQCkv/Tqw14G9ijxz9ok7/Iv+/6Tof6ASCpnSwV6Hzo8oLHY+
	rVtZ3mSqAV3tEqVxn58QpXEwQ9wUwFbqnxHjLx5bTOjNW7YlOZ+z8DPeBGsooxR9uKnA/kWY3tj
	l8h2u/4aqKwH0vPSw=
X-Received: by 2002:a17:90b:2fcd:b0:3bb:6738:2f88 with SMTP id 98e67ed59e1d1-3bbbb7ccd73mr15425023a91.36.1798436144878;
        Sun, 27 Dec 2026 21:35:44 -0800 (PST)
X-Received: by 2002:a17:90b:2fcd:b0:3bb:6738:2f88 with SMTP id 98e67ed59e1d1-3bbbb7ccd73mr15424972a91.36.1798436144251;
        Sun, 27 Dec 2026 21:35:44 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:35:43 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:33 +0530
Subject: [PATCH v5 02/26] accel/qda: Add initial QDA DRM accelerator driver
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-2-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
In-Reply-To: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        krzk@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, rob.clark@oss.qualcomm.com,
        lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Daniel Pereira <danielmaraboo@gmail.com>,
        Tomeu Vizoso <tomeu@tomeuvizoso.net>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=14941;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=t8mb9bMlcUoO1tqaF56BLWbBUkEr6AWRs942ASvIlPc=;
 b=PCNJPLfQn785bOM4YqAQafapdGAXTSrg8jDGknU97LfKBoBAusm6y0JWCSHDlG6T+QXF8GyYM
 /sqXTvMHi9+D3YuC4YIT9hM4h5wrkQKQD3cqXe/1k9dqu4crdpMeIz/
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: 5TjkQQ3PP4ZVgBRBtjd8ccQosS-eV9Me
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX0e+qycdZAO49
 7jK0/N6u9GC31rDH/g7myRPjNHwSMfpby0jZsxkkT9UM3+2AA/80LNh5a5w+mdKlNy/86Yx59aY
 fy1tEIUDhXwH1yC9iMW/hvq6WRCQ7cWC7hsSxytL/ZzxHJ5B620521YbbaDAHAQDCZc3dtj9ZkG
 0kFzu91+/eWn+yrJvQBKXOplr02KziZd3nPmtXfDnMmrkn8425dgWC/6uMWh33GToE/eSUMmTLt
 7ySiJxhwlGphZugcZXdVveEBqP+hbX/bONl5Cb/2kgvbtvgTpRNEl6R3q4m/fit7WOkeGxQ0sJl
 ABgRtzihazdYXbEbnER5YXcSGkl3EwBBQqo9gYN5A/tCowUVyi6M/t4CUDKcuwgWZHid8t58wOo
 RhM4T43wjU5WNdZsKNiMuyREuGF2M37VUPRcHwyqTdoQCRp3KzjOOE3afMp+jdVQO0gTAqYeh4E
 xGdsBDfjVd7VCt/WC9g==
X-Proofpoint-GUID: 5TjkQQ3PP4ZVgBRBtjd8ccQosS-eV9Me
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b31f532 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=4uHPBfjP7Ck4_JyvzJ0A:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX9zRG4pT197Ah
 ikTbwESz0gSjHxIjMkB5k0tDEpTeZ1jYIXchgzmHnHXwvD4bvrDn7rZYQKByB8oqMSS3+rHy7yE
 TylS5K+6S1SXYIb9bYis+QA5VdWiF6I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Qualcomm SoCs offload work to Hexagon DSPs today through
drivers/misc/fastrpc.c, a misc character device driver written before
the DRM accel subsystem existed. QDA is a new driver for the same
hardware, built around GEM and DMA-BUF instead of the ad hoc buffer
tracking the legacy driver has to do on its own, and exposed through
/dev/accel/accelN like other compute accelerators.

This patch lays the skeleton: a drm_driver with DRIVER_COMPUTE_ACCEL,
per-session state that later patches share between the native UAPI and
the legacy compatibility shim, and an rpmsg binding that brings the
device up when the DSP's RPMsg channel appears. The DSP domain name
comes from the "label" property already used on this node, since that
is how the platform identifies which Hexagon instance a given channel
talks to.

Both compatibles the binding defines are matched, so the driver probes
on every platform the legacy driver supports. The glymur, hawi, maili
and nord nodes name "qcom,kaanapali-fastrpc" as their fallback
compatible and so are matched by that entry. The DSP parameters that
differ between these platforms - the stream ID position in a
DSP-visible address, the DMA address width, and whether the firmware
supports invoke completion polling - are added as match data together
with the code that uses them, since the values are only meaningful
next to it.

The rpmsg binding targets the same compatibles that
drivers/misc/fastrpc.c binds to, because both drivers talk to the same
physical DSP behind the same RPMsg channel. Two rpmsg_drivers cannot
share a device, and driver_register() refuses two drivers with the same
name on one bus, so drivers/misc/Kconfig now makes QCOM_FASTRPC depend
on DRM_ACCEL_QDA=n: a given kernel build contains one or the other. The
dependency is written against the symbol rather than as "!DRM_ACCEL_QDA"
because tristate negation yields m for m, which would still allow both
to be built as modules. It is expressed on the legacy symbol so that
enabling QDA is what turns fastrpc off, rather than the reverse.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 MAINTAINERS                   |   1 +
 drivers/accel/Kconfig         |   1 +
 drivers/accel/Makefile        |   3 +-
 drivers/accel/qda/Kconfig     |  27 ++++++++++
 drivers/accel/qda/Makefile    |  10 ++++
 drivers/accel/qda/qda_drv.c   |  84 +++++++++++++++++++++++++++++
 drivers/accel/qda/qda_drv.h   |  96 +++++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_rpmsg.c | 122 ++++++++++++++++++++++++++++++++++++++++++
 drivers/misc/Kconfig          |   1 +
 9 files changed, 344 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 16b8b12ba3f4..2e0df402e9cd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23510,6 +23510,7 @@ L:	dri-devel@lists.freedesktop.org
 S:	Supported
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
 F:	Documentation/accel/qda/
+F:	drivers/accel/qda/
 
 QUALCOMM EMAC GIGABIT ETHERNET DRIVER
 M:	Timur Tabi <timur@kernel.org>
diff --git a/drivers/accel/Kconfig b/drivers/accel/Kconfig
index bdf48ccafcf2..74ac0f71bc9d 100644
--- a/drivers/accel/Kconfig
+++ b/drivers/accel/Kconfig
@@ -29,6 +29,7 @@ source "drivers/accel/ethosu/Kconfig"
 source "drivers/accel/habanalabs/Kconfig"
 source "drivers/accel/ivpu/Kconfig"
 source "drivers/accel/qaic/Kconfig"
+source "drivers/accel/qda/Kconfig"
 source "drivers/accel/rocket/Kconfig"
 
 endif
diff --git a/drivers/accel/Makefile b/drivers/accel/Makefile
index 1d3a7251b950..17686a592900 100644
--- a/drivers/accel/Makefile
+++ b/drivers/accel/Makefile
@@ -5,4 +5,5 @@ obj-$(CONFIG_DRM_ACCEL_ARM_ETHOSU)	+= ethosu/
 obj-$(CONFIG_DRM_ACCEL_HABANALABS)	+= habanalabs/
 obj-$(CONFIG_DRM_ACCEL_IVPU)		+= ivpu/
 obj-$(CONFIG_DRM_ACCEL_QAIC)		+= qaic/
-obj-$(CONFIG_DRM_ACCEL_ROCKET)		+= rocket/
\ No newline at end of file
+obj-$(CONFIG_DRM_ACCEL_QDA)		+= qda/
+obj-$(CONFIG_DRM_ACCEL_ROCKET)		+= rocket/
diff --git a/drivers/accel/qda/Kconfig b/drivers/accel/qda/Kconfig
new file mode 100644
index 000000000000..0a124cad04f2
--- /dev/null
+++ b/drivers/accel/qda/Kconfig
@@ -0,0 +1,27 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Qualcomm DSP accelerator driver
+#
+
+config DRM_ACCEL_QDA
+	tristate "Qualcomm DSP accelerator"
+	depends on DRM_ACCEL
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on RPMSG
+	help
+	  Enables the DRM-based accelerator driver for Qualcomm's Hexagon DSPs.
+	  This driver provides a standardized interface for offloading computational
+	  tasks to the DSP, including audio processing, sensor offload, computer
+	  vision, and AI inference workloads.
+
+	  The driver implements the FastRPC protocol for communication between
+	  the application processor and the DSP domains described by the
+	  qcom,fastrpc devicetree binding. It integrates with the Linux kernel's
+	  Compute Accelerators subsystem (drivers/accel/) and is intended to
+	  replace the FastRPC driver in drivers/misc/. Both drivers bind the same
+	  devicetree nodes, so only one of them can be built.
+
+	  If unsure, say N.
+
+	  To compile this driver as a module, choose M here: the
+	  module will be called qda.
diff --git a/drivers/accel/qda/Makefile b/drivers/accel/qda/Makefile
new file mode 100644
index 000000000000..dbe809067a8b
--- /dev/null
+++ b/drivers/accel/qda/Makefile
@@ -0,0 +1,10 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Makefile for Qualcomm DSP accelerator driver
+#
+
+obj-$(CONFIG_DRM_ACCEL_QDA)	:= qda.o
+
+qda-y := \
+	qda_drv.o \
+	qda_rpmsg.o
diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
new file mode 100644
index 000000000000..f4430332ff6e
--- /dev/null
+++ b/drivers/accel/qda/qda_drv.c
@@ -0,0 +1,84 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#include <linux/module.h>
+#include <linux/slab.h>
+#include <drm/drm_accel.h>
+#include <drm/drm_drv.h>
+#include <drm/drm_file.h>
+#include <drm/drm_gem.h>
+#include <drm/drm_ioctl.h>
+#include <drm/drm_print.h>
+
+#include "qda_drv.h"
+
+static struct qda_session *qda_session_alloc(struct qda_dev *qdev)
+{
+	struct qda_session *session;
+
+	session = kzalloc_obj(*session);
+	if (!session)
+		return ERR_PTR(-ENOMEM);
+
+	session->qda_dev = qdev;
+
+	return session;
+}
+
+static int qda_open(struct drm_device *dev, struct drm_file *file)
+{
+	struct qda_dev *qdev = qda_dev_from_drm(dev);
+	struct qda_session *session;
+
+	session = qda_session_alloc(qdev);
+	if (IS_ERR(session))
+		return PTR_ERR(session);
+
+	session->file = file;
+	file->driver_priv = session;
+
+	return 0;
+}
+
+static void qda_postclose(struct drm_device *dev, struct drm_file *file)
+{
+	struct qda_session *session = file->driver_priv;
+
+	kfree(session);
+}
+
+DEFINE_DRM_ACCEL_FOPS(qda_accel_fops);
+
+static const struct drm_driver qda_drm_driver = {
+	.driver_features = DRIVER_COMPUTE_ACCEL,
+	.fops = &qda_accel_fops,
+	.open = qda_open,
+	.postclose = qda_postclose,
+	.name = QDA_DRIVER_NAME,
+	.desc = "Qualcomm DSP Accelerator Driver",
+};
+
+struct qda_dev *qda_alloc_device(struct device *dev)
+{
+	struct qda_dev *qdev;
+
+	qdev = devm_drm_dev_alloc(dev, &qda_drm_driver, struct qda_dev, drm_dev);
+	if (IS_ERR(qdev))
+		return ERR_CAST(qdev);
+
+	return qdev;
+}
+
+int qda_register_device(struct qda_dev *qdev)
+{
+	int ret;
+
+	ret = drm_dev_register(&qdev->drm_dev, 0);
+	if (ret)
+		drm_err(&qdev->drm_dev, "Failed to register DRM device: %d\n", ret);
+
+	return ret;
+}
+
+MODULE_AUTHOR("Qualcomm AI Infra Team");
+MODULE_DESCRIPTION("Qualcomm DSP Accelerator Driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
new file mode 100644
index 000000000000..c38d9849bb2f
--- /dev/null
+++ b/drivers/accel/qda/qda_drv.h
@@ -0,0 +1,96 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QDA_DRV_H__
+#define __QDA_DRV_H__
+
+#include <linux/device.h>
+#include <linux/rpmsg.h>
+#include <linux/types.h>
+#include <drm/drm_device.h>
+#include <drm/drm_drv.h>
+#include <drm/drm_file.h>
+
+/* Driver identification */
+#define QDA_DRIVER_NAME "qda"
+
+/**
+ * enum qda_domain - DSP domain an rpmsg channel reaches
+ * @QDA_DOMAIN_ADSP: Audio DSP
+ * @QDA_DOMAIN_MDSP: Modem DSP
+ * @QDA_DOMAIN_SDSP: Sensors DSP
+ * @QDA_DOMAIN_CDSP: Compute DSP
+ * @QDA_DOMAIN_GDSP: General purpose DSP
+ *
+ * Behaviour differs per domain in a few places, such as the DMA address
+ * width of the context banks and whether unsigned protection domains are
+ * supported. The compatible cannot express this: it names the SoC, and
+ * every DSP on that SoC shares it. The domain is therefore resolved in the
+ * probe, once, and the rest of the driver compares against these values.
+ */
+enum qda_domain {
+	QDA_DOMAIN_ADSP,
+	QDA_DOMAIN_MDSP,
+	QDA_DOMAIN_SDSP,
+	QDA_DOMAIN_CDSP,
+	QDA_DOMAIN_GDSP,
+};
+
+/**
+ * struct qda_session - Per-open-file private data
+ *
+ * Allocated in qda_open() and stored in drm_file::driver_priv.
+ */
+struct qda_session {
+	/** @qda_dev: Back-pointer to device structure */
+	struct qda_dev *qda_dev;
+	/** @file: The drm_file this session belongs to */
+	struct drm_file *file;
+};
+
+/**
+ * struct qda_dev - Main device structure for QDA driver
+ *
+ * The DRM device is embedded as the first member so that container_of()
+ * can recover the qda_dev from any drm_device pointer.
+ */
+struct qda_dev {
+	/** @drm_dev: Embedded DRM device; recover via qda_dev_from_drm() */
+	struct drm_device drm_dev;
+	/** @rpdev: RPMsg device for communication with the remote processor */
+	struct rpmsg_device *rpdev;
+	/** @dev: Underlying Linux device */
+	struct device *dev;
+	/**
+	 * @dsp_name: Name of the DSP domain, as given by @label
+	 *
+	 * Kept verbatim, instance number included, because user space
+	 * matches a node to a DSP by this exact string and the legacy shim
+	 * names its device nodes after it. Driver behaviour keys on
+	 * @domain instead, so the DTB value is interpreted in one place.
+	 */
+	const char *dsp_name;
+	/** @domain: Domain @dsp_name names */
+	enum qda_domain domain;
+};
+
+/**
+ * qda_dev_from_drm - Recover qda_dev from an embedded drm_device pointer
+ * @dev: Pointer to the embedded drm_device
+ *
+ * Return: Pointer to the enclosing qda_dev.
+ */
+static inline struct qda_dev *qda_dev_from_drm(struct drm_device *dev)
+{
+	return container_of(dev, struct qda_dev, drm_dev);
+}
+
+/* Device allocation (uses devm_drm_dev_alloc internally) */
+struct qda_dev *qda_alloc_device(struct device *dev);
+
+/* Core device lifecycle */
+int qda_register_device(struct qda_dev *qdev);
+
+#endif /* __QDA_DRV_H__ */
diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
new file mode 100644
index 000000000000..5407f9954e16
--- /dev/null
+++ b/drivers/accel/qda/qda_rpmsg.c
@@ -0,0 +1,122 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#include <linux/array_size.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/rpmsg.h>
+#include <linux/string.h>
+#include <drm/drm_print.h>
+
+#include "qda_drv.h"
+
+static const struct of_device_id qda_rpmsg_of_match[] = {
+	{ .compatible = "qcom,kaanapali-fastrpc" },
+	{ .compatible = "qcom,fastrpc" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, qda_rpmsg_of_match);
+
+/*
+ * The only place the @label value is interpreted. The trailing instance
+ * number of names such as "cdsp1" distinguishes channels for user space,
+ * not domains, so only the prefix is matched here.
+ */
+static int qda_rpmsg_resolve_domain(const char *name, enum qda_domain *domain)
+{
+	static const struct {
+		const char *prefix;
+		enum qda_domain domain;
+	} domains[] = {
+		{ "adsp", QDA_DOMAIN_ADSP },
+		{ "mdsp", QDA_DOMAIN_MDSP },
+		{ "sdsp", QDA_DOMAIN_SDSP },
+		{ "cdsp", QDA_DOMAIN_CDSP },
+		{ "gdsp", QDA_DOMAIN_GDSP },
+	};
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(domains); i++) {
+		if (!strncmp(name, domains[i].prefix, 4)) {
+			*domain = domains[i].domain;
+			return 0;
+		}
+	}
+
+	return -EINVAL;
+}
+
+static struct qda_dev *qda_rpmsg_alloc_and_init_qdev(struct rpmsg_device *rpdev)
+{
+	struct qda_dev *qdev;
+
+	qdev = qda_alloc_device(&rpdev->dev);
+	if (IS_ERR(qdev))
+		return qdev;
+
+	qdev->dev = &rpdev->dev;
+	qdev->rpdev = rpdev;
+	dev_set_drvdata(&rpdev->dev, qdev);
+
+	return qdev;
+}
+
+/*
+ * Registering a callback is what makes the rpmsg core create the endpoint
+ * for this channel in rpmsg_dev_probe(), which the driver needs in order to
+ * reach the DSP at all, so the callback is registered from the start and
+ * drops the messages it has no use for.
+ */
+static int qda_rpmsg_cb(struct rpmsg_device *rpdev, void *data, int len,
+			void *priv, u32 src)
+{
+	return 0;
+}
+
+static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
+{
+	struct qda_dev *qdev = dev_get_drvdata(&rpdev->dev);
+
+	/*
+	 * Unplug before clearing @rpdev, so that nothing can observe the
+	 * transport going away: the unplug stops new users from entering the
+	 * driver and waits for the ones already inside it to leave.
+	 */
+	drm_dev_unplug(&qdev->drm_dev);
+	qdev->rpdev = NULL;
+}
+
+static int qda_rpmsg_probe(struct rpmsg_device *rpdev)
+{
+	struct qda_dev *qdev;
+	int ret;
+
+	qdev = qda_rpmsg_alloc_and_init_qdev(rpdev);
+	if (IS_ERR(qdev))
+		return PTR_ERR(qdev);
+
+	ret = of_property_read_string(rpdev->dev.of_node, "label", &qdev->dsp_name);
+	if (ret) {
+		dev_err(&rpdev->dev, "Missing 'label' property in DT node: %d\n", ret);
+		return ret;
+	}
+
+	ret = qda_rpmsg_resolve_domain(qdev->dsp_name, &qdev->domain);
+	if (ret) {
+		dev_err(&rpdev->dev, "Unsupported DSP domain '%s'\n", qdev->dsp_name);
+		return ret;
+	}
+
+	return qda_register_device(qdev);
+}
+
+static struct rpmsg_driver qda_rpmsg_driver = {
+	.probe = qda_rpmsg_probe,
+	.remove = qda_rpmsg_remove,
+	.callback = qda_rpmsg_cb,
+	.drv = {
+		.name = QDA_DRIVER_NAME,
+		.of_match_table = qda_rpmsg_of_match,
+	},
+};
+
+module_rpmsg_driver(qda_rpmsg_driver);
diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index 61eeca556c0f..054d6f030e7b 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -269,6 +269,7 @@ config QCOM_FASTRPC
 	tristate "Qualcomm FastRPC"
 	depends on ARCH_QCOM || COMPILE_TEST
 	depends on RPMSG
+	depends on DRM_ACCEL_QDA=n
 	select DMA_SHARED_BUFFER
 	select QCOM_SCM
 	help

-- 
2.34.1

