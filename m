Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323973;
	b=2gz5+XbpyTAaE7Qg/vFB0bZkEOnBp/J1NZEKfKRXpIAW3IZHMzZMCEnqklNQrVp7a7cp
	 WKT0Eu6tj9LNb1HcRT34pbqsYbNLLbNno88lxiTKo06sjzSneKyP2j0pF6/HTzmtUrfI5
	 YS7my3xNrOJtRAV/5i/BnqZr+B7qE2sDsRDtnJJExUuPavxiWhk2PAvUrnb0pe03RnZoU
	 vGjel0V9BKFdlQNlBAbd9/Y03q4xqLq+sHzxi/sRM23oEYXSw54Va24ln9J6v7/RxeIW+
	 cozm4J/E/7Vb8bYvc1sxLSHlVhHTUd5PW3w7SNN3fH3ALF3d54ANZcndnY4/ttdhaPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323973;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=babYzxO2/a+6RbFEW8W6ZjqJzQeODcNhxoFMnfCAH/4=;
	b=wAn4jui5vNIylM/leFnpn+t9QwmWmfMATbjga/ZvUYFiXgY8tQPKL4jRt3qZB5o/NS5f
	 1ADFYyvLol3y775hCh90ghhL5SKoKIbAQUf3h7hSpwkYXasJapvmFkxKGkH0AevJjOEhI
	 akUOMT1hGPg8FRG2GtVAAczg3fFtTuDFTDSKHHiOBk+BMWomsX3X/83WB18vBn0sdfRAh
	 0h8NduvVpj+NN+ZAHigTwX1bjQLuHs34d8D5IbQOIbzRBOOdYSqtVDcw8v5YexPihCuzM
	 UaxP8gJiKogRq5CrsDRR+v0l5vZtkSVXK3SUEQX5VBlhX0o0yK+b3peHy9bf/T5/M9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ncz+Wo/B";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74247606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 08:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74247606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ncz+Wo/B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797323974; x=1828859974;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=babYzxO2/a+6RbFEW8W6ZjqJzQeODcNhxoFMnfCAH/4=;
  b=ncz+Wo/BFrVCWFkOlm1aRjfnlMK1YtYtVubbp85kaUaqExLY/Ot3yzl9
   7D7eGroaYMrYlfPGl66Z2QZh9ooc9YoW1ti2eASbWZgqS53qZDDQS39E3
   UcwWkPdPewPCTutSxsUFtnJgxQ7DZkxwZbLIySPquIshv4pYNT8KPVq1o
   oKREAOurNIyLcfdELy6QJgrdjbrBEI27j4IlwAKJwm80b+knoDM7iHm4B
   t6oGThNZd74NHAn4sXksxansS8oNkzXZ/Q+IDy1nbLMLIUxcPzWnAPc3t
   AfO8aNH5l6NViAQ/7xMiT16E2U+MOYjA0qR07uMF8QJaZs6JWCleYRPtR
   g==;
X-CSE-ConnectionGUID: PAfU5KpwQcibX6t7uRM97Q==
X-CSE-MsgGUID: wUCWmrzATo6bi+Bwxv448A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6265648"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6265648"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:39:33 -0800
X-CSE-ConnectionGUID: jC78P7fHR6iACLPpFsOFfA==
X-CSE-MsgGUID: OpgQA9vpTWKUvwsQMbZn1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17368152"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.76])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:39:32 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 0E386121B1F;
	Tue, 15 Dec 2026 10:39:29 +0200 (EET)
Date: Tue, 15 Dec 2026 10:39:28 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: "Vadillo, Miguel" <miguel.vadillo@intel.com>
Cc: linux-media@vger.kernel.org,
	Antti Laakso <antti.laakso@linux.intel.com>
Subject: Re: [PATCH 1/1] media: cvs: Drop IPU7 PCI ID table
Message-ID: <ayD8wNbqoHL282Am@kekkonen.localdomain>
References: <20261211104710.427284-1-sakari.ailus@linux.intel.com>
 <d5e76a9a-e691-4a21-adb1-3076f4004c73@intel.com>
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
In-Reply-To: <d5e76a9a-e691-4a21-adb1-3076f4004c73@intel.com>

Hi Miguel,

On Mon, Dec 14, 2026 at 11:27:54AM -0800, Vadillo, Miguel wrote:
> Thanks for the patch. LGTM. Tested on PTL IPU 7.5.

Thanks.

I'll add your Tested-by: tag based on this (please reply with that in the
future).

-- 
Regards,

Sakari Ailus
