Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763351;
	b=qWdnDgjjJHWr4upjgcsJtvdP5eNch353kv8XHfyYOA/fEAEEZw0/soxsimboPnU/N8f3
	 PezJDWrzfBS/meo1AK/myUDetIdcpmBjHUs68qFdaNB07rbXTJSZAfouB5F23sDHjTaZ9
	 ARCECKuDCKCfv7UHGMZuufj/SHPVt6eIaJBCM+ClV3972BKFr0SuekRjnBU9yP7uE6/rQ
	 mK5CJ2qRh5hsNSKGAVmvqSKY6IUyFk+jn7fSs1VjBhjBTkkYH7dAuaxikWr0Sc4G/nrJa
	 c549xH5VPAOKUaYDbnugtlaQUXE8Lv1qFVoG4kDJJysvOqV8aZWqYSsqsXtAhzoQvAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763351;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=PSXN86/AUhHMYiYVhP2EsLU3Bi3wT2eXYtqHbyr6IiQ=;
	b=opPjiNoA5iazqXlBhqNU9+FRPfBqZyyc0J7V1bPhOzGY5NgIGydLt5W1R9DI1QCd+rlr
	 fF8OnKpfxIe3R9oU/EoqVGttKY5XCosR3FCxrff4bn8DnOYNAHQO0zMWpBmdE1iD9EmOX
	 xvlUozCbfS6rm5kt2Itg1Zr8BVHvlgmZ6YtmE94i4Zn82F6PuJw6ARl1E6/xgd4APbe2c
	 6bq4ZuXjNhWqFpdmtJWR/Wwfw1jGOEtUWf4+8I3a+/X3qb7HfO0cGXRVNqRkFNIFbCCNv
	 wvLFImkESk7XnegUmV0uIP1ucCpEckHt1GeaEODFvw0se/wNpSfrqpHH5ZAbYDybcEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="QHO/IgVb";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54095606A68B;
	Tue,  8 Dec 2026 20:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54095606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QHO/IgVb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796763349;
	bh=rhWkKKVVR8uiQNFzrCanmduhaylYoU1Ty/yWOYP/br0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=QHO/IgVbGHHAGxqsiHmjNxaIRMB32xdPdoWsbdU/tTTi+JhJZ+5P0LPMluFIJ7sSi
	 Kdt58GrTuwB0Wf0BBBtj75q080DX6Q6Zo/9iIG+xk6VA9KRolnbzTK0lowRGNCVslP
	 /erC39HlBlNB43A+8BJvUbcHxiTW7ExSu1aJBMHzJKyVJSJgLewWEg2kyy4jLxTQQh
	 hSGH+nwf7bv9HE4TNEPjDew0ns0Ipf9snj7PMjlzitueYK8CLuUscHiTZfMnqsNprc
	 PhdF3szV33TsbvvhLAJtosrhQddedlTns5VfCF6My6QlBz3Q6zQ29uWPOyma8L4xxQ
	 4/vJ+ebQ3KKUg==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 321FD17E0E71;
	Tue, 08 Dec 2026 21:55:48 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 15:55:30 -0500
Subject: [PATCH v6 1/6] media: v4l2: Add callback for show_fdinfo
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
Message-Id: <20261208-v4l2-add-fdinfo-v6-1-f73e7cd756ba@collabora.com>
References: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
In-Reply-To: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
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
 drivers/media/v4l2-core/v4l2-dev.c | 26 ++++++++++++++++++++++++++
 include/media/v4l2-dev.h           |  6 ++++++
 2 files changed, 32 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core/v4l2-dev.c
index fd267fb74905..d19c080881a4 100644
--- a/drivers/media/v4l2-core/v4l2-dev.c
+++ b/drivers/media/v4l2-core/v4l2-dev.c
@@ -481,6 +481,31 @@ static int v4l2_release(struct inode *inode, struct file *filp)
 	return ret;
 }
 
+/* Override for the show_fdinfo function */
+static void v4l2_show_fdinfo(struct seq_file *m, struct file *filp)
+{
+	struct video_device *vdev = video_devdata(filp);
+	struct device *parent;
+
+	/*
+	 * Hold videodev_lock until the driver callback returns, so that
+	 * video_unregister_device() cannot complete, and the driver cannot
+	 * release its resources, while they are being accessed.
+	 */
+	mutex_lock(&videodev_lock);
+	if (!video_is_registered(vdev))
+		goto unlock;
+
+	parent = vdev->dev.parent;
+	seq_printf(m, "v4l2-driver:\t%s\n",
+		   parent ? dev_driver_string(parent) : vdev->v4l2_dev->name);
+
+	if (vdev->fops->show_fdinfo)
+		vdev->fops->show_fdinfo(m, filp);
+unlock:
+	mutex_unlock(&videodev_lock);
+}
+
 static const struct file_operations v4l2_fops = {
 	.owner = THIS_MODULE,
 	.read = v4l2_read,
@@ -494,6 +519,7 @@ static const struct file_operations v4l2_fops = {
 #endif
 	.release = v4l2_release,
 	.poll = v4l2_poll,
+	.show_fdinfo = v4l2_show_fdinfo,
 };
 
 /**
diff --git a/include/media/v4l2-dev.h b/include/media/v4l2-dev.h
index 2e0f6d2e6a78..51c283a8335e 100644
--- a/include/media/v4l2-dev.h
+++ b/include/media/v4l2-dev.h
@@ -191,6 +191,11 @@ int v4l2_prio_check(struct v4l2_prio_state *global, enum v4l2_priority local);
  * @mmap: operations needed to implement the mmap() syscall
  * @open: operations needed to implement the open() syscall
  * @release: operations needed to implement the release() syscall
+ * @show_fdinfo: optional callback, called by procfs when userspace reads
+ *	/proc/<pid>/fdinfo/<fd>. It is only called while the video device is
+ *	registered, with the global videodev_lock held, so it must not take
+ *	any lock held by the driver around video_register_device() or
+ *	video_unregister_device(), and should return quickly.
  *
  * .. note::
  *
@@ -212,6 +217,7 @@ struct v4l2_file_operations {
 	int (*mmap) (struct file *, struct vm_area_struct *);
 	int (*open) (struct file *);
 	int (*release) (struct file *);
+	void (*show_fdinfo)(struct seq_file *, struct file *);
 };
 
 /*

-- 
2.56.1

