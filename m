Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752744;
	b=L18nbBHyORzKac6NoiXhOgtlJ5LdkLZl/lEfvXZuK2cUzoeMuffa8+/dF0QzyqV0U2Kp
	 nN63RSp21hTZzigR6+68gAO4/GP+f/ziB+lf23sOv4alI+KtGqgvEXx4C5pX3yOJTk90p
	 IIpsbi4XkG6rrI89MgzoT6k5vV+6mjXCpUB2lXRxsdhoL3Uw1laDrieaj6Qg3oRBrVlYy
	 XA+rR6TYoAAt08TV/phewq2uQXMM15HfrYPyN2GPjWB5qOUQSa6Y7OgUpadRyRhJYniXx
	 H8zQU52cg8/YAh1uUp4YODB8SsCC4MsOdliy95WVPhaPkXfRTSIv74mFNx3SEzDjhbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752744;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lSxx0QpcsEQHmsYwYrF0EQ2HVCc5ffeLGYMuZWFWEBg=;
	b=b3nwybtA4rRQU6OlE4WEn9JCWIr95Rm6xG8kXKOij7PwvEF5qdM9Hv7rgi3GSHuuosHY
	 LbkEQHlmHGibE7Ieg8NV6Jbqtx3YulS3vrK87mI1hIj6t3LJ8lRqzzXP/BfOlL9ZkjB4w
	 fcjevYf3vLXplY9MY2X7gxTkvlP3hmq4ZBm6OSiFeCGs6EiWkfq5wqihhsfQQrw0BWRtc
	 mj6b4bZs6IFOeYQfx49xjisHWXHhPHjpJp+N3etlnz6GWIeetUG8jMLOaHiwBfx7Uudvz
	 MZJM7+1kTcNJ2C1IlPgmDmnj5usFHuxk6CicZENjAWpo+yGXl0i1fV6ZJRyihM41BWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=patkcrCa;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0D5C60A6F72;
	Tue,  8 Dec 2026 17:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D5C60A6F72
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=patkcrCa
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 804F31476;
	Tue,  8 Dec 2026 09:59:00 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 862533F86F;
	Tue,  8 Dec 2026 09:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752743; bh=Bg93udZ93lQyM5bYELoFXFrSPEq7hgjRxbevPPEuivw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=patkcrCahOn2wNoIliesXHG1P811IVmJw5dTSsogtEkbaNYFZggmdKTvKOln5SXkf
	 +W/i0qpRB6EYsPlLXrlyUF997Ranl86vbgOpy7V32ZMukouJCr9T3b33JYdeARzS/F
	 Z4FeMoNytq6ucwJ7+tatr/3UJbcNzbfjfuQLPbIs=
From: Charvi Mehta <charvi.mehta@arm.com>
To: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Rathinavel Sankaralingam <rath.sankaralingam@arm.com>,
	Shobhit Pandey <shobhit.pandey@arm.com>
Subject: [PATCH v2 27/27] media: MAINTAINERS: add Arm Mali-V76 VPU driver
Date: Tue,  8 Dec 2026 17:57:40 +0000
Message-ID: <20261208175752.2626037-28-charvi.mehta@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208175752.2626037-1-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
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

Add maintenance contacts and file patterns for Arm Mali-V76 VPU driver.

Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e522..194ecf797d568 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2409,6 +2409,16 @@ F:	Documentation/userspace-api/media/v4l/metafmt-arm-mali-c55.rst
 F:	drivers/media/platform/arm/mali-c55/
 F:	include/uapi/linux/media/arm/mali-c55-config.h
 
+ARM MALI-V76 VPU DRIVER
+M:	Charvi Mehta <charvi.mehta@arm.com>
+M:	Vincenzo Frascino <vincenzo.frascino@arm.com>
+R:	Rathinavel Sankaralingam <rath.sankaralingam@arm.com>
+R:	Shobhit Pandey <shobhit.pandey@arm.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/media/arm,mali-v76.yaml
+F:	drivers/media/platform/arm/mali-vpu/
+
 ARM MALI PANTHOR DRM DRIVER
 M:	Boris Brezillon <boris.brezillon@collabora.com>
 M:	Steven Price <steven.price@arm.com>
-- 
2.43.0

