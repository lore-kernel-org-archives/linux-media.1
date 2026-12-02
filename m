Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205142;
	b=dnt+xQQfLa+Llzz2p5+V5Vsy8ZArseEA4zm+kZOqcRla8aK9N9S004KG7ey+NauuMFFf
	 nJ9tfO8Lu3VeZIDbOp9hXdYZNLPozRe51GJ58lW5E+0eXQBJBUHwIs8hl796T4slZQmdZ
	 z4OILGslLm5dXewUgJuHCBo4AHjEaJC/mvY3pTfwO513yDxcIzGDDplntjKu0GmHzoR3y
	 RWCu58ye/ftGTXdNxdxCodY83F6qk8NTaqFy6y+iaWf3bRn7JykmpqA4b4B0PgX9vcT9p
	 AmOZ3aPKYVriPGBggo7SmSAWA6d1Jhu4VJxiQd1ZyLXWIncWDiYFjfU9LJ28c/t3Ylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=l7K0Dg7TzfEcTjzdUVmtjTOqD3LSXMA3WLlrQDXwWVc=;
	b=zjpMdeUXEnWyy5sffNnq8n+Gfm32tYtW9c05C+zetxXqkzWcRcsCHDCR8p9DWFFiNirT
	 aJuXZGoxNUzDojsrAbmXI18cyzpZGnPCoBA6krV3/A/Sa9SujDSQby26LY5yRWQRg3HQ3
	 EuG+kUkxFdULyOMg+i1aVNNTL4dHe+0qeSkUFBwTJgBW+NQkUm0jed9oDBO8RC4gvneYF
	 IBFkGBS0z0seBKgJxsXbFirT7MUeEsCs+2X+lhIFQelmkgfHhus7jBXgodTx4+aso5Seq
	 TCYbUQcqC82Jx6SWLEjtRRVf+wtvCNpVaJiWCmhvp1X13keWDUl1ZXIk+2ZPhUkjINw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oQwf80Kr;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0202A606A33E
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 09:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0202A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oQwf80Kr
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b467581b98so118966215e9.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 01:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796205140; x=1796809940; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l7K0Dg7TzfEcTjzdUVmtjTOqD3LSXMA3WLlrQDXwWVc=;
        b=oQwf80KrdOTqwGPAVKqo4DCOzpzaUZRaF1r1w17aEaovW1ePnFqtscmDsVmIqBraPG
         OIhGZlOAj8tHDQHp4L4xQY1zn/C4tBctInn7s45uYQ0SYKBhw+A1X2qPelslgCGL8oe2
         la0BJ6TQogrxnTBejmSXnMFHM+3bKeZ+ZB38BKVNxJqI2clfrfJMmQVrLoAeyH+LgGhP
         535dXuOFR4zyEYz/a+jcegFpKDV1942wQzEYo1GFm02Lk6leq62qcJuMcb/+qa8IKFF/
         zqVmo494oJmAfDhp0KA6cntaLyQxk32Tst0VA76U4bcRJ1/aE80qtHLgwj61a5Crz6ck
         Hu9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205140; x=1796809940;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l7K0Dg7TzfEcTjzdUVmtjTOqD3LSXMA3WLlrQDXwWVc=;
        b=aqNvSweWhrnBVVHOEJc9mgc+orz/PpzZPSuMWyfMuGLNzAsLnDk79Em1syxnQyqUGy
         Hgy9PhWjDJRhuoOzJPR5qf+qqhLdkRQel6e1xreMdc/flkt9zp4a+nISTH1B2DIgUdAG
         B6SPndW4c68VlPnylXyOIoYIaazisDNPB5wgR2dAMR0hQnnu0z4qJLVuBtEQhFV9aHmD
         r0YHVEarrop42kNc9ED9CRIiFiNb7PhEeG4gjL9BFAqXDKvzqn42dFrFg/S7Tp3SHIW8
         ZoXcSdeH/OppxBHd21nXflKRceZre8xX2pOFqi+bIm9dg8aPku0b+nYXUz3zADoxEDVJ
         wVpQ==
X-Gm-Message-State: APuU4Z+8gHyuIH8C2OLe3QXQcMhQ6CLlpxYN+0d3nhL4UOqayFZaZp76
	42ceYQkPUd9ffnP5mgsVCjivmCrGy7IKltNiLkVAi6RoEJzv4uRAYaNyRCYbNOdFFYE56NCCS/R
	lR2mTALo=
X-Gm-Gg: AZFdTZdXZ9C6rRUpbMsQcL+W8TPV17C4YLE5UUY8baB3DaVVyKIFaIpop0gda9RfOlX
	/358w/sdWBdUIOes4/Z3BL9ESNaYy8WGYnl6AHS3zJ8Ww1y3qddE5WNtZDrB/7KmHz2WDgVzLb+
	qWW2/fIACedv/qJ5Qjj2ES88rIA03ByH2JBD5XJZSrz9of9PmQsCqXNg/YsZT42RWPG/u3jMejX
	TvL4ZHo1Z0Dc1DeeYpNBECI/Zw+N4pTA8oDUkowZR/cbkLJenB+lUPYU4Cd4RD9ot9R6tIHfGXe
	/1hcUyggmS03GBgf2a6Cxk7w75En4k0u2c9MeGt81+a2fU3sOPgW1EY0sjjOuWtm5uEFQJnOcsL
	5GSJWq2XJ9cm0GmPdegCV3/GdCNgmNEMxuUtKOBjiirpAWfJqZSsTGAMJP5Zl28fguGxfUdajr5
	lX8BrdupEek6NZ0J3qYZm1dmNDwxfP1VnEQuIlsF+NIMVa10Z0nXp/B5zWQT20o0ZfTz86vZhaG
	z+WkTjrj9kSt58xr3cl0YMOo27att1r16ETE7cKx/vApV3glQoG3bT5wQ2sD4VMcCTR3fwuNnnJ
	cEINrZa9jsyqqqTJrHrG2rWfMYfCjqQhsnW47Gtve/DH6LOoB5PXJRmRRxuHDCbkV/zFpaA=
X-Received: by 2002:a05:600c:3508:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bb88826921mr804011375e9.5.1796205140254;
        Wed, 02 Dec 2026 01:52:20 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1201505885e9.3.2026.12.02.01.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:52:19 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 02 Dec 2026 10:52:15 +0100
Subject: [PATCH 1/2] media: iris: add firmware loading in EL2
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
Message-Id: <20261202-topic-sm8650-el2-iris-v1-1-18a504583922@linaro.org>
References: <20261202-topic-sm8650-el2-iris-v1-0-18a504583922@linaro.org>
In-Reply-To: <20261202-topic-sm8650-el2-iris-v1-0-18a504583922@linaro.org>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9950;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Tzu9kMMB8LFscig1xUpfA7W+cX5D//d0SgmuwmK9j9M=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrD+pRM16whERjvPsZtt/5bx3+xSUh/unNKQz/XnCw
 z7X7cYCJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw/qUQAKCRB33NvayMhJ0QAxEA
 CeXTm9zc4QvQ1o7iAJN9whJgeRo/XateetOMfS2niP+ukimedJSSamQErRCA8Bb/Q3pDpI4LUv2R82
 +08L2MyvPy5sZQnWAT72CCjq9T8EuqBQJLhln2acJSm2I34i5iocrglksL3ZECWpuOIz1oJCjvdy4P
 smu8TnQ9S6ybq8UqZpzbOA294Io2QIAoHrHK9zUUhATI6cixlwYqe5mODuPzr3Ht7MCvzEXJeT8hzu
 MbyUMXY0lUICONl2BAvDGuvtKD+yrI3zrs02S1ecFtk5pbmTH6C9Z/vYcRAuiUsA03bdoyGk0EU/pp
 7YO4FKUsBWSS9qTO8UIFzeRtrE6U4QOfFb665R/N6YOGcqGLqWw+YvV/nT34ImB8JgYTYQmXZGVa09
 +JY01Gs69/9msywllVU+LylSYy8QMNY15zktNjSvg0D+B3gc0gMcMgO441cpzn/okVcnWDW1U/jd06
 /ZCZKuM5X1H9Y9yMgC2nW+SbVfRBpVsVGdJYcrz3q+t5Z+H+nJLVGkOAIdut9bDsUiI9Gv1AoYhNsn
 /cH7h5PdFklRUluaLnGvuAJFGyWmVUfz4YvlvforXcBR1byjXcRGCO/lgwzOgFOVsIxqA5ZOUvaQpD
 hAvugMkZVusH2BOtKcsqzbfd78hgazNy9ypklFtjbjhYxRs6djJTJdCNy+eQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

From: Stephan Gerhold <stephan.gerhold@linaro.org>

Add support to load firmware on devices running in EL2 without support
for the firmware PAS service in the TZ or hypervisor firmware. The code is
largely copied as-is from venus/firmware.c, except with the old A9SS
sequence removed.

This implementation uses a fw_dev associated to a firmware context bank,
and stores the state in the driver data.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
[narmstrong: adapted to the context-bank handling]
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/media/platform/qcom/iris/iris_core.h     |   2 +
 drivers/media/platform/qcom/iris/iris_firmware.c | 126 ++++++++++++++++++++++-
 drivers/media/platform/qcom/iris/iris_firmware.h |   8 ++
 drivers/media/platform/qcom/iris/iris_probe.c    |  21 +++-
 4 files changed, 154 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 236824d06c3b..1c651b765b73 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -42,6 +42,7 @@ struct qcom_ubwc_cfg_data;
  * @dev: reference to device structure
  * @np_dev: reference to non-pixel device structure
  * @p_dev: reference to pixel device structure
+ * @fw_dev: reference to firmware device structure
  * @reg_base: IO memory base address
  * @irq: iris irq
  * @v4l2_dev: a holder for v4l2 device structure
@@ -92,6 +93,7 @@ struct iris_core {
 	struct device				*dev;
 	struct device				*np_dev;
 	struct device				*p_dev;
+	struct device				*fw_dev;
 	void __iomem				*reg_base;
 	int					irq;
 	struct v4l2_device			v4l2_dev;
diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/media/platform/qcom/iris/iris_firmware.c
index 21f57d37da18..7c6278b7a8b6 100644
--- a/drivers/media/platform/qcom/iris/iris_firmware.c
+++ b/drivers/media/platform/qcom/iris/iris_firmware.c
@@ -6,7 +6,9 @@
 #include <linux/firmware.h>
 #include <linux/firmware/qcom/qcom_pas.h>
 #include <linux/firmware/qcom/qcom_scm.h>
+#include <linux/iommu.h>
 #include <linux/of_address.h>
+#include <linux/of_device.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/soc/qcom/mdt_loader.h>
 
@@ -15,6 +17,20 @@
 
 #define IRIS_PAS_ID				9
 
+#define WRAPPER_TZ_BASE_OFFS		0x000C0000
+
+#define WRAPPER_TZ_XTSS_SW_RESET	(WRAPPER_TZ_BASE_OFFS + 0x1000)
+#define WRAPPER_XTSS_SW_RESET_BIT	BIT(0)
+
+#define WRAPPER_CPA_START_ADDR		(WRAPPER_TZ_BASE_OFFS + 0x1020)
+#define WRAPPER_CPA_END_ADDR		(WRAPPER_TZ_BASE_OFFS + 0x1024)
+#define WRAPPER_FW_START_ADDR		(WRAPPER_TZ_BASE_OFFS + 0x1028)
+#define WRAPPER_FW_END_ADDR		(WRAPPER_TZ_BASE_OFFS + 0x102C)
+#define WRAPPER_NONPIX_START_ADDR	(WRAPPER_TZ_BASE_OFFS + 0x1030)
+#define WRAPPER_NONPIX_END_ADDR		(WRAPPER_TZ_BASE_OFFS + 0x1034)
+
+#define IRIS_FW_START_ADDR		0x0
+
 /* Detect Gen2 firmware by scanning the blob for:
  *   QC_IMAGE_VERSION_STRING=<version>
  * and then checking:
@@ -171,6 +187,72 @@ static void iris_detect_firmware(struct iris_core *core, const char *fw_name,
 	core->iris_firmware_desc = desc;
 }
 
+static void iris_reset_cpu_no_tz(struct iris_core *core)
+{
+	struct iris_firmware_state *state = dev_get_drvdata(core->fw_dev);
+
+	writel(0, core->reg_base + WRAPPER_FW_START_ADDR);
+	writel(state->mem_size, core->reg_base + WRAPPER_FW_END_ADDR);
+	writel(0, core->reg_base + WRAPPER_CPA_START_ADDR);
+	writel(state->mem_size, core->reg_base + WRAPPER_CPA_END_ADDR);
+	writel(state->mem_size, core->reg_base + WRAPPER_NONPIX_START_ADDR);
+	writel(state->mem_size, core->reg_base + WRAPPER_NONPIX_END_ADDR);
+
+	/* Bring XTSS out of reset */
+	writel(0, core->reg_base + WRAPPER_TZ_XTSS_SW_RESET);
+}
+
+static int iris_set_hw_state_no_tz(struct iris_core *core, bool resume)
+{
+	if (resume)
+		iris_reset_cpu_no_tz(core);
+	else
+		writel(WRAPPER_XTSS_SW_RESET_BIT, core->reg_base + WRAPPER_TZ_XTSS_SW_RESET);
+
+	return 0;
+}
+
+static int iris_boot_no_tz(struct iris_core *core)
+{
+	struct iommu_domain *domain = iommu_get_domain_for_dev(core->fw_dev);
+	struct iris_firmware_state *state = dev_get_drvdata(core->fw_dev);
+	int ret;
+
+	ret = iommu_map(domain, IRIS_FW_START_ADDR,
+			state->mem_phys, state->mem_size,
+			IOMMU_READ | IOMMU_WRITE | IOMMU_PRIV, GFP_KERNEL);
+	if (ret) {
+		dev_err(core->fw_dev, "could not map video firmware region: %d\n", ret);
+		return ret;
+	}
+
+	state->mapped = true;
+
+	iris_reset_cpu_no_tz(core);
+
+	return 0;
+}
+
+static int iris_fw_unload_no_tz(struct iris_core *core)
+{
+	struct iommu_domain *domain = iommu_get_domain_for_dev(core->fw_dev);
+	struct iris_firmware_state *state = dev_get_drvdata(core->fw_dev);
+	size_t ret;
+
+	writel(WRAPPER_XTSS_SW_RESET_BIT, core->reg_base + WRAPPER_TZ_XTSS_SW_RESET);
+
+	if (state->mapped) {
+		ret = iommu_unmap(domain, IRIS_FW_START_ADDR, state->mem_size);
+
+		if (ret != state->mem_size)
+			dev_err(core->fw_dev, "failed to unmap firmware\n");
+		else
+			state->mapped = false;
+	}
+
+	return 0;
+}
+
 static int iris_load_fw_to_memory(struct iris_core *core)
 {
 	const struct iris_firmware_desc *desc = NULL;
@@ -209,8 +291,18 @@ static int iris_load_fw_to_memory(struct iris_core *core)
 
 	memset(mem_virt, 0, res_size);
 
-	ret = qcom_mdt_load(dev, firmware, fw_name,
-			    IRIS_PAS_ID, mem_virt, mem_phys, res_size, NULL);
+	if (!core->fw_dev)
+		ret = qcom_mdt_load(dev, firmware, fw_name,
+				    IRIS_PAS_ID, mem_virt, mem_phys, res_size, NULL);
+	else {
+		struct iris_firmware_state *state = dev_get_drvdata(core->fw_dev);
+
+		state->mem_phys = mem_phys;
+		state->mem_size = res_size;
+
+		ret = qcom_mdt_load_no_init(dev, firmware, fw_name,
+					    mem_virt, mem_phys, res_size, NULL);
+	}
 
 	if (!ret)
 		iris_detect_firmware(core, fw_name, mem_virt, res_size, desc);
@@ -233,6 +325,14 @@ int iris_fw_load(struct iris_core *core)
 		return ret;
 	}
 
+	if (core->fw_dev) {
+		ret = iris_boot_no_tz(core);
+		if (ret)
+			dev_err(core->dev, "boot failed: %d\n", ret);
+
+		return ret;
+	}
+
 	ret = qcom_pas_auth_and_reset(IRIS_PAS_ID);
 	if (ret)  {
 		dev_err(core->dev, "auth and reset failed: %d\n", ret);
@@ -257,10 +357,32 @@ int iris_fw_load(struct iris_core *core)
 
 int iris_fw_unload(struct iris_core *core)
 {
+	if (core->fw_dev)
+		return iris_fw_unload_no_tz(core);
+
 	return qcom_pas_shutdown(IRIS_PAS_ID);
 }
 
 int iris_set_hw_state(struct iris_core *core, bool resume)
 {
+	if (core->fw_dev)
+		return iris_set_hw_state_no_tz(core, resume);
+
 	return qcom_pas_set_remote_state(resume, 0);
 }
+
+int iris_fw_init(struct iris_core *core)
+{
+	struct iris_firmware_state *state;
+
+	if (!core->fw_dev)
+		return 0;
+
+	state = devm_kzalloc(core->fw_dev, sizeof(*state), GFP_KERNEL);
+	if (!state)
+		return -ENOMEM;
+
+	dev_set_drvdata(core->fw_dev, state);
+
+	return 0;
+}
diff --git a/drivers/media/platform/qcom/iris/iris_firmware.h b/drivers/media/platform/qcom/iris/iris_firmware.h
index e833ecd34887..b416ecb90d11 100644
--- a/drivers/media/platform/qcom/iris/iris_firmware.h
+++ b/drivers/media/platform/qcom/iris/iris_firmware.h
@@ -8,8 +8,16 @@
 
 struct iris_core;
 
+struct iris_firmware_state {
+	phys_addr_t mem_phys;
+	size_t mem_size;
+	bool mapped;
+};
+
+int iris_fw_init(struct iris_core *core);
 int iris_fw_load(struct iris_core *core);
 int iris_fw_unload(struct iris_core *core);
 int iris_set_hw_state(struct iris_core *core, bool resume);
 
+
 #endif
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 3c6c170a3d75..d03d19cb7edb 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -15,6 +15,7 @@
 #include "iris_buffer.h"
 #include "iris_core.h"
 #include "iris_ctrls.h"
+#include "iris_firmware.h"
 #include "iris_instance.h"
 #include "iris_vidc.h"
 
@@ -257,9 +258,17 @@ static int iris_init_cb_devs(struct iris_core *core)
 
 	core->p_dev = dev;
 
+	dev = iris_create_cb_dev(core, "video-firmware");
+	if (IS_ERR(dev))
+		goto unreg_np_dev;
+
+	core->fw_dev = dev;
+
 	return 0;
 
 unreg_np_dev:
+	if (core->fw_dev)
+		platform_device_unregister(to_platform_device(core->fw_dev));
 	if (core->np_dev)
 		platform_device_unregister(to_platform_device(core->np_dev));
 	core->np_dev = NULL;
@@ -273,6 +282,8 @@ static void iris_deinit_cb_devs(struct iris_core *core)
 		platform_device_unregister(to_platform_device(core->p_dev));
 	if (core->np_dev)
 		platform_device_unregister(to_platform_device(core->np_dev));
+	if (core->fw_dev)
+		platform_device_unregister(to_platform_device(core->fw_dev));
 }
 
 static int iris_register_video_device(struct iris_core *core, enum domain_type type)
@@ -376,6 +387,8 @@ static void iris_remove(struct platform_device *pdev)
 	v4l2_device_unregister(&core->v4l2_dev);
 
 	iris_unreserve_iova_region(core->dev, core->iova_state);
+
+	iris_deinit_cb_devs(core);
 }
 
 static void iris_sys_error_handler(struct work_struct *work)
@@ -454,9 +467,13 @@ static int iris_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_unresv_iova_region;
 
+	ret = iris_fw_init(core);
+	if (ret)
+		goto err_destroy_cb_devs;
+
 	ret = v4l2_device_register(dev, &core->v4l2_dev);
 	if (ret)
-		goto err_unresv_iova_region;
+		goto err_destroy_cb_devs;
 
 	ret = iris_register_video_device(core, DECODER);
 	if (ret)
@@ -491,6 +508,8 @@ static int iris_probe(struct platform_device *pdev)
 	video_unregister_device(core->vdev_dec);
 err_v4l2_unreg:
 	v4l2_device_unregister(&core->v4l2_dev);
+err_destroy_cb_devs:
+	iris_deinit_cb_devs(core);
 err_unresv_iova_region:
 	iris_unreserve_iova_region(dev, core->iova_state);
 

-- 
2.34.1

