Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276480;
	b=ujv1B+UJvsvIrewymAe1qn4bKEm+ymHf74jiEQita1rzeTbW3M1aYOkjci4fUvc3CsyI
	 SocxB+m1N2xycCM3zmkCXJMAg/JBg6h6q/3smwynV5OdXMM0wL1SF8XzxZWOPUH6iis0G
	 dqqA5X0ZuBYnO/sfyfdEpVVV+c3P1a1ndVPeHM3ZdN+tFNllDZHewLmQ/D9CLu9kBddH7
	 aIZvT5Ix8siGaNRj87/YFzFRYtzM0zSnx4qUc9TnXgmpbVQNemLR9r3PlfCIBdHVRgdu7
	 +vrQj3AZfFondH7SPPAEl7CT7lBRlxeFktjtgLedt2H8W/dn68B35xlbCIBquI8H8/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276480;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=jELZLYQS43g3UwjUx5N+trI7upKPChmXr4y/lzT9y74=;
	b=4mBJx8GmiXBcPikm97/Le1RVXzPmXmqPrK/eLnjMGb8VWSXVErVSomjMuCrkm90aLaYi
	 q6Tiv+w7g3SxGAtXdN6DpevJcecJcylKTyPKBdXMnSCF+fb6jDjX7c6niLxhHqw540h8n
	 MFCxkCxyaadOJ85UEbabGL+OlZ9g772KZ3RmErrekOlRsnip2xIZRMaLrPxtk0Ac1nyeH
	 i+Tw5OvvKfFDVIrrAO4HVq8s2dzzF3+jok1J5aJkv6FH4mNyxn7rHCaAFhqp4Ku+beWB+
	 JP5jlPsTBPQHdir/gHm/+vonELPpwRGfn8ZcJbFfJl7LKadSCi454Yq0bqjfupEFKRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C10Q2iC3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87281606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 19:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87281606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C10Q2iC3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276479; x=1828812479;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=jELZLYQS43g3UwjUx5N+trI7upKPChmXr4y/lzT9y74=;
  b=C10Q2iC3XGscTt8NdMOk6KUFx6MB9mq1qda2e8FSrKArzJY4kVjlo8Go
   vFGWaVVfdvrUDlHlKgbYaPWdRuGY4RdrPq2wOh1OvVLtffEayiXEEOsuM
   lgk2cBTTHTLzFreE0fxniS9/MsXZfQ/F8T1VQXqn4JzRiGTrbGpro8X69
   uT+h7ZFDl8nvHlksGWdQmjJFFfhIWQv9aTVGgAcsLKx7FXDKGiTogeWJw
   as/lcOUqTYVrA5r+/qqjdM7SRliz/eBWSmG9eRMD+ARcum140VPX9/khY
   KPON5zNMgQR5qVjhSeReZuwbMPPW9/C0wXMgqGpTNgpIcwFVXDHMJwWOU
   A==;
X-CSE-ConnectionGUID: 2kcWJVQfTgCFul/ieEgn5w==
X-CSE-MsgGUID: FjUe3/xiSeaT7tJQKyX0NA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6333593"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6333593"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:27:58 -0800
X-CSE-ConnectionGUID: 3u32tPx3R6ixI8IidvvJoA==
X-CSE-MsgGUID: 8H8r4p+SSdS/LfQc0N3ueQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16542254"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:27:59 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 11:27:58 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 11:27:58 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.54) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 11:27:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C5C8uzSco8mmxstz/djyN738gNhKY4hAsd9tipfez7zmGpS7awEliH1Mw6CkYi6PUpIO24/NoJ78Ncz8hJFcaasxLSybmpOT44l0g/5+qGI5hlS18rAJmYjJSjszUk7R4I3r+rhIEVzZ7tkgXvsuLlBklY575VIe6uZHAiIbVl8Pw6JR7xH37zO2mI3pWRdfPMVj4dMbRU1z4MhnkAlgCZL2mKGX0/bPi0BJPnlX+qjyp7YEjN3bT6GNO4Azm+WdVeh3Ek8lCI8Xts5ugfZ9YKjLWSKQmbcDGutRn4EFqEkKBl1dBWZatq4NiGmInul3z9k5hIsl9nEUbHojBLCV5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jELZLYQS43g3UwjUx5N+trI7upKPChmXr4y/lzT9y74=;
 b=U3oO2HzcPF4fyWZ3I8E7xUZB/t9VZmRiPwWRpVQwi1YXtyAnWRpqLZOVlWGC3bttX1T8ktnIeYv1jTRhRlnhlBc1crWxEzA1NV7sDZXvkDlY4tDtEGW2tP9KhENQVzmtGTx3poqypwPRaxrlNFW/VXXI6BC4Udw6zBXa1v7l5t+kjmPz9qMaHe3ixlQc5xcIjRxpA7V9aNAUI7jwavoEdb1KUQh8o15m/o20bpq1+kEZfEh47lwdLYvisGnnh6AjvZTXYAvFi9+cHPy/E0kSlnVEedhuJbR9laOjYRZYVPmn2mhv2tRyyuuBXpU/3Hqx8vR5QrILR4X3UHpHcdvnBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH9PR11MB459651.namprd11.prod.outlook.com
 (2603:10b6:510:413::16) by CYYPR11MB8385.namprd11.prod.outlook.com
 (2603:10b6:930:c1::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 19:27:56 +0000
Received: from PH9PR11MB459651.namprd11.prod.outlook.com
 ([fe80::3ddb:26b4:c19b:45a9]) by PH9PR11MB459651.namprd11.prod.outlook.com
 ([fe80::3ddb:26b4:c19b:45a9%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 19:27:55 +0000
Message-ID: <d5e76a9a-e691-4a21-adb1-3076f4004c73@intel.com>
Date: Mon, 14 Dec 2026 11:27:54 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] media: cvs: Drop IPU7 PCI ID table
To: Sakari Ailus <sakari.ailus@linux.intel.com>, <linux-media@vger.kernel.org>
CC: Antti Laakso <antti.laakso@linux.intel.com>
References: <20261211104710.427284-1-sakari.ailus@linux.intel.com>
Content-Language: en-US
From: "Vadillo, Miguel" <miguel.vadillo@intel.com>
In-Reply-To: <20261211104710.427284-1-sakari.ailus@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0141.namprd04.prod.outlook.com
 (2603:10b6:303:84::26) To PH9PR11MB459651.namprd11.prod.outlook.com
 (2603:10b6:510:413::16)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH9PR11MB459651:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: 5cc2f6f4-00c2-4e25-248d-08df5a185aaf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: vqoxRG9z3fRUZJv3v+Oh9USegwHSocAyCAU9ako2fLuUFQNftjTut54BnRNDNoIkk+GolEgMIkc/OSilEoHNVIo7xhZLUTizEqxN0sFmxa4Ok85RhSAMbg9+Xt9aB/E3Tok+lV8pZo4dKYUoxLOyBhVO+RS6VOkXA1pqhWYje/oMs15upFxbFc+5nZI9QFzdTaCRm51dSo7sgqrfyY8yhusfkTF4ci9YXPNcYwgyKQ0AIUdsNrFGtrngdW/3WPo3LTMsAd16EWTRtjroWUJS9+oZI+1MmKYBidrBdCuqdordNOZ+iUC78wfrnQRfMc20BNNAnMY+XH1I25II4EM5JiZWXf/F6DdaHlv3CNdiA8IVjvwA0fSWFZ/jJsXSI3RI2KRJX1FOxb1hKBTRlekK+SigWu1IPeluk7wQCo9EGGmgn/wxTGwDtIgUAbRQ+YpSWPMftg2x0a5lJ2lIwrxzL4u0pRo8b6oYXh+s0LBV4lj+WNWSz4lQGgaSZKnoyy7904VSmSI4TacANe7NLLlVN2GFa5+PRZF3yjusyQ3ODh5ukIjdrctZWAuT2iktQvew7JWO2LV1jclIT5RaLjnmNI7zshragJiMbDyREkVW7TsakkJXGvEJJI8nNU2ho3Lgk3glYM6Tk1KXuM+A3gAXf246RdMD4eNagtKS456HTdc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH9PR11MB459651.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cW84Q1l0UHFRejFRcUVXOVhsSGpZZ2VWUElYelpNTXdkNU52Um9pMGIrOUx4?=
 =?utf-8?B?UG9SV1FiT25qZXZ2azluSDhRM0lIcCtSblJ6WGVGaWJwMnhROEZzb09yZWpR?=
 =?utf-8?B?RUdQOG1QZGhZcWFpakpPb0llamIwL21rL0VvS2tSRDlOaGtQQXdBdFRxZGpq?=
 =?utf-8?B?bUhIR0U3SWhrMFp2R0NZUGU0Z1lQVXZNVUw3dERhWXlpRkV6WmM5K3VveHVz?=
 =?utf-8?B?UWpVZ0h4VEJrWVhCY29zTlgxZDBraEpVOWJZMlRPbjJVQ3pRMGNBV1lQbGR5?=
 =?utf-8?B?dE9wTEplbDBqbTk3OUZmUmtvTFdBNWNHVjYyZWtOVS9JN1VTVThNSThnMWRm?=
 =?utf-8?B?VUlvekVieGhsak9LbWQ3bmZCY0Z3MXV1N1J2Z0t3Ymg2UTVsVGNwUFpKaElN?=
 =?utf-8?B?b2Ixb29vblYyZkRvOStPamVIME1LNHZGVnlRL0UraW54S25BVHdRbTR6MHFE?=
 =?utf-8?B?V1hpQlc2bDBXTnNkOGlzYWY4TUVFaVR5ZUlMSldKdjlLTHpuZU9NelBaYndm?=
 =?utf-8?B?VXRiQ1ZaWmt5QmpzbDU2L1VSOXU0QVBlNnZGOXE0aE5sRE52V2ZYTnFsZHpQ?=
 =?utf-8?B?ZUlFV1pVeVhQeURUcUk3amUwK1AvN2FPL2tmVnZIM1R6bzd4dFFlUTJTTmdP?=
 =?utf-8?B?YzdSTk1uZTdua2QxL0lpOWR5bkl0cGYvZDVSNmNsaWpXREx4Si9samRjVkJv?=
 =?utf-8?B?ZXVEYkNQN28vU2U4VVZHN3prNXdsYXJoRzJ1OHloOEF2aDJBL3k4Z2NlUFVx?=
 =?utf-8?B?SVV5WHltWkJHa1RYdUtaUjIrWC9wUnpkL21kSzNxVitRenU2WXgwRjhYK2dF?=
 =?utf-8?B?b2tXY2lhYVg2ZjhBQks3cm8vQkFmbUt0Rk1IV3NWZFBDTUZYdmpSZFBjKzZt?=
 =?utf-8?B?ZW1DdHgxOXYwRGZYeXhpaDlvNlc4RGp0ZlR3dUNaTnMxMVdrWUp3cHdtZ0VJ?=
 =?utf-8?B?MmZnOEVLTXE2ZTdmd2NVeU1pMllkRWYraFo4blIwUm9tam1hbTU3L0FlTHlS?=
 =?utf-8?B?U3FoUkNIOWRSSEc4djhTQTdmcFYva2l1REtjWnQvcFpUNlpGakxUcXJJQU1q?=
 =?utf-8?B?Zk1PT1RRSkdkQ0N1NEdjOERKL2VBUGF6MTNGQXZkNDk2WEpZSFFydkxWWVJK?=
 =?utf-8?B?b2VYWDQ3bi91K0hFNTFBV0xPR2NwVU02N2k1Z1VvSExXMjhERmhjakhNQmZO?=
 =?utf-8?B?SE9TVitFTFJpOFcvOTl5eE0vbEo0YlVEU2JCd0pXRFdXejlneDlxM0tDcFlZ?=
 =?utf-8?B?MW1LcDlTMnNCYmdISHg1UlFPUXBTYUdWYzRUSVVmTkV6anhPR1B0dCtKMzBV?=
 =?utf-8?B?ektmYnB5NkNOaGM2L2VJdDEvQXRrYnR4Nm5wWDZXZ0krb2ZZTFFjbXlKZDJG?=
 =?utf-8?B?KzFQNUNjT0RRb05zUGVUL0tHKzJiWC9BRXZBSnIwak12WHpqVVNnSjVONTNY?=
 =?utf-8?B?OTJQOGpjaUtmdk1PWThTZldkbHVCU0JVaktoWjN5akxwdW9uSWF6MjVGMlAx?=
 =?utf-8?B?TlZJR01ydE15Kzl3b0dyRWFHRFoyd3pKUFFaL2tXUE5lQlZRTzAzYU11K21q?=
 =?utf-8?B?V2JhT0F5NkU2K2krYUVvZ2x0K1A0S3hRU0wzc3MzU3FWYVdkcHpJU3FNakl5?=
 =?utf-8?B?ME4zZVJDMmpMODZRTkFTNHBtNXFZNFA3cFhHWFV6NDV0TVVOSlVReWJtV3V5?=
 =?utf-8?B?Yk5xamNIbGdqSWFVYVNta2dzV1BUWHFGdytVWDRydzhoRnA1QmFMN0NQVjgr?=
 =?utf-8?B?YmF2Y2RvK1pRVUJNcFVZRis1RXNJeWIwaDUrdGFTTXZqd291QkZvS2M1clNI?=
 =?utf-8?B?aWdUNisvNU9pRGs0NVpNSnJmaU9USG5Xd011NWQrY3R1dk5iRWZSWTVKOE1k?=
 =?utf-8?B?RWI5dk1nVFRQNFJSUURrZk9SNko4ZnJxdisyeEYrMmR1b2RmTEQ0V2IyTU1F?=
 =?utf-8?B?L2RraU1JaFVaTGwya0Q3V05ZSzV1QUN6NVdnL3FRWHZsakdqeVEzWWZHeHhZ?=
 =?utf-8?B?WG8xRmo1dkhkcVJGZnliVFV3NGFrMHJMUGM2bmJiZ3dCSDVhK3hNRGJ6TXFi?=
 =?utf-8?B?Z3B2Ty9kalB1c1p3RCtidHFmc1ZaaWx2bkg0VG5Ca1JSL2RjYm5NTW5aMi9U?=
 =?utf-8?B?aDlNNUsrbVFEMUNrWFV6TDduY2htKzUxNXdNcWROSnhURFM3RElvK3pVam9Q?=
 =?utf-8?B?U3M2VEpnS09uSGZjTis3SzRvTXY0SWhHdFMzcTR0VEtjQmYwWW92UzRKWVhT?=
 =?utf-8?B?NkplK0NWeTVieDI2YW9nWGlKNys4SmdVay9WL24wNUpybXZQMEhIZFA5cXE1?=
 =?utf-8?B?YXREUDN2RVlyWlVWNUp2RkJ4WnNxSHhDZHJOWHdIdDd0U3RldzVId2xyQ2d4?=
 =?utf-8?Q?tiJJaeAZdpe/kulk=3D?=
X-Exchange-RoutingPolicyChecked: U6yc9dM7vep5Xx77xQhaP5YfCr5y9P5i6WoY52aR/xOkbnnwsqR5n3UO/6BeKOVj99Tq4Gj8QPRrGLEz43Q964sD1jDaytC84Z1qGBmPNnvXOWcDBxmOHvPOwX2d1UcR32DyDmcR+1oWkSKpksZwI6D+W4c8HRYHKCTuCY+jhfUO9w4Z7Ww7RW9Of8U2dDXDbZhud6iiKs+swFyijVoQUeBYlwB4fJHxZsVrsLesU4Av/fFOjwNWnEMn4PxTi3YH+grDp7WmsoUWiV4V5sSlvnyC1yLP3h7G9e6EuFkoxuStT6JuFAYpkU4gZYz2GcAkGfbPEi4QBE4aM316ULnRLQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cc2f6f4-00c2-4e25-248d-08df5a185aaf
X-MS-Exchange-CrossTenant-AuthSource: PH9PR11MB459651.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:27:55.8930
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uGArhnqUZ0iEPFWDqcIqjl5q+c+NrVwir12UrLksZ8tr+JgVlTzaQUS9rqWp4EuSjwBOnHYm+2z7KYcsnII0rS6UXLQoUtpJ/UpHGOFgtk8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8385
X-OriginatorOrg: intel.com

Thanks for the patch. LGTM. Tested on PTL IPU 7.5.

On 12/11/26 2:47 AM, Sakari Ailus wrote:
> The IPU7 PCI IDs are now included in ipu6_pci_tbl so the local IPU7 PCI
> IDs and the related table can be now removed. Remove the IPU7 PCI ID table
> and the related code.
> 
> Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
> ---
>   drivers/media/i2c/cvs/core.c | 18 ------------------
>   1 file changed, 18 deletions(-)
> 
> diff --git a/drivers/media/i2c/cvs/core.c b/drivers/media/i2c/cvs/core.c
> index dedd79d2dbd7..a7dda4352541 100644
> --- a/drivers/media/i2c/cvs/core.c
> +++ b/drivers/media/i2c/cvs/core.c
> @@ -41,21 +41,6 @@
>   #define ICVS_NVM_MIN_SIZE	SZ_4K
>   #define ICVS_NVM_MAX_SIZE	SZ_4M
>   
> -#define PCI_DEVICE_ID_INTEL_IPU7		0x645d	/* MTL / LNL */
> -#define PCI_DEVICE_ID_INTEL_IPU7P5		0xb05d	/* ARL / PTL */
> -#define PCI_DEVICE_ID_INTEL_IPU8		0xd719	/* NVL */
> -
> -/*
> - * IPU7 PCI device IDs not covered by ipu6_pci_tbl in ipu6-pci-table.h.
> - * Once the IPU6 driver gains support for IPU7, this table can be dropped.
> - */
> -static const struct pci_device_id icvs_ipu7_tbl[] = {
> -	{ PCI_VDEVICE(INTEL, PCI_DEVICE_ID_INTEL_IPU7) },
> -	{ PCI_VDEVICE(INTEL, PCI_DEVICE_ID_INTEL_IPU7P5) },
> -	{ PCI_VDEVICE(INTEL, PCI_DEVICE_ID_INTEL_IPU8) },
> -	{ }
> -};
> -
>   static const struct acpi_gpio_params gpio_wake = { 0, 0, false };
>   static const struct acpi_gpio_params gpio_rst  = { 1, 0, false };
>   static const struct acpi_gpio_params gpio_req  = { 2, 0, false };
> @@ -1117,9 +1102,6 @@ static int cvs_core_probe(struct device *dev, struct i2c_client *i2c)
>   
>   	/* Locate IPU device */
>   	ipu = ipu_bridge_get_ipu6();
> -	for (unsigned int i = 0; !ipu && icvs_ipu7_tbl[i].vendor; i++)
> -		ipu = pci_get_device(icvs_ipu7_tbl[i].vendor,
> -				     icvs_ipu7_tbl[i].device, NULL);
>   	if (!ipu)
>   		return -ENODEV;
>   

