Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330327;
	b=ztz2TzsDRhtWwVvfsHRc+Du/34CXDAN75y6D3kn47ykLRcGzbK6wmcXsUl7kv7YJq4BJ
	 FXTvVYZkS3bGN7zmyKcqrg6S3/zwaWv40tYm671LdKzvkFyeXpEri7kkaLYckWUr+pSHt
	 pVg2BjrXbreYhhEmKxRLg6+EX/+RBsc1BvR9XCwQer6wtotB9WcM09Hx4HG0jW8gXbmc3
	 4a/kmiaXIfCUWccTvHD7pYKy2P82TFRLFSUFRUOat6wLQwftJbh9yV7duxogNTCIZE2tA
	 qg9LL+Rz1XsnJ9dOZ8BISUmTz69YB0UaapE1C0QtfGLW6BxELsZONRn8Mx+Of7qjRTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lpeiDfexQhHxK060n24N7uzczR9aGDjqt8M3RhfufzE=;
	b=bpOWDotLPcC6RXVHHXOpCs5ctPkXVowbbO7JNoWdcywkSW2A+fiw0axeXrgEOuZDOvGO
	 8z9u3LGu9IX9jKCamsQvtC8kvZ/bNUEHvb3HgmM22eEp1GDl7k78pgykq0t78Jys5WhF+
	 UnpJXOUiT+NHYZ/IOp/tlOAGfVZ8AOFkecfsCEuhxSUP80piucm7tkmJytZz4YuazyxQ+
	 pZrfyz07kShNpunBSBE/gqJrZoeteQsfeiNU4jdq/601/Z0lkrzvC2uZ6o5EVDlNWmkPF
	 F3PLGZyxIXGb0ZSmNnc56SHV9Je9eubh8U/d4MZLWRlhVf0+J51VWjgeCF1CUNKuMDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lsONP7LO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XgGPQh65;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943EC60A261A
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 943EC60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lsONP7LO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XgGPQh65
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAOORq4029820
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lpeiDfexQhHxK060n24N7uzczR9aGDjqt8M3RhfufzE=; b=lsONP7LOVABDvzMz
	hT1GU9uwrCqi6Od5/bVVlgzP/XqF3QCdKZmpaGYGO78/BgbuYXNvR97bXkPxMRZc
	Y+owzqfrTZjL55ndABLCyQn4XCrkf0E9kGzu9LmmG+qNPNQhSx5n1eXUsJdzrHQ4
	P0mkceKKXTGKsIu2rwjQQl0E7EIM+DzQYf0DciD40mFVkJgXb30dYd4jRkaaClpg
	axrNbPRMTENC32UKBzS24jsYTN8EWvKbM9UdTH+mu1ZTLwtOT63Krgm6Gox563f0
	dDu9CVjeLsu2JZFIXHP4MCUTqI6JgIzoW4odD6mGfZbs1jJvvNwvFeQT5tDC5P/3
	SYTAVw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh097jg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:25 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d53d0bd3dso7877921cf.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330325; x=1797935125; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpeiDfexQhHxK060n24N7uzczR9aGDjqt8M3RhfufzE=;
        b=XgGPQh65JQI90M0B3ffm5quhXLi6CF/YchbJgshRklpyBJE9UkwIq0eNt5SCAzYePy
         8Or5zXl+ziYq7Vr5L+8v2DPcN1jB0JECZi1GtP1YAZ6sRSV/9xdX6iq/pth/XQLz5nya
         BAiR0AqydidhD92OT9CXh6z/tKF73yn3BtStprFZMSbrQzbRv/5PtSLGKxuo23/Wfeqn
         T2P1VyRH9PNurj0gHlBN/qvHAdE7GElvbPwSqdtBajr7kBH/ADbtJ+XurcEvfEfDb2/z
         9OrOnJ+6h+nzG7ZxfsS3eca0I2USdGbrsDb+Y3Ip4tHN9CITXEp0tlKSDJgTbmV5QvfB
         bMzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330325; x=1797935125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lpeiDfexQhHxK060n24N7uzczR9aGDjqt8M3RhfufzE=;
        b=QfvWIqxwx64J2N8eU5mVzSsBq8sMugcs3njpImiUMVbBAYskfuoIWdzDgtGYBGLni2
         NO6scTdTcYL47DgMHpsSpoNpzG7fV5zUAgL3iysejefzRbM/ZzhNTxUJoFjw2vFrNK/X
         nEsgeSmIPF3Z/u8IvpYGWVbZM8KO+s2HgOwENOSAb+6dMgkEfPGLQn+AmcCibQ4+UlaR
         zAZE8c3dNTPxcy4TYZ3hV2hdT7D5xlGatao5wTLooyRQq/sI75Ow8dCQif5tRSFL8GCM
         N8vQgntB97j9VB/iRMaCgafA0pni6QIPsP9Q9pEqgJWxCf7ooReDvgvEN5HDabsrQUsb
         Gluw==
X-Gm-Message-State: AB4q+uFUe8gwVodZXFQ9VaoadDYsIoexqPWa8NcmefdQOq0z3qdS37kk
	RGa2daedtXEUvdtgmHK91gi5judbVMm7BMPD1nFzxLNE9jyi9EkWZfvG9p7/m83Y5Vdou3svey1
	ujxOUVexvmM8L5XJ+VGMP1+oWkgY3YfCD32mjeTNVk/cduuzpJJzwvtX3Uh49iPP1j1V82TwFeq
	Au
X-Gm-Gg: AZFdTZcnBdm7NE8RNwon+96WJzR0JIfgXxxP3EQjiRfPdv3Guc6fzu2Lxy2yzGGqkh3
	+5Y5qzgZtKUDOlA3JKaLieuG2SDm71rlk/fMKepQCmX3L+ecuzfSnl9LUupvEacmmzbJznb8PCi
	F5epJwaA2sq7lEvmD26y48Txl2Zb5ade0o/4OP+FZEJgWrYlRuz5Vob3NV/BLRR9+mgXN6/TIlX
	vHwRrEnZ3MpBBcp9CymDnwxeWzx1lybCWZHgh2eSxS0Ff/BoX98LYYHUV9kWBsOCrmu7nfRCjOt
	n39+PCiUxFj+aagTOkOIZXXHjaw+G0bTAd8rY4VpBfNMnRi1uUSvfgit9yzbtS6iXL9H07QKPlJ
	rClCT6qYAkFlOkphVdJ41KlAe316kCbBiop+2saTRcJdKM5izwoWixzvJbrkmQD1UAuswyaoABY
	TTZVcUdFCQVNG3V+1dAH+WIkqDPo5uwoIeXARQ2HUMLn7UMLbH2m8vaGEY4r7ovbrsI6NKrtcOo
	MO2+Dm9wqLw1HD85onTZyhBm3b3iahwBe5Rhko=
X-Received: by 2002:ac8:5710:0:b0:535:6e9c:d374 with SMTP id d75a77b69052e-5602fff30ccmr29097151cf.14.1797330324643;
        Tue, 15 Dec 2026 02:25:24 -0800 (PST)
X-Received: by 2002:ac8:5710:0:b0:535:6e9c:d374 with SMTP id d75a77b69052e-5602fff30ccmr29096761cf.14.1797330323990;
        Tue, 15 Dec 2026 02:25:23 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:23 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:05 +0100
Subject: [PATCH v5 14/15] media: qcom: camss: csid-1080: Report the
 hardware SOF timestamp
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
Message-Id: <20261215-camss-hw-ts-v5-14-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXxynH/3YO8rID
 Lv1BSBIk8lt570zhlk4wm1960bk0B+ZEbvXbokVjfGPfQ28sYbLhqS8uO9unsitYVTKFndrKjQw
 mwU5qMH991ObJrJ0Zs/Ja+703Q2kk+tR5MgUOYcC3MYRDDoU/uSB1LBIw2GITg8YEnpE7sx00Nl
 KXuHAEstGMwZIfSDSZMiAGdljtxLQ5E3E9/H/FLsWNiRvzLIJdLLy64Hqy/Pj1S8xi+RjkLIrJk
 Se4W4hR6gjOM7tWjOr6EePqEL3UkVYp8N6AKi/8LGciZjY/hyMhsHSc8+JoMMpIvxBLjg/NXU3q
 /P9PAB3WMQYX0mWwbPdjAx6Ew0J/slSV3lFuP09623jDdQZveTUMUgDsEbJwHhk5kx/DAB0BKvD
 MR4IYT1Hsu9ardqn62hwnoazHE1q9VmqV0i+yzCfHxvr8FSDq0AdOIIiGJSuvHSTg+6JemOtrsR
 xJmbjnUtLkuIxVH7Ciw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b211595 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=VPb6FU7trPL-KTLQj4oA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX0NN3pUZiatYe
 Bnec/RYNGhuGkwI2PqR0tX7pK8rp+l7bCL0VLdNnFR4P8CE+qGTqeNFGbShhNjUuqwWl97Iz4jN
 U1H3wdwLLsEWfIU9KFlCBMyWSgXvIF8=
X-Proofpoint-ORIG-GUID: hnRoDTQVymRJ04-8eBWO-cNAcexI5_BF
X-Proofpoint-GUID: hnRoDTQVymRJ04-8eBWO-cNAcexI5_BF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

The CSID latches the ARM architected counter into TIMESTAMP_CURR0/1_SOF
on every start of frame, and __csid_configure_rdi_stream() already arms
the latch. Implement the sof_ts operation reading the pair, so that the
frame sync event and the buffer timestamp carry the time the frame
started rather than the time the interrupt handler ran.

Titan 1080 keeps the timestamp controls in RDI_CFG0, like everything
before Titan 690 does, so the two result registers are all that is
missing.

The RDI interrupts were left masked until now, the handler only ever
read their status. Unmask the frame start of every enabled RDI, in the
per-RDI mask and in the top level one, since that is what the timestamp
is published from.

Suggested-by: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 .../media/platform/qcom/camss/camss-csid-1080.c    | 46 ++++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss.c          |  5 +++
 2 files changed, 51 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-1080.c b/drivers/media/platform/qcom/camss/camss-csid-1080.c
index 95b035d80f1eaa395b94012e55c47f1656b60373..04ba5eaeed96b330a6a5ba1f0c815308ca624422 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-1080.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-1080.c
@@ -105,6 +105,14 @@
 #define		RDI_PIX_STORE_CFG0_EN			BIT(0)
 #define		RDI_PIX_STORE_CFG0_MIN_HBI		1
 
+/* RDI counter value latched at start of frame, 56 bits over two registers */
+#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)	(csid_is_lite(csid) ?\
+							(0x3124 + 0x200 * (rdi)) :\
+							(0x5524 + 0x200 * (rdi)))
+#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)	(csid_is_lite(csid) ?\
+							(0x3128 + 0x200 * (rdi)) :\
+							(0x5528 + 0x200 * (rdi)))
+
 /* RDI IRQ Status in wrapper */
 #define CSID_CSI2_RDIN_IRQ_STATUS(rdi)	(0x224 + (0x10 * (rdi)))
 #define CSID_CSI2_RDIN_IRQ_MASK(rdi)	(0x228 + (0x10 * (rdi)))
@@ -254,6 +262,25 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
 	writel(val, csid->base + CSID_RDI_CFG0(port));
 }
 
+static void __csid_configure_rdi_irq(struct csid_device *csid, u8 enable, u8 rdi)
+{
+	u32 val = 0;
+
+	if (enable)
+		val = INFO_INPUT_SOF;
+
+	writel(val, csid->base + CSID_CSI2_RDIN_IRQ_MASK(rdi));
+
+	val = readl(csid->base + CSID_TOP_IRQ_MASK);
+
+	if (enable)
+		val |= BIT(TOP_IRQ_STATUS_RDI_OFFSET + rdi);
+	else
+		val &= ~BIT(TOP_IRQ_STATUS_RDI_OFFSET + rdi);
+
+	writel(val, csid->base + CSID_TOP_IRQ_MASK);
+}
+
 static void csid_configure_stream(struct csid_device *csid, u8 enable)
 {
 	u8 i, k;
@@ -264,6 +291,7 @@ static void csid_configure_stream(struct csid_device *csid, u8 enable)
 		if (csid->phy.en_vc & BIT(i)) {
 			__csid_configure_rdi_stream(csid, enable, i, 0);
 			__csid_configure_rx_vc(csid, 0);
+			__csid_configure_rdi_irq(csid, enable, i);
 
 			for (k = 0; k < CAMSS_INIT_BUF_COUNT; k++)
 				__csid_addr_update(csid, i);
@@ -323,6 +351,9 @@ static irqreturn_t csid_isr(int irq, void *dev)
 			val = readl(csid->base + CSID_CSI2_RDIN_IRQ_STATUS(i));
 			writel(val, csid->base + CSID_CSI2_RDIN_IRQ_CLEAR(i));
 
+			if (val & INFO_INPUT_SOF)
+				csid_sof_event(csid, i);
+
 			if (val & INFO_RUP_DONE) {
 				__csid_addr_update_clear(csid, i);
 				__csid_reg_update_clear(csid, i);
@@ -400,12 +431,27 @@ static void csid_subdev_init(struct csid_device *csid)
 	csid->testgen.nmodes = CSID_PAYLOAD_MODE_DISABLED;
 }
 
+static u64 csid_sof_ts(struct csid_device *csid, unsigned int rdi)
+{
+	u32 lo, hi;
+
+	/*
+	 * The pair is latched on SOF rather than counting, so it can be read
+	 * one word at a time without tearing.
+	 */
+	lo = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR0_SOF(rdi));
+	hi = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR1_SOF(rdi));
+
+	return ((u64)hi << 32) | lo;
+}
+
 const struct csid_hw_ops csid_ops_1080 = {
 	.configure_stream = csid_configure_stream,
 	.configure_testgen_pattern = csid_configure_testgen_pattern,
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 	.reg_update = csid_subdev_reg_update,
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 3d294465e973a62d57816b176bb7e141cd740cd4..7599cb0b164cfe19f32f77df4af89b485f6bd7ba 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -55,6 +55,7 @@ static const struct camss_subdev_resources csid_res_kaanapali[] = {
 		.interrupt = { "csid0" },
 		.csid = {
 			.id = 0,
+			.frame_sync_en = true,
 			.parent_dev_ops = &vfe_parent_dev_ops,
 			.hw_ops = &csid_ops_1080,
 			.formats = &csid_formats_gen2
@@ -69,6 +70,7 @@ static const struct camss_subdev_resources csid_res_kaanapali[] = {
 		.interrupt = { "csid1" },
 		.csid = {
 			.id = 1,
+			.frame_sync_en = true,
 			.parent_dev_ops = &vfe_parent_dev_ops,
 			.hw_ops = &csid_ops_1080,
 			.formats = &csid_formats_gen2
@@ -83,6 +85,7 @@ static const struct camss_subdev_resources csid_res_kaanapali[] = {
 		.interrupt = { "csid2" },
 		.csid = {
 			.id = 2,
+			.frame_sync_en = true,
 			.parent_dev_ops = &vfe_parent_dev_ops,
 			.hw_ops = &csid_ops_1080,
 			.formats = &csid_formats_gen2
@@ -98,6 +101,7 @@ static const struct camss_subdev_resources csid_res_kaanapali[] = {
 		.csid = {
 			.id = 3,
 			.is_lite = true,
+			.frame_sync_en = true,
 			.parent_dev_ops = &vfe_parent_dev_ops,
 			.hw_ops = &csid_ops_1080,
 			.formats = &csid_formats_gen2
@@ -113,6 +117,7 @@ static const struct camss_subdev_resources csid_res_kaanapali[] = {
 		.csid = {
 			.id = 4,
 			.is_lite = true,
+			.frame_sync_en = true,
 			.parent_dev_ops = &vfe_parent_dev_ops,
 			.hw_ops = &csid_ops_1080,
 			.formats = &csid_formats_gen2

-- 
2.34.1

