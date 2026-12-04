Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388590;
	b=YjelRO5eTkdL61EiZMAL8rrh85LHzE4XwvXzJ+lNWCCegEqaF0pNSgF0/Qbu2tidi9XG
	 U/U1vUs1ZRKUggDWv0chaiCRLxf2ivKKnlc+EUTmiJ7XMPJIwe3DyERTLuQOjqZ5hKon8
	 YOh2XWE1JcyTG+yKcgz/uYI5mKinzJqjUZesgySrrkm8PO2Te3SJg0530oCeSrlrSrwz0
	 JzP2Oejz1LYhcdKgWqJG+saKx5iqRPccS0Ss2ztY0GlW8utzUJhz23eVZk+s9iV6rBILN
	 Jer02RDRJG5NCpnufFxC9LTUwts0dt2SU2R3mvBuzNKEllIzQ9lYIRAtexiTD/N+bVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388590;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=S+B6jANsOyfFhRlhiMYBysRJ0BdBnkbRqVJs422kXDk=;
	b=2EdUAt/6Maa5FNSSN9LQr6J32bo96jjh/RG2h9pKT0FWaKD89Gh/JV1wuOCFGxvy7ImQ
	 aSk1y6DOQZsxjTJn7BEZHEg6+xDGbzIxfBZVjKkPtj7X/GiL2dBzeITZJlISZELpzcNlI
	 vDoC8E0NiOkbuTFJuPR4M+l8dZ0+zyxqR+Qrum+Dg8HxtxyZekcGmG+gcbE3qhnERhl7k
	 iBFW2IvpzgO/DuBDWvBl0PbOulg1MUYm9nS4WllBcNsAk6F9/yyJgTe0gNSv5lgXBrWmm
	 WtJYLjIq12ded8MN++WcuyDVkRnZeIQitH4J9fEdaVVEVMGAafbfhltst/gJcvq5jYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hptlDZFB;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047B6606A322;
	Fri,  4 Dec 2026 12:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 047B6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hptlDZFB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796388590; x=1827924590;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=S+B6jANsOyfFhRlhiMYBysRJ0BdBnkbRqVJs422kXDk=;
  b=hptlDZFBTGlcCafLlLOHNT1N3lm/BSHzXESWtitXIcFXFttetO1Kfg+E
   Vl0diXWMoTI2YNUhgMNSu6BdFqgaKHMnoLPgey3oeEfi3MulyWFDzlZ5H
   nCla9gRzDcUhCOCuE+utIO6AO34+erCn5MNZPkwF9Qg5yjR8VCuyKNLDp
   Tcc3q4hntjE4yYCTJCdOCvUGIHDs9auDuwCBQl56sh5yQjJmEfnGAl9Gm
   CJ9whCSI6LJ+3t8C24WtTojZYQ0/dqTZ8J4xs2iT8lzs4dJnocYIKF3IW
   LbMqejqEswoUBrWrwytnSZ2UHlAO91vdxSIkVMmbRzM0b7+nk94R7FMs7
   w==;
X-CSE-ConnectionGUID: 2NTFW1UbSH6nHOosQo021Q==
X-CSE-MsgGUID: EPUN5ZrFSIOks8X8TKgazw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5273331"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5273331"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:49:16 -0800
X-CSE-ConnectionGUID: O4q9BDzpS16jDDEO3oW6Og==
X-CSE-MsgGUID: 6I9sDqbwTeKZJagB4ynpaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13871931"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:49:14 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 982D9121B3D;
	Fri, 04 Dec 2026 14:49:12 +0200 (EET)
Date: Fri, 4 Dec 2026 14:49:12 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: manik.bajpai@intel.com
Cc: Antti Laakso <antti.laakso@linux.intel.com>,
	Sarang Sapre <sarang.sapre@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>,
	Bingbu Cao <bingbu.cao@intel.com>,
	Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] media: intel/ipu6: serialize vma_list accesses in the
 DMA ops
Message-ID: <axK2yA6jQeV3dZeo@kekkonen.localdomain>
References: <20261204122109.1778840-1-manik.bajpai@intel.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204122109.1778840-1-manik.bajpai@intel.com>

Hi Manik,

On Fri, Dec 04, 2026 at 05:51:09PM +0530, manik.bajpai@intel.com wrote:
> From: Manik Bajpai <manik.bajpai@intel.com>
> 
> Serialise access to vma_list in struct ipu6_mmu.
> 
> Fixes: 9163d83573e4 ("media: intel/ipu6: add IPU6 DMA mapping API and MMU table")
> Cc: stable@vger.kernel.org
> Signed-off-by: Manik Bajpai <manik.bajpai@intel.com>

You shouldn't cc the patch to stable@vger unless it is explicitly intended
for stable series only.

One more thing. I missed there's no mutex_destroy() for this mutex. Can you
add it to ipu6_mmu_cleanup()?

-- 
Regards,

Sakari Ailus
