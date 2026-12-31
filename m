Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742094;
	b=LkKsGddPcXekBNTIb+qNYDi+UyRMLLk7oW6jPA75UhwNvu/FnKzVeceW3ohN/KDQCQpR
	 SGtpP2QXt3wdhR15E6b2qaHSjcb9SBj8Cljhz5XPCzw2upjiFtRB9Gd/fau6Kh2AcLa4/
	 wNC6B5caNvSva1lKxr3UN+L4BoRACxhGavbD0lI//WqzKDjIvgR3MD3lSpjJEEzNxaP7C
	 k/sVhqxAc2ZqXWHOjhxIzzrpPZBVH+UKOwAn4jTo9rMT2xsjDYHDfLG6BhoWTF/D8iNaE
	 BJ+UIPKsoKLwiSI9NSAnSuLuiwjymb0/lBR+UW3D421g+yFmX4od3lAbfAexGoHbXyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742094;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=3Cg/p8uaXZ4eMcUzQV8ypOP0qTio7JIMALfsj+QAoa0=;
	b=Z5OL6tfo9IzZagviaZRWF2AX3t8SrV4PsKg9YK/RiPZU+rYNDfDU76cQxIj+G+oi09qB
	 X+PHIRG2P+4b+IO0WnWvbstJrD4r7RH8ie6CVSEtAeD3KfbLmBnGka0uDGhp25vjE5J8H
	 fpVTIWQlfOXhUw0sJKFnh0KX/57k7H/HZMsABqKF19U8L3TqLsf3rEXbNe9idDy1klmzX
	 uHqi2RomJOwq400IV0kV9vJXz4yLn3WJdn9gtRgfaP3jzfkaQwCtg+xxay6Jm8tqLR5h4
	 JnBqia9qSwx8VXdS8AQ/eAjxTOIB6aNK6RgicwjiEZlyOwzrB0fsKzGjoqjF680SwfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=X4oZos6R;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=g9flXK+f;
	arc=none smtp.remote-ip=23.251.234.56
Received: from e234-56.smtp-out.ap-northeast-1.amazonses.com (e234-56.smtp-out.ap-northeast-1.amazonses.com [23.251.234.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E765C606A683;
	Thu, 31 Dec 2026 18:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E765C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=X4oZos6R;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=g9flXK+f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798742092;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=xZtZTB7tHQRy2klVfjwg6PxcflYsEnGBwwkgoEWZu7Y=;
	b=X4oZos6RgLHugfVb7xA5t9rphzP585mTpA9huaXWADPYUTR3itm/y10pH9h9SgOX
	H0OLSYROhRTnHQrupeFPLkRPsoYgv2afcuDnBktuxBGK1N9ni5ePuGCdTwmYJuJlNBA
	4ddeC4HEf166WgcWAjPoHUcyz9Ks+wPrzedystDM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798742092;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=xZtZTB7tHQRy2klVfjwg6PxcflYsEnGBwwkgoEWZu7Y=;
	b=g9flXK+f/TKADsMyGq6/jBXGHpZ6fyHVl+aITekZW+1QWLdTzwj89EWG8BzWSXrO
	mTrWqk/gly6ZkxDrJMFpOUbo7EKJVK2wCe7naQNRAS/34VdwdiBteDb1L/m5ic1ivxj
	PLw+d28j8CKugXfapmM906amQVaSzvs6LdXsx76U=
In-Reply-To:
 <010601a2cd50e4d4-de8bba07-106b-4998-960e-898c50975ad1-000000@ap-northeast-1.amazonses.com>
References:
 <010601a2cd50e4d4-de8bba07-106b-4998-960e-898c50975ad1-000000@ap-northeast-1.amazonses.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: vladimir.zapolskiy@linaro.org, loic.poulain@oss.qualcomm.com, 
	mchehab@kernel.org, wenmeng.liu@oss.qualcomm.com, 
	william.bright@imd-tec.com, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/4] media: qcom: camss: Route CSID680 PIX completions
 through IPP
Message-ID: <010601a2cd622a3d-181d51b3-b13b-4f89-8a67-9c8c0fd93185-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 31 Dec 2026 18:34:52 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.31-23.251.234.56

Use port 3 for the image pixel path on matching full CSID and VFE
instances on X1E80100. Select VC0 and derive the pixel pattern and
decoder from the negotiated Bayer format.

Acknowledge IPP register updates=
 separately from RDI updates.
Serialize changes to the shared update mask =
with the command write
so an IRQ and a buffer submission cannot lose each =
other's changes.

Deliver one group-zero completion for the image even =
though it
uses two write masters. Keep the fourth RDI on Lite instances.

Assisted-by: Codex:GPT-6
Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
 .../platform/qcom/camss/camss-csid-680.c      | 140 ++++++++++++++----
 .../media/platform/qcom/camss/camss-csid.h    |   2 +
 2 files changed, 115 insertions(+), 27 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-680.c =
b/drivers/media/platform/qcom/camss/camss-csid-680.c
index 8ed190db5b..59bfbf6f0f 100644
--- a/drivers/media/platform/qcom/camss=
/camss-csid-680.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-680.c
@@ -4,10 +4,12 @@
  *
  * Copyright (C) 2020-2025 Linaro Ltd.
  */
+#include <linux/bitfield.h>
 #include <linux/completion.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/spinlock.h>
=20
 #include "camss.h"
 #include "camss-csid.h"
@@ -41,7 +43,7 @@
 #define		CSID_CSI2_RDIN_ERROR_REC_HEIGHT_VIOLATION		BIT(26)
 #define		CSID_CSI2_RDIN_BATCH_END_MISSING_VIOLATION		BIT(25)
 #define		CSID_CSI2_RDIN_ILLEGAL_BATCH_ID_IRQ			BIT(24)
-#define		CSID_CSI2_RDIN_RUP_DONE					BIT(23)
+#define		CSID_RUP_DONE						=
BIT(23)
 #define		CSID_CSI2_RDIN_CAMIF_EPOCH_1_IRQ			BIT(22)
 #define		CSID_CSI2_RDIN_CAMIF_EPOCH_0_IRQ			BIT(21)
 #define		CSID_CSI2_RDIN_ERROR_REC_OVERFLOW_IRQ			BIT(19)
@@ -69,6 +71,23 @@
 #define CSID_CSI2_RDIN_IRQ_CLEAR(rdi)				(0xf4 + 0x10 *=
 (rdi))
 #define CSID_CSI2_RDIN_IRQ_SET(rdi)				(0xf8 + 0x10 * (rdi))
=20
+#define CSID_IPP_IRQ_STATUS			0xac
+#define CSID_IPP_IRQ_MASK			0xb0
+#define CSID_IPP_IRQ_CLEAR			0xb4
+#define CSID_IPP_CFG0				0x300
+#define		IPP_CFG0_EN			BIT(31)
+#define		IPP_CFG0_DT			GENMASK(21, 16)
+#define		IPP_CFG0_DECODE			GENMASK(15, 12)
+#define CSID_IPP_CTRL				0x304
+#define		IPP_START_FRAME_BOUNDARY	BIT(0)
+#define CSID_IPP_CFG1				0x310
+#define		IPP_PIX_STORE			BIT(14)
+#define		IPP_TIMESTAMP			BIT(9)
+#define		IPP_STROBE			BIT(1)
+#define CSID_IPP_CAMIF_FRAME_CFG		0x330
+#define		IPP_CAMIF_PATTERN		GENMASK(26, 24)
+#define CSID_IPP_RUP_AUP			=
(BIT(0) | BIT(16))
+
 #define CSID_TOP_IRQ_STATUS					0x7c
 #define CSID_TOP_IRQ_MASK					0x80
 #define CSID_TOP_IRQ_CLEAR					0x84
@@ -165,22 +184,37 @@
 #define CSID_RDI_LINE_DROP_PATTERN(rdi)				(0x560 + =
0x100 * (rdi))
 #define CSID_RDI_LINE_DROP_PERIOD(rdi)				(0x564 + 0x100 * =
(rdi))
=20
-static inline int reg_update_rdi(struct csid_device *csid, int =
n)
+static bool csid_port_is_ipp(struct csid_device *csid, int port)
 {
-	return BIT(4 + n) + BIT(20 + n);
+	const struct camss_resources *res =3D =
csid->camss->res;
+
+	return port =3D=3D VFE_LINE_PIX && res->version =
=3D=3D CAMSS_X1E80100 &&
+	       !csid_is_lite(csid) && csid->id < =
res->vfe_num &&
+	       !res->vfe_res[csid->id].vfe.is_lite &&
+	       res->vfe_res[csid->id].vfe.line_num > VFE_LINE_PIX;
 }
=20
-static void csid_reg_update(struct csid_device *csid, int port_id)
+static u32 csid_update_mask(struct csid_device *csid, int n)
 {
-	csid->reg_update |=3D reg_update_rdi(csid, port_id);
-	writel(csid->reg_update, csid->base + CSID_REG_UPDATE_CMD);
+	if (csid_port_is_ipp(csid, n))
+		return CSID_IPP_RUP_AUP;
+
+	return BIT(4 + n) | BIT(20 + n);
 }
=20
-static inline void =
csid_reg_update_clear(struct csid_device *csid,
-					 int port_id)
+/* Queueing a buffer and acknowledging an update can run on different CPUs=
. */
+static void csid_subdev_reg_update(struct csid_device *csid, int =
port_id, bool clear)
 {
-	csid->reg_update &=3D ~reg_update_rdi(csid, =
port_id);
+	u32 mask =3D csid_update_mask(csid, port_id);
+	unsigned long flags;
+
+	spin_lock_irqsave(&csid->reg_update_lock, =
flags);
+	if (clear)
+		csid->reg_update &=3D ~mask;
+	else
+		csid->reg_update |=3D mask;
 	writel(csid->reg_update, csid->base + =
CSID_REG_UPDATE_CMD);
+	spin_unlock_irqrestore(&csid->reg_update_lock, =
flags);
 }
=20
 static void __csid_configure_rx(struct csid_device *csid,
@@ -296,6 +330,42 @@ static void __csid_configure_rdi_stream(struct =
csid_device *csid, u8 enable, u8
 	writel(val, csid->base + =
CSID_RDI_CFG0(port));
 }
=20
+static void csid_configure_ipp(struct =
csid_device *csid, bool enable)
+{
+	const struct csid_formats *formats =3D=
 csid->res->formats;
+	u32 code =3D csid->fmt[MSM_CSID_PAD_FIRST_SRC + =
VFE_LINE_PIX].code;
+	const struct csid_format_info *format;
+	u32 cfg, frame;
+	int pattern;
+
+	writel(0, csid->base + CSID_IPP_CTRL);
+	if (!enable) {
+		writel(0, csid->base + CSID_IPP_CFG0);
+		csid_subdev_reg_update(csid, VFE_LINE_PIX, true);
+		return;
+	}
+
+	/* Like the RDI path, receive virtual channel zero. */
+	pattern =3D csid_ipp_bayer_pattern(code);
+	if (pattern < 0)
+		return;
+
+	format =3D csid_get_fmt_entry(formats->formats, formats->nformats, code);
+
+	cfg =3D FIELD_PREP(IPP_CFG0_DT, format->data_type) |
+	      FIELD_PREP(IPP_CFG0_DECODE, format->decode_format);
+	writel(cfg, csid->base + CSID_IPP_CFG0);
+	writel(IPP_PIX_STORE | =
IPP_TIMESTAMP | IPP_STROBE,
+	       csid->base + CSID_IPP_CFG1);
+	frame =3D readl(csid->base + CSID_IPP_CAMIF_FRAME_CFG);
+	frame &=3D ~IPP_CAMIF_PATTERN;
+	frame |=3D FIELD_PREP(IPP_CAMIF_PATTERN,=
 pattern);
+	writel(frame, csid->base + CSID_IPP_CAMIF_FRAME_CFG);
+	writel(cfg | IPP_CFG0_EN, csid->base + CSID_IPP_CFG0);
+	writel(IPP_START_FRAME_BOUNDARY, csid->base + CSID_IPP_CTRL);
+	csid_subdev_reg_update(csid, VFE_LINE_PIX, false);
+}
+
 static void csid_configure_stream(struct csid_device *csid, u8 enable)
 {
 	int i;
@@ -305,6 +375,12 @@ static void csid_configure_stream(struct =
csid_device *csid, u8 enable)
 	/* Loop through all enabled ports and =
configure a stream for each */
 	for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS=
; i++) {
 		if (csid->phy.en_vc & BIT(i)) {
+			if (csid_port_is_ipp(csid, =
i)) {
+				__csid_configure_rx(csid, &csid->phy, 0);
+				csid_configure_ipp(csid, enable);
+				continue;
+			}
+
 			__csid_configure_rdi_stream(csid, enable, i, 0);
 			__csid_configure_rx(csid, &csid->phy, 0);
 			__csid_ctrl_rdi(csid, =
enable, i);
@@ -343,8 +419,13 @@ static int csid_reset(struct csid_device =
*csid)
 	}
=20
 	for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS; i++) {
+		if (csid_port_is_ipp(csid, i)) {
+			writel(CSID_RUP_DONE, csid->base + =
CSID_IPP_IRQ_MASK);
+			continue;
+		}
+
 		/* Enable RUP done for the =
client port */
-		writel(CSID_CSI2_RDIN_RUP_DONE, csid->base + =
CSID_CSI2_RDIN_IRQ_MASK(i));
+		writel(CSID_RUP_DONE, csid->base + =
CSID_CSI2_RDIN_IRQ_MASK(i));
 	}
=20
 	/* Clear RDI status */
@@ -359,11 +440,6 @@ static int csid_reset(struct csid_device *csid)
 	return 0;
 }
=20
-static void csid_rup_complete(struct csid_device *csid,=
 int rdi)
-{
-	csid_reg_update_clear(csid, rdi);
-}
-
 /*
  * csid_isr - CSID module interrupt service routine
  * @irq: Interrupt line
@@ -373,8 +449,8 @@ static void =
csid_rup_complete(struct csid_device *csid, int rdi)
  */
 static irqreturn_t csid_isr(int irq, void *dev)
 {
-	struct camss_buf_done_info info;
 	struct csid_device *csid =3D dev;
+	struct camss_buf_done_info info =3D { .hw_id =3D csid->id };
 	u32 buf_done_val, val, val_top;
 	int i;
=20
@@ -390,17 +466,32 @@ static=
 irqreturn_t csid_isr(int irq, void *dev)
 	buf_done_val =3D =
readl(csid->base + CSID_BUF_DONE_IRQ_STATUS);
 	writel(buf_done_val, =
csid->base + CSID_BUF_DONE_IRQ_CLEAR);
=20
-	/* Process state for each RDI =
channel */
+	/* Process each IPP or RDI port. */
 	for (i =3D 0; i < =
MSM_CSID_MAX_SRC_STREAMS; i++) {
+		if (csid_port_is_ipp(csid, i)) {
+			val =3D readl(csid->base + CSID_IPP_IRQ_STATUS);
+			writel(val, csid->base + CSID_IPP_IRQ_CLEAR);
+			if (val & =
CSID_RUP_DONE)
+				csid_subdev_reg_update(csid, i, true);
+
+			/* Both NV12 planes complete together on group zero. */
+			if (buf_done_val & BIT(0)) {
+				info.port_id =3D i;
+				info.status =3D BIT(0);
+				camss_buf_done(csid->camss, &info);
+			}
+			continue;
+		}
+
 		val =3D readl(csid->base + CSID_CSI2_RDIN_IRQ_STATU=
S(i));
 		if (val)
 			writel(val, csid->base + CSID_CSI2_RDIN_IRQ_CLEAR(i)=
);
=20
-		if (val & CSID_CSI2_RDIN_RUP_DONE)
-			csid_rup_complete(csid, =
i);
+		if (val & CSID_RUP_DONE)
+			csid_subdev_reg_update(csid, i, true);
=20
 		if (buf_done_val & BIT(BUF_DONE_IRQ_STATUS_RDI_OFFSET + i)) {
-			info.hw_id =3D csid->id;
+			info.status =3D 0;
 			info.port_id =3D i;
 			camss_buf_done(csid->camss, &info);
 		}
@@ -416,16 +507,11 @@ static =
irqreturn_t csid_isr(int irq, void *dev)
 	return IRQ_HANDLED;
 }
=20
-static void csid_subdev_reg_update(struct csid_device *csid, int port_id, =
bool is_clear)
+static void csid_subdev_init(struct csid_device *csid)
 {
-	if (is_clear)
-		csid_reg_update_clear(csid, port_id);
-	else
-		csid_reg_update(csid, port_id);
+	spin_lock_init(&csid->reg_update_lock)=
;
 }
=20
-static void csid_subdev_init(struct csid_device *csid) {}
-
 const struct csid_hw_ops csid_ops_680 =3D {
 	.configure_testgen_pattern =
=3D NULL,
 	.configure_stream =3D csid_configure_stream,
diff --git a/drivers/media/platform/qcom/camss/camss-csid.h =
b/drivers/media/platform/qcom/camss/camss-csid.h
index b67cb1306a..=
47c64dc0f4 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.h
+++ b/drivers/media/platform/qcom/camss/camss-csid.h
@@ -12,6 +12,7 @@
=20
 #include <linux/clk.h>
 #include <linux/interrupt.h>
+#include <linux/spinlock_types.h>
 #include <media/media-entity.h>
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-device.h>
@@ -160,6 +161,7 @@ struct csid_device {
 	void __iomem *base;
 	u32 irq;
 	char irq_name[30];
+	spinlock_t reg_update_lock; /* CSID680 update mask =
and command */
 	u32 reg_update;
 	u8 ipp_port;	/* source port the IPP =
feeds: PIX, or RDI0 for NV12 compat */
 	struct camss_clock *clock;
