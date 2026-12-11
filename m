Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984531;
	b=4/g2b3bZAg6pujzcBuhsI7gyAXS35cfuwYXuQBLnRnss6rn5ESUo8fO0IztEPDRLXX/8
	 B3ArGjorS3LHNVbnllqjKT4SFKrPwL8WsPa5VZnE6qKV23nBPXuiSpEEuUMRrvX/PaA5p
	 B/Ci5Khgf82d7vYkEKkj0LjjhM9BRBcLuwM5tlsgCpXUwVSb32PpX4Da/emf5m27efVRA
	 TG+TUcybAjQUT+3fwGJfCZbZ91wMmPWcRn0ruVkgtvnQbhO4vzfNSZAAK8yUOhWCsqWMF
	 9rn74L0SvXnMoBHpjTXkQ7u95PDXwL5bgbzRQXjUD6T4sOoPiD2zl/P7ewA1T0D2IiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984531;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3rX1NCeWdLEtpaXs0SiOvzCTu2DybkSfc9DfJcytthY=;
	b=QtlNxkyEXEaPETFfRKKjJrloBGr0abS1+5cT61rqVfPvthmxjzbIB2WQz+p2p7VawXR0
	 iunKSwRHRm9UEgsA852mavaD9FBvgXA4l3PJSw4254aBSaLPUgEaB7OHywvLUqMSoZ4wV
	 kU0KXPuXSgWs7agwNf9I4xKuRH5jLgccWgZo4CPrqdMkU38YUSOJNmLSdHr2CdBROJNln
	 i42WeNxB8xJIM62yE+63kMGr5uYSa4O410LwH+QhzG7pC+Ss771iAHTHMUkDUxKg9SGY5
	 8JLyNmvkqtEeHB2T3ggfz1mSFF91GkA9oEdA+XO1mBJ08KcFh2EASp4d/MkyBHEhfQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cr91Ui75;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2655606A327;
	Fri, 11 Dec 2026 10:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2655606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cr91Ui75
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796984531; x=1828520531;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3rX1NCeWdLEtpaXs0SiOvzCTu2DybkSfc9DfJcytthY=;
  b=cr91Ui75qe6+XudnVOUeDLjSIbhszEeawsEmq+ku3GUaa2TfVFoaw9XJ
   TBW4vPWaruvB7e4jPrdnp9J7K2bCFxESGL4WOYToY3lqQGHs5brQ6HL4J
   qnyMlI7C4o2Vn19gPJouUZBBFSJBLYfpa/Lx8Uq6oOdzvpqIr1w/HSnbl
   G5eZb4gxI0wfoDTQXUetZPkgFIIgChF4BGXUbT3rDkVT0usx5YVUYKSxg
   8o2DKq/6CsxdDZKOdWhUS+Y13kPHuBfwGmA4bNkbT1yoi5XvCFlZkiom0
   BXYKRRvpRfrTT/xJzQcloE9RWYV3BNDKe2ksVkk9mvp/wuUhUysPL1bi8
   w==;
X-CSE-ConnectionGUID: 6JfmvglXSV6SYoNQkYbbaA==
X-CSE-MsgGUID: LBVd02vmQ9Wmu0sZil6PRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5892272"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5892272"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 02:22:08 -0800
X-CSE-ConnectionGUID: gqOZ0UtjQaS9oKaoqrTAug==
X-CSE-MsgGUID: gvaKb7FsS/GfxBuKTPO5BQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15839938"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 11 Dec 2026 02:22:03 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbxlI-0000000090Z-3Y9S;
	Fri, 11 Dec 2026 10:22:00 +0000
Date: Fri, 11 Dec 2026 18:21:30 +0800
From: kernel test robot <lkp@intel.com>
To: Justin Yeh <justin.yeh@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-media@vger.kernel.org,
	Fish Wu <fish.wu@mediatek.com>, Bo Kong <bo.kong@mediatek.com>,
	Project_Global_Chrome_Upstream_Group@mediatek.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Justin Yeh <justin.yeh@mediatek.com>
Subject: Re: [PATCH v7 4/5] media: platform: mediatek: Add MT8188 AIE facial
 landmark support
Message-ID: <20261211180548.flcRjBK0-lkp@intel.com>
References: <20261209130227.1089985-5-justin.yeh@mediatek.com>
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
In-Reply-To: <20261209130227.1089985-5-justin.yeh@mediatek.com>

Hi Justin,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 9506959bd8b31926e29de94eb4edadf4ff2b1653]

url:    https://github.com/intel-lab-lkp/linux/commits/Justin-Yeh/dt-bindings-media-mediatek-Add-MT8188-AIE/20261209-210203
base:   9506959bd8b31926e29de94eb4edadf4ff2b1653
patch link:    https://lore.kernel.org/r/20261209130227.1089985-5-justin.yeh%40mediatek.com
patch subject: [PATCH v7 4/5] media: platform: mediatek: Add MT8188 AIE facial landmark support
config: sh-allyesconfig (https://download.01.org/0day-ci/archive/20261211/20261211180548.flcRjBK0-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211180548.flcRjBK0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211180548.flcRjBK0-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/media/platform/mediatek/aie/mtk_aie_drv.c: In function 'aie_get_fld_result':
>> drivers/media/platform/mediatek/aie/mtk_aie_drv.c:3581:1: warning: the frame size of 1692 bytes is larger than 1280 bytes [-Wframe-larger-than=]
    3581 | }
         | ^


vim +3581 drivers/media/platform/mediatek/aie/mtk_aie_drv.c

  3547	
  3548	void aie_get_fld_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
  3549				struct v4l2_mtk_aie_result *res)
  3550	{
  3551		int i = 0, j = 0;
  3552		u16 *out_parsing = NULL;
  3553		u8 fld_rlt[FLD_MAX_FRAME][FLD_OUTPUT_SIZE];
  3554	
  3555		memcpy(fld_rlt, fd->fld_para->fld_output_va, sizeof(fld_rlt));
  3556	
  3557		for (j = 0; j < aie_cfg->fld_face_num; j++) {
  3558			out_parsing = (unsigned short *)&fld_rlt[j][0];
  3559			for (i = 0; i < FLD_CUR_LANDMARK; i++) {
  3560				res->fld[j].landmark[i].x = *out_parsing;
  3561				res->fld[j].landmark[i].y =
  3562					*(out_parsing + 1);
  3563	
  3564				if (i % 2)
  3565					out_parsing = out_parsing + 6;
  3566				else
  3567					out_parsing = out_parsing + 2;
  3568			}
  3569			out_parsing = (unsigned short *)&fld_rlt[j][0];
  3570			if (FLD_CUR_LANDMARK % 2)
  3571				out_parsing =
  3572					out_parsing + ((FLD_CUR_LANDMARK + 1) / 2) * 8;
  3573			else
  3574				out_parsing = out_parsing + (FLD_CUR_LANDMARK / 2) * 8;
  3575	
  3576			res->fld[j].rop = *out_parsing;
  3577			res->fld[j].rip = *(out_parsing + 1);
  3578			res->fld[j].confidence = *(out_parsing + 2);
  3579			res->fld[j].blink_score = *(out_parsing + 3);
  3580		}
> 3581	}

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
