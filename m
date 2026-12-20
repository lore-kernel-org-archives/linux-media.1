Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.106
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797773668;
	b=mrHYC9hQekb80YqUk7tsnhldkmw3I9brdTeFviKpGkHf4v6UE6UBnqW2lZNICbBkhzm5
	 gekiyztCiPKYVXwKPpBWFeFJKq3s0MsyTG7+eDjT2EBymOntlioxZ2mmdvZqVGDHjpDDn
	 gvs40MH1MO9BimeaMiZQgoDwsKt+5betl6O3XohNQ8iaR/uloqM1k13+a0yMorktsEKVg
	 /y5rno3qxZsBEarshg0exOLnWB6PzKfz7tk9IUiA8ekfiLAZsNpZxJrQDYmEJr8JUl8NI
	 mDYBZqAgR/YoCECDmFDgRevh5nX+zKR8TJmX0jP+kdT8oKkWQGxeuHrNAqc9lIpQ7aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773668;
	h=DMARC-Filter:Received:Received:Message-ID:Date:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=g6NIvFa1tibL0Z6QSd5ixi1/vTOwiY17agoQknqm7a4=;
	b=Qmrop/+Ud0cP+BhOmSU4PCFOX39ASs5plcUnm1rhpPTgQ1MkJ0+FrGZpypDsTp7URVvt
	 8+4ANK1qcyb3GWHSe0DUXEmjhBsGOseiVx0e0lRbnHlzyX2/LefLpB5CT/FI0M1vneR7/
	 Jj/waeyiGhaZ6QYZGoH4fUO6OW6KmlEdHyu5ptgQJMngN0LUEobbWxoQk/i84jKRMitVN
	 sy+ilkj5w05YDshnV1FydBk09zWENIKWcj4MuWmQ9/I1E0Sp7+bKgtpHGZEsRMEqgW6bZ
	 iD2CLbtrC/WJO3QovZuMk8cciB5DWu8PMula5bDV9c5lwdo247nMSqd4Nt3hUiLdvyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stud.acs.upb.ro;
	spf=pass smtp.mailfrom=stud.acs.upb.ro;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.106
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023106.outbound.protection.outlook.com [40.107.162.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B22606A31A;
	Sun, 20 Dec 2026 13:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=stud.acs.upb.ro
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stud.acs.upb.ro
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ylIsIcpbGGL8A9w9svlizO66xh5GRhaCeVaxW2axCSAdbDw0MT80HjKd0qA7AoSpaSyW0qK1+kta7sKYlSgvnG/Vn4oFZ3lvmqyS+OPOMJRSr+AnhIxe0WKkQNtjkLEyB9G3aXyLR0P0lbXBCG+wCpQjHaKCuPtcT0xDjglOYvvRYLbO+arULov5hmQO3uVotg4gEOu5xKx6XTI71JGR1ed7xiav2rEs0T/Kc9ZXBAEJQl5Iv24cwj7BJ1bBelgYyRED8xQZuxvx9131coU2Q0fwEjqF+UgXbXU4ro+lVrby1TfkFnrbcOj9unSPKPwsnMD5VnDIo8re7lFJW0q15A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g6NIvFa1tibL0Z6QSd5ixi1/vTOwiY17agoQknqm7a4=;
 b=UCw6ha9hUd0mqBAs2pyafeGa1RdfUZjdk86ZA+5BeprZQ7g2X2vr5i4lsSrtQmYrgDqaTqFdlbT2mKtmu0zcFopjbuW3T3nE6FtxxaowDNBuF6QOdULgKCwQraV6+gqFU01ZFjA6ntp8Wz6ukaxtoeb6fF/yeZKn3ZvSwCmGYloHm3Y7z/PyaYurq59UjaopTkpYOuAbtGjRUjNNkXuhFWL4jfRKW6ViRjyRICFeHLq9S6ysWoQ9NT1rW6P1MjGjxJCdy9cq6pITl5NixoelVwYKzRZMAJHuO07IZDq24snLKoXUw2YR6ZxSRbT8e5qE/6k58O+26ypsa0b3mdumhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=stud.acs.upb.ro; dmarc=pass action=none
 header.from=stud.acs.upb.ro; dkim=pass header.d=stud.acs.upb.ro; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=stud.acs.upb.ro;
Received: from PAWPR01MB11569.eurprd01.prod.exchangelabs.com
 (2603:10a6:102:512::11) by VI2PR01MB12523.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Sun, 20 Dec 2026 13:34:23 +0000
Received: from PAWPR01MB11569.eurprd01.prod.exchangelabs.com
 ([fe80::a74a:b63a:717c:6c3b]) by
 PAWPR01MB11569.eurprd01.prod.exchangelabs.com ([fe80::a74a:b63a:717c:6c3b%6])
 with mapi id 15.21.0731.011; Sun, 20 Dec 2026 13:34:23 +0000
Message-ID: <a04ede02-b8ff-476f-b1a0-cbbdbb398264@stud.acs.upb.ro>
Date: Sun, 20 Dec 2026 14:34:20 +0100
User-Agent: Mozilla Thunderbird
From: Eric Andrei Sandu <eric_andrei.sandu@stud.acs.upb.ro>
Subject: Re: [PATCH v3 5/5] media: iris: Recycle decoder buffers for
 non-display pictures
To: Xilin Wu <sophon@radxa.com>
Cc: abhinav.kumar@linux.dev, bod@kernel.org, bryan.odonoghue@linaro.org,
 chris.obbard@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com,
 dmitry.baryshkov@oss.qualcomm.com, dragon@radxa.com, hverkuil@kernel.org,
 jason.pettit@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 loic.minier@oss.qualcomm.com, mchehab@kernel.org, sikrid@qti.qualcomm.com,
 ssmzhn@163.com, vikash.garodia@oss.qualcomm.com
References: <20261211-iris-va-fixes-v3-0-41b1b1b554d4@radxa.com>
 <20261211-iris-va-fixes-v3-5-41b1b1b554d4@radxa.com>
Content-Language: en-US
In-Reply-To: <20261211-iris-va-fixes-v3-5-41b1b1b554d4@radxa.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIVP296CA0040.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:356::8) To PAWPR01MB11569.eurprd01.prod.exchangelabs.com
 (2603:10a6:102:512::11)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAWPR01MB11569:EE_|VI2PR01MB12523:EE_
X-MS-PublicTrafficType: Email
client-request-id: c6c58435-613b-4445-9a83-4005cb1a39f3
request-id: d5bed65b-c302-40e5-aeba-08df5e9df550
X-MS-Office365-Filtering-Correlation-Id: d5bed65b-c302-40e5-aeba-08df5e9df550
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|786006|23010399003|366016|7416014|376014|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|56012099006|4143699003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	SFUs30y8bqhSn4pFdrgVXhHbm5JoXScroXLp/zf3FTVLEKDzDT5+0IHsrchRMMUwvQseGtwfur2UnSZlVPCzhr+y+NVTweru/1D/35bHv8D9zeN9Yh/AVP1DVGLld7LP6IRFpakRc4Nh0IiXy6U5n894UD1AO+bRFGyaUc1aRPtnrAQmrddJKu/PYUrYGk6X3kWK/QZWm5bWMIeUpU7RY08/OM7WpQ1jJEODDQ46eDZPdcTVjE/iUAinBZLqwGsHEiSCTFCB1lklPrACulbZNAcfyy7DiDi/SdHfERPtiQms+BI4b/cNXQrNYgH+W9+ekIGPhOss/eQ2EVXJPlh25ixry5nxhN3RK3WZfFA6fl6KjmAgDyfgWdIDqjTXTNvXs5eEg8uUamZg+SyJVIVhOr0O1Lloe/7ySCP6z5nfJrgwrEP+mI+2sIFYiQKSGTWjUfcAdXWY56+klDVsb0rP0YLDNSvoMj0ocwp9wq5/Su50xh1USy/1dvd2M1Vagm2wd5z/8deHcuqzDdWRgRTQ70qsddwkGKpwjNNDwJTsdNedJro8IG825/D0Z8AfrLVZ1N43mP9QBI97uHxhaqYak7HgxXUkLG5EryJjIeJMXD/Nd/LUqamB5w8CyS3UqiAZkRJ4/jgTLc01B8kJyW/Lt+L6JyYcLbCEq+t8hZ2w1GU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(786006)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(56012099006)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SWU2bjZqeWp4YnA5QzFTZ01kRWhNYlZyNUtNRXZCaGNLZitEVlNwbjZjc0FG?=
 =?utf-8?B?SmRJVmRuaktlSmFDdCtnUngyY3N2QnVnSTBPTElxdlVSRGxFcDBEQ3greERO?=
 =?utf-8?B?Y0JYcjVrelh2VnNJTjUvOVlveEhTVm0rdzZkT28zMFFKd0hmMzlnOWhBTGRR?=
 =?utf-8?B?aXU1RU1IUzNqbko2b0RnUFlzaFpDQ1Nxc3pzakpXR2Ira3M3akV6Ym9PdG5K?=
 =?utf-8?B?UHUxNS9TbWNZaUltTmxuaEhIdTlPT042ejMyYWwzUThNOGFHL3dSNWZhVGxY?=
 =?utf-8?B?bDVvRHhRcVpacWI4Y0tFdHU5cmd4ZWVubzd0bzFEam51bmJTRnJFSkRlWWJp?=
 =?utf-8?B?eVZ0MGdqMUpGUGtGU0ZObXdISitpNHpZSU1TNzRwOXZyNTBINUUzNHZRdG1J?=
 =?utf-8?B?d04vc2pxTWJXMkhuY211ZUJoT2RQYUFzT3NRc3JTOHdrTDhuQXJ4SGtacHFh?=
 =?utf-8?B?bjJnRjB4WmU4a21XS1lpUVl3ZXZxS2tqOWV4RUs3ZkhaampyaVgvWnljbUp2?=
 =?utf-8?B?b0FTUWpuQjVMYTg5TjZmekl5cUVMbkFnRGR3aE0vSzJqR0xNcmR4ZFNwdFdk?=
 =?utf-8?B?L212WXpNSFhqa2pocExhbkd5M3JHOVdvWEhYZ1VrM0dsTWlLbVAwUi96QjlQ?=
 =?utf-8?B?MkxDSHNXMk5Cb0l5cG5EaTBlOUM1RjdxUUhmZ296R0o1TlVQR3hjNGp6eVZE?=
 =?utf-8?B?Q25rd2RPRVdJaWlkdGdSWjZDVU55UkRUU294UnorWHh1K3NKOEREeXRZT21E?=
 =?utf-8?B?aUlReTRlaDdRY0JSOTU4T2IzanNiek5XMm02b0N5TnhtMUd5M014UDVvKzI2?=
 =?utf-8?B?YUxuZ1JRdXNOTmNWWVRVYnJJMXc1MmpRNjlra1o2VmxRelJERGRhaFdVc1pV?=
 =?utf-8?B?ZEVGdkhNellkVHhvSUtlYndnNWR1STNHUWUxanhmNWFudmRyNGdVUEgxdXBU?=
 =?utf-8?B?Q1M2N09FMFAzNmFvcGFkQy9vOGR0UE5jRUtwdk1lZHRQZWNlbU85WFNpSVRW?=
 =?utf-8?B?OFY1LzVQb25mQ3NLRVdobGNqNDErU2M4N0dGQldCdkVpNk1laDU5cEdwTFF1?=
 =?utf-8?B?UmV6L3NuaDRVRkh6OTE2ZlVpZU83YXc5Z2kvaENKbHVkRTdBZjM4Z2ZZWFFM?=
 =?utf-8?B?bDR0ZUovWFg2TWV5bnJhbEtIOWdpTGc0UzBJR1pTK1AxaENpSVE5di9SREto?=
 =?utf-8?B?UlJRUXhwRElYNml5M1NVd0xJbE1PNUNYbjc4MlJNdTFudkgveFU5dnVydnNi?=
 =?utf-8?B?bCtYUmkwS2lpbURXdWcxTlNOa1hHNEZyL1V0ZUxKWi9oUkhGQ3ZrWHRpd1Q2?=
 =?utf-8?B?OG5yb2NCM0J0Q2o4bzVRWHRMQ0ppeVB1V1pPd2pxVFZ2QWlkaDdON01zeEdz?=
 =?utf-8?B?dzNGMzV3UTUwZ1RaemJML2lnUFByME9Da282aVI5bU1tUS93bEpqN0ZGT1pk?=
 =?utf-8?B?K1VuSlFXc0N1Y3k3NGhERzljNDI1UzNkbDF0eEZ6eUV4MEhTYmJNM2Nhc3Fz?=
 =?utf-8?B?eFhGNlNFQ0kvQzg2QkwvMGZYQXlBM3hWZDd3YStXWTNBSnlqT1orSWREL0sy?=
 =?utf-8?B?OG5WYmdJeitkWWlDRFVHQlJQaCtZRmJxcHhtU0JLNy9jOXluaDhnMFZ5Y3o0?=
 =?utf-8?B?ZDExbTg4aHVhckRTUXR0WmdscjVXci9YcnRDdEtrbG9TbThycTR3SFVTYVlz?=
 =?utf-8?B?dUQ3Vk9SaW9USi9iVCtjRlB2N2J1V0tNZUlYUGlPUnJoTlRLSC9FdGEvWVM0?=
 =?utf-8?B?MmJLU1ZiakFlT3hPbXQzY3R0NHIyclcxdkNrVUdzOWV3UDluRURzMUs4VXZ5?=
 =?utf-8?B?WjhBVFU4Yzdvb2M0VFRPdFhxVjE0Q2VKeEk4Sk1sak9DTmg1eWJzcXgxQUJu?=
 =?utf-8?B?NXJvcVNKS2V3NS9ucGMvMHhaUzZINFdBTE15NzVEUkNXQUxNZU9pV3hSV3RE?=
 =?utf-8?B?QjNTNHpPeFVBdHpvb0FKR1FnNFlNL0laQzByMXhRaHc3ejFlR3JMMGtURE4r?=
 =?utf-8?B?TmdyR3l0N2ZKS085dWN5K1NTUS95RFlrSExLMG93WTF4NXRHNVFsdmVlOHpl?=
 =?utf-8?B?NDRKL3VZaTk0WHFIOUxmdUJRSzFucGdYOEZoVU5McHYzMkVCOHZYV01obStm?=
 =?utf-8?B?eXlkRmh4NzRDZ1NIb2tVdzNkbHJWM2p6SHJSZDh3NGlIMkFjczdra09UVXFq?=
 =?utf-8?B?RzBJTTVkcTF1ck5LVXdWQVdUUDJoRXpTUFNQT2EwVzBNZE9RTEY1K2RHYXll?=
 =?utf-8?B?SG51SStxNkdxVlVRa1RHWnpFVkV5ZFd3SHVib1VYcnJRNVhKb3ZSZmlQdUh3?=
 =?utf-8?B?L2VtN1NMbzR1YXh1TnY1ZUU1RUpDYTdhdDBCanY0eHB2MjJTSW9qMkRheU5S?=
 =?utf-8?Q?qGJi+0tALiG9DdkUhrdwX/H2ws2UNe7mHzttM?=
X-OriginatorOrg: stud.acs.upb.ro
X-MS-Exchange-CrossTenant-Network-Message-Id: d5bed65b-c302-40e5-aeba-08df5e9df550
X-MS-Exchange-CrossTenant-AuthSource: PAWPR01MB11569.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 13:34:22.9472
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2d8cc8ba-8dda-4334-9e5c-fac2092e9bac
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0G7YE5fMzuvcprTmsVn6sA95bf/aCXxk/BfbZ58pMqipu6JYJ3EsxIaUGyrlWYoP527g8kFMOFFokvUzIO6/eA21+q8SxEuX0yAd01G1pwULet6yIe0RCNhBpeRpnjUr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR01MB12523

On Fri, 11 Dec 2026, Xilin Wu wrote:
> For AV1, hidden and displayed pictures can share a timestamp, so
> GStreamer's v4l2av1dec drops the pending frame and loses the
> displayed picture.

The cover letter says AV1 was not tested, as SC8280XP does not decode
it. Here is one AV1 data point from SM8650 (Steam Frame, HFI gen2,
Valve's 7.2 tree). I ported this patch by hand to that tree, so this is
a test report, not a Tested-by.

av1_main: libaom, 1080p, 60 frames, GOP 30. Decoded through
qcom-va-driver and ffmpeg -hwaccel vaapi, compared per frame with
software decode:

   without 5/5:  16 of 60 frames identical, then mismatching until the
                 next keyframe; the same in 12 of 12 runs
   with 5/5:     60 of 60 identical, every run

This fits the commit message (hidden and displayed pictures sharing a
timestamp), though I did not look at the timestamps themselves.
H.264 (B-frames), HEVC and VP9 (150 frames each) are identical with
and without it, so no regression there.

One problem I do not understand: a second AV1 clip (lag-in-frames 0)
intermittently decodes to all-wrong frames. In those runs every CAPTURE
buffer comes back with bytesused 0 and V4L2_BUF_FLAG_ERROR. It happens
with 5/5 and without it (2 of 12 runs without; more often in earlier
batches with it, but those batches are not comparable). The modules
were loaded with insmod after boot, so I cannot yet rule out a problem
with my setup. I will test with the module installed normally and
report if it persists.

Tooling: the port of the patches to Valve's tree and the test scripts
were written with an LLM coding assistant. I reviewed the diffs and ran
the tests on the device.
