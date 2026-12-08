Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742008;
	b=CnRkv0JITnMYputSNGtQ2yJfIOd63l7UJxeDSwbkXMcrXgtws+cLLLQx7xyVwSttRAaV
	 mxmtNZyTnZTL2YqF3C0+BMCApmidK3O95/MK7lZ7dG3Lp2nohmEUEMIGPdoSHGJjO0rih
	 Evm9njX2vIS7K4ey/Md6rUIgiEt2PZFRXkTX5sT9tB4+SVe2LquuC2kQNOeqba19iBpea
	 iD/pD75Ly6BJE95fRfJ3TBuqqOLb2RmJ9r6CrrNGSkDeTpARUEmUCcS45aG/DCRs9J433
	 q5RGch7hBmbhu9rr6idFdA7h597veY90x//ghqEkLwXgjcymx93WRBTHYVN6uVWezww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742008;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=SwfOeKjx6dGuTUFbeNErAuRSHqD3CI4p77cWmp94JG0=;
	b=tN2TaNXjVjPA/OvunGHxF7KDhgrF3NVip6opU9/kiIP7uSWsAzFWD7a6Uy24TIYU5mGi
	 VkZaHEe8EI6cVqlFTkKDj8Y3fCc55UFvP6FZ9EbIzML5Aetp+XSzwWW8Dhhd3aF/lZ+JS
	 0pRjc0hrBCy7tp8/OJ9obijidHkSdpVIfV19sq5jxelt2oaC+s6zPUHZ0Z2pubg1ttZmM
	 WE7XAmiVcXOGIHYhBfoGAytKwCVi/Zbpk1xtSdOmvfzc2dnvviCVOttFB7zE8GwQm431f
	 wCRwc32FDeaNZ3MJKeUAXP+vG4qUcRggAUlrANHOH2EktoUNxAguIAZZ4FRstB1aSjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LXUdfGJX;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CC4606A32F;
	Tue,  8 Dec 2026 15:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CC4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LXUdfGJX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796742008; x=1828278008;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SwfOeKjx6dGuTUFbeNErAuRSHqD3CI4p77cWmp94JG0=;
  b=LXUdfGJX9/5FSE8vsiJJDP1jKlW/M10Cgqshtg7FRs3W3nWxzbLB1tcP
   Qwvg6XGDmiwzNUGSYSrIXxqXFPdRR0Mad+bS/e9akOA7o7sHgPU6efc81
   h7XBBCyTlZj5V3Fs+Le+YoB2lwQCosyb+xxL44wWwQH8fbSNL+Y6x2x3S
   735G3brhn0MOnlzdhy4UQx++pRImp4opv05SXLQftE1Sy1ikucbN30KD6
   TLjKUecgC1iXuM9/xyYuEF1/jnnZrdd1Lo2WoHkYViplfIvw3UtpEh4Ub
   NLhl9C+z1T7HotNRep0CzJD2yhIYU24fO2j1alfs8IzpkbzjmRLSTTdWG
   w==;
X-CSE-ConnectionGUID: ET847YUYQM6hqDjDdL+TxA==
X-CSE-MsgGUID: KiEheaMJSXiijieFhsc58A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5590120"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5590120"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:00:08 -0800
X-CSE-ConnectionGUID: A/eoHUcWTMKQTaCh6Gk+ig==
X-CSE-MsgGUID: Nd6gRQQ7TAuH3oeL3D1KSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="6479768"
Received: from smoticic-mobl1.ger.corp.intel.com (HELO mdjait-mobl) ([10.245.244.210])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:00:04 -0800
Date: Tue, 8 Dec 2026 15:59:55 +0100
From: Mehdi Djait <mehdi.djait@linux.intel.com>
To: Matthew Laux <matthew.laux@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hans Verkuil <hverkuil@kernel.org>, Mehdi Djait <mehdi.djait@bootlin.com>, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH v8 00/12] Add driver for StarTech USB3HDCAP capture device
Message-ID: <axgZ-H31Fkq1L8gy@mdjait-mobl>
References: <20261125194951.19072-1-matthew.laux@gmail.com>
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
In-Reply-To: <20261125194951.19072-1-matthew.laux@gmail.com>

Hello Matthew,

Thank you for the patches!

Could you please use my intel address for the next versions:
mehdi.djait@linux.intel.com

On Wed, Nov 25, 2026 at 01:49:39PM -0600, Matthew Laux wrote:

[..]

> 
> Matthew Laux (12):
>   media: tw9900: Disable regulator on runtime resume failure
>   media: tw9900: release the device when stopping the stream fails
>   media: tw9900: accept the TW9910 chip ID
>   media: tw9900: add saturation, hue and sharpness controls
>   media: tw9900: program all mode registers in the PAL table
>   media: tw9900: power off the device on remove if still active
>   media: tw9900: power down analog blocks in runtime suspend
>   media: tw9900: use runtime PM autosuspend
>   media: tw9900: allow board-specific register tables via platform data
>   media: tw9900: add S-Video input and progressive source detection

Could you send the patches to the tw9900 driver as a separate patch
series for the next version. This way when the patches get reviewed we
can merge them without waiting for the usb3hdcap driver.

>   media: Add subdevice driver for the Mstar MST3367 HDMI receiver
>   media: add driver for StarTech USB3HDCAP
> 

--
Kind Regards
Mehdi Djait
