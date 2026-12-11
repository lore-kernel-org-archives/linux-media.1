Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975337;
	b=PI4jgRoI0ifl46P0r7GwJVgbzRg7Axbkm5OC+qnOsSSfs5ziw1ffcBUUAa+7hQSVoCXG
	 WSmXZyJnaoPMb+Za+TiLz1HLAIVFK8FPkeEtQNwmoYYbsXZHjBU2XuBm6SeJJKVb9FetN
	 neIi8IB4idxsEBgoMZLz3YIE8158kPQt9OC3XeqiGf0OQcc2WWUl9pdR4riHTxIyC97IO
	 /0EwBgLU+ayLyF0+phPK1EkiCvlmtPLxo+MVIO9A4ZSWTCreAAnkBsWQaW1AXXduA1Ob2
	 Z+Kn/1i7zdQ9gWihYGQUDZq8i6gZNWXp3hVFHgICpQYRO9iAhSj3RkYRmJvggNkZZlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975337;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=EKnrzQnfwL3rU+MGJ1D5ELvL5nPHmO2np8JZXN5vGnM=;
	b=lpjoavOYCeeBK9k6xVtj5JbYTn2JbQ3x6mB0tvuOxHvKtTjccvsX86LXbOi3c5yTVK4Z
	 PikWkxGIKky8IlHdYmwjGP8RztfZLrVONb9ge4A7gfhz7Jyb3bC84KDeLZXD9z/3DgO//
	 NSHfuKFxZxnBqm/gzCPq2LWt+FVn4G+wjFqArb9OCvKCfDBV3xykMdQOoqjdT8rSJBSLH
	 XhUriDbvPxlA4447aY/C5xPEZ9QK1l75hPAOGoIOIE9/P9SBoYfyXD9YuQ/A9VWOo2ZBm
	 ODCnWjXVsdTEnb4eCT4tRH5fW+Jes8X/noqG9UapIVF8gC5tUkL4E7GdnCiw5SlegtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523E1606A31A;
	Fri, 11 Dec 2026 07:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 523E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1796975316td319da0e
X-QQ-Originating-IP: NOQTo270C951AW5GNuPruVkCG7n0YbEdq7I+lFLU7T4=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 15:48:27 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1881764864740047276
EX-QQ-RecipientCnt: 20
From: Xilin Wu <sophon@radxa.com>
Subject: [PATCH v3 0/5] media: iris: HFI gen2 features and fixes for VA-API
Date: Fri, 11 Dec 2026 15:48:22 +0800
Message-Id: <20261211-iris-va-fixes-v3-0-41b1b1b554d4@radxa.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0K6tqadYqmuvIdxUcogYyKYFhsM4
 e62uNCYuHyZ/97MLKAnDOxQzMxjpEBDn0BtCuY621+QU5OYgQAtBew5eQo8Wt7ShIEbaVAIXVk
 LhiXn7nE9JOV0fnN41Fd0Y47kRUdhHPxzfRhl3v1rR8kFL0sLlVFtZaA+ettMduuGG8vtCB9bQ
 vVrQ7KV2aHRSjuA5tteluUF1uB8dPoAAAA=
X-Change-ID: 20261029-iris-va-fixes-818e0067aa28
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 dragon@radxa.com, Chris Obbard <chris.obbard@oss.qualcomm.com>, 
 Deepak Sikri <sikrid@qti.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Loic Minier <loic.minier@oss.qualcomm.com>, 
 Jason Pettit <jason.pettit@oss.qualcomm.com>, Xilin Wu <sophon@radxa.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, sakimidare <ssmzhn@163.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4448; i=sophon@radxa.com;
 h=from:subject:message-id; bh=rPQEfigdy/9JH3SA78tHj+/mfYCAkXZsbTHsKp4PVsc=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNnSq848ij9abqs2hVddKvPBoe8HtD5m7vXb2uO1Qzx56
 ap8iZfbO0pZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAExEdj4jwzebyHTl7Z08L4zO
 vsrwLPvyzVYvKcX3E9uv8/Y/T1+Q+sbwV8aX5+ny1n+LMxsFxJTXbWG59Tz/YI9S+qbZplHr1eS
 j+AE=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: ONeCszOCk2GVEGVHrtwcbLjtMBryB8Q20v5GRpuhNG5k6LqxiLneqhKV
	xnWRBqS9x51xYGp9IDaJ7HvrZ19Kk27zgXKoV1CDdANNICHyfv4KQ7Ln+biT/gar3Iv2YRb
	HZBVtssARE0dt1HCdFjHDeBbpnGFkOwzFcA+g5KCN4Fdm87GFFLpyEprXQeFQO6wwL77325
	H48CMsuQIYYLfZOsh/gYguWLMBUnXWrqfP0AKxOa3qHpLE7g/M90XhF7ATPV+Y5IIwXvUkK
	0OosdGTUMsIL50wYFZ7Iu8Yi9ddlma1Gj5I2hyFAQ3UKKoMsvpIh4lDYlO8s1DE5M3RODhc
	I5HXsjZslYchCtH+csQkHa//9jrCVmQXzZnnOBkKMXM+EPX8tIC3yqAb3owDNwN8vE2ArI/
	nGhVMHgOTToR/kk8F9h0FMXebsJHqn/4+VAqvY1mdJOyrF0xvX7LZMeBMYCAxlm//PpiAIN
	ENgbWwJ0wIMpiwSxQWPqwN5ZG7tDC5uhNVyhgqiOzd/xksqdzlNVxxaW8PEQ1W0wx6EFgHD
	S8QsunIgnWog+VGPew9LtVSKK9eDtrDaFikFadbLhguDMyf2OLCkkt+EnGrxMgmJ2KkVDaf
	Rmre9UQJ6KLOGusRHzSstKy7LvCaZemUzNlhlbMG0uG4GFSxqsaycX0UL6YYpSk9YpoRnkX
	jfNiuqOUKV4szE7KOxeOUO5i6RVmACPd2PN/dYMV2xFO/KGjf/brLRn+fctGKyalIMzll9B
	W204PzbBhHBrPyXjGB7P17nRcenUNINAXygD2Fc5g6XD43X6wFK9vAB2+Yk9fD7X4aqow8p
	9/7rkoOd9mtW2FpW2NWNgzrgQcve3z4ZP4aR+ihAjuy4eqlJU/+fjGGQuBkawatanUbcZOB
	esSXRN8whrIqKxIsCUEJoMaiIADNspGweKBMkJsOSGwrFStYjyaCnDWVSX9FWvRfnmepgoU
	Q1OWQp988iUf6XPrkMgOC02tuWkxNd3yojjPo7UimOBohbIhirlzjEht6Ger5dBfdvJoNU9
	Xwq6H66c8I5JULEtKgi7nZPtW5xGVZfYD/uG2Jt5kNcTGCausN
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

This series adds features and fixes to Iris HFI gen2 to support
qcom-va-driver [1], a userspace VA-API backend for the V4L2 stateful codec
interface.

It enables decode-order output and larger CAPTURE buffer pools for VA-API
clients, and exposes encoder deblocking controls. It also fixes
error-buffer timestamps and handling of non-display AV1 and VP9 pictures,
which affect both VA-API and direct V4L2 clients.

[1] https://github.com/radxa-pkg/qcom-va-driver

Fluster results on SC8280XP (Radxa Dragon Q8B) with the HFI gen2
firmware (video-firmware.2.4.2) and the GStreamer 1.28.9 V4L2 decoders,
on a v7.3.6 based tree carrying this series, with and without patch 5:

  Test suite        Decoder               without 5/5  with 5/5
  VP9-TEST-VECTORS  GStreamer-VP9-V4L2        201/305   232/305
  JVT-AVC_V1        GStreamer-H.264-V4L2       77/135    77/135
  JCT-VC-HEVC_V1    GStreamer-H.265-V4L2      141/147   142/147

Patch 5 fixes these 30 VP9 vectors, with no regressions:

  vp90-2-02-size-lf-1920x1080
  vp90-2-07-frame_parallel
  vp90-2-08-tile_1x2, vp90-2-08-tile_1x2_frame_parallel
  vp90-2-08-tile_1x4, vp90-2-08-tile_1x4_frame_parallel
  vp90-2-09-aq2, vp90-2-09-lf_deltas
  vp90-2-10-show-existing-frame, vp90-2-10-show-existing-frame2
  vp90-2-11-size-351x287, vp90-2-11-size-351x288, vp90-2-11-size-352x287
  vp90-2-14-resize-10frames-fp-tiles-* (all 14)
  vp90-2-15-segkey_adpq
  vp90-2-20-big_superframe-01, vp90-2-20-big_superframe-02

The HEVC difference is PS_B_VIDYO_3 timing out once in the run without
patch 5; it is not related to this change. AV1 was not tested, as the
SC8280XP VPU does not decode AV1.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
Changes in v3:
- Patch 1: set HFI_PROP_DECODE_ORDER_OUTPUT through the .set callback of
  the cap instead of adding it to the input config params, which are
  also used as the subscription list (Vikash)
- Patch 1: add the controls to all HFI gen2 decoder cap tables, not only
  SM8550 (Vikash). Only tested with the SM8550 caps (SC8280XP with HFI
  gen2 firmware); Milos and gen2 AR50LT are untested. Dropped the
  Tested-by, as the implementation changed
- Collect tags
- Link to v2: https://patch.msgid.link/20261127-iris-va-fixes-v2-0-385e8636c22d@radxa.com

Changes in v2:
- Patch 1: move the new caps entries and switch cases to the end, to
  match the enum order (Vishnu)
- Patch 1: describe the controls as feature parity with Venus
  (Nicolas)
- Patch 2: add OUTPUT_BUF_HOST_MAX_COUNT to the HFI gen2 decoder caps
  and size the CAPTURE queue from it, instead of checking the
  firmware data (Nicolas). Dropped the Tested-by, as the
  implementation changed
- Collect tags
- Rebase on next-20261126
- Link to v1: https://patch.msgid.link/20261029-iris-va-fixes-v1-0-44a2783f782b@radxa.com

To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
To: Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Bryan O'Donoghue <bod@kernel.org>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

---
Xilin Wu (5):
      media: iris: support decode-order output on HFI gen2
      media: iris: allow larger capture buffer pools on HFI gen2
      media: iris: Add deblocking filter controls for HFI gen2
      media: iris: Preserve timestamps on error buffers
      media: iris: Recycle decoder buffers for non-display pictures

 drivers/media/platform/qcom/iris/iris_buffer.c     |   3 +-
 drivers/media/platform/qcom/iris/iris_ctrls.c      |  93 ++++++++++
 drivers/media/platform/qcom/iris/iris_ctrls.h      |   1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 197 +++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h   |   2 +
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |  11 +-
 .../platform/qcom/iris/iris_hfi_gen2_defines.h     |   9 +
 .../platform/qcom/iris/iris_hfi_gen2_response.c    |  47 ++++-
 .../platform/qcom/iris/iris_platform_common.h      |   8 +
 drivers/media/platform/qcom/iris/iris_vidc.c       |   8 +
 10 files changed, 373 insertions(+), 6 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261029-iris-va-fixes-818e0067aa28

Best regards,
--  
Xilin Wu <sophon@radxa.com>

