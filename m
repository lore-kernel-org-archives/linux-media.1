Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183566;
	b=IT71Hit24lSOzTDQ5AkWJw2K5s1BWPZxHPrkbW0gla788G1V55vIKal0lKV5/4i7oXpE
	 cEYL2cCgV+EdH5PaKgL71Fjl//l9Ap0Pe06CClOLWzvHdIirKmbGDaQp+kcNXODAlFBmX
	 7XMefiB6ajQyg8FTx25/EmGwtXgRmL74gzXr9emcAkZPJ7HS5jhX1xrrX7SHdEAPk7bns
	 UpRilXceQHCylyqgcYTKhmcR8aED9d8O0CqxtzXaW5tlYnFk+HYWA9Po7e8zckeqkzvHH
	 hGXPfjDlN359bLtbxrCnjP9fcemf/jZDTds5Itpog6quJR+khigrmw9k3nuA7rv0LdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183566;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1HgljlGoLW/BAg+4Dftx4ZNOjBeGsMtPBk0uUh/eJc0=;
	b=bRHL5xiIjrch7ESjOkUYK5yHn617jflGZcIGOws3rfigY9uPbuJ18E5ubSqjCn3tuIz5
	 izvNNRlm/mH7xMBv4Rso1pXEPh0Lq2rrOrEvoNdD+JNrGbWg1x42oiTMiLHyCcq2r+fEb
	 kJPLHMKoLtDDiLvKDQYW9RlWmDsOi9uAhYuVDs4odTHAG8zqLQFL5fhW1jCMPi+0Srg/i
	 OaR6yqTUqVZa8//WdXQWTt8ytOwEQ/cb9uMBYDppZGFgtj7gNJBM831EjaHwhmnWtj1l2
	 WaHT3r2yyH9C5D6c0XGVLv59Z3pzu/3Nbv3NLCBRwgr/GwRSfIOAqfNWcWoyItC3rCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="nJ/FhLyJ";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215A7606A323
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 03:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215A7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nJ/FhLyJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796183566; x=1827719566;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=1HgljlGoLW/BAg+4Dftx4ZNOjBeGsMtPBk0uUh/eJc0=;
  b=nJ/FhLyJQ3CRr/v1zIGUgih3NmK2gg5k8OR5+bnPEdDN1gIleAQIvrOV
   3lvWiOpyW0Jls+JZJTYGcykzQu8z4ttwXPdSPgyR3BSbmJu5IxBulSqLs
   zLw6MX1j3oY2ZDe5KDCJTEBPXvNx6ctmz67e+50Xl0JNuEcDvd7gJLLIW
   KONzrE6HMAA9ZBlOVINyN1FzylYWmgMQtEAKuvTTCFTYqFz335HHjn4eU
   KLjgb2cI2Sw2MyBoJwiUjuHR5D5cdN3BRG2tHFbn91oVbfzjrRcKIa4/e
   1R6GdMyYuI/dJTkeWFVSyeYYCPk7touk1HegG/b9Gaa/z4eUhNwWyZNPI
   A==;
X-CSE-ConnectionGUID: tva6XYfQQs2G2KbxfLWM3Q==
X-CSE-MsgGUID: bxBGikaYQLmLjQFMlMTEMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4974365"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4974365"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:52:41 -0800
X-CSE-ConnectionGUID: Hti3a3szRDemCqkaweCT3Q==
X-CSE-MsgGUID: dL6gKRphTFismXUe9dxJ0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13910282"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa001.fm.intel.com with ESMTP; 01 Dec 2026 19:52:40 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org
Cc: sakari.ailus@linux.intel.com,
	chang.ching.yew@intel.com,
	kris.pan@intel.com,
	vunny.sodhi@intel.com
Subject: [PATCH 0/2] media: i2c: maxim-serdes: fix format and status handling
Date: Wed,  2 Dec 2026 09:58:03 +0800
Message-ID: <20261202015806.3283319-1-vunny.sodhi@intel.com>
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

This series fixes two issues in the Maxim serializer/deserializer
drivers:

- Correct the MAX9296A video pipe status register offset.
- Resolve V4L2_FIELD_ANY in set_fmt.

Khai Wen Ng (1):
  media: i2c: max9296a: fix video pipe status register offset

Sodhi, Vunny (1):
  media: i2c: maxim-serdes: resolve V4L2_FIELD_ANY in set_fmt

 drivers/media/i2c/maxim-serdes/max9296a.c | 2 +-
 drivers/media/i2c/maxim-serdes/max_des.c  | 3 +++
 drivers/media/i2c/maxim-serdes/max_ser.c  | 3 +++
 3 files changed, 7 insertions(+), 1 deletion(-)

-- 
2.43.0

