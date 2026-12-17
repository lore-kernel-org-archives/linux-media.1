Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528102;
	b=OjHj2/d45HMGua+B6Ps1lfufZs0mDey1TZP1NUB3sZEs/2qgoO7EKa2riBLk05J5AfoZ
	 wesVyznAEDJ5xCYI3o5Z0AmoZq7nfXVJ3wC80nyCnIolBi2MMoWaPm4v3bBUi0w3AQ53x
	 Whi5pketpJgfRJqN7U1T/gCmWPnVxXNSqhfHb1I/1XBKRZGDjGjyx7jng5DoBZPFSybix
	 VtBDjzR+tFNM5FlXXujXh09lpbD0sYEW/zAj6VehP69wDxmR9eaUarLN8V2A/gPAgEmfB
	 9FMfmjtC4WZ9a5UWtemVviaH1Zedu/ERTYslEpV/vvjpNnDe1WzdVxM4Ty/CO58R4WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528102;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PK8VJa+hMeXyj3CAho4lNJSl+gN4PTh/VtJuVVV6Wf0=;
	b=GUhrcnQ2o2Mz+6WeLrswL6Sm8prwS5AAFG/wCF8CNg9ANDt2qKXctpxtqfno0bqmIRyt
	 Z5ISRG680Mvc4o/PyXgEUiGN0S+ob5WvxrAPLGzZ88Ac4SkxRIJ+dB0WwuKy2kKKwNkHE
	 lgAtujQmT0+9NTOVpES9yztDgsRzjndtjoPxiMaXMuKhsuHVNTkIPptb1vBex3YfQeQeQ
	 mXQpvd1gEM06PRxI2EpoK4oj6nrnMMBDMEUv72mjN/tf3QFo1txBGZP0G5pMRxMDf+8SL
	 ujF7qMjaTQo+u7G/N3l6OKa7bBh/D/qLHWOLxhJI8oTiV9d53N+g0l51F7pf2eCcL/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wz4OhXD8;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0B2606A33D;
	Thu, 17 Dec 2026 17:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A0B2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wz4OhXD8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797528100; x=1829064100;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=PK8VJa+hMeXyj3CAho4lNJSl+gN4PTh/VtJuVVV6Wf0=;
  b=Wz4OhXD8WRJzqa4j8sq6M6rre3m9L73xPZ/KNOGqXl+0rgRXTuDHFbVT
   Tm63gRCiTBW/J1B5KxhxW8ME+d/W65mVtfmJjGyYXl4ga8Oo6GGXxLtOx
   bthEe3v2sy1xo2cpAP0bhqW3eepRU3ZssgyExHYjw+m43UF9vDMW/QkZ5
   sB+6juYbC/JhmqMW7UiwOLFsn6FFrdovVArAtt9HC5Kd3JyLg6Y8qz6Rz
   WdJPMZkzRJlQYBpVwOjADt9gEWIB20lX7demNnVKvUrJ5CMyB5PjpLpZ0
   v88FfMCxZ85TlewqsYAPdX7CjkQQqViHoJXMbER8xztMmgYDPWtWKfqdG
   w==;
X-CSE-ConnectionGUID: e74MEa24SIy4HJILhP9jZA==
X-CSE-MsgGUID: c02H9z6cS0GVfIo5TvPwzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6798627"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6798627"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 09:21:24 -0800
X-CSE-ConnectionGUID: 0Tf7dywdT/+QsfPdvpGZOQ==
X-CSE-MsgGUID: G3WV02rDTfe4ZF9AItjySg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18495933"
Received: from unknown (HELO pepper.iind.intel.com) ([10.223.20.54])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 09:21:21 -0800
From: Manik Bajpai <manik.bajpai@intel.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Antti Laakso <antti.laakso@linux.intel.com>,
	Bingbu Cao <bingbu.cao@intel.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Manik Bajpai <manik.bajpai@intel.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sapre,
	Sarang <sarang.sapre@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>
Subject: [PATCH v2] media: ipu6: Stop the stream if starting capture fails
Date: Thu, 17 Dec 2026 22:50:49 +0530
Message-ID: <20261217172058.3824949-1-manik.bajpai@intel.com>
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

If queueing a capture request fails in ipu6_isys_stream_start(), the
error is returned with the streams still enabled. As start_streaming()
fails, stop_streaming() is not called and the buffers are returned to
the user while the firmware may still write to them.

Disable the streams on failure, as stop_streaming() does.

Fixes: 3c1dfb5a69cf ("media: intel/ipu6: input system video nodes and buffer queues")
Signed-off-by: Manik Bajpai <manik.bajpai@intel.com>
---
v2: shortened the commit message and dropped Cc: stable (Sakari).

 drivers/media/pci/intel/ipu6/ipu6-isys-queue.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/pci/intel/ipu6/ipu6-isys-queue.c b/drivers/media/pci/intel/ipu6/ipu6-isys-queue.c
index 4a14d91c69c4..449caec65d62 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-isys-queue.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-isys-queue.c
@@ -276,6 +276,7 @@ static int ipu6_isys_stream_start(struct ipu6_isys_video *av)
 	} while (true);
 
 	/* Error handling begins here. */
+	ipu6_isys_video_set_streaming(av, 0);
 	ipu6_put_fw_msg_buf(stream->isys, msg);
 
 out_requeue:
-- 
2.53.0

