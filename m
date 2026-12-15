Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338038;
	b=tvQ1nGqtiOuAJEkhmxF2EditifAU6axcSGH1oeYb27MbHzaBBdyco1RgPIV2+RhO6A0r
	 FiiiBmYNjrdmjKvFg486rRt83fY49EG2qBfYhyEwvjEi6cstUbzPdwZDxKV6DKl7+LH0R
	 baEGWlUIADAArbI8AtF+O/vWowm60AXD+ivJJVEGf3oFnMQIF4JQuo6xCvm+Twp99ZTTD
	 XAA6MQemjGHm2MLLHws+WhwlKtlS2qvOp3gfUzlAUUZBd+3ExfwY8J+2s7yK0pB/gzt3s
	 XncHskR/9Wzp/ZBIoQ9/gW8SpKSMuxNMgJXhEBak8MSm4paM9mom3QLMqvOTgKtNIEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338038;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=8ok9eG1aJMgadjwEYZiJMgQ+534+7ipoEqErElGuyOI=;
	b=dvpc9NMPcj2ksLhmWDRfLDIE1dpaD+HeroJtZUNXcGRnIug6U7ON4uJ/6YiaBFKhkte4
	 REKfqr+/D6e4GzYuycjNARtyIvLM+PmPg354ohOm2Iv2Pg6pzAQ+H+HYxuTaC+Jf+eHE0
	 tPhP29xe61jb64HYbRiZNI4mfSsEaAq7wQ688cxjhsm85ajMXNftLdPv4I9w2MqrqHr8G
	 xR89+7OF8UeD76FPD5uv9PmVy7t+pcmQYmiYDumCYhzHfHVLu2HyKteE/OXmMI/ldzqI6
	 EnNJaoywMqKsE5lQd5tPrQ4LUyU5hC2VxnXYrlDZHYj2/mYCEN8YAdoy8dFntgAozYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ucLKixDs;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7859606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 12:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7859606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ucLKixDs
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3FD74143D;
	Tue, 15 Dec 2026 04:33:54 -0800 (PST)
Received: from e126453.arm.com (e126453.arm.com [10.33.8.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2E7C53F86F;
	Tue, 15 Dec 2026 04:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797338036; bh=3ooVGq5fb4ZEL7oS+3Ou1DBSRZLnAzBD2XWHzbAuho4=;
	h=From:Date:Subject:To:Cc:From;
	b=ucLKixDsS76VoywZ0cmIjLjGVYWGs25//vJdf707OilBYxbVxxUFGqNUDhw+yUD87
	 KYH2FY6HzEcqVf/eHmOfqCgEcJszvPGoO5WwJJW6nf5ePdl9A+mYMI+EkCS0fqy/SO
	 jO86DzdZrYvnlLL0o1UJpXAo0VOYD7y8pLGeeyAc=
From: Anthony McGivern <anthony.mcgivern@arm.com>
Date: Tue, 15 Dec 2026 12:33:40 +0000
Subject: [PATCH v2] media: mc: Reject disconnected pads on an active
 pipeline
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
Message-Id: <20261215-mali-c720-media-controller-fix-v2-1-6df14e2f91e2@arm.com>
X-B4-Tracking: v=1; b=H4sIAKMzIWsC/42OQQqDMBBFryJZd1oTJWJXvUdxEZOxDpikTERax
 Ls35gTdDLzhz/uzi4RMmMS92gXjRoliyKAulbCzCS8EcpmFqpWWUrXgzUJgO1WDR0cGbAwrx2V
 Bhok+0OA06tb11mknsuTNmNel4DlkHk1CGNkEO5/a4riVeaZnSmvkb/lmk+fN38WbBAm9lg77p
 tayqx+G/dVGL4bjOH6aTcFe6AAAAA==
X-Change-ID: 20261124-mali-c720-media-controller-fix-3efb64d9cd6d
To: linux-media@vger.kernel.org
Cc: Anthony McGivern <anthony.mcgivern@arm.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Nayden Kanchev <nayden.kanchev@arm.com>, 
 Konstantin Babin <konstantin.babin@arm.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, laurent.pinchart@ideasonboard.com, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Anthony McGivern <Anthony.McGivern@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797338034; l=2357;
 i=Anthony.McGivern@arm.com; s=20261124; h=from:subject:message-id;
 bh=7ZoWjvuYuSriMhc3lfOZ6SY6VzIkSiIimXScTNzSMTo=;
 b=/2YQ9vK5FcnrSOHVR3H7IjsAOtkXXvIiMijSiaQA3kuT68lX6lcyBdk+VtUXBHrvEdX6AsQ4b
 yYFimX+8aihD2vM8gnCNiowdy+yIKl69JExHQFAEPNBAY9EAXQUQqW6
X-Developer-Key: i=Anthony.McGivern@arm.com; a=ed25519;
 pk=cvw1HHVRuWpdkn55JpnRyCO2oGBkBWaBXcc2S3CmHTU=

From: Anthony McGivern <Anthony.McGivern@arm.com>

When a pipeline is already active, __media_pipeline_start() skips
graph validation and increments the start count. It assumes that the
initial graph walk included the origin pad of every subsequent start.

For example, rkisp1 shares a pipeline between its mainpath and selfpath
capture nodes. If the link from the ISP to the selfpath resizer is
disabled when mainpath starts, the graph walk skips selfpath. Starting
selfpath then succeeds and rkisp1 can program the capture hardware
without validating the formats on either side of the resizer.

The selfpath capture pad still has no pipeline assigned to it. Stopping
selfpath therefore triggers WARN_ON(!pipe) in __media_pipeline_stop()
and leaves the start count elevated, preventing the last stop from
releasing the pipeline.

Return -ENOLINK for a disconnected origin pad before incrementing the
start count.

Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
---
Changes in v2:
- Return -ENOLINK instead of -EINVAL when starting an active pipeline from a
  disconnected pad.
- Expand the commit description with an rkisp1 example and explain the
  resulting WARN_ON in __media_pipeline_stop().
- Link to v1: https://lore.kernel.org/r/20261124-mali-c720-media-controller-fix-v1-1-961de9306170@arm.com
---
 drivers/media/mc/mc-entity.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/media/mc/mc-entity.c b/drivers/media/mc/mc-entity.c
index 7938f785e2e3c76372a585426faa0482d78083ef..4f1fac83af40771bc5e3ece90d7463e9c5cb4021 100644
--- a/drivers/media/mc/mc-entity.c
+++ b/drivers/media/mc/mc-entity.c
@@ -791,10 +791,13 @@ __must_check int __media_pipeline_start(struct media_pad *origin,
 		return -EINVAL;
 
 	/*
-	 * If the pipeline has already been started, it is guaranteed to be
-	 * valid, so just increase the start count.
+	 * If the pipeline has already been started, ensure the pad is a part of the pipeline.
+	 * If so, it is guaranteed to be valid, so just increase the start count.
 	 */
 	if (pipe->start_count) {
+		if (!origin->pipe)
+			return -ENOLINK;
+
 		pipe->start_count++;
 		return 0;
 	}

---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261124-mali-c720-media-controller-fix-3efb64d9cd6d

Best regards,
-- 
Anthony McGivern <Anthony.McGivern@arm.com>

