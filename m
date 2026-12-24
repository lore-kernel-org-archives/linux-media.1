Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097791;
	b=xP7GY+9y2PxJxkw/2DDhxW3SSA4/XALQdK+H9xUhLBEyRrt3ed1b1WXtB4Ccm8QBA7pK
	 gwNlb2CJTE+CYmeakSFAv6Z9lgNq89Ub5knglqwmyUOoYLcQyj7FlBj/OUqCPRXD557X0
	 fZNjevNk7LTrRPhhOW43TQv8yirWrnS+qDNAae7dzZpWe0MWgMhn/4yQu6+IT/7mWXemW
	 puRZnIhhj54pf2ubr3Cu+XDXq8GNls/+xBdERQhgopss0crBbQpK/HF4aQabXUGvRTbT0
	 p2M4NudQ28gLLvq/8Jl+ORuWKf344yF409kLw7J5+6HgPEYA60SAyTZWpHj9y+kuAmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097791;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=TCzp3bblOri0UdoQ4dcwOAmxhyvIkCdcVdgvlFEyN7o=;
	b=tRUh9NWMCP6MvjCFSF65/lvggd2DevXyebsocXT+bBKphOwCYPhf/PcKj+pyWKqRCtzy
	 65rz5RqT6aEdP+nqzAwBegcGHaytLezF4qY7MwqB/9/D+oTxJufMzzPRKEWk7OSIXzoUu
	 wr2n2I2Dpw5zV5JyOAbuEUc2eouQWoHNKxHCOJjovid7zWgFKNcrgnLkBt4YYGZRhemHV
	 eYrkOab6Ts8CpvCuv8uXjLQ4E/vuJVW7J9E06JdMZ/K63ornfUqLKyDOYqLd7af98rEHd
	 KaGWxE5TMe4tV9PB26bUXrx5SzKcwWE2YInofxPx5c5tBQdmQMvZR1Ug4IYqyw/HydQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=auCS2bnO;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E65606A31A
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 07:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=auCS2bnO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=TC
	zp3bblOri0UdoQ4dcwOAmxhyvIkCdcVdgvlFEyN7o=; b=auCS2bnOOngj5cYAyP
	7mXL3u/kBW8Ex1Qgf5DzAhVmfRnJ8M465R3BhcVdOYKq3Xh91SSKLaJEuzniKYIJ
	0PoSL0fcvhz6W3xVaEdvYYDjY8QjeXm+pHXr8IwoHAV2eYJwWuH8BjmjfKgqry37
	coGnDNP/Pt/NwJj+uqIbjHEEU=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3T_5ayyxrkwdVSA--.35280S2;
	Thu, 24 Dec 2026 15:35:55 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH] media: verisilicon: validate AV1 input tile ranges
Date: Thu, 24 Dec 2026 07:35:54 +0000
Message-Id: <20261224073554.1581766-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3T_5ayyxrkwdVSA--.35280S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3CFW3Ar17KFW3tFWxCr4fAFb_yoWktFyDpF
	90vrW7Kr4aqrnrWF1xtr1rua9Ik397WFy5GrZrWw15Zry3tFn7WF1kXa4ayayDAr93ZFWY
	yF15Kw47Cw47Zr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j8cTQUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Rvu-Gssy1sUawAA3Q

The VPU981 AV1 decoder advances AV1_INPUT_STREAM to the 16-byte-aligned
first tile offset, but programs the stream and buffer lengths from the
unadjusted source plane. The tile offsets and sizes also reach hardware
without being checked against the payload.

Validate each tile range against the payload and derive both programmed
lengths from the adjusted input address. KUnit coverage checks a valid
aligned window and rejects invalid offsets, sizes, payload lengths, and
ordering.

Fixes: 727a400686a2 ("media: verisilicon: Add Rockchip AV1 decoder")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: Hantro AV1 input KUnit: 5/5 under QEMU; W=1 Verisilicon and
full x86_64 builds; checkpatch; git apply --check. No physical VPU981
hardware was available.
Verification summary: https://gist.github.com/shaos26/17a6aeaa7082eb8111f61285fbc7dff7

drivers/media/platform/verisilicon/Kconfig         |   11 ++
 drivers/media/platform/verisilicon/Makefile        |    2 
 drivers/media/platform/verisilicon/hantro_av1.c    |   31 ++++++
 drivers/media/platform/verisilicon/hantro_av1.h    |   10 ++
 .../media/platform/verisilicon/hantro_av1_test.c   |  104 ++++++++++++++++++++
 .../verisilicon/rockchip_vpu981_hw_av1_dec.c       |   37 ++++---
 6 files changed, 178 insertions(+), 17 deletions(-)

diff --git a/drivers/media/platform/verisilicon/Kconfig b/drivers/media/platform/verisilicon/Kconfig
index 3272a24db71d2..99c0062447181 100644
--- a/drivers/media/platform/verisilicon/Kconfig
+++ b/drivers/media/platform/verisilicon/Kconfig
@@ -68,3 +68,14 @@ config VIDEO_HANTRO_STM32MP25
 	default y
 	help
 	  Enable support for STM32MP25 SoCs.
+
+config VIDEO_HANTRO_AV1_KUNIT_TEST
+	bool "KUnit tests for Hantro AV1 input validation" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	depends on VIDEO_HANTRO=y
+	default KUNIT_ALL_TESTS
+	help
+	  Verify validation of userspace-provided AV1 tile offsets and sizes.
+	  Reject tile ranges that extend beyond the compressed input payload.
+	  Check the input DMA window derived from a valid tile group.
+	  These tests run without a Rockchip VPU.
diff --git a/drivers/media/platform/verisilicon/Makefile b/drivers/media/platform/verisilicon/Makefile
index a1dd6c2d29be3..682156bb3f430 100644
--- a/drivers/media/platform/verisilicon/Makefile
+++ b/drivers/media/platform/verisilicon/Makefile
@@ -43,3 +43,5 @@ hantro-vpu-$(CONFIG_VIDEO_HANTRO_SUNXI) += \
 
 hantro-vpu-$(CONFIG_VIDEO_HANTRO_STM32MP25) += \
 		stm32mp25_vpu_hw.o
+
+obj-$(CONFIG_VIDEO_HANTRO_AV1_KUNIT_TEST) += hantro_av1_test.o
diff --git a/drivers/media/platform/verisilicon/hantro_av1.c b/drivers/media/platform/verisilicon/hantro_av1.c
index 2e79de145f484..523027d7e2111 100644
--- a/drivers/media/platform/verisilicon/hantro_av1.c
+++ b/drivers/media/platform/verisilicon/hantro_av1.c
@@ -428,6 +428,37 @@ int hantro_av1_prepare_run(struct hantro_ctx *ctx)
 	return hantro_av1_tiles_reallocate(ctx);
 }
 
+int hantro_av1_input(const struct v4l2_ctrl_av1_tile_group_entry *entries,
+		     unsigned int num_tiles, u32 src_len, u32 src_buf_len,
+		     struct hantro_av1_input_buffer *params)
+{
+	u32 first_offset, offset;
+	unsigned int i;
+
+	if (!entries || !num_tiles || !params || src_len > src_buf_len)
+		return -EINVAL;
+
+	first_offset = entries[0].tile_offset;
+	if (first_offset >= src_len)
+		return -EINVAL;
+
+	for (i = 0; i < num_tiles; i++) {
+		u32 tile_offset = entries[i].tile_offset;
+
+		if (tile_offset < first_offset || tile_offset > src_len ||
+		    entries[i].tile_size > src_len - tile_offset)
+			return -EINVAL;
+	}
+
+	offset = first_offset & ~0xf;
+	params->offset = offset;
+	params->start_bit = (first_offset & 0xf) * 8;
+	params->stream_len = src_len - offset;
+	params->buffer_len = src_buf_len - offset;
+
+	return 0;
+}
+
 static int hantro_av1_get_msb(u32 n)
 {
 	if (n == 0)
diff --git a/drivers/media/platform/verisilicon/hantro_av1.h b/drivers/media/platform/verisilicon/hantro_av1.h
index d91c814eefcb6..7cf02a9540d13 100644
--- a/drivers/media/platform/verisilicon/hantro_av1.h
+++ b/drivers/media/platform/verisilicon/hantro_av1.h
@@ -8,6 +8,13 @@
 #define MAX_FRAME_DISTANCE	31
 #define AV1DEC_MAX_PIC_BUFFERS	24
 
+struct hantro_av1_input_buffer {
+	u32 offset;
+	u32 start_bit;
+	u32 stream_len;
+	u32 buffer_len;
+};
+
 #define SCALE_NUMERATOR 8
 #define SUPERRES_SCALE_DENOMINATOR_MIN (SCALE_NUMERATOR + 1)
 
@@ -47,6 +54,9 @@ size_t hantro_av1_chroma_size(struct hantro_ctx *ctx);
 void hantro_av1_exit(struct hantro_ctx *ctx);
 int hantro_av1_init(struct hantro_ctx *ctx);
 int hantro_av1_prepare_run(struct hantro_ctx *ctx);
+int hantro_av1_input(const struct v4l2_ctrl_av1_tile_group_entry *entries,
+		     unsigned int num_tiles, u32 src_len, u32 src_buf_len,
+		     struct hantro_av1_input_buffer *params);
 void hantro_av1_set_global_model(struct hantro_ctx *ctx);
 int hantro_av1_tile_log2(int target);
 int hantro_av1_get_dist(struct hantro_ctx *ctx, int a, int b);
diff --git a/drivers/media/platform/verisilicon/hantro_av1_test.c b/drivers/media/platform/verisilicon/hantro_av1_test.c
new file mode 100644
index 0000000000000..836c5aefde7a5
--- /dev/null
+++ b/drivers/media/platform/verisilicon/hantro_av1_test.c
@@ -0,0 +1,104 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/module.h>
+#include <kunit/test.h>
+
+#include "hantro.h"
+#include "hantro_av1.h"
+
+static void hantro_av1_input_buffer_params_test(struct kunit *test)
+{
+	struct v4l2_ctrl_av1_tile_group_entry entries[] = {
+		{ .tile_offset = 19, .tile_size = 20 },
+		{ .tile_offset = 64, .tile_size = 64 },
+	};
+	struct hantro_av1_input_buffer params;
+	int ret;
+
+	ret = hantro_av1_input(entries, ARRAY_SIZE(entries), 128, 256, &params);
+
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, params.offset, (u32)16);
+	KUNIT_EXPECT_EQ(test, params.start_bit, (u32)24);
+	KUNIT_EXPECT_EQ(test, params.stream_len, (u32)112);
+	KUNIT_EXPECT_EQ(test, params.buffer_len, (u32)240);
+}
+
+static void hantro_av1_input_buffer_offset_test(struct kunit *test)
+{
+	struct v4l2_ctrl_av1_tile_group_entry entry = {
+		.tile_offset = 129,
+		.tile_size = 1,
+	};
+	struct hantro_av1_input_buffer params;
+	int ret;
+
+	ret = hantro_av1_input(&entry, 1, 128, 256, &params);
+	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+
+	entry.tile_offset = 128;
+	entry.tile_size = 0;
+	ret = hantro_av1_input(&entry, 1, 128, 256, &params);
+	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+}
+
+static void hantro_av1_input_buffer_size_test(struct kunit *test)
+{
+	struct v4l2_ctrl_av1_tile_group_entry entry = {
+		.tile_offset = 96,
+		.tile_size = 33,
+	};
+	struct hantro_av1_input_buffer params;
+	int ret;
+
+	ret = hantro_av1_input(&entry, 1, 128, 256, &params);
+	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+}
+
+static void hantro_av1_input_buffer_group_test(struct kunit *test)
+{
+	struct v4l2_ctrl_av1_tile_group_entry entries[] = {
+		{ .tile_offset = 16, .tile_size = 32 },
+		{ .tile_offset = 120, .tile_size = 9 },
+	};
+	struct hantro_av1_input_buffer params;
+	int ret;
+
+	ret = hantro_av1_input(entries, ARRAY_SIZE(entries), 128, 256, &params);
+	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+
+	ret = hantro_av1_input(entries, ARRAY_SIZE(entries), 256, 128, &params);
+	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+}
+
+static void hantro_av1_input_buffer_order_test(struct kunit *test)
+{
+	struct v4l2_ctrl_av1_tile_group_entry entries[] = {
+		{ .tile_offset = 32, .tile_size = 8 },
+		{ .tile_offset = 31, .tile_size = 1 },
+	};
+	struct hantro_av1_input_buffer params;
+	int ret;
+
+	ret = hantro_av1_input(entries, ARRAY_SIZE(entries), 128, 256, &params);
+	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+}
+
+static struct kunit_case hantro_av1_test_cases[] = {
+	KUNIT_CASE(hantro_av1_input_buffer_params_test),
+	KUNIT_CASE(hantro_av1_input_buffer_offset_test),
+	KUNIT_CASE(hantro_av1_input_buffer_size_test),
+	KUNIT_CASE(hantro_av1_input_buffer_group_test),
+	KUNIT_CASE(hantro_av1_input_buffer_order_test),
+	{}
+};
+
+static struct kunit_suite hantro_av1_test_suite = {
+	.name = "hantro-av1-input",
+	.test_cases = hantro_av1_test_cases,
+};
+
+kunit_test_suite(hantro_av1_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for Hantro AV1 input validation");
+MODULE_LICENSE("GPL");
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
index f143df99cdb50..f3183e256793e 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
@@ -1323,29 +1323,19 @@ static void rockchip_vpu981_av1_dec_set_parameters(struct hantro_ctx *ctx)
 
 static void
 rockchip_vpu981_av1_dec_set_input_buffer(struct hantro_ctx *ctx,
-					 struct vb2_v4l2_buffer *vb2_src)
+						 struct vb2_v4l2_buffer *vb2_src,
+						 const struct hantro_av1_input_buffer *input)
 {
-	struct hantro_av1_dec_hw_ctx *av1_dec = &ctx->av1_dec;
-	struct hantro_av1_dec_ctrls *ctrls = &av1_dec->ctrls;
-	const struct v4l2_ctrl_av1_tile_group_entry *group_entry =
-	    ctrls->tile_group_entry;
 	struct hantro_dev *vpu = ctx->dev;
 	dma_addr_t src_dma;
-	u32 src_len, src_buf_len;
-	int start_bit, offset;
 
 	src_dma = vb2_dma_contig_plane_dma_addr(&vb2_src->vb2_buf, 0);
-	src_len = vb2_get_plane_payload(&vb2_src->vb2_buf, 0);
-	src_buf_len = vb2_plane_size(&vb2_src->vb2_buf, 0);
-
-	start_bit = (group_entry[0].tile_offset & 0xf) * 8;
-	offset = group_entry[0].tile_offset & ~0xf;
 
-	hantro_reg_write(vpu, &av1_strm_buffer_len, src_buf_len);
-	hantro_reg_write(vpu, &av1_strm_start_bit, start_bit);
-	hantro_reg_write(vpu, &av1_stream_len, src_len);
+	hantro_reg_write(vpu, &av1_strm_buffer_len, input->buffer_len);
+	hantro_reg_write(vpu, &av1_strm_start_bit, input->start_bit);
+	hantro_reg_write(vpu, &av1_stream_len, input->stream_len);
 	hantro_reg_write(vpu, &av1_strm_start_offset, 0);
-	hantro_write_addr(vpu, AV1_INPUT_STREAM, src_dma + offset);
+	hantro_write_addr(vpu, AV1_INPUT_STREAM, src_dma + input->offset);
 }
 
 static void
@@ -1377,6 +1367,10 @@ int rockchip_vpu981_av1_dec_run(struct hantro_ctx *ctx)
 {
 	struct hantro_dev *vpu = ctx->dev;
 	struct vb2_v4l2_buffer *vb2_src;
+	struct hantro_av1_dec_ctrls *ctrls = &ctx->av1_dec.ctrls;
+	struct hantro_av1_input_buffer input;
+	size_t src_len, src_buf_len;
+	u32 num_tiles;
 	int ret;
 
 	hantro_start_prepare_run(ctx);
@@ -1391,6 +1385,15 @@ int rockchip_vpu981_av1_dec_run(struct hantro_ctx *ctx)
 		goto prepare_error;
 	}
 
+	num_tiles = (u32)ctrls->frame->tile_info.tile_cols *
+		ctrls->frame->tile_info.tile_rows;
+	src_len = vb2_get_plane_payload(&vb2_src->vb2_buf, 0);
+	src_buf_len = vb2_plane_size(&vb2_src->vb2_buf, 0);
+	ret = hantro_av1_input(ctrls->tile_group_entry, num_tiles,
+			       src_len, src_buf_len, &input);
+	if (ret)
+		goto prepare_error;
+
 	hantro_av1_clean_refs(ctx);
 	hantro_av1_frame_ref(ctx, vb2_src->vb2_buf.timestamp);
 
@@ -1430,7 +1433,7 @@ int rockchip_vpu981_av1_dec_run(struct hantro_ctx *ctx)
 	hantro_reg_write(vpu, &av1_timeout_override_e, 1);
 
 	rockchip_vpu981_av1_dec_set_output_buffer(ctx);
-	rockchip_vpu981_av1_dec_set_input_buffer(ctx, vb2_src);
+	rockchip_vpu981_av1_dec_set_input_buffer(ctx, vb2_src, &input);
 
 	hantro_end_prepare_run(ctx);
 

