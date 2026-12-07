Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603342;
	b=xTqNmkaflblvJmSYNrk80EO6PDDnqhWWMVfkgs5mfp+A3Oi8nD8I7eZGGGBp7TOyKMGU
	 /wqik009bQyZTULHt6Sps7AWjQOu9S1AQ4vUqLHNIxXKcZHxtH5+3FnyVUkIDQCKGxCU+
	 2pgDRzPq+KrvG3T58GNAdtJa/FpfPBSs+As4Hafjq/f8Jc9yjhHr7R8LxT3yjie6dbMq0
	 BaTdVARHQwq3FVLQyIuJNDdlsapiu4j+25/UPdRJ6cn3XgDzwhArKrthQT6tdniHKSFhm
	 VlL8aJs07QZ2oQ/OohILOo/DOM2ne1l3XvfqBYd2nuGWa3tXpE0aQE10KP2pnxjFZXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603342;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lj133QQ5Qqo9r3U8FukGEow4QO9uct+6hIGquPMVBEQ=;
	b=uL1kHq6XWYzAjL8MpE5lPVAAHqdGN20cFc4coww5gxscSIwvcHVt4tHCewqiy/ZukEfd
	 qeucivgayX5a78/2KnCB7WiHYcjHCYbIOU4lKClrh6VEetUIUS3Cw9ixIJ6qcb0l3zSBW
	 YD7NZJtqu55Wh7Px1Qx+JmhoB6NR4K97cQXdupmXdfX0fDdzI9HFaQxbi6QOQhFdJ1WFG
	 0ciHx96wZ+Ozk8W9COtLuPJ5gwlT6QHNC9ehObZUBhF8JLIfnKAZjy9EZwp2/02h2I4YQ
	 /DpS+PlYkCjolu0YgfbZEE2K79ZplGdn0hPv+XVqAGZ22qzE7DaU1zs2ESSa9nI51+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejecfKSk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7590606A31F;
	Mon,  7 Dec 2026 00:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejecfKSk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 868C81F00936;
	Mon,  7 Dec 2026 00:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796603342;
	bh=lj133QQ5Qqo9r3U8FukGEow4QO9uct+6hIGquPMVBEQ=;
	h=From:To:Cc:Subject:Date;
	b=ejecfKSkAsHc8dVU4ShbcXZocVU8/CPh3TMinQN4m0pUMoD/5UC1cxZe4u0srYK9N
	 Wpaqm3zU+ydaVQn3vYNE5kcSTG/bCdq7KTTd6ewsbFrHPzdTwI9xePg4zC0L2DS4sV
	 lsU49V5dcqxl8f+ehYspNH7snqdXdLZBQGbBQAm5KOZE7Z2y8K0Gswg3wycCC+Lzgf
	 +rt9G+RZsKcErjN8oIYQAsP1N8vTRcy4m7GkDP+FOfLIGY8X6RpGh3/XIwBvWetwQL
	 Rdah8sSx0/kSyd7zsX+ZfMC+0iU5q3K+NsjF/2AT/c/LYBsRtajGIfPufxQODhIyHt
	 xHDSwumpSrXsw==
From: Sasha Levin <sashal@kernel.org>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: qcom: camss: depend on COMMON_CLK
Date: Sun,  6 Dec 2026 19:29:00 -0500
Message-ID: <20261207002900.2387449-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Commit b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the
highest rate") made the VFE code call clk_set_rate_range() and
clk_drop_range(). Only the common clock framework implements
clk_set_rate_range(), but with COMPILE_TEST the driver can also be
enabled on platforms that have their own clk implementation, such as sh,
m68k ColdFire and MIPS BCM63xx. There <linux/clk.h> declares the
function and nothing defines it, so the kernel fails to link:

  ld.lld: error: undefined symbol: clk_set_rate_range

Depend on COMMON_CLK, as commit 8771b7f31b7f ("media: bcm2835-unicam:
Depend on COMMON_CLK") did for clk_set_min_rate(). ARCH_QCOM always has
COMMON_CLK, so this only limits compile testing.

Fixes: b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the highest rate")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261129024745.kWnbfDxS-lkp@intel.com/
Closes: https://lore.kernel.org/r/20261204094159.dLbRDDa4-lkp@intel.com/
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Reproduced with clang on MIPS bcm63xx_defconfig plus COMPILE_TEST and
VIDEO_QCOM_CAMSS=y. With the patch the option is no longer offered
there; arm64 defconfig and x86_64 allmodconfig still enable the driver.

 drivers/media/platform/qcom/camss/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/platform/qcom/camss/Kconfig
index 0ba39ec7fac76..c79a08f5db1c7 100644
--- a/drivers/media/platform/qcom/camss/Kconfig
+++ b/drivers/media/platform/qcom/camss/Kconfig
@@ -3,6 +3,7 @@ config VIDEO_QCOM_CAMSS
 	depends on V4L_PLATFORM_DRIVERS
 	depends on VIDEO_DEV
 	depends on (ARCH_QCOM && IOMMU_DMA) || COMPILE_TEST
+	depends on COMMON_CLK
 	select MEDIA_CONTROLLER
 	select VIDEO_V4L2_SUBDEV_API
 	select VIDEOBUF2_DMA_CONTIG

base-commit: c0aa6ecff92a8ec912bcc57c13982f8339def315
-- 
2.53.0

