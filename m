Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694752;
	b=BgR78S2xP8p60k8HHLki4TP8YMmI7og/xf7Dz4K37fnMQHskSXuooczkG4k9UEDwOIAH
	 zmS6AYq51/9C37AJFR1Xmbd06FFRSOd8SXFRqzGq7jyOLV8eSlGvpLkr14eI4SMYJ9ufa
	 Tmt1DBJzTPdUDiEs7EAKTxVXriXovuRbT/o8ytwGHMML8XJ+197Om29llqXm+FwqUDEgY
	 J5lcKKYheOuuF+dfXnjveiXUk9qKb/wF9OrKBXKiJZLmX1bAN+zkwZpOGZBQs6TegR8IX
	 ZlHfvcAkN8Qg2AcSTe+J9AHWnuH66gqMBY0JIeV5CDQJ1nJ5xlVCQeVlEoPBOrdSfXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694752;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qrQpBwml4YkYe2gnZVBnneb/7hWEavCm1Fkhquw7mhg=;
	b=PAMuvZu93Ss11AWSLmpQnipLaJHt6eSXThQSDMt4ukgdqt4ny6Cl8wxdrkV4+u8xrf+o
	 O2viAd12XOHrt61diJeVDseEzoRtObp80j+QczoQV8i7kMnLFIvpG52avthbP8Dutrs2x
	 htd7e/YR3otHublhkZzkjQ7kCkON3g6vX/IkgZ790OvR/m3vOgiwLdgIpmsjB9z/Ykc0A
	 UG6178Ss9h9wCvQ6zUQPxjhYJP8km6mnnBSLk2QMzLAopHTIZrm+XbpXvSA6IvWxs/xKw
	 m2Q/xOD64vTYy8V5Fa13i78XpcueWUN6rKNC/mkYLd3fw+suePlnVrulPwct6eVQbpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=G6wtbtTc;
	arc=none smtp.remote-ip=43.163.128.49
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0604606A68C
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 05:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0604606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=G6wtbtTc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798694741; bh=qrQpBwml4YkYe2gnZVBnneb/7hWEavCm1Fkhquw7mhg=;
	h=From:To:Cc:Subject:Date;
	b=G6wtbtTcukpRuevBn+FWWWfwDJR161vHQdKYMvFlZCJpyr1OOw2xmMuOuL5AbdmOy
	 3KSmvBcogepEQq8IYFBcoYWuBEsFqFhwHh2v3lyt3AgYE2U3iSk87wRwVgfgEGXvcw
	 sPQcUYW7axwliLuyA5XOLfu7MUwE8h5cieBjxAAg=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 666372FF; Thu, 31 Dec 2026 13:25:38 +0800
X-QQ-mid: xmsmtpt1798694738t5v0vbf2o
Message-ID: <tencent_C88ADCFDA4555898E4CB9ACE71CFC4702609@qq.com>
X-QQ-XMAILINFO: MZtEYADUG4Agbfr8RyDj16gVn3Xf4hBdVSgMJqtNBsCdcuQPEyZatdwNyEqyyK
	 XuQ5+qJod4PwFtkX2//sPsmtdD/0hJLlbYYzpwWb7Qnvc2PupbQxbaXTEiiHnTxfMjUDdTalp01C
	 OsA6iJKCx+/god+kt22vUh7Ws348NWZ0f+z9sdbUZdnG2DYY19P1OO8ZIxrDVFifFRTRXt6KSgyO
	 UCqyTNL4INFF5lRvV94lq8N8bB1rvdWGK8LjW/OWv7bSf2AnzP77OYvURaiB9YZhQoZKin+imMj5
	 oUZbFbezf8CnlFBgumepFbvlW4S6w6xBjQ7p7vh96MZtuSl+WwnULj9d2s6dFDCKF1pfjBNCEL5n
	 pRlODAlyHOckvmBmNA2CqEOrmUBK7L9VGtAK1FFYbqKpfqCGX6hVaEDPcmwKHNIqmHxQ/6v5MhXe
	 xwD1eJ51t3D2zM/TYdyNZdwq+9KeZmcv0tN+3tr8fvdN7FZJOumwCej/0EuIL0xKw+SNQz+tNAvZ
	 daQwH91WiPHXfS1EtjvCcQ6DYtT2lHj5lWCZAq1p9CnptBJkoD9l4d5zlS431RpFAzUyGtzCIRQV
	 asxZa8nSNa49dcEGmI6sJAOV+4MPBQlP++cgzy/PBjeqi7An72Dfue9rQc5cwmFx9/1mxKNvr9fg
	 c+LeT4RIABPGe/rgsItsgYfuQlj7heLQ6ef/cSTjk9m0vdsTqUBAtZ0hb/dtgeAzUF3G64gZ6Lon
	 0snzHxoV3CfeRtQb7r44AtXUN0CMmP4y+bb56KevfAiTpOJyWGywZW7f7TlcukG3hGopLxSAiOLD
	 +NsyUxYBVIg9ZbvhQoD4oSqZc6kxw2gKbJluyK6vpKiS/4/l9C1q9MXklVQaUtKRXGFYNA4klwQP
	 D1fR0gbZj1VxWlSncR9K9UZCHCxDCyUit4whjopaOJr2HUDzoS7BdoaGiVL0unu/HZ78nO0Rap08
	 3C7d02KTzdX4WaLC4YYDnaVCFtAcXGR6Pns4JseXiz4EIvR4ck9npYydG5FM/mdqArRf7XRQue0w
	 Lm3oPV+xCqRN/Zrz6raSpg7+fndfzlW2OrDy00gT14wC7Z/LGlSFgXC2EJ3RPt4nVIprjGRyW62b
	 XMsh1Z1uoELJWx1nE=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Shuai Liu <847807867@qq.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	sakari.ailus@linux.intel.intel.com,
	laurent.pinchart@ideasonboard.com,
	hverkuil+cisco@kernel.org,
	m.szyprowski@samsung.com,
	mark.brown@kernel.org,
	syzbot+3c0566c79f8808a9b313@syzkaller.appspotmail.com,
	syzbot+ce89b1d0cca4a6feb390@syzkaller.appspotmail.com
Subject: [PATCH] media: mc: fix request object double unbind on concurrent teardown
Date: Thu, 31 Dec 2026 13:25:38 +0800
X-OQ-MSGID: <20261231052538.1552860-1-847807867@qq.com>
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

A request-scoped v4l2_ctrl_handler is linked on two lists owned by
different parties: its req_obj is linked on the request's objects list,
while the handler itself is linked on the main control handler's
requests list. If userspace closes the video node fd and the request fd
concurrently, v4l2_ctrl_handler_free_request() (from the video device
release) and media_request_clean() (from the request release) can race
on the same media_request_object:

  - both call media_request_object_unbind(), which reads obj->req
    before taking req->lock and never re-checks it under the lock, so
    both proceed to list_del() the same already unlinked node:

      list_del corruption, ffff888061516918->next is LIST_POISON1
      CPU: 3 UID: 0 PID: 6010 Comm: syz.0.50
      Call Trace:
       <TASK>
       media_request_object_unbind+0x66/0x4d0
       media_request_clean+0x11e/0x480
       media_request_put+0x98/0x1e0
       media_request_close+0x3b/0x50
       __fput+0x41a/0xa70
       fput_close_sync+0x11f/0x240
       filp_close_sync+0x6e/0xa0
       __se_sys_close_range fs/file.c:919 [inline]
       __x64_sys_close_range+0x66/0xc0
      </TASK>

  - and both drop the single object reference left after the request
    update, so the second media_request_object_put() underflows the
    kref and frees the object (its v4l2_ctrl_handler included) while
    the other path is still using it.

syzbot reproduced this with an S_EXT_CTRLS carrying
V4L2_CTRL_WHICH_REQUEST_VAL on a freshly allocated request followed by
two concurrent close_range() calls covering all descriptors.

Fix this by:

  - making media_request_object_unbind() re-check obj->req under
    req->lock and return whether it actually performed the unbind, so
    only the winner unlinks the object and runs its unbind callback
    while the losers leave the object alone;

  - having media_request_clean() take the objects off req->objects one
    at a time under the request lock, pinning each with a temporary
    reference so the concurrent teardown cannot free the object behind
    our back;

  - making v4l2_ctrl_handler_free_request() unlink the request handlers
    one at a time under the handler lock and pin them the same way;

  - dropping the WARN_ON(!req) from unbind: returning false for an
    already unbound object is now a normal outcome.

Exactly one teardown path unbinds each object and consumes its last
reference, whichever runs first.

Reproduced with the syzbot C reproducer on a QEMU vicodec setup: on
an unpatched kernel the race shows up within minutes as WARN_ON(!req)
in media_request_object_unbind(), a refcount underflow in
media_request_object_put() and WARN_ON(req->num_incomplete_objects) in
media_request_clean(); with this patch 25 minutes of continuous runs
stay clean.

Reported-by: syzbot+3c0566c79f8808a9b313@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3c0566c79f8808a9b313
Reported-by: syzbot+ce89b1d0cca4a6feb390@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ce89b1d0cca4a6feb390
Fixes: 6fa6f831f095 ("media: v4l2-ctrls: add core request support")
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 .../media/common/videobuf2/videobuf2-core.c   | 12 ++---
 drivers/media/mc/mc-request.c                 | 44 ++++++++++++++++---
 drivers/media/v4l2-core/v4l2-ctrls-request.c  | 26 ++++++++---
 include/media/media-request.h                 | 10 +++--
 4 files changed, 71 insertions(+), 21 deletions(-)

diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
index a8d37961d980..f988b0eaa650 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -1256,8 +1256,8 @@ void vb2_buffer_done(struct vb2_buffer *vb, enum vb2_buffer_state state)
 	atomic_dec(&q->owned_by_drv_count);
 
 	if (state != VB2_BUF_STATE_QUEUED && vb->req_obj.req) {
-		media_request_object_unbind(&vb->req_obj);
-		media_request_object_put(&vb->req_obj);
+		if (media_request_object_unbind(&vb->req_obj))
+			media_request_object_put(&vb->req_obj);
 	}
 
 	spin_unlock_irqrestore(&q->done_lock, flags);
@@ -1811,8 +1811,8 @@ static void __vb2_buf_cancel(struct vb2_buffer *vb)
 	__vb2_dqbuf(vb);
 
 	if (vb->req_obj.req) {
-		media_request_object_unbind(&vb->req_obj);
-		media_request_object_put(&vb->req_obj);
+		if (media_request_object_unbind(&vb->req_obj))
+			media_request_object_put(&vb->req_obj);
 	}
 	if (vb->request)
 		media_request_put(vb->request);
@@ -2273,8 +2273,8 @@ int vb2_core_dqbuf(struct vb2_queue *q, unsigned int *pindex, void *pb,
 	__vb2_dqbuf(vb);
 
 	if (WARN_ON(vb->req_obj.req)) {
-		media_request_object_unbind(&vb->req_obj);
-		media_request_object_put(&vb->req_obj);
+		if (media_request_object_unbind(&vb->req_obj))
+			media_request_object_put(&vb->req_obj);
 	}
 	if (vb->request)
 		media_request_put(vb->request);
diff --git a/drivers/media/mc/mc-request.c b/drivers/media/mc/mc-request.c
index e1387f039780..f98edf0fdab7 100644
--- a/drivers/media/mc/mc-request.c
+++ b/drivers/media/mc/mc-request.c
@@ -38,15 +38,36 @@ media_request_state_str(enum media_request_state state)
 
 static void media_request_clean(struct media_request *req)
 {
-	struct media_request_object *obj, *obj_safe;
+	struct media_request_object *obj;
+	unsigned long flags;
 
 	/* Just a sanity check. No other code path is allowed to change this. */
 	WARN_ON(req->state != MEDIA_REQUEST_STATE_CLEANING);
 	WARN_ON(req->updating_count);
 	WARN_ON(req->access_count);
 
-	list_for_each_entry_safe(obj, obj_safe, &req->objects, list) {
-		media_request_object_unbind(obj);
+	/*
+	 * Take one object off the shared list at a time while holding the
+	 * request lock, and finish unbinding it after dropping the lock. The
+	 * temporary reference taken under the lock keeps the object alive,
+	 * and media_request_object_unbind() decides which of the concurrent
+	 * teardown paths unbinds it and drops its request reference.
+	 */
+	for (;;) {
+		spin_lock_irqsave(&req->lock, flags);
+		obj = list_first_entry_or_null(&req->objects,
+					       struct media_request_object,
+					       list);
+		if (obj) {
+			list_del_init(&obj->list);
+			media_request_object_get(obj);
+		}
+		spin_unlock_irqrestore(&req->lock, flags);
+		if (!obj)
+			break;
+
+		if (media_request_object_unbind(obj))
+			media_request_object_put(obj);
 		media_request_object_put(obj);
 	}
 
@@ -432,16 +453,26 @@ int media_request_object_bind(struct media_request *req,
 }
 EXPORT_SYMBOL_GPL(media_request_object_bind);
 
-void media_request_object_unbind(struct media_request_object *obj)
+/*
+ * Unbind an object from its request. Returns true if this call performed
+ * the unbind; on false the caller must not put its request reference, as
+ * a concurrent unbind already did.
+ */
+bool media_request_object_unbind(struct media_request_object *obj)
 {
 	struct media_request *req = obj->req;
 	unsigned long flags;
 	bool completed = false;
 
-	if (WARN_ON(!req))
-		return;
+	if (!req)
+		return false;
 
 	spin_lock_irqsave(&req->lock, flags);
+	if (obj->req != req) {
+		/* Another path unbound the object concurrently. */
+		spin_unlock_irqrestore(&req->lock, flags);
+		return false;
+	}
 	list_del(&obj->list);
 	obj->req = NULL;
 
@@ -474,6 +505,7 @@ void media_request_object_unbind(struct media_request_object *obj)
 		obj->ops->unbind(obj);
 	if (completed)
 		media_request_put(req);
+	return true;
 }
 EXPORT_SYMBOL_GPL(media_request_object_unbind);
 
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-request.c b/drivers/media/v4l2-core/v4l2-ctrls-request.c
index 5c2fc767c6a6..7712241bf43c 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-request.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-request.c
@@ -27,7 +27,7 @@ void v4l2_ctrl_handler_init_request(struct v4l2_ctrl_handler *hdl)
 /* Free the request-related fields in a control handler */
 void v4l2_ctrl_handler_free_request(struct v4l2_ctrl_handler *hdl)
 {
-	struct v4l2_ctrl_handler *req, *next_req;
+	struct v4l2_ctrl_handler *req;
 
 	/*
 	 * Do nothing if this isn't the main handler or the main
@@ -40,12 +40,26 @@ void v4l2_ctrl_handler_free_request(struct v4l2_ctrl_handler *hdl)
 		return;
 
 	/*
-	 * If the main handler is freed and it is used by handler objects in
-	 * outstanding requests, then unbind and put those objects before
-	 * freeing the main handler.
+	 * Unlink the request handlers one at a time while holding the
+	 * handler lock, and pin each object with a temporary reference so
+	 * that the request release racing with this teardown cannot free the
+	 * object before the unbind below is done with it.
 	 */
-	list_for_each_entry_safe(req, next_req, &hdl->requests, requests) {
-		media_request_object_unbind(&req->req_obj);
+	for (;;) {
+		mutex_lock(hdl->lock);
+		req = list_first_entry_or_null(&hdl->requests,
+					       struct v4l2_ctrl_handler,
+					       requests);
+		if (req) {
+			list_del_init(&req->requests);
+			media_request_object_get(&req->req_obj);
+		}
+		mutex_unlock(hdl->lock);
+		if (!req)
+			break;
+
+		if (media_request_object_unbind(&req->req_obj))
+			media_request_object_put(&req->req_obj);
 		media_request_object_put(&req->req_obj);
 	}
 }
diff --git a/include/media/media-request.h b/include/media/media-request.h
index 43ed18c11b51..f67a6e3a5122 100644
--- a/include/media/media-request.h
+++ b/include/media/media-request.h
@@ -401,9 +401,12 @@ int media_request_object_bind(struct media_request *req,
  *
  * @obj: The object
  *
- * Unbind the media request object from the request.
+ * Unbind the media request object from the request. Returns true if the
+ * object was bound and has been unbound by this call, false if it was
+ * already unbound by a concurrent unbind (the caller must then not put
+ * its request reference, as the winner of the unbind took care of it).
  */
-void media_request_object_unbind(struct media_request_object *obj);
+bool media_request_object_unbind(struct media_request_object *obj);
 
 /**
  * media_request_object_complete - Mark the media request object as complete
@@ -467,8 +470,9 @@ static inline int media_request_object_bind(struct media_request *req,
 	return 0;
 }
 
-static inline void media_request_object_unbind(struct media_request_object *obj)
+static inline bool media_request_object_unbind(struct media_request_object *obj)
 {
+	return false;
 }
 
 static inline void media_request_object_complete(struct media_request_object *obj)
-- 
2.43.0

