Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543705;
	b=wA2ksJxy9xeyvi4tiQ5LksdlSxnzpTzXAFh4R37CV+/Gik2LqA/r1veudCQqxlw1VEzO
	 Z+Av81Q9nYHTJGDLXsSRX25CfZKoCcLUlDaAajJ/Fe4QIrwfZ2+poCBnmRfrSJgrwVzYx
	 YFWKN41c5thceUOmQyN/RBtDHTnAivQp687e0NHvka97jpy+1Os+Tmx7X4nzhJTxwvw0v
	 3EPsuqSUdIfGj78fNIDEz2cQdPenzO9QZk2nKfRslx5WDDEXiG7l63b0LaA78NWT/uL8M
	 hJm64++whhGHoHmfYubs2xQBkzpPT5JF+o3NV2POx+Sj2sF0cqQQaFRvCyBkCU52V+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543705;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JobI5kS+UBt9rJHX/aoNSkzbKtQjZ0L9vs9MuINKOZ8=;
	b=Wu4ELwyciToRfdHIgD3Ntx6o8AdMYdWmcEpcpPhVLw4ClaOCmxNn2lGpg/W5TMJar7dx
	 J0X5hHs/5C/iqtEJFuU0rEnGPsgjjcWRcprqe4QbstqalBqaIXizW7iPMgBhSK4zMUzSt
	 qp0waHpHO0FFbDvQ3gmUeP/fq7AApMkdA0Q5+j0qpfGMMj5ECpKyUYoK+ITR6obinQOOA
	 GK16Zu4zJ5wVKlYXZ40sxUuhZqHAytYk8LNRHgL8DNCPC4Ks+3FH+EWcPbTeUS67X2bF8
	 5dbybZhU+3HNW9hpm0kj5hS38AAOokxrmXK3S1K+VGvSW03cRkeZD9VpKP1w0PzcvCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=DjmvvVpf;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F29606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 21:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=DjmvvVpf
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id C7523C6A;
	Thu, 17 Dec 2026 22:38:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543531;
	bh=WOTINRgi6XrR0Z3G9tjQybLmopgajlyys80Hnv0ryrc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=DjmvvVpfTefLUAMJCF75LdAOutDGvdJ5P/PpsQldec38mvfyVzvr0uvDRM7EfYbRu
	 e/S/s+rgQ5oBJE8SZ0T6WHNdjzSadvTAtTZGRt0q2geNIkLs/ZUpQ2Z9LX0d9tq+Gg
	 K2fgAWeX3T16D2j49xTcZ2NqKQY46WarJ59bxMpE=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:26 +0000
Subject: [PATCH v2 02/16] media: v4l2-device: Add struct v4l2_device.flags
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
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-2-bcabd822c335@ideasonboard.com>
References: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
In-Reply-To: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
To: Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Dafna Hirschfeld <dafna@fastmail.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1698;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=WOTINRgi6XrR0Z3G9tjQybLmopgajlyys80Hnv0ryrc=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcQZbNcCm1YR7v1wVRNuMNqnYlrQ1c1atXtK
 32v1J7Oq8KJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEAAKCRDISVd6bEV1
 MmGYD/99FMa613txR94anJaD0aRhT5l+kVL7M8MFH2QBqh+ruSeiFU0wrRSryOnuIGbbRKbvN7b
 n2NZSIL4z4aDyW9U7F0f3YoGGIFHA6vRo4aacMyDmry8LXR+QCJ8o0V2ZOvIDPx+5GjH3Gv8n8Z
 /BCEq2YnAqb0VPlH7+sFwnWe9xjsqTxkFz6962XEr94+Fcp8cvXH2wdcfsEs77W1ThxSP2NzwW/
 Oh3LzSejA39c/0R2b0qYU/I+9ODlW2jNrqTADmmB/moEzpYtpA9v3lUX1TlizHx3Wb0Hz5Io2Td
 NA/ZxrgBppA6owETGx41hd1Ioo9ry0NiWtWA/UzN/p1n2RUtAVT7z6UPEJJeBfwtRl7DKHaE5ha
 CQ2okHJBTaAQbMk7uVn2vJAp/hZ0BLjflNtaN/Mn0XPTJ41Bg7ouO/QUZFkmhHr0IgO9fshHtwa
 ic7nE/rzBVo7/QDhkpJ+pAb24IFz7diJdJdpKIr5IpVUVD5HeBqlr8zq8Nd6OVg3+/p1y90G5Dx
 tTQGGZwsX2O20rcbVfgZyLLkWAebrsNCZy/3yDMJmrAhcBnILli3BaDDi38kVPoLBYUpQg6p6KI
 5/9DW6N091GfTyrxkBh0MrKRqvbo72I/hnoKpnJkLCV4TM09a1kOPff3CV/yFAS3YXxw+4U3c8A
 FK0OYB7l+3i51sw==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

Add a flags field to struct v4l2_device, along with a single flag
value that is designed to tell v4l2-async in which direction data
flows for this v4l2 device so that it knows how to set up device
links between subdevices connected using the async APIs.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

	- Substituted "OUTPUT" for "PRODUCER" and "INPUT" for
	  "CONSUMER"
---
 include/media/v4l2-device.h | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/include/media/v4l2-device.h b/include/media/v4l2-device.h
index 25f69b1b8db03d077f7570471d5c6910fcafe110..a8873ecd90ad5ddc1134fcfedee543d6b19f4698 100644
--- a/include/media/v4l2-device.h
+++ b/include/media/v4l2-device.h
@@ -15,6 +15,12 @@
 
 struct v4l2_ctrl_handler;
 
+/*
+ * Set this flag if this V4L2 device is primarily a consumer rather than a
+ * producer of data.
+ */
+#define V4L2_DEVICE_FL_IS_CONSUMER			BIT(0)
+
 /**
  * struct v4l2_device - main struct to for V4L2 device drivers
  *
@@ -30,6 +36,9 @@ struct v4l2_ctrl_handler;
  * @ref: Keep track of the references to this struct.
  * @release: Release function that is called when the ref count
  *	goes to 0.
+ * @flags: device flags. Can be:
+ *   %V4L2_DEVICE_FL_IS_CONSUMER - Set this flag if this V4L2 device is mainly
+ *   a consumer rather than producer of data.
  *
  * Each instance of a V4L2 device should create the v4l2_device struct,
  * either stand-alone or embedded in a larger struct.
@@ -54,6 +63,7 @@ struct v4l2_device {
 	struct v4l2_prio_state prio;
 	struct kref ref;
 	void (*release)(struct v4l2_device *v4l2_dev);
+	u32 flags;
 };
 
 /**

-- 
2.43.0

