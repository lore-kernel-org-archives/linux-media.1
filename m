Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797147668;
	b=k4FPwq8XlV/0prszWQncqyrcV/Qm5xStQLFyc+Iz1hbjUpXSFfzUNPLwfObK2LcmohhT
	 7xWYYlAYk/o2gvKTBSl8ewHxXiScWsj4dFGfa/DXbHEeHfXuDSmM6qpd0NwGVmB65VmeH
	 R1OTSo/EJDF3IkvXcO//jdFQxz7YzU2Dwyg26rbnXkGedc2qXC/jWBBy4hvmnH1tYe0X5
	 /25VqvmEyxv0UNT0QUaYRB/AeNpktVP7HaYMnNvYtgTmyccxQzj1U+czDbSfs5huJ9tAo
	 XxXQBOGkN93jsHVa+Lo5AgIe4c7RfQghACkGMw8eSHaqBmMTK1DlcPAfnp3ayJxzUuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797147668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UAhrsL9Nfu/XS8JKtDFj+vFfRZSs+bK++45TvYxg3i8=;
	b=QgHtwY6pR5fAuXxXoRBazbqW797PnHJmeyPVXzvloRInDF+mIhjDuBXOe+Fs1ZCbwVtl
	 wJHvEaZ3i872ENXLYwcLTqEn4zyaOrhuMMPb5z+HKJgm/nt5VgtDOqNVsYZqzyqfnp2HC
	 mZdN0gdD4+lJucfGezi6FtNfhl18FIpOyX184iQ0hQTKRkEFFzPhRXvxzwBPn8fIOk81s
	 zOBiz4b6xtfFr6arZbrKjD4YpsjqVghz4MYRqgcA1pQS5uRld0JYzwjqfmhTCHLKzxbrI
	 idoaVwpziD7gaYyYDHut+S3+LJaIihFwTaZ206EIY5dwBWJVsMKdluQHeZvkoJNi2fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5uklQKH;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9016606A32F
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 07:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9016606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5uklQKH
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc36c77c23so4077005e9.1
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 23:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797147666; x=1797752466; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UAhrsL9Nfu/XS8JKtDFj+vFfRZSs+bK++45TvYxg3i8=;
        b=k5uklQKH0izc3RvD3qYXgt+2IJ8GFPCbMVku69X1Q++cyHVvCYjINuYGsRtag8WkyI
         gfMg/A18sGp1fr3VK5QhcqUT2i7thJSNJs+y3AlO6NT4PidREvP6w6hArSoeZzqK0W9p
         kKciZR19rhHZi6xAdqM5BrdpAbDIKZq+Myg0sI7mwsjz72PJ94ZsPt6FwHiw/f8RHpd8
         jy5Cso8L2Z2twc6JgiJaCKC9LAlTX4bwy7lSaS09SwUAQxNWfgWh/AXznp8ynULojV/T
         jPOZzyxmHY9MEFbfE+qYUhxd7xXAGhLnHpco3wVTVmKjfkwYow+1rrgRpJzfZupXqSBP
         7/FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797147666; x=1797752466;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UAhrsL9Nfu/XS8JKtDFj+vFfRZSs+bK++45TvYxg3i8=;
        b=QvG/L4N8nKMoIiWxC6Ad27UflXAj9CA2fYoilBbX9IsTn/yKXqFM17aqFRvmWuJLrY
         rHdjuo0Q//DGGNvT12LnU+jtzRD4Rr84qngh4qBSXU3/hBsDDOEnqGSPc+OQldiGWNuy
         U3us1SBfOlsBoJfI9GQVRNfYV/hCo93FRgzIScxwt0qBozH3mGtwJrfQ9ODmCwnLe920
         c0eoAcdp/x+3yOwFhwpyZxEvvVcqELSFQZpxlbPriYSUhN9a2l2Vh78S0uH7CxRloGG5
         okzhFfaZbSMu7/T8Vln6d+fauDECfmABKS7hQirjJBow/u6O6u1339uI3ugJEimV2J/s
         XD/g==
X-Forwarded-Encrypted: i=1; AL+hErHAB//p4A114QQq98mEhu8OaQMivcp61C6fLESaHcMpnR41jV1DXryOqyxW5l8H+5q5fVu1whKZGmPf8w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Lu3AkA8ZZWZxQ1N7sA3R8AC2xExVkw156DL8yvET0JVcwJ+95
	jxKk28l/cr0zB/7zepAOinOHnbx9YUvl0oOFGavuVzHawNX+rLGkxqyVhxewe/a4
X-Gm-Gg: AZFdTZdoSSfZ3nfd8weV0imyG646NHsipvGw9d3mOuZdf5Tol3pEXVv8oaqtLhA9RSy
	40L0Ei+mqat3d4iMYtKZWRnwz+exAhUKaCtBlT03osLZyWNB+xfqoc11uffxYrPt3xSxpg3Xhdh
	fbJO/TcTurqWPxYiKvmHYPOoKIEi3TOYDZms8J0HzbCZkdcqgX0+VO2rhiTqvbFgvtVVYFptHuz
	/0gwf/S4I1HAUyGWyoferQ6mlyCnitngiVmrrC+WgO8i2wfWDSdKSENfcUe66+mo8Rg1DIok5uw
	HCxOGxPXOsy+8DkzXPrr6+lCOxOmsgQeb0x9ukw1kVjkV2iLcOQeMK3GSTtvRmai9WfJIGLWYNg
	+0GDqlpeXkahr7LeJOXvMJQOPEOnvfBekMOVQPyRQ1+C+owbxukEw0GYnNC31AHIr5tfohcjkMo
	kVb4kqW4Gxh6VJ5iGNRFjJFfqM50o5jK6FSytJTldeFDnBTS1/PCE63LvtO0Nn9OLa1WghMmhpo
	rHChsE9p8qwn/SxLJnRwpYDOcPOaW20S6tpqGHGKFjFJ7Jjs7v1YWWx789h+9TctydwNSJcGUrC
	QOEqtTDYpYAitKcrv+jzKHrBOC15ZbTVZdumMzo=
X-Received: by 2002:a05:600c:548e:b0:4bc:28aa:96bf with SMTP id 5b1f17b1804b1-4bc34d43fdfmr64659455e9.23.1797147666267;
        Sat, 12 Dec 2026 23:41:06 -0800 (PST)
Received: from [127.0.1.1] ([88.247.33.16])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm183172645e9.1.2026.12.12.23.41.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:41:05 -0800 (PST)
From: Mehmet Gokcay <mgokcay@gmail.com>
Date: Sun, 13 Dec 2026 10:40:33 +0300
Subject: [PATCH 2/2] media: vicodec: complete the buffer object in
 buf_request_complete
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-vicodec-manual-complete-order-v1-2-42e8e1d5f328@gmail.com>
References: <20261213-vicodec-manual-complete-order-v1-0-42e8e1d5f328@gmail.com>
In-Reply-To: <20261213-vicodec-manual-complete-order-v1-0-42e8e1d5f328@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>
Cc: Farhad Alemi <farhad.alemi@berkeley.edu>, linux-media@vger.kernel.org, 
 stable@vger.kernel.org, Mehmet Gokcay <mgokcay@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2413; i=mgokcay@gmail.com;
 h=from:subject:message-id; bh=PTJwsBqGB1DGBbnE0D/ivpAvTqKP2Eg4iGFDKVq2HJE=;
 b=owGbwMvMwCX28tePZyJFS20ZT6slMWTL+XCsYvH7fqbx4c5yrROyt49/3x1/d2LZ1tMr1AMn2
 26T+xV+sqOUhUGMi0FWTJFlraK/00nBnpOPb2wwgpnDygQyhIGLUwAmYuvOyNCi3d61nvuFZPey
 n83+v5KLnD5N6VRovsNXeMJDZKmtdhwjw+JTpusVdvnI1Nxcx/Nv5ktvjci2sGCtvxoBBu+DGzS
 KuAA=
X-Developer-Key: i=mgokcay@gmail.com; a=openpgp;
 fpr=AD214F42C9118CC9E3D8B032E9FAF8E61472A53D

vb2 calls buf_request_complete() for a buffer that belongs to a queued
request but was never queued to the driver, for example when the file
is closed with a request queued while the OUTPUT queue is not
streaming. vb2 unbinds the buffer from the request only after this
callback returns, so when vicodec_buf_request_complete() calls
media_request_manual_complete() the buffer is still an incomplete
object of the request and the request core warns:

  WARNING: drivers/media/mc/mc-request.c:528 at media_request_manual_complete
  Call trace:
   media_request_manual_complete
   vicodec_buf_request_complete
   __vb2_queue_cancel
   vb2_core_queue_release
   vb2_queue_release
   v4l2_m2m_ctx_release
   vicodec_release
   v4l2_release

Leaving out media_request_manual_complete() is not an option: the
request would then never complete, because unbinding the last object
of a request marked for manual completion does not complete it.

Mark the buffer's request object as complete before completing the
request manually. The unbind that vb2 does next then finds the request
already complete.

Fixes: d14d93f94076 ("media: vicodec: add support for manual completion")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Gokcay <mgokcay@gmail.com>
---
 drivers/media/test-drivers/vicodec/vicodec-core.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/media/test-drivers/vicodec/vicodec-core.c b/drivers/media/test-drivers/vicodec/vicodec-core.c
index a910d69d7465..a94814b60ff8 100644
--- a/drivers/media/test-drivers/vicodec/vicodec-core.c
+++ b/drivers/media/test-drivers/vicodec/vicodec-core.c
@@ -1688,9 +1688,16 @@ static void vicodec_stop_streaming(struct vb2_queue *q)
 static void vicodec_buf_request_complete(struct vb2_buffer *vb)
 {
 	struct vicodec_ctx *ctx = vb2_get_drv_priv(vb->vb2_queue);
+	struct media_request *req = vb->req_obj.req;
 
-	v4l2_ctrl_request_complete(vb->req_obj.req, &ctx->hdl);
-	media_request_manual_complete(vb->req_obj.req);
+	v4l2_ctrl_request_complete(req, &ctx->hdl);
+	/*
+	 * The buffer was never queued to the driver, and vb2 unbinds it
+	 * from the request only after this callback. Complete its request
+	 * object now, so the request can be completed manually.
+	 */
+	media_request_object_complete(&vb->req_obj);
+	media_request_manual_complete(req);
 }
 
 

-- 
2.43.0

