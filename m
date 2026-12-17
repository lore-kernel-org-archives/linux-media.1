Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514554;
	b=Eoc7N2b40TsI4viDBCjOc+n4uQqscOvpXcndmRcnwhUS0NVNfYohWQA+DwrYu5Wy1zg+
	 0aXMIsIp4pqUVjQ8157HG4EuUPuVdx7N3ZF9bMqozDcuuaFDQTiAP1ePAVAzfW+m5Qhle
	 mh0ClZPWZo5tWkUoYjhYpAis6vtDZDWc1fI/lTkrJD57mXrK/g16urgh4BTYSvn10LKJj
	 QRVOKTRQKSkzJq5S/kuilRUKyaPzyISIPFI1gCxYmEwqe/MlwxTjg/s2rdSH0aHJtxVUl
	 qJcg9iaOpRaZbGdIhZrldp4zZ46cpqHTPaKeKD4iPRUtdUnBlbI2TQ3hSl9LbwXCLTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514554;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ydTkryKyEMCJW5cB2DH1hbSp4S+qG3Z6HeOes08I9bw=;
	b=0/BqhA7ii3Jf/hhg15rOhuFyyFD41Jrd4CcI4KxRy7RV+k9FM8Ipbf/uThtQlD7+3NY2
	 3HnN5vGqCPPI8gyO14HTafWpBdQ2oGXbGIAXIhRiKsC3v8/D7tBy1OKN6tHMYk7jiCdf5
	 KUcpSH7biKg5gWfwsnWxUWlOwJxss/N0j9/eGo8eAXYzZndORqr9siBfKClySx4aRvaPH
	 fhGd25hMNbStgzA8XzD7KQDTooUSDWteb5+mVqy0/YqZ0b/dJVg8ThtpkL6VeVPtsL22G
	 Tf/Kv7Bg4iOWZHZmmkgX59ERwCNzxvSBpMrxl7fHggUm8kW0nA0zpBc5h9jZEzUn3/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkGFdz3F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hf2ST3i6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D89606A682
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D89606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkGFdz3F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hf2ST3i6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQoHu110659
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:35:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ydTkryKyEMCJW5cB2DH1hbSp4S+qG3Z6HeOes08I9bw=; b=pkGFdz3F2110x52s
	xSnKYonxoisvyb8M5PClAF2d6P1SMP8HNPNsfm2rkZXrA2ARGRrVq/5SxftyoFCm
	P92fsY4umXOLHpBoqlH/tvOpLpHTNjl+VdtywjJzVVmvEtIUInPRrMVQsjxCDEyV
	6Bkkf3rQXoqne5b53vxqLOd7Z2kmJxV5zSBX1iVm02YsxgSNrA0IpJi/XzeKpq+E
	fmrniLMD5m+6KKYx6q0ia+EK2y8G6irfXXdg/96eesbLkCabz1JLtqsAmJRXtz3y
	RDOGVqmSeHjw/+Qk8dnGLSxlKhUr1QKKn79Z2EVAwmn++1GbYvvsp5SQSuZF+UJx
	3gmWZA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0k5m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:35:52 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so156005485a.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 05:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514551; x=1798119351; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydTkryKyEMCJW5cB2DH1hbSp4S+qG3Z6HeOes08I9bw=;
        b=hf2ST3i6Gd7rPcz3xk3TVKwMsbDqdfbvf57tDDeLbYSWJn13OenblEUfahrcn05Eh/
         rCh22JgS9+d838/yBB2lhsGdSiwSu8iwA4yhJn2tyrCVQcvW8GVkad4DV32GxL2+BXq4
         ySe60aT2YuvpgzYTGWE+cbOg2ZUThNixx6/qWMhUKMXaJKtXs8RlH9Ba5PXTDTULtd1S
         tPiRkExYNs+6zDLEtZ5w6DttTmPnWq+ShMIYRktKZLI2XVg1Wgj13Xl5dvM0zz7DpM14
         jiWRRtlActoatVD2TL5hBzh0rZVUVrAJhmDGEChw2zPC+FB2nz77j1PG4fy//s7us+xL
         1IQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514551; x=1798119351;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ydTkryKyEMCJW5cB2DH1hbSp4S+qG3Z6HeOes08I9bw=;
        b=EoxkDIC6L9gZtccUoo/KrBX0ufpkqYGowGy6blBUskVJvQ+R3dOnQmSlBROh6ORh2t
         kGdq864otf+kPUk7XakDUew4OR2GrG+xtWtFUe0Uu5WwVLllxwbhb3yneUBni+SdlP1t
         +uKHSEo0HyoKc8vhiL6tNoDA0dFM8a47+jbF4c87+GNHsauPh6hiJ3MCXF44UsY7OmWX
         zI3bmb+bdVRDSq3CfuDlkE7twOsdIcpeOPSYZqY/NLg91y+tCil7nnbpFEDQZTHDLhtW
         97vTCfhqQesui3HM/vXUmRBuO4VYRBecYqN8gM/Lk4Ymv4mJHu7goP+PrQJzEl3i7KBh
         DSVQ==
X-Forwarded-Encrypted: i=1; AL+hErFbWPU2mFGQ23e7AM3QFkVOoNzSiMWXe3r93Smb50Txsb3sVInmPC5Jv/EzfBJiC7SgirGbskYvFRO/gA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXFi/G3NgaQnsw6fH166P81a6+iAotMtEdM9j+LbHe278FWaMS
	ofno2r18WPNRFT+CtGY5x5IkGcf8b8I+PHkxhHK9id1P8dnR+bnX0YVReP6Bf7l2+1TSslOsO3x
	dF26PKClH+H3xCvN7c1RDJbT5YTCC6xrTRHLUlM3WJo2ec6j4o4fgvUvuJu1a3xb1Ng==
X-Gm-Gg: AZFdTZcTKEkWHLnbBjosQvEELn5jcJD/52kqzWdpCBI67a6Lw1g4447SizRx9CgPE1b
	cX7EkfyaWOuxaZroNlzoCOcjYJ4lmr0Ez4THFpNUfFGF+rrsz2vo6HMRCXzVjsW5u98TMLjUjdj
	uKCV1trN18J2wSFw1LHzO9mr3TxuQ6Da+MonFF9585lKfi+wzkLKWwwsvtC0IgULOVsyGd4zF0P
	XCOeMmVrV0H/7IkNV683t5cMRkQHmZsxauDA88a+OWNk2V+BbjYnhM1A01qx2XA9ArhJo5bAK1L
	pj5ZBrM/bBDKdATxsmoeQ3m0fpFzncOGy6zdUOPhkki6lMIYgZ8CI6xTchRobtXWvl/rOSbR8qR
	L81Q6YJpnwmy1/WqiK7cudjofZlWVNK+1mhTOHKMjnM98Ad+WZMVyCkBbFmMcAzs9Xo4AV0hpnm
	Q6E1kbklpKLh5K0D0oBqfLRRbjvId8ySOdd1zagOenTTeMEKx2HX2qLmEtwL4yGhUL8BOlP8XG
X-Received: by 2002:a05:620a:288b:b0:94a:d021:4201 with SMTP id af79cd13be357-94f11c101e0mr314443885a.27.1797514551202;
        Thu, 17 Dec 2026 05:35:51 -0800 (PST)
X-Received: by 2002:a05:620a:288b:b0:94a:d021:4201 with SMTP id af79cd13be357-94f11c101e0mr314435685a.27.1797514550538;
        Thu, 17 Dec 2026 05:35:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:23 +0200
Subject: [PATCH 2/7] media: venus: add a bandwidth table for MSM8996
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
Message-Id: <20261217-fix-8996-venus-v1-2-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2908;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EbEcB4kTFc0wOuyokgGOLnRqMTW5TKQDnD/ye5W4r/c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+UuTOmEN2LHB4gV51vJOPttAgp2SaUeAxgQ9
 4kGR9mTcXyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLgAKCRCLPIo+Aiko
 1V6ZB/9L7R2qPI9v78fFb/xFtgvVc2JGdaxu5vu0w+GF2pHB2dphSdOs7wXl5wp9z96RALdq0fi
 fRaYxyw0af59JTVDC3uwGg+fcKKUhr1HztGvS9UvY6WK0LZ4V4CksmrQisU0GRB07TPG6q50IHX
 LOAtCTZdRVX5Iw2EhMIE6nY4B3UYSe9iZ609HPjXp6g0NCl8ugL5oHPrbZRBXqW4yqGalDuwAGR
 O+ZYzg6znPdLTT8YpBJdDLXQznIHFcbK3/NpHHRQSMPOrDO3B0+Nttz6u4bsBlkr2FhrM+p9RrA
 cUL1I4eBpfeVjfKAwgIqypOI7ttirx2ER8NAJOkmiDzkYHIV
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 1fBWQ4IpEmm_M1C5IpNF9RyLFfee4j85
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23e538 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=SgI9Mf51cyG_VQ7WTz0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 1fBWQ4IpEmm_M1C5IpNF9RyLFfee4j85
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX2UdoKXWL5Q3X
 ehdsBx5AwWt6UCZ/ShPux6rbPZDJYBVDpNXvvCiUfIKsD8AfF5ISE6Blpyvxj1N6MpiAYYeuFyP
 vDUIID2lBlOiIBgfh0EYvdAPo07J+qA1Z3eoNl5lIVGJRYOemxc89o9jLAg8EvN69BNP1RLrVIF
 E0lAK5H84IGTkh/Lf7/9+s9L5mVARnkO0wRKuRlxT1oCpg+IqqFv5WoaaDYDqoFpv1Od3V1x6pq
 yppXl86rhNgIzXTjc3eQpOv6Vez9irm38Fk4jE2gaZ7s9U34ALTSd3gmHLBzlpFw9Yv81bRQGUN
 iy9CPbXHi6xwp0TGDrRiMg1UKzGkrwpGI42Lxe5wz70cdNA7fCe5mjGrnDTY75BG+laGkAQ7TJI
 e3j2keh/XmGHG3Z2869MvxhgbONo+mg5HF/N+Dv2Eh3AJzZcf37Gm7Wdgx5ABX2UV2As4fn3FFa
 lW3xUdpJJYD8HzFNNMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfXxFVhCpGZg1l9
 Va9zo6rWXUvxuNNVgejmblDowmx8isJrkDfhkqs34IyZAHJRXFc2bIFsa7ybKHZfaqmzqzoHenE
 LEb6JktV3bLZqYV2UN9UYckssNG9PII=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170053

MSM8996 has no bandwidth table, so mbs_to_bw() never produces a value and
load_scale_bw() falls back to its kbps_to_icc(1000) floor for every load.
That floor is not merely low, it is a regression against the vote the
driver has already made: venus_runtime_resume() requests
kbps_to_icc(20000) and the first venus_pm_load_scale() of a session -
called from vdec_start_capture() just before decoding starts - drops the
"video-mem" path back to a twentieth of that, where it stays for the
whole session.  A 4096x2304 decode therefore runs with 1000 kbps voted.

Add a decoder bandwidth table.  The values were computed by running the
downstream msm-vidc-ddr dynamic bus governor
(drivers/media/platform/msm/vidc/governors/msm_vidc_dyn_gov.c from the
msm-3.18 vendor tree, which is the tree matching this SoC) over the
operating points below.  Two adjustments were made for upstream: the
model's hardcoded 512 kB of VMEM was set to zero, because upstream has no
VMEM driver for MSM8996 and so cannot offload reference traffic on-chip,
and the DPB/OPB split was described as the driver actually configures it
- a UBWC DPB with a linear OPB above 1920x1088 and a single linear buffer
below.  As a cross-check the same harness reproduces the 1920x1088 rows
of the existing sdm845 table to within 2%.

No encoder table is added: the governor's encoder model does not produce
usable numbers at 4K with the VMEM size set to zero, and an absent table
leaves encoding exactly as it behaves today.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ffd77236e367..ea2de71ebf8f 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -800,6 +800,13 @@ static const struct freq_tbl msm8996_freq_table[] = {
 	{  108000,  75000000 },	/* 720p @ 30 */
 };
 
+static const struct bw_tbl msm8996_bw_table_dec[] = {
+	{ 2073600, 5368000, 0, 6845000, 0 },	/* 4096x2160@60 */
+	{ 1036800, 2711000, 0, 3450000, 0 },	/* 4096x2160@30 */
+	{  489600, 1292000, 0, 1412000, 0 },	/* 1920x1088@60 */
+	{  244800,  658000, 0,  717000, 0 },	/* 1920x1088@30 */
+};
+
 static const struct reg_val msm8996_reg_preset[] = {
 	{ 0x80010, 0xffffffff },
 	{ 0x80018, 0x00001556 },
@@ -809,6 +816,8 @@ static const struct reg_val msm8996_reg_preset[] = {
 static const struct venus_resources msm8996_res = {
 	.freq_tbl = msm8996_freq_table,
 	.freq_tbl_size = ARRAY_SIZE(msm8996_freq_table),
+	.bw_tbl_dec = msm8996_bw_table_dec,
+	.bw_tbl_dec_size = ARRAY_SIZE(msm8996_bw_table_dec),
 	.reg_tbl = msm8996_reg_preset,
 	.reg_tbl_size = ARRAY_SIZE(msm8996_reg_preset),
 	.clks = {"core", "iface", "bus", "mbus" },

-- 
2.47.3

