Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348973;
	b=H2MK3bwHPZFb8VlEbzuAPIuKwYMb+iLObDatPYSEOkUeSdChr1cVWpCvp3KuUQCRs8go
	 ecqh2FXBG6SjvrIM24Pon2TmHzef9yWURX6Ct33MYriyCC6DtPy1nWVlKCBGQuNlNofEY
	 BS0UfWFWvpuxIq8fBd9iSYIejFZaZc1lz3q35iXGf8qC+b6ndOp373aylK+p3d4RTwyqJ
	 TxAc5vAUKuZ0zxXhSUnTb78QouNUXkWOoXg0dOOlWlKDlb78FPlQ053iG9fjO5HCKrk/W
	 uWmYBsqI/WdhbuBSmCgiC0Btj4Y7bCqOF3yKPci93O2GshBHypfFX4CsXApBPFtTxUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0WPzVTjRswroAvgIlBfRPaF/tt1zrvi1mPkWfcb+1WI=;
	b=povrDF0JR8aEA4VYjzBGpaO2FMoc3jeQVE4hUReEeCLxL0p1Sk9Iw5gIyMDMlMzBPBob
	 ZOctNGNusIgvhu7F3QocYaakSdL4IqaoJcZsTVKtEft3TKc4U5VlZEmxC9Q8zyOODJErx
	 YPhnnTnIiUHKYEwSRNtHFKhmUCvr6zunSN5qP3FHM7udVeu3iybRRuvXfuw497yH7sGBy
	 8GkZ6o61dcgAvylfanSgh82qgCQnQKdoJ4oHQdaMMPblurLfmniUhRqTnvz1gNUoa2jTG
	 l4gOiJtx+iXL+Q1pm40FoqeTvvokvfQUZs1oikEGFZTMBedYfGuAizsLUFa/Ai6EoGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+51s87b;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9821F606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9821F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+51s87b
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2005089eec.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 07:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348972; x=1797953772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0WPzVTjRswroAvgIlBfRPaF/tt1zrvi1mPkWfcb+1WI=;
        b=V+51s87bsf2OwO/mDLoAOOYW2HG3YVVFa78xFb4tajhoufIrR0kRFLd1BoYw+DTQRQ
         Ud9ZuZTjLOe4MJ52GX9ddDK8EQJxawBeeFrCJoyyfDGugabypCiGec3gqva2TLaiSUHe
         3gPeFuUTcm9oJts2DZpEwIHU36JuM3dsakApMODNeRAv4g5CcAIWmGPSeSJ3GMnDwOmo
         JH5Bhke4qpntWSoTVGrUA1g4KXmcLuiuzTFrqciLs+hAv0+AB9VXaPTH73qS1xfAfL02
         rm5qHjtGTP5o1sFNSWfdQ75KwGMb8xAjj+ys8T+pMjOe66EltdyOlD1Qzkovmr8MOmuK
         1GXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348972; x=1797953772;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0WPzVTjRswroAvgIlBfRPaF/tt1zrvi1mPkWfcb+1WI=;
        b=Ky1hSOxAmR1lS1eVTAxRNInYRoOO7CQ9m9+ixa6s0DQzGeKy/Y40o8tmUtMN4HPg0i
         Ob6V1DQ4EiOVBbMBvw/ivViNqIEpx/afhKz/M6BKj3szcy0A6ak+VMwIkEf7qwYY10n/
         2MnwB22giOdl6W7nHiNI70OZ1hzx2l2IIETveF9no9zomfSARSiCwNJIM8d2AtAfrubO
         AL1/mk4wBDUeODMkiDZ9m23zGrHgaDRiUO+/nkJccqAotrTaDpF/u8pEkV/PxjHXEyEa
         JxKh9bk4j/YYRQgrJ2x6zR0OZesf3Yz3Z3qyWo5+0wXduhJfC7gTCFwIlRyIwyStUvtP
         x65A==
X-Gm-Message-State: AB4q+uEwHL8kpVu+lTCwJDTHoDLeAtjaNocdJLJqh8CEuaD0HBC4uvv/
	bmUMt2eY6tnkE5/vHJ4VZnd+Jw+j44wZTYfuejYYWX70Atj8ngq9A/4U
X-Gm-Gg: AZFdTZegZQg1uCqBuCaCl22Tm5dVj8fhAd/PL5u3ezC0/B9a5t2/msepVcUDdPI4bYH
	8n5vGQOVloIJK+Si+dchczSrr2d1OG9bFdjFk0ZdWqGfop6X7vpKhcovvlmRHobGghPwteiJj7Y
	OaEBjbF+1YOgju/1UDHhk9+8rSOTtMC4Pw1DaCvbSx0EE8fCLeN1LElJMqIsFdToneB6vBlOD0k
	opQS1dqr0GcaoWWOw8tTuxhhLsqXwKIcgLxN6ZEM/UNTad7d1NQKOGep7PlIBUTfNjjDGVYXBe8
	/nMoz/PpDTbSfNBV3eTb27ddgv7xowThsBoz4FACpH2SmtheJn7nm23cqel0xsT/kOEMhN2sgx7
	RN8K6hBFwQrErUvAYBbxFBTzmxHmNfyBgWRY0rtD/2BpNMyzaon2qWwCOqwvdukU3rGndRDnVj5
	XT+WuEYA+v6WXIigrtTIEmmE4gqZo4IFVkAFA7KQMgXV1b6uIM+fQA9TbXrRMCOJ5JnEj3Or1NN
	H/VLifzThjFmTe+gb0lEgVXl52cf2qVx8juO86RmeCn7QC5jVvQv7peqw+N2knV8xzoCkA9FbkY
	nfXiLcxk1KEzb/DnK1/MP9ZC2IFB3w0x2WoHKjRnJSoZ3veyKFA=
X-Received: by 2002:a05:7300:8cac:b0:389:ef53:aa29 with SMTP id 5a478bee46e88-389fc953028mr12425779eec.22.1797348971541;
        Tue, 15 Dec 2026 07:36:11 -0800 (PST)
Received: from localhost.localdomain ([47.251.242.152])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm5048823eec.5.2026.12.15.07.36.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 07:36:11 -0800 (PST)
From: Shuai Liu <shuailiu.dev@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+df088ca5706662932a26@syzkaller.appspotmail.com,
	Shuai Liu <shuailiu.dev@gmail.com>
Subject: [PATCH] media: mc/v4l2-ctrls: serialize request unbind with handler teardown
Date: Tue, 15 Dec 2026 23:34:40 +0800
Message-ID: <20261215153440.82301-1-shuailiu.dev@gmail.com>
X-Mailer: git-send-email 2.54.0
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

When v4l2_ctrl_handler_free_request() runs concurrently with
media_request_clean() (for example, when a video device file descriptor
and a media request file descriptor are closed concurrently, triggering
media_request_release(), or when a handler is freed outside
req_queue_mutex concurrently with MEDIA_REQUEST_IOC_REINIT):

1. media_request_clean() iterates req->objects with
   list_for_each_entry_safe() without holding req->lock. If
   v4l2_ctrl_handler_free_request() concurrently unbinds and frees the
   next object, media_request_clean() dereferences a poisoned list
   entry (LIST_POISON1) or freed memory.

2. v4l2_ctrl_handler_free_request() iterates hdl->requests without
   holding hdl->lock and without pinning the bound media_request. If
   media_request_clean() clears obj->req under req->lock before
   v4l2_ctrl_request_unbind() removes the handler from hdl->requests,
   v4l2_ctrl_handler_free_request() calls media_request_object_unbind()
   on an object whose req is already NULL, triggering WARN_ON(!req) in
   media_request_object_unbind() as well as double unbind/put and
   potential use-after-free of req, obj, or main_hdl.

Fix this by:
- Taking req->lock once in media_request_clean() to clear obj->req,
  account incomplete objects, and splice req->objects onto a local list
  before invoking each object's unbind callback and dropping its
  binding reference outside the lock.
- Adding media_request_get_unless_zero() and
  media_request_object_try_unbind(), which verifies obj->req == req
  under req->lock and returns whether the caller actually unbound the
  object and owns dropping the binding reference.
- Serializing v4l2_ctrl_handler_free_request() with hdl->lock: hold
  temporary references on obj and req (via
  media_request_get_unless_zero()) before calling
  media_request_object_try_unbind(), and if media_request_clean() is
  already unbinding the object, wait for v4l2_ctrl_request_unbind()
  (using list_del_init_careful(), smp_mb(), and wake_up_var()) to
  remove req_hdl from hdl->requests before freeing the main handler.

Reported-by: syzbot+df088ca5706662932a26@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=df088ca5706662932a26
Fixes: 10905d70d788 ("media: media-request: implement media requests")
Fixes: 6fa6f831f095 ("media: v4l2-ctrls: add core request support")
Signed-off-by: Shuai Liu <shuailiu.dev@gmail.com>
---
 drivers/media/mc/mc-request.c                | 50 ++++++++++++++----
 drivers/media/v4l2-core/v4l2-ctrls-request.c | 54 ++++++++++++++++----
 include/media/media-request.h                | 46 +++++++++++++++++
 3 files changed, 130 insertions(+), 20 deletions(-)

diff --git a/drivers/media/mc/mc-request.c b/drivers/media/mc/mc-request.c
index e1387f039..c6f545e7e 100644
--- a/drivers/media/mc/mc-request.c
+++ b/drivers/media/mc/mc-request.c
@@ -39,22 +39,36 @@ media_request_state_str(enum media_request_state state)
 static void media_request_clean(struct media_request *req)
 {
 	struct media_request_object *obj, *obj_safe;
+	LIST_HEAD(objects);
+	unsigned long flags;
 
+	spin_lock_irqsave(&req->lock, flags);
 	/* Just a sanity check. No other code path is allowed to change this. */
 	WARN_ON(req->state != MEDIA_REQUEST_STATE_CLEANING);
 	WARN_ON(req->updating_count);
 	WARN_ON(req->access_count);
 
-	list_for_each_entry_safe(obj, obj_safe, &req->objects, list) {
-		media_request_object_unbind(obj);
-		media_request_object_put(obj);
+	list_for_each_entry(obj, &req->objects, list) {
+		WRITE_ONCE(obj->req, NULL);
+		if (!obj->completed)
+			req->num_incomplete_objects--;
 	}
+	list_splice_init(&req->objects, &objects);
 
 	req->updating_count = 0;
 	req->access_count = 0;
 	WARN_ON(req->num_incomplete_objects);
 	req->num_incomplete_objects = 0;
 	req->manual_completion = false;
+	spin_unlock_irqrestore(&req->lock, flags);
+
+	list_for_each_entry_safe(obj, obj_safe, &objects, list) {
+		list_del_init(&obj->list);
+		if (obj->ops->unbind)
+			obj->ops->unbind(obj);
+		media_request_object_put(obj);
+	}
+
 	wake_up_interruptible_all(&req->poll_wait);
 }
 
@@ -413,7 +427,7 @@ int media_request_object_bind(struct media_request *req,
 		    req->state != MEDIA_REQUEST_STATE_QUEUED))
 		goto unlock;
 
-	obj->req = req;
+	WRITE_ONCE(obj->req, req);
 	obj->ops = ops;
 	obj->priv = priv;
 	obj->mdev = req->mdev;
@@ -432,18 +446,20 @@ int media_request_object_bind(struct media_request *req,
 }
 EXPORT_SYMBOL_GPL(media_request_object_bind);
 
-void media_request_object_unbind(struct media_request_object *obj)
+bool media_request_object_try_unbind(struct media_request *req,
+				     struct media_request_object *obj)
 {
-	struct media_request *req = obj->req;
 	unsigned long flags;
 	bool completed = false;
 
-	if (WARN_ON(!req))
-		return;
-
 	spin_lock_irqsave(&req->lock, flags);
-	list_del(&obj->list);
-	obj->req = NULL;
+	if (obj->req != req) {
+		spin_unlock_irqrestore(&req->lock, flags);
+		return false;
+	}
+
+	list_del_init(&obj->list);
+	WRITE_ONCE(obj->req, NULL);
 
 	if (req->state == MEDIA_REQUEST_STATE_COMPLETE)
 		goto unlock;
@@ -474,6 +490,18 @@ void media_request_object_unbind(struct media_request_object *obj)
 		obj->ops->unbind(obj);
 	if (completed)
 		media_request_put(req);
+	return true;
+}
+EXPORT_SYMBOL_GPL(media_request_object_try_unbind);
+
+void media_request_object_unbind(struct media_request_object *obj)
+{
+	struct media_request *req = READ_ONCE(obj->req);
+
+	if (WARN_ON(!req))
+		return;
+
+	WARN_ON(!media_request_object_try_unbind(req, obj));
 }
 EXPORT_SYMBOL_GPL(media_request_object_unbind);
 
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-request.c b/drivers/media/v4l2-core/v4l2-ctrls-request.c
index 5c2fc767c..ec4b1513f 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-request.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-request.c
@@ -9,6 +9,7 @@
 
 #include <linux/export.h>
 #include <linux/slab.h>
+#include <linux/wait_bit.h>
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-dev.h>
 #include <media/v4l2-ioctl.h>
@@ -27,27 +28,59 @@ void v4l2_ctrl_handler_init_request(struct v4l2_ctrl_handler *hdl)
 /* Free the request-related fields in a control handler */
 void v4l2_ctrl_handler_free_request(struct v4l2_ctrl_handler *hdl)
 {
-	struct v4l2_ctrl_handler *req, *next_req;
-
 	/*
-	 * Do nothing if this isn't the main handler or the main
-	 * handler is not used in any request.
+	 * Do nothing if this isn't the main handler.
 	 *
 	 * The main handler can be identified by having a NULL ops pointer in
 	 * the request object.
 	 */
-	if (hdl->req_obj.ops || list_empty(&hdl->requests))
+	if (hdl->req_obj.ops)
 		return;
 
 	/*
 	 * If the main handler is freed and it is used by handler objects in
 	 * outstanding requests, then unbind and put those objects before
 	 * freeing the main handler.
+	 *
+	 * Serialize with concurrent media_request_clean() (from request
+	 * release or MEDIA_REQUEST_IOC_REINIT): while hdl->lock is held and a
+	 * request handler is still on hdl->requests, its
+	 * v4l2_ctrl_request_unbind() cannot have completed yet, so neither
+	 * req_hdl nor its bound media_request can have been freed.
 	 */
-	list_for_each_entry_safe(req, next_req, &hdl->requests, requests) {
-		media_request_object_unbind(&req->req_obj);
-		media_request_object_put(&req->req_obj);
+	mutex_lock(hdl->lock);
+	while (!list_empty(&hdl->requests)) {
+		struct v4l2_ctrl_handler *req_hdl =
+			list_first_entry(&hdl->requests,
+					 struct v4l2_ctrl_handler, requests);
+		struct media_request_object *obj = &req_hdl->req_obj;
+		struct media_request *req = READ_ONCE(obj->req);
+
+		media_request_object_get(obj);
+		if (!req || !media_request_get_unless_zero(req)) {
+			/*
+			 * The object is already being unbound by
+			 * media_request_clean(). Wait for its
+			 * v4l2_ctrl_request_unbind() to remove req_hdl from
+			 * hdl->requests before freeing hdl.
+			 */
+			mutex_unlock(hdl->lock);
+			wait_var_event(&hdl->requests,
+				       list_empty_careful(&req_hdl->requests));
+			media_request_object_put(obj);
+			mutex_lock(hdl->lock);
+			continue;
+		}
+		mutex_unlock(hdl->lock);
+
+		if (media_request_object_try_unbind(req, obj))
+			media_request_object_put(obj);
+		media_request_object_put(obj);
+		media_request_put(req);
+
+		mutex_lock(hdl->lock);
 	}
+	mutex_unlock(hdl->lock);
 }
 
 static int v4l2_ctrl_request_clone(struct v4l2_ctrl_handler *hdl,
@@ -99,11 +132,14 @@ static void v4l2_ctrl_request_unbind(struct media_request_object *obj)
 	struct v4l2_ctrl_handler *main_hdl = obj->priv;
 
 	mutex_lock(main_hdl->lock);
-	list_del_init(&hdl->requests);
 	if (hdl->request_is_queued) {
 		list_del_init(&hdl->requests_queued);
 		hdl->request_is_queued = false;
 	}
+	list_del_init_careful(&hdl->requests);
+	/* Pairs with wait_var_event() in v4l2_ctrl_handler_free_request() */
+	smp_mb();
+	wake_up_var(&main_hdl->requests);
 	mutex_unlock(main_hdl->lock);
 }
 
diff --git a/include/media/media-request.h b/include/media/media-request.h
index 43ed18c11..67ecb8b93 100644
--- a/include/media/media-request.h
+++ b/include/media/media-request.h
@@ -183,6 +183,22 @@ static inline void media_request_get(struct media_request *req)
 	kref_get(&req->kref);
 }
 
+/**
+ * media_request_get_unless_zero - Get a media request unless its refcount is 0
+ *
+ * @req: The media request
+ *
+ * Get a reference to @req if its refcount is non-zero.
+ *
+ * Return: true if a reference was acquired, false if @req is already being
+ * released.
+ */
+static inline bool __must_check
+media_request_get_unless_zero(struct media_request *req)
+{
+	return kref_get_unless_zero(&req->kref);
+}
+
 /**
  * media_request_put - Put the media request
  *
@@ -260,6 +276,12 @@ static inline void media_request_get(struct media_request *req)
 {
 }
 
+static inline bool __must_check
+media_request_get_unless_zero(struct media_request *req)
+{
+	return false;
+}
+
 static inline void media_request_put(struct media_request *req)
 {
 }
@@ -405,6 +427,23 @@ int media_request_object_bind(struct media_request *req,
  */
 void media_request_object_unbind(struct media_request_object *obj);
 
+/**
+ * media_request_object_try_unbind - Try to unbind a media request object
+ *
+ * @req: The media request the object is expected to be bound to
+ * @obj: The object
+ *
+ * Unbind @obj from @req if it is still bound to @req. The caller must hold a
+ * reference to both @req and @obj.
+ *
+ * Return: true if this call unbound @obj from @req (and the caller is
+ * therefore responsible for dropping the binding reference on @obj), false if
+ * @obj was already unbound concurrently.
+ */
+bool __must_check
+media_request_object_try_unbind(struct media_request *req,
+				struct media_request_object *obj);
+
 /**
  * media_request_object_complete - Mark the media request object as complete
  *
@@ -471,6 +510,13 @@ static inline void media_request_object_unbind(struct media_request_object *obj)
 {
 }
 
+static inline bool __must_check
+media_request_object_try_unbind(struct media_request *req,
+				struct media_request_object *obj)
+{
+	return false;
+}
+
 static inline void media_request_object_complete(struct media_request_object *obj)
 {
 }
-- 
2.54.0 (Apple Git-157)

