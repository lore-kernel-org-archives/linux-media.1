Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091273;
	b=UeSctD6ow/a4ORUg2GFyF7nFM3PR52jzcDqBZWrsWlqbfa7FcSghbKo0OGYvJ/nZ6FHz
	 OMAFlBK0S5kttKMrGnvPmx6PohrJP6UfaV00IKutx744eA9JhqLrUFHJx3uiogKpx3If7
	 1dsQ/Gvb3pPOfsAy9HbT3+E1NtNBRNkvu4IZh2QFbaR5iX5DmTl34a6xXuh37D3t69lCf
	 Z4+YXFeaYM+MeRtk3j+oMaEGUObw4sn3DKHitSye1J/IV2uIUbtJ6z+1LVVCFMkjZgNcQ
	 Lk/J5DKzYW3BAMfo/MD3myDZ0u+7mX3prv8FteGElzwfKdGiq48pV5bsxFkw9lnwUVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091273;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wGBE1Tr8fniAsG7ni2kyW0aKf0GO6OzMO0WAJ4wOWVw=;
	b=wJDSSloTwzTfAwph4UpDRvkONO75u83xwedz2XmRJuqbuwM/Vj32993U3CTPW7Z/58Wa
	 YvLE4eIG0iGyTE5gpypr0862Y4XBjZq3E6POzC4v96NtoX66xRX7VmdEH3yLlBEO/W7kP
	 bBMG0Iwh7W4Wwwq9OLADgCt7iSjG6QkKmAC06Gvqi2k+nsut+zLPmPrThLlZpYvKT9BGG
	 mXUJGXDvLjZT7FkVAhZX9tUoC07ezvuILjF4WfVoaMvuS2KRJXz6DGzYJg+rU54bzthOd
	 osQdRtelHlOPOvFrF+rL9+3/gI1Siw8O3bmzmUinObvlisThrMrKX4bcX4Dbet2JA3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F266606A325;
	Sat, 12 Dec 2026 16:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F266606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNw1-000000005M2-2Z3f;
	Sat, 12 Dec 2026 16:01:05 +0000
Date: Sat, 12 Dec 2026 16:01:03 +0000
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
Subject: [PATCH v2 5/6] media: rockchip: rkcif: raise the MIPI DMA write
 priority
Message-ID: <eead2542dafa4aae8fcf7c03d11b8dcb75674346.1797085955.git.daniel@makrotopia.org>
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

The MIPI control register holds the DDR urgency controls of the write
FIFO: a pressure level and a hurry level, each with its enable, and the
FIFO water line above which they apply. The driver sets only the water
line enable bit.

Program the values the vendor driver uses, pressure and hurry at level
three from a quarter-full FIFO, so that the capture raises its priority
on the memory bus as the FIFO fills. The bit layout is the same on the
RK3568, RV1126 and RK3588; the RK3576 keeps the value it has now.
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2:
- rebased onto the RK3576 support; the control value moved into the
  match data, and the RK3576 keeps writing bit 0 alone
- v1: https://lore.kernel.org/linux-media/38f62ccfaf96bca1c79755cf393f89c6177fdd15.1793702189.git.daniel@makrotopia.org/

 .../rockchip/rkcif/rkcif-capture-mipi.c       | 23 +++++++++++++------
 .../platform/rockchip/rkcif/rkcif-common.h    |  1 +
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 5fc2708cecb51..a689a45252eba 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -45,7 +45,18 @@
 #define RK3588_MIPI_CTRL0_CROP_EN     BIT(4)
 #define RK3588_MIPI_CTRL0_PARSE(type) ((type) << 1)
 
-#define RK3588_MIPI_CTRL_CAP_EN       BIT(0)
+#define RKCIF_MIPI_CTRL_PRESS_VALUE(x) ((x) << 13)
+#define RKCIF_MIPI_CTRL_PRESS_ENABLE BIT(12)
+#define RKCIF_MIPI_CTRL_HURRY_VALUE(x) ((x) << 5)
+#define RKCIF_MIPI_CTRL_HURRY_ENABLE BIT(4)
+#define RKCIF_MIPI_CTRL_WATER_LINE_25 (0x2 << 1)
+#define RKCIF_MIPI_CTRL_WATER_LINE_ENABLE BIT(0)
+#define RKCIF_MIPI_CTRL_DMA_PRIORITY                                     \
+	(RKCIF_MIPI_CTRL_PRESS_VALUE(3) | RKCIF_MIPI_CTRL_PRESS_ENABLE | \
+	 RKCIF_MIPI_CTRL_HURRY_VALUE(3) | RKCIF_MIPI_CTRL_HURRY_ENABLE | \
+	 RKCIF_MIPI_CTRL_WATER_LINE_25 | RKCIF_MIPI_CTRL_WATER_LINE_ENABLE)
+
+#define RK3576_MIPI_CTRL_CAP_EN BIT(0)
 
 #define RKCIF_MIPI_CTRL0_DT_ID(id)    ((id) << 10)
 #define RKCIF_MIPI_CTRL0_VC_ID(id)    ((id) << 8)
@@ -493,6 +504,7 @@ const struct rkcif_mipi_match_data rkcif_rk3568_vicap_mipi_match_data = {
 	.mipi_ctrl0 = rkcif_rk3568_mipi_ctrl0,
 	.errors = rk3568_mipi_errors,
 	.errors_num = ARRAY_SIZE(rk3568_mipi_errors),
+	.ctrl = RKCIF_MIPI_CTRL_DMA_PRIORITY,
 	.regs = {
 		[RKCIF_MIPI_CTRL] = 0x20,
 		[RKCIF_MIPI_INTEN] = 0xa4,
@@ -615,6 +627,7 @@ const struct rkcif_mipi_match_data rkcif_rk3576_vicap_mipi_match_data = {
 	.mipi_num = 5,
 	.mipi_ctrl0 = rkcif_rk3576_mipi_ctrl0,
 	.mipi_ctrl1 = rkcif_rk3576_mipi_ctrl1,
+	.ctrl = RK3576_MIPI_CTRL_CAP_EN,
 	.regs = {
 		[RKCIF_MIPI_CTRL] = 0x20,
 		[RKCIF_MIPI_INTEN] = 0x74,
@@ -746,6 +759,7 @@ const struct rkcif_mipi_match_data rkcif_rk3588_vicap_mipi_match_data = {
 	.mipi_ctrl0 = rkcif_rk3588_mipi_ctrl0,
 	.errors = rk3588_mipi_errors,
 	.errors_num = ARRAY_SIZE(rk3588_mipi_errors),
+	.ctrl = RKCIF_MIPI_CTRL_DMA_PRIORITY,
 	.regs = {
 		[RKCIF_MIPI_CTRL] = 0x20,
 		[RKCIF_MIPI_INTEN] = 0x74,
@@ -1068,12 +1082,7 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL1, ctrl1);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL0, ctrl0);
 
-	/*
-	 * TODO: This bit has a different meaning on the RK3568, but it is
-	 * set there by default anyway. While correct, this is not exactly
-	 * nice and shall be reworked during the next refactoring.
-	 */
-	rkcif_mipi_write(interface, RKCIF_MIPI_CTRL, RK3588_MIPI_CTRL_CAP_EN);
+	rkcif_mipi_write(interface, RKCIF_MIPI_CTRL, match_data->ctrl);
 
 	return 0;
 }
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
index d9f1cf044be5e..be66c6b768039 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
@@ -232,6 +232,7 @@ struct rkcif_mipi_match_data {
 			  const struct rkcif_output_fmt *active_out_fmt);
 	const struct rkcif_mipi_error *errors;
 	unsigned int errors_num;
+	u32 ctrl;
 	struct {
 		unsigned int offset;
 	} blocks[RKCIF_MIPI_MAX - RKCIF_MIPI_BASE];
-- 
2.56.1
