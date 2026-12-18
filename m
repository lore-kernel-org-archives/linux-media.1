Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602737;
	b=W9l2rSqa4ZrQX6Ra+EcB/1mBLTm1W1wQXrpzmUn2DZOdTMxrwEuBihzJ7hR43Whqdq/o
	 zqpHNhoEkMlITr2SPTwXYetR1ZyIfBRsvuFgvjQK+cnNlAi4vAN4IhELiklmvf854pV0l
	 X3C9tern/7d9qZlRI/FTPaOu9geMg91fgXLDOw0lwsQ7sT2jdijzSH0mJZFliabf5MYAY
	 6zcgNqHEiZu9w765SEvftY75Iw8yFFDIQ0OMNUbdLCqde5U2IVO0+rtL1oticJS7zSQN2
	 I9tn07oIJ7i1QeEQVUYtm/KbE6FaDip6+H39tz15/YASD6iGV0qvIGfD300xVAelyNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dy5R/yC+nfIdbu9yF66T+55VRUxMs0U4+XBex2bfxxc=;
	b=xgvBQFlGIqaCIxRDo/LefCcCMniiAEJICsfv7/Gv8afBrVn6k5bwEznQLkIPpjjQfr6z
	 KQVAe1FkJHHmz5DiIPUTR9oXA8gyBnNUfo2NwpBKaY40+AjqN0aGc+Mr7PJHB42WyMZ9Y
	 l0ux1u1WGAB83hBIwJ0INCzWO7iVGVc5y5CzUxw2wWpNvf3ttl9kHN52sPEtbrKdUXUcc
	 Ks6WjcCzX5ceJwzBD0SnSNTfbIhjD3ro3zYqZyNjNKuXyVyxvT+WXZuIwRWeu9lMkftGW
	 zzddUUELdq5pvD3WYEeBC7meJ6zBdkXQ6R3A6NRYq3p32yesYW+T2HADgLoniiAGe1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PStyCgy/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OVyLh0c1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3166606A6A1
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3166606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PStyCgy/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OVyLh0c1
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6Ov2620393
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dy5R/yC+nfIdbu9yF66T+55VRUxMs0U4+XBex2bfxxc=; b=PStyCgy/c1IcPVIV
	mREhoUcGz8VUvKzXcDUwnPzJB+HauZP9bJunTjtoh5Oo3cJi5GkHRpZp0pqn0jta
	ff9l5ObYfz4iUQpdcw0uFS3Maj6Rm0Cxa8tV9e2rA8VgA8w4enMAZyN2KH1QsPOb
	p+DMQUv9B1YtvMCNX1ZHdmjgARirIdtcpOMhdCL3/0XGxOuA1FS3C2ReNB1WxQex
	5nwMBMs11QMGoFzv3tP9XpSgVBLyBlvrvHAkyBKiZWra+VCGlRZrX5yLcerT7ch6
	jt1Lhx24fUOCkIG2/wSZKFPMiSEXp6m1qS7yYAPBdrdU6v3qwvFf0RWSqopKrheS
	kvBO5A==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ac1cg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:34 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-990c957f129so637777241.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 06:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602734; x=1798207534; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dy5R/yC+nfIdbu9yF66T+55VRUxMs0U4+XBex2bfxxc=;
        b=OVyLh0c1Jvo4hvnjz7B6fdcvMsajTPZ45gLDYLXDomOYz2cRlKk62Plsl8WQRpAH57
         Ph/8uY9dMS4xu4VlMl6ILAQt5zlFOSbxrXWQYJKbB6Sw0Gcjm5bD04IcuZSax8SYTrab
         VF7cmoMtS7uQ5HQMk16+9gAsO4ky68f/r7/xbts1GhDwcxu32rOX0xeYJrPbep7VtmDu
         VbySM1Dhhx9p3xkHB1mrPR6B4X0oEK1lVaU8DnTKk4COE+j4lHBeBE5NNnQJyrDYqQYQ
         oEkF/P8cRkAkURsGiPD5MD2Eujqifm/G6jqvGNxCGgURGsWON0kd2AHFlu2Vi56t45/6
         TObA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602734; x=1798207534;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dy5R/yC+nfIdbu9yF66T+55VRUxMs0U4+XBex2bfxxc=;
        b=qbdBeLw0CGqXgfrOQMkl/9i4JBgmTZQAm1WvDcBHF7M/fmwMtcIN65M9T1GQLDE3fa
         k9RSXKCat1dyhaKjaeV0yTikx0VgYTyq98zk8zRzgjLD1MqZbDrPNEY3s9HO73p1vtSk
         m2HNWuo875SEdis/VqiSE54UlzShhckHTcim8Ve2J4XdBC00YMy98v/r2MIHlRL8XVRn
         k3zi5f+mEqrx00+6Q3/fATe2WWbInMRo15z0mpIYk4z3z2Q4Vt6f35tboB9eFhcut76L
         WG1J8r+Q1sLzbOQXrib7l0eHvw3J/mSd/DIfK7AqT5oZ/5gjooXuwBXh7VcBzNyuTXco
         EBeA==
X-Forwarded-Encrypted: i=1; AL+hErFFsNE6i/1rz4BphirLSo84wWXRKf01IxwLrqq5FmHGwPbhMxSZ03IiSOI6Jj8mQO0E/tFl/Ux+0QyAXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG8oV1+YAW9nkYaYIXMbrJ1EK85TM8+6DUtKV+iqqAs6hasM4e4
	wyneZ67f2TZUvCljXLewNm6HakNgq5ZGozgC2+KiT+EK19cePu/xKhmCu7tJYXn8SliTaK65LNG
	mZsmWE8/tydCJnuLtMkk9jlhe7mAr675yh6hWA2IeJlRyupEWYL/RXDhPpjTNHcWQoA==
X-Gm-Gg: AZFdTZdXTzIrgBUZGPMj7XzUJvgqiWu69cI85jvO21zJU7LgsGsT2SiFkngxsrXJUBu
	jmIlxdi30MEjIfQPP2NuexKpgWDl96Hb9dOTtClR5r1PYitvbIkZjO2tNSlYr/xEvdDlVkYEB+e
	eE5ps6L/aKcLzAoUQXNkqqUq/8HbPY32yQObgWRVX1KJBOHzg1sKIGeGWn2edj2ps4rXET2s4ye
	OXWKssI0xFslXGGz+ksv0G0hrDtcwl3OIBTmIO/+1ySvbzbuqK0z9nAyMj1cOk403qHbUjcipUI
	W8Qcd/ln48/2CMcP6HjYqmkZfSFmPaBZZMmF9hOmxS8EaZnhNayCFUPS3c194vgPiaFTFoq5HVO
	q6mNi6hTAXGc3dnQKtsdgrklqlwhd1Ccys39JPplSvMjZ2OTCuTYZj2OrQyOJke+XV4rb4P669y
	fvHd+olx5wNDTwpPqJCbh8OV1DwydX6d4267vulQcQ0oxcWjpJ7F9A1gznhIc2k+5eQDynxyz/
X-Received: by 2002:a05:6102:6a96:b0:7cc:2a1:42ed with SMTP id ada2fe7eead31-7dd8adead37mr12413137.1.1797602732034;
        Fri, 18 Dec 2026 06:05:32 -0800 (PST)
X-Received: by 2002:a05:6102:6a96:b0:7cc:2a1:42ed with SMTP id ada2fe7eead31-7dd8adead37mr12296137.1.1797602730789;
        Fri, 18 Dec 2026 06:05:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20403041fa.20.2026.12.18.06.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:05:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:04:53 +0200
Subject: [PATCH 6/8] media: ci: test iris on qrb2210-rb1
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
Message-Id: <20261218-media-ci-base-v1-6-61d2f4bc3964@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=58212;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=WrMs+c6Zp7+Nthv4PmCFyKHDNeOWKy6UALD2RpfES/A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJT2X7Z0oDiMOwTvd+fdstlpHjy8xdEOTeuz/k
 Jwo2CqZ/EGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayU9lwAKCRCLPIo+Aiko
 1TPHB/wLO0wnVkFE83x1U5RBud5i8e8FrSH9JOwTltMs7QCrqlvAMhlBQ6ukPLV7xlZA25unMUk
 TbdJWJCWBcWawuJEcMptItBAYbl2J1zyjM87Wg/H9pkQWIqyph7iIahnsi1af0azZWUmlwazFIy
 WjUqVh55V0ALAb0GCqL2/2e+GBfQAAdQR3UKCZeNLdAkCqVf++jylyaabGoAN3Im8+3gKK1k/sw
 Hgmahe0anOrSJBllrq4XZBHXRqieb1vWyou9IFYmbFq62tVYrMtGnyD+4vEnn7W0sCVbHLMSD7i
 EiLBxGuamIRvYtD7RmaAvYFRhWCZehy8MNZaxp3NK65iMwTl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b253dae cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=Ad_Npc9ODMD38g8iwsgA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX6Rc/UZ7UTemx
 5AdTMWwszP5mXp84eJhfo8f0F/6ZsonueaxUCnSzjuv5CaZ1szEqqIz7zzsv5BmkKUf+1O9NrJ/
 jgtR5O028aKfX49YVbj7XWXH95+dSc0=
X-Proofpoint-GUID: MW9vi8mJj3dMu92at8LxwbmDxwoVR_t-
X-Proofpoint-ORIG-GUID: MW9vi8mJj3dMu92at8LxwbmDxwoVR_t-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfXxo/Z6ey2bOdE
 A+YJ0IXijq6TyVPUZVl7Bmw1H/b+vcucITm694V0mVFopbejlUOpKVpK/UxeY6vsZY4Zh/Vz/wg
 K4tuNE+egUdlOPKvmKrH8BVhmNbEkGmLBVeqj1EAOmuul3MXKU6g+3Cfi/p4sTBr+U2TRVRpRGZ
 9NkPsAmNohcRe4GYMMzNK5PHWDRCjE22xqZ9bCusv8iyh61eNeDAPNwrmuFYKgC3xKTaAq9k2hi
 E3yDwAwTxzb3H1iHXiAzXs38i/BI7UVmMkzd6ysvH/mdlDGvmEDaJRI3vxk73lxlBmnm2UsrDVP
 AWGmGGfm8YskzEsem9SJ6182pPWzJ9X4THt8PnHxCTkGbUi9qHJqN5/qkJnwMTi6LIs7n1bDHsu
 GvLX9Gm1hs7J2xDDTuXQBf6hiK9auTmO99aN5BF/LOwuxuh8oHlZIDyC4o0053pMnqHhHb5tger
 Ru77myu9swosp31O0xw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180055

qcm2290 has an ar50lt core, which iris drives with either Gen1 or Gen2
firmware. It uses the Gen2 image when one is installed and falls back to
Gen1, so run both: a Gen1 job removes the Gen2 image before the decoder
is first opened, and each generation has its own job and expectations.

The board is in Qualcomm's LAVA farm, which flashes a base image before
booting the kernel, so lava-submit.sh passes the flasher image through.
RB1 needs about 3.5 hours to decode the suites through one backend.

The bootloader leaves a splash screen scanning out. With DRM_MSM and the
QCM2290 display clock controller built as modules, which the CI rootfs
never loads, nothing stops that scanout, clk_disable_unused gates
gcc_disp_hf_axi_clk under the active MDP fetch, and memory-heavy work
becomes 4-6x slower. Build both in, so that MDSS probes and resets the
display block before the unused clocks are disabled.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/ci/arm64.config                      |  16 +
 drivers/media/ci/build.sh                          |   1 +
 drivers/media/ci/hooks/qcom-iris.sh                |  10 +
 drivers/media/ci/lava-submit.sh                    |   9 +
 drivers/media/ci/suites/fluster-qcm2290-gen1.toml  |  13 +
 drivers/media/ci/suites/fluster-qcm2290-gen2.toml  |  13 +
 drivers/media/ci/test.yml                          |  55 +++
 .../xfails/qcom-iris-ar50lt-gen1-qcm2290-fails.txt | 473 +++++++++++++++++++++
 .../qcom-iris-ar50lt-gen1-qcm2290-flakes.txt       |  17 +
 .../xfails/qcom-iris-ar50lt-gen1-qcm2290-skips.txt |  14 +
 .../xfails/qcom-iris-ar50lt-gen2-qcm2290-fails.txt | 395 +++++++++++++++++
 .../qcom-iris-ar50lt-gen2-qcm2290-flakes.txt       |  17 +
 12 files changed, 1033 insertions(+)

diff --git a/drivers/media/ci/arm64.config b/drivers/media/ci/arm64.config
index 1e8947d93425..0f7074034bfa 100644
--- a/drivers/media/ci/arm64.config
+++ b/drivers/media/ci/arm64.config
@@ -32,6 +32,22 @@ CONFIG_PHY_QCOM_QMP_USB=y
 CONFIG_RESET_QCOM_PDC=y
 CONFIG_QCOM_LLCC=y
 
+# qrb2210-rb1
+CONFIG_PHY_QCOM_QUSB2=y
+CONFIG_TYPEC_TCPM=y
+CONFIG_TYPEC_QCOM_PMIC=y
+CONFIG_REGULATOR_QCOM_USB_VBUS=y
+CONFIG_DRM_MSM=y
+CONFIG_QCOM_OCMEM=y
+CONFIG_QCM_DISPCC_2290=y
+CONFIG_USB_USBNET=y
+CONFIG_USB_RTL8152=y
+CONFIG_USB_NET_AX88179_178A=y
+CONFIG_USB_NET_AX8817X=y
+CONFIG_USB_NET_SMSC95XX=y
+CONFIG_USB_NET_CDCETHER=y
+CONFIG_USB_NET_CDC_NCM=y
+
 # sm8650-hdk
 CONFIG_SM_VIDEOCC_8550=y
 CONFIG_USB_CDC_COMPOSITE=y
diff --git a/drivers/media/ci/build.sh b/drivers/media/ci/build.sh
index ed497ac336ab..46bfd6bf7662 100755
--- a/drivers/media/ci/build.sh
+++ b/drivers/media/ci/build.sh
@@ -19,6 +19,7 @@ arm64)
     DEFCONFIG="defconfig"
     KERNEL_IMAGE_NAME="Image Image.gz"
     DEVICE_TREES="arch/arm64/boot/dts/qcom/sm8350-hdk.dtb"
+    DEVICE_TREES+=" arch/arm64/boot/dts/qcom/qrb2210-rb1.dtb"
     DEVICE_TREES+=" arch/arm64/boot/dts/qcom/sm8650-hdk.dtb"
     ;;
 arm)
diff --git a/drivers/media/ci/hooks/qcom-iris.sh b/drivers/media/ci/hooks/qcom-iris.sh
index 8407d60850ba..a6655b6dbe6e 100644
--- a/drivers/media/ci/hooks/qcom-iris.sh
+++ b/drivers/media/ci/hooks/qcom-iris.sh
@@ -16,4 +16,14 @@ driver_setup() {
         [ -e "${fw}/vpu20_p4_sm8350.mbn.xz" ] || ln -s vpu20_p4.mbn.xz "${fw}/vpu20_p4_sm8350.mbn.xz"
         ;;
     esac
+
+    # On dual-generation SoCs iris uses the Gen2 image when present and falls
+    # back to Gen1, so a Gen1 run removes the Gen2 image.
+    if [ "${IRIS_FW_GEN:-}" = gen1 ]; then
+        rm -f "${fw}"/ar50lt_p1_gen2_s6.mbn*
+        if ls "${fw}"/ar50lt_p1_gen2_s6.mbn* 2>/dev/null; then
+            echo "Gen2 firmware still present"
+            exit 1
+        fi
+    fi
 }
diff --git a/drivers/media/ci/lava-submit.sh b/drivers/media/ci/lava-submit.sh
index 95d948f4b5bf..921a5f665576 100755
--- a/drivers/media/ci/lava-submit.sh
+++ b/drivers/media/ci/lava-submit.sh
@@ -48,6 +48,14 @@ tail -f results/lava.log &
 # making it easier to debug the job in case it fails.
 set -x
 
+FLASHER_ARGS=()
+if [ -n "${FLASHER_IMAGE:-}" ]; then
+	FLASHER_ARGS+=(
+		--flasher-url-prefix="https://${FLASHER_BASE_PATH}"
+		--flasher-image-name="${FLASHER_IMAGE}"
+		)
+fi
+
 # List of optional overlays
 LAVA_EXTRA_OVERLAYS=()
 if [ -n "${LAVA_FIRMWARE:-}" ]; then
@@ -94,6 +102,7 @@ lava-job-submitter \
 	--jwt-file "${S3_JWT_FILE}" \
 	--kernel-image-name "${KERNEL_IMAGE_NAME}" \
 	--kernel-image-type "${KERNEL_IMAGE_TYPE}" \
+	"${FLASHER_ARGS[@]}" \
 	--visibility-group "${VISIBILITY_GROUP}" \
 	--lava-tags "${LAVA_TAGS}" \
 	--mesa-job-name "$CI_JOB_NAME" \
diff --git a/drivers/media/ci/suites/fluster-qcm2290-gen1.toml b/drivers/media/ci/suites/fluster-qcm2290-gen1.toml
new file mode 100644
index 000000000000..163cf2b31bae
--- /dev/null
+++ b/drivers/media/ci/suites/fluster-qcm2290-gen1.toml
@@ -0,0 +1,13 @@
+# deqp-runner fluster suite for iris on qcm2290 with Gen1 firmware.
+
+[[fluster]]
+bin = "/fluster/fluster.py"
+test_suites_dir = "/fluster/test_suites_ci"
+decoders = [
+    "GStreamer-H.264-V4L2",
+    "GStreamer-H.265-V4L2",
+    "FFmpeg-H.264-v4l2m2m",
+    "FFmpeg-H.265-v4l2m2m",
+    "GStreamer-VP9-V4L2",
+    "FFmpeg-VP9-v4l2m2m",
+]
diff --git a/drivers/media/ci/suites/fluster-qcm2290-gen2.toml b/drivers/media/ci/suites/fluster-qcm2290-gen2.toml
new file mode 100644
index 000000000000..3ca31938fd64
--- /dev/null
+++ b/drivers/media/ci/suites/fluster-qcm2290-gen2.toml
@@ -0,0 +1,13 @@
+# deqp-runner fluster suite for iris on qcm2290 with Gen2 firmware.
+
+[[fluster]]
+bin = "/fluster/fluster.py"
+test_suites_dir = "/fluster/test_suites_ci"
+decoders = [
+    "GStreamer-H.264-V4L2",
+    "GStreamer-H.265-V4L2",
+    "FFmpeg-H.264-v4l2m2m",
+    "FFmpeg-H.265-v4l2m2m",
+    "GStreamer-VP9-V4L2",
+    "FFmpeg-VP9-v4l2m2m",
+]
diff --git a/drivers/media/ci/test.yml b/drivers/media/ci/test.yml
index 07e879685754..4d7cc06b6723 100644
--- a/drivers/media/ci/test.yml
+++ b/drivers/media/ci/test.yml
@@ -85,6 +85,61 @@ iris:vpu20-p4-sm8350-ffmpeg:
     - iris:vpu20-p4-sm8350
     - .ffmpeg
 
+# Status: https://lava.infra.foundries.io/scheduler/device_type/qrb2210-rb1
+.iris:qcm2290:
+  extends:
+    - .lava-fluster:arm64
+  stage: iris
+  # RB1 takes about 3.5 hours per backend.
+  timeout: "4h"
+  rules:
+    - !reference [.scheduled_pipeline-rules, rules]
+    - !reference [.qualcomm-farm-rules, rules]
+    - when: manual
+  variables:
+    BOOT_METHOD: fastboot
+    DEVICE_TYPE: qrb2210-rb1
+    DRIVER_NAME: qcom-iris
+    DTB: ${DEVICE_TYPE}
+    FARM: qualcomm
+    LAVA_TAGS: "mesa-ci"
+    VISIBILITY_GROUP: "mesa-ci"
+    FDO_CI_CONCURRENT: 1
+    KERNEL_IMAGE_NAME: "Image.gz"
+    KERNEL_IMAGE_TYPE: ""
+    RUNNER_TAG: mesa-ci-x86-64-lava-qcom-rb1
+    LAVA_FIRMWARE: qcom
+    FLASHER_BASE_PATH: qli-prod-artifacts.qualcomm.com/qli-prd-foundri-lava-gh-artifacts/health-check
+    FLASHER_IMAGE: rb1/rb1-image-fastboot.tar.gz
+
+iris:ar50lt-gen1-qcm2290:
+  extends:
+    - .iris:qcm2290
+  variables:
+    GPU_VERSION: ar50lt-gen1-qcm2290
+    FLUSTER_SUITE: qcm2290-gen1
+    FLUSTER_BACKEND: GStreamer
+    IRIS_FW_GEN: gen1
+
+iris:ar50lt-gen2-qcm2290:
+  extends:
+    - .iris:qcm2290
+  variables:
+    GPU_VERSION: ar50lt-gen2-qcm2290
+    FLUSTER_SUITE: qcm2290-gen2
+    FLUSTER_BACKEND: GStreamer
+    IRIS_FW_GEN: gen2
+
+iris:ar50lt-gen1-qcm2290-ffmpeg:
+  extends:
+    - iris:ar50lt-gen1-qcm2290
+    - .ffmpeg
+
+iris:ar50lt-gen2-qcm2290-ffmpeg:
+  extends:
+    - iris:ar50lt-gen2-qcm2290
+    - .ffmpeg
+
 iris:vpu33-p4-sm8650:
   extends:
     - .use-debian/arm64_test-video
diff --git a/drivers/media/ci/xfails/qcom-iris-ar50lt-gen1-qcm2290-fails.txt b/drivers/media/ci/xfails/qcom-iris-ar50lt-gen1-qcm2290-fails.txt
new file mode 100644
index 000000000000..a573ccacace4
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-ar50lt-gen1-qcm2290-fails.txt
@@ -0,0 +1,473 @@
+FFmpeg-H.264-v4l2m2m@CABREF3_Sand_D,Crash
+FFmpeg-H.264-v4l2m2m@CAFI1_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@CAMA1_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CAMA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMA3_Sand_E,Crash
+FFmpeg-H.264-v4l2m2m@CAMACI3_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CAMANL1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMANL2_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMANL3_Sand_E,Crash
+FFmpeg-H.264-v4l2m2m@CAMASL3_Sony_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMP_MOT_MBAFF_L30,Crash
+FFmpeg-H.264-v4l2m2m@CAMP_MOT_MBAFF_L31,Crash
+FFmpeg-H.264-v4l2m2m@CANLMA2_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CANLMA3_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CAPA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAPAMA3_Sand_F,Crash
+FFmpeg-H.264-v4l2m2m@CVCANLMA2_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CVFC1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CVFI1_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@CVFI1_Sony_D,Crash
+FFmpeg-H.264-v4l2m2m@CVFI2_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@CVFI2_Sony_H,Crash
+FFmpeg-H.264-v4l2m2m@CVMA1_Sony_D,Crash
+FFmpeg-H.264-v4l2m2m@CVMA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMANL1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMANL2_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMAPAQP3_Sony_E,Crash
+FFmpeg-H.264-v4l2m2m@CVMAQP2_Sony_G,Crash
+FFmpeg-H.264-v4l2m2m@CVMAQP3_Sony_D,Crash
+FFmpeg-H.264-v4l2m2m@CVMP_MOT_FLD_L30_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMP_MOT_FRM_L31_B,Crash
+FFmpeg-H.264-v4l2m2m@CVNLFI1_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CVNLFI2_Sony_H,Crash
+FFmpeg-H.264-v4l2m2m@CVPA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@FI1_Sony_E,Crash
+FFmpeg-H.264-v4l2m2m@FM1_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@FM2_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@MR6_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@MR7_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@MR8_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@MR9_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@SP1_BT_A,Fail
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_1_B,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_2_B,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_3_B,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_PAFF_1r2,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_PAFF_2r,Crash
+FFmpeg-H.264-v4l2m2m@cabac_mot_fld0_full,Crash
+FFmpeg-H.264-v4l2m2m@cabac_mot_mbaff0_full,Crash
+FFmpeg-H.264-v4l2m2m@cabac_mot_picaff0_full,Crash
+FFmpeg-H.264-v4l2m2m@cama1_vtc_c,Crash
+FFmpeg-H.264-v4l2m2m@cama2_vtc_b,Crash
+FFmpeg-H.264-v4l2m2m@cama3_vtc_b,Crash
+FFmpeg-H.264-v4l2m2m@cavlc_mot_fld0_full_B,Crash
+FFmpeg-H.264-v4l2m2m@cavlc_mot_mbaff0_full_B,Crash
+FFmpeg-H.264-v4l2m2m@cavlc_mot_picaff0_full_B,Crash
+FFmpeg-H.264-v4l2m2m@sp2_bt_b,Fail
+FFmpeg-H.265-v4l2m2m@AMP_A_Samsung_7,Crash
+FFmpeg-H.265-v4l2m2m@AMP_B_Samsung_7,Crash
+FFmpeg-H.265-v4l2m2m@CONFWIN_A_Sony_1,Fail
+FFmpeg-H.265-v4l2m2m@DBLK_A_MAIN10_VIXS_4,Timeout
+FFmpeg-H.265-v4l2m2m@INITQP_B_Main10_Sony_1,Timeout
+FFmpeg-H.265-v4l2m2m@PICSIZE_A_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@PICSIZE_B_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@PICSIZE_C_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@PICSIZE_D_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@TSUNEQBD_A_MAIN10_Technicolor_2,Timeout
+FFmpeg-H.265-v4l2m2m@TUSIZE_A_Samsung_1,Crash
+FFmpeg-H.265-v4l2m2m@WPP_A_ericsson_MAIN10_2,Timeout
+FFmpeg-H.265-v4l2m2m@WPP_B_ericsson_MAIN10_2,Timeout
+FFmpeg-H.265-v4l2m2m@WPP_C_ericsson_MAIN10_2,Timeout
+FFmpeg-H.265-v4l2m2m@WPP_D_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_D_ericsson_MAIN_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_E_ericsson_MAIN10_2,Timeout
+FFmpeg-H.265-v4l2m2m@WPP_F_ericsson_MAIN10_2,Timeout
+FFmpeg-H.265-v4l2m2m@WP_A_MAIN10_Toshiba_3,Timeout
+FFmpeg-H.265-v4l2m2m@WP_MAIN10_B_Toshiba_3,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-05-resize.ivf,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-08-tile_1x8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-08-tile_1x8_frame_parallel.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-2-4-8.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-2.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-1.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-8.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-2.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-4-2-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-4.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2-4-8-16.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-2.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-4.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8-4-2-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-1.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-16.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-8.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-2.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-4.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-18-resize.ivf,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-22-svc_1280x720_1.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-22-svc_1280x720_3.ivf,Fail
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv422.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv444.webm,Crash
+GStreamer-H.264-V4L2@CABREF3_Sand_D,Crash
+GStreamer-H.264-V4L2@CAFI1_SVA_C,Crash
+GStreamer-H.264-V4L2@CAMA1_Sony_C,Crash
+GStreamer-H.264-V4L2@CAMA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMA3_Sand_E,Crash
+GStreamer-H.264-V4L2@CAMACI3_Sony_C,Crash
+GStreamer-H.264-V4L2@CAMANL1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMANL2_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMANL3_Sand_E,Crash
+GStreamer-H.264-V4L2@CAMASL3_Sony_B,Crash
+GStreamer-H.264-V4L2@CAMP_MOT_MBAFF_L30,Crash
+GStreamer-H.264-V4L2@CAMP_MOT_MBAFF_L31,Crash
+GStreamer-H.264-V4L2@CANLMA2_Sony_C,Crash
+GStreamer-H.264-V4L2@CANLMA3_Sony_C,Crash
+GStreamer-H.264-V4L2@CAPA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAPAMA3_Sand_F,Crash
+GStreamer-H.264-V4L2@CVCANLMA2_Sony_C,Crash
+GStreamer-H.264-V4L2@CVFI1_SVA_C,Crash
+GStreamer-H.264-V4L2@CVFI1_Sony_D,Crash
+GStreamer-H.264-V4L2@CVFI2_SVA_C,Crash
+GStreamer-H.264-V4L2@CVFI2_Sony_H,Crash
+GStreamer-H.264-V4L2@CVMA1_Sony_D,Crash
+GStreamer-H.264-V4L2@CVMA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMANL1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMANL2_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMAPAQP3_Sony_E,Crash
+GStreamer-H.264-V4L2@CVMAQP2_Sony_G,Crash
+GStreamer-H.264-V4L2@CVMAQP3_Sony_D,Crash
+GStreamer-H.264-V4L2@CVMP_MOT_FLD_L30_B,Crash
+GStreamer-H.264-V4L2@CVMP_MOT_FRM_L31_B,Crash
+GStreamer-H.264-V4L2@CVNLFI1_Sony_C,Crash
+GStreamer-H.264-V4L2@CVNLFI2_Sony_H,Crash
+GStreamer-H.264-V4L2@CVPA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@FI1_Sony_E,Crash
+GStreamer-H.264-V4L2@FM1_BT_B,Crash
+GStreamer-H.264-V4L2@FM1_FT_E,Crash
+GStreamer-H.264-V4L2@FM2_SVA_C,Crash
+GStreamer-H.264-V4L2@MR6_BT_B,Crash
+GStreamer-H.264-V4L2@MR7_BT_B,Crash
+GStreamer-H.264-V4L2@MR8_BT_B,Crash
+GStreamer-H.264-V4L2@MR9_BT_B,Crash
+GStreamer-H.264-V4L2@SP1_BT_A,Fail
+GStreamer-H.264-V4L2@Sharp_MP_Field_1_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_2_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_3_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_PAFF_1r2,Crash
+GStreamer-H.264-V4L2@Sharp_MP_PAFF_2r,Crash
+GStreamer-H.264-V4L2@cabac_mot_fld0_full,Crash
+GStreamer-H.264-V4L2@cabac_mot_mbaff0_full,Crash
+GStreamer-H.264-V4L2@cabac_mot_picaff0_full,Crash
+GStreamer-H.264-V4L2@cama1_vtc_c,Crash
+GStreamer-H.264-V4L2@cama2_vtc_b,Crash
+GStreamer-H.264-V4L2@cama3_vtc_b,Crash
+GStreamer-H.264-V4L2@cavlc_mot_fld0_full_B,Crash
+GStreamer-H.264-V4L2@cavlc_mot_mbaff0_full_B,Crash
+GStreamer-H.264-V4L2@cavlc_mot_picaff0_full_B,Crash
+GStreamer-H.264-V4L2@sp2_bt_b,Fail
+GStreamer-H.265-V4L2@AMP_A_Samsung_7,Crash
+GStreamer-H.265-V4L2@AMP_B_Samsung_7,Crash
+GStreamer-H.265-V4L2@AMP_D_Hisilicon_3,Timeout
+GStreamer-H.265-V4L2@AMP_E_Hisilicon_3,Timeout
+GStreamer-H.265-V4L2@AMP_F_Hisilicon_3,Timeout
+GStreamer-H.265-V4L2@DBLK_A_MAIN10_VIXS_4,Timeout
+GStreamer-H.265-V4L2@DELTAQP_A_BRCM_4,Timeout
+GStreamer-H.265-V4L2@INITQP_B_Main10_Sony_1,Timeout
+GStreamer-H.265-V4L2@MVDL1ZERO_A_docomo_4,Timeout
+GStreamer-H.265-V4L2@PICSIZE_A_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_B_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_C_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_D_Bossen_1,Crash
+GStreamer-H.265-V4L2@SAODBLK_A_MainConcept_4,Timeout
+GStreamer-H.265-V4L2@SAODBLK_B_MainConcept_4,Timeout
+GStreamer-H.265-V4L2@TSUNEQBD_A_MAIN10_Technicolor_2,Timeout
+GStreamer-H.265-V4L2@TUSIZE_A_Samsung_1,Crash
+GStreamer-H.265-V4L2@WPP_A_ericsson_MAIN10_2,Timeout
+GStreamer-H.265-V4L2@WPP_B_ericsson_MAIN10_2,Timeout
+GStreamer-H.265-V4L2@WPP_C_ericsson_MAIN10_2,Timeout
+GStreamer-H.265-V4L2@WPP_D_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_D_ericsson_MAIN_2,Crash
+GStreamer-H.265-V4L2@WPP_E_ericsson_MAIN10_2,Timeout
+GStreamer-H.265-V4L2@WPP_F_ericsson_MAIN10_2,Timeout
+GStreamer-H.265-V4L2@WP_A_MAIN10_Toshiba_3,Timeout
+GStreamer-H.265-V4L2@WP_MAIN10_B_Toshiba_3,Timeout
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
+GStreamer-VP9-V4L2@vp90-2-02-size-130x132.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-02-size-132x130.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-02-size-132x132.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-02-size-16x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-178x180.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-02-size-180x178.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-02-size-180x180.webm,Fail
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
+GStreamer-VP9-V4L2@vp90-2-02-size-lf-1920x1080.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-03-size-196x196.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-196x198.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-196x200.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-196x202.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-196x208.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-196x210.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-196x224.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-196x226.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-198x196.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-198x198.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-198x200.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-198x202.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-198x208.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-198x210.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-198x224.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-198x226.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-200x196.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-200x198.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-200x202.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-200x210.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-200x226.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-202x196.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-202x198.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-202x200.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-202x202.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-202x208.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-202x210.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-202x224.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-202x226.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-208x196.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-208x198.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-208x202.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-208x210.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-208x226.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-210x196.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-210x198.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-210x200.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-210x202.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-210x208.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-210x210.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-210x224.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-210x226.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-224x196.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-224x198.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-224x202.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-224x210.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-224x226.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-226x196.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-226x198.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-226x200.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-226x202.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-226x208.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-226x210.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-226x224.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-03-size-226x226.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-05-resize.ivf,Fail
+GStreamer-VP9-V4L2@vp90-2-08-tile_1x8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-08-tile_1x8_frame_parallel.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-09-subpixel-00.ivf,Fail
+GStreamer-VP9-V4L2@vp90-2-11-size-351x287.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-11-size-351x288.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-11-size-352x287.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-1-2-4-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-1-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-2-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-4-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-4-2-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-2-4-8-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-8-4-2-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-2-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-2-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-4-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-4-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-15-segkey_adpq.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-18-resize.ivf,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1280x720_5_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1280x720_7_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1920x1080_5_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1920x1080_5_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1920x1080_7_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1920x1080_7_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_5_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_5_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_7_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_7_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x240_5_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x240_5_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x240_7_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x240_7_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x360_5_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x360_5_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x360_7_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x360_7_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x480_5_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x480_5_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x480_7_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x480_7_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-22-svc_1280x720_1.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-22-svc_1280x720_3.ivf,Fail
+GStreamer-VP9-V4L2@vp91-2-04-yuv422.webm,Crash
+GStreamer-VP9-V4L2@vp91-2-04-yuv444.webm,Crash
diff --git a/drivers/media/ci/xfails/qcom-iris-ar50lt-gen1-qcm2290-flakes.txt b/drivers/media/ci/xfails/qcom-iris-ar50lt-gen1-qcm2290-flakes.txt
new file mode 100644
index 000000000000..2ad3ea833336
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-ar50lt-gen1-qcm2290-flakes.txt
@@ -0,0 +1,17 @@
+# Known-flaky tests on iris / ar50lt-gen1-qcm2290 (RB1, Gen1 firmware).
+# One POSIX-extended regex per line, matched against "<decoder>@<vector>".
+
+FFmpeg-H.264-v4l2m2m@CABASTBR3_Sony_B
+FFmpeg-H.264-v4l2m2m@FM1_FT_E
+FFmpeg-H.265-v4l2m2m@RAP_B_Bossen_2
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-16\.webm
+
+# Results change from run to run in CI; not investigated yet.
+^FFmpeg-H\.265-v4l2m2m@VPSSPSPPS_A_MainConcept_1$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-8\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-4-1\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-4-2\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-4\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-2-4\.webm$
diff --git a/drivers/media/ci/xfails/qcom-iris-ar50lt-gen1-qcm2290-skips.txt b/drivers/media/ci/xfails/qcom-iris-ar50lt-gen1-qcm2290-skips.txt
new file mode 100644
index 000000000000..008a057cf29b
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-ar50lt-gen1-qcm2290-skips.txt
@@ -0,0 +1,14 @@
+# Tests skipped on iris / ar50lt-gen1-qcm2290. One POSIX-extended regex per line,
+# matched against the full "<decoder>@<vector>" test name. '#' starts a comment.
+#
+# Only for vectors that break other tests (firmware crash, IOMMU fault, ...).
+# A vector that just fails on its own belongs in -fails.txt instead.
+
+# These stall the firmware: under ffmpeg at once ("error in ftb done"), under
+# GStreamer after it has reset its hardware ~250 times, when some later session
+# stops getting replies. The driver then restarts the firmware, which fails
+# whatever test is running at the time.
+FFmpeg-H.265-v4l2m2m@TILES_A_Cisco_2
+FFmpeg-H.265-v4l2m2m@TILES_B_Cisco_1
+GStreamer-H.265-V4L2@TILES_A_Cisco_2
+GStreamer-H.265-V4L2@TILES_B_Cisco_1
diff --git a/drivers/media/ci/xfails/qcom-iris-ar50lt-gen2-qcm2290-fails.txt b/drivers/media/ci/xfails/qcom-iris-ar50lt-gen2-qcm2290-fails.txt
new file mode 100644
index 000000000000..31a214cfca2f
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-ar50lt-gen2-qcm2290-fails.txt
@@ -0,0 +1,395 @@
+FFmpeg-H.264-v4l2m2m@BA3_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@CABREF3_Sand_D,Crash
+FFmpeg-H.264-v4l2m2m@CAFI1_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@CAMA1_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CAMA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMA3_Sand_E,Crash
+FFmpeg-H.264-v4l2m2m@CAMACI3_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CAMANL1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMANL2_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMANL3_Sand_E,Crash
+FFmpeg-H.264-v4l2m2m@CAMASL3_Sony_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMP_MOT_MBAFF_L30,Crash
+FFmpeg-H.264-v4l2m2m@CAMP_MOT_MBAFF_L31,Crash
+FFmpeg-H.264-v4l2m2m@CANLMA2_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CANLMA3_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CAPA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAPAMA3_Sand_F,Crash
+FFmpeg-H.264-v4l2m2m@CVCANLMA2_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CVFC1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CVFI1_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@CVFI1_Sony_D,Crash
+FFmpeg-H.264-v4l2m2m@CVFI2_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@CVFI2_Sony_H,Crash
+FFmpeg-H.264-v4l2m2m@CVMA1_Sony_D,Crash
+FFmpeg-H.264-v4l2m2m@CVMA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMANL1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMANL2_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMAPAQP3_Sony_E,Crash
+FFmpeg-H.264-v4l2m2m@CVMAQP2_Sony_G,Crash
+FFmpeg-H.264-v4l2m2m@CVMAQP3_Sony_D,Crash
+FFmpeg-H.264-v4l2m2m@CVMP_MOT_FLD_L30_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMP_MOT_FRM_L31_B,Crash
+FFmpeg-H.264-v4l2m2m@CVNLFI1_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CVNLFI2_Sony_H,Crash
+FFmpeg-H.264-v4l2m2m@CVPA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@FI1_Sony_E,Crash
+FFmpeg-H.264-v4l2m2m@FM1_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@FM1_FT_E,Crash
+FFmpeg-H.264-v4l2m2m@FM2_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@MR6_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@MR7_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@MR8_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@MR9_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@SP1_BT_A,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_1_B,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_2_B,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_3_B,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_PAFF_1r2,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_PAFF_2r,Crash
+FFmpeg-H.264-v4l2m2m@cabac_mot_fld0_full,Crash
+FFmpeg-H.264-v4l2m2m@cabac_mot_mbaff0_full,Crash
+FFmpeg-H.264-v4l2m2m@cabac_mot_picaff0_full,Crash
+FFmpeg-H.264-v4l2m2m@cama1_vtc_c,Crash
+FFmpeg-H.264-v4l2m2m@cama2_vtc_b,Crash
+FFmpeg-H.264-v4l2m2m@cama3_vtc_b,Crash
+FFmpeg-H.264-v4l2m2m@cavlc_mot_fld0_full_B,Crash
+FFmpeg-H.264-v4l2m2m@cavlc_mot_mbaff0_full_B,Crash
+FFmpeg-H.264-v4l2m2m@cavlc_mot_picaff0_full_B,Crash
+FFmpeg-H.264-v4l2m2m@sp2_bt_b,Crash
+FFmpeg-H.265-v4l2m2m@AMP_A_Samsung_7,Crash
+FFmpeg-H.265-v4l2m2m@AMP_B_Samsung_7,Crash
+FFmpeg-H.265-v4l2m2m@CONFWIN_A_Sony_1,Fail
+FFmpeg-H.265-v4l2m2m@DBLK_A_MAIN10_VIXS_4,Crash
+FFmpeg-H.265-v4l2m2m@INITQP_B_Main10_Sony_1,Timeout
+FFmpeg-H.265-v4l2m2m@PICSIZE_A_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@PICSIZE_B_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@PICSIZE_C_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@PICSIZE_D_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@RAP_B_Bossen_2,Fail
+FFmpeg-H.265-v4l2m2m@TILES_A_Cisco_2,Timeout
+FFmpeg-H.265-v4l2m2m@TILES_B_Cisco_1,Timeout
+FFmpeg-H.265-v4l2m2m@TSUNEQBD_A_MAIN10_Technicolor_2,Crash
+FFmpeg-H.265-v4l2m2m@TUSIZE_A_Samsung_1,Crash
+FFmpeg-H.265-v4l2m2m@WPP_A_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_B_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_C_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_D_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_D_ericsson_MAIN_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_E_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_F_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WP_A_MAIN10_Toshiba_3,Timeout
+FFmpeg-H.265-v4l2m2m@WP_MAIN10_B_Toshiba_3,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-05-resize.ivf,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-08-tile_1x8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-08-tile_1x8_frame_parallel.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-2-4-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-2.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-4.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-4.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-1.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-2.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-4-2-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-4.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2-4-8-16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-4.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-2.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-4.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8-4-2-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-2.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-2.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-4.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-16-intra-only.webm,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-18-resize.ivf,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-22-svc_1280x720_3.ivf,Fail
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv422.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv444.webm,Crash
+GStreamer-H.264-V4L2@BA3_SVA_C,Crash
+GStreamer-H.264-V4L2@CABREF3_Sand_D,Crash
+GStreamer-H.264-V4L2@CAFI1_SVA_C,Crash
+GStreamer-H.264-V4L2@CAMA1_Sony_C,Crash
+GStreamer-H.264-V4L2@CAMA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMA3_Sand_E,Crash
+GStreamer-H.264-V4L2@CAMACI3_Sony_C,Crash
+GStreamer-H.264-V4L2@CAMANL1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMANL2_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMANL3_Sand_E,Crash
+GStreamer-H.264-V4L2@CAMASL3_Sony_B,Crash
+GStreamer-H.264-V4L2@CAMP_MOT_MBAFF_L30,Crash
+GStreamer-H.264-V4L2@CAMP_MOT_MBAFF_L31,Crash
+GStreamer-H.264-V4L2@CANLMA2_Sony_C,Crash
+GStreamer-H.264-V4L2@CANLMA3_Sony_C,Crash
+GStreamer-H.264-V4L2@CAPA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAPAMA3_Sand_F,Crash
+GStreamer-H.264-V4L2@CVCANLMA2_Sony_C,Crash
+GStreamer-H.264-V4L2@CVFI1_SVA_C,Crash
+GStreamer-H.264-V4L2@CVFI1_Sony_D,Crash
+GStreamer-H.264-V4L2@CVFI2_SVA_C,Crash
+GStreamer-H.264-V4L2@CVFI2_Sony_H,Crash
+GStreamer-H.264-V4L2@CVMA1_Sony_D,Crash
+GStreamer-H.264-V4L2@CVMA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMANL1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMANL2_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMAPAQP3_Sony_E,Crash
+GStreamer-H.264-V4L2@CVMAQP2_Sony_G,Crash
+GStreamer-H.264-V4L2@CVMAQP3_Sony_D,Crash
+GStreamer-H.264-V4L2@CVMP_MOT_FLD_L30_B,Crash
+GStreamer-H.264-V4L2@CVMP_MOT_FRM_L31_B,Crash
+GStreamer-H.264-V4L2@CVNLFI1_Sony_C,Crash
+GStreamer-H.264-V4L2@CVNLFI2_Sony_H,Crash
+GStreamer-H.264-V4L2@CVPA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@FI1_Sony_E,Crash
+GStreamer-H.264-V4L2@FM1_BT_B,Crash
+GStreamer-H.264-V4L2@FM1_FT_E,Crash
+GStreamer-H.264-V4L2@FM2_SVA_C,Crash
+GStreamer-H.264-V4L2@MR6_BT_B,Crash
+GStreamer-H.264-V4L2@MR7_BT_B,Crash
+GStreamer-H.264-V4L2@MR8_BT_B,Crash
+GStreamer-H.264-V4L2@MR9_BT_B,Crash
+GStreamer-H.264-V4L2@SP1_BT_A,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_1_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_2_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_3_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_PAFF_1r2,Crash
+GStreamer-H.264-V4L2@Sharp_MP_PAFF_2r,Crash
+GStreamer-H.264-V4L2@cabac_mot_fld0_full,Crash
+GStreamer-H.264-V4L2@cabac_mot_mbaff0_full,Crash
+GStreamer-H.264-V4L2@cabac_mot_picaff0_full,Crash
+GStreamer-H.264-V4L2@cama1_vtc_c,Crash
+GStreamer-H.264-V4L2@cama2_vtc_b,Crash
+GStreamer-H.264-V4L2@cama3_vtc_b,Crash
+GStreamer-H.264-V4L2@cavlc_mot_fld0_full_B,Crash
+GStreamer-H.264-V4L2@cavlc_mot_mbaff0_full_B,Crash
+GStreamer-H.264-V4L2@cavlc_mot_picaff0_full_B,Crash
+GStreamer-H.264-V4L2@sp2_bt_b,Crash
+GStreamer-H.265-V4L2@AMP_A_Samsung_7,Crash
+GStreamer-H.265-V4L2@AMP_B_Samsung_7,Crash
+GStreamer-H.265-V4L2@AMP_D_Hisilicon_3,Crash
+GStreamer-H.265-V4L2@AMP_E_Hisilicon_3,Crash
+GStreamer-H.265-V4L2@AMP_F_Hisilicon_3,Crash
+GStreamer-H.265-V4L2@DBLK_A_MAIN10_VIXS_4,Crash
+GStreamer-H.265-V4L2@DELTAQP_A_BRCM_4,Timeout
+GStreamer-H.265-V4L2@INITQP_B_Main10_Sony_1,Crash
+GStreamer-H.265-V4L2@IPRED_A_docomo_2,Crash
+GStreamer-H.265-V4L2@IPRED_C_Mitsubishi_3,Crash
+GStreamer-H.265-V4L2@MVDL1ZERO_A_docomo_4,Timeout
+GStreamer-H.265-V4L2@PICSIZE_A_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_B_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_C_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_D_Bossen_1,Crash
+GStreamer-H.265-V4L2@PPS_A_qualcomm_7,Crash
+GStreamer-H.265-V4L2@RAP_B_Bossen_2,Crash
+GStreamer-H.265-V4L2@RPS_F_docomo_2,Crash
+GStreamer-H.265-V4L2@SAODBLK_A_MainConcept_4,Timeout
+GStreamer-H.265-V4L2@SAODBLK_B_MainConcept_4,Timeout
+GStreamer-H.265-V4L2@SAO_G_Canon_3,Crash
+GStreamer-H.265-V4L2@SDH_A_Orange_4,Crash
+GStreamer-H.265-V4L2@TILES_A_Cisco_2,Timeout
+GStreamer-H.265-V4L2@TILES_B_Cisco_1,Timeout
+GStreamer-H.265-V4L2@TSUNEQBD_A_MAIN10_Technicolor_2,Crash
+GStreamer-H.265-V4L2@TUSIZE_A_Samsung_1,Crash
+GStreamer-H.265-V4L2@VPSSPSPPS_A_MainConcept_1,Crash
+GStreamer-H.265-V4L2@WPP_A_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_B_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_C_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_D_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_D_ericsson_MAIN_2,Crash
+GStreamer-H.265-V4L2@WPP_E_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_F_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WP_A_MAIN10_Toshiba_3,Crash
+GStreamer-H.265-V4L2@WP_MAIN10_B_Toshiba_3,Crash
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
+GStreamer-VP9-V4L2@vp90-2-02-size-lf-1920x1080.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-08-tile_1x8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-08-tile_1x8_frame_parallel.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-1-2-4-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-1-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-2-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-4-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-4-2-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-2-4-8-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-8-4-2-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-2-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-2-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-4-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-4-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-16-intra-only.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-22-svc_1280x720_1.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-22-svc_1280x720_3.ivf,Fail
+GStreamer-VP9-V4L2@vp91-2-04-yuv422.webm,Crash
+GStreamer-VP9-V4L2@vp91-2-04-yuv444.webm,Crash
diff --git a/drivers/media/ci/xfails/qcom-iris-ar50lt-gen2-qcm2290-flakes.txt b/drivers/media/ci/xfails/qcom-iris-ar50lt-gen2-qcm2290-flakes.txt
new file mode 100644
index 000000000000..981c544ad0a4
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-ar50lt-gen2-qcm2290-flakes.txt
@@ -0,0 +1,17 @@
+# Known-flaky tests on iris / ar50lt-gen2-qcm2290 (RB1, Gen2 firmware).
+# One POSIX-extended regex per line, matched against "<decoder>@<vector>".
+
+FFmpeg-H.265-v4l2m2m@AMP_[DE]_Hisilicon_3
+FFmpeg-VP9-v4l2m2m@vp90-2-12-droppable_3\.ivf
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_5_3-4\.webm
+
+# Results change from run to run in CI; not investigated yet.
+^FFmpeg-H\.265-v4l2m2m@VPSSPSPPS_A_MainConcept_1$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_7_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_5_3-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_7_3-4\.webm$

-- 
2.47.3

