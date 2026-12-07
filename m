Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657879;
	b=G6eRJE+6/614DTS2Ze/aHfFCL1gcOB2II/ODAZMvF3sjc9FndsPAiHO18eYk34cmrIAC
	 11wYivLdYp1buZmO1Zb9hY0RISoui+QIiyZj5vgQMWQ4mIcxwFV1/pNbkSirZUsnYzSnm
	 /aT66TNuxxVmnayK4xD5n8FGVuNRG2r0QXx6aNrSVhM6CkRGRc1+JJ0G+BGKeWUnm1l6t
	 Iav0TE85dXyFc2UJi0YDh5Mbot08gVjPUfZMRG+zh7+cg9o17rbCKhpeip0r0cX17N9qi
	 eTLNA16ydy5IjLuYY2BIt70s1tjqlpYdwRVzQu24IzJPjmkOiSzFo1dYeHRWAPOjmNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657879;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=0dDK+ZqdM41yZagnnma/Dvkduz+RxiCeHfqgol8nZF4=;
	b=4o4wBPCF0/Vg+V2Q7cS7qW+yx7ZkGG2epRPY9LsXgd1rCO5pAz8wSiYtAjlo+DD57gzm
	 mJ4MrPwT5P/S3QJDH+vHuJwENxd2Sk7Vy1GUzfS7QkxuDdRI/sGWSp0e0ys6fyNDjMD6e
	 JIsxJtNBBXQSH2KELtNXqagHwN2xykCy8v7orKjqYB8/crNu9uwyTRNzc/2Jcj1JpcR5l
	 oDWAKh33xgQIJNJi/m4X9DiQZPK0EpYt4CfQ6t2md/WdceDlk2j4s8LbUbrDA2pTwe5sz
	 6PIt+P74Q52skSBp/WpyTfgOGEHo6C5UBYe1I7O+UjkH86sJx2ZNTBzHluC+2MAFAeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Ltd2NSe8;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D796C606A334;
	Mon,  7 Dec 2026 15:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D796C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Ltd2NSe8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796657877;
	bh=0rfUVq+J4HlJMO96NCj6AfSNG5Ir7d0cPNPUz04njtg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Ltd2NSe8QCw4QyB9L8a+XfZYrb9dsQMeUKYfFCG9sQGCFu5IOIVL6iFwPA1NQWlhN
	 u30CxtqIvjIDko/oc53bu4TDESTCFiDX7sLgLjBHXkaiz6Ynj2Htlnl7V1xdTzgaqv
	 14B+dKNN1Gj9OvIwYVCGnDGtx4md0wbxtZkqFM3saDx+j2U8zKWdeJSJDTdllIkC9S
	 5zFmwvzZK4e+XFqgVLBOjJbxPEAtLyKMP4OOnsy1tUqP1OwbljdsoyYyaAnm3/u28a
	 tkDlmulLSLW783gu0mfthlgrO+sLfcyXZq0ZLXS6A2ZDA+CZZbol+Q6q9C6NrbUtdU
	 UqOWQO4RPUkdw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C8C2217E0967;
	Mon, 07 Dec 2026 16:37:55 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Mon, 07 Dec 2026 10:37:47 -0500
Subject: [PATCH v5 1/6] media: v4l2: Add callback for show_fdinfo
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
Message-Id: <20261207-v4l2-add-fdinfo-v5-1-635dab3d0e5b@collabora.com>
References: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
In-Reply-To: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, kernel@collabora.com, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2

Allow v4l2 drivers to add information in the fdinfo file matching the
opened /dev/videoX file. The core prints the standard "v4l2-driver:"
key with the driver name and then calls the driver's optional
show_fdinfo callback, added to struct v4l2_file_operations, to let
drivers append their own key:value pairs.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/v4l2-core/v4l2-dev.c | 10 ++++++++++
 include/media/v4l2-dev.h           |  2 ++
 2 files changed, 12 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core/v4l2-dev.c
index fd267fb74905..35ccc1fb1c29 100644
--- a/drivers/media/v4l2-core/v4l2-dev.c
+++ b/drivers/media/v4l2-core/v4l2-dev.c
@@ -481,6 +481,15 @@ static int v4l2_release(struct inode *inode, struct file *filp)
 	return ret;
 }
 
+/* Override for the show_fdinfo function */
+static void v4l2_show_fdinfo(struct seq_file *m, struct file *filp)
+{
+	struct video_device *vdev = video_devdata(filp);
+
+	if (video_is_registered(vdev) && vdev->fops->show_fdinfo)
+		vdev->fops->show_fdinfo(m, filp);
+}
+
 static const struct file_operations v4l2_fops = {
 	.owner = THIS_MODULE,
 	.read = v4l2_read,
@@ -494,6 +503,7 @@ static const struct file_operations v4l2_fops = {
 #endif
 	.release = v4l2_release,
 	.poll = v4l2_poll,
+	.show_fdinfo = v4l2_show_fdinfo,
 };
 
 /**
diff --git a/include/media/v4l2-dev.h b/include/media/v4l2-dev.h
index 2e0f6d2e6a78..258b3e7a76e7 100644
--- a/include/media/v4l2-dev.h
+++ b/include/media/v4l2-dev.h
@@ -191,6 +191,7 @@ int v4l2_prio_check(struct v4l2_prio_state *global, enum v4l2_priority local);
  * @mmap: operations needed to implement the mmap() syscall
  * @open: operations needed to implement the open() syscall
  * @release: operations needed to implement the release() syscall
+ * @show_fdinfo: operations needed to implement the show_fdinfo() syscall
  *
  * .. note::
  *
@@ -212,6 +213,7 @@ struct v4l2_file_operations {
 	int (*mmap) (struct file *, struct vm_area_struct *);
 	int (*open) (struct file *);
 	int (*release) (struct file *);
+	void (*show_fdinfo)(struct seq_file *, struct file *);
 };
 
 /*

-- 
2.56.1

