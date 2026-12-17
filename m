Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501225;
	b=LJ7W+WHs+f28IqZxmCou8Ikt2qNuD255iF8Zw4azZPGObrP6USLacGOTVzmURG2IsZpw
	 DTtkh/J4BpaWrchARzV169ktPTqmu9eQJCzePa+lnC9pXIVS2/iUyL4+BFPAuR07koAAl
	 rhhLnxWEGcDGNQPgfmcuGNhm9F9FsYWC90UlSzVv/6LwnRYO6HQAXNvauP+HdDr+I2P86
	 c6SySsg+0udBkgE+a0jh4zRBFcxp2Zjo6UFgYqqSFsYYfzRxWrPh76CJiRwjXVXJ9aGIz
	 psnEGETUCgUyGnoBoULQjAmbmHRczwYltNo8txrSO7O3arefD/78/2LxQZUMDWCmBPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501225;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dO/vlnfDFQnEKBgZNnN6XXtszhSrJiZq0xbMLPDLWZg=;
	b=SSCKAIi0UjyJOOjRYxMarmzi3t0HcL07oegDNlHfsB+kSlScOV+HbaRDnGF6qov4xovI
	 QWsyAsn8M+RjBGJMRpPUjHuvY5hEXmjDxQv/DapwI7VTOP04o39mE+b5Vr600198xkMGE
	 CzMEL97roLh7iTHZj1AYKhWQeA8i1Y3zLu8jq7KagPGaeKxuxzwP/Z8NgpNaElif5EWZs
	 EaRIsP4DRoFP4ft/wv41SPZgW6aInonFBOz0BwSyhhv1JgDw5JEGNImlHtr6HsmGId+6m
	 CO1KDV7pG5w5msnWwOs9dY3s3UFsLtZ8H43dCOTb7dGDhZKRUCHk25ZWCl3h9qvAdgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=JRFw9Mud;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0034606A32D;
	Thu, 17 Dec 2026 09:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0034606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=JRFw9Mud
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 4E820593;
	Thu, 17 Dec 2026 10:50:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501044;
	bh=IEaevcw6Za5NMuo8XrqXFJqgQ14H+q53WvtkMHO/1kg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=JRFw9MudqRzYr5IbibFvDAcu+5A8hCSyIWF8pK4j2Qix0Hk0ZcVoBITdealkXHn80
	 Yhk3fWKabJg5lIWnh4druDC+jTEx1A04qGgYdf/GeKf7ErxDm3DUVTBJYFIGdmx6SQ
	 2seBN5HjVKw062eIKaMA/l0eBxOEY+ElmUOQh38s=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:15 +0100
Subject: [PATCH v3 02/24] media: mc: Maintain a list of open file handles
 in a media device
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
Message-Id: <20261217-multicontext-v3-2-29a163b875eb@ideasonboard.com>
References: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com>
In-Reply-To: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Jai Luthra <jai.luthra@ideasonboard.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 Naushir Patuck <naush@raspberrypi.com>, 
 David Plowman <david.plowman@raspberrypi.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Anthony McGivern <anthony.mcgivern@arm.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Nayden Kanchev <nayden.kanchev@arm.com>, 
 Konstantin Babin <konstantin.babin@arm.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Michael Riesch <michael.riesch@collabora.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Antoine Bouyer <antoine.bouyer@nxp.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>
Cc: Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3806;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=ZkzF1ma7pL72hl4ztl4PiLTQNw4cF4MPTKUltOkyqp0=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EXY9vFfmHbWXcXzUd8ul4Sz+d3FR3Id3QQA
 yqAQwwvi2WJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxFwAKCRByNAaPFqFW
 PH01EACxmzAI6aX9qw6AYwqo8OF8Ak7KPD/Zo2lGxx0yW9eeD4i8cOxhYuxZq6jIDVfoPDoLi2T
 E1PgM0VrqCdpm0vejGQ/vdoQ7mwCn/2XsiLFI8FAlkKOy6FUyYx+w/JTIQvsqFC0DPxy2ZLPJoG
 09TYvoZX23C4xFYVbPS1xCltiqIa8b7DFe2Ui1qcViLQI4u/w4AH1iSNNruD9jb72Bvvdh0FuWj
 QrUy6j12WKkUrdkjbOa4VseljyZcjxcI04vhSB3vGFuzbIKZPHG4mGwu3yoLpwkdWap+PCRse7T
 8f4lste40Cff1pAf4wqdUdebMfH/IECRaWKv0JmdpGJx1JpTHYxDlQ4DWesgDYINHWTmH8gecax
 F7WRgPqxA4dLX1/mpUWBTfWO+itpnRZx/9nGmcFoM1uI9vSFYYHfADOnfr8Cls5l6ClZADYTgqH
 ZMieLm+SDVnVHSYADwwx7qaYdcwV77T0nz2ZZyw8MnfUoSmw4YhhuAb9kr7q6IZEWBYpUVNbtFc
 aPCGrlDjWjbsbbz/Uu5OYvsEw51D6zrEleMl8L+TFNcrIJ/Tkyih//tWjM+1ecmYG9N6vfLStHa
 vkKi/fMt5JJWAAbbpCXv2LbHScQ6B5c+Qor0KqHi/To19ktVMNmR2K+4JlcW3ySbiLbL/law1Rs
 mbeiVtl86+oNn3Q==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B

From: Sakari Ailus <sakari.ailus@linux.intel.com>

The list of file handles is needed to deliver media events as well as for
other purposes in the future.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
[Access media_device with devnode->media_dev]
Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 drivers/media/mc/mc-device.c  | 19 ++++++++++++++++++-
 drivers/media/mc/mc-devnode.c |  2 +-
 include/media/media-devnode.h |  4 +++-
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/media/mc/mc-device.c b/drivers/media/mc/mc-device.c
index 0ac771c7e58a..0df884d9fff8 100644
--- a/drivers/media/mc/mc-device.c
+++ b/drivers/media/mc/mc-device.c
@@ -45,8 +45,9 @@ static inline void __user *media_get_uptr(__u64 arg)
 	return (void __user *)(uintptr_t)arg;
 }
 
-static int media_device_open(struct file *filp)
+static int media_device_open(struct media_devnode *devnode, struct file *filp)
 {
+	struct media_device *mdev = devnode->media_dev;
 	struct media_device_fh *fh;
 
 	fh = kzalloc_obj(*fh);
@@ -55,13 +56,23 @@ static int media_device_open(struct file *filp)
 
 	filp->private_data = &fh->fh;
 
+	spin_lock_irq(&mdev->fh_list_lock);
+	list_add(&fh->mdev_list, &mdev->fh_list);
+	spin_unlock_irq(&mdev->fh_list_lock);
+
 	return 0;
 }
 
 static int media_device_close(struct file *filp)
 {
+	struct media_devnode *devnode = media_devnode_data(filp);
+	struct media_device *mdev = devnode->media_dev;
 	struct media_device_fh *fh = media_device_fh(filp);
 
+	spin_lock_irq(&mdev->fh_list_lock);
+	list_del(&fh->mdev_list);
+	spin_unlock_irq(&mdev->fh_list_lock);
+
 	kfree(fh);
 
 	return 0;
@@ -715,10 +726,12 @@ void media_device_init(struct media_device *mdev)
 	INIT_LIST_HEAD(&mdev->pads);
 	INIT_LIST_HEAD(&mdev->links);
 	INIT_LIST_HEAD(&mdev->entity_notify);
+	INIT_LIST_HEAD(&mdev->fh_list);
 
 	mutex_init(&mdev->req_queue_mutex);
 	mutex_init(&mdev->graph_mutex);
 	ida_init(&mdev->entity_internal_idx);
+	spin_lock_init(&mdev->fh_list_lock);
 
 	atomic_set(&mdev->request_id, 0);
 
@@ -838,6 +851,10 @@ void media_device_unregister(struct media_device *mdev)
 		return;
 	}
 
+	spin_lock_irq(&mdev->fh_list_lock);
+	list_del_init(&mdev->fh_list);
+	spin_unlock_irq(&mdev->fh_list_lock);
+
 	/* Clear the devnode register bit to avoid races with media dev open */
 	media_devnode_unregister_prepare(mdev->devnode);
 
diff --git a/drivers/media/mc/mc-devnode.c b/drivers/media/mc/mc-devnode.c
index 6efb5eb0f833..b595adcd22bf 100644
--- a/drivers/media/mc/mc-devnode.c
+++ b/drivers/media/mc/mc-devnode.c
@@ -161,7 +161,7 @@ static int media_open(struct inode *inode, struct file *filp)
 	get_device(&devnode->dev);
 	mutex_unlock(&media_devnode_lock);
 
-	ret = devnode->fops->open(filp);
+	ret = devnode->fops->open(devnode, filp);
 	if (ret) {
 		put_device(&devnode->dev);
 		return ret;
diff --git a/include/media/media-devnode.h b/include/media/media-devnode.h
index 0912368ea049..5d6067e2a9f9 100644
--- a/include/media/media-devnode.h
+++ b/include/media/media-devnode.h
@@ -27,6 +27,8 @@ struct media_device;
 /* debugfs top-level media directory */
 extern struct dentry *media_debugfs_root;
 
+struct media_devnode;
+
 /*
  * Flag to mark the media_devnode struct as registered. Drivers must not touch
  * this flag directly, it will be set and cleared by media_devnode_register and
@@ -55,7 +57,7 @@ struct media_file_operations {
 	__poll_t (*poll) (struct file *, struct poll_table_struct *);
 	long (*ioctl) (struct file *, unsigned int, unsigned long);
 	long (*compat_ioctl) (struct file *, unsigned int, unsigned long);
-	int (*open) (struct file *);
+	int (*open) (struct media_devnode *, struct file *);
 	int (*release) (struct file *);
 };
 

-- 
2.56.1

