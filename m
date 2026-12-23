Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031151;
	b=FhsLHGlbR2hhw5X/xxly4YgmznsTxR77sbrIgyCYy1qwb0mihzeggMIU7jkXa2gxd/4A
	 MtHBMgbEhkTDQJ/5wANCN0EwErDtWTEbWhQds4U0xabDIKd4nAclx39Ic82PJ69tzQGKq
	 yiR1XhIDPRtLMtoWlRPjHlm+AZD3O8kt/usBeEpWe3w6RwJIlLIN8tDxfZBnLOwFR39cN
	 +ctHZVEL8K6qyuA2TRHUA2Bh2k9Fb70e/yYTjGVIsyOJ66F8vHGsqR7PU5Md/KdSK6N8n
	 sXE/goyvKDUDeM8MbvMgId0V+ZxBDnIvMBdXQ+h9fvDMsWsL3f0lGi/IOiVF2CGZWhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031151;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=KJn4XkDu2kLtVuWIoC5B6WWNFEVi+vOH5XWkLSfn9So=;
	b=Ss9eHTCOopMtfeXMMwjINhNsc3pWSnuKLgwNcDKid2ETMGIkuK4NvrNNmjyYAGBu4AEY
	 uyyTf330ZQF2oZgFZedCRamJ2CwpbpIPpRN8JIOErQvogBI6sauj5/AkzX8X2DIoJMBju
	 Lp/c5dQQT0XWcdsfpglqtwyHc33hL5MWK7h3Al/2oX99/aBiQlm+PE7uSOSGUhnL5KKj6
	 CjhcXKrus15ODrZfzSFLsanL/wjWvHn+McUWRVRzpGvZMCdiOV5ZLQJoHcNFORvqEq6ZQ
	 qwomSmwWmJp+CR4t4QaRrUC/5igcrkgO5sqVX53aY9W5X2kkfCkmqyetBMGwuF4GxqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Q5A5Eh7V;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7FC606A333;
	Wed, 23 Dec 2026 13:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F7FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Q5A5Eh7V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031151; x=1829567151;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=KJn4XkDu2kLtVuWIoC5B6WWNFEVi+vOH5XWkLSfn9So=;
  b=Q5A5Eh7VOCbRKw30sgBNKwK1fkd0AYgybRPoORReP3Kg6CAeYiydX5O0
   7Lg3w5arbDmC1EW1YjA/hV/ssvIdmMhOEG+4932QZ0SUc4ogE9r3oQACb
   zZrdvl73pYVp4XwLHjXQ2ahBKpKQE2XmANnIwNZTDUxkJaWEsa0M/GJs1
   Lg4kHVhWK2GEI3/flA8mhsybfJLhvndev4UX1fBwlWKelg5IgcQVOMhFp
   gMcXiCxQhH0LP40jgDDH0dR6AEUepdJskAE1xGf00YkrHgmPoDKuiPlau
   gFBNvCewpfBLDGbg2mt/AV192mKqJim2B+M3zr86b2sQ3OOWckm63UV+J
   Q==;
X-CSE-ConnectionGUID: OsrBWLqCS9uhHv8ZGbsKYg==
X-CSE-MsgGUID: yscjS4JFQZCqjFiR6OiziA==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="299708281"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:05:50 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 23 Dec 2026 06:05:49 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:05:46 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 00/14] media: microchip-isc: fix SAMA7G5 image pipeline and AWB
Date: Wed, 23 Dec 2026 18:35:45 +0530
Message-ID: <20261223130545.696994-1-balakrishnan.s@microchip.com>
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
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain

This series fixes several bugs in the SAMA7G5 ISC pipeline and adds the
SAM9X7 compatible and maximum resolution.

This supersedes the 15-patch series sent on 2026-12-02. Please ignore v1.
Link: https://lore.kernel.org/r/20261202-isc-series-v1-v1-0-4e2f17c0271c@mi=
crochip.com

The series is based on the default gamma row fix sent separately on
2026-12-02, which must be applied first. Link:
https://lore.kernel.org/r/20261202-isc-gamma-fix-v1-v1-1-3862e1f60842@micro=
chip.com

The AWB patches are in a follow-up series on top of this one.

Testing: W=3D1 and C=3D1 builds are clean for arm. Each patch passes
checkpatch --strict.

Changes since v1:
- Drop the Bayer pipeline bypass, keep WB on Bayer output.
- Merge the BLC enable into the DPC black level fix.
- Fold the CBHS rename into the hue/saturation patch.
- Regenerate the gamma 1.8 and 2.4 tables.
- Add grey world gain cap, histogram restart skip, full AWB offset range.
- Move EMA gain smoothing to the AWB follow-up.
- Reword commit messages to describe the code change.
