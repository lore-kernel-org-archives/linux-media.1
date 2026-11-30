Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046415;
	b=bzOAuJY9Zu3NMTtg5MBe5QVyCksr48o92xym8oI+dMxvsDYIcuB0sCTIhKR73NEXFVNg
	 e+Or3S6Zj72RGdgflXLe/vsPx1qefuKBnZgOcz/BdBRmulus0I7wlTDD0cqfvdDU1bvu0
	 7MljbrCItTCU/CcYQft6z7wsTszzC1qYbliIzQFwItt2NwO/sXxoDGoHa0iMW7HbwESAb
	 S+E154ZTdXxal+UbVCXUMwqeEzCQp5J/mO/AY16AdYXOzLF4pRjKIGhPhwt1j5bhH+MiU
	 wfN/XMpVvYBkTFQr5OtPgJAUPrZrwBe/WL16/sC6SB05MDU9YmMhGcpIiTvhqM2WJcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046415;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=JbVF3BT6qO8uzoXFgGUBpTdNznSXHu+u/mUb0HlCTcY=;
	b=IVxtP77VgQ4XTVonqqYvi4K+MMzdGbXwq03zOzgsIKIC6vv4ipaOnYte/FuBnfkvwAf2
	 RydkV8//i8HXCLhQ7A0jXDGk8qWFgOeKlpN4sGLhLRidQ5uKr1UJJB5ImLmZ6DANtQ8dM
	 U2Z3qiv0szo4VtTq0QVG/8xvD8IHcuCltalccly/If3bCKfToortJ6EShDZZ6VJJxT9Xp
	 +toibJu9D0pwxaog/2ZI3pCZMHPe1ljvfflmVjGABOtLcB4aeYOS2WQXQccUtYZiiSVdZ
	 SOhsUwte5Hac/xxcRpFeGr8njJy17nbqyF+bba9jaPhRvAlF/eqHOdQtuD+JcOmbslg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jBQNEUXt;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD8B606A680;
	Mon, 30 Nov 2026 13:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD8B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jBQNEUXt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796046415; x=1827582415;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=JbVF3BT6qO8uzoXFgGUBpTdNznSXHu+u/mUb0HlCTcY=;
  b=jBQNEUXtrK2O5jQiLXNF9jaRcPlmJf9FF0jyk16gRLcy2QZZMlE5oVYF
   cHFgP4LQdPbjFcyGvNSVO6Z6qB2zpFRd5Qegyq1bU3FL5mEMvFEuF4oxk
   KMMfVzBED+4aZnalJbB9ctr6197HFoZp31PJa1tj6BHyUAR/MLyjoa9XE
   g1BCYkcf1yr/e/5kDK4ZSLkXMR8U/EeZxuqUjQpQDAFAIwb1eo8Y6fZ1i
   IBGEHyG1xjoWF0YxX1924QkoGh+bBZ3r18LMslVSKVdytDN5CJ/UavsFU
   z4NfAvlDGMLct2Q+sbUWLlNw1XAl91MwDlT697RrKM+V86rpoB1FYaxId
   g==;
X-CSE-ConnectionGUID: CcE4o+DvRGWhIQboIU8DSg==
X-CSE-MsgGUID: /7havDexTHqbwMbPwsYtBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4726946"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4726946"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:46:54 -0800
X-CSE-ConnectionGUID: 80kV3xRARamVqQxPpzojZA==
X-CSE-MsgGUID: z2zxk61kSWq61CVfcl/j9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14695465"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:46:52 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id 296B4123268;
	Mon, 30 Nov 2026 15:46:49 +0200 (EET)
Date: Mon, 30 Nov 2026 15:46:49 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Antti Laakso <antti.laakso@linux.intel.com>,
	Sarang Sapre <sarang.sapre@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>,
	Manik Bajpai <manik.bajpai@intel.com>,
	Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] media: ipu6: use-after-free in v4l2_release() after
 unbinding intel_ipu6_isys
Message-ID: <aw1-SbVhPQW-eVlh@kekkonen.localdomain>
References: <abcc474a-bd58-45da-8551-d7925ca18d52@molgen.mpg.de>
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
In-Reply-To: <abcc474a-bd58-45da-8551-d7925ca18d52@molgen.mpg.de>

Hi Paul,

On Mon, Nov 30, 2026 at 02:04:11PM +0100, Paul Menzel wrote:
> Dear Sakari, dear Antti,
> 
> 
> On a Dell XPS 9315 (Alder Lake, IPU6 8086:465d, BIOS 1.26.0), unbinding
> intel_ipu6_isys while a video or subdevice node is open and then closing
> that node accesses freed memory. With Debian’s 7.3.5 this hung the

Unfortunately you can't do that at the moment. You'll have to drop all file
handles to the device nodes related to the media device complex if you want
to unbind related devices (relatively) safely.

-- 
Regards,

Sakari Ailus
