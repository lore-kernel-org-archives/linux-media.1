Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211725;
	b=30DpBwYZtxqjb9LpgiVo+t5YW2fmeZ63U/hOHk3tSQ2m49kIE2GrSTq90A4RiJYM/nRI
	 rRRV/MlM7OciXAvNwqp9s8mHwuBpXi4fmsjYvdxszzXFQDrjtbL6ApK7m3onKkU4N7nQB
	 cKl0LcFuyPrMYaQ0YKL6GGMHNEZcg9aQPM0qnzRoSOwop+WcjgHJgYJBiJdttMupmd6X0
	 SG+hq3lOtmqjlYTNUTNSsqdmCR0M1cHBytOxZotM8mFratzWcbeYmeAARr2YznZHlu4eR
	 AG6sYzhKOMiGYPHEr2KtKiJHIWMzkDvyJ5ahdjCfFAlv+xH8m+Igp7uif/RZ6HNKh/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211725;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AI6r4WvqpeX+Za98Q8RmhrmymDvKGObxTZAH0ROB1po=;
	b=VPZa3tzKDpn67xifC39vW3NM5xKkmnpp7vh5nKB42DXNy2tNmA4DN0XHMZ+QxaG6kdKV
	 aRo7HmYlzNWR6Y/AQA9eJKqoQ2Tqy02jSmRNNA3bxlqSvXCfPwvWiOio4/fn1sk+Btg2H
	 rMNX1880WYwOwl1tFbAqUpKws3HHYXagI2mlnh2AqtUrQQWn64GYHJP7Y1RXNHeDwb8DF
	 uoVpjMD6wTSc6JVkILqn8V6K07C/jw7th34TZohS/BxnLIWzeCSwyc8h7PAB+Cb2wRBHp
	 tywJu8D/L7mK5HaoIiOFrj8Px2yIoT04DTSxoW6FaJw4kHyQb2N3lqXpbNLxtymoniQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A5pTUUbP;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1C9606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A5pTUUbP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796211725; x=1827747725;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=AI6r4WvqpeX+Za98Q8RmhrmymDvKGObxTZAH0ROB1po=;
  b=A5pTUUbPg13aayR2+Ew1lyxL2YVq8eRwyL6EtrYhLHsUUmczw0Rns0qy
   K7JcaDyzyaApQt4+6/UpobfLzIZSIOr2wpKJ1T6Cd5Hgh5xWNGv0lXz21
   69w7e6+iK1Hhu0SItxdtDW3XgqyjZ2igj2Ox218CV4Z8fYZD0ORKYh7x5
   5ULA9TlfjrGS/LVKOk2Eso1PIB2B7e/ikH9SKkVdvptUIrd/eYOY0JdMO
   6++wYX38l4dklYgMElo3KpTekOaHt5MK0fPDVUpWzqRhWVdtHXb4Zlip0
   OurVuU5wSBgy1okiyxkWxGbQ/lusnkdpkSWLnkXWyQXKGgDbpveCelUHQ
   w==;
X-CSE-ConnectionGUID: nxGZpL48Re+RizUM1zineA==
X-CSE-MsgGUID: wrRIIxWnQoC+UKJNpknQVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5095514"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5095514"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:42:05 -0800
X-CSE-ConnectionGUID: lAm2GMKASIOUVFat5UT5aw==
X-CSE-MsgGUID: WFIhE7k2QIq7MEEuKzdQPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13605326"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa005.fm.intel.com with ESMTP; 02 Dec 2026 03:42:03 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org
Cc: Cosmin Tanislav <demonsingur@gmail.com>,
	sakari.ailus@linux.intel.com,
	chang.ching.yew@intel.com,
	kris.pan@intel.com,
	vunny.sodhi@intel.com
Subject: [RESEND PATCH 0/2] media: i2c: maxim-serdes: fix format and status handling
Date: Wed,  2 Dec 2026 17:47:27 +0800
Message-ID: <20261202094729.3847088-1-vunny.sodhi@intel.com>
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

Resending with Cosmin Tanislav, the MAXIM GMSL2/3 driver maintainer,
in Cc. No changes.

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

