Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534980;
	b=y0liT8krRIjsd12sMScHrIiaDVTD6O6PyFOLAB4qHJtCOqsj6Vo276FdvGNtvgmBs+f8
	 1wZhWcFJV1pDpSNzVdOiDMu9ZCoSkfSRxdxvx4ozR2aYkm4VvCSHU1MUcCWOrZK33iIkp
	 KK2TbXu1dit2Xk08GCqTgeiFOUK2SRi+UqZII9C5FTpy3PTeFRPTUqyaQNJMwBbBH1LTs
	 YMDEbIVTkPhxa690B2kKvaTdnLaTtYeXmBb/zzPMEIOYE+spTzztio7KO1q/wXQ6KN6AR
	 W5VaSIoe7lWlLlryLy1Sv4eNBgjtl4cqlMPTkEIfGn+0s/+8rDpLmR0gM0fo8l0aF4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534980;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=A8T+KlmI/g6N8hyb6RFTYfQZlJvEIQWocI+6AvNm8BQ=;
	b=OGy2bmaYp/CcSiOLl60t5S+mJr26J5aSv8U72ilYgg6halmt/0ptdwJcLiyuskmb+882
	 PM4CbMqDJsINce/SnamWx40wGNHDdwEkMFZAi8t9zuXafifAFFkwKkAr+FnA6x5kE5QGA
	 s7YGjvSEuDwWa7jl4AKtxpb1TO2ayi5ftBkrFQU20HPf4J2aZK6P57PQVGsbY7QqXfasY
	 f5Y8kxPDJnLu++NapWSwS+bHXtOMMmHjB3q9exE2EQqYCcBpQpVmlYTCl+Gx9YxI8n29M
	 t0yXHkkG3dXT3aJLE6Yo/zQkEIWOBTP+YeDpx5OhUeIVQVXyTXf3QSwpzwXpPY0jr4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YetnOVON;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2690606A31F
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 09:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2690606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YetnOVON
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798534980; x=1830070980;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=A8T+KlmI/g6N8hyb6RFTYfQZlJvEIQWocI+6AvNm8BQ=;
  b=YetnOVONVuMZ+lc0FYO2zaBK5NedPSz214lsndKcNE9pOeU7cB5sr1VE
   Du+kJIM03nQ9rSjX3t/w8LkXLSZnZI6ilgpiDGzQRbT9SCSQiT/jyn6Z7
   V2mmkcVjbF2EBsBj+8YSVOMk48H42WogxpqPgCkC7kQFV85zjquDP8m13
   I2G7/BIdNaguS/iJmr43Yfl6rkOyaBsWgqgfeUIfBcBSq1KHJaQBcHSpF
   xJLDZhfjZuPRP/kGCfnXyAOMdamMOhy4unII165nf/PZWhX26axZdvECy
   bu9LynaC4Vvt4EsG4kZ0ZBnm2hHghPW6QgEOSvVkFdNmvL/MoFcuQtXG2
   g==;
X-CSE-ConnectionGUID: 4Ha6qhTaRJyGo/nMRwIeWw==
X-CSE-MsgGUID: 5p8VIG3PTmihGNxbMpIKwg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7406594"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7406594"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:02:59 -0800
X-CSE-ConnectionGUID: vWJUwJ30RvWIA+xFSY20wg==
X-CSE-MsgGUID: sUgPwWAERXSYY1+sxt7iHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20101492"
Received: from jimmy-x299-aorus-gaming-7.itwn.intel.com ([10.225.65.17])
  by orviesa005.jf.intel.com with ESMTP; 29 Dec 2026 01:02:58 -0800
From: Jimmy Su <jimmy.su@intel.com>
To: linux-media@vger.kernel.org
Cc: sakari.ailus@linux.intel.com,
	jimmy.su@intel.com,
	serin.yeh@intel.com,
	vicamo@gmail.com,
	sarang.sapre@intel.com
Subject: [PATCH v2 0/2] media: support upside-down camera mounting
Date: Tue, 29 Dec 2026 17:01:13 +0800
Message-Id: <20261229090115.834970-1-jimmy.su@intel.com>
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

Some platforms use camera sensors mounted upside-down. This series adds
support for handling these sensors to ensure that captured images match the
device's mechanical orientation.

- Extend ipu-bridge upside-down matching with ACPI _DSM module identifiers.

- Add upside-down quirks for selected Dell products

Changes in v2:
[1/2]media: ipu-bridge: extend upside-down matching with DSM module IDs
  - Rebase onto the latest media tree
[2/2]media: ipu-bridge: add upside-down quirks for Dell PA14260 & DA14260
  - No change

Jimmy Su (2):
  media: ipu-bridge: extend upside-down matching with DSM module IDs
  media: ipu-bridge: add upside-down quirks for Dell PA14260 & DA14260

 drivers/media/pci/intel/ipu-bridge.c | 146 ++++++++++++++++++++++-----
 1 file changed, 121 insertions(+), 25 deletions(-)

-- 
2.34.1

