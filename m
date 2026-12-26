Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310791;
	b=HrjESJ3GcbKLVISYDLL4UumhVdm3i0aNdeC12E0HNYYFXPqjm3hUkuRwCSJrRUo0m4nS
	 gmqLKlF7J5WT7h+LvZw541KdxlrVnlxzVC90PvOAjF9DKdqqcyZzG/Qbola/zddV94uXE
	 8zOOu6HmdkwU62ejirZ8XkafOQVm7o4oxQkJHz7WJERVZqwo3Txw69tb2ITNNMyfGpRzJ
	 UY9E9jnQzsUQAUp84p/ZnU067XjZAb3E2rIbbHlg+rYUMbttMiarGIN54yA7mn18gDQBO
	 G0jyVRMvrHYeqDMECrmY7DOt84U8xO3VfK7aOvDViwaN0H2xw1lUqHDTdsJM4/SNTUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310791;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=eeBAFwGX1e0FcRGgopc5kLPztg36h5PbuwwBFi684Uk=;
	b=oRFAmxDvMhc7wEK4U+UHN5Kg8CfyEt3uhnrGicGAm3MrLpdlZJufMjp9iGpasFXnIL/X
	 aS1aAYdNfvBtyScUH6gWpOV3M7v2Js3yCpe6GytKuoEvd2aaFdeW04THVW2zXQT7scOjx
	 xbJr8gEh0RxoA7fgrj7pB+P1h0LQ6JJJgtLhHoIlHC1TAgr1rgXspdaQ6th3Hgtz04C3R
	 izli/wZvkeXRVfdy1U3jmn/KQDIBCRKJcVD7Ou72jEuun3tmG7vnDQPMTDKJpI8MQ+It0
	 DJw4R6pnwbWDVtemjkU3rkUxXeeB8RgBjYUYe/wK+NQzb9csLQBasZmYfMwmjC0WcwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZDGSbuuK;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D842F606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 18:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D842F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZDGSbuuK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798310790; x=1829846790;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=eeBAFwGX1e0FcRGgopc5kLPztg36h5PbuwwBFi684Uk=;
  b=ZDGSbuuKWgGaCwL/7h/iqhSsWsNUFNoV8UrSle8M1WvBuYW1hs4gHTUw
   cE1Ekod9IuNBAAXif7EMzbt5Gfw88aBCuDGsRPy1Hizkt7NRi8L2XOqJ2
   w+CnrdVU/S1UP+tLNnl6Q4fMwnkA4JR+Mb6/7bC9WrgZILYqGTFAy+bzm
   8g9pCEtg03do1Yq0N/FUKGps3cup+ekTGXxGCA9hpWdXvr0hnjz4Qqmni
   xejtnl5aaSS9metLSYkj/ODpO2ZD8ZRsOA/mH9By7loySsU7jWk61vZ89
   kOpGOntY3pYaTSlX0zfcMAgGgWy/ILW8QbOW0R9me1AaO2BsZ205JXV1L
   w==;
X-CSE-ConnectionGUID: JDTb9WtGRtWU1RtTFREnog==
X-CSE-MsgGUID: wSlc7uKeTz2PRrD1f4FKJg==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7277447"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7277447"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 10:46:29 -0800
X-CSE-ConnectionGUID: FSBeiE3VRbK7M8XLdgUbOg==
X-CSE-MsgGUID: kWYa+60UQmG+oOo4FOMLwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="19781938"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 26 Dec 2026 10:46:28 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhWmf-0000000033T-3AqL;
	Sat, 26 Dec 2026 18:46:25 +0000
Date: Sat, 26 Dec 2026 19:46:10 +0100
From: kernel test robot <lkp@intel.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-media@vger.kernel.org,
	Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH 5/5] media: ov2740: Convert to use v4l2-ml-sensor helpers
Message-ID: <20261226193746.fOo8jiBt-lkp@intel.com>
References: <20261226114140.45586-6-johannes.goede@oss.qualcomm.com>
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
In-Reply-To: <20261226114140.45586-6-johannes.goede@oss.qualcomm.com>

Hi Hans,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 36a892d0dc65d9e8720dba821643dd267079a54e]

url:    https://github.com/intel-lab-lkp/linux/commits/Hans-de-Goede/v4l2-Add-v4l2-mode-list-sensor-helper/20261226-124136
base:   36a892d0dc65d9e8720dba821643dd267079a54e
patch link:    https://lore.kernel.org/r/20261226114140.45586-6-johannes.goede%40oss.qualcomm.com
patch subject: [PATCH 5/5] media: ov2740: Convert to use v4l2-ml-sensor helpers
config: csky-randconfig-2001-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226193746.fOo8jiBt-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226193746.fOo8jiBt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261226193746.fOo8jiBt-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/media/v4l2-core/v4l2-ml-sensor.c:815:12: warning: 'v4l2_ml_sensor_power_down' defined but not used [-Wunused-function]
     815 | static int v4l2_ml_sensor_power_down(struct device *dev)
         |            ^~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/media/v4l2-core/v4l2-ml-sensor.c:776:12: warning: 'v4l2_ml_sensor_power_up' defined but not used [-Wunused-function]
     776 | static int v4l2_ml_sensor_power_up(struct device *dev)
         |            ^~~~~~~~~~~~~~~~~~~~~~~


vim +/v4l2_ml_sensor_power_down +815 drivers/media/v4l2-core/v4l2-ml-sensor.c

e0f1aae1f86d448 Hans de Goede 2026-12-26  775  
e0f1aae1f86d448 Hans de Goede 2026-12-26 @776  static int v4l2_ml_sensor_power_up(struct device *dev)
e0f1aae1f86d448 Hans de Goede 2026-12-26  777  {
e0f1aae1f86d448 Hans de Goede 2026-12-26  778  	struct v4l2_subdev *sd = dev_get_drvdata(dev);
e0f1aae1f86d448 Hans de Goede 2026-12-26  779  	struct v4l2_ml_sensor_data *mls = v4l2_ml_sensor_from_sd(sd);
e0f1aae1f86d448 Hans de Goede 2026-12-26  780  	const struct v4l2_ml_sensor_desc *desc = mls->desc;
e0f1aae1f86d448 Hans de Goede 2026-12-26  781  	int ret;
e0f1aae1f86d448 Hans de Goede 2026-12-26  782  
e0f1aae1f86d448 Hans de Goede 2026-12-26  783  	ret = clk_prepare_enable(mls->clk);
e0f1aae1f86d448 Hans de Goede 2026-12-26  784  	if (ret < 0) {
e0f1aae1f86d448 Hans de Goede 2026-12-26  785  		dev_err(dev, "error enabling clock: %d\n", ret);
e0f1aae1f86d448 Hans de Goede 2026-12-26  786  		return ret;
e0f1aae1f86d448 Hans de Goede 2026-12-26  787  	}
e0f1aae1f86d448 Hans de Goede 2026-12-26  788  
e0f1aae1f86d448 Hans de Goede 2026-12-26  789  	ret = regulator_bulk_enable(desc->supply_names_count, mls->supplies);
e0f1aae1f86d448 Hans de Goede 2026-12-26  790  	if (ret < 0) {
e0f1aae1f86d448 Hans de Goede 2026-12-26  791  		dev_err(dev, "failed to enable regulators: %d", ret);
e0f1aae1f86d448 Hans de Goede 2026-12-26  792  		clk_disable_unprepare(mls->clk);
e0f1aae1f86d448 Hans de Goede 2026-12-26  793  		return ret;
e0f1aae1f86d448 Hans de Goede 2026-12-26  794  	}
e0f1aae1f86d448 Hans de Goede 2026-12-26  795  
e0f1aae1f86d448 Hans de Goede 2026-12-26  796  	fsleep(desc->pre_poweron_delay_us);
e0f1aae1f86d448 Hans de Goede 2026-12-26  797  
e0f1aae1f86d448 Hans de Goede 2026-12-26  798  	if (!(desc->flags & V4L2_ML_SENSOR_FL_SET_POWERDOWN_AFTER_RESET)) {
e0f1aae1f86d448 Hans de Goede 2026-12-26  799  		gpiod_set_value_cansleep(mls->powerdown, 0);
e0f1aae1f86d448 Hans de Goede 2026-12-26  800  		fsleep(desc->powerdown_reset_delay_us);
e0f1aae1f86d448 Hans de Goede 2026-12-26  801  	}
e0f1aae1f86d448 Hans de Goede 2026-12-26  802  
e0f1aae1f86d448 Hans de Goede 2026-12-26  803  	gpiod_set_value_cansleep(mls->reset, 0);
e0f1aae1f86d448 Hans de Goede 2026-12-26  804  
e0f1aae1f86d448 Hans de Goede 2026-12-26  805  	if (desc->flags & V4L2_ML_SENSOR_FL_SET_POWERDOWN_AFTER_RESET) {
e0f1aae1f86d448 Hans de Goede 2026-12-26  806  		fsleep(desc->powerdown_reset_delay_us);
e0f1aae1f86d448 Hans de Goede 2026-12-26  807  		gpiod_set_value_cansleep(mls->powerdown, 0);
e0f1aae1f86d448 Hans de Goede 2026-12-26  808  	}
e0f1aae1f86d448 Hans de Goede 2026-12-26  809  
e0f1aae1f86d448 Hans de Goede 2026-12-26  810  	fsleep(desc->poweron_delay_us);
e0f1aae1f86d448 Hans de Goede 2026-12-26  811  
e0f1aae1f86d448 Hans de Goede 2026-12-26  812  	return 0;
e0f1aae1f86d448 Hans de Goede 2026-12-26  813  }
e0f1aae1f86d448 Hans de Goede 2026-12-26  814  
e0f1aae1f86d448 Hans de Goede 2026-12-26 @815  static int v4l2_ml_sensor_power_down(struct device *dev)
e0f1aae1f86d448 Hans de Goede 2026-12-26  816  {
e0f1aae1f86d448 Hans de Goede 2026-12-26  817  	struct v4l2_subdev *sd = dev_get_drvdata(dev);
e0f1aae1f86d448 Hans de Goede 2026-12-26  818  	struct v4l2_ml_sensor_data *mls = v4l2_ml_sensor_from_sd(sd);
e0f1aae1f86d448 Hans de Goede 2026-12-26  819  
e0f1aae1f86d448 Hans de Goede 2026-12-26  820  	gpiod_set_value_cansleep(mls->reset, 1);
e0f1aae1f86d448 Hans de Goede 2026-12-26  821  	gpiod_set_value_cansleep(mls->powerdown, 1);
e0f1aae1f86d448 Hans de Goede 2026-12-26  822  	regulator_bulk_disable(mls->desc->supply_names_count, mls->supplies);
e0f1aae1f86d448 Hans de Goede 2026-12-26  823  	clk_disable_unprepare(mls->clk);
e0f1aae1f86d448 Hans de Goede 2026-12-26  824  
e0f1aae1f86d448 Hans de Goede 2026-12-26  825  	return 0;
e0f1aae1f86d448 Hans de Goede 2026-12-26  826  }
e0f1aae1f86d448 Hans de Goede 2026-12-26  827  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
