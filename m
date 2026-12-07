Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617418;
	b=gc5toiiTw/wE94yy3OaH4UZRoFAGRnZ0hvCTArixmZZ+ItO2+okSVwJfZRMI1AWxYPkR
	 4bTL6YNtXSOpUMJcz54x8+wT1ETc4cCAgds1xRBlKVvWTdlkYnXr4xZMWxMfHUZt4+70e
	 sh2WNEGNHckjX3xUhztnzUuX5WIDIkDYfx3vIkYuyjTQ+An+aqoohtAVnDC0HRtb8H6VC
	 vKvMYHZUxxpsBJ0g92uw+1UI3QXT27/21KBUKg34MmEolVWRn3d9CUAIHoZi8SKIrbEZM
	 upAOHofAHlrAMHMW0IOFgZ/GqpWIJiF3kQGyRUXBh0j123sAJBf/hAOW702ajOtYOkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617418;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=WAqCQnEVFK3IZNnWWiu/2m6+RB2O52DSyt58XjH1YZs=;
	b=JOnd9lA6zeSfDv/UNc6KwOFZW95OuVDbfesNHqlvtru9ZT6zCVvD1wUtkjBzjMHSCmzm
	 XKfxLhTirtqwrQYLBlGjPvRRTAe28ERoj3/diO2tH4b1FSPo9Hhd9BSX0DEMNT4LOKZfm
	 TTQJJAEKQbyjVmXff2ZvvgRFV/AodYDS7CocSQhabd/ydtJvXJX9+OiT0Fu/riYv/TqEY
	 Cfw0kWA4qZ7caCAFCeTs0kTSD7rEPeQrGjT4OOfAncEZBv35Fm9q1c2RQoC98Ctp8vV5t
	 2lL2U0Fx0B7Y31iT9eNQVhPFCdY7Tqj6Dv/mMYAFtP493Hg4JuANatUfKqMS2HauHlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=bViVb2PU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.122
Received: from SLXP216CU001.outbound.protection.outlook.com (mail-koreacentralazon11021122.outbound.protection.outlook.com [40.107.42.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DEB606A324;
	Mon,  7 Dec 2026 04:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3DEB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=bViVb2PU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k2QaJ4lyrbcezlR4n77ANb5na+L6Ht9EI1+1IWRPOfKipLvbFJT1wpT2UBJSZ7lZFkeQzX3vtTUkDV+rk/use3fy1nEnn270TdjIH+wnqh6ToewT5YPbrtixETbWJ8posbcfCpihlQDmtrP8ic5C2Hrash5QfLZit7olQTXVCUT1dwc5Gx8BhlU+Wm8ox/37Bimh3EH16hZRD2oNH+RlpiZXPdlDr7/uSq8Jh885Gu/jDK6rSmDuw3UpBPTA4t6pK7yD40STe74HtY8D2YanjSQ3Lc/1mREUZts0hZqvrk3zf8Me7cBlM8P5JyATbGC79KOIRTekm5umHzL4FCHb8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WAqCQnEVFK3IZNnWWiu/2m6+RB2O52DSyt58XjH1YZs=;
 b=ed8dXiRWSBMzXZYKFDglg/ZZMu6V5pV9fIfAF7LlHzzK1oZN5euHZCMO3Xr7z2edJX0UWOdtKc68v6ANk+Q4AekH95sEctsus0kRNUXOoN49rqQO79GfIzC+MDy6LGMacwA3+/7fVoSqR92jlUcDx4iQDAA8yQY+ybP2MjOSMg/Cdx4u06VtSJZ0sOZhg6DYSYmlgqPqXuTQICyszz+yrsHd0pqPxLxcUnRHtC0PqFINWgahWbRtPJhwFN8R7hFy9BTdllKZtNbR3+c/DFkENbbLhuGzs0yJutSFjH7BqaOF9FtyHWGAnNuawkyqQMm5oXee67nSYj+XIS/K47bSiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WAqCQnEVFK3IZNnWWiu/2m6+RB2O52DSyt58XjH1YZs=;
 b=bViVb2PUKOiAJkN+nn87M4iNLYaJqX0kFphDxPwVmtdY2zB8dGgBgky089i5xi6QIliWK3OcRlBu6VwsAKDnrLZb1GelXspsvra3HL/JmzWgWlOPzisacMwttwqoV7q5rn15mL3hmMiYjLRXkjaWr2ZxPPwvnCu+qkU0Jmu3Nc0RLr4ZFDfwM7+2VqeWJx5goObYh2BTCzff9Hq8lTK0RgLKZc7RdZzC1Ly+DfXozWL0RqMsADcwjeW4lSbt8UncEdHSAhw20lxmtADwLXLgaxNJdOjPvQnN/z34Wn4dhdLMpH4VNJSlerE8+n43YXb025j/T6soJZmFRMy2oaEhZg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM (2603:1096:101:f::14) by
 SEWP216MB2978.KORP216.PROD.OUTLOOK.COM (2603:1096:101:29a::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 04:23:32 +0000
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be]) by SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:23:32 +0000
From: "Jackson.lee" <jackson.lee@chipsnmedia.com>
To: mchehab@kernel.org,
	hverkuil-cisco@xs4all.nl,
	nicolas.dufresne@collabora.com,
	bob.beckett@collabora.com
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	jackson.lee@chipsnmedia.com,
	lafley.kim@chipsnmedia.com,
	b-brnich@ti.com,
	hverkuil@xs4all.nl,
	nas.chung@chipsnmedia.com
Subject: [PATCH v3 0/9] fix decoder corruption, stalls and seek issues
Date: Mon,  7 Dec 2026 13:23:14 +0900
Message-Id: <20261207042323.4374-1-jackson.lee@chipsnmedia.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SE2P216CA0148.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c1::14) To SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:f::14)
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
X-MS-TrafficTypeDiagnostic: SLXP216MB1148:EE_|SEWP216MB2978:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f8c129a-57e9-436c-0c20-08df5419d9d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|18002099003|38350700014|10067099003|56012099006|261021123027099003|261026121527099003|261102123227099003|261021135927099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	F3H8gy/oHtR7slIv5/O5KV8B4wSrQ2rSIPkJcLD1+pLRbE0H1AxgDGE44b171k6INXDlMr+jHrJuOyvSqYLdNEyKEs9xp4blDSR/8fJOqg03+2J4NfaGA3NHSVwl5K0GCf255LBg+vb7rB/3PNzXOuCSwmcjeZcKb3hboAbtRWw/q0HlunMt0AXbI+MjAMCY0ipkhHBvFFYGVswT+MSve/KyyVJ6leuzX0alHm0Ugrux4G0MOoexsr65/0BxJZhV6ehD2+zj7acpZw8OzRx0cSd0RGrErYYektJpULr+SDp4W3mHeiNZBRTxUGEuFxebgGVGb9MJqw3v+aVpPqf8O+sO19xt0Bt2Fadc3auy7eXIpnGQMuwmhvr3V7LuAzqX02LukEOWFVPPXXTKJLNezzxKAto3HUETLxGrKocgU5L+4WDlVmYz2TVDkEyOuWecg9MhTW4tIUsrY8DnnNiXHLMLLBuMdPe2d9gO5yxibhQrOKwePPoIt1PDIsSJPxy6Fzh3aE1TkJ9zob2Y4pDnixnzGPqW+lViWN3x3ashPHWKJ12M84Abtvs4d+EiWw78v8x+8zWAQhtpFWVttuFHb4K0zeuocM9VbzfaaW+N8HiQIlQwMHj2p3JcJntP6rm8KHVEeE0ebsdlOJQFkAUSHaftQYU0bcxbqBy5p9yAtB8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SLXP216MB1148.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(18002099003)(38350700014)(10067099003)(56012099006)(261021123027099003)(261026121527099003)(261102123227099003)(261021135927099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OM0ja80QCMKWbQNfUKYG3j1dA1QdAO5P2+wyt2GxvJNKTs5ADMmNgOECXu03?=
 =?us-ascii?Q?gAVw30qJzek1sVI8LTX7k3PeOHmG/kTKIhvMI/bCdKUYcXV+efLd9N8RmgvG?=
 =?us-ascii?Q?yfWXPOa5DB9F5ZFKYue+S+LvMbuU1Y1UQUeUJ+DNR3I+BFJMLG2W99+j6ceH?=
 =?us-ascii?Q?JJnalnpXdJbJKUiygyFVQhFbbkxhS1qxtoi6d10s6NcWLH+8NlbyySSDq62e?=
 =?us-ascii?Q?uO0zZDw8KhQY3kukbTi6QM1VF7DnjBHDXKg22Rge+fqE8JnhGtqjQcIVUQr0?=
 =?us-ascii?Q?Eh1gqyams6CHu2ECBhVF2H58N8RkaG6TWqA9XlFT7K84uX1+KbNBl/yvCjIu?=
 =?us-ascii?Q?SdWF9UgBUDKsjf3uiBgLQG4SKiWwEHmK87hatEvRfLRjaeXgWFESHcfunHgt?=
 =?us-ascii?Q?CVDwNAidyhoCxbxb9ZYTBShPi4IYTM3Rc3angP74lLXWrFUQN8QjWQOQ3yf2?=
 =?us-ascii?Q?nmGl1JPYAVlf6m9N8o2LeLYIOXuuXdy/iG7soiSuIcZYkSE9U5TDImp0E6S1?=
 =?us-ascii?Q?TYrUvXUG4QSrvQhhQlGQAVrNxGLCweu/O/7uZCjiTRLZTu1IGF3kDlTkH8zl?=
 =?us-ascii?Q?QeUAWS3wQS9ZC8lAnhPKHz5ikMIbBqeOSfnd/jpDxJtH4bo+j7pg/vN2N52U?=
 =?us-ascii?Q?B9piO8VSJxU1WKz+NoKgpbCp5xzvdJOUpxRS0G4hu1c8ZU+MaRj6x1VzvUtS?=
 =?us-ascii?Q?CWhFvxglPvWsxkoRKauZLirt0HMqCKgBMxHMfZXTWU4L/8701GAP4yTrw5+I?=
 =?us-ascii?Q?YR7xJCcaQcVvKcmDUg4ImQiKEX5wr6yJT+uHc2VrvR1FUvh9TOfY6G2pcMP9?=
 =?us-ascii?Q?hEHBJpvHo5fWeC7h+C75MqMlst1OThnMm62D4V79YjBEbp3OYUa/zqWTfhoG?=
 =?us-ascii?Q?3eku+o2cvweXw8Cr9L9O3wHF7k++cEkvQNBmDpghIHaXIdRl+TqpSw+SnCs4?=
 =?us-ascii?Q?eQh9jZ+z6lo2hYkljc4rr9NFCA/yY5d/LK08M4SzHeSX915gCYU0AxMGb33Q?=
 =?us-ascii?Q?PoXZjQVP65DaRLjrGLItUMGkoWd0SUaSQNt5gfI90et38+dDF6FWcPD05qgr?=
 =?us-ascii?Q?L9odXMt4bbbXjm1smMg8S4XMlkJYUKPhL+eIg14TIgM9Xg+X/IgBy/MSyKSK?=
 =?us-ascii?Q?zzIIc+oAnWHqKA8JPy0zDR8aSziN4BKal9VrDnOy2QjMK45HoSkLa2bxrFtM?=
 =?us-ascii?Q?Dndeki2rJT0o8o4NRJzCjIOrBNgIBRiiFyekNsxtYdrJ4e8gBIPtsIHvo1Qz?=
 =?us-ascii?Q?PiXd0NF1WuEGGK30X7/lXZoNSz2ZzBJOCToR669CLidPZ1VEbgPxP/AWRAN7?=
 =?us-ascii?Q?bK+QSUWcyA9ud4or9qJ3NzMDS4icX4LJggxXZlOU+U7JF1yhl0HQhOdzpoZK?=
 =?us-ascii?Q?X26MFBJiv4ONyNpgyzlH8WcwIueYYau+q4mJFeatZkHbrsqgw8eAy54wYyaJ?=
 =?us-ascii?Q?uLy7bZc32zBhupVuZGzbDZ8jb6MhZGtLoJmWc5NQgQexc8okFEoejvct2WDy?=
 =?us-ascii?Q?d2sHMjP38b2arqT4sfpOvpxAR+qSaRBBSYTMIUUqHpvPvUaD3aKWwHh463/a?=
 =?us-ascii?Q?TuiMi4ptZWigJbHXAy8tBDpJbnLy0W7dtrylvIJKg4eQ/xKWu50y8B73JRha?=
 =?us-ascii?Q?c5zUJqlwm96sJGZsEK4hfBzG5f101cGIzKpOiPvVn+zFJIshxqJiih3VyX+P?=
 =?us-ascii?Q?8zeMagmMgW/9A4gdA/bdxGotRhVYrnBhLko3oCnHC7GjhaDQ/BtOoCdQnWj7?=
 =?us-ascii?Q?2MnsKUoftQjho/Qs11nwOvjeKEpcWSw=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f8c129a-57e9-436c-0c20-08df5419d9d5
X-MS-Exchange-CrossTenant-AuthSource: SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:23:31.8833
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z+6Zd+sx2Whut52v9LmSARkJqOL55Xuk/HcdYd+7Fmy35VO16odr/Qgde7dNjDFd4SA8SoW1zNmWLf2pUN3eeT/DtXtBq6rbBLcoOxJVdsU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEWP216MB2978

From: Jackson Lee <jackson.lee@chipsnmedia.com>

This series fixes a set of decoder problems in the wave5 driver that show
up as corrupted output, stalled or crashed instances, and lost frames
across seeks. All of them carry a Fixes: tag.

Locking and job ownership
  1. Serialise removal of OUTPUT buffers between finish_decode(),
     streamoff_output() and the start_decode() error path.
  4. Acknowledge the interrupt only after it has been dispatched, so a
     completion the VPU adds meanwhile is no longer dropped and does not
     leave an instance waiting forever.
  5. Finish each m2m job exactly once. A second v4l2_m2m_job_finish() from
     the same context could clear curr_ctx under v4l2_m2m_try_run() and
     oops in the m2m worker.

Decode scheduling
  6. Issue DEC_PIC only when the ring buffer holds bitstream that no queued
     command will consume. The current check compares two unrelated
     counters, which sends commands against an empty ring or duplicates
     one already in flight and corrupts the output. A delayed work restarts
     an instance left idle with data still buffered.

Seek / flush
  2. Drop the consumed-byte tally on OUTPUT streamoff, so it is not
     credited to the first buffers queued after a seek.
  3. Wait between FLUSH retries instead of spending the retry budget in
     microseconds, and ignore dec_info when reading it failed.
  8. Re-establish the display flags from the vb2 buffer states after a
     flush, so buffers held by userspace are not decoded into.
  9. Do not reset the frame buffers on a CAPTURE streamoff that is only
     part of a seek.

Timestamps
  7. Hand OUTPUT timestamps to decoded pictures in decode order. One
     completion can consume several source buffers, and keeping only the
     last timestamp lost the others ("Too old frames, bug in decoder" in
     GStreamer).

Changes in v3
-------------
- Rebased onto media next 0b19af378cd5. No conflicts.
- 5/9: Moved the unstall_work field to 6/9, which is the patch that uses
  it (Nicolas). 6/9 now declares it; its code is otherwise unchanged.
- 8/9: Check VB2_BUF_STATE_ACTIVE only and call those buffers "queued
  in the driver" instead of "owned". Shortened the comments (Nicolas).
- Added Nicolas's Reviewed-by to 1/9, 2/9, 3/9, 4/9 and 9/9.
- Dropped Brandon's Tested-by from 8/9, whose code changed since v2.
- 7/9 is unchanged.

Changes in v2
-------------
- 1/9: wave5_handle_src_buffer() peeks the head of the OUTPUT ready queue
  with v4l2_m2m_next_src_buf() instead of walking the queue, which raced
  with VIDIOC_QBUF adding to it under rdy_spinlock only.
- 4/9: Reworded the commit message and the comment: the firmware does not
  update W5_RET_QUEUE_CMD_DONE_INST until the interrupt is acknowledged
  through W5_VPU_VINT_REASON_CLR and W5_VPU_VINT_CLEAR. No code change.
- 5/9: job_abort() no longer ends a job that device_run() is still running
  or about to run, which released v4l2_m2m_cancel_job()'s wait early. A
  per-instance run_lock is held across device_run() and taken in
  job_abort(), which now finishes through the same ownership check.
  start_decode() leaves the finish to device_run() when it fails.
  Wrapped the oops line in the commit message (checkpatch).
- 6/9: release() disables the unstall timer instead of cancelling it, so
  a device_run() still executing at close cannot re-arm it on the freed
  instance.
- 8/9: Wrapped the oops line in the commit message (checkpatch).
- 2/9, 3/9, 7/9 and 9/9 are unchanged.
- Added Brandon's Tested-by to 2/9, 3/9, 4/9, 7/9 and 8/9. It is not
  carried on 5/9 and 6/9, whose code changed since v1.

Link to v2: https://lore.kernel.org/r/20261109052853.110-1-jackson.lee@chipsnmedia.com
Link to v1: https://lore.kernel.org/r/20261007015946.53-1-jackson.lee@chipsnmedia.com

Testing
-------
Tested on a TI J721S2 EVM (Wave521C, product code 0x521c, firmware
revision 363254) with GStreamer 1.24.13 and the v4l2h264dec/v4l2h265dec
elements, on top of media next 0b19af378cd5. The driver was run both with
the interrupt and in polling mode (no interrupt in the device tree).

fluster (GStreamer-H.264-V4L2-Gst1.0 / GStreamer-H.265-V4L2-Gst1.0):

  JVT-AVC_V1      77/135  (-j1 and -j3, identical per vector)
  JCT-VC-HEVC_V1 133/147  (-j1 and -j3, identical per vector)

The pass/fail result of every vector is the same as with v2, in both
modes. The remaining AVC failures are interlaced, MBAFF/PAFF, FMO and SP
slice streams. 11 of the 14 HEVC failures are Main10 streams, which this
SoC does not decode ("no support for 10 bit depth"); the others are
PICSIZE_A_Bossen_1, PICSIZE_B_Bossen_1 and DELTAQP_A_BRCM_4.

No oops, call trace, workqueue warning or "invalid display frame index"
message was logged during the runs.

v4l2-compliance 1.28.1-5233, SHA: fc15e229d9d3:

  Total for wave5-dec device /dev/video0: 47, Succeeded: 47, Failed: 0, Warnings: 2
  Total for wave5-enc device /dev/video1: 47, Succeeded: 47, Failed: 0, Warnings: 0

Three concurrent v4l2h264dec pipelines were also run looping a 1 s clip
with flushing seeks, seeking to random positions every 700 ms, and
interrupted or killed 50 times. No stall, oops or hang was seen.

Brandon Brnich (2):
  media: chips-media: wave5: Ensure Atomic Access to src_buf list
  media: chips-media: wave5: Stop FrameBuf Reset During Seek

Jackson Lee (7):
  media: chips-media: wave5: drop the consumed-byte tally on OUTPUT
    streamoff
  media: chips-media: wave5: wait before retrying a refused flush
  media: chips-media: wave5: ack the interrupt after dispatching it
  media: chips-media: wave5: finish a job only once
  media: chips-media: wave5: decode only when the ring holds unclaimed
    bitstream
  media: chips-media: wave5: stamp decoded pictures from a decode-order
    queue
  media: chips-media: wave5: restore the display flags after a flush

 .../chips-media/wave5/wave5-vpu-dec.c         | 324 +++++++++++++++---
 .../platform/chips-media/wave5/wave5-vpu.c    |  29 +-
 .../platform/chips-media/wave5/wave5-vpuapi.c |  19 +-
 .../platform/chips-media/wave5/wave5-vpuapi.h |  14 +
 4 files changed, 321 insertions(+), 65 deletions(-)


base-commit: 0b19af378cd5004bdf6bfaf7b3809fbbb0711a9b
-- 
2.43.0

