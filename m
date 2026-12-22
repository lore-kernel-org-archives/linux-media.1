Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946913;
	b=rE+TqepMiU2G6gcIef/xkqjU73VoWgOg/9oqTAIrDMHPyjburPgwpp0MvFKvzsFJ2A2C
	 nOm1rb+eTMAFQbeeY99Ab0GYWT5OWmISPAvsq8OB1jfwjCufLDN7gAzFKlmBgqYEIAKUI
	 nDfmRxwoSF8IVghvwWtzgimusHbEKefeEzNu6w1W9UiNLWcQReTlZDO9Pzm4ux7TKf+21
	 2w7006rxWUrpXCX6jYqZd2D890ydSwxfw6skq8HHb62w1T9S7KCy8zzDzWcKTv9K/oT1T
	 Tq86Ap4anJbrE5Qah3sbjTy5wCa350At70G+4m+WDALpIn/sMeIf02eGxqB+7fVEGaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7x/OSg4UUA4SUPt+m85K6ksHrgOM5PKCi+3oqTRdZug=;
	b=jrPWDZ6hZ9BElSeGxjKiIeuUsfh3sil11jMeSvbHJK6R650WbRBtznGEPVABtKOS50Fd
	 Bg5FNuvdBsRtJHeyeI0Dk8nc3MSwwMtvxt0JQ9kXmPEZhbHxmFLLScKx2SPVwehQLGpMa
	 zCI043BgrP+uEcV+y3av7qWK0mQJXp55/lIHzA5A52X9LwgxJWN/PJAp3QpudwLDuBZBu
	 ytUdOnkSIKqhmMltplkgCuXilJ30qhm2RGajoMeOJjDB1EBphQIYV+rzrEJQyci78NcB1
	 yosyBFvvY8Pj1QLNKf4uPzTQ7mH2zPAocy3OegoxenK7kaXh502LA8iSQRjIvAG7zgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=polMP2wy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TQMMfz3Q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C35606A333
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 13:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C35606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=polMP2wy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TQMMfz3Q
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXejx2614568
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 13:41:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=7x/OSg4UUA4SUPt+m85K6k
	sHrgOM5PKCi+3oqTRdZug=; b=polMP2wyYyk/iQux/tKsxR/+eWj3YwmRrIdzUA
	QNawuvzCVHRAPK4oBxKZj1EqzPp99sTLs/iGu604ohI/IOjceuIcW81zSoxynnB4
	eBb/AZlCelUlnUrkoWpBUZjOocNt35Dwp1PkscG+6BZT71fRxzQE6ilMY4I19WUy
	R+tZ1Cg297ipX6IyHYNNdvwVjF5WSIWhMQ1vm5tRxmQWfcDNT1CD29pN4Ke5rmwP
	XBhcrDdX66osagfAHVcM+G0Qy+FCZKHDarjYjtdDjqzcEBfQyaDn0OcWEcEJYJDr
	6bD2Uy4GoWMcL7a8/80pouv97Ib3nwNeaQ4T7iYhmySj+6gQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvatxv6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 13:41:51 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so135635185a.0
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 05:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797946911; x=1798551711; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7x/OSg4UUA4SUPt+m85K6ksHrgOM5PKCi+3oqTRdZug=;
        b=TQMMfz3QM8YxVe/NKIH+IHWtgApUyph4tRqA0UWtTiFDhcT3jJNKqFL27np1AHoEzI
         EzZ17LyT28lwWpH85e5OJkmqLEkghU9QMTdnddLw5JHHjh4/Kgxjpa42XrIxUOcOJriv
         9t3/yUO4FFxIYAogPhiRmXoWRHMl71muFxZY4bgQPyn+tTM1CJLLkJLcWjqRzE3rvImK
         xks5A87EPwOXiZBdY85H6UMeVtVBokr7LulS3DUMCual81lceSSrxtYLrrNqPYY5jzBE
         9Qp7BUwcioWzLD6HEzt0fKKIdo8dpsekE6nKgSUwEpSKaoqYHPMKpAOLYN2ImKTkW/tH
         hs1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946911; x=1798551711;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7x/OSg4UUA4SUPt+m85K6ksHrgOM5PKCi+3oqTRdZug=;
        b=B2ehC9UOU6dVcmx2Waks/XsKf2lT4XykNV0tV2dSMR9ZDQ2Ov9CBuIJjrAHUPKfYK/
         JblJeCjeO6/4QeXtJcu7ba/mrs+GeUEPvDgci0aHhxrlNpxRHZIsf2KuS3NJ2nxZFrCs
         fmTxJHP2sMeIdVAfVD2y6Z2MSpJ83mOng9zl5R0kp1JJ7CtIxjj/zRishYW67KDDAvad
         CiBx/+Lxz9nUcwJo3wG2v9z2eD1Jn2BiWvhd++tx1ObowwaySZlKdHrXvS3nYT8ulX1I
         Oi4r9MuZ4IHgFmOcu8ZrKP/oxg5K4OGqJpGuK+gbYbYC0NMGN6p2xOhcHjXew5yTtN0j
         y4RQ==
X-Forwarded-Encrypted: i=1; AL+hErEv0eZc4jK/r1HQVEO0B6emGJYUt65oal587Kl+2IfYPOdEic+nILoqZN+CGcmBVgT1CzqlPB1tgEuKuw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHEe5yf5RvIYy7PjQWIIX0F55KbB+caQ6ksc5Nj5YcMUA9wTfm5
	QYabBgbVxHK+TgWT7PRMMMy4ZATjWPqMOtvypr5nJqFrx9hyMXi7oZi7HGjzsKtZAZb+miRnfpF
	kKz7nxMOM2rYDMSuUjB+EscpRdi3eWBQ7iyNPxMO/cq5wWOJGDVXxeqFfXZ7tKGqC2g==
X-Gm-Gg: AZFdTZdJ6M8e0jYxuMY79RehBv2zyPSftoUlMSYIFUkIWWYKyp5pf8QbR/fZ9qDZ7E7
	VBwAAS+5aB4j9ayBUOoVGKfHdTPN7lIejt4hC1VWqTz448En2HgieS/OYuh33R1VhIb7aavCVhd
	4jfapqLxTp1Wu4i8ZzHq1quvKe7FzcKc6AWR8wXNlRn/BC97WCKlZ9+EXWkjFGLMUEZembHB4WV
	7PxmlA9l9+n+8DBmP5FR4j2STTmRjAghLjJ63/J5UK76GRLka6hIRT9SEEfysj4D8eknri9opno
	w7U3fNJJ9yQOMclU5O3DYpJARX0bFTsLCsiiTXaHTB1bx0vupyCMc0RhTE6QJa3q/IHqVDRfIKS
	JqcRuQ0cJf/z3WjnWk1DuUT4O6i+3Axn6Ocyi6PghRFTBhVFapOih36/KeBxuwJUPFHpKhiEfLO
	k9ZGvukcOKF0eUpffwiLDNGXoRpq/lOposasL06hvJRd1frKOs8gEvynzlQMWj1+SQfm/58UOpe
	xHDOFJi9VEuzQ==
X-Received: by 2002:a05:620a:4109:b0:93e:f9ba:6902 with SMTP id af79cd13be357-95628aaaea3mr331635785a.9.1797946910709;
        Tue, 22 Dec 2026 05:41:50 -0800 (PST)
X-Received: by 2002:a05:620a:4109:b0:93e:f9ba:6902 with SMTP id af79cd13be357-95628aaaea3mr331629985a.9.1797946910244;
        Tue, 22 Dec 2026 05:41:50 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4944283f8f.15.2026.12.22.05.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:41:49 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v2 0/2] media: qcom: camss: Fix buffer overruns on
 line-based video nodes
Date: Tue, 22 Dec 2026 14:41:42 +0100
Message-Id: <20261222-fix-camss-height-clamping-v2-0-0cf6d4c118f2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQqDMBBFryJZd8SEUKSr3qO4iHFiphhjMyot4
 t0b7QW6+fDg/f83wZgIWdyKTSRciSmOGdSlENabsUegLrNQlbpKpSQ4eoM1gRk8Uu9nsIMJE40
 9aCc70xnbaoci96eEWT63H82PeWmfaOdj8DA88RzT5zxf5eH987NKkFDVTredqhGtvkfm8rWYw
 cYQyhyi2ff9C8NajhHbAAAA
X-Change-ID: 20261221-fix-camss-height-clamping-4f1dadacb4fe
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: vijay.tumati@oss.qualcomm.com, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a7e1f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=wrLyjG2ZGaWn_AwD7_EA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX49DKsIjyxPyx
 UgbvMHtrrAT39lR1Wz9xk9EF3nQNp1z32+ju3dxC0DYaTzY6KVksJpFBGTOZlAG6AaeSBXcplvh
 hC5vPFPYyFQmeSe0aJheNT82TNUoccPYJ7iK5g83bIzWcmXlt2FqDm0IBB5kzWDZ7b+IrVXuzOy
 kKsR4iu/1+tQ56OyT/YeDOox14a1SlgUBFSVLkXXH89N6/2Rs+HIRQ5zophxZX2O9e4ZWHmWI9O
 lPjxV1WqRdqH07AelZVES3WpHQyrE2MUzhJqZ4R0EXLOEkdyU11Bv514Rh26Jc7L0QqQmILIJ1A
 wTknr9cSSgRCwfXAhLlUcUmSf2RruUEkelILBOUwfTkzpyo56wVas7bAbc5IYG4gh8+gaoUMxIK
 4pM0KIs2Df9nDhqTa8DyfUkcc5sSxU4KZgaooFsTY4QHte1QhpJSB+bpo+lEnAGPHMi5Xl+kvDx
 P8lTwr9G8eOMAXpDkWA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX8eGQXj5IjRHz
 Mo/YaLLZOc6SQtnaHI2CBTKagJAXb+BdhRpP/s+jv0EDAMn8A7PNiyf6vwkejfGpqIcYUnef3Rn
 hulyeRkG++4nGxAVvAExhhSd/SM/GWo=
X-Proofpoint-GUID: h5UqAD-RXurYgK6FN3n4uj3SMNWHRIrz
X-Proofpoint-ORIG-GUID: h5UqAD-RXurYgK6FN3n4uj3SMNWHRIrz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037

On line-based (PIX) video nodes, __video_try_fmt() can return a format
whose sizeimage is smaller than what the VFE write masters are
programmed to write, so the hardware can DMA past the end of the
capture buffers:

- The frame height is clamped to the RDI limit (8191) while sizeimage
  is capped to the PIX limit of 4096 lines. For example, a UYVY
  8192x4097 request returns 8191x4097 with a sizeimage of 67100672
  bytes (4096 lines of 16382 bytes), while the frame needs 67117054.

- The sizeimage cap counts image rows, but semi-planar formats store
  luma and chroma in the same memory plane. NV12 frames taller than
  2730 rows, or NV16 frames taller than 2048 rows, get a truncated
  buffer and the chroma plane is written past its end. Odd NV12
  heights are also one line short, and a requested bytesperline can
  be rounded up to 65536, overflowing the 16-bit write master stride.

Patch 1 clamps the height to the PIX limit. Patch 2 reworks the plane
size computation with helpers counting the lines of each memory plane,
and bounds bytesperline to an aligned maximum.

Both issues date back to the introduction of line-based outputs, the
patches are tagged for stable.

Tested on QCM2290 with a VIDIOC_TRY_FMT/S_FMT coherence test checking
the returned stride and plane sizes for every format, size and stride
limit.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v2:
- Fix sizeimage truncation for semi-planar formats (NV12/NV21/NV16/NV61),
  the cap is now in memory plane lines instead of image rows (Vijay)
- Round up plane lines for odd heights
- Clamp the requested bytesperline to an aligned maximum before rounding
- Add camss_format_get_plane_bpl() and camss_format_get_plane_lines()
- Link to v1: https://patch.msgid.link/20261221-fix-camss-height-clamping-v1-1-08f4bd28eec4@oss.qualcomm.com

To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Hans Verkuil <hverkuil@kernel.org>
To: Todor Tomov <todor.too@gmail.com>
Cc: linux-media@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org

---
Loic Poulain (2):
      media: qcom: camss: Fix frame height clamping for line-based video nodes
      media: qcom: camss: Fix plane size computation for line-based video nodes

 drivers/media/platform/qcom/camss/camss-format.c | 34 ++++++++++
 drivers/media/platform/qcom/camss/camss-format.h |  5 ++
 drivers/media/platform/qcom/camss/camss-video.c  | 84 +++++++++---------------
 3 files changed, 71 insertions(+), 52 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261221-fix-camss-height-clamping-4f1dadacb4fe

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

