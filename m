Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894611;
	b=37IHAR/KTosGR/1/G5VBx8e1ob6RVvM8qQGtGIjOALpj0CQ4lpl63bnr16Uohv1VnzIq
	 z5pfj6MRF7DkpvG8IeiFPW0jjFQ9V2D+JHQ8PHvmqGHzwiEl8T8Ikz/2/Tt3LKYsXZj7p
	 YfpxJl8ov1vDL9Wrj+y7L69T6f/SKAKKCZUgX35rgFFDe6d7qH3G6fLMzAlmz2pbLptkh
	 81mR35kfCmPW+2rO/0MHLwVDDftbOHxbC2cC3UVW7JAzzQhju7VhqiRUz0w20hrFyOr+A
	 zZCOrF/myZekqtZO0vqfbm+3pjuj90j0RjXaTKajCsYUJqKZz5rklu5guF5Uh2dBxyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894611;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PjzMjjetxfg5FT4eaNCnHmZCdfrG0hC8KM/4kI/VX/A=;
	b=Bjrd5BTAkpr/BKvPqg/76vkFJqbQxWdSw5gpXCPvqYhF2BAzhsxjheGv7ZIxIreSuu0Z
	 iK360P5VMsMn4DjIADFYuj54aHbt/8Yf3hG2CSoeRhByXk9pUixzlVcaiQGr8Us1rJCfb
	 Trgs17LZRTemTvyaC0fs/DAVB/kdsSzraYRvuxlbygmRUcCOpRRVhRJZ2o8RPpCl4y9QL
	 iUezdCKTgZgfpUSY9jCCSWBm9tC7uFm7lFNtRz1IhPZ20slqBdvkuKHfTIsI0kRiY67dn
	 IaFDNSNgO3tSuva4uLrn4sWszuGD98n9Cc5DUv8PI+7qmB1Kn4OYwDmOTqFsSlElqcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aUzHmZsn;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCCB606A31F;
	Sat,  2 Jan 2027 12:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aUzHmZsn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Pj
	zMjjetxfg5FT4eaNCnHmZCdfrG0hC8KM/4kI/VX/A=; b=aUzHmZsnwPp2ADSOVw
	VqvSMeURdpfL35FNgddwDUtI1QpB6VQssH71blS8m1+tP/rBI5CvdPGgvn8Hy+3t
	xKXW8uuZXfkrAAcLCpB04lHswvMGrEP7OmFY8HR4ok5R6fETdNMxG+Ap0dkm5cqy
	X31w/XMM54CsfFHV1k3FyFz18=
Received: from rog (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDnD73x8zhradifSQ--.32794S2;
	Sat, 02 Jan 2027 20:56:18 +0800 (CST)
From: Wenpeng He <zeknes@163.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Antti Palosaari <crope@iki.fi>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+3790c7c4b737e5e277a5@syzkaller.appspotmail.com
Subject: [PATCH] media: dvb-usb-v2: fix NULL frontend dereference in dvb_usb_start_feed()
Date: Sat,  2 Jan 2027 20:56:10 +0800
Message-ID: <20270102125610.2191767-1-zeknes@163.com>
X-Mailer: git-send-email 2.98.0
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
X-CM-TRANSID:_____wDnD73x8zhradifSQ--.32794S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Gr4xWryfuw47tFWxZw4kXrb_yoWfGw1xpr
	4q9F43tr4UX3Z7Xw4DJwn5Xr98K3Wkta4fKa47Gwn5uF1Sk34fu3WYkrWDtrsYkrWDArsx
	Zw4UG3s8Cr4UGFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Ul385UUUUU=
X-CM-SenderInfo: x2hn0vrv6rljoofrz/xtbC7hIinWs48-KbEQAA3b

In dvb_usbv2_adapter_init(), dvb_usbv2_adapter_dvb_init() registers and
exposes the demux device before dvb_usbv2_adapter_frontend_init() runs
and sets adap->active_fe = -1. Because struct dvb_usb_device is
zero-allocated, adap->active_fe is 0 during this window while adap->fe[0]
is still NULL. If userspace opens the demux device and starts a feed in
this window, dvb_usb_start_feed() sees adap->active_fe != -1 and passes
NULL to d->props->get_stream_config() and d->props->streaming_ctrl(),
causing a NULL pointer dereference (e.g. in
mxl111sf_get_stream_config_mercury()).

In addition, dvb_usb_start_feed() checks adap->active_fe without
synchronizing against dvb_usb_fe_sleep(), which can set active_fe = -1
before ADAP_STREAMING is set and cause an out-of-bounds adap->fe[-1]
access, and dvb_usb_fe_init() leaves active_fe set on error.

Initialize adap->active_fe = -1 and a per-adapter spinlock fe_lock before
registering the DVB adapter. Serialize active_fe, feed_count, and
ADAP_INIT/ADAP_SLEEP/ADAP_STREAMING state transitions under fe_lock,
validate active_fe and adap->fe[active_fe], snapshot the frontend pointer
while holding fe_lock, and reset active_fe to -1 if dvb_usb_fe_init()
fails.

Fixes: e48b2a68617c ("[media] dvb_usb_v2: frontend switching changes")
Reported-by: syzbot+3790c7c4b737e5e277a5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3790c7c4b737e5e277a5
Signed-off-by: Wenpeng He <zeknes@163.com>
---
 drivers/media/usb/dvb-usb-v2/dvb_usb.h      |  3 +
 drivers/media/usb/dvb-usb-v2/dvb_usb_core.c | 64 ++++++++++++++++----
 2 files changed, 55 insertions(+), 12 deletions(-)

diff --git a/drivers/media/usb/dvb-usb-v2/dvb_usb.h b/drivers/media/usb/dvb-usb-v2/dvb_usb.h
index ecdc20d4513..27fbd07edb2 100644
--- a/drivers/media/usb/dvb-usb-v2/dvb_usb.h
+++ b/drivers/media/usb/dvb-usb-v2/dvb_usb.h
@@ -318,6 +318,7 @@ struct usb_data_stream {
  * @max_feed_count: maimum feed count device can handle
  * @active_fe: active frontend
  * @state_bits: status bits
+ * @fe_lock: protects active_fe, feed_count, and state_bits transitions
  * @dvb_adap: adapter dvb_adapter
  * @dmxdev: adapter dmxdev
  * @demux: adapter software demuxer
@@ -340,6 +341,8 @@ struct dvb_usb_adapter {
 #define ADAP_SLEEP               1
 #define ADAP_STREAMING           2
 	unsigned long state_bits;
+	/* protects active_fe, feed_count, and state_bits */
+	spinlock_t fe_lock;
 
 	/* dvb */
 	struct dvb_adapter   dvb_adap;
diff --git a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
index bd86d250433..ab3798d3d09 100644
--- a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
+++ b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
@@ -243,6 +243,8 @@ static int dvb_usb_start_feed(struct dvb_demux_feed *dvbdmxfeed)
 {
 	struct dvb_usb_adapter *adap = dvbdmxfeed->demux->priv;
 	struct dvb_usb_device *d = adap_to_d(adap);
+	struct dvb_frontend *fe;
+	bool start_streaming = false;
 	int ret = 0;
 	struct usb_data_stream_properties stream_props;
 	dev_dbg(&d->udev->dev,
@@ -254,22 +256,33 @@ static int dvb_usb_start_feed(struct dvb_demux_feed *dvbdmxfeed)
 	/* wait init is done */
 	wait_on_bit(&adap->state_bits, ADAP_INIT, TASK_UNINTERRUPTIBLE);
 
-	if (adap->active_fe == -1)
+	spin_lock(&adap->fe_lock);
+	if (adap->active_fe < 0 || adap->active_fe >= MAX_NO_OF_FE_PER_ADAP ||
+	    !adap->fe[adap->active_fe] ||
+	    (adap->feed_count == 0 && test_bit(ADAP_SLEEP, &adap->state_bits))) {
+		spin_unlock(&adap->fe_lock);
 		return -EINVAL;
+	}
+
+	fe = adap->fe[adap->active_fe];
 
 	/* skip feed setup if we are already feeding */
-	if (adap->feed_count++ > 0)
-		goto skip_feed_start;
+	if (adap->feed_count++ == 0) {
+		/* set 'streaming' status bit */
+		set_bit(ADAP_STREAMING, &adap->state_bits);
+		start_streaming = true;
+	}
+	spin_unlock(&adap->fe_lock);
 
-	/* set 'streaming' status bit */
-	set_bit(ADAP_STREAMING, &adap->state_bits);
+	if (!start_streaming)
+		goto skip_feed_start;
 
 	/* resolve input and output streaming parameters */
 	if (d->props->get_stream_config) {
 		memcpy(&stream_props, &adap->props->stream,
 				sizeof(struct usb_data_stream_properties));
-		ret = d->props->get_stream_config(adap->fe[adap->active_fe],
-				&adap->ts_type, &stream_props);
+		ret = d->props->get_stream_config(fe, &adap->ts_type,
+				&stream_props);
 		if (ret)
 			dev_err(&d->udev->dev,
 					"%s: get_stream_config() failed=%d\n",
@@ -305,7 +318,7 @@ static int dvb_usb_start_feed(struct dvb_demux_feed *dvbdmxfeed)
 
 	/* ask device to start streaming */
 	if (d->props->streaming_ctrl) {
-		ret = d->props->streaming_ctrl(adap->fe[adap->active_fe], 1);
+		ret = d->props->streaming_ctrl(fe, 1);
 		if (ret)
 			dev_err(&d->udev->dev,
 					"%s: streaming_ctrl() failed=%d\n",
@@ -331,6 +344,8 @@ static int dvb_usb_stop_feed(struct dvb_demux_feed *dvbdmxfeed)
 {
 	struct dvb_usb_adapter *adap = dvbdmxfeed->demux->priv;
 	struct dvb_usb_device *d = adap_to_d(adap);
+	struct dvb_frontend *fe;
+	bool stop_streaming = false;
 	int ret = 0;
 	dev_dbg(&d->udev->dev,
 			"%s: adap=%d active_fe=%d feed_type=%d setting pid [%s]: %04x (%04d) at index %d\n",
@@ -338,8 +353,14 @@ static int dvb_usb_stop_feed(struct dvb_demux_feed *dvbdmxfeed)
 			adap->pid_filtering ? "yes" : "no", dvbdmxfeed->pid,
 			dvbdmxfeed->pid, dvbdmxfeed->index);
 
-	if (adap->active_fe == -1)
+	spin_lock(&adap->fe_lock);
+	if (adap->active_fe < 0 || adap->active_fe >= MAX_NO_OF_FE_PER_ADAP ||
+	    !adap->fe[adap->active_fe] || !adap->feed_count) {
+		spin_unlock(&adap->fe_lock);
 		return -EINVAL;
+	}
+	fe = adap->fe[adap->active_fe];
+	spin_unlock(&adap->fe_lock);
 
 	/* remove PID from device HW PID filter */
 	if (adap->pid_filtering && adap->props->pid_filter) {
@@ -351,12 +372,17 @@ static int dvb_usb_stop_feed(struct dvb_demux_feed *dvbdmxfeed)
 	}
 
 	/* we cannot stop streaming until last PID is removed */
-	if (--adap->feed_count > 0)
+	spin_lock(&adap->fe_lock);
+	if (--adap->feed_count == 0)
+		stop_streaming = true;
+	spin_unlock(&adap->fe_lock);
+
+	if (!stop_streaming)
 		goto skip_feed_stop;
 
 	/* ask device to stop streaming */
 	if (d->props->streaming_ctrl) {
-		ret = d->props->streaming_ctrl(adap->fe[adap->active_fe], 0);
+		ret = d->props->streaming_ctrl(fe, 0);
 		if (ret)
 			dev_err(&d->udev->dev,
 					"%s: streaming_ctrl() failed=%d\n",
@@ -376,8 +402,10 @@ static int dvb_usb_stop_feed(struct dvb_demux_feed *dvbdmxfeed)
 	usb_urb_killv2(&adap->stream);
 
 	/* clear 'streaming' status bit */
+	spin_lock(&adap->fe_lock);
 	clear_bit(ADAP_STREAMING, &adap->state_bits);
 	smp_mb__after_atomic();
+	spin_unlock(&adap->fe_lock);
 	wake_up_bit(&adap->state_bits, ADAP_STREAMING);
 skip_feed_stop:
 
@@ -560,8 +588,10 @@ static int dvb_usb_fe_init(struct dvb_frontend *fe)
 			fe->id);
 
 	if (!adap->suspend_resume_active) {
-		adap->active_fe = fe->id;
+		spin_lock(&adap->fe_lock);
 		set_bit(ADAP_INIT, &adap->state_bits);
+		adap->active_fe = fe->id;
+		spin_unlock(&adap->fe_lock);
 	}
 
 	ret = dvb_usbv2_device_power_ctrl(d, 1);
@@ -581,8 +611,12 @@ static int dvb_usb_fe_init(struct dvb_frontend *fe)
 	}
 err:
 	if (!adap->suspend_resume_active) {
+		spin_lock(&adap->fe_lock);
+		if (ret < 0)
+			adap->active_fe = -1;
 		clear_bit(ADAP_INIT, &adap->state_bits);
 		smp_mb__after_atomic();
+		spin_unlock(&adap->fe_lock);
 		wake_up_bit(&adap->state_bits, ADAP_INIT);
 	}
 
@@ -599,7 +633,9 @@ static int dvb_usb_fe_sleep(struct dvb_frontend *fe)
 			fe->id);
 
 	if (!adap->suspend_resume_active) {
+		spin_lock(&adap->fe_lock);
 		set_bit(ADAP_SLEEP, &adap->state_bits);
+		spin_unlock(&adap->fe_lock);
 		wait_on_bit(&adap->state_bits, ADAP_STREAMING,
 				TASK_UNINTERRUPTIBLE);
 	}
@@ -620,9 +656,11 @@ static int dvb_usb_fe_sleep(struct dvb_frontend *fe)
 
 err:
 	if (!adap->suspend_resume_active) {
+		spin_lock(&adap->fe_lock);
 		adap->active_fe = -1;
 		clear_bit(ADAP_SLEEP, &adap->state_bits);
 		smp_mb__after_atomic();
+		spin_unlock(&adap->fe_lock);
 		wake_up_bit(&adap->state_bits, ADAP_SLEEP);
 	}
 
@@ -760,6 +798,8 @@ static int dvb_usbv2_adapter_init(struct dvb_usb_device *d)
 		adap = &d->adapter[i];
 		adap->id = i;
 		adap->props = &d->props->adapter[i];
+		adap->active_fe = -1;
+		spin_lock_init(&adap->fe_lock);
 
 		/* speed - when running at FULL speed we need a HW PID filter */
 		if (d->udev->speed == USB_SPEED_FULL &&
-- 
2.98.0

