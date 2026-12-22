Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907942;
	b=EPje9m1cOaGKxozidFzJBBUW1jXEAvg4j1JlUiCGexSLygGwDsTwrlAbBsfZz/bSanzu
	 mYTQefLlqenPCzt5rWlexH7daXjKmCng0eIqEYOV75/phi+fVwUC0CWtRaV5G3A+7Tcrr
	 5nMtWhvGSfTK4Q8S0Ob9woEkJGPCT/1lDBQ1cGOr/ValtzlQa1tgnepqbdUHBkaKobyjX
	 BZV63Ja/+9I9+xb9BTvUWZXwCEr9LAuU9MOpJX+y4ghU7tme9Lwaugen5jp6DuIl/QqE5
	 pkZNTX08jK3CkfjtctGgxGlFPG5zMp+RwOPr/evniWbGnQTC0UPrZ8TRODl6boDx2XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907942;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UeM9qUIpQFr1nZySJcSwIqyWL7j7ftIPSZXwEtmActg=;
	b=W+ONe0Yl0u9wWVGdFUhN+OeCFzoXi1TE4TAGVmvWwXkZggqeMp5Rq7H2Pjrp38MotXJ+
	 Xv4LkcZdByweizwzfGrQNKmnYjHziIcEYKUQ/fcyxcHPUPry8ntl62dom9AgS9a/2fYDd
	 QE3iMLjei2cogcKYBRWx/WdO6+N/pWDmIEnCZGqDu9jU7fZFheTeE/efZTtAwWq4Pm5WV
	 fDka0qOXUz2Yx41tpbJ1p9F0KQ+5rTsLXqZsrJZYzTH1yNRYYMcW3TXL2a1DVYB4D9AvR
	 f3sOvJEFQEhakKeYt9GVPP21hVuYNBkR+4CUqAzMhZGL8HoT3bpDOfTT7inZd+du+eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jPyqkJ2A;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86889606A681
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 02:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86889606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jPyqkJ2A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797907942; x=1829443942;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=UeM9qUIpQFr1nZySJcSwIqyWL7j7ftIPSZXwEtmActg=;
  b=jPyqkJ2A7AQk/yp2rj1yJqrB6ILPSur/KQDVHF1/x9WiYbzwXRlF/dcw
   tcpGS9PnygatSGcPLAZU5w2aewwsfiZVe76Mj8hmLxvOoJkrXuUKf006y
   QuHOgG//ee8RFOKvCN1/wwXiMgPmYIUVnqH2P+ZfQlQqDHK7bR52VhAm/
   ak2Zb78XjFfbogVrBZBCZj29rwG3MFEGJFHQu9/jWlKwr7dTOH/4mKCHd
   szfo1Gh6OO5Jd0l61Y5ZVd+9Zcd0WyReqcyvChmd0bjl/STF3lZ4bFLxf
   zP85ZB7kFUYY+zgRGlSVbKSRE6fG3gKaQRiMxsg80WEgUv/CpN1+C9rpy
   A==;
X-CSE-ConnectionGUID: gTCdhmxZSaS1UH9vx2Uvug==
X-CSE-MsgGUID: u5kbO9zKRYyFS8KyTzfXzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7071828"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7071828"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:52:21 -0800
X-CSE-ConnectionGUID: GpNKVZjvSSS6YF+FdbvY9A==
X-CSE-MsgGUID: OWMrq5qEQtS6I8AwkCNKRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18832911"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by orviesa006.jf.intel.com with ESMTP; 21 Dec 2026 18:52:20 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org,
	sakari.ailus@linux.intel.com
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>,
	kris.pan@intel.com,
	chang.ching.yew@intel.com
Subject: [PATCH] media: v4l2-device: report subdev node registration failures
Date: Tue, 22 Dec 2026 08:57:41 +0800
Message-ID: <20261222005741.4083197-1-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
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

From: "Sodhi, Vunny" <vunny.sodhi@intel.com>

When __v4l2_device_register_subdev_nodes() fails, it unregisters the
nodes it has created and returns an error, without saying which subdev
failed. Some failure paths, such as the video_device allocation and
media_create_intf_link(), print nothing at all. The messages printed by
__video_register_device() do not name the subdev either.

As a result, callers print their own error messages, and these messages
are often duplicated.

Print an error naming the subdev that failed and the error code, so
callers can just return the result.

Signed-off-by: Sodhi, Vunny <vunny.sodhi@intel.com>
---
 drivers/media/v4l2-core/v4l2-device.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-device.c b/drivers/media/v4l2-core/v4l2-device.c
index 67e3073de132..7e4172fc04e7 100644
--- a/drivers/media/v4l2-core/v4l2-device.c
+++ b/drivers/media/v4l2-core/v4l2-device.c
@@ -250,6 +250,9 @@ int __v4l2_device_register_subdev_nodes(struct v4l2_device *v4l2_dev,
 	return 0;
 
 clean_up:
+	v4l2_err(v4l2_dev, "Failed to register subdev node for %s: %d\n",
+		 sd->name, err);
+
 	list_for_each_entry(sd, &v4l2_dev->subdevs, list) {
 		if (!sd->devnode)
 			break;
-- 
2.43.0

