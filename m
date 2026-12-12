Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091280;
	b=UklYryTQeCamVmRhGOseljSvp7ahv0VHb5k3R8qHaqFgz7V0kqIUVZMpXniRcjOBtqyD
	 /721XPBCMfAP1T+4qJkec/+gBRm96SlQ0++g3orZA8wgkpEd4IQ57CKb79CDe1JU45aeq
	 6R9JNBOedh2UEv1mBk3E5Ydut4DhJueLRG1uc0CsLlEV2WW4yMKjx17vBwdiHtvykocJc
	 faf7Ngum2PzBJmgC0KnE3GgIO7NynA3hIqhgWfkmGTDOjLT7zKlnzkHY0oEnC577kaOdc
	 ld329Vhis0MadCzO/Le33CMRbPRsXRbeYl2YDa4e4FwcVRyK+5Sd1l2bZPIjTn5Jazw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091280;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NbX898gCyHc00PkTWOPTIEkmieAjB3q2ydR1icK57rQ=;
	b=LHuSA7QHIO3XRTWcpzjL/aX8Qaw1VzPR6deRwl0GoJ5bSsG2R4+/Co8yakNaGD5whzzr
	 UCu0uanOnroT1TqQMJNAFY8pScLDVeY4C9lG+FbdHA0Zpnp6R8uX2DBqfGIK4c7RRkIqm
	 f5uih9b0fRbpOwynjq+MBCY/ETw48wKLH2dELyyjTSkJpmMOm7H6/85PAxVnPGMZEgdXy
	 YLNTKJ7u1pUTlSmACktM09Eb8Zoencc40n0v5jC9CSd/AS1kUoPAi4kNj5cKNy+1FoiDs
	 fAS0ezIH/Z2qxsau4UiR0SSOwJnMrUCga+YrJPFN+HiCqqEltM9xEh+LCst6m9bok0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFEC606A336;
	Sat, 12 Dec 2026 16:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AFEC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNw9-000000005MD-2EpE;
	Sat, 12 Dec 2026 16:01:13 +0000
Date: Sat, 12 Dec 2026 16:01:10 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Bryan O'Donoghue <bod@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Gerald Loacker <gerald.loacker@wolfvision.net>,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Cc: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH v2 6/6] media: synopsys: csi2rx: handle the error interrupts
Message-ID: <6f3023b81339f0fedc9a70ab6eac51201b3071b1.1797085955.git.daniel@makrotopia.org>
References: <cover.1797085955.git.daniel@makrotopia.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797085955.git.daniel@makrotopia.org>

The receiver reports lost synchronisation, frame boundary and sequence
errors, CRC and ECC results and unknown data types in two clear-on-read
registers with an interrupt line each. The driver masks all of them, so
a link that drops packets, and with them image lines, leaves no trace.

Request the err1 and err2 interrupts where the firmware names them,
unmask the sources while the receiver runs and count each class in
debugfs. The unrecognised data type source stays masked as in the
vendor driver. The masks are written again in the runtime resume, which
resets the block.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2:
- rebased onto the Y8/Y10 support and the D-PHY testclr fix
- v1: https://lore.kernel.org/linux-media/cc10d5865e0685d07305490e25bd425eadd43582.1793702189.git.daniel@makrotopia.org/

 .../media/platform/synopsys/dw-mipi-csi2rx.c  | 122 +++++++++++++++++-
 1 file changed, 117 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
index 745a180a14de5..10634843ad9eb 100644
--- a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
+++ b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
@@ -9,7 +9,9 @@
 
 #include <linux/bitfield.h>
 #include <linux/clk.h>
+#include <linux/debugfs.h>
 #include <linux/delay.h>
+#include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/module.h>
@@ -54,6 +56,18 @@
 
 #define IPI_MEM_FLUSH_AUTO		BIT(8)
 
+#define ERR1_PHY_SOT_SYNC GENMASK(3, 0)
+#define ERR1_FRAME_BOUNDARY GENMASK(7, 4)
+#define ERR1_FRAME_SEQUENCE GENMASK(11, 8)
+#define ERR1_FRAME_DATA GENMASK(15, 12)
+#define ERR1_CRC GENMASK(28, 24)
+
+#define ERR2_PHY_ESCAPE GENMASK(3, 0)
+#define ERR2_PHY_SOT GENMASK(7, 4)
+#define ERR2_ECC_CORRECTED GENMASK(11, 8)
+#define ERR2_DATA_TYPE GENMASK(15, 12)
+#define ERR2_PHY_CODE BIT(24)
+
 enum dw_mipi_csi2rx_regs_index {
 	DW_MIPI_CSI2RX_N_LANES,
 	DW_MIPI_CSI2RX_RESETN,
@@ -100,6 +114,25 @@ struct dw_mipi_csi2rx_format {
 	u8 csi_dt;
 };
 
+struct dw_mipi_csi2rx_error {
+	enum dw_mipi_csi2rx_regs_index reg;
+	u32 mask;
+	const char *name;
+};
+
+static const struct dw_mipi_csi2rx_error dw_mipi_csi2rx_errors[] = {
+	{ DW_MIPI_CSI2RX_ERR1, ERR1_PHY_SOT_SYNC, "phy_sot_sync" },
+	{ DW_MIPI_CSI2RX_ERR1, ERR1_FRAME_BOUNDARY, "frame_boundary" },
+	{ DW_MIPI_CSI2RX_ERR1, ERR1_FRAME_SEQUENCE, "frame_sequence" },
+	{ DW_MIPI_CSI2RX_ERR1, ERR1_FRAME_DATA, "frame_data" },
+	{ DW_MIPI_CSI2RX_ERR1, ERR1_CRC, "crc" },
+	{ DW_MIPI_CSI2RX_ERR2, ERR2_PHY_ESCAPE, "phy_escape" },
+	{ DW_MIPI_CSI2RX_ERR2, ERR2_PHY_SOT, "phy_sot" },
+	{ DW_MIPI_CSI2RX_ERR2, ERR2_ECC_CORRECTED, "ecc_corrected" },
+	{ DW_MIPI_CSI2RX_ERR2, ERR2_DATA_TYPE, "data_type" },
+	{ DW_MIPI_CSI2RX_ERR2, ERR2_PHY_CODE, "phy_code" },
+};
+
 struct dw_mipi_csi2rx_device {
 	struct device *dev;
 
@@ -108,6 +141,9 @@ struct dw_mipi_csi2rx_device {
 	unsigned int clks_num;
 	struct phy *phy;
 	struct reset_control *reset;
+	bool err_irqs;
+	struct dentry *debugfs_dir;
+	unsigned long error_count[ARRAY_SIZE(dw_mipi_csi2rx_errors)];
 
 	const struct dw_mipi_csi2rx_format *formats;
 	unsigned int formats_num;
@@ -353,6 +389,73 @@ static inline u32 dw_mipi_csi2rx_read(struct dw_mipi_csi2rx_device *csi2,
 	return readl(dw_mipi_csi2rx_get_regaddr(csi2, index));
 }
 
+static void dw_mipi_csi2rx_mask_errors(struct dw_mipi_csi2rx_device *csi2,
+				       u32 msk1, u32 msk2)
+{
+	if (dw_mipi_csi2rx_has_reg(csi2, DW_MIPI_CSI2RX_MSK1))
+		dw_mipi_csi2rx_write(csi2, DW_MIPI_CSI2RX_MSK1, msk1);
+
+	if (dw_mipi_csi2rx_has_reg(csi2, DW_MIPI_CSI2RX_MSK2))
+		dw_mipi_csi2rx_write(csi2, DW_MIPI_CSI2RX_MSK2, msk2);
+}
+
+static irqreturn_t dw_mipi_csi2rx_err_isr(int irq, void *ctx)
+{
+	struct dw_mipi_csi2rx_device *csi2 = ctx;
+	const struct dw_mipi_csi2rx_error *error;
+	unsigned int i;
+	u32 err[2];
+
+	err[0] = dw_mipi_csi2rx_read(csi2, DW_MIPI_CSI2RX_ERR1);
+	err[1] = dw_mipi_csi2rx_read(csi2, DW_MIPI_CSI2RX_ERR2);
+	if (!err[0] && !err[1])
+		return IRQ_NONE;
+
+	for (i = 0; i < ARRAY_SIZE(dw_mipi_csi2rx_errors); i++) {
+		error = &dw_mipi_csi2rx_errors[i];
+		if (err[error->reg - DW_MIPI_CSI2RX_ERR1] & error->mask)
+			csi2->error_count[i]++;
+	}
+
+	return IRQ_HANDLED;
+}
+
+static int dw_mipi_csi2rx_request_irqs(struct dw_mipi_csi2rx_device *csi2,
+				       struct platform_device *pdev)
+{
+	static const char *const names[] = { "err1", "err2" };
+	unsigned int i;
+	int irq, ret;
+
+	for (i = 0; i < ARRAY_SIZE(names); i++) {
+		irq = platform_get_irq_byname_optional(pdev, names[i]);
+		if (irq == -ENXIO)
+			continue;
+		if (irq < 0)
+			return irq;
+
+		ret = devm_request_irq(&pdev->dev, irq, dw_mipi_csi2rx_err_isr,
+				       0, dev_name(&pdev->dev), csi2);
+		if (ret)
+			return ret;
+
+		csi2->err_irqs = true;
+	}
+
+	return 0;
+}
+
+static void dw_mipi_csi2rx_debugfs_init(struct dw_mipi_csi2rx_device *csi2)
+{
+	unsigned int i;
+
+	csi2->debugfs_dir = debugfs_create_dir(dev_name(csi2->dev), NULL);
+
+	for (i = 0; i < ARRAY_SIZE(dw_mipi_csi2rx_errors); i++)
+		debugfs_create_ulong(dw_mipi_csi2rx_errors[i].name, 0444,
+				     csi2->debugfs_dir, &csi2->error_count[i]);
+}
+
 static const struct dw_mipi_csi2rx_format *
 dw_mipi_csi2rx_find_format(struct dw_mipi_csi2rx_device *csi2, u32 mbus_code)
 {
@@ -435,6 +538,9 @@ static int dw_mipi_csi2rx_start(struct dw_mipi_csi2rx_device *csi2)
 	if (csi2->drvdata->dphy_deassert_reset)
 		csi2->drvdata->dphy_deassert_reset(csi2);
 
+	if (csi2->err_irqs)
+		dw_mipi_csi2rx_mask_errors(csi2, 0, ERR2_DATA_TYPE);
+
 	dw_mipi_csi2rx_write(csi2, DW_MIPI_CSI2RX_RESETN, 1);
 
 	if (csi2->drvdata->ipi_enable)
@@ -449,11 +555,7 @@ static void dw_mipi_csi2rx_stop(struct dw_mipi_csi2rx_device *csi2)
 
 	dw_mipi_csi2rx_write(csi2, DW_MIPI_CSI2RX_RESETN, 0);
 
-	if (dw_mipi_csi2rx_has_reg(csi2, DW_MIPI_CSI2RX_MSK1))
-		dw_mipi_csi2rx_write(csi2, DW_MIPI_CSI2RX_MSK1, ~0);
-
-	if (dw_mipi_csi2rx_has_reg(csi2, DW_MIPI_CSI2RX_MSK2))
-		dw_mipi_csi2rx_write(csi2, DW_MIPI_CSI2RX_MSK2, ~0);
+	dw_mipi_csi2rx_mask_errors(csi2, ~0, ~0);
 }
 
 static const struct media_entity_operations dw_mipi_csi2rx_media_ops = {
@@ -1000,6 +1102,10 @@ static int dw_mipi_csi2rx_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(csi2->reset),
 				     "failed to get reset\n");
 
+	ret = dw_mipi_csi2rx_request_irqs(csi2, pdev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to request irqs\n");
+
 	csi2->formats = formats;
 	csi2->formats_num = ARRAY_SIZE(formats);
 
@@ -1012,6 +1118,8 @@ static int dw_mipi_csi2rx_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret,
 				     "failed to initialize MIPI CSI-2 PHY\n");
 
+	dw_mipi_csi2rx_debugfs_init(csi2);
+
 	ret = dw_mipi_csi2rx_register(csi2);
 	if (ret)
 		goto err_phy_exit;
@@ -1019,6 +1127,7 @@ static int dw_mipi_csi2rx_probe(struct platform_device *pdev)
 	return 0;
 
 err_phy_exit:
+	debugfs_remove_recursive(csi2->debugfs_dir);
 	phy_exit(csi2->phy);
 
 	return ret;
@@ -1029,6 +1138,7 @@ static void dw_mipi_csi2rx_remove(struct platform_device *pdev)
 	struct dw_mipi_csi2rx_device *csi2 = platform_get_drvdata(pdev);
 
 	dw_mipi_csi2rx_unregister(csi2);
+	debugfs_remove_recursive(csi2->debugfs_dir);
 	phy_exit(csi2->phy);
 }
 
@@ -1056,6 +1166,8 @@ static int dw_mipi_csi2rx_runtime_resume(struct device *dev)
 		return ret;
 	}
 
+	dw_mipi_csi2rx_mask_errors(csi2, ~0, ~0);
+
 	return 0;
 }
 
-- 
2.56.1
