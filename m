Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341267;
	b=mnB46C7usqEs4wmRSFBdGPPSyOT6y7D4w/O4f9ZprQjTfMhgMnm9uAiPO+934+pPEW7u
	 i1/o4vNu0uGgWz0gC/QQoCczpA58HDt2KFfdpDqade/TI42YJpNCSRZ6hfq+ITtRrefuZ
	 ksrgGPuZHuXNMdr4Lg+mqF7HhBLm8b4S1x/DFqbCU86nCb/pLGHsEZsSAHxHiDC4Dfrzi
	 E28L1F197g6eNk1StMlktb92ewEFRtSIjVaaf5OMs9WVQ6AV4tMna320vLbx4R3bCkBxC
	 8Ylv8Ih32nd3340j/Yq2G7qLxDPz3vXT5Lx2qvfuQCkiQgHKRHKHNpmsXparuqW/cyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341267;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=F9PEm3E3dhfjQZ4FnxQMSFkLvBepq/7L9pJ8C30uiDA=;
	b=MEkXXt1mO3NDIE6IZJxhB6FCLcWOGU9d5zkNiqzS7kxti4yAJEpqMq0MLuEanq4q8QvG
	 MGGhPlDaX+ygGqtsNnRVMgjnXjhCraPSk7rbRPcaFI20QO1uGa9FzboyErm3zC3TGvA4p
	 0BKGiLTxvJUScUyqGisHQq4QS1yfglxkdiy9ovdEG6wxcvQSlTAYpyvI4xrYxT5jLP1fc
	 TKoAAbRdZbaE6aQ6BKrK1Au0l5q7y8V3gNrg5880yqMHUZFP+w+2wNHlOEPL1ZZIz7qS1
	 kOtfzaX+gBsJS+TulLa9CAUSzjQFJuD1KPX/T/JODIUjrQa5Bzt3Y094wh9kzuf6DUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=llfMQwYX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BFA2606A69B;
	Tue, 15 Dec 2026 13:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BFA2606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=llfMQwYX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 395F8143D;
	Tue, 15 Dec 2026 05:27:43 -0800 (PST)
Received: from e126453.arm.com (e126453.arm.com [10.33.8.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 790383F632;
	Tue, 15 Dec 2026 05:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797341265; bh=HUPy0c7hnVrU+qgLf2/taQXs9ERsoi8bd5b8Iydh0/A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=llfMQwYX8plhwLCf0dGcAsxDcTGspOZajuKDgr8aqdzeuShgdRpNdO6RN+YDYGv2P
	 4L1hab0EkP6kxqh/bwohtFxUMpgDG3Pmlk2mfNpQlmgUjc++Ymy0/ju9K0Q8BDQUcw
	 nIfOsIk7CZu6mkyORkgZMJ4yftGMOU8XDpidLVdo=
From: Anthony McGivern <anthony.mcgivern@arm.com>
Date: Tue, 15 Dec 2026 13:26:11 +0000
Subject: [PATCH v2 03/23] media: uapi: Add a control ID base for Mali-C720
 ISP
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
Message-Id: <20261215-b4-initial-upstream-candidate-v2-3-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
To: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Cc: Anthony McGivern <anthony.mcgivern@arm.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Nayden Kanchev <nayden.kanchev@arm.com>, 
 Konstantin Babin <konstantin.babin@arm.com>, 
 Linus Walleij <linusw@kernel.org>, jacopo.mondi@ideasonboard.com, 
 kieran.bingham@ideasonboard.com, laurent.pinchart@ideasonboard.com, 
 dan.scally@ideasonboard.com, Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Rob Herring <robh@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Anthony McGivern <Anthony.McGivern@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341254; l=967;
 i=Anthony.McGivern@arm.com; s=20261124; h=from:subject:message-id;
 bh=NElWMMW6II80wAFXo1MelDSNnk+Ga3q5z1hRRwz4j4A=;
 b=YRWA+2+K0gu2Fqgwq2xAvPNQp0nXMZ8aOLdlGJqOeG0mbBIrFsy4AfBMRhLom2lUWVX9JvGqg
 STm2Zwxz8XBA5YZGjPAOhfoKyfyflZJX+eMJTJIvbtc/dM406XN7C8T
X-Developer-Key: i=Anthony.McGivern@arm.com; a=ed25519;
 pk=cvw1HHVRuWpdkn55JpnRyCO2oGBkBWaBXcc2S3CmHTU=

From: Anthony McGivern <Anthony.McGivern@arm.com>

Add the base definition for custom controls exposed by
the Mali-C720 ISP driver.

Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
---
 include/uapi/linux/v4l2-controls.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/uapi/linux/v4l2-controls.h b/include/uapi/linux/v4l2-controls.h
index d17e41d51d2ec1ccb9e8ceb3ccc89ebc4381a4cd..3fdc01200c8c3a41644e32ac12bfeddf330afe1a 100644
--- a/include/uapi/linux/v4l2-controls.h
+++ b/include/uapi/linux/v4l2-controls.h
@@ -255,6 +255,12 @@ enum v4l2_colorfx {
  */
 #define V4L2_CID_USER_IT6625_BASE		(V4L2_CID_USER_BASE + 0x1250)
 
+/*
+ * The base for the Arm Mali-C720 ISP driver controls.
+ * We reserve 16 controls for this driver.
+ */
+#define V4L2_CID_USER_MALI_C720_BASE		(V4L2_CID_USER_BASE + 0x1260)
+
 /* MPEG-class control IDs */
 /* The MPEG controls are applicable to all codec controls
  * and the 'MPEG' part of the define is historical */

-- 
2.55.0

