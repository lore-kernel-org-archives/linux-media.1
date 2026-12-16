Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416894;
	b=ZsYjs7SZaTg9SAnvbX04TnICKCzyVpgF3eI4DlrgJlFYfiwAEMv+nroL5DwSx0tdO50J
	 rf0+fVFQ06WGJz289IAQ/VhKWbY2jN5T+LAV0DgUcTwiVNWUQ62RQ8R+nC/w8ks+Rr0S7
	 LZpZmWTQ9dohT8+h5UKICBYGQEAqYTAjSejde0Wadk88mUbFHTlVTr0yJSLlG6AFz16xD
	 K5ILzrzQSR4zyObvezLHQUO17EHCTHFKuzk4RsqyHs+16uljX+bCOCpq0aBhAt26VVamN
	 7v+T0jAAZgK1shWLg9tNa8/bvJNjMf30fBZXNPEnrIjMzhL+WawUv9UY3NkO+uw7AlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416894;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=RW+obCj/ZktDNF/vEHW2rvFCtuZL3iQT1Z4tPIIeaN0=;
	b=s6koi1SJUlxXRYBbeWAGUU2/ijzAv/ZeiFV2SKKS1oGW1qqAo7nE90snef6tR8SIQo8o
	 9MwQsuNNyF7yzKvimBUfJF3P3gipCz5cC0sq1hUns6daE2pxF7JVUxvPAyMJzx7M6sQT4
	 0oRAmUXIVoxmX9Y+twqzbN8TMMZ9Xyo1zUeocqLK9Y8w8NV/buMDvilw51YoGFCIZoyb8
	 adcRxp8TTlQ0veg2p9ohpeLfiHNJmmQOiIUCo03C8m95kjzBGiOShbXSm9UD0GL98024C
	 JFQoMDeuWwt7jqStu1+/lUgEBo0foLiv+EtzQWvJL2KsXr/VFjLyD99sRZKfL0P8N0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IYHS0MTL;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5858606A321;
	Wed, 16 Dec 2026 10:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5858606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IYHS0MTL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797416894; x=1828952894;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=gMJ3BzCdYA2Qk7KpP6LKmgEWc7rOCT49dp+Qulhqayo=;
  b=IYHS0MTLWDHrD01UJ6YLXYmv0AkZtabSNNGYbWsAkDF1ctMg540ykeGH
   /XB9l5FwhqTAXWj/KrcAsCzcemrHo2ttZunV9cWgeJSzuK/uIAKRZEn9D
   GeV7Y9BrvPwvmTujKBOAQro219U7aJ+rDGIYUqjt1G5AMZolYmJdW1zBe
   anHdrkA3oMzLYPy2ojrD/ort5fXr8VLvq5eUsetMuNnKXmjOs9CjIAkyw
   qZmsNTCZhwyyOC+lkR92MuH/Sh9GNDY2m8wTj/6ZeTbssiBDBeEUR0rQG
   d/tN9ih/3z7X2z04BUQ6oPt9IUt214wC6CYUr8lgw+tKkTo/KKjkc+20W
   g==;
X-CSE-ConnectionGUID: YQO72RAqRHqGyVzL1CuktQ==
X-CSE-MsgGUID: IItZhYyRQn+fQxg421QCyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="152801"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="152801"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:28:13 -0800
X-CSE-ConnectionGUID: gAiokArIQvq0y6KAx/KTxg==
X-CSE-MsgGUID: kRfku7h+RU+MVbEx3CaCfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17419921"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.238])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:28:11 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id 739351205E3;
	Wed, 16 Dec 2026 12:28:08 +0200 (EET)
Date: Wed, 16 Dec 2026 12:28:08 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>
Cc: Edvinas =?utf-8?Q?=C5=A0ulcas?= <edvinas.sulcas@gmail.com>,
	Pierre PINON <pierre@pinon1.fr>,
	Jason Chen <jason.z.chen@intel.com>, Jimmy Su <jimmy.su@intel.com>,
	linux-media@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] media: i2c: ov08x40: Do not expose the broken
 1928x1088 binned mode
Message-ID: <ayJnuFwzu5ndJk0Y@kekkonen.localdomain>
References: <c09eb409-a7df-4d9e-8a18-944382a6cf0f@pinon1.fr>
 <20261017132953.45183-1-edvinas.sulcas@gmail.com>
 <24f42252-43ee-429b-a70f-e13ecade1545@kernel.org>
 <25a83b1f-e615-4dcf-bcf0-4e49e3d00e6b@kernel.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <25a83b1f-e615-4dcf-bcf0-4e49e3d00e6b@kernel.org>

Hi Hans,

On Sun, Dec 06, 2026 at 11:24:20AM +0100, Hans de Goede wrote:
> Hi All,
> On 30-Nov-26 15:15, Hans de Goede wrote:
> > Hi,
> > 
> > On 17-Oct-26 15:29, Edvinas Šulcas wrote:
> >> Hi,
> >>
> >> I can confirm this on a second CVS machine, and I think the data
> >> supports what Jimmy wrote about CVS and Sakari's suggestion to deal
> >> with it on the CVS side.
> >>
> >> Machine: Dell XPS 14 DA14260 (Panther Lake), OV08X40 (OVTI08F4) behind
> >> the CVS chip (ACPI INTC10E1, USB 06cb:0701), 2 data lanes. Ubuntu
> >> 7.0.0-38-generic with the in-tree intel_ipu7 and ov08x40 (the latter
> >> built out of tree from v7.0 for the tests), intel_cvs from
> >> intel/vision-drivers at 845d6f8.
> >>
> >> - 1928x1088 (2 lanes, 749 MHz link frequency): the kernel logs "error
> >>   group 3 code 18 details [0 0]" about twice per frame, which is
> >>   INSYS_MSG_ERR_CAPTURE_HW_ERR_BAD_FRAME_DIM as Pierre found. A raw
> >>   dump with libcamera's raw stream (stride 3904 bytes) has data only in
> >>   line 0 (samples 42-90); the other 1087 lines are entirely 0xffff.
> >>   Pierre saw the first and the last line; my buffer has 1088 lines, so
> >>   a 1089th line would not fit. In the 3856x2176 mode all 2176 lines
> >>   carry data and there are no errors.
> >>
> >> - It does not depend on the extra registers of the binned list. That
> >>   list writes about 110 registers the 3856x2176 list never touches
> >>   (0x3a1a-0x3b06, 0x4911-0x497f, 0x49e0-0x49f1) and differs in 0x4501,
> >>   0x4542, 0x3894 and 0x5000/0x5001. With a debug parameter that drops
> >>   each group alone, all of them, and with 0x4501/0x4542 forced to the
> >>   full-mode values, 20 captured frames at 1280x720 gave the same number
> >>   of errors (43 or 44) in every case. That fits Jimmy's description
> >>   that CVS only handles 1928x1088 as sHDR while the driver programs it
> >>   as linear: changing details of the linear programming does not help.
> >>
> >> - It is not CPU frequency either (all CPUs at 4.3 GHz instead of
> >>   400 MHz while capturing, the idea from libcamera issue #328): same
> >>   errors.
> >>
> >> - Pierre's patches 1/2 and 2/2 applied to ov08x40.c from v7.0 (2/2 with
> >>   fuzz 1) work here: 640x480, 1280x720, 1920x1080 and 3840x2160 all run
> >>   at 28.6 fps with zero ISYS errors, and libcamera no longer complains
> >>   about the missing crop rectangles. I have been using it in video
> >>   calls. For patch 2/2 as posted:
> >>
> >>   Tested-by: Edvinas Šulcas <edvinas.sulcas@gmail.com>
> >>
> >> Oleg's report that the mode streams fine on a Yoga Slim 7x without a
> >> vision chip in between points the same way: the mode itself works, it
> >> is the combination with CVS that does not. Hiding it unconditionally
> >> would take a working mode away from boards without CVS. So I think the
> >> better place is on the CVS side, as Sakari suggested: either only make
> >> the mode unavailable when the sensor is behind CVS (for example the
> >> CVS driver restricting the sizes a sensor may use), or program the
> >> sHDR variant of 1928x1088 for that case, which I cannot do without
> >> documentation of the sensor's sHDR setup. Until one of these exists,
> >> 2/2 is a fine workaround for the affected machines.
> >>
> >> I can test patches or run experiments on this machine, for example
> >> logging the ISYS CSI-2 frame/line counts with dyndbg, or trying a
> >> larger minimum size from the CVS driver. I can also send the lsusb
> >> output if useful.
> > 
> > So it looks like this is not going anywhere (wrt finding a solution
> > for this) and in the mean time more and more x86 laptop users are
> > being bitten by this, see .e.g:
> > 
> > https://bugzilla.redhat.com/show_bug.cgi?id=2415297
> > 
> > At this point I think it would be best to disable the non max-resolution
> > modes but on x86_64 only.
> > 
> > So basically wrap the lower-res/binned modes in a:
> > 
> > #ifndef CONFIG_X86
> > #endif
> > 
> > pair with a short comment explaining te problem + a link to this kernel
> > thread.
> > 
> > This then would need to be done with both the hi556 and ov08x40 drivers,
> > since there are bug reports for both not working when a binned mode is
> > selected on some x86_64 devices.
> > 
> > Doing this might cause problems for the out of tree proprietary IPU6 psys
> > support, but with that being out of tree I consider that not a problem,
> > while the current status quo is hurting mainline kernel users.
> > 
> > Sakari would wrapping #ifndef CONFIG_X86 .. #endif around the trouble-
> > some modes be an acceptable solution to you ?
> 
> Sakari, it has now also been (re)confirmed that the binned modes on
> hi556 also are broken on some IPU6 laptops from HP, see:
> 
> https://github.com/intel/ipu6-drivers/issues/202#issuecomment-7440464235
> 
> These are the same HP models which need the long handshake GPIO
> delays. I suspect these have an ivsc / cvs Intel chip with only
> the handshake GPIO connected (or at least only that GPIO described
> in ACPI). So that this is the same issue. But here a fix at the ivcs
> driver level cannot work since the ivcs is not described in the ACPI
> tables.
> 
> Which brings me back to my suggestion to just disable binned modes with
> #ifndef CONFIG_X86 ... #endif on some sensor drivers. For the HP case
> this is the only way how I see we can fix this.

I'm more than a bit reluctant to just disable these modes on x86 -- I don't
know if they're being used by someone on platforms without CVS, ChromeOS
systems in particular. Also AMD will presumably use these drivers rather
soon. Still, at the same time, it is likely quite a few people are
adversely affected by having them at the same time.

My suspicion is the CVS/CVF might require a fixed image size, depending on
the camera sensor attached.

The ipu-bridge could create a dummy-CVS device that still sits on the
pipeline, and after all I think it's worth having it: it very much affects
how the pipeline works (or rather doesn't)...

I wrote a few patches to restrict the size on CVS (the exact limitations
are a bit murky to me so I just have a size a little bigger than what the
binned mode of ov08x40 has) and libcamera already works with that. If we
need to, we can make it specific to the sensor / CVS implementation.

-- 
Kind regards,

Sakari Ailus
