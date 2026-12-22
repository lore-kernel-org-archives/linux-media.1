Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908748;
	b=Ez2YFuIbkEzKKhE5xxv0LZbo20PSnADD6mLf8WVTuo+9yWH8AcYWV+itScBvb8f/DVS3
	 DwELUB5xj41F9UeAehmyFqgaCZdD2lMmB/pKfEZ9+LBmHUDEw1tCXCVqYcApAlRw7MVLq
	 9XJw5cgSQ/xmOl3QEIFjv0X408SAVX+B0MQhKsYqCRj2/XpY2mLHDVM/mWfYvrI7U3GPY
	 /wsbrKTsh0vjbioFR+29/exRT/qa2y/zl5DbzvztCg83OWfT07Y/2KCuA/qIEyiG+FK/0
	 o5vnR8PQ0NU05Nhk7CBAO9oaiifkpt78GiyUGSp/eXTAbCwTy71wARXTdSBL4VlCuAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JwmMchQ6hQE0NuBCUqyZcgrgZruVoIt7rbZDDylJTbE=;
	b=fSxPydecnoAwd07a42Q3Tkgh9LguvAk/qGkN9MKitilQYpCv2gQs3KW+O3QPJwcloBez
	 /NlMEZk0Mo6qWAG0Xqm75dYJQjGCFMUcL6rz13NNkX74U2M+loYQynA4uOtDLLN/erUTH
	 +b1K2xW37q1bhTzI/XQEEXgj5gms1Bp+FfyjedK7qrrUSS83+23BvsDSsRkB26veKsfIa
	 6SANQRxIGMfolaXp7p5I7QfbbUGGySfnOqHbCIxexq1PYAB7SjZIzi4/OJXZZH60VPl0v
	 S131rZzCQe5I5+Inv47qG5/wyK5dJIqADil5D7GRRBEWIChE02a61bfejiE6aiVUMlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BnbYtaO8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="a0/JR0DN";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79156606A334
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79156606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BnbYtaO8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a0/JR0DN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0jule509368
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=JwmMchQ6hQE0NuBCUqyZcg
	rgZruVoIt7rbZDDylJTbE=; b=BnbYtaO89Sio/7/rnPrPCk1H5o3rZDHMU6Izz6
	QBJQNuG03RoT3F7AnsO0vOfzgSwiKgW56juMZ1l4g/LnceMsAIAT6nEY7GbuUpB6
	s5Z0nMzdwpMYy+rDXarUf23xamQouGH/eCfhenrw3Ggabp3wjsr69pBFGc1IOINU
	w55HExvB5FUSFn3+WHqD/m0YTq4YT57QE+btPpA6lIoR6e8+hYjMahAq7GnX+yuM
	oIlnc/MkN9y+R+qEg+1UIvtB48/UTj8zCTUsOMkjuM2R1PWd89pwP2MU1cSC60K5
	Zayaw8HOO6BL8ahlIxXrqCHc9WvcRPK2SSvIqWFldXGs/IhA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnguuq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:05:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9523d235933so37118285a.2
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 19:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908746; x=1798513546; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JwmMchQ6hQE0NuBCUqyZcgrgZruVoIt7rbZDDylJTbE=;
        b=a0/JR0DNTxrDVTG79E+DDgR7O+3o1pnbmfPh/LVZOwnZzUOAfjnV31KgldoOY42jBs
         UKP03MTzDWTyDZAlZhTpnK3ZHcg5AjAEcWLXXEY0TDT9N3ZL315N44qDOOiJq8cyrwnt
         q+MfQpgG+ZL28eHwm9WhUKs8Vcv26HM3V8fWPqRqkF+SN/dF7Gz0yxRNyft5o4eoTnM8
         VJKjDUbLCectTOUGKKP/8QFQOQ6uyrFKD+tIzDZpVPVELOhe0jWel3rmj2Emk4t90X4y
         1h/Bir9rR382dss29qiH1WBOM8LRZxv69oTo9xtj5r5hkNT29ZaXT9wBFSN1M0h6tSI2
         abQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908746; x=1798513546;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JwmMchQ6hQE0NuBCUqyZcgrgZruVoIt7rbZDDylJTbE=;
        b=NeqElJFzrIK6qFnOjmefMlovj9YTlOf5xz5UhN08K2E5F3I+Bjpc2XAr5dvi7xt/WG
         zE5Ux5jbbn6f6zI786QtfJDiwkfavSN+tuaIUj8JOpB1Vhj3Bb/qAVVIRKD2kLiJAG53
         SppGUaKU7G+XM7wqbQSRyLbuuR4F32gi/CgfpVgWkj5OQUUsrnpQgy2mcsSl+kkFLvjs
         9TvIjaNWafCzqaDUyIF826+hVUdCVfL5pGFL46DovYZ/mI8XEMNf55ttNWMshvWGhD/W
         UZgTTJwXnY5O68ELWlf5WpZiKZ07haLD9t8ZRz8OnRomMCmf78o/CjxOUlVqrIhCd6Io
         36PA==
X-Gm-Message-State: AB4q+uE0vGMMYYUrRNwriqU0z8ssDt30m+Qx511Klt++Y/7Orotsps0M
	XTGLp+8OnrNbDQoCSDBFdgIiKP/O9z4pbb2e/4ZfOGwMLQ5BcL+TA19GdsocOjN8eewa03J2H5Y
	cSWwVPe4egBkfTG3WbO62nmAp4CY9PRg3T9c2mPtRVAe3DRN3lQhGm9TJvsGKtV32+g==
X-Gm-Gg: AZFdTZdue2tYYzuo8oI5W7cVdp63weTzrN3527j2+f9u/NSJ7nl5IudR1jtoFnwshVu
	T6U0vDE1yw+pWQIsA/yp0XoDx0eSmrZJUyTCwRzer5W/Gjbg4jGU1jX2fH/hFO8xb83fx278INB
	VBUg+U/uGTNmbpgn1NsaaT1tByqBvPwijHOZMVpc9sVevxdCryFfcKs2nwI5Fi1Kpzf5k/xwa0k
	x/mbEhZTcV6I42OmrPyqGxgGxvADyBis9wTo8Fe9eGBgIV0TSzD91c2r5AtFvic/HWEsuj46maF
	k8l1LIwAnJbmuUhMxdKT+hbonZSdWu2XrT3ZFSy29MmM3bA/Coe532+anWIQeRZbDuT0xS61mT9
	5A0KGhvo7Cg1EIL7i5tb1I4LDgzc4ChlBVrgs/eOU9aKuM19R6P6UX5MI2tFU26xxRJmwi4arBw
	QUs7PLKjzpZSsIV4jSoIzF1MbqRJ0UpmE2DH5+Tazd2lym7+nZhz3BY1GnjszwZ4Bu0Z77W2FM
X-Received: by 2002:a05:620a:198a:b0:956:3c4d:c434 with SMTP id af79cd13be357-9563c4dc499mr70666685a.29.1797908745592;
        Mon, 21 Dec 2026 19:05:45 -0800 (PST)
X-Received: by 2002:a05:620a:198a:b0:956:3c4d:c434 with SMTP id af79cd13be357-9563c4dc499mr70662685a.29.1797908745052;
        Mon, 21 Dec 2026 19:05:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.05.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:05:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/7] media: venus: fix decoding issues found on MSM8996
Date: Tue, 22 Dec 2026 05:05:32 +0200
Message-Id: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAP3oKWsC/22Oy27CMBBFfyXyukYe4yer/kfFYmwmxVVJwJNEI
 MS/1yHbbkY60r3nzlMw1UIsDt1TVFoKl3FooD86kc84fJMsp8ZCK+1UAC0XGmaWIUYngVLUJjo
 09iRa4VqpL/e37Ou4Mc/ph/K0GtbEufA01sd7bYE19694Aamkc2D7oNHtU/gcmXe3GX/zeLns2
 hHH1zZQ6Ta3p6dtVSRkkmuoTIcOslfBJp8gA/YeTQT0OWhve6Uxp2D3ZJSxTfb6A5KSiMkJAQA
 A
X-Change-ID: 20260812-venus-8996-1eb92496a45d
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2683;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Iu17QVcTewyuopvuW4Jno/AYFJQLaHsrcFWytNUaQkw=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bmi/92EU3tLfu5p27znXNz+x3pzIXTjyo7/vrTKTl/p
 bTVq8fNnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYyP2X7H/FM+2EdfbNPvPE
 yt1vj1YdpxLXEpnLMWZdETEVxW5fguU3vG22z13z0rs60WyL/QrzDrn1rz6EGd/P9SjW3FJ5U11
 OJnht52Kb062XimUFPmxN1409/ERo+1o9oUn8Xk+nvFFkMdh4spOnaMNUubDniYv7tZ/579Hyqy
 lWWbzGcHOShm7hxA2G3zJNezdPuXVONGSuzDPzdlZTTu1THvnc/+yfLdkVv/3SNtZMJ86d6aFiM
 dN8VyWyV1+y99aOXfsqUupBZgvXrO9Ovyr7tT+/epzv+GgRR8LZ0hDGyV4t/829ufYkuv+eI1WS
 NPO1eqFXKj9/VvfG+C0ORbqb66Y/lXvJq8R/3qf9ROohAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 86LjwevtwrklAv9B5PZsP-pYgFIJMRvZ
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b29e90a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=xIJJVGTYkSKtZn3Un6UA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX92tPdTJsy0Ta
 ENhPsr93in99e6CZnxp6pPJpr+c5mBHEeukdHzhEdXt0FXttQ3LTIVpEUjnGZCGkK2Q/vweUUGz
 CKmrHp9BTg+coN0TEaTeaC23MJj03Jk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfXyZ8GBWoqObCB
 QPX8nh4H3S6blvPT/a2w8MkNuIYin7N0zfkFdD5Sfpsk/EIakDUCCGpS/fh/HB9tMqmRVw6ga+B
 2kKsnYZpHSPv/d+4/rh/MRvPgCFoIprVgihWPSTfW2Hg6vWm8LJik7Fn4N+iWV90DAHcmDuBvzx
 fb2UrN5ZauZg1FmNiWJZAzFzhc6K/j5y1xMm1AonlEM43l6HLedn+rEP0RPuVWXbnebeo7rI4sy
 sDQvElnCWPwQCZ4lNtlOwPyQuQwbdnezMw7EjQ9KcqaWvfXXWj5K3+D8lIKZcHIB7xsZ8CCidr6
 ixrv4Myvr2hp2VWCXV9nAc9OwuVrj9KJGcAxy3cUWG3RB0WlMGK6DyJocM96w+7a1zZjsuPrLNM
 +ZlZzyQLjQJbxJBwYoaxiTd348daYFWkruFHnrbyHS7RS8dXYMkrWBkkpT5P1kURFCiIR18rgIi
 pVCkt9ef0J3cOBomW4Q==
X-Proofpoint-GUID: 86LjwevtwrklAv9B5PZsP-pYgFIJMRvZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220009

Testing Venus on MSM8996 (DB820c) with fluster revealed several issues
that didn't manifest on other generations of the hardware. The two caps
parsing fixes from v1 have meanwhile landed in linux-next from another
author; what is left fixes frame size enumeration, resolution changes
while the secondary output is in use, a spurious upscale rejection by
the firmware above 1080p, the deferred buffer list outliving
stop_streaming, a runtime PM race that silently resets the SoC, and the
firmware's failure to re-enter split mode within a session. Several of
these also affect Venus 4xx (SDM845).

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Dropped the parse_caps() and parse_raw_formats() size fixes, superseded
  upstream by a51cea23e409 and bd595b745eb7 (Konrad)
- New patch: use struct_size() for the parser property sizes (Konrad)
- Frame size enumeration: reuse the pixel format to codec mapping from
  hfi.c, dropped the frame size numbers from the commit message (Konrad)
- Added fixes for VP9 resolution changes, the 0x1013 upscale error and
  deferred buffers on stop_streaming
- New patches: hold a runtime PM reference in the vdec paths that talk
  to the firmware, and keep a session in split mode once it has entered
  it
- Rebased on next-20261218
- Link to v1: https://patch.msgid.link/20260812-venus-8996-v1-0-6615f82a63b8@oss.qualcomm.com

---
Dmitry Baryshkov (7):
      media: venus: vdec: hold a runtime PM reference while talking to the firmware
      media: venus: drop deferred buffers when streaming stops
      media: venus: vdec: track the OPB size per HFI buffer type
      media: venus: vdec: use the coded resolution for the secondary output
      media: venus: vdec: stay in split mode once a session has entered it
      media: venus: report the frame size of the codec being enumerated
      media: venus: hfi_parser: use struct_size() for the property sizes

 drivers/media/platform/qcom/venus/helpers.c    | 73 ++++++++++++++------------
 drivers/media/platform/qcom/venus/helpers.h    |  2 +
 drivers/media/platform/qcom/venus/hfi.c        |  4 +-
 drivers/media/platform/qcom/venus/hfi.h        |  1 +
 drivers/media/platform/qcom/venus/hfi_parser.c |  5 +-
 drivers/media/platform/qcom/venus/hfi_parser.h | 12 +++--
 drivers/media/platform/qcom/venus/vdec.c       | 64 +++++++++++-----------
 drivers/media/platform/qcom/venus/venc.c       |  7 +--
 8 files changed, 86 insertions(+), 82 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20260812-venus-8996-1eb92496a45d

Best regards,
--  
With best wishes
Dmitry

