Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341321;
	b=1zJat87sXW5z3+b0S8fPvil0mLhhA/CehcfIWfqqorkUaMW5nWuc12/LBmduRy1UtLEX
	 WNUoWliO+W/vRKemhgzakHXwzghE+G1YHSzS0Yw2D9zKP228Ul+IlMBa6rsALmU3WeMng
	 5A5xnouXtKhk6YN+dFefVpZa9BIXja6uT+I/weR2ZBkgIxUV+UUF7CarTFPrVF0aMbj1S
	 8D0ZTQQJgG/+4DXXFVnb3O9dxBS3I6OaPlWwMxWNtvbRylNNoN0lLv+tJ5re2Q6ELbVvC
	 GPIJrmeRV9LbG9fZvQpJTkjkasTeKvxSwOpKjkVGh43aU+S4WDghSwkBJ5xVoiS2KIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341321;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Cl1G/Mg3MLListnA7EQNEKCHeIDoZedVmpyUo6+IOEs=;
	b=WCFmeAjNCzagH18ogY2J8E79UJ8/Io7jQBY+DcF/d96d8Gi3dohsdwM8rq2i9MgGlN0z
	 80l/YEFE9U4iVxvHbzjusZcvTFYdK3gVj2AmNE3LBMjxx/Gsj9m/GQOKK/bjgVk0g9QSH
	 43xqPMby6i9BUXGOF1nhLwp0htHs2bkScVIBzgxn9n5FalJ2AzE75iOC2Dr3ccmolPB0P
	 kiH1zb6EgrDNC+ePQSt0MHNyxdH1DnkO4DwMFw6tJMZLrDR2Soqz11KHLOXNo5mDnZGK/
	 ORM9yYA8gz7ZKn2DTNOLVTfGqN/3OE0tijlfH1GksjIfU3ITiTsUrD1YD3ytHFQgQbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AzjucNg0;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D93F6606A6B2;
	Tue, 15 Dec 2026 13:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93F6606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AzjucNg0
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AA4C01688;
	Tue, 15 Dec 2026 05:28:37 -0800 (PST)
Received: from e126453.arm.com (e126453.arm.com [10.33.8.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 00E883F632;
	Tue, 15 Dec 2026 05:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797341320; bh=lla7fRQ9ubK7UCYFc/yUdmuI1cGz4l0bT3PTGoiJq8Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=AzjucNg0F4efIAIadwPWBTW5dmEizs5nI3vha1W1ikeEUxNZBvDRsRbYud0YLHcgx
	 iVdgK+an5XJJijCiU4JlBt2r0qnbTm09zM+JHEYU493VQdbkqXYI69y1a1fiR4TVG3
	 WFYrpMhZuxMkMHjnC7fFOJXcYweqaz74XXXX9PJE=
From: Anthony McGivern <anthony.mcgivern@arm.com>
Date: Tue, 15 Dec 2026 13:26:31 +0000
Subject: [PATCH v2 23/23] MAINTAINERS: Add entry for mali-c720 driver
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
Message-Id: <20261215-b4-initial-upstream-candidate-v2-23-b8bde344bd84@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341255; l=1300;
 i=Anthony.McGivern@arm.com; s=20261124; h=from:subject:message-id;
 bh=gwm371NAmKOxnRaNds+4uLTJHOtoy/2+DHC1Mr7k2p0=;
 b=PHZJ8Gzi+8Sl+Kr3bCG9wUPDAESdGRXuJ/jx3eEDP1uwZVwf3wXHq0xEP0dAril7jfmyFYcjY
 cMfZu8941o8CBxkNasPBvJLyg1Gyw4FTZtgHvmHjWhe3xsLU4f6wKRh
X-Developer-Key: i=Anthony.McGivern@arm.com; a=ed25519;
 pk=cvw1HHVRuWpdkn55JpnRyCO2oGBkBWaBXcc2S3CmHTU=

From: Anthony McGivern <Anthony.McGivern@arm.com>

Add a MAINTAINERS entry for the mali-c720 driver and its associated
documentation.

Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
---
 MAINTAINERS | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8088f9da95a9b6f83b4bf05188ee1..1bf854fb64fb7fcfef50d956350df05da3b2df75 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2392,6 +2392,19 @@ F:	Documentation/userspace-api/media/v4l/metafmt-arm-mali-c55.rst
 F:	drivers/media/platform/arm/mali-c55/
 F:	include/uapi/linux/media/arm/mali-c55-config.h
 
+ARM MALI-C720 ISP DRIVER
+M:	Anthony McGivern <anthony.mcgivern@arm.com>
+M:	Vincenzo Frascino <vincenzo.frascino@arm.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+F:	Documentation/admin-guide/media/mali-c720-graph.dot
+F:	Documentation/admin-guide/media/mali-c720.rst
+F:	Documentation/devicetree/bindings/media/arm,mali-c720.yaml
+F:	Documentation/userspace-api/media/drivers/mali-c720.rst
+F:	Documentation/userspace-api/media/v4l/metafmt-arm-mali-c720.rst
+F:	drivers/media/platform/arm/mali-c720/
+F:	include/uapi/linux/media/arm/mali-c720-config.h
+
 ARM MALI PANTHOR DRM DRIVER
 M:	Boris Brezillon <boris.brezillon@collabora.com>
 M:	Steven Price <steven.price@arm.com>

-- 
2.55.0

