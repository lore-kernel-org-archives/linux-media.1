Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026668;
	b=RNawfFl2ZoixijJryzg1I7N3KmjqbYAs7K6su7/ju1GPihTUa0jrqdf86izgg+7YHnve
	 hEFILz9DgPclFw10YyeEkeF/ph5cLHkikoopBK93kTZPA/JMhE67qnYnKfzoNvMqyvNAt
	 Sjam8vE2NQnT94GoyGc9qJti3OjMxM3+cdGC0/bWp9Di4cvuEs3LFAxwR7iR4g2dt8juf
	 KAwkIeFtEyIuynQEoDk4UKTspFlb4mB/DrnU6w3xYNp9p/setfxvtTH5OhSSVwJ7ZE4GV
	 bQnvObBl0VjCw8KqC4bpi/tLYtUf0bukJ5eux+GtOV96kyz1jd34YBXu0XU+uVdwp7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026668;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=j9subV2x/GXWOaIPOdP4Uvpgrc0s9kwiBatwLBWYRhg=;
	b=QunoP0cVg3aVOGAcKf8BTaLS4YCNZ/pO4Qa+0UGmdw2DyYShumxAodkzUTQAhWLdR9qV
	 2J4rEGoEQd0N2MWTfsRBfa8mS+9dnZnVuYur7mqZ/ntBTUZhKiIgEOSBqsHQqOiJdAgxw
	 /d00jYEVjvfMGBj0byknRm2+ItUdnIomhXbeGgvZ5IQ6wPOcZsYTxBSdU9rtJely3MKlm
	 IJpSuZs4QdSZ8zLEWqo0Jb/HdMc43ZCRJxuIqozBqZxHvel3PPMirk81Z4vF6x7hSX+LE
	 2U2S4Vs+eDjKJCXPcZjXHlgl1dco3Mb7OG1Jq8cY/Ygo7ydLPv+Q/4aKCny3uYKJDSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MOONsf9Q;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F021B606A31C;
	Mon, 30 Nov 2026 08:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F021B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MOONsf9Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796026668; x=1827562668;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=j9subV2x/GXWOaIPOdP4Uvpgrc0s9kwiBatwLBWYRhg=;
  b=MOONsf9Q1cu5Jufz6EjwCQ/CupawBg13mpTkw17ANKvwGZUNbBYhGkqM
   PaL8Ht/yhBltDJsFA3V98HdHW2fKqtEKizKerErIgvY6zBbcH5vbeA6S5
   k6qPYG6RxO2oZKhJJzLxUih3kA4b+yishx878hp0SH35EIDcVGakWjJUk
   jKTCMKTXRhd3CUhIfJI9qHgGamDwhLNqTm1xGmUg2UTfU3mx2pA5r4V/v
   jHiAejEDMBLqq9brVTfCcNvgtjFKKAqvAVQxyUYr8aLPN7q0EMwviXFZm
   7toelpScxFUEqo1I2Kka9zIHZaCKpuY4IxDVXQYhxEiZABEyfRqjNQwA2
   g==;
X-CSE-ConnectionGUID: ooGnWrD/SiuCajtp594lLg==
X-CSE-MsgGUID: jZEqgiGJRsuidq2eSpAWWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4753985"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4753985"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:17:47 -0800
X-CSE-ConnectionGUID: lrJ3kHHfTsSWxen7RdHgag==
X-CSE-MsgGUID: KLlbwp6DQU6OifzueV3prA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12776429"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.62])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:17:44 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 169AE11FBCC;
	Mon, 30 Nov 2026 10:17:52 +0200 (EET)
Date: Mon, 30 Nov 2026 10:17:52 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: robertijtsma@gmail.com
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>,
	Antoine Pichot <antoine.pichot@gmail.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] media: i2c: ov7251: software reset settle,
 autosuspend, and non-continuous clock
Message-ID: <aw0xMDuzpU0hHScM@kekkonen.localdomain>
References: <20261128-ov7251-strobe-ncont-v2-0-9428bbb6347e@gmail.com>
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
In-Reply-To: <20261128-ov7251-strobe-ncont-v2-0-9428bbb6347e@gmail.com>

Hi Robert,

On Sat, Nov 28, 2026 at 09:41:06PM +0100, Robert Ijtsma via B4 Relay wrote:
> This series adds three small fixes and Qualcomm SC8180X enablement
> changes for the OmniVision OV7251 sensor driver, rebased on top of
> Antoine Pichot's v3 OV7251 series [1]:
> 
> 1. Issue software reset (0x0103 = 0x01) explicitly in
>    ov7251_set_power_on() and wait 5-10 ms before writing
>    ov7251_global_init_setting[] so the sensor settles before the common
>    register block is programmed.
> 2. Use pm_runtime_put_autosuspend() in ov7251_s_ctrl() and
>    ov7251_s_stream() so the 1000 ms autosuspend window configured in
>    probe is actually honored across stream restarts (preserving the
>    common register state introduced in [1]).
> 3. Support V4L2_MBUS_CSI2_NONCONTINUOUS_CLOCK by setting
>    CLOCK_LANE_GATE (BIT(5)) in OV7251_MIPI_CTRL00 (0x4800) during
>    power-on when requested by the CSI-2 endpoint.

These seem fine. Can you also post a patch to add clock-noncontinuous
property to the sensor's DT bindings?

-- 
Regards,

Sakari Ailus
