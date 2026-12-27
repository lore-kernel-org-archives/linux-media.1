Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355357;
	b=ZkjfhBvsvfrMfZRZ6L9VWHngGMTFmKCmWE7Me76G3gcNKmKDm3x2PKjifM3FPPkn/5Ef
	 LXvLPAovRhz11zV1DBWoaE2tV3uj0mO2jmlP7pww00vkGfOjr2S/uxQVcQf3zLtFl4Otu
	 myaUC2TjEhGXndBa3utRmNYSVM5useLF4JQEUor85hhA0Jj5XbRRTLWAMcvh9U0ybsFF1
	 Gb7yUvoPteWIg7zib3XTmjJLcVvsJ6wS7fhIYS4IuBbtHFNpZsJFvVxFawXI+d64kWA6O
	 VnSlkhoHZNNKBlj6QsiHl5WrkhTyEU7OcxOwOQVSZ0XoY+yAqIZOPkp+QqtCZgGrrIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355357;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r+ZXe0UyCkru1L/Udd9m9ZMO+wHWEy9FRKJV4+RnH8k=;
	b=Ts/YzBxxhIIOi76AGda77zyCgTpFQQ4grQV7L/PIBmOs9sfuswDG0Bu1YAMB8ZOpMzCS
	 ZKMG0q3H9tNCq4sfa4vwqY8o2R3A07s+3E3kGqCYrVwTuT78ucvz0v8nbJirhKe517Tyf
	 Bb4kS52NDCLK8D23b2mftz5gg/mEtZmJNnaQTL2Z9mY0S1r+ybMEDveHtwBo8l040vL8M
	 AlGpP7xyXG3Sg70CGMFigo8qKPmW1MNRoIEEFRBXjalGQ9Eo1YAOAyhxXYvlNz32Izokq
	 cw7W7pwykUImpiBIbW/i9NSgdXw6NtNHMukUrZIXi7/hNWvDxnpPIs8NRxXFzUzK86A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=VNwW5NJD;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FAB606A31A
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 07:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08FAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=VNwW5NJD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798355350; bh=r+ZXe0UyCkru1L/Udd9m9ZMO+wHWEy9FRKJV4+RnH8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VNwW5NJD5X86HJJNxxRVWRpYY2EJwNX9TMXaPVlrDHOG17eyh8szGHkkFLuFEJCCz
	 5rcmnuuQ0f3kg/5B9XeBp/pQf++2HlxB8bfqL5JyBoZp0S2dhYnGWE3rZPoZx64vFJ
	 WyYIJWr3p38XjcSfbcwcMolyWC4VuYsFit5MGN94=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 24822462; Sun, 27 Dec 2026 15:09:08 +0800
X-QQ-mid: xmsmtpt1798355348t81gp882u
Message-ID: <tencent_C21670C9C4C426ACDD59A4C75818E5519A09@qq.com>
X-QQ-XMAILINFO: OBlHcmIAkWj9os3k5rrmyGwbB72ji0JEQD1fkNedL5R+9bTndveAJppHZyxkvu
	 V/9OxpilJ4Qd7HTTMtgH4B0zVtshDEMjOHErkcRuzDW4Uvi9qn4H+1z76lvJ2OAIjiLZPRb8fJy3
	 MNfE7cPx1kHbdculq1wom0t6vE3XX5MHXD1//wc4GnMaraCI+gCjbm9I/NorS6ZXiPUO1H7202+S
	 BuC1jql7KN2u4hIP6bThZ4YCgnUfcJM+2ilKSM1/tA84/ENU+P9ibrF0CAEESUd9H2WdfHMa3dCa
	 dEEKGpJJTHb0yhUOOcRSsEIXyipfQ5fteXJ1tBoldPtKm8Z9ewCsLL1gGfRNG7oA9w7SR134A4gV
	 waCyp3IVYPhjz0xq0ydl9oM375BZfI5nueYW5Kf4yXNez+PS2Oda8J23xStobM2qBT7j3UgDJDpA
	 EwT/MeSYGjAr/Iny278URK8KO/mMAnbq1hD98EhBllrUq47/VJr5IrPjrTtBIGCBIb/A0er/xPFu
	 P3h/YoqudPa+bL+kk2oiL5GPBgg1jDGGwwJ7nXQsbH1CGF/ZuJbvPmuoEtUnaGMr/HZYvgq+C6cE
	 a7ekUIp/FDG6a1qC0d/2igNgUq0fh71jxxhzucEVebYJDYbIRkGH8L5nGkkioz1GiKjLZVwSdQV7
	 zzLOFT3nQ4yaqCpZjMIwMVQz9E3/Pom5uJP+fGkHOyHYQF9N8OHsXNo9YQqHUqu406JL2eLtQhB8
	 BwGHXZpq7Fq+eMv1Zs+/dj5Q35dpy35I5VHzkm+0uPy4uPwlm7sknNYE1XOVEGs6vidG1+HyubiG
	 S6fM8WmESCZdVnEmS64H6YZ3QSFf4v14EciTFpqYADkAeMHz+esrsKBizic9bNO5Anc9G8hKdTis
	 WWAA3k9HYmoHdngITgJmB6VN97DEkz9pZ5yftkYKyintgXVbPtMYHo4CVM+1qfG50yj9bDRLm3/v
	 DqUlyVxwuLlKhN2dvMJZZFBWjSjG/+SP0o6veJ4+hVzYW5MNDZ0g35YLjQDStlLmCYC0WJSmonUv
	 3BCiwFn7+o5go6hZUjJ2MImJKMGrJFWIkIum7Oj3pMi7oXbc1mT6LiZ9a5V5C+0zTqmx7ML9LgmK
	 rei0uX/CLNBDy66RtgwDozQwGl0Q==
X-QQ-XMRINFO: NIY0FsY06mWik60O6xSizP/2tkZG+oPoPQ==
From: Shuai Liu <847807867@qq.com>
To: mchehab@kernel.org,
	linux-media@vger.kernel.org
Cc: syzbot+411cc3d819cd0e8ae553@syzkaller.appspotmail.com
Subject: [PATCH] media: dvb_frontend: don't access the adapter in release after unregister
Date: Sun, 27 Dec 2026 15:09:07 +0800
X-OQ-MSGID: <20261227070907.1030151-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b2f866a.cb0b2b3a.6cf20.0062.GAE@google.com>
References: <6b2f866a.cb0b2b3a.6cf20.0062.GAE@google.com>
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

Reported-by: syzbot+411cc3d819cd0e8ae553@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=411cc3d819cd0e8ae553
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 drivers/media/dvb-core/dvb_frontend.c | 31 +++++++++++++++++----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/media/dvb-core/dvb_frontend.c b/drivers/media/dvb-core/dvb_frontend.c
index 0286da57f382..85e8f542c4b8 100644
--- a/drivers/media/dvb-core/dvb_frontend.c
+++ b/drivers/media/dvb-core/dvb_frontend.c
@@ -123,6 +123,7 @@ struct dvb_frontend_private {
 	int quality;
 	unsigned int check_wrapped;
 	enum dvbfe_search algo_status;
+	bool unregistered;
 
 #if defined(CONFIG_MEDIA_CONTROLLER_DVB)
 	struct media_pipeline pipe;
@@ -2927,7 +2928,8 @@ static int dvb_frontend_release(struct inode *inode, struct file *file)
 	struct dvb_frontend_private *fepriv = fe->frontend_priv;
 	int ret;
 
-	dev_dbg(fe->dvb->device, "%s:\n", __func__);
+	if (!fepriv->unregistered)
+		dev_dbg(fe->dvb->device, "%s:\n", __func__);
 
 	if ((file->f_flags & O_ACCMODE) != O_RDONLY) {
 		fepriv->release_jiffies = jiffies;
@@ -2938,20 +2940,26 @@ static int dvb_frontend_release(struct inode *inode, struct file *file)
 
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
@@ -3099,6 +3107,7 @@ int dvb_unregister_frontend(struct dvb_frontend *fe)
 	dev_dbg(fe->dvb->device, "%s:\n", __func__);
 
 	mutex_lock(&frontend_mutex);
+	fepriv->unregistered = true;
 	dvb_frontend_stop(fe);
 	dvb_remove_device(fepriv->dvbdev);
 
-- 
2.43.0

