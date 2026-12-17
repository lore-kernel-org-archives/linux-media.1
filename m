Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533231;
	b=374kyccBegeb5HE29K3WQq5wS5sSuuIU8mku69MM0wz0Njh1Rk7VciLXKbLdxnbZ+hP/
	 z0XuVfZRaSCpHdl6hsnfNHkY3/zMeNe/Y+o9cIciE6z1i+ojZnWTGsgB5fp5ovgfzb7q0
	 FxCrESI9+Sq1Pj9TBX1UHvj8RPqqD+zw89H7tkZswWKShGqH1cCMTmPPpyr6MzsAmKSzD
	 HYT4cgupbL0ZgZqoubH559MQNwabcV6NrbkdfH4AKZ+o0bxovteqptyu0nDXjv56RDhY3
	 8lDjmBv5evxPCxOZi+4OxbHmjPXfxO7Kf/AXRISoxh/UQMrPBLnP9M+BlqCF6rqx8Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hpwFKL8knZd7EALI93k710tTYfrovSx1H9SVqTQ5Cq8=;
	b=vTYQcY7CeJZCGoAOQYx4UScpUtJDz0sacQfF52zZIRX9JtJPW+mSyCWgNaHNroue3/zx
	 Qct6QbQqLhBe8dkvD+MUiohUSrqT4YL6MUS2Xl/33inZbURps66aogQZ9yZ0SuWvmnwlo
	 XAhfMOXonUq4rnz0coppapGkFGH/DFy7IOvX3fah23QI/StkaUn9ssThO189HWTER/upH
	 /MiYa8KyosXH77SAy64Aoh61muOYXnoxaaUpcznwkhYxaHv2qADIJkSL0hdqww3TpC263
	 2Ghjd27ljoLciaTgZVmAA7Z/iXcD8hfUgjm1rVtRfpgsV2HCUwoNC1qwLW7/iHEWIVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L0ZNR9j8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dyR0ow0a;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CC6606A32E
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CC6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L0ZNR9j8;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dyR0ow0a
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Vfe2713775
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=hpwFKL8knZd7EALI93k710tTYfrovSx1H9S
	VqTQ5Cq8=; b=L0ZNR9j8wRax+bSssQr2BYq/yZ19juNTgJ7Ef5y1IU5p7VwRvr9
	S5eaunLF5NR56YitL0pWR5DsJpG6rQ8M3O+AkdxZHMI0SlUsjVDjpi19Cj/NUHyN
	t548zzegpcOwO0gx9BtudHOdDIjR/i4od6T9oqhhC6vY886KfJcDpIwYjzFY+Lc+
	KYfaH0dS3RnQ7/OXdqfkeGM5OXAwAk1QI9a0Ni6uHlGIblFV/vbxLU6Ij0Nb3O5I
	Ft9IHBcUWnR++anhF/EX93wecFpWLYt9J6+C6tdpRZvhWpMVlWHXUE7roeZzeVeZ
	yrTTlg/bjxK5jnpfIFeQDwHgwJDcH9k0n8Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxu62x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:09 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040c6e0ceso12149825ad.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533228; x=1798138028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hpwFKL8knZd7EALI93k710tTYfrovSx1H9SVqTQ5Cq8=;
        b=dyR0ow0a0fog8NEswCWHbbMSuhHwW03czX8Gb81yZOAJAD01pT0Z1Ptg02MLQ4Fn6X
         6hetPSit5HXEFzPgk88QT/D2SOr2NxmJNqwr+C9LLXPYAv3ijBaQQi7NGmJYxeu82f9+
         esCAHLKIks40DfxxlfztC0KJvTFMFEajm70APkNLdnM8SKJ4Wad9BVYM1dwBCCksrnXt
         tCo/lqiuZUWcTQpzFf+RABxjNj+55ns6MbxOlDaqPKSabn9HT+h84ay8vTIyKIgn7bNU
         IIY5/BnFDPfI7dBvRHiqMuY2/gajhlUy1ViSRSQ9rgfEgrPiypwEPWLazjaw8Kso+3FK
         uSTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533228; x=1798138028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hpwFKL8knZd7EALI93k710tTYfrovSx1H9SVqTQ5Cq8=;
        b=069E+2KUb58Ww3Ks3CQ6oUT38HRSrZk7Yd4BDVE2om4FSh1SNKYYayNYsZDXEVClVj
         OOmPXZF2EhmqOzR2UUFhm2UDVg6hAbxs/uUzy1FgTY85Nnmvk1BeSd1d2nM+IbNgwNji
         8l8hyIiXeAB05ShJ4YiHSrkFgF+qAu3NwwlXj+Z9pv9SDgC0h1XfF5zZqLQrIuBTX5Vv
         SHrpB3x2Qj4TmCCnqq3HBjezUp/thU2i7wNXz+R343QOg0xdKszTVn0Q6pWOk2ylY7tA
         0wyPN4OLgy3GpitxfY7xlF7pPZdLsNRsY7zXl5O6egGFAMbeET7vyNY9s8HdFX39kIW2
         TfbQ==
X-Forwarded-Encrypted: i=1; AL+hErFufppGHRZgnjZJOkmXBKeKDKLfxGRpI/4uFbAUfbm3fog72cn/KemLtXTQwp0G8CQunTqzcWp63goIVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGdBbFl7EKWgCooFiwp5kAglE3+F0GZE+DnVvRCBCA+prxiAs94
	JPLIyqrDo0XnHUXn/o4vabshJ6T0OIQWR39xahL8HhsSu5KmNKV3S1yXme4B0LpUJkJL1ZvZMPt
	ofK4UkJFWeD41hQOLOJ8BCvMXYaJDRrMa5BoEUyJdicDTqsVr81JXFumj+uGA6nMDnQ==
X-Gm-Gg: AZFdTZdBwWWOnX7WR7ARZMnyyboDP9b9NAANo0KddaFcv6V4F6cRro30Pv+KknAerFx
	S579OPJPdLre01g0tM2XYelRIGpd/+ix9dwrQqZlLfQeWiozlQDR1DSllCJiamJfuuZh13TCX3+
	oZqLe12uaWHkXwRQ3zohTugRiayv1vWwwoLcdnJQALbC2ZwOybfZq38fPUZhVR0rbioMQDVW0my
	5N/cofrsyYEM4QBztPdUhwxmy30htZQ8jCYG6sD18dd9gdXIvjrj0QOyxB/zolVAJ2IhS4N+fer
	2qzTOmSv+uQ5kD7iJTRm6/lwj1TGOi/vUWlp4pcgW7uDUY10ZbfXje6U2bVKhHIODY0leu4+FG8
	9lBeURWPfFJQYmF0rku5vkhU9zK2wO3JAk5xE8IKM+bqIqFPDxMGKhy0wx8ag+5Ufqz32TvwnkV
	60d1+G7t6Ceilq
X-Received: by 2002:a17:902:f712:b0:2f5:63ca:fd82 with SMTP id d9443c01a7336-2f563cafe3emr6519585ad.40.1797533227826;
        Thu, 17 Dec 2026 10:47:07 -0800 (PST)
X-Received: by 2002:a17:902:f712:b0:2f5:63ca:fd82 with SMTP id d9443c01a7336-2f563cafe3emr6519285ad.40.1797533227078;
        Thu, 17 Dec 2026 10:47:07 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:06 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 00/36] media: qcom: Add Qualcomm Glymur AV1 encoder (AV1E) driver
Date: Fri, 18 Dec 2026 00:15:48 +0530
Message-ID: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242e2d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=e5mUnYsNAAAA:8 a=Ock1nMDY5HKLO4wg_vIA:9
 a=324X-CrmTo6CU4MGRt3R:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: 2QRuLKRDvRUCe8ySAuRj2W3Zi9CaDKRH
X-Proofpoint-GUID: 2QRuLKRDvRUCe8ySAuRj2W3Zi9CaDKRH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX8YVbCXsX6+MV
 7NDj6BkL87h/etiM6Q+Mim9fGQfrvIZ/O3I2K0tyBn7aUmDCsSeP+BSRmHg9FhxjiwjMvIyYpqM
 D0Jan+97/Nq/P8T2XqU4Efa7B2Fw1NVCWmg0eAgEjOTayWj/7lqE62MM7MVlTs59v0ILhxpQMgz
 JJen7Y3xEPqEf4Eien6HwG3NvtjdZD8AbYqKuxSMi5Rt8UjYNr2+Oe7y1QOBvKMaQ0cp/RChazF
 g3MWn1iXC8BkQswtPhrtz8exbxdO2FTMmeU3WM9BW7V3AF+ZImXg0nRoX+XXJFlV7xoBOapSHvg
 PXOA882pjZb6tAYjHqQxqSoC/GWOLRgjXa7hPrdgcC+Ni2DAO/KHegn8BRxwTue1Q26TBpeY6yW
 hJvEhZvbHVxeVxgBVIvSHr2M0uRYrr0pRHEiiyOhfuFmoaazWC+aNwExVODEqXHZC8OQuRJFg9P
 7IgYHV86z6QBdqkYhJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX6hB07nJI5d3U
 DjKVpXZM8w9xwg8i/tz72kPBtnWE7JNtzGl4NItdcT4blyvo7dMKNgELzC53sF3duFRIyUAYt6d
 eTLsU/D0vv/Z6qgR2ADm//MHyOCu06A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

This series adds a V4L2 driver for AV1E, the hardware AV1 encoder on the
Qualcomm Glymur SoC.


Hardware

AV1E is a standalone encoder block. It has its own clock controller
(AV1ECC) and its own power domains: the core GDSC and the MMCX and MXC
RPMh rails, which are scaled with the core clock through an OPP table. It
has two interconnect paths (register access and memory), one interrupt,
and its own firmware. The firmware runs on a small VPU inside the block
and is loaded and authenticated by the secure world. The driver talks to
it through shared memory queues (HFI).


Dependencies

The series is based on the media-committers next branch. It depends on
the AV1E clock controller series, which is accepted in the qcom tree
(clk-for-7.5, arm64-for-7.5) and is in linux-next:

  https://lore.kernel.org/all/20261104-glymur-av1ecc-v2-0-7c25a73fe811@oss.qualcomm.com/

The driver patches (2-32) build without it. The DT binding example
(patch 1) and the DT patches (34-35) use the AV1ECC clock header and node
from that series.

The firmware is qcom/vpu/qcav1e8480.mbn. It is the same binary that Glymur
uses on Windows, with the same DXHFI interface, so one firmware supports
both operating systems.


The driver

A stateful V4L2 mem2mem encoder that follows the V4L2 encoder interface,
so standard user space works with it unchanged. Supported and tested:

  - NV12 input on the OUTPUT queue, AV1 bitstream on the CAPTURE queue
  - AV1 Main profile; 256x128 up to 3840x2160 tested
  - Controls: BITRATE_MODE (VBR, CBR), BITRATE, BITRATE_PEAK, GOP_SIZE,
    FORCE_KEY_FRAME, AV1_PROFILE, AV1_LEVEL; bitrate changes while
    streaming
  - Frame rate with S_PARM, crop with S_SELECTION
  - MMAP and DMABUF on both queues
  - Drain with V4L2_ENC_CMD_STOP
  - Several sessions at the same time
  - Runtime PM and system suspend/resume
  - Recovery from firmware crashes and hangs

Later phases are planned to add B frames, 10-bit, UBWC input, intra
refresh, long-term references and film grain.


How the series is laid out

The driver is built up one piece at a time, and every patch compiles on its
own (W=1 clean):

  0001        DT binding (qcom,glymur-av1e.yaml)
  0002-0005   Platform driver: clocks, resets, power domains with OPP,
              interconnects
  0006-0008   V4L2 encoder device, firmware memory, power up at first open
  0009-0018   Firmware load, HFI queues, VPU boot, boot dump, HFI system
              init, frame size limits, interrupt handling, fences, session
              packets
  0019-0027   Encode sessions: configuration, encode and drain, frame
              queueing, encoded frames, V4L2_ENC_CMD_STOP, controls,
              timestamps, crop and frame rate
  0028-0030   Firmware debug messages, crash recovery, hang detection
  0031-0032   Runtime PM and system sleep, clock and bandwidth scaling with
              the load
  0033        MAINTAINERS entry
  0034-0035   Glymur DT node and enablement on the CRD board
  0036        arm64 defconfig

Patches 1-33 are for the media tree. Patches 34-36 are for the qcom tree.


Testing

Tested on the Glymur CRD, the driver built as a module. v4l2-compliance
passes with no failures or warnings, including streaming from a file and
DMABUF import. v4l2-ctl encodes at different rate control, GOP and level
settings decode in full with dav1d, at 42-46 dB PSNR against the input.
A live 1280x720 30 fps capture from vivid encodes in real time (30.0 fps,
no dropped frames). Also tested: the controls, forced key frames, drain,
several sessions, resolutions up to 4K, runtime and system PM, firmware
fault recovery (tested with a local fault injection debug patch), and
unbind. No oops, WARN or SMMU faults in the kernel log.
checkpatch --strict, sparse, smatch, dt_binding_check and CHECK_DTBS are
clean.

GStreamer testing depends on the v4l2 AV1 encoder plugin patch:
https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/13478

The logs from the device follow (trimmed, the full log is in a reply):

Setup:

$ chmod +x /root/test/bin/* /root/test/tools/*.sh; export \
      PATH=/root/test/bin:$PATH; for b in v4l2-ctl v4l2-compliance \
      dav1d av1e_psnr gst-launch-1.0; do echo "$b: $(command -v $b)"; \
      done; v4l2-ctl --version; dav1d --version
v4l2-ctl: /root/test/bin/v4l2-ctl
v4l2-compliance: /root/test/bin/v4l2-compliance
dav1d: /root/test/bin/dav1d
av1e_psnr: /root/test/bin/av1e_psnr
gst-launch-1.0: /bin/gst-launch-1.0
v4l2-ctl 1.33.0
1.5.4-0-g54706fc

$ uname -r; modinfo -n qcom_av1e
7.3.0-rc6-gc7896917e523-p38
/lib/modules/7.3.0-rc6-gc7896917e523-p38/kernel/drivers/media/platform/qcom/av1e/qcom-av1e.ko

$ dmesg | grep -i av1e
[    8.367049] qcom-av1e 15200000.video-codec: fw version 0x59578 product 0x5/0x0 conf feature 0x2000 date 0x1348941 rev 0x3fb31 type 0x0
[    8.367513] qcom-av1e 15200000.video-codec: AV1E core initialised, HFI host 0x30000 engine 0x30000
...

$ v4l2-ctl --list-devices
Iris Decoder (plat:aa00000.video-codec:dec):
        /dev/video1

Iris Encoder (plat:aa00000.video-codec:enc):
        /dev/video2

Qualcomm AV1 encoder (platform:15200000.video-codec):
        /dev/video0

vivid (platform:vivid-000):
        /dev/video3
...

$ v4l2-ctl -d /dev/video0 --list-formats
ioctl: VIDIOC_ENUM_FMT
        Type: Video Capture Multiplanar

        [0]: 'AV01' (AV1 OBU Stream, compressed)

$ v4l2-ctl -d /dev/video0 --list-framesizes=NV12
ioctl: VIDIOC_ENUM_FRAMESIZES
        Size: Stepwise 256x128 - 8192x4608 with step 2/2

$ v4l2-ctl -d /dev/video0 --list-ctrls-menus

User Controls

   min_number_of_output_buffers 0x00980928 (int)    : min=1 max=1 step=1 default=1 value=1 flags=read-only, has-min-max

Codec Controls

                 video_b_frames 0x009909ca (int)    : min=0 max=0 step=1 default=0 value=0 flags=update, has-min-max
                 video_gop_size 0x009909cb (int)    : min=1 max=2147483647 step=1 default=60 value=60 flags=has-min-max
             video_bitrate_mode 0x009909ce (menu)   : min=0 max=1 default=0 value=0 (Variable Bitrate) flags=update, has-min-max
                                0: Variable Bitrate
                                1: Constant Bitrate
                  video_bitrate 0x009909cf (int)    : min=1 max=160000000 step=1 default=10000000 value=10000000 flags=has-min-max
             video_peak_bitrate 0x009909d0 (int)    : min=1 max=160000000 step=1 default=20000000 value=20000000 flags=has-min-max
                force_key_frame 0x009909e5 (button) : value=0 flags=write-only, execute-on-write
                    av1_profile 0x00990b8f (menu)   : min=0 max=0 default=0 value=0 (Main) flags=has-min-max
                                0: Main
                      av1_level 0x00990b90 (menu)   : min=0 max=13 default=13 value=13 (5.1) flags=has-min-max
                                0: 2.0
                                1: 2.1
                                2: 2.2
                                3: 2.3
                                4: 3.0
                                5: 3.1
                                6: 3.2
                                7: 3.3
                                8: 4.0
                                9: 4.1
                                10: 4.2
                                11: 4.3
                                12: 5.0
                                13: 5.1


v4l2-compliance:

$ v4l2-compliance -d /dev/video0
v4l2-compliance 1.33.0, 64 bits, 64-bit time_t
...
Total for qcom-av1e device /dev/video0: 48, Succeeded: 48, Failed: 0, Warnings: 0

$ v4l2-compliance -d /dev/video0 -s
v4l2-compliance 1.33.0, 64 bits, 64-bit time_t
...
        test DMABUF: Cannot test, specify --expbuf-device
Total for qcom-av1e device /dev/video0: 54, Succeeded: 54, Failed: 0, Warnings: 0

$ v4l2-compliance -d /dev/video0 -s \
      --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv
v4l2-compliance 1.33.0, 64 bits, 64-bit time_t
...
        test DMABUF: Cannot test, specify --expbuf-device
Total for qcom-av1e device /dev/video0: 54, Succeeded: 54, Failed: 0, Warnings: 0

$ [ -d /sys/module/vivid ] || modprobe vivid multiplanar=2; sleep 1; cut \
      -d, -f1 /sys/module/vivid/parameters/multiplanar; cat \
      /sys/class/video4linux/video0/name \
      /sys/class/video4linux/video3/name
2
qcom-av1e-encoder
vivid-000-vid-cap

$ v4l2-ctl -d /dev/video3 -v width=1920,height=1080,pixelformat=YUYV

$ v4l2-compliance -d /dev/video0 -s --expbuf-device=/dev/video3
v4l2-compliance 1.33.0, 64 bits, 64-bit time_t
...
        test DMABUF (select): OK
Total for qcom-av1e device /dev/video0: 55, Succeeded: 55, Failed: 0, Warnings: 0


Hardware encode, 300 frames, interrupt count and runtime PM:

$ grep -E 'av1e' /proc/interrupts; cat \
      /sys/bus/platform/devices/15200000.video-codec/power/runtime_status \
      /sys/bus/platform/devices/15200000.video-codec/power/runtime_active_time
239: 22053 ... GICv3 771 Level av1e
suspended
478578

$ time v4l2-ctl -d /dev/video0 \
      --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 \
      --set-selection-output target=crop,width=1280,height=720 \
      --set-fmt-video=pixelformat=AV01 --stream-mmap --stream-out-mmap \
      --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv \
      --stream-loop --stream-count=300 \
      --stream-to=/root/cl_out/hw_proof.av1
...
 133.31 fps
 128.20 fps
...
real    0m2.310s

$ grep -E 'av1e' /proc/interrupts; cat \
      /sys/bus/platform/devices/15200000.video-codec/power/runtime_status \
      /sys/bus/platform/devices/15200000.video-codec/power/runtime_active_time
239: 22355 ... GICv3 771 Level av1e
suspended
483751

$ sleep 5; cat \
      /sys/bus/platform/devices/15200000.video-codec/power/runtime_status
suspended


Encode: Default (VBR, GOP 60):

$ v4l2-ctl --verbose -d /dev/video0 \
      --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 \
      --set-selection-output target=crop,width=1280,height=720 \
      --set-fmt-video=pixelformat=AV01 --stream-mmap --stream-out-mmap \
      --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv \
      --stream-to=/root/cl_out/default.av1
...
cap dqbuf: 0 seq:      0 bytesused: 48651 field: None (keyframe, ts-copy, ts-src-eof)
...
STOP ENCODER
EOS EVENT
cap dqbuf: 0 seq:     32 bytesused: 0 field: None (last, ts-copy, ts-src-eof)

$ dav1d -i /root/cl_out/default.av1 -o /root/cl_out/dec.yuv && av1e_psnr \
      /root/test/data/simple_nv12_720p_90frms.yuv /root/cl_out/dec.yuv \
      1280 720
Decoded 32/32 frames (100.0%) - 74.14/25.00 fps (2.97x)
RESULT frames=32 ref_frames=32 y_avg=45.50 y_min=44.21 min_frame=1 u_avg=45.14 v_avg=46.43


Encode: GOP 30, 90 frames:

$ v4l2-ctl --verbose -d /dev/video0 \
      --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 \
      --set-selection-output target=crop,width=1280,height=720 \
      --set-fmt-video=pixelformat=AV01 --stream-mmap --stream-out-mmap \
      --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv \
      --stream-loop --stream-count=90 \
      --stream-to=/root/cl_out/gop30.av1 --set-ctrl video_gop_size=30
...
cap dqbuf: 0 seq:      0 bytesused: 48264 field: None (keyframe, ts-copy, ts-src-eof)
...
cap dqbuf: 2 seq:     30 bytesused: 67043 field: None (keyframe, ts-copy, ts-src-eof)
...
cap dqbuf: 0 seq:     60 bytesused: 67623 field: None (keyframe, ts-copy, ts-src-eof)
...
STOP ENCODER
EOS EVENT
...
cap dqbuf: 2 seq:     90 bytesused: 0 field: None (last, ts-copy, ts-src-eof)

$ dav1d -i /root/cl_out/gop30.av1 -o /root/cl_out/dec.yuv && av1e_psnr \
      /root/test/data/simple_nv12_720p_90frms.yuv /root/cl_out/dec.yuv \
      1280 720
Decoded 90/90 frames (100.0%) - 60.03/25.00 fps (2.40x)
RESULT frames=90 ref_frames=32 y_avg=46.02 y_min=43.73 min_frame=2 u_avg=45.64 v_avg=46.88


Encode: CBR 8 Mbps:

$ v4l2-ctl --verbose -d /dev/video0 \
      --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 \
      --set-selection-output target=crop,width=1280,height=720 \
      --set-fmt-video=pixelformat=AV01 --stream-mmap --stream-out-mmap \
      --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv \
      --stream-to=/root/cl_out/cbr_8M.av1 --set-ctrl \
      video_bitrate_mode=1,video_bitrate=8000000,video_peak_bitrate=8000000
...
cap dqbuf: 0 seq:      0 bytesused: 61398 field: None (keyframe, ts-copy, ts-src-eof)
...
STOP ENCODER
EOS EVENT
cap dqbuf: 0 seq:     32 bytesused: 0 field: None (last, ts-copy, ts-src-eof)

$ dav1d -i /root/cl_out/cbr_8M.av1 -o /root/cl_out/dec.yuv && av1e_psnr \
      /root/test/data/simple_nv12_720p_90frms.yuv /root/cl_out/dec.yuv \
      1280 720
Decoded 32/32 frames (100.0%) - 101.99/25.00 fps (4.08x)
RESULT frames=32 ref_frames=32 y_avg=44.40 y_min=43.32 min_frame=2 u_avg=44.08 v_avg=45.50


Encode: VBR 4 Mbps, peak 8 Mbps:

$ v4l2-ctl --verbose -d /dev/video0 \
      --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 \
      --set-selection-output target=crop,width=1280,height=720 \
      --set-fmt-video=pixelformat=AV01 --stream-mmap --stream-out-mmap \
      --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv \
      --stream-to=/root/cl_out/vbr_4M.av1 --set-ctrl \
      video_bitrate_mode=0,video_bitrate=4000000,video_peak_bitrate=8000000
...
cap dqbuf: 0 seq:      0 bytesused: 48003 field: None (keyframe, ts-copy, ts-src-eof)
...
STOP ENCODER
EOS EVENT
cap dqbuf: 0 seq:     32 bytesused: 0 field: None (last, ts-copy, ts-src-eof)

$ dav1d -i /root/cl_out/vbr_4M.av1 -o /root/cl_out/dec.yuv && av1e_psnr \
      /root/test/data/simple_nv12_720p_90frms.yuv /root/cl_out/dec.yuv \
      1280 720
Decoded 32/32 frames (100.0%) - 103.61/25.00 fps (4.14x)
RESULT frames=32 ref_frames=32 y_avg=42.03 y_min=40.01 min_frame=31 u_avg=41.83 v_avg=43.45


Encode: Level 4.1:

$ v4l2-ctl --verbose -d /dev/video0 \
      --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 \
      --set-selection-output target=crop,width=1280,height=720 \
      --set-fmt-video=pixelformat=AV01 --stream-mmap --stream-out-mmap \
      --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv \
      --stream-to=/root/cl_out/level41.av1 --set-ctrl av1_level=9
...
cap dqbuf: 0 seq:      0 bytesused: 48651 field: None (keyframe, ts-copy, ts-src-eof)
...
STOP ENCODER
EOS EVENT
cap dqbuf: 0 seq:     32 bytesused: 0 field: None (last, ts-copy, ts-src-eof)

$ dav1d -i /root/cl_out/level41.av1 -o /root/cl_out/dec.yuv && av1e_psnr \
      /root/test/data/simple_nv12_720p_90frms.yuv /root/cl_out/dec.yuv \
      1280 720
Decoded 32/32 frames (100.0%) - 65.49/25.00 fps (2.62x)
RESULT frames=32 ref_frames=32 y_avg=45.50 y_min=44.21 min_frame=1 u_avg=45.14 v_avg=46.43


Encode: DMABUF on the CAPTURE queue:

$ v4l2-ctl --verbose -d /dev/video0 \
      --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 \
      --set-selection-output target=crop,width=1280,height=720 \
      --set-fmt-video=pixelformat=AV01 --stream-out-mmap \
      --stream-dmabuf --export-device=/dev/video0 \
      --stream-from=/root/test/data/simple_nv12_720p_90frms.yuv \
      --stream-to=/root/cl_out/dmabuf.av1
...
cap dqbuf: 0 seq:      0 bytesused: 48651 field: None (keyframe, ts-copy, ts-src-eof)
...
STOP ENCODER
EOS EVENT
cap dqbuf: 0 seq:     32 bytesused: 0 field: None (last, ts-copy, ts-src-eof)

$ dav1d -i /root/cl_out/dmabuf.av1 -o /root/cl_out/dec.yuv && av1e_psnr \
      /root/test/data/simple_nv12_720p_90frms.yuv /root/cl_out/dec.yuv \
      1280 720
Decoded 32/32 frames (100.0%) - 72.05/25.00 fps (2.88x)
RESULT frames=32 ref_frames=32 y_avg=45.50 y_min=44.21 min_frame=1 u_avg=45.14 v_avg=46.43


GStreamer:

$ gst-inspect-1.0 | grep av1
typefindfunctions: video/x-av1: av1
video4linux2:  v4l2av1dec: V4L2 AV1 Decoder
video4linux2:  v4l2av1enc: V4L2 AV1 Encoder
videoparsersbad:  av1parse: AV1 parser

$ gst-launch-1.0 videotestsrc num-buffers=300 ! \
      video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! \
      v4l2av1enc output-io-mode=4 capture-io-mode=4 ! filesink \
      location=/root/cl_out/gst_av1enc.av1
Got EOS from element "pipeline0".
Execution ended after 0:00:01.387561490

$ dav1d -i /root/cl_out/gst_av1enc.av1 -o /dev/null
Decoded 300/300 frames (100.0%) - 77.34/25.00 fps (3.09x)

$ gst-launch-1.0 -v videotestsrc num-buffers=3000 ! \
      video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! \
      v4l2av1enc output-io-mode=4 capture-io-mode=4 ! fpsdisplaysink \
      text-overlay=false sync=false video-sink="fakesink sync=false" \
      2>&1 | grep -E 'average|Execution ended'
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 110, dropped: 0, current: 218.93, average: 218.93
...
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 2915, dropped: 0, current: 216.57, average: 214.56
Execution ended after 0:00:13.979516231

$ gst-launch-1.0 -e videotestsrc num-buffers=300 ! \
      video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! \
      v4l2av1enc ! av1parse ! matroskamux ! filesink \
      location=/root/cl_out/gst_av1enc.mkv
Got EOS from element "pipeline0".
Execution ended after 0:00:01.390493436

$ gst-launch-1.0 -e videotestsrc num-buffers=300 ! \
      video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! \
      v4l2av1enc ! 'video/x-av1,level=(string)3.1' ! av1parse ! mp4mux \
      ! filesink location=/root/cl_out/gst_av1enc.mp4
Got EOS from element "pipeline0".
Execution ended after 0:00:01.374618840

$ gst-launch-1.0 -v filesrc location=/root/cl_out/gst_av1enc.mkv ! \
      matroskademux ! fakesink silent=false 2>&1 | sed \
      's/codec_data=[^,]*, //' | awk \
      '/fakesink0.GstPad:sink: caps/ && !c { sub(/.*caps = /, "caps: "); print; c = 1 } /last-message = chain/ { n++; l = $0 } END { sub(/.*pts: /, "last pts: ", l); sub(/, offset.*/, "", l); print "frames:", n; print l }'
caps: video/x-av1, stream-format=(string)obu-stream, alignment=(string)tu, width=(int)1280, height=(int)720, framerate=(fraction)30/1, interlace-mode=(string)progressive, colorimetry=(string)bt601, chroma-site=(string)mpeg2
frames: 300
last pts: 0:00:09.967000000, duration: 0:00:00.033333333

$ gst-launch-1.0 -v filesrc location=/root/cl_out/gst_av1enc.mp4 ! \
      qtdemux ! fakesink silent=false 2>&1 | sed \
      's/codec_data=[^,]*, //' | awk \
      '/fakesink0.GstPad:sink: caps/ && !c { sub(/.*caps = /, "caps: "); print; c = 1 } /last-message = chain/ { n++; l = $0 } END { sub(/.*pts: /, "last pts: ", l); sub(/, offset.*/, "", l); print "frames:", n; print l }'
caps: video/x-av1, stream-format=(string)obu-stream, alignment=(string)tu, width=(int)1280, height=(int)720, framerate=(fraction)30/1, pixel-aspect-ratio=(fraction)1/1, colorimetry=(string)bt601
frames: 300
last pts: 0:00:09.966666666, duration: 0:00:00.033333334

$ gst-launch-1.0 -q filesrc location=/root/cl_out/gst_av1enc.mkv ! \
      matroskademux ! av1parse ! \
      video/x-av1,stream-format=obu-stream,alignment=tu ! filesink \
      location=/root/cl_out/demux_mkv.av1 && dav1d -i \
      /root/cl_out/demux_mkv.av1 -o /dev/null
Decoded 300/300 frames (100.0%) - 79.29/25.00 fps (3.17x)

$ gst-launch-1.0 -q filesrc location=/root/cl_out/gst_av1enc.mp4 ! \
      qtdemux ! av1parse ! \
      video/x-av1,stream-format=obu-stream,alignment=tu ! filesink \
      location=/root/cl_out/demux_mp4.av1 && dav1d -i \
      /root/cl_out/demux_mp4.av1 -o /dev/null
Decoded 300/300 frames (100.0%) - 77.13/25.00 fps (3.09x)


Live 720p30 capture from vivid:

$ [ -d /sys/module/vivid ] || modprobe vivid multiplanar=2

$ grep -H . /sys/class/video4linux/video*/name
/sys/class/video4linux/video0/name:qcom-av1e-encoder
...
/sys/class/video4linux/video3/name:vivid-000-vid-cap
...

$ grep av1e /proc/interrupts
239: 26870 ... GICv3 771 Level av1e

$ gst-launch-1.0 -v v4l2src device=/dev/video3 num-buffers=900 ! \
      video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! \
      v4l2av1enc capture-io-mode=4 ! fpsdisplaysink text-overlay=false \
      sync=true video-sink="fakesink sync=true" 2>&1 | grep -E \
      'average|Execution ended|ERROR|WARN'
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 17, dropped: 0, current: 32.04, average: 32.04
...
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 871, dropped: 0, current: 29.98, average: 30.04
/GstPipeline:pipeline0/GstFPSDisplaySink:fpsdisplaysink0: last-message = rendered: 887, dropped: 0, current: 30.18, average: 30.04
Execution ended after 0:00:30.050097353

$ grep av1e /proc/interrupts
239: 27773 ... GICv3 771 Level av1e

$ gst-launch-1.0 -e v4l2src device=/dev/video3 num-buffers=900 ! \
      video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! \
      v4l2av1enc capture-io-mode=4 ! av1parse ! matroskamux ! filesink \
      location=/root/cl_out/vivid_30fps.mkv
Got EOS from element "pipeline0".
Execution ended after 0:00:30.015521475

$ gst-launch-1.0 -q filesrc location=/root/cl_out/vivid_30fps.mkv ! \
      matroskademux ! av1parse ! \
      video/x-av1,stream-format=obu-stream,alignment=tu ! filesink \
      location=/root/cl_out/vivid_30fps.av1 && dav1d -i \
      /root/cl_out/vivid_30fps.av1 -o /dev/null
Decoded 900/900 frames (100.0%) - 203.31/25.00 fps (8.13x)


Kernel log after all runs:

$ dmesg | grep -iE \
      'av1e.*(error|fail|fatal)|oops|warning|call trace|smmu.*fault|context fault'
(no output)

Thanks,
Dipayaan Roy


Dipayaan Roy (36):
  dt-bindings: media: Add Qualcomm Glymur AV1E video encoder
  media: qcom: av1e: Add the AV1E platform driver
  media: qcom: av1e: Get the clocks and resets
  media: qcom: av1e: Get the power domains and the OPP table
  media: qcom: av1e: Get the interconnect paths
  media: qcom: av1e: Add the V4L2 encoder device
  media: qcom: av1e: Set up the firmware memory and device
  media: qcom: av1e: Power the core on at first open
  media: qcom: av1e: Load the firmware
  media: qcom: av1e: Allocate the HFI queues
  media: qcom: av1e: Boot the VPU
  media: qcom: av1e: Dump the VCPU and VCORE state on boot failure
  media: qcom: av1e: Send the HFI system init packets
  media: qcom: av1e: Wait for the HFI system init responses
  media: qcom: av1e: Use the firmware frame size limits
  media: qcom: av1e: Handle the VPU interrupt
  media: qcom: av1e: Track the firmware fence completion
  media: qcom: av1e: Add the HFI session command packets
  media: qcom: av1e: Add the encode sessions
  media: qcom: av1e: Configure the encode session
  media: qcom: av1e: Encode frames and drain the session
  media: qcom: av1e: Queue frames to the firmware
  media: qcom: av1e: Return the encoded frames
  media: qcom: av1e: Drain the encoder on V4L2_ENC_CMD_STOP
  media: qcom: av1e: Add the encoder controls
  media: qcom: av1e: Copy the timestamp flags to the encoded frames
  media: qcom: av1e: Add crop and frame rate setting
  media: qcom: av1e: Log the firmware debug messages
  media: qcom: av1e: Recover from firmware exceptions
  media: qcom: av1e: Detect a hung firmware
  media: qcom: av1e: Add runtime PM and system sleep
  media: qcom: av1e: Scale the clock and bandwidth with the load
  MAINTAINERS: Add an entry for the Qualcomm AV1E video encoder
  arm64: dts: qcom: glymur: Add AV1E video encoder
  arm64: dts: qcom: glymur-crd: Enable AV1E video encoder
  arm64: defconfig: Enable Qualcomm AV1E video encoder

 .../bindings/media/qcom,glymur-av1e.yaml      |  245 +++
 MAINTAINERS                                   |    9 +
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi      |    6 +
 arch/arm64/boot/dts/qcom/glymur.dtsi          |   93 +
 arch/arm64/configs/defconfig                  |    1 +
 drivers/media/platform/qcom/Kconfig           |    1 +
 drivers/media/platform/qcom/Makefile          |    1 +
 drivers/media/platform/qcom/av1e/Kconfig      |   21 +
 drivers/media/platform/qcom/av1e/Makefile     |   14 +
 drivers/media/platform/qcom/av1e/av1e_core.c  |  679 +++++++
 drivers/media/platform/qcom/av1e/av1e_core.h  |  302 +++
 .../media/platform/qcom/av1e/av1e_firmware.c  |  231 +++
 .../media/platform/qcom/av1e/av1e_firmware.h  |   19 +
 .../platform/qcom/av1e/av1e_hfi_command.c     |  174 ++
 .../platform/qcom/av1e/av1e_hfi_command.h     |   24 +
 .../platform/qcom/av1e/av1e_hfi_defines.h     |  398 ++++
 .../platform/qcom/av1e/av1e_hfi_packet.c      |  442 ++++
 .../platform/qcom/av1e/av1e_hfi_packet.h      |   35 +
 .../media/platform/qcom/av1e/av1e_hfi_queue.c |  316 +++
 .../media/platform/qcom/av1e/av1e_hfi_queue.h |   19 +
 .../platform/qcom/av1e/av1e_hfi_response.c    |  242 +++
 .../platform/qcom/av1e/av1e_hfi_response.h    |   19 +
 drivers/media/platform/qcom/av1e/av1e_probe.c |  436 ++++
 .../media/platform/qcom/av1e/av1e_resources.c |  171 ++
 .../media/platform/qcom/av1e/av1e_resources.h |   20 +
 .../media/platform/qcom/av1e/av1e_session.c   | 1261 ++++++++++++
 .../media/platform/qcom/av1e/av1e_session.h   |  194 ++
 drivers/media/platform/qcom/av1e/av1e_vidc.c  | 1808 +++++++++++++++++
 drivers/media/platform/qcom/av1e/av1e_vidc.h  |   17 +
 .../platform/qcom/av1e/av1e_vpu_common.c      |  692 +++++++
 .../platform/qcom/av1e/av1e_vpu_common.h      |   65 +
 .../qcom/av1e/av1e_vpu_register_defines.h     |  190 ++
 32 files changed, 8145 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/qcom,glymur-av1e.yaml
 create mode 100644 drivers/media/platform/qcom/av1e/Kconfig
 create mode 100644 drivers/media/platform/qcom/av1e/Makefile
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_core.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_core.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_firmware.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_firmware.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_command.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_command.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_packet.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_response.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_response.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_probe.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_resources.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_resources.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_session.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_session.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_vidc.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_vidc.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_vpu_common.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_vpu_common.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
prerequisite-patch-id: 22aa121bd7bfc65daa8852a15acd4837d1ae62a5
prerequisite-patch-id: 6665d1e6710b6cefc8db4ce612ce0ec654f2f66c
prerequisite-patch-id: ed38da05bd080c686c095f122f57e318cacadf76
prerequisite-patch-id: 2b36db0c34b1a5a82503e1ab10d1b39f1caefa2e
-- 
2.43.0

