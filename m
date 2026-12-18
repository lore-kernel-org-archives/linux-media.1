Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602740;
	b=nY3wN4C66W8LA5xNsG6Y3QpNgaoCxdD9lsTxyKTCnz+oVbmh/UC1+xxIOHmlTl51Etlt
	 S9EgVKwYdvIE6G0fS1qBup5KovsQdv+wQkdWF5L47OWNhicUgh81hYT+u/PYX8WKdQrWa
	 bV3+9L7SZ8aBk7lGR/MB7O8Mk30CIDnbF6/Ph9fbVP2KC92ZW/ZGK4009qk1OmXC/mChL
	 CxMx5mJyXfZwDozF3xZuhNYeiX4llLH9Dz1I2tGARfXBG5LQ4dvXJ1BDXNwr15jYp++Zy
	 aPb6N0TYUt50lubPHBzUTVi0gh5B/hwu9fTumCGnXqbMlYjrZ2XJFDbI19zm+IKk3og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602740;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hiA+lMBj5Nh9lQy3EU4PXmhGf/507/DBZjgYxm/b1bw=;
	b=3L7Dy5HCUDwi5dzDyvmuwsmEuUc+shWt0SVyYSpwwbuY6yXZs0RoiY+Oce/+THmaI8ix
	 zwpTnrayU2Q639FdoZg0mpE/eZymTpJ7Wd2aNl4tYsS/RdNTao7yvCPDpxrchyQNlN1wd
	 PqfhEgfYT4idhjuHuiO+Bk5/VI4qC8AfgZQrUvFrsfPx+jwcbV32lH9eiJX8bf8Wp4y3j
	 ZbKxFJGNdSsQ3QvynSk+oGQjs27MAGWDhQUXHYtHksR7cOI+PrjK9AuwY0lEQUoA+9Rt7
	 USicpIl5HImZrul62dGjAJnVwpnihqRsDQUkOPbCt+skiASzcHkoBSJCBlhWHs3DIrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CnLKwjF9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aiOPWobr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB0D606A6BD
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB0D606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CnLKwjF9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aiOPWobr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICx6ua3972125
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hiA+lMBj5Nh9lQy3EU4PXmhGf/507/DBZjgYxm/b1bw=; b=CnLKwjF9/TvMDazU
	yBOD6oVlPW26umdfLiIjgyBBjwd6AXgXJNZEWIiPd1MU6ZMJa0svWZK+S6wGJIbv
	XkeB24GsNKmhQjFF4gZydG4UlRESEZHzPr9w9mTLNDaGSEli0ZX84jvWBlWOBu8Q
	AfvDJGiTSCkMQpODYK7Xv86gku3SDMNCAUnlR4F8fY4ThRq7Y1PQS/Vi8dCU0EZw
	e3s63gqQ8mjnDtajo0LwLm5+WXRnFDF5svU1daQsWfAO6shltkWmlYVkl8UqYeOX
	Tz+M3nstHszqRWrG4xSgu2tG1fsm1G1nLle4doGdSCLX5fTffMd/2/y5GzSu6Pyc
	R/i0zQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5ang7t7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:38 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd80a5917aso118049137.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 06:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602737; x=1798207537; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hiA+lMBj5Nh9lQy3EU4PXmhGf/507/DBZjgYxm/b1bw=;
        b=aiOPWobr/oDNjEtVRICQqScXMf4G5LYAGxhQ+tRdE/8H2OxTZUkpjALC6Dk6AiPLbR
         OQatAOHqJgVY/ScvLM9lbWlilyuaX8W9o+OKqldRtWgChWDZyRwaULnDIgCriDK7atZe
         y/cY1WQg3+0e40/fggS/yzbMAXuCsBDGx8sCyOYaSDVhDPnegt0gPk9SwYwxRimXEY6r
         k0syVgraWWvlLGamm7aKzlR1FgxnPEhA+hA/6EwySU0tMgwvXgRrZqYTOW+6UZVmbXWn
         MFxEPH4SiEva8HRdOc4R4wvqcK7T3s4vojXrzkxdh/kXLAMcIOyZWvkdk9fu+oBoCZE0
         YCfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602737; x=1798207537;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiA+lMBj5Nh9lQy3EU4PXmhGf/507/DBZjgYxm/b1bw=;
        b=RAnqHD0/eJoyZFsu0Sef/c3i50lfji+gP4cIUMIAJ/vRjM4tuooT79OJzpsLZ5pF+b
         fSch10yk1oZo67OjqjQ0zKylAVt4BWyJoh92FsocVDJNb38dwlEu2zuxHLjOf279f8SJ
         oF8zkCq/N+AYHKhMVJtb97BtyRoNKpfkEVUXDRHx+cGH8Xx3Ge3OEwVXBattZfaQRAd3
         IuQHIhOEW/42HKcO/AVjt33QUWlV7yOmqshUIGFPLUqcNesmMspZ6bs0D9umQHQwP3pi
         ygiTLADGJTV0705hfF2KCsYscKVyE9qp5t4P6R5WQfnoXO87WMUaGlnoQUYUQLiUzxmZ
         PlfQ==
X-Forwarded-Encrypted: i=1; AL+hErGrbV2nwmXLXKnUWgvafm/O80YgCwa5IZdIsrbTuMihcRUEdF7dDoYypJvNJuHYEpailM7tY3PTgldksw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGl5aox1CM1exfj4+LeN3AckMISWj+QEGuLbllWISGyG9xCvOHo
	WiVCbVVwfefm9E6thfgtN9rB5cEs5Q4aGRxsW+BUEBhh1Y/Xkz+0dzTK9F3W6vs3mAbaRC8iMLh
	XGrA/tx1BFAIUXkcE/DuIHzlhZ8INoDDjmBHbdhURT+h8JfDmXWm0NAGyuMgOntf6Gg==
X-Gm-Gg: AZFdTZc+NVqKVKijGoX0T63uYEqb4bZVA9rHJAL30gwt32O0VwEU5n04S4q2i9guLg5
	7TUsAjrFNZyO1xErToKFMdD7teB/s+RDJH82T5wYYbpAbOPqRXKSKAW4yVvPNY/M/JpXYcGa35p
	KVtjojxS/XL50gdfNv4fF/gkPY7MlyJvtycsAcabQBDAkxRhefdxTxx6efxlE5xUKDOpPOv1b7b
	cnRwB6yujEJq7QmqloG2qph/GjzZ93OiKWZvMUTwrMTGQyds2OJ9hEtwdjFdinJdvO6Vrzwk2cM
	G8sa1azyszCQoReP9WqDUSPRAYnWyvUovXu+23zBhuKOMIsW3ovHlz1yj7JP29fmce3i9FRY12q
	eGR8cUoA0CGn7ZNDgOYUi8dGFoEKmNX1ZUGR4gErAlryuL/Cy2N20uFqn48mE8wvsn8oWJAc3wh
	KUB10xt+1NtJl53LnBP1vsk52uAozH+0NnFBnfVRAw2Y8SHBKv9mPoBxm41O1iY03x21bW0zW+
X-Received: by 2002:a05:6102:370c:b0:7d2:7c63:5a08 with SMTP id ada2fe7eead31-7dd6c311dcbmr2441914137.32.1797602735658;
        Fri, 18 Dec 2026 06:05:35 -0800 (PST)
X-Received: by 2002:a05:6102:370c:b0:7d2:7c63:5a08 with SMTP id ada2fe7eead31-7dd6c311dcbmr2441748137.32.1797602734406;
        Fri, 18 Dec 2026 06:05:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20403041fa.20.2026.12.18.06.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:05:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:04:55 +0200
Subject: [PATCH 8/8] media: ci: test venus on sc7180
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
Message-Id: <20261218-media-ci-base-v1-8-61d2f4bc3964@oss.qualcomm.com>
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
In-Reply-To: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=49454;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nbLbVVZgplGxTAg9KozbadzJMtMSdU6BICbgaVJaKW4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJT2YOJqcrDhxdLyfQnumltExSWhJ1oqoQ+LGJ
 CPe5u8/7GuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayU9mAAKCRCLPIo+Aiko
 1WAVB/0XB/hMqmEOvRljXlKcugftT8enkrlkcVYma9e16cElizogTQusEPL1G6SY5YvXczhKjB4
 XvUUjahOD85bKQ/vWxfzXxfSV2eEh8q4eqTRAcAWaMGS38YInvgHY5cMjBiOs0WVpn8PB6GFZUp
 Q+EimhQbG5f56oEqfFqme2D5K3jkwfNS+pOQS82SPOGv0Pk9i3Z1t45BZRFd7pyEnYCky0zxnhI
 WNOpVeNdDvGyoA2rlSLj2la92Tig1tQgOE5YChM1iLIN001KQxlLODt+4g6aI3i5LERFZx3qCjv
 VCuJNuQ/3W13zXkU/W4p0++gF963Z1eEeY0i0aQbZ59ns7X7
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b253db2 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=Q_u1x0ReAAAA:8
 a=EUspDBNiAAAA:8 a=zyHdYXlXxn7m0qo36-cA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=XNJhX_fGXC-CSv008sx5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfXzQDYWS2dv0mS
 lFdY5f6MLRqUpYrsQwO5b15LVMSC+wg0H6ueQEqMt1F2Qlv+AWrNqxZxLJZyT8yhGYudkIgrWQp
 CqIlMOeCxk9167Hiw9mtT24iKWL2AZLiZYzaAh8P91YDEBmg91NQEEuHg9GwDcwwRoaQRIeiJuF
 L6+HddvUCoXXIRxc/7fEGiESnryi1DSE5pzhQrH1Oo9ATTzOfwuzfnGF9dWQ31udmbFS1RuXucX
 ds7FW6zQV3FtmcLanAVJtEoFf4dOjA7h3uvuVLWgi5rgmwnq1y922GieoluHdNA3mcwwfwm0yyD
 6rOpYjMQOxQPH7vEPuGRcwRCap71itvJUedYTCR7mfcls9DyNjzZTIFjnqk1WHhCZB6S4LHM++B
 Ku9YfYFnpWB+CNYnfCBqQKp4UcUd0i2+1/kxaZd5YPM/olNOba87T2hg0yp8ND6TlJQQkrDWKQ1
 Lg5/2Rn0KmcK5rm5REA==
X-Proofpoint-ORIG-GUID: bvgZHBBpbBmWyddXklz1wwJzdRwGvjWg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfXyQCckiIsy4QG
 LB1RSKyxEnpdYTkj9FN5elUA6T9TmYf7Iy6ywROGHCTyfK0nGse83MnlifJRGP2RijMSHElkPch
 +DvCGsGhjWIo599If9vBxZ2TNhhcvmk=
X-Proofpoint-GUID: bvgZHBBpbBmWyddXklz1wwJzdRwGvjWg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055

venus drives the SC7180 video core, and the trogdor Chromebooks in
Collabora's LAVA lab, already used by drm/ci and Mesa, have one. Run
fluster on them: H.264, HEVC, VP8, VP9 and MPEG-2. The FFmpeg job cannot
fail the pipeline, as too many results change from run to run.

The qcom-lava firmware bundle only carries the GPU firmware, so the job
uses the full qcom one for qcom/venus-5.4.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/ci/arm64.config                      |   3 +
 drivers/media/ci/build.sh                          |   1 +
 drivers/media/ci/suites/fluster-sc7180-venus.toml  |  17 +
 drivers/media/ci/test.yml                          |  26 +
 .../ci/xfails/qcom-venus-v5.4-sc7180-fails.txt     | 587 +++++++++++++++++++++
 .../ci/xfails/qcom-venus-v5.4-sc7180-flakes.txt    | 315 +++++++++++
 6 files changed, 949 insertions(+)

diff --git a/drivers/media/ci/arm64.config b/drivers/media/ci/arm64.config
index 82991d05ac5e..763b882c642d 100644
--- a/drivers/media/ci/arm64.config
+++ b/drivers/media/ci/arm64.config
@@ -59,6 +59,9 @@ CONFIG_PHY_QCOM_QMP_PCIE=y
 CONFIG_PHY_QCOM_QMP_PCIE_8996=y
 CONFIG_ATL1C=y
 
+# sc7180-trogdor
+CONFIG_SC_VIDEOCC_7180=y
+
 # sm8650-hdk
 CONFIG_SM_VIDEOCC_8550=y
 CONFIG_USB_CDC_COMPOSITE=y
diff --git a/drivers/media/ci/build.sh b/drivers/media/ci/build.sh
index b852fd8fc9e9..c66bf774dadf 100755
--- a/drivers/media/ci/build.sh
+++ b/drivers/media/ci/build.sh
@@ -21,6 +21,7 @@ arm64)
     DEVICE_TREES="arch/arm64/boot/dts/qcom/sm8350-hdk.dtb"
     DEVICE_TREES+=" arch/arm64/boot/dts/qcom/qrb2210-rb1.dtb"
     DEVICE_TREES+=" arch/arm64/boot/dts/qcom/sm8650-hdk.dtb"
+    DEVICE_TREES+=" arch/arm64/boot/dts/qcom/sc7180-trogdor-kingoftown.dtb"
     DEVICE_TREES+=" arch/arm64/boot/dts/qcom/apq8016-sbc-usb-host.dtb"
     DEVICE_TREES+=" arch/arm64/boot/dts/qcom/apq8096sg-db820c.dtb"
     ;;
diff --git a/drivers/media/ci/suites/fluster-sc7180-venus.toml b/drivers/media/ci/suites/fluster-sc7180-venus.toml
new file mode 100644
index 000000000000..c1ee34c9e5cd
--- /dev/null
+++ b/drivers/media/ci/suites/fluster-sc7180-venus.toml
@@ -0,0 +1,17 @@
+# deqp-runner fluster suite for venus on sc7180.
+
+[[fluster]]
+bin = "/fluster/fluster.py"
+test_suites_dir = "/fluster/test_suites_ci"
+decoders = [
+    "GStreamer-H.264-V4L2",
+    "GStreamer-H.265-V4L2",
+    "FFmpeg-H.264-v4l2m2m",
+    "FFmpeg-H.265-v4l2m2m",
+    "GStreamer-VP8-V4L2",
+    "GStreamer-VP9-V4L2",
+    "FFmpeg-VP8-v4l2m2m",
+    "FFmpeg-VP9-v4l2m2m",
+    "GStreamer-MPEG2_VIDEO-V4L2",
+    "FFmpeg-MPEG2_VIDEO-v4l2m2m",
+]
diff --git a/drivers/media/ci/test.yml b/drivers/media/ci/test.yml
index 678e9bee5add..d7806f10aaaf 100644
--- a/drivers/media/ci/test.yml
+++ b/drivers/media/ci/test.yml
@@ -193,6 +193,32 @@ venus:v4.2-msm8996-ffmpeg:
   # Too many results change from run to run.
   allow_failure: true
 
+# Status: https://lava.collabora.dev/scheduler/device_type/sc7180-trogdor-kingoftown
+venus:v5.4-sc7180:
+  extends:
+    - .lava-fluster:arm64
+  stage: venus
+  variables:
+    BOOT_METHOD: depthcharge
+    DEVICE_TYPE: sc7180-trogdor-kingoftown
+    DRIVER_NAME: qcom-venus
+    DTB: ${DEVICE_TYPE}
+    GPU_VERSION: v5.4-sc7180
+    FLUSTER_SUITE: sc7180-venus
+    FLUSTER_BACKEND: GStreamer
+    FDO_CI_CONCURRENT: 1
+    KERNEL_IMAGE_NAME: "Image"
+    KERNEL_IMAGE_TYPE: ""
+    RUNNER_TAG: mesa-ci-x86-64-lava-sc7180-trogdor-kingoftown
+    LAVA_FIRMWARE: qcom
+
+venus:v5.4-sc7180-ffmpeg:
+  extends:
+    - venus:v5.4-sc7180
+    - .ffmpeg
+  # Too many results change from run to run.
+  allow_failure: true
+
 iris:vpu33-p4-sm8650:
   extends:
     - .use-debian/arm64_test-video
diff --git a/drivers/media/ci/xfails/qcom-venus-v5.4-sc7180-fails.txt b/drivers/media/ci/xfails/qcom-venus-v5.4-sc7180-fails.txt
new file mode 100644
index 000000000000..1b723f6f4f58
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-venus-v5.4-sc7180-fails.txt
@@ -0,0 +1,587 @@
+FFmpeg-H.264-v4l2m2m@BASQP1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CABREF3_Sand_D,Timeout
+FFmpeg-H.264-v4l2m2m@CAMA1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CAMA1_TOSHIBA_B,Timeout
+FFmpeg-H.264-v4l2m2m@CAMACI3_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CAMANL1_TOSHIBA_B,Timeout
+FFmpeg-H.264-v4l2m2m@CAMANL2_TOSHIBA_B,Timeout
+FFmpeg-H.264-v4l2m2m@CAMANL3_Sand_E,Timeout
+FFmpeg-H.264-v4l2m2m@CAMASL3_Sony_B,Fail
+FFmpeg-H.264-v4l2m2m@CAMP_MOT_MBAFF_L30,Fail
+FFmpeg-H.264-v4l2m2m@CAMP_MOT_MBAFF_L31,Fail
+FFmpeg-H.264-v4l2m2m@CANLMA2_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CANLMA3_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CAPA1_TOSHIBA_B,Timeout
+FFmpeg-H.264-v4l2m2m@CVCANLMA2_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CVFC1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CVFI1_SVA_C,Fail
+FFmpeg-H.264-v4l2m2m@CVFI1_Sony_D,Fail
+FFmpeg-H.264-v4l2m2m@CVFI2_SVA_C,Fail
+FFmpeg-H.264-v4l2m2m@CVFI2_Sony_H,Fail
+FFmpeg-H.264-v4l2m2m@CVMA1_Sony_D,Fail
+FFmpeg-H.264-v4l2m2m@CVMA1_TOSHIBA_B,Timeout
+FFmpeg-H.264-v4l2m2m@CVMANL1_TOSHIBA_B,Timeout
+FFmpeg-H.264-v4l2m2m@CVMANL2_TOSHIBA_B,Timeout
+FFmpeg-H.264-v4l2m2m@CVMAPAQP3_Sony_E,Fail
+FFmpeg-H.264-v4l2m2m@CVMAQP2_Sony_G,Fail
+FFmpeg-H.264-v4l2m2m@CVMAQP3_Sony_D,Fail
+FFmpeg-H.264-v4l2m2m@CVMP_MOT_FLD_L30_B,Fail
+FFmpeg-H.264-v4l2m2m@CVMP_MOT_FRM_L31_B,Fail
+FFmpeg-H.264-v4l2m2m@CVNLFI1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CVNLFI2_Sony_H,Fail
+FFmpeg-H.264-v4l2m2m@CVPA1_TOSHIBA_B,Timeout
+FFmpeg-H.264-v4l2m2m@CVPCMNL2_SVA_C,Fail
+FFmpeg-H.264-v4l2m2m@FI1_Sony_E,Fail
+FFmpeg-H.264-v4l2m2m@FM1_BT_B,Fail
+FFmpeg-H.264-v4l2m2m@FM1_FT_E,Fail
+FFmpeg-H.264-v4l2m2m@FM2_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@MR6_BT_B,Fail
+FFmpeg-H.264-v4l2m2m@MR8_BT_B,Fail
+FFmpeg-H.264-v4l2m2m@MR9_BT_B,Fail
+FFmpeg-H.264-v4l2m2m@SP1_BT_A,Fail
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_1_B,Fail
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_2_B,Fail
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_3_B,Fail
+FFmpeg-H.264-v4l2m2m@Sharp_MP_PAFF_1r2,Fail
+FFmpeg-H.264-v4l2m2m@Sharp_MP_PAFF_2r,Fail
+FFmpeg-H.264-v4l2m2m@cabac_mot_fld0_full,Fail
+FFmpeg-H.264-v4l2m2m@cabac_mot_mbaff0_full,Fail
+FFmpeg-H.264-v4l2m2m@cabac_mot_picaff0_full,Fail
+FFmpeg-H.264-v4l2m2m@cama1_vtc_c,Fail
+FFmpeg-H.264-v4l2m2m@cama2_vtc_b,Fail
+FFmpeg-H.264-v4l2m2m@cama3_vtc_b,Fail
+FFmpeg-H.264-v4l2m2m@cavlc_mot_fld0_full_B,Fail
+FFmpeg-H.264-v4l2m2m@cavlc_mot_picaff0_full_B,Fail
+FFmpeg-H.264-v4l2m2m@sp2_bt_b,Fail
+FFmpeg-H.265-v4l2m2m@CIP_A_Panasonic_3,Fail
+FFmpeg-H.265-v4l2m2m@CIP_C_Panasonic_2,Fail
+FFmpeg-H.265-v4l2m2m@CONFWIN_A_Sony_1,Fail
+FFmpeg-H.265-v4l2m2m@DBLK_A_MAIN10_VIXS_4,Fail
+FFmpeg-H.265-v4l2m2m@DBLK_D_VIXS_2,Fail
+FFmpeg-H.265-v4l2m2m@DBLK_E_VIXS_2,Fail
+FFmpeg-H.265-v4l2m2m@DBLK_F_VIXS_2,Fail
+FFmpeg-H.265-v4l2m2m@DBLK_G_VIXS_2,Fail
+FFmpeg-H.265-v4l2m2m@EXT_A_ericsson_4,Fail
+FFmpeg-H.265-v4l2m2m@INITQP_B_Main10_Sony_1,Crash
+FFmpeg-H.265-v4l2m2m@IPRED_B_Nokia_3,Fail
+FFmpeg-H.265-v4l2m2m@IPRED_C_Mitsubishi_3,Fail
+FFmpeg-H.265-v4l2m2m@MAXBINS_A_TI_5,Fail
+FFmpeg-H.265-v4l2m2m@MAXBINS_B_TI_5,Fail
+FFmpeg-H.265-v4l2m2m@MAXBINS_C_TI_5,Fail
+FFmpeg-H.265-v4l2m2m@MERGE_A_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@MERGE_B_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@MERGE_C_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@MERGE_D_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@MERGE_E_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@MERGE_G_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@MVCLIP_A_qualcomm_3,Fail
+FFmpeg-H.265-v4l2m2m@OPFLAG_B_Qualcomm_1,Fail
+FFmpeg-H.265-v4l2m2m@OPFLAG_C_Qualcomm_1,Fail
+FFmpeg-H.265-v4l2m2m@PICSIZE_B_Bossen_1,Fail
+FFmpeg-H.265-v4l2m2m@PICSIZE_C_Bossen_1,Fail
+FFmpeg-H.265-v4l2m2m@PICSIZE_D_Bossen_1,Fail
+FFmpeg-H.265-v4l2m2m@PMERGE_A_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@PMERGE_B_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@PMERGE_C_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@PMERGE_D_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@PMERGE_E_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@POC_A_Bossen_3,Fail
+FFmpeg-H.265-v4l2m2m@RQT_A_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@RQT_B_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@RQT_C_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@RQT_D_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@RQT_E_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@RQT_F_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@RQT_G_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@SAO_C_Samsung_5,Fail
+FFmpeg-H.265-v4l2m2m@SAO_D_Samsung_5,Fail
+FFmpeg-H.265-v4l2m2m@SAO_H_Parabola_1,Fail
+FFmpeg-H.265-v4l2m2m@SDH_A_Orange_4,Fail
+FFmpeg-H.265-v4l2m2m@SLICES_A_Rovi_3,Fail
+FFmpeg-H.265-v4l2m2m@TSUNEQBD_A_MAIN10_Technicolor_2,Crash
+FFmpeg-H.265-v4l2m2m@VPSSPSPPS_A_MainConcept_1,Fail
+FFmpeg-H.265-v4l2m2m@WP_A_MAIN10_Toshiba_3,Crash
+FFmpeg-H.265-v4l2m2m@WP_MAIN10_B_Toshiba_3,Crash
+FFmpeg-H.265-v4l2m2m@cip_B_NEC_3,Fail
+FFmpeg-H.265-v4l2m2m@ipcm_A_NEC_3,Fail
+FFmpeg-H.265-v4l2m2m@ipcm_B_NEC_3,Fail
+FFmpeg-H.265-v4l2m2m@ipcm_C_NEC_3,Fail
+FFmpeg-H.265-v4l2m2m@ipcm_D_NEC_3,Fail
+FFmpeg-H.265-v4l2m2m@ipcm_E_NEC_2,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@MEI,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@MEI.stream16,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@TI_c1_2,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@Tek-5-long_conf4,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@Tek-5.2_conf4,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@bits_conf_lep_11,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@ccm1,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@conf2,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@gi6_bit_stream,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@gi7_bit_stream,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@gi_9_bit_stream,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@gi_stream,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@hhi_burst_long,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@hhi_burst_short,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@ibm-bw,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@mcp10ccett,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@mei_2stream,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@mei_2stream.60f,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@nokia6_dual,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@nokia6_dual_60,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@nokia7_dual,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@ntr_skipped_v3,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@sony-ct1,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@sony-ct2,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@sony-ct3,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@sony-ct4,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-10,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-14,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-14.short,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-15,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-16,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-17,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-18,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-19,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-6,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-7,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-8,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-9,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@teracom_vlc4,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@test,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@toshiba_DPall-0,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@video,Crash
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-008,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-018,Fail
+FFmpeg-VP8-v4l2m2m@vp80-01-intra-1416,Fail
+FFmpeg-VP8-v4l2m2m@vp80-01-intra-1417,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-01,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-02,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-03,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-04,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1436,Fail
+FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1439,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-00.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-01.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-02.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-03.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-04.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-05.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-06.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-07.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-08.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-09.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-10.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-11.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-12.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-13.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-14.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-15.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-16.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-17.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-18.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-19.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-20.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-21.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-22.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-23.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-24.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-25.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-26.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-27.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-28.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-29.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-30.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-31.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-32.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-33.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-34.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-35.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-36.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-37.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-38.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-39.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-40.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-41.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-42.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-43.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-44.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-45.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-46.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-47.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-48.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-49.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-50.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-51.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-52.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-53.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-54.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-55.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-56.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-57.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-58.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-59.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-60.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-61.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-62.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-63.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x08.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x10.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x16.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x18.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x32.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x34.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x64.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x66.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x08.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x10.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x16.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x18.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x32.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x34.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x64.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x66.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x08.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x10.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x16.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x18.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x32.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x34.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x64.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x66.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x08.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x10.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x16.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x18.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x32.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x34.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x64.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x66.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x08.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x10.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x16.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x18.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x32.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x34.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x64.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x66.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x08.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x10.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x16.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x18.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x32.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x34.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x64.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x66.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x08.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x10.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x16.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x18.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x32.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x34.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x64.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x66.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x08.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x10.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x16.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x18.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x32.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x34.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x64.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x66.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-lf-1920x1080.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-03-deltaq.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-03-size-352x288.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-07-frame_parallel.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-08-tile_1x2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-08-tile_1x2_frame_parallel.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-08-tile_1x4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-08-tile_1x4_frame_parallel.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-09-aq2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-09-lf_deltas.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-10-show-existing-frame.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-10-show-existing-frame2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-11-size-351x287.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-11-size-351x288.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-11-size-352x287.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-4.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-2.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-2.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-4.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-15-segkey.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-15-segkey_adpq.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-16-intra-only.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-18-resize.ivf,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-20-big_superframe-01.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-20-big_superframe-02.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_5_1-2.webm,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_7_1-2.webm,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv422.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv444.webm,Fail
+GStreamer-H.264-V4L2@BA3_SVA_C,Crash
+GStreamer-H.264-V4L2@CABREF3_Sand_D,Crash
+GStreamer-H.264-V4L2@CAFI1_SVA_C,Fail
+GStreamer-H.264-V4L2@CAMA1_Sony_C,Fail
+GStreamer-H.264-V4L2@CAMA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMA3_Sand_E,Crash
+GStreamer-H.264-V4L2@CAMACI3_Sony_C,Fail
+GStreamer-H.264-V4L2@CAMANL1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMANL2_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMANL3_Sand_E,Crash
+GStreamer-H.264-V4L2@CAMASL3_Sony_B,Fail
+GStreamer-H.264-V4L2@CAMP_MOT_MBAFF_L30,Fail
+GStreamer-H.264-V4L2@CAMP_MOT_MBAFF_L31,Fail
+GStreamer-H.264-V4L2@CANLMA2_Sony_C,Fail
+GStreamer-H.264-V4L2@CANLMA3_Sony_C,Fail
+GStreamer-H.264-V4L2@CAPA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAPAMA3_Sand_F,Crash
+GStreamer-H.264-V4L2@CVCANLMA2_Sony_C,Fail
+GStreamer-H.264-V4L2@CVFI1_SVA_C,Fail
+GStreamer-H.264-V4L2@CVFI1_Sony_D,Fail
+GStreamer-H.264-V4L2@CVFI2_SVA_C,Fail
+GStreamer-H.264-V4L2@CVFI2_Sony_H,Fail
+GStreamer-H.264-V4L2@CVMA1_Sony_D,Fail
+GStreamer-H.264-V4L2@CVMA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMANL1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMANL2_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMAPAQP3_Sony_E,Fail
+GStreamer-H.264-V4L2@CVMAQP2_Sony_G,Fail
+GStreamer-H.264-V4L2@CVMAQP3_Sony_D,Fail
+GStreamer-H.264-V4L2@CVMP_MOT_FLD_L30_B,Fail
+GStreamer-H.264-V4L2@CVMP_MOT_FRM_L31_B,Fail
+GStreamer-H.264-V4L2@CVNLFI1_Sony_C,Fail
+GStreamer-H.264-V4L2@CVNLFI2_Sony_H,Fail
+GStreamer-H.264-V4L2@CVPA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@FI1_Sony_E,Fail
+GStreamer-H.264-V4L2@FM1_BT_B,Fail
+GStreamer-H.264-V4L2@FM1_FT_E,Fail
+GStreamer-H.264-V4L2@FM2_SVA_C,Timeout
+GStreamer-H.264-V4L2@MR6_BT_B,Crash
+GStreamer-H.264-V4L2@MR7_BT_B,Crash
+GStreamer-H.264-V4L2@MR8_BT_B,Crash
+GStreamer-H.264-V4L2@MR9_BT_B,Fail
+GStreamer-H.264-V4L2@SP1_BT_A,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_1_B,Fail
+GStreamer-H.264-V4L2@Sharp_MP_Field_2_B,Fail
+GStreamer-H.264-V4L2@Sharp_MP_Field_3_B,Fail
+GStreamer-H.264-V4L2@Sharp_MP_PAFF_1r2,Fail
+GStreamer-H.264-V4L2@Sharp_MP_PAFF_2r,Fail
+GStreamer-H.264-V4L2@cabac_mot_fld0_full,Fail
+GStreamer-H.264-V4L2@cabac_mot_mbaff0_full,Fail
+GStreamer-H.264-V4L2@cabac_mot_picaff0_full,Fail
+GStreamer-H.264-V4L2@cama1_vtc_c,Fail
+GStreamer-H.264-V4L2@cama2_vtc_b,Fail
+GStreamer-H.264-V4L2@cama3_vtc_b,Fail
+GStreamer-H.264-V4L2@cavlc_mot_fld0_full_B,Fail
+GStreamer-H.264-V4L2@cavlc_mot_mbaff0_full_B,Fail
+GStreamer-H.264-V4L2@cavlc_mot_picaff0_full_B,Fail
+GStreamer-H.264-V4L2@sp2_bt_b,Crash
+GStreamer-H.265-V4L2@IPRED_B_Nokia_3,Timeout
+GStreamer-H.265-V4L2@PICSIZE_A_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_B_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_C_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_D_Bossen_1,Crash
+GStreamer-H.265-V4L2@TSUNEQBD_A_MAIN10_Technicolor_2,Fail
+GStreamer-H.265-V4L2@VPSSPSPPS_A_MainConcept_1,Crash
+GStreamer-H.265-V4L2@WPP_D_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_D_ericsson_MAIN_2,Crash
+GStreamer-H.265-V4L2@ipcm_A_NEC_3,Timeout
+GStreamer-H.265-V4L2@ipcm_B_NEC_3,Timeout
+GStreamer-H.265-V4L2@ipcm_C_NEC_3,Timeout
+GStreamer-H.265-V4L2@ipcm_D_NEC_3,Timeout
+GStreamer-H.265-V4L2@ipcm_E_NEC_2,Timeout
+GStreamer-MPEG2_VIDEO-V4L2@MEI,Crash
+GStreamer-MPEG2_VIDEO-V4L2@MEI.stream16,Crash
+GStreamer-MPEG2_VIDEO-V4L2@TI_c1_2,Crash
+GStreamer-MPEG2_VIDEO-V4L2@Tek-5-long_conf4,Crash
+GStreamer-MPEG2_VIDEO-V4L2@Tek-5.2_conf4,Crash
+GStreamer-MPEG2_VIDEO-V4L2@att,Crash
+GStreamer-MPEG2_VIDEO-V4L2@bits_conf_lep_11,Crash
+GStreamer-MPEG2_VIDEO-V4L2@ccm1,Crash
+GStreamer-MPEG2_VIDEO-V4L2@conf2,Crash
+GStreamer-MPEG2_VIDEO-V4L2@gi6_bit_stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@gi7_bit_stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@gi_9_bit_stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@gi_stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@hhi_burst_long,Crash
+GStreamer-MPEG2_VIDEO-V4L2@hhi_burst_short,Crash
+GStreamer-MPEG2_VIDEO-V4L2@ibm-bw,Crash
+GStreamer-MPEG2_VIDEO-V4L2@mcp10ccett,Crash
+GStreamer-MPEG2_VIDEO-V4L2@mei_2stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@mei_2stream.60f,Crash
+GStreamer-MPEG2_VIDEO-V4L2@nokia6_dual,Crash
+GStreamer-MPEG2_VIDEO-V4L2@nokia6_dual_60,Crash
+GStreamer-MPEG2_VIDEO-V4L2@nokia7_dual,Crash
+GStreamer-MPEG2_VIDEO-V4L2@ntr_skipped_v3,Crash
+GStreamer-MPEG2_VIDEO-V4L2@sony-ct1,Crash
+GStreamer-MPEG2_VIDEO-V4L2@sony-ct2,Crash
+GStreamer-MPEG2_VIDEO-V4L2@sony-ct3,Crash
+GStreamer-MPEG2_VIDEO-V4L2@sony-ct4,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-10,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-14,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-14.short,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-15,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-16,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-17,Timeout
+GStreamer-MPEG2_VIDEO-V4L2@tcela-18,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-19,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-6,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-7,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-8,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-9,Crash
+GStreamer-MPEG2_VIDEO-V4L2@teracom_vlc4,Crash
+GStreamer-MPEG2_VIDEO-V4L2@test,Crash
+GStreamer-MPEG2_VIDEO-V4L2@toshiba_DPall-0,Crash
+GStreamer-MPEG2_VIDEO-V4L2@video,Crash
+GStreamer-VP8-V4L2@vp80-01-intra-1417,Timeout
+GStreamer-VP8-V4L2@vp80-03-segmentation-01,Timeout
+GStreamer-VP8-V4L2@vp80-03-segmentation-03,Timeout
+GStreamer-VP8-V4L2@vp80-03-segmentation-04,Timeout
+GStreamer-VP8-V4L2@vp80-03-segmentation-1436,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-05-resize.ivf,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-1-2-4-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-1-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-1-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-1-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-2-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-2-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-2-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-4-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-4-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-4-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-4-2-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-2-4-8-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-8-4-2-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-2-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-2-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-2-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-2-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-4-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-4-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-4-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-4-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-16-intra-only.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-18-resize.ivf,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1280x720_5_1-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1280x720_5_3-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1280x720_7_1-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1280x720_7_3-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1920x1080_5_1-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1920x1080_5_3-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1920x1080_7_1-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1920x1080_7_3-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_5_1-2.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_5_3-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_7_1-2.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_7_3-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x240_5_1-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x240_5_3-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x240_7_1-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x240_7_3-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x360_5_1-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x360_5_3-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x360_7_1-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x360_7_3-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x480_5_1-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x480_5_3-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x480_7_1-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x480_7_3-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-22-svc_1280x720_3.ivf,Crash
+GStreamer-VP9-V4L2@vp91-2-04-yuv422.webm,Crash
+GStreamer-VP9-V4L2@vp91-2-04-yuv444.webm,Timeout
diff --git a/drivers/media/ci/xfails/qcom-venus-v5.4-sc7180-flakes.txt b/drivers/media/ci/xfails/qcom-venus-v5.4-sc7180-flakes.txt
new file mode 100644
index 000000000000..928f546acc80
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-venus-v5.4-sc7180-flakes.txt
@@ -0,0 +1,315 @@
+# Known-flaky tests on qcom-venus-v5.4-sc7180. One POSIX-extended regex per line,
+# matched against the full "<decoder>@<vector>" test name. '#' starts a comment.
+
+# Results change from run to run in CI; not investigated yet.
+^FFmpeg-H\.264-v4l2m2m@AUD_MW_E$
+^FFmpeg-H\.264-v4l2m2m@BA1_Sony_D$
+^FFmpeg-H\.264-v4l2m2m@BA2_Sony_F$
+^FFmpeg-H\.264-v4l2m2m@BA3_SVA_C$
+^FFmpeg-H\.264-v4l2m2m@BAMQ1_JVC_C$
+^FFmpeg-H\.264-v4l2m2m@BAMQ2_JVC_C$
+^FFmpeg-H\.264-v4l2m2m@BANM_MW_D$
+^FFmpeg-H\.264-v4l2m2m@BA_MW_D$
+^FFmpeg-H\.264-v4l2m2m@CABA1_SVA_B$
+^FFmpeg-H\.264-v4l2m2m@CABA1_Sony_D$
+^FFmpeg-H\.264-v4l2m2m@CABA2_SVA_B$
+^FFmpeg-H\.264-v4l2m2m@CABA3_SVA_B$
+^FFmpeg-H\.264-v4l2m2m@CABA3_Sony_C$
+^FFmpeg-H\.264-v4l2m2m@CABA3_TOSHIBA_E$
+^FFmpeg-H\.264-v4l2m2m@CABACI3_Sony_B$
+^FFmpeg-H\.264-v4l2m2m@CABAST3_Sony_E$
+^FFmpeg-H\.264-v4l2m2m@CABASTBR3_Sony_B$
+^FFmpeg-H\.264-v4l2m2m@CACQP3_Sony_D$
+^FFmpeg-H\.264-v4l2m2m@CAFI1_SVA_C$
+^FFmpeg-H\.264-v4l2m2m@CAMA3_Sand_E$
+^FFmpeg-H\.264-v4l2m2m@CANL1_SVA_B$
+^FFmpeg-H\.264-v4l2m2m@CANL1_Sony_E$
+^FFmpeg-H\.264-v4l2m2m@CANL1_TOSHIBA_G$
+^FFmpeg-H\.264-v4l2m2m@CANL2_SVA_B$
+^FFmpeg-H\.264-v4l2m2m@CANL3_SVA_B$
+^FFmpeg-H\.264-v4l2m2m@CANL3_Sony_C$
+^FFmpeg-H\.264-v4l2m2m@CAPAMA3_Sand_F$
+^FFmpeg-H\.264-v4l2m2m@CAPCM1_Sand_E$
+^FFmpeg-H\.264-v4l2m2m@CAPM3_Sony_D$
+^FFmpeg-H\.264-v4l2m2m@CAQP1_Sony_B$
+^FFmpeg-H\.264-v4l2m2m@CAWP5_TOSHIBA_E$
+^FFmpeg-H\.264-v4l2m2m@CI1_FT_B$
+^FFmpeg-H\.264-v4l2m2m@CI_MW_D$
+^FFmpeg-H\.264-v4l2m2m@CVBS3_Sony_C$
+^FFmpeg-H\.264-v4l2m2m@CVSE2_Sony_B$
+^FFmpeg-H\.264-v4l2m2m@CVSEFDFT3_Sony_E$
+^FFmpeg-H\.264-v4l2m2m@CVWP3_TOSHIBA_E$
+^FFmpeg-H\.264-v4l2m2m@HCBP1_HHI_A$
+^FFmpeg-H\.264-v4l2m2m@HCBP2_HHI_A$
+^FFmpeg-H\.264-v4l2m2m@HCMP1_HHI_A$
+^FFmpeg-H\.264-v4l2m2m@LS_SVA_D$
+^FFmpeg-H\.264-v4l2m2m@MIDR_MW_D$
+^FFmpeg-H\.264-v4l2m2m@MPS_MW_A$
+^FFmpeg-H\.264-v4l2m2m@MR1_BT_A$
+^FFmpeg-H\.264-v4l2m2m@MR1_MW_A$
+^FFmpeg-H\.264-v4l2m2m@MR2_MW_A$
+^FFmpeg-H\.264-v4l2m2m@MR2_TANDBERG_E$
+^FFmpeg-H\.264-v4l2m2m@MR3_TANDBERG_B$
+^FFmpeg-H\.264-v4l2m2m@MR4_TANDBERG_C$
+^FFmpeg-H\.264-v4l2m2m@MR5_TANDBERG_C$
+^FFmpeg-H\.264-v4l2m2m@MR7_BT_B$
+^FFmpeg-H\.264-v4l2m2m@MV1_BRCM_D$
+^FFmpeg-H\.264-v4l2m2m@NL2_Sony_H$
+^FFmpeg-H\.264-v4l2m2m@NL3_SVA_E$
+^FFmpeg-H\.264-v4l2m2m@NLMQ1_JVC_C$
+^FFmpeg-H\.264-v4l2m2m@NRF_MW_E$
+^FFmpeg-H\.264-v4l2m2m@SL1_SVA_B$
+^FFmpeg-H\.264-v4l2m2m@SVA_BA2_D$
+^FFmpeg-H\.264-v4l2m2m@SVA_Base_B$
+^FFmpeg-H\.264-v4l2m2m@SVA_CL1_E$
+^FFmpeg-H\.264-v4l2m2m@SVA_FM1_E$
+^FFmpeg-H\.264-v4l2m2m@SVA_NL1_B$
+^FFmpeg-H\.264-v4l2m2m@SVA_NL2_E$
+^FFmpeg-H\.264-v4l2m2m@cabac_mot_frm0_full$
+^FFmpeg-H\.264-v4l2m2m@cavlc_mot_frm0_full_B$
+^FFmpeg-H\.264-v4l2m2m@cavlc_mot_mbaff0_full_B$
+^FFmpeg-H\.265-v4l2m2m@AMP_A_Samsung_7$
+^FFmpeg-H\.265-v4l2m2m@AMP_B_Samsung_7$
+^FFmpeg-H\.265-v4l2m2m@AMP_D_Hisilicon_3$
+^FFmpeg-H\.265-v4l2m2m@AMP_E_Hisilicon_3$
+^FFmpeg-H\.265-v4l2m2m@AMP_F_Hisilicon_3$
+^FFmpeg-H\.265-v4l2m2m@AMVP_B_MTK_4$
+^FFmpeg-H\.265-v4l2m2m@AMVP_C_Samsung_7$
+^FFmpeg-H\.265-v4l2m2m@BUMPING_A_ericsson_1$
+^FFmpeg-H\.265-v4l2m2m@CAINIT_A_SHARP_4$
+^FFmpeg-H\.265-v4l2m2m@CAINIT_B_SHARP_4$
+^FFmpeg-H\.265-v4l2m2m@CAINIT_C_SHARP_3$
+^FFmpeg-H\.265-v4l2m2m@CAINIT_D_SHARP_3$
+^FFmpeg-H\.265-v4l2m2m@CAINIT_E_SHARP_3$
+^FFmpeg-H\.265-v4l2m2m@CAINIT_F_SHARP_3$
+^FFmpeg-H\.265-v4l2m2m@CAINIT_G_SHARP_3$
+^FFmpeg-H\.265-v4l2m2m@CAINIT_H_SHARP_3$
+^FFmpeg-H\.265-v4l2m2m@DBLK_A_SONY_3$
+^FFmpeg-H\.265-v4l2m2m@DBLK_B_SONY_3$
+^FFmpeg-H\.265-v4l2m2m@DBLK_C_SONY_3$
+^FFmpeg-H\.265-v4l2m2m@DELTAQP_B_SONY_3$
+^FFmpeg-H\.265-v4l2m2m@DELTAQP_C_SONY_3$
+^FFmpeg-H\.265-v4l2m2m@DSLICE_B_HHI_5$
+^FFmpeg-H\.265-v4l2m2m@DSLICE_C_HHI_5$
+^FFmpeg-H\.265-v4l2m2m@ENTP_A_QUALCOMM_1$
+^FFmpeg-H\.265-v4l2m2m@ENTP_B_Qualcomm_1$
+^FFmpeg-H\.265-v4l2m2m@FILLER_A_Sony_1$
+^FFmpeg-H\.265-v4l2m2m@HRD_A_Fujitsu_3$
+^FFmpeg-H\.265-v4l2m2m@INITQP_A_Sony_1$
+^FFmpeg-H\.265-v4l2m2m@IPRED_A_docomo_2$
+^FFmpeg-H\.265-v4l2m2m@LS_A_Orange_2$
+^FFmpeg-H\.265-v4l2m2m@LS_B_Orange_4$
+^FFmpeg-H\.265-v4l2m2m@LTRPSPS_A_Qualcomm_1$
+^FFmpeg-H\.265-v4l2m2m@MERGE_F_MTK_4$
+^FFmpeg-H\.265-v4l2m2m@MVDL1ZERO_A_docomo_4$
+^FFmpeg-H\.265-v4l2m2m@MVEDGE_A_qualcomm_3$
+^FFmpeg-H\.265-v4l2m2m@NUT_A_ericsson_5$
+^FFmpeg-H\.265-v4l2m2m@NoOutPrior_A_Qualcomm_1$
+^FFmpeg-H\.265-v4l2m2m@NoOutPrior_B_Qualcomm_1$
+^FFmpeg-H\.265-v4l2m2m@OPFLAG_A_Qualcomm_1$
+^FFmpeg-H\.265-v4l2m2m@PICSIZE_A_Bossen_1$
+^FFmpeg-H\.265-v4l2m2m@PPS_A_qualcomm_7$
+^FFmpeg-H\.265-v4l2m2m@PS_B_VIDYO_3$
+^FFmpeg-H\.265-v4l2m2m@RAP_A_docomo_6$
+^FFmpeg-H\.265-v4l2m2m@RAP_B_Bossen_2$
+^FFmpeg-H\.265-v4l2m2m@RPLM_A_qualcomm_4$
+^FFmpeg-H\.265-v4l2m2m@RPLM_B_qualcomm_4$
+^FFmpeg-H\.265-v4l2m2m@RPS_A_docomo_5$
+^FFmpeg-H\.265-v4l2m2m@RPS_B_qualcomm_5$
+^FFmpeg-H\.265-v4l2m2m@RPS_C_ericsson_5$
+^FFmpeg-H\.265-v4l2m2m@RPS_D_ericsson_6$
+^FFmpeg-H\.265-v4l2m2m@RPS_E_qualcomm_5$
+^FFmpeg-H\.265-v4l2m2m@RPS_F_docomo_2$
+^FFmpeg-H\.265-v4l2m2m@SAODBLK_A_MainConcept_4$
+^FFmpeg-H\.265-v4l2m2m@SAODBLK_B_MainConcept_4$
+^FFmpeg-H\.265-v4l2m2m@SAO_A_MediaTek_4$
+^FFmpeg-H\.265-v4l2m2m@SAO_B_MediaTek_5$
+^FFmpeg-H\.265-v4l2m2m@SAO_E_Canon_4$
+^FFmpeg-H\.265-v4l2m2m@SAO_F_Canon_3$
+^FFmpeg-H\.265-v4l2m2m@SAO_G_Canon_3$
+^FFmpeg-H\.265-v4l2m2m@SLIST_A_Sony_5$
+^FFmpeg-H\.265-v4l2m2m@SLIST_B_Sony_9$
+^FFmpeg-H\.265-v4l2m2m@SLIST_C_Sony_4$
+^FFmpeg-H\.265-v4l2m2m@SLIST_D_Sony_9$
+^FFmpeg-H\.265-v4l2m2m@SLPPLP_A_VIDYO_2$
+^FFmpeg-H\.265-v4l2m2m@STRUCT_A_Samsung_7$
+^FFmpeg-H\.265-v4l2m2m@STRUCT_B_Samsung_7$
+^FFmpeg-H\.265-v4l2m2m@TILES_A_Cisco_2$
+^FFmpeg-H\.265-v4l2m2m@TMVP_A_MS_3$
+^FFmpeg-H\.265-v4l2m2m@TSCL_A_VIDYO_5$
+^FFmpeg-H\.265-v4l2m2m@TSCL_B_VIDYO_4$
+^FFmpeg-H\.265-v4l2m2m@TSKIP_A_MS_3$
+^FFmpeg-H\.265-v4l2m2m@TUSIZE_A_Samsung_1$
+^FFmpeg-H\.265-v4l2m2m@VPSID_A_VIDYO_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_A_ericsson_MAIN10_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_A_ericsson_MAIN_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_B_ericsson_MAIN10_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_B_ericsson_MAIN_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_C_ericsson_MAIN10_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_C_ericsson_MAIN_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_D_ericsson_MAIN10_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_D_ericsson_MAIN_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_E_ericsson_MAIN10_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_E_ericsson_MAIN_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_F_ericsson_MAIN10_2$
+^FFmpeg-H\.265-v4l2m2m@WPP_F_ericsson_MAIN_2$
+^FFmpeg-H\.265-v4l2m2m@WP_A_Toshiba_3$
+^FFmpeg-H\.265-v4l2m2m@WP_B_Toshiba_3$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@att$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-002$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-004$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-005$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-006$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-007$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-009$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-010$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-011$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-014$
+^FFmpeg-VP8-v4l2m2m@vp80-01-intra-1400$
+^FFmpeg-VP8-v4l2m2m@vp80-01-intra-1411$
+^FFmpeg-VP8-v4l2m2m@vp80-02-inter-1402$
+^FFmpeg-VP8-v4l2m2m@vp80-02-inter-1418$
+^FFmpeg-VP8-v4l2m2m@vp80-02-inter-1424$
+^FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1403$
+^FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1410$
+^FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1413$
+^FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1414$
+^FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1425$
+^FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1426$
+^FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1427$
+^FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1432$
+^FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1435$
+^FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1437$
+^FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1442$
+^FFmpeg-VP8-v4l2m2m@vp80-04-partitions-1404$
+^FFmpeg-VP8-v4l2m2m@vp80-04-partitions-1405$
+^FFmpeg-VP8-v4l2m2m@vp80-04-partitions-1406$
+^FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1428$
+^FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1429$
+^FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1430$
+^FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1434$
+^FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1440$
+^FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1443$
+^FFmpeg-VP9-v4l2m2m@vp90-2-01-sharpness-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-01-sharpness-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-01-sharpness-3\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-01-sharpness-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-01-sharpness-6\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-01-sharpness-7\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-02-size-130x132\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-02-size-132x130\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-02-size-132x132\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-02-size-178x180\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-02-size-180x178\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-02-size-180x180\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-196x196\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-196x198\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-196x200\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-196x202\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-196x208\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-196x210\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-196x224\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-196x226\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-198x196\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-198x198\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-198x200\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-198x202\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-198x208\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-198x210\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-198x224\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-198x226\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-200x196\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-200x198\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-200x200\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-200x202\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-200x210\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-200x224\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-200x226\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-202x196\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-202x198\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-202x200\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-202x202\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-202x208\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-202x210\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-202x224\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-202x226\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-208x198\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-208x200\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-208x202\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-208x208\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-208x210\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-208x224\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-208x226\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-210x196\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-210x198\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-210x200\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-210x202\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-210x208\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-210x210\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-210x224\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-210x226\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-224x196\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-224x200\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-224x202\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-224x210\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-224x224\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-224x226\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-226x196\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-226x198\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-226x200\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-226x202\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-226x208\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-226x210\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-226x224\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-03-size-226x226\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-05-resize\.ivf$
+^FFmpeg-VP9-v4l2m2m@vp90-2-06-bilinear\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-08-tile-4x1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-08-tile-4x4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-08-tile_1x8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-08-tile_1x8_frame_parallel\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-12-droppable_1\.ivf$
+^FFmpeg-VP9-v4l2m2m@vp90-2-12-droppable_2\.ivf$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-2-4-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-4-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2-4-8-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8-4-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-19-skip-01\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-19-skip\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_5_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_7_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_7_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_5_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_7_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_7_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_7_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_7_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_5_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_7_1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-22-svc_1280x720_1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-22-svc_1280x720_3\.ivf$
+^GStreamer-VP8-V4L2@vp80-01-intra-1416$
+^GStreamer-VP8-V4L2@vp80-03-segmentation-02$
+^GStreamer-VP9-V4L2@vp90-2-15-segkey\.webm$

-- 
2.47.3

