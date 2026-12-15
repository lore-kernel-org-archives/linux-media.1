Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341311;
	b=4JIJ4/gRfISC2prM8dxamz8rY2hczMCw52StrvqITVOz5u0+vaCIwKia0rkbNP5h9HSm
	 QINx9Bn5juD6DgqEFqwBaHeGSeMp2Y+OKZ4/Zg0LlKeKLbGKp5xd+2hf8gQZOB2L5zrP4
	 nR2YpH/3ROHtE9vMc1Ui02KYPYcXDSjLJSBZT7Ycxh97G/Jv4IoFLcl41nDvhc6FeUHl1
	 /LLKuePTqnwxXH+vP1Zk4hi9AuWnD8LkU58UZ2/bGTHj26nc3QZxyDrOVKM3/cER+wKOk
	 SzRotGw785AgGqwaNHR+J+oHwF0XUFs0RN8Bh1cQqvTeYhWbLlXpcYAiVTCjvqPKQNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341311;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=mE17vVmVQNaiRNnZ3sKJgOG4MUZ2qjN2wuquPCU/b58=;
	b=qW3PjOVlFKeB6ilpVhJzdCBXk1U7B/fIeHTRsD1HOHP3XZ7Zcn7jaDA/NraFid3I4AdQ
	 LS14gpsPmBOwxobNcTwtBbgnMmHulHLfl1+X9eJnGeFtt8i6FpZxDsnirsG/Dyr0T8f+Z
	 cMTDvf5Z8nPZdMsa6aNJZr0cPY0LhxmKiVMHTKGQ2rSYZ7qQTrOD++uCgk0JEspiJtpUn
	 ybwdwFyM3a9p3mDdE+EcsiVrxRJ1g5XpIhHxXnv3VogpXCxEeZc/O7rPcDAlzBNxo3rMn
	 3r8cotoQg/dBOabRNIZNH73j9Q/73emzQPbOW2XyQTIAzUWJNv4E7Xa2T+RR8Uz1UMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CmE12ahT;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2565F606A33C;
	Tue, 15 Dec 2026 13:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2565F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CmE12ahT
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EEDA91477;
	Tue, 15 Dec 2026 05:28:26 -0800 (PST)
Received: from e126453.arm.com (e126453.arm.com [10.33.8.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4704B3F8C6;
	Tue, 15 Dec 2026 05:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797341309; bh=Ce+85ggRAd1UhJ8zTp85aEB+VF2sCwEd4DzNDrgIvi0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=CmE12ahTSfhudXPGhfmKTU8ugvQfwWkqrig447fL/OCITchccknw5YbwhC2Nyc/Na
	 mx/krNLDg1QcFi1bX5a1neq4YbxHuhuxEOd7O2+x+bcjpyG8AOSuJwjRo97/BBelV5
	 /FReOXEkQzOSYxE/+zSTk2G87V783Yh5FJJHnhrE=
From: Anthony McGivern <anthony.mcgivern@arm.com>
Date: Tue, 15 Dec 2026 13:26:27 +0000
Subject: [PATCH v2 19/23] media: uapi: Add Mali-C720 parameters meta format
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
Message-Id: <20261215-b4-initial-upstream-candidate-v2-19-b8bde344bd84@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341254; l=1950;
 i=Anthony.McGivern@arm.com; s=20261124; h=from:subject:message-id;
 bh=rql1C8/eZd0TrUw8XoHMFAMSAaQz8Qm4oVzl0nn4Ke0=;
 b=BArx4oZ04TYw8hF2ldbxtpH6lLU6BVjh879MUavqVlDBdz3El5r3QvqDi205nhXRmqFyWkvq8
 +++CQ0t8q6DCkkGZ5K1ypsGneyxUdPb4XUPjoJdRcFp/VQetMV/Zw42
X-Developer-Key: i=Anthony.McGivern@arm.com; a=ed25519;
 pk=cvw1HHVRuWpdkn55JpnRyCO2oGBkBWaBXcc2S3CmHTU=

From: Anthony McGivern <Anthony.McGivern@arm.com>

Add a new V4L2 meta format code for Mali-C720 ISP parameters.

Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
---
 drivers/media/v4l2-core/v4l2-ioctl.c | 1 +
 include/uapi/linux/videodev2.h       | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-core/v4l2-ioctl.c
index 657adc0f4550e50aafc8855de524eb2e7c6297cb..60b77b18dcc402dd6f0efae8b216bf8fa8b8e6c9 100644
--- a/drivers/media/v4l2-core/v4l2-ioctl.c
+++ b/drivers/media/v4l2-core/v4l2-ioctl.c
@@ -1471,6 +1471,7 @@ static void v4l_fill_fmtdesc(struct v4l2_fmtdesc *fmt)
 	case V4L2_META_FMT_C3ISP_STATS:		descr = "Amlogic C3 ISP Statistics"; break;
 	case V4L2_META_FMT_MALI_C55_PARAMS:	descr = "ARM Mali-C55 ISP Parameters"; break;
 	case V4L2_META_FMT_MALI_C55_STATS:	descr = "ARM Mali-C55 ISP 3A Statistics"; break;
+	case V4L2_META_FMT_MALI_C720_PARAMS:	descr = "ARM Mali-C720 ISP Parameters"; break;
 	case V4L2_META_FMT_MALI_C720_STATS:	descr = "ARM Mali-C720 ISP 3A Statistics"; break;
 	case V4L2_META_FMT_RPPX1_PARAMS:	descr = "Dreamchip RPP-X1 ISP Parameters"; break;
 	case V4L2_META_FMT_RPPX1_STATS:	descr = "Dreamchip RPP-X1 ISP Statistics"; break;
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index a59f6642ce3d120c28f395f72653137831ef09b6..b8d06bac29e4bd550b332d57448cce86540e0f87 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -890,6 +890,7 @@ struct v4l2_pix_format {
 #define V4L2_META_FMT_MALI_C55_STATS	v4l2_fourcc('C', '5', '5', 'S') /* ARM Mali-C55 3A Statistics */
 
 /* Vendor specific - used for Arm Mali-C720 ISP */
+#define V4L2_META_FMT_MALI_C720_PARAMS	v4l2_fourcc('C', '7', '2', 'P') /* ARM Mali-C720 Parameters */
 #define V4L2_META_FMT_MALI_C720_STATS	v4l2_fourcc('C', '7', '2', 'S') /* ARM Mali-C720 3A Statistics */
 
 /* Vendor specific - used for Dreamchip RPP-X1 ISP */

-- 
2.55.0

