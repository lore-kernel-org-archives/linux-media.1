Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469241;
	b=Ab1tDXCoHM7OOx3550xvC6bWV315ehTFxbl6nmfpYYyBo0hsZsR85KAGKAaZn1ebCx38
	 Mxtf20sqIb1r6fZHQQeMWoahlZ4dzuuEHM5esmcEkUvv4Cbkr0Y1dzyUEcOrriU+S0hgV
	 iP098UZ+SJa9xDmYLSHmel3fuAMPUW0lgkuOrB92NBXbUl+rcZzCN1oPJiDVjLwr5Ka9N
	 v8frcdZYUiOQqwJQ3jTG2P7Mv5bJo9OpETPlt4akMZO2CBr0p8tRPybGLeyieAUwMQg/+
	 HWaLmAj28r+8Z6PV9qWcqyhWgxzTkVBFFy2KLCF593tIT3NQGjKreXUcc2NYR/XB6tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469241;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=GHbbFU1d2AgnDxcoXoU28NVN3QRnTOGTy0y9y1+Wu+I=;
	b=wfmdkDrLlRpSASFmrriBvLl/9e5IgGxsMukgieGgzVTLO4xBoGCKQ7OnPmCeLQW7fJrq
	 gGQrar/2dZQy1x92G++2IOC3YpekdcdjwnEkkSFOnvjGcobcNklfdMQROHoILj3Vh8aT9
	 EhwlkDT+I+CzFXrTMH1PTXBomL29m5sIY35mxkcKoUUgasu2chYPfZSRG4aNomYmDAaxU
	 3W7y8NarIZNwzCE5OeOoHdVdxQtdW301Rp/7jAXoiE959pPYbC5G9HjTIu8tHhaknpEPF
	 MU4l7NxhoaMn6vq6aQ20sf3Kj8qIENGH0zleSOEeH3LWwAxVfCjtZw0e2HlKojugFGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KVFeI5r7;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6617606A322;
	Sat,  5 Dec 2026 11:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6617606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KVFeI5r7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796469241; x=1828005241;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=GHbbFU1d2AgnDxcoXoU28NVN3QRnTOGTy0y9y1+Wu+I=;
  b=KVFeI5r7x1YBEud9mCj9BPQDhxjy5zju6W6l1Cl4a7jbieN7OnJRwp/h
   EdPWF7S+c0qPnpdJoPqntcIRe5XpYDZzE8gq+QooTkldF89V6xemzl8Qc
   7znyuzO+KPwA/FRx+Bl1X+3dJxk2Nfo/5DeYh9WjA3fP92BbPnt56O2uE
   BIIvukEv9jZ3PT1VmedUkr58oIZ5W3RRb3V8cOz5lmX96FURcsetl5YvI
   nuoSX8RBi+hloKKQ8JHmILulWnIJUpx7zAugKI0KBNbRUJkv6pMqkZlEP
   GaElZRiWnk4SftRHU4yjmzaePSgY7hHWDrmyPlbjCnbQsJSPgqIK9gxya
   g==;
X-CSE-ConnectionGUID: pdvMRycMSoqTFxIpEZT6Aw==
X-CSE-MsgGUID: x1jQAPIXRJ+4T1UmxEfmsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5452732"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5452732"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 03:14:00 -0800
X-CSE-ConnectionGUID: n9ws1N6BRdG4rRCjXhZgNg==
X-CSE-MsgGUID: kwhTSz3hQNW5QBJh6xOcSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14845254"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.126])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 03:13:57 -0800
Date: Sat, 5 Dec 2026 13:13:54 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: robertijtsma@gmail.com
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>,
	Daniel Scally <djrscally@gmail.com>,
	Antoine Pichot <antoine.pichot@gmail.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	linux-media@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
Subject: Re: [PATCH v3 0/4] media: i2c: ov7251: software reset settle,
 autosuspend, and non-continuous clock
Message-ID: <axPx8jxjyUfqlTpW@ashevche-desk.local>
References: <20261130-ov7251-strobe-ncont-v3-0-cc706dd0e716@gmail.com>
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
In-Reply-To: <20261130-ov7251-strobe-ncont-v3-0-cc706dd0e716@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 09:10:32PM +0100, Robert Ijtsma via B4 Relay wrote:
> This series adds four small fixes and Qualcomm SC8180X enablement
> changes for the OmniVision OV7251 sensor binding and driver, rebased on
> top of Antoine Pichot's v3 OV7251 series [1]:
> 
> 1. Issue software reset (0x0103 = 0x01) explicitly in
>    ov7251_set_power_on() and wait 5-10 ms before writing
>    ov7251_global_init_setting[] so the sensor settles before the common
>    register block is programmed.
> 2. Use pm_runtime_put_autosuspend() in ov7251_s_ctrl() and
>    ov7251_s_stream() so the 1000 ms autosuspend window configured in
>    probe is actually honored across stream restarts (preserving the
>    common register state introduced in [1]).
> 3. Allow clock-noncontinuous on the CSI-2 endpoint in the ovti,ov7251
>    Devicetree binding.
> 4. Support V4L2_MBUS_CSI2_NONCONTINUOUS_CLOCK by setting
>    CLOCK_LANE_GATE (BIT(5)) in OV7251_MIPI_CTRL00 (0x4800) during
>    power-on when requested by the CSI-2 endpoint.

All code (I haven't checked bindings) patches LGTM,
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


