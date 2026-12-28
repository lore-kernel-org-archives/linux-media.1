Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435275;
	b=QvawHEPSzIpnx51p4fNqd12CW+4N4ahwMqTK/gRbFH6NfEqT/3pZLyWBsUJX/8Yxd5zs
	 RsVcjQnrjC73Zl+oUFIzDZED/jsDRC5rN85ekHZPJ93K5pllOT5onx2CYwLEoMYe+gVzM
	 TaxmYd9VQkkPLrM6CeXhtAO+nD2jNeHzy4VrxDJ5fqqDfOtKKd3Oo/bq6eNWvsaUN0wBb
	 TFgf4+MGEJ9nHRr4OQr6El+Zgs2OJiAOApJgLO9SLw9c3n9lFqriCpCbL+uBM+LH5JEtf
	 wK/N9ezx2hxChlaND0y46di4v8gUyQDrbMaZrptLvBdO0b4EZ4XQq0XmW6XCCSRBeFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435275;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ktFlhXcZAYNRJ6pIAR+u1g/brjGRZACiM6FBczEeaUg=;
	b=Jbnqq50OTlGz+NFYzJvqLYy1y5tgrDhXriTMcVbBDMsMc/LmQxSU0LL/vNGU8mftpuIA
	 zzq2hzayS5mO/mJwIWiYsFEh7LdsfwchPVVXJqJz8jq+cHPgNRIHaiLc/HjXfClplsRAR
	 NjYPRhRRUkqiIjzqEcHImtc9DvBGNrVRp+4VYw5tgzOfBLuhRae7lE8H7Rlm5QCkOECwO
	 YZVpQ1lo1Dwod5fkHg1V+nWuawOudN9jcgtsBEevER/KVrUrrZrkYOrDkH8aCMsErjT1y
	 TMxNYZKVz9aDPD0sfDcwTNvrjWhLAtg9gx9yHd6AS32DMCH38hHZO/eMTccR7ufA8TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=CqvBbrfL;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00E1606A31F
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D00E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=CqvBbrfL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798435268; bh=ktFlhXcZAYNRJ6pIAR+u1g/brjGRZACiM6FBczEeaUg=;
	h=From:To:Cc:Subject:Date;
	b=CqvBbrfLvSf+9RuW2RTnU+FnftYuFedMBOdbyCab/dRmF2PIZJEMZK+VGFdiqq9rw
	 HviDHij5fcl68JeDShq/Wr/mJ0jQUo5/YR1iXed1KoAElB6jPJ40FGcyk89S+lCBXz
	 kr3NDThvn2OW8VXyHjF8O5swsf4pP8lt/w+5tfRA=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 546A1004; Mon, 28 Dec 2026 13:21:06 +0800
X-QQ-mid: xmsmtpt1798435266tjx644rhv
Message-ID: <tencent_EFBC5B133C6E9618C0C4AF7B8F7412CB8E06@qq.com>
X-QQ-XMAILINFO: NT7uTz3cNku2U8Jd5CQMOICNSMb+sbp/XZHyTcQFHGuYeHPQnVHPsu1BkWGYwz
	 ZS8mPkJThIlBaVgxQhrzhSGzL9w1YWax170iIvMr/3g2PELz8KQFO3HUQ5obefMOspfUZ1NwLRMD
	 DqQcBWP1+/i2/7JTGQ6Qq+/c5kGS95RCQemXpDnrhCwjEMZem8H17OTtk9sc/xvIgMGxeVEX8T0Y
	 rPqGVywDdubv9Txu72U6x7Y54hsIhTiVHg02lqlQcyHgofIgJwt6jG4xyVhJKrkpPqFqUe+Lx5rG
	 hVIJxIkLQzsH7B/E6PlJCaOJAkmj5HBl12FEX9A8iW6qF4RqOqVoVNWcDZEnjoqgbh8MACDdA+7t
	 h/Ok2l32Sx16C8tjmDWIj2AMaTSS6qXpoYzYzvFwdmaXsf62eDhDvSStJnNjtxhuAjItHlU6AbOC
	 7S9YGWI508AMSaWNNHIYgva9oNta5NuT/TR+T3phlamfipnOBsumaCd8igp5Z2Xh6n2hm10L4J2/
	 1RgI2CRLGHe4yO6/Kqb4hUFn1REen0Rivo5R7sSnhcb0FHVJDuuyPmRo6+ssbLMaH2XslaUIfnwK
	 DOvIc3ZYqj+suNH6AJqlWSMkgt94BfdieUQIQiNgcoD0/jcjOFK0ueYIECGfacRMsExGB3HennYA
	 nzFolhAOmhuizXYGq7e6roEeF4KeyB0YSURgjAYCnAGYm8ZfcE+CVEbAPtefNGTbW7zuDSadQNsJ
	 wFTAK33xvQaBUSAaCguHeeLWSscGNkSTJFcJ9AMqeT3q+jfrLMAs049eIhfm6egNoivcftCTcBTb
	 wTyI4X6lRM0U7Ucvc543i9ZgDIQ6OiFgP0uPYn8xmx1lX+NBtwg/6CJN4809byxp7Tonv2bEgx5Z
	 kO6FL0+yShOYb5RkfLR+VF6FCpvTxzaRfuKXgKyRDuvPfGKz7CO/+u+storfhkHLEidPZphSaiTQ
	 ydaQ9l+VAQwzsZ1Q6yHFlGhNERYDXwXzt7DtmSEEd7rOg8YmgtQQxa2C1cYFhhDDdQZhmXBKe0db
	 w4qS/WvB2toaoe92kISe74xDfZHZ4+pmx1gPFq55eTJ4+KfameaiO+snsvvhvZdlhOfgv47Q==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Shuai Liu <847807867@qq.com>
To: mchehab@kernel.org,
	linux-media@vger.kernel.org
Cc: syzbot+411cc3d819cd0e8ae553@syzkaller.appspotmail.com
Subject: [PATCH v2] media: dvb_frontend: don't access the adapter in release after unregister
Date: Mon, 28 Dec 2026 13:21:06 +0800
X-OQ-MSGID: <20261228052106.1307412-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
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

An open frontend file keeps the frontend object and its private data
alive via the frontend kref, but nothing pins the adapter: drivers
embed struct dvb_adapter in their own device structure and free it on
disconnect without waiting for the open file to be closed.  ttusb_dec
is such a driver: ttusb_dec_disconnect() calls ttusb_dec_exit_dvb()
and then unconditionally kfree(dec), even when a frontend fd is still
open.

On that final close(), dvb_frontend_release() dereferences the
dangling fe->dvb pointer in the media controller cleanup section:

  BUG: spinlock bad magic on CPU#0, syz-executor229/6030
   lock: 0xffff888026248100, .magic: ffffffff, .owner: <none>/-1, .owner_cpu: -1
   rt_mutex_slowlock+0xe9/0x780 kernel/locking/rtmutex.c:1826
   mutex_lock_nested+0x163/0x1d0 kernel/locking/rtmutex_api.c:580
   dvb_frontend_release+0x1c2/0x4d0 drivers/media/dvb-core/dvb_frontend.c:2942
   __fput+0x41a/0xa70 fs/file_table.c:512
   fput_close_sync+0x11f/0x240 fs/file_table.c:618
   __do_sys_close fs/open.c:1632 [inline]

The ioctl path already refuses to operate on a removed frontend (the
fe->exit check in dvb_frontend_do_ioctl()), but the release path has
no such guard.

Mark the frontend as unregistered in dvb_unregister_frontend() under
frontend_mutex, and skip every fe->dvb access plus the ts_bus_ctrl
driver callback in dvb_frontend_release() for an unregistered
frontend.  Since drivers may only free the adapter after
dvb_unregister_frontend() returns, holding frontend_mutex around the
last-user cleanup also prevents a concurrent close() from touching the
adapter while the driver is tearing it down.

Verified on QEMU with a raw-gadget emulated ttusb_dec device (syzbot
repro): the unpatched kernel hits a lockdep "trying to register
non-static key" warning from mutex_lock_nested() in
dvb_frontend_release() on the freed adapter's mdev_lock; the patched
kernel completes all ten repro iterations plus a live-device close
with zero warnings.

Fixes: f17c403af9bf3dc1 ("media: dvbdev: add a mutex protecting the "mdev" pointer")
Reported-by: syzbot+411cc3d819cd0e8ae553@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=411cc3d819cd0e8ae553
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 drivers/media/dvb-core/dvb_frontend.c | 30 ++++++++++++++++-----------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/drivers/media/dvb-core/dvb_frontend.c b/drivers/media/dvb-core/dvb_frontend.c
index 0286da57f382..00f39e30e119 100644
--- a/drivers/media/dvb-core/dvb_frontend.c
+++ b/drivers/media/dvb-core/dvb_frontend.c
@@ -123,6 +123,7 @@ struct dvb_frontend_private {
 	int quality;
 	unsigned int check_wrapped;
 	enum dvbfe_search algo_status;
+	bool unregistered;
 
 #if defined(CONFIG_MEDIA_CONTROLLER_DVB)
 	struct media_pipeline pipe;
@@ -2927,8 +2928,6 @@ static int dvb_frontend_release(struct inode *inode, struct file *file)
 	struct dvb_frontend_private *fepriv = fe->frontend_priv;
 	int ret;
 
-	dev_dbg(fe->dvb->device, "%s:\n", __func__);
-
 	if ((file->f_flags & O_ACCMODE) != O_RDONLY) {
 		fepriv->release_jiffies = jiffies;
 		mb();
@@ -2938,20 +2937,26 @@ static int dvb_frontend_release(struct inode *inode, struct file *file)
 
 	if (dvbdev->users == -1) {
 		wake_up(&fepriv->wait_queue);
+
+		mutex_lock(&frontend_mutex);
+		if (!fepriv->unregistered) {
 #ifdef CONFIG_MEDIA_CONTROLLER_DVB
-		mutex_lock(&fe->dvb->mdev_lock);
-		if (fe->dvb->mdev) {
-			mutex_lock(&fe->dvb->mdev->graph_mutex);
-			if (fe->dvb->mdev->disable_source)
-				fe->dvb->mdev->disable_source(dvbdev->entity);
-			mutex_unlock(&fe->dvb->mdev->graph_mutex);
-		}
-		mutex_unlock(&fe->dvb->mdev_lock);
+			mutex_lock(&fe->dvb->mdev_lock);
+			if (fe->dvb->mdev) {
+				mutex_lock(&fe->dvb->mdev->graph_mutex);
+				if (fe->dvb->mdev->disable_source)
+					fe->dvb->mdev->disable_source(dvbdev->entity);
+				mutex_unlock(&fe->dvb->mdev->graph_mutex);
+			}
+			mutex_unlock(&fe->dvb->mdev_lock);
 #endif
+			if (fe->ops.ts_bus_ctrl)
+				fe->ops.ts_bus_ctrl(fe, 0);
+		}
+		mutex_unlock(&frontend_mutex);
+
 		if (fe->exit != DVB_FE_NO_EXIT)
 			wake_up(&dvbdev->wait_queue);
-		if (fe->ops.ts_bus_ctrl)
-			fe->ops.ts_bus_ctrl(fe, 0);
 	}
 
 	dvb_frontend_put(fe);
@@ -3099,6 +3104,7 @@ int dvb_unregister_frontend(struct dvb_frontend *fe)
 	dev_dbg(fe->dvb->device, "%s:\n", __func__);
 
 	mutex_lock(&frontend_mutex);
+	fepriv->unregistered = true;
 	dvb_frontend_stop(fe);
 	dvb_remove_device(fepriv->dvbdev);
 
-- 
2.43.0

