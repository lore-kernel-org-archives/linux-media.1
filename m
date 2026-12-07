Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633789;
	b=WKUtNLh19cvV6YBLuUWdadaCVfMwzDGyRj+0blAu3aidtSXQKJuL0/xDW0YHVY3JnnMv
	 r0WpkuqNLAxJRXmmF41ottLPMA80C7tp6iKKbW+G2Rmf8LrD9Qyq2F1ZOQN2HrDq0ZYG7
	 6oIGX3vtBAFOJO4XZuhmQYDsL9mmdv7aPLoZBsg7MfPGgGVjxaN256qzA4v59DdOs+lz/
	 rIqEEC82tX+ZwsNberEJK9zxQUJAX934ejJo5sFZ7MeMrg2ge6EazQ/1DvMpLbxRWgihh
	 /rCSdyx0mbYFs5CKY9vJIVHiEUUc6ebNgD6ZTnKE+Rw4LbvB8GugsT1FOFxXtA0W8Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633789;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YviU5l/GW/n2rxIS/5+0n/6Bqzrg/UGkJyBO5i7TbRs=;
	b=V51qTqYwP2MOsJh3f7/P8AESY+TWfiQVmHQn7zocZLV3QhSyuX6tXMdNQBtgvEOco/dG
	 bt5KsY4aBZeV+Y8bkcZv3z1CizdE0b2uz+HsBr5TS0FTSHxPEG6UQqUW6h9n7q9Bn2J5T
	 1QOFfi8z3FT2RJQ/vL50hlgjl3Ee+tDEs6BbAXkc0wd2UHSxht71HH8EbO1xJMNQIVst1
	 Jw5BEWA5hsqq0AzdMrx8hcV7d4WUuMyhUV9Xs7vNkTFAZ6nihhACTXXzGjzR0pwT85h98
	 9yBOWpRk3uXkKkd4AGlr+Qi0qpMenCVHoiss7olX7vaw4H0FdBt5R9zmphFdqNO0AHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=yW8ZGh9W;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C69A606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 08:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C69A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=yW8ZGh9W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796633784; bh=YviU5l/GW/n2rxIS/5+0n/6Bqzrg/UGkJyBO5i7TbRs=;
	h=From:To:Cc:Subject:Date;
	b=yW8ZGh9W34jxYsXfTWjzIlcGJezucGqB0Cj7JBgp63DMXjPqOEZZQLFdcAi2yFH8L
	 I17PWBCtJWtoglIiix/gR5GMln6D0rpySR1VL9fgzVbI4P9WkPjVaPv3R+vsCConT1
	 I+/4z7cQ3c0ZDiGaA6Nvl+t9eHgGv+AYt87QB+Vo=
Received: from localhost.localdomain ([106.11.30.38])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id D39A7C73; Mon, 07 Dec 2026 16:52:57 +0800
X-QQ-mid: xmsmtpt1796633775t3pv4930j
Message-ID: <tencent_B557F0BA3EADA7B02CAED80F1410C161090A@qq.com>
X-QQ-XMAILINFO: NtvpdyJXE1j9I1kBMRckNMbpLWOAzLS1bqMW01JvUoCi3524kD1HqDkhQSv6GG
	 GSzO3cBInDHn3nAx5uuYrQVhdfZWkVwkqdLgPbCNo6461DNVvfuG7Vt1qFe+6BdDV0yvy0lGzHmR
	 oAZ2qZad4SgH3xGKJevhD2L6XburwFIEvvvxRaegzTpqUkNF5WzYlNMYzQGIj3ZP9zAoiAt01kx3
	 +Bpf1MGnMf+zsjYPGWvjssNBdZH1kAwSGascOGpIsvatl2zZGNLN/H2NQjpow59P/gj/DQewMbT8
	 OLfqB66AG2dwfgXo7NHCF4gAq/0PfG3BUwEMTiDqbL85+0685vQg95w9XS9T7p1+skMRROasoo6l
	 05z6kr2eMnMzJSiNhqlfci9N7cYka1T8KJDPRuj6F2A2HXQl58zaTfPRIpMugAmDCMyWnWXXGNkU
	 tsXL7J5MaC5x2M91G/6auLuEwmUSISupnLuUq9Jeitwh+/UzUM94m9Mk0Y4byEC3BJO2W8mhxqgD
	 m5DSQMokfTCv33xp7Zi40uvYomWAx0q/yTb3ehq2cy86n6LLfvo/OohQPqjz7CT5UTWgKLYDOYsp
	 bpg27Jgk0Qm3+YriMD1N8YdgWdUtck1qkgiUYG3B0MBpi8Krhul24KRSpj8xhzHwmZlD84OHyKTa
	 o+VhSM3pphJKBukb3ScLNAt0p80/RYScyAJYkkqP77kPhQc0xoLduIiBi6h9mZ2dS5/sIaTnENNW
	 1d9oG07DCfp225q+aHV7rlSQTnD7iVPWvyWabH7UFAg16/rDQC1fJSGVPvaYV6AL/yMWVjhnpths
	 qn3a6OSxZAg2RQ4FqJdpBrINGegFjB6iIdWBt1bK4clERZ3uML9pOPQwf0BIVSpQjd4mjYvVp75s
	 nNsNKiBim8bmGrJ9ERfS1YuLkAsskvD6xER3M0Nxj3JBlSeVOdg6nI20bnKw5ZOthcau33Cpr7r8
	 BObyJt6f+HGV1WpPeOLF/djmVxlnGKMEmcZUSXl+E5U8KhthjW6f+YG86UN0QRbI7/pU1LI0rFGz
	 nJFZF0SOpfVHnUXgmO8HC9DAdastn+8hMIbLEL4zc5xr5U1pG8GvjVi08sx/NhbRoiqV6eww==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: neoLsH <906344049@qq.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	syzbot+504c8fb32a90d697fc6a@syzkaller.appspotmail.com
Subject: [PATCH] media: dvb-core: clear feed->ts after releasing it on start failure
Date: Mon,  7 Dec 2026 16:51:05 +0800
X-OQ-MSGID: <20261207085105.7416-2-906344049@qq.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dvb_dmxdev_start_feed() releases the newly allocated TS feed when
tsfeed->set() or tsfeed->start_filtering() fails, but leaves feed->ts
pointing at the released dvb_demux_feed.

The dmxdev_feed stays on the PES filter's feed list while the filter
remains in DMXDEV_STATE_SET, so a later DMX_REMOVE_PID can use the
dangling pointer.  If another handle has reallocated that feed slot as a
section feed, release_ts_feed() releases it a second time and leaves two
handles sharing the same feed and filter.  Closing them then calls
dmx_section_feed_release_filter() with a filter already unlinked from
its feed and dereferences NULL->next.

Clear feed->ts after releasing the feed on both failure paths.

Reproduced on arm64 with CONFIG_DVB_VIDTV using a small program that
opens the demux device three times; without this change closing the
handles reports

  Unable to handle kernel NULL pointer dereference at virtual address
  0000000000000070
  pc : dmx_section_feed_release_filter+0x60/0xf0

With this change the same program closes all handles without a crash.

Fixes: 1cb662a31449 ("V4L/DVB (12275): Add two new ioctls: DMX_ADD_PID and DMX_REMOVE_PID")
Reported-by: syzbot+504c8fb32a90d697fc6a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=504c8fb32a90d697fc6a
Signed-off-by: neoLsH <906344049@qq.com>
---
Qoder assisted with analyzing the syzbot report, preparing the reproducer,
drafting the fix and commit message, and running the tests. The same
three-handle reproducer crashed the unpatched arm64 kernel under QEMU
with vidtv and completed without a crash on the patched kernel.

 drivers/media/dvb-core/dmxdev.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/dvb-core/dmxdev.c b/drivers/media/dvb-core/dmxdev.c
index 6a825d9ba..1ccbaa1c2 100644
--- a/drivers/media/dvb-core/dmxdev.c
+++ b/drivers/media/dvb-core/dmxdev.c
@@ -652,12 +652,14 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
 	ret = tsfeed->set(tsfeed, feed->pid, ts_type, ts_pes, timeout);
 	if (ret < 0) {
 		dmxdev->demux->release_ts_feed(dmxdev->demux, tsfeed);
+		feed->ts = NULL;
 		return ret;
 	}
 
 	ret = tsfeed->start_filtering(tsfeed);
 	if (ret < 0) {
 		dmxdev->demux->release_ts_feed(dmxdev->demux, tsfeed);
+		feed->ts = NULL;
 		return ret;
 	}
 
-- 
2.39.5 (Apple Git-154)

