Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436158;
	b=AO5mSP6cocYx7MpwyvmlTniWjze+ND2D7psUqp2Wp2geg/FuZFJqlgpGXERHkd8baA1Y
	 nyiWRCVazG7tf/LG3Q88qQFD/aSHkoyigd3ZzJE+2W3sFt1a3puWt6inB4j7aAHoyAMA3
	 qIQXtoT4lgvXzsqsp+880UxHBg2L5gJDYQWgH72xMSflc/Imwa5rzI8mUAng0oIoy7ufb
	 g1vThNnKKY7W1vkek1wHBim5k85rdwJAjMd0pyOJVA5HopSw+qHoeNVoGOuaD7hfquhvJ
	 ZXYXwHYsI4st406D2Uu0rn/itxOM7uS+I105zNYy/HqyWzx0QrOvcVxBKqU+Yip1xAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SQxwt1D+/lBfZCiwEW6bIP2fQZyx+jShlwpGZsReWQk=;
	b=468yI9kA9XEn56rJYrh4R3pA2Z1NphNFcCvoUHnRV/lieD9/fNellikg/WW3lFyGnhF+
	 oZ78x7Makom64wMrAgdnUC2IQuJo3NSer0H/h+uKRgHO17U7COFJxKqDkJMYMeiK139PC
	 qfhbIB94jsoPz9+sfsfrLOLGzKuWRWP8YoEPb7OaxDvxc1r9fJR6TcGdSrBP9JKNzz9Pd
	 xqhJYDqgG/ckhUrqXHJk2Hs7jDUO71bArkSexnEeqPqieiJ+Pw8MAFBiUS52NubNXd/v8
	 M9TE5NBWJZjsVbxCS5BJQnltmn9DGkmMQZMJji26anxDu/MA+q+/j6BxHTxndmMDUXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LI/U3Gbm";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bL6acRJy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C2F606A684
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C2F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LI/U3Gbm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bL6acRJy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pIT93817562
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:35:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SQxwt1D+/lBfZCiwEW6bIP2fQZyx+jShlwpGZsReWQk=; b=LI/U3Gbm451w1Vek
	TcYUpVaXKpfzX6hsDYBh5nNGD2WbI8F1YFuMqx+nv+Uq/wP4ZVXv2koayRV1/BnY
	G+tRkTkE2x0n+4Yl0yu4SK7ocm+7L3FrdlKYd/elBq1QqK1pTKsUUq3MzvUgf01j
	BN7YuIzQ5FMSkYqHTZ18KK17T99+dSY6jfRRCXKHO6MjHCRG5MHlaGwmSjxVDRXu
	67Ll2MF5NqoLZzhD6cAyJIlAN3hBUYRFkt3vLJnlJdAHJ/R+SW0AN/6U1M/jOQZP
	cBGSjVg5jpbgjDnCUkP5coVo+4Mp7w0YiD0p1ZAJIUP9jvQcR1eErZXoPYsVyRuQ
	ZtT9Uw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ym1fg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:35:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb9ad93808so4907601a91.1
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436155; x=1799040955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQxwt1D+/lBfZCiwEW6bIP2fQZyx+jShlwpGZsReWQk=;
        b=bL6acRJyRXzZgIg9Pj4Pk5UEEC5k/iEHb4UjrkxUq6BvysGJ8OMlo9xcs6xU7Aj47M
         RqfrT4ScfPlr5D9w1ssVpt8Iz2e+Cozx88DZ9hXdLFp/BQ7TmWvIJGjLwwFwQMzoGCd+
         82a5tOKPO/IERfImzLFtLZHRWysz4QNLUsehw4DWXvAYjP3BWIgQ4plSIcEK3qZEwOKx
         G08Uv1A0ksjYJKQvr8aSkAp3sUvjH+4c4EtqAhF+rMfDhDTIgLKQRuHKg1WElB5Mw7Ge
         zLW/vhslSOVe0g3JxNrX9S+ZnpX0j//lQBAPbI/wTcPoJUOHH5w1u3S/ReSD2crTSjmG
         a9ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436155; x=1799040955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQxwt1D+/lBfZCiwEW6bIP2fQZyx+jShlwpGZsReWQk=;
        b=RvufY2j3UZeiuNVR6h6UpaOiFoFf3yQek5nbzpQJ/5FLmDwJwxGWtPKP5wGqcYsVmH
         HyjCqG7ey2OylMnh1qOenWDlS0dgJe5agISH/bql5HyXiclMkk2Qhy3ZwPUMn1TwNPjw
         ZM7Y/af489b4k6wjpJU7/H/92Ihp0fmAuSGp8renA2MEkBpbGb/E444VzCMabQV+Zfkk
         QC3dvc7XnlTYLprDoyXKF2Y5XDlDSGnvVF5PRDZpY9HsBrL2sFDqWSFC0WXQkPJXlVXo
         mbyPq1ZQ4Ayyb/RwRyqi5PDKphnsUOhOL/0qpLgmwVAfcV+8ADlG90inCrgqA/q2sc10
         61+w==
X-Forwarded-Encrypted: i=1; AL+hErG22y98j32xRmJk4lOW8dWIZT2I/vGjqb/Lm7+hxKDaOrtVta4VacAq/VzL1z4NNl53D1sJVToRIXQtmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ8iSPJD3VBDlPTzo/AkEjksKqM4+eEKoQ/vC97pUoUt9FJQ3z
	Xiu2t412aeh9YFb2d5oE57jognbCuRznsP8+2LtS2HWH0GM2OLU9WEj75IYOCzaNhKbm9aGokSX
	sV9E+FU2jbHldBFClIvjpNLfEm/nYfwHJQDbsLO3qbEgxMb/26BOkUAzwxftx8JQK3A==
X-Gm-Gg: AZFdTZc0V5NmI/Z/22o2JsWyqdkhct6BrVuukmKAu9354/GCf8idjMZB2SmelGFM3Jj
	hPrAMB0DhXN0Pz0BPE/U17BdvIaZXLB8stdFix05pjbWktlJ2Nz22fwl4eRIsBrtO7LNq5alKB9
	QewV9l99vGya8iuujsfVrLfrosqvBBFeYIL4teLurR6beR4qoqwo34u5raGrb1DEaZ4lpd+EKce
	9BM/tu/905Pw8h9cY5BUo305hZksldJuAQ4UlKeOnywz6sjaHBF2s94BXJD3r5JZHnLtYhASE1J
	PARx9EnRwAF9zhIMqQQLSHNjShxCS0wDSqq0Js+YpIje1uTmcB+2DRiiQHd3/YtDBhPV6mSl1X/
	Tmw2mpophgb1gA7C+B3XIM3NevZ+j/kAK6EytQ3FBss+dDCcvphduKYWdM13TY53EpmiyOa9ozS
	1Y1fz/feKLQPfyaWU=
X-Received: by 2002:a17:90b:2244:b0:3bb:6705:2651 with SMTP id 98e67ed59e1d1-3bbbb482bdamr10473469a91.16.1798436155182;
        Sun, 27 Dec 2026 21:35:55 -0800 (PST)
X-Received: by 2002:a17:90b:2244:b0:3bb:6705:2651 with SMTP id 98e67ed59e1d1-3bbbb482bdamr10473445a91.16.1798436154583;
        Sun, 27 Dec 2026 21:35:54 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:35:54 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:34 +0530
Subject: [PATCH v5 03/26] accel/qda: Add compute context bank devices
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
Message-Id: <20261228-qda-v2-v5-3-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=12799;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=ODAWb3nYK43UueF0hzZDZwFDHs11oKm6fpEpXFJwvuk=;
 b=X6sJpcGx2jEo6o/+1ZUdXx2V1wYASkBrTM86HkEGNoHpnyUGSKIEgpENzlhsds2UPHJZ49v1X
 KySXxCt88GNCVZ4pALZa5cyuxaCbA6lLy4xy+bXcbiM8zT+Km82SH/6
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXxRdP8ZOkdY+u
 TfRqFR4adHMTokApLhJzks3QR/ZaWwADd6PbVyGtyoZ6QnmZrHP7hVdbcce5YgzIw/E72elCeJp
 WpbzoUP2WAHm0JZ4SmQzn61iYGVXHTk=
X-Proofpoint-ORIG-GUID: gE2HkNODsOSVL1tA5a4KlyqXkxqRyKWC
X-Proofpoint-GUID: gE2HkNODsOSVL1tA5a4KlyqXkxqRyKWC
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b31f53c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=btDW3Q5ibDwUYb-Te6sA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX5+hIgeOiodtP
 9/Q6lcC6vtZhkTEIGV+jS0sGEpuLP5DTGmYW8EfdbLc85YIaiwxPV3x83BP2x7oIGvMAFbbAKCb
 wX7Z3Ud7np4i3kRHojBB/L5Rjee59W70w1W58Kk0zrH49rweGstr+RXj45KtRpDqQeaP6p9FkaG
 EPxamiwAr3wfGduwmUYSbtEtCwIw9Mm9Q4UEC8ODOzhqNkxPcXzLdXLV9zbL2EK2VtieTbR6bB7
 TqmMwFnVBWAMNIm3Sh640MtbN0T+u0x480le99VCV8UkEuX5t0tHGTmZ8QW/ENREJRIveu+ufG0
 vu5LGOOi3OAii9/UgtoL1Oeo37L7d+tSWducjIpki92cSrwP1tFhGZZOtn76dqh7wwZP+uwF20A
 BvZw9msyunY0Qs/UNll/z7DPOpzE1RotvdmQz6haD57NplVIFhuMd0peAZJXmLQV9/WUCU9tqaE
 ttnqRLPHmFskXIejH2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

The DSP does not access memory through a single IOMMU domain. Its
device tree node describes a set of context banks, one
"qcom,fastrpc-compute-cb" child node each, and every context bank has
its own SMMU address space. Later patches give each session a context
bank of its own so that sessions cannot reach each other's buffers, but
that needs a struct device per context bank to allocate from.

Create a platform device for each context bank node when the rpmsg
channel probes, and destroy them again when the channel goes away or
probe fails. No driver binds to these devices, so the driver core never
runs dma_configure() for them; call of_dma_configure() per context bank
instead, so that dma-coherent, dma-ranges and the IOMMU link are in
place before any buffer is allocated from the bank.

The IOMMU core does run dma_configure() from the platform bus notifier
when the device is added, but it has nowhere to report a deferral to and
discards it, which is what happens when the SMMU has not probed yet. As
nothing ever binds to the device, nothing retries it either. Calling it
here is what lets -EPROBE_DEFER be acted on, and a bank that claims
"iommus" but ended up without a group is rejected rather than left to
allocate from an address space the DSP cannot resolve.

-EPROBE_DEFER fails the channel probe, so it is retried once the SMMU is
up. Any other failure is confined to the one bank: it is destroyed and
the channel comes up with the banks that did work, because failing the
probe only makes the DSP reopen the channel again.

The devices are created before the DRM device is registered, so user
space can never reach a context bank that does not exist yet. They are
destroyed after drm_dev_unplug(), which makes sure no ioctl is still
running against them.

The width of the address space the DSP can reach differs between SoCs
and DSPs: the CDSP on Kaanapali and the platforms that use it as their
fallback compatible can address 34 bits, everything else 32. Carry this
in struct qda_soc_data, selected through the OF match data of the two
compatibles the binding defines, and apply it to each context bank with
dma_set_mask(). All CDSP instances share the CDSP width, which the
domain enum resolved during probe already captures. The remaining
per-SoC parameters are added together with the code that uses them.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/Makefile    |   4 +-
 drivers/accel/qda/qda_cb.c    | 111 ++++++++++++++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_cb.h    |  29 +++++++++++
 drivers/accel/qda/qda_drv.c   |   2 +
 drivers/accel/qda/qda_drv.h   |   6 +++
 drivers/accel/qda/qda_rpmsg.c |  21 ++++++--
 drivers/accel/qda/qda_soc.c   |  28 +++++++++++
 drivers/accel/qda/qda_soc.h   |  30 ++++++++++++
 8 files changed, 227 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/qda/Makefile b/drivers/accel/qda/Makefile
index dbe809067a8b..4f2f236086a4 100644
--- a/drivers/accel/qda/Makefile
+++ b/drivers/accel/qda/Makefile
@@ -6,5 +6,7 @@
 obj-$(CONFIG_DRM_ACCEL_QDA)	:= qda.o
 
 qda-y := \
+	qda_cb.o \
 	qda_drv.o \
-	qda_rpmsg.o
+	qda_rpmsg.o \
+	qda_soc.o
diff --git a/drivers/accel/qda/qda_cb.c b/drivers/accel/qda/qda_cb.c
new file mode 100644
index 000000000000..892d63676c98
--- /dev/null
+++ b/drivers/accel/qda/qda_cb.c
@@ -0,0 +1,111 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#include <linux/dma-mapping.h>
+#include <linux/of.h>
+#include <linux/of_device.h>
+#include <linux/of_platform.h>
+#include <linux/slab.h>
+#include <drm/drm_print.h>
+#include "qda_cb.h"
+#include "qda_drv.h"
+#include "qda_soc.h"
+
+static int qda_create_cb_device(struct qda_dev *qdev, struct device_node *cb_node)
+{
+	struct qda_cb_dev *entry;
+	struct platform_device *pdev;
+	u32 dma_bits;
+	int ret;
+
+	pdev = of_platform_device_create(cb_node, NULL, qdev->dev);
+	if (!pdev) {
+		drm_err(&qdev->drm_dev, "Failed to create CB device for %pOFn\n", cb_node);
+		return -ENODEV;
+	}
+
+	/*
+	 * No driver binds to a context bank device, so nothing retries its DMA
+	 * setup: the IOMMU core does run dma_configure() for the device from
+	 * the platform bus notifier when it is added, but it discards a
+	 * deferral, which is what happens when the SMMU has not probed yet.
+	 * Run it here, where -EPROBE_DEFER can be reported to the caller, so
+	 * that dma-coherent, dma-ranges and the IOMMU link are in place before
+	 * any buffer is allocated from the bank. A bank that claims an IOMMU
+	 * but did not get a group would otherwise allocate from an address
+	 * space the DSP cannot resolve.
+	 */
+	ret = of_dma_configure(&pdev->dev, cb_node, true);
+	if (!ret && of_property_present(cb_node, "iommus") &&
+	    !device_iommu_mapped(&pdev->dev))
+		ret = -ENODEV;
+	if (ret) {
+		if (ret != -EPROBE_DEFER)
+			drm_err(&qdev->drm_dev, "DMA/IOMMU setup failed for %pOFn: %d\n",
+				cb_node, ret);
+		goto err_destroy;
+	}
+
+	dma_bits = qda_soc_dma_addr_bits(qdev);
+	ret = dma_set_mask(&pdev->dev, DMA_BIT_MASK(dma_bits));
+	if (ret) {
+		drm_err(&qdev->drm_dev, "%u-bit DMA enable failed for %pOFn: %d\n",
+			dma_bits, cb_node, ret);
+		goto err_destroy;
+	}
+
+	entry = kzalloc_obj(*entry);
+	if (!entry) {
+		ret = -ENOMEM;
+		goto err_destroy;
+	}
+
+	entry->pdev = pdev;
+	list_add_tail(&entry->node, &qdev->cb_devs);
+
+	return 0;
+
+err_destroy:
+	of_platform_device_destroy(&pdev->dev, NULL);
+	return ret;
+}
+
+int qda_cb_populate(struct qda_dev *qdev, struct device_node *parent_node)
+{
+	struct device_node *child;
+	int ret;
+
+	for_each_available_child_of_node(parent_node, child) {
+		if (!of_device_is_compatible(child, "qcom,fastrpc-compute-cb"))
+			continue;
+
+		ret = qda_create_cb_device(qdev, child);
+		/*
+		 * A bank that is only waiting for its SMMU is worth retrying
+		 * the whole probe for. Any other failure is confined to that
+		 * one bank: the channel comes up with the banks that did
+		 * work, because failing the probe only makes the DSP reopen
+		 * the channel again.
+		 */
+		if (ret == -EPROBE_DEFER) {
+			of_node_put(child);
+			qda_cb_unpopulate(qdev);
+			return ret;
+		}
+		if (ret)
+			drm_warn(&qdev->drm_dev, "Skipping context bank %pOFn: %d\n",
+				 child, ret);
+	}
+
+	return 0;
+}
+
+void qda_cb_unpopulate(struct qda_dev *qdev)
+{
+	struct qda_cb_dev *entry, *tmp;
+
+	list_for_each_entry_safe(entry, tmp, &qdev->cb_devs, node) {
+		list_del(&entry->node);
+		of_platform_device_destroy(&entry->pdev->dev, NULL);
+		kfree(entry);
+	}
+}
diff --git a/drivers/accel/qda/qda_cb.h b/drivers/accel/qda/qda_cb.h
new file mode 100644
index 000000000000..070dc1de67a0
--- /dev/null
+++ b/drivers/accel/qda/qda_cb.h
@@ -0,0 +1,29 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QDA_CB_H__
+#define __QDA_CB_H__
+
+#include <linux/list.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include "qda_drv.h"
+
+/**
+ * struct qda_cb_dev - Bookkeeping for one compute context bank device
+ */
+struct qda_cb_dev {
+	/** @node: Entry in &qda_dev.cb_devs */
+	struct list_head node;
+	/** @pdev: Platform device created for the context bank node */
+	struct platform_device *pdev;
+};
+
+/* Create a device for each context bank child node of @parent_node */
+int qda_cb_populate(struct qda_dev *qdev, struct device_node *parent_node);
+/* Destroy every context bank device created by qda_cb_populate() */
+void qda_cb_unpopulate(struct qda_dev *qdev);
+
+#endif /* __QDA_CB_H__ */
diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index f4430332ff6e..6ecb6a966f68 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -65,6 +65,8 @@ struct qda_dev *qda_alloc_device(struct device *dev)
 	if (IS_ERR(qdev))
 		return ERR_CAST(qdev);
 
+	INIT_LIST_HEAD(&qdev->cb_devs);
+
 	return qdev;
 }
 
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index c38d9849bb2f..54096799e01b 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -7,11 +7,13 @@
 #define __QDA_DRV_H__
 
 #include <linux/device.h>
+#include <linux/list.h>
 #include <linux/rpmsg.h>
 #include <linux/types.h>
 #include <drm/drm_device.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_file.h>
+#include "qda_soc.h"
 
 /* Driver identification */
 #define QDA_DRIVER_NAME "qda"
@@ -63,6 +65,10 @@ struct qda_dev {
 	struct rpmsg_device *rpdev;
 	/** @dev: Underlying Linux device */
 	struct device *dev;
+	/** @cb_devs: Compute context-bank (CB) child devices */
+	struct list_head cb_devs;
+	/** @soc_data: Per-SoC DSP integration parameters */
+	const struct qda_soc_data *soc_data;
 	/**
 	 * @dsp_name: Name of the DSP domain, as given by @label
 	 *
diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
index 5407f9954e16..ab815d13e4ae 100644
--- a/drivers/accel/qda/qda_rpmsg.c
+++ b/drivers/accel/qda/qda_rpmsg.c
@@ -7,11 +7,13 @@
 #include <linux/string.h>
 #include <drm/drm_print.h>
 
+#include "qda_cb.h"
 #include "qda_drv.h"
+#include "qda_soc.h"
 
 static const struct of_device_id qda_rpmsg_of_match[] = {
-	{ .compatible = "qcom,kaanapali-fastrpc" },
-	{ .compatible = "qcom,fastrpc" },
+	{ .compatible = "qcom,kaanapali-fastrpc", .data = &kaanapali_soc_data },
+	{ .compatible = "qcom,fastrpc", .data = &default_soc_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qda_rpmsg_of_match);
@@ -83,6 +85,7 @@ static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
 	 */
 	drm_dev_unplug(&qdev->drm_dev);
 	qdev->rpdev = NULL;
+	qda_cb_unpopulate(qdev);
 }
 
 static int qda_rpmsg_probe(struct rpmsg_device *rpdev)
@@ -94,6 +97,10 @@ static int qda_rpmsg_probe(struct rpmsg_device *rpdev)
 	if (IS_ERR(qdev))
 		return PTR_ERR(qdev);
 
+	qdev->soc_data = of_device_get_match_data(&rpdev->dev);
+	if (!qdev->soc_data)
+		return -ENODEV;
+
 	ret = of_property_read_string(rpdev->dev.of_node, "label", &qdev->dsp_name);
 	if (ret) {
 		dev_err(&rpdev->dev, "Missing 'label' property in DT node: %d\n", ret);
@@ -106,7 +113,15 @@ static int qda_rpmsg_probe(struct rpmsg_device *rpdev)
 		return ret;
 	}
 
-	return qda_register_device(qdev);
+	ret = qda_cb_populate(qdev, rpdev->dev.of_node);
+	if (ret)
+		return ret;
+
+	ret = qda_register_device(qdev);
+	if (ret)
+		qda_cb_unpopulate(qdev);
+
+	return ret;
 }
 
 static struct rpmsg_driver qda_rpmsg_driver = {
diff --git a/drivers/accel/qda/qda_soc.c b/drivers/accel/qda/qda_soc.c
new file mode 100644
index 000000000000..ffe0bb7a23cb
--- /dev/null
+++ b/drivers/accel/qda/qda_soc.c
@@ -0,0 +1,28 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#include "qda_drv.h"
+#include "qda_soc.h"
+
+const struct qda_soc_data kaanapali_soc_data = {
+	.dma_addr_bits_cdsp = 34,
+	.dma_addr_bits_default = 32,
+};
+
+const struct qda_soc_data default_soc_data = {
+	.dma_addr_bits_cdsp = 32,
+	.dma_addr_bits_default = 32,
+};
+
+/**
+ * qda_soc_dma_addr_bits() - DMA address width of a device's context banks
+ * @qdev: QDA device
+ *
+ * Return: Number of DMA address bits the DSP can address on @qdev
+ */
+u32 qda_soc_dma_addr_bits(const struct qda_dev *qdev)
+{
+	if (qdev->domain == QDA_DOMAIN_CDSP)
+		return qdev->soc_data->dma_addr_bits_cdsp;
+
+	return qdev->soc_data->dma_addr_bits_default;
+}
diff --git a/drivers/accel/qda/qda_soc.h b/drivers/accel/qda/qda_soc.h
new file mode 100644
index 000000000000..b052964f11ae
--- /dev/null
+++ b/drivers/accel/qda/qda_soc.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QDA_SOC_H__
+#define __QDA_SOC_H__
+
+#include <linux/types.h>
+
+struct qda_dev;
+
+/**
+ * struct qda_soc_data - Per-SoC DSP integration parameters
+ *
+ * Selected by OF match on the fastrpc node; see qda_rpmsg.c.
+ */
+struct qda_soc_data {
+	/** @dma_addr_bits_cdsp: DMA address width of CDSP context banks */
+	u32 dma_addr_bits_cdsp;
+	/** @dma_addr_bits_default: DMA address width of all other context banks */
+	u32 dma_addr_bits_default;
+};
+
+extern const struct qda_soc_data kaanapali_soc_data;
+extern const struct qda_soc_data default_soc_data;
+
+u32 qda_soc_dma_addr_bits(const struct qda_dev *qdev);
+
+#endif /* __QDA_SOC_H__ */

-- 
2.34.1

