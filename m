Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796537883;
	b=MvSp63N7lllmZSguBChVv8B7aL2NM01iweSXepeoTzqY8cMGzi0MzwXdy43IfdyVaSFY
	 d4U12NnkFuPVI017NtdZy8gS6lEyX2XdlltnCqaSmgSvXb27KSwsl1W2iclCHlIT7+eFl
	 zylEttL3od9PqrVoEfuuxv7bL9NX0NBElRocM+7ECF5Mj/qme65vd7ajWo8zH1zpNHKhr
	 joN60a+oFg3bOm4mdr12pvWJt+jmDeCJ6dneZbm0DmvDqAYDdepFcKw4eE95avm6zUA62
	 nPKGWvoLbYxpsmy1xDKfeDM9Y3lDhaimi8e8ZDTHtkqXxuHRx/ZZ7yaWcQ+c6/AqBrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796537883;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fz6jUPenHJNGTjKTyBPQyqLQTC0Dbu6hP3JZfSmgMeU=;
	b=uhllubuq7NsHDw5uHQPPIb1L3DSxq2cSnjRRdJr1c+Uv09zzaCgX2GxC+re9/KHR2lYJ
	 2B54N15isAs/9nzAy7yODdLY0pPZHqKXrQgE50O24rIGqBnMczFq+1KaeMGVIYZrN/iar
	 zFaHyzwWTHwQkN8xi2cigjgQcR0RMe+ScaXNfPYDh3FvnEzv8HCTzaTn1IEbx7I4YL6mq
	 SaY2fwihhU9bYRA2h0X6xAUnL0jbAbrtpKxX2iqbAe8bYv54nxP1qxZf6Sj8irZCGW4Ay
	 PLyLqihRt5Q3264kkdOFcsp3g8GrrZ9WFHYDHAs/a5CFWMhoMvH2wUeHgxfG0aWUnvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Bc8HqvkR;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=bnpgniw4;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC3B606A31F
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 06:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Bc8HqvkR;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=bnpgniw4
DKIM2-Signature: i=1; m=1; t=1796537882; d=talkjune.com; mf=PGIxYXVqem4z
	djN3amN2dXJ1Mzc0YWs3aXFwZ2MzNXJxNXY0ZHdpZzcyN24yenJvd3BsNHFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=; s=
	cf-bounce:rsa-sha256:SrS6ilkLMzZ86HYOkegMNxjsiIQtLajcyOKXIhrGpS9UsLHQwFoC
	yIpkr/WAW2+Fu/a+1R22yBKy+0UPYe9A4Scvgb2QEoHz8ZJkGsQmuF4VXqiVz0FdL5Uj/Nuz
	Z8vxc4y879d8EQV/Uzy7lE1KNPi5WRcUSNfliLmsWWL8LBA8y7RoKYoeoRd2Jwj1FQet+Dus
	yffwP6wAtHYMsczzriv/GunYP1utcIFW+Je9AJWwnTAyc6QhINEyKbTPIZ8g1yYUxsxrkVew
	ENQveCb0OYArfkGjaeo8TO7kUvrpZwoj/woW4mTm3Fv3beOwrkd5wmNcnJ2ZaadhOFFHSgDQ
	sw==;
Message-Instance: m=1; h=sha256:25ZZdoKcP/mI50uKNe8D4MTZtQm1RK1wViJalrpB
	FlM=:oH+DLoJfW7+/M78WQFMtdZ2JOdjsgRLv6oFQ1opFYNg=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796537882; x=1797142682; bh=
	fz6jUPenHJNGTjKTyBPQyqLQTC0Dbu6hP3JZfSmgMeU=; b=Bc8HqvkRRBzB0jPXXSs2mbcwO6R
	Pf7kz+KhfsYjMZ5dcvv21qNHVVQrxxumL+PnahFonq9W92o65AFH/89xVQhp5dlGwsweOZoq6mf
	Eb3B8t3m9b7HAfQuXHVVHfwlniyxLx2rPvB6FMiMepV9pEDbvC+SfSiSCHYcB5HX3mlslttcnc8
	hZA0duvDviaXmEnjlQriucapqY+oUpCbntdizF7MEhpgAks6VX0CbdUvG+c7j7uAyVOFzYJfDJU
	laQ5WWEQD49TOh1n5qLc4QjF8c7/xEQT64matiRj+Tx9/H20LMDSEdn5my+okwBl2CJoyQwyDTQ
	EhqeQDgpTyqo5rA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796537882; x=1797142682; bh=
	fz6jUPenHJNGTjKTyBPQyqLQTC0Dbu6hP3JZfSmgMeU=; b=bnpgniw435eVML7gwOwcD9XKGB2
	EK5FVSgkCK4fB+udAqe9EA7SCOF+EdjKvizK8AGFVXTElbB1nL51rLGV6dFsEfAekNRipFTlX4J
	hxBTMCa3lbeajsThNbDpNx9JgDV6Y75kvXxHtPzgAr5GvfLlBCgH8GliodGMr8XlBDAy9SRuQA7
	9BdWVQ/+4p30rRFZftmsIhOJLVxOCMmvt2SEUaJrjYhmYQsXaros+SSuyAbf4g0ctdoThsnWqEG
	IS8A5q6EHhf/fkgM5BwLBIsIv/trplbAF4ZAYVRFKdQhC8mGOXFWD18AT2VZ/oV948WDvHsLU4f
	icWywog11eQS0EA==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <rQxrxkoLzQoqgRZnW6tYL4fL0F8p88jCJvQr@talkjune.com>
Date: Sun, 06 Dec 2026 06:17:57 +0000
Subject: [PATCH 2/2] media: dmxdev: tie the DVR reader state to the reader's
 own file
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>, linux-media@vger.kernel.org
References: <SnsgmEMRyCBIt1g1CUY61JacjXO4DgN6DMOP@talkjune.com>
In-Reply-To: <SnsgmEMRyCBIt1g1CUY61JacjXO4DgN6DMOP@talkjune.com>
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
Content-Transfer-Encoding: quoted-printable

dvb_dvr_open() gives the DVR ring buffer and the reader slot to an
O_RDONLY file, or to an O_RDWR file on a device without
DMXDEV_CAP_DUPLEX, and with CONFIG_DVB_MMAP that O_RDWR file also gets
the videobuf2 queue. dvb_dvr_release(), dvb_dvr_poll() and
dvb_dvr_mmap() look for that reader through dmxdev->may_do_mmap
instead, a flag shared by all demux and dvr files of the device: each
dvr open clears it, and an O_RDWR dvr open or any demux open sets it.

So while an O_RDWR reader is open, closing an O_WRONLY dvr file stops
and releases the reader's videobuf2 queue and frees the ring buffer
under it, and gives back a reader slot it never took, which lets a
second reader open the device. ctx->buf still points at the reader's
partly filled buffer, so once the reader queues buffers again, the next
packet written to the dvr device goes through the freed buffer:

  BUG: KASAN: slab-use-after-free in vb2_plane_vaddr+0x10a/0x160
  Read of size 4 at addr ffff888003a53014 by task init/52
  Call Trace:
   vb2_plane_vaddr+0x10a/0x160
   dvb_vb2_fill_buffer+0x173/0xa50
   dvb_dmxdev_ts_callback+0x1c2/0x300
   dvb_dmx_swfilter_packet+0xabe/0x16e0
   dvbdmx_write+0x1c4/0x4d0
   dvb_dvr_write+0x16e/0x210
   vfs_write+0x227/0xcd0
  ...
  Freed by task 52:
   kfree+0x1a5/0x370
   __vb2_queue_free.part.0+0x376/0x5f0
   vb2_core_queue_release+0x8d/0x1b0
   dvb_vb2_release+0x77/0xc0
   dvb_dvr_release+0x238/0x430
   __fput+0x2f8/0x9e0

It goes on with a memcpy() to the plane address read from the freed
buffer, then vb2_buffer_done() and list_del() on it.

The DMX_REQBUFS, DMX_QUERYBUF, DMX_EXPBUF, DMX_QBUF and DMX_DQBUF
ioctls don't look at the file at all: any dvr file can work on the
reader's queue, or on a queue that was never initialized when no O_RDWR
reader has opened the device yet. DMX_REQBUFS on an O_RDONLY dvr file
then oopses in vb2_core_reqbufs() on the NULL vb2_queue ops.

Tell the reader from the file's own access mode, as dvb_dvr_open()
does. Only the reader frees the ring buffer and returns the reader
slot, and only an O_RDWR reader can use the streaming ioctls, mmap()
and the videobuf2 poll, and releases the queue. Other files get
-ENOTTY for those ioctls, as without CONFIG_DVB_MMAP. dvb_dvr_open() no
longer changes may_do_mmap, so opening the dvr device doesn't disable
mmap() on demux files anymore.

Found and written with an LLM coding assistant.

Fixes: 0b23498aacc6 ("media: dmxdev: Fix the logic that enables DMA mmap su=
pport")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/media/dvb-core/dmxdev.c | 49 +++++++++++++++++++++++++--------
 1 file changed, 38 insertions(+), 11 deletions(-)

diff --git a/drivers/media/dvb-core/dmxdev.c b/drivers/media/dvb-core/dmxde=
v.c
index 6a825d9bae..9304f1e753 100644
--- a/drivers/media/dvb-core/dmxdev.c
+++ b/drivers/media/dvb-core/dmxdev.c
@@ -113,6 +113,31 @@ static struct dmx_frontend *get_fe(struct dmx_demux *d=
emux, int type)
 	return NULL;
 }
=20
+/*
+ * dvb_dvr_open() gives the DVR ring buffer and the only reader slot to an
+ * O_RDONLY file, or to an O_RDWR file if the device is not duplex. With
+ * CONFIG_DVB_MMAP, such an O_RDWR file also owns the videobuf2 queue.
+ * Tell from the file itself, as other dvr files must not touch that state.
+ */
+static bool dvb_dvr_is_reader(struct dmxdev *dmxdev, struct file *file)
+{
+	switch (file->f_flags & O_ACCMODE) {
+	case O_RDONLY:
+		return true;
+	case O_RDWR:
+		return !(dmxdev->capabilities & DMXDEV_CAP_DUPLEX);
+	default:
+		return false;
+	}
+}
+
+static bool dvb_dvr_is_mmap_reader(struct dmxdev *dmxdev, struct file *fil=
e)
+{
+	return IS_ENABLED(CONFIG_DVB_MMAP) &&
+	       (file->f_flags & O_ACCMODE) =3D=3D O_RDWR &&
+	       dvb_dvr_is_reader(dmxdev, file);
+}
+
 static int dvb_dvr_open(struct inode *inode, struct file *file)
 {
 	struct dvb_device *dvbdev =3D file->private_data;
@@ -130,8 +155,6 @@ static int dvb_dvr_open(struct inode *inode, struct fil=
e *file)
 		return -ENODEV;
 	}
=20
-	dmxdev->may_do_mmap =3D 0;
-
 	/*
 	 * The logic here is a little tricky due to the ifdef.
 	 *
@@ -147,7 +170,6 @@ static int dvb_dvr_open(struct inode *inode, struct fil=
e *file)
 	else if ((file->f_flags & O_ACCMODE) =3D=3D O_RDWR) {
 		if (!(dmxdev->capabilities & DMXDEV_CAP_DUPLEX)) {
 #ifdef CONFIG_DVB_MMAP
-			dmxdev->may_do_mmap =3D 1;
 			need_ringbuffer =3D true;
 #else
 			mutex_unlock(&dmxdev->mutex);
@@ -171,7 +193,7 @@ static int dvb_dvr_open(struct inode *inode, struct fil=
e *file)
 		dmxdev->dvr_buffer.data =3D mem;
 		dmxdev->dvr_buffer.size =3D DVR_BUFFER_SIZE;
 		dvb_ringbuffer_reset(&dmxdev->dvr_buffer);
-		if (dmxdev->may_do_mmap)
+		if (dvb_dvr_is_mmap_reader(dmxdev, file))
 			dvb_vb2_init(&dmxdev->dvr_vb2_ctx, "dvr",
 				     &dmxdev->mutex,
 				     file->f_flags & O_NONBLOCK);
@@ -213,9 +235,8 @@ static int dvb_dvr_release(struct inode *inode, struct =
file *file)
 						dmxdev->dvr_orig_fe);
 	}
=20
-	if (((file->f_flags & O_ACCMODE) =3D=3D O_RDONLY) ||
-	    dmxdev->may_do_mmap) {
-		if (dmxdev->may_do_mmap) {
+	if (dvb_dvr_is_reader(dmxdev, file)) {
+		if (dvb_dvr_is_mmap_reader(dmxdev, file)) {
 			if (dvb_vb2_is_streaming(&dmxdev->dvr_vb2_ctx))
 				dvb_vb2_stream_off(&dmxdev->dvr_vb2_ctx);
 			dvb_vb2_release(&dmxdev->dvr_vb2_ctx);
@@ -1298,6 +1319,12 @@ static int dvb_dvr_do_ioctl(struct file *file,
 	unsigned long arg =3D (unsigned long)parg;
 	int ret;
=20
+	/* Only the mmap reader has a videobuf2 queue to work on */
+	if ((cmd =3D=3D DMX_REQBUFS || cmd =3D=3D DMX_QUERYBUF || cmd =3D=3D DMX_=
EXPBUF ||
+	     cmd =3D=3D DMX_QBUF || cmd =3D=3D DMX_DQBUF) &&
+	    !dvb_dvr_is_mmap_reader(dmxdev, file))
+		return -ENOTTY;
+
 	if (mutex_lock_interruptible(&dmxdev->mutex))
 		return -ERESTARTSYS;
=20
@@ -1355,11 +1382,11 @@ static __poll_t dvb_dvr_poll(struct file *file, pol=
l_table *wait)
=20
 	if (dmxdev->exit)
 		return EPOLLERR;
-	if (dvb_vb2_is_streaming(&dmxdev->dvr_vb2_ctx))
+	if (dvb_dvr_is_mmap_reader(dmxdev, file) &&
+	    dvb_vb2_is_streaming(&dmxdev->dvr_vb2_ctx))
 		return dvb_vb2_poll(&dmxdev->dvr_vb2_ctx, file, wait);
=20
-	if (((file->f_flags & O_ACCMODE) =3D=3D O_RDONLY) ||
-	    dmxdev->may_do_mmap) {
+	if (dvb_dvr_is_reader(dmxdev, file)) {
 		if (dmxdev->dvr_buffer.error)
 			mask |=3D (EPOLLIN | EPOLLRDNORM | EPOLLPRI | EPOLLERR);
=20
@@ -1377,7 +1404,7 @@ static int dvb_dvr_mmap(struct file *file, struct vm_=
area_struct *vma)
 	struct dvb_device *dvbdev =3D file->private_data;
 	struct dmxdev *dmxdev =3D dvbdev->priv;
=20
-	if (!dmxdev->may_do_mmap)
+	if (!dvb_dvr_is_mmap_reader(dmxdev, file))
 		return -ENOTTY;
=20
 	if (dmxdev->exit)
--=20
2.53.0


