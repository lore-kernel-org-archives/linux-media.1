Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739899;
	b=CoHeYFZ8zgY4PY0l9TFeJ6+IRINUD7eALoK1rpoUqeBxGDGiqR/ekBYRvzkbMR9V/LXV
	 loV3qRW1NvB39s29DOkNuGkuPKc90US8ApkLHXtc9bG+KsI3Dn0ap68iUhsSXxDuxJtQ6
	 +khsK92xsmsODzTXZG6sgLr4jmDROU95nkOyUVJztgVoNcEL1TRh8t/Pu4PL4r4myxvp3
	 WR/NX5fwQr4UOs4MIvhHMARs6cICTf8/tAXWLB43mNxYEcRJ/dTUyo/W9G8tYmwvPYqUT
	 ovKPcdjdu9+YuxZKQBKWB9wki8fjZfPLtFSVzVDAuSRCQxflsRwjneX3mvoboOFx+GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739899;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=desuDnxWfrR1f19XcLfdBfkvV5iUULb+rASJSpXhXtM=;
	b=L4MZVwmmr+jmkBq5ogQjHfebXD4VLy/p8EeFCio8elqJouMGQnd6J3ve4TfZcbN+v/mh
	 gHbbNaqUL/5cRbT3gP52s4jYpCmVpXqKWdZckKqHXKP2ylu3N3c4bnFhJ/DPod4lbhsSs
	 K6T6Fh29GQXobA6dGkHCCpaFeecv3PcqGL+WER7IYwA5yjp7Ixtbsum4bBJQDfp/M/dSl
	 iXgaikCesCT7YALz05NSy9a9JEmtofq3Q+VhgNEe6YzRV1zUY2gjBtnHLY51yPOG9X5sP
	 BDIlcem7QId0AXWVm9WKUU13Xcq1axQUeeVbkMC1ZJSEp85ik1QJ1qFnM+6ZK3Bk0jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eBQbu2ue;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD603606A31D;
	Tue,  8 Dec 2026 14:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD603606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eBQbu2ue
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=de
	suDnxWfrR1f19XcLfdBfkvV5iUULb+rASJSpXhXtM=; b=eBQbu2uen3W9DWQvsr
	klkfs3hmc3qGUQQBSzsBa5bse1gzGjYhlSA4M9vZeTwKNbbOlfVY0h2yw7OrEpaQ
	KQJB7PhzivCXXZVCi2rOVA5pcdcwZLw2pbKXDg1Cm5m/wYcwBjf8BOKOORIBncyV
	1s7yc+QwyujTKwCHrgOR0U0FM=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDnz4InExhrI8InJg--.60826S2;
	Tue, 08 Dec 2026 22:24:40 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: cx23885: fix dangling port_priv on netup_ci_init() failure
Date: Tue,  8 Dec 2026 22:24:38 +0800
Message-ID: <20261208142438.2156424-1-junlin_0118@163.com>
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
X-CM-TRANSID:PCgvCgDnz4InExhrI8InJg--.60826S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCw4UWrW3trWfXw1fAFy7KFg_yoW5Gw4kpF
	ZxJ398uFW0g3yIywnrXr4Utas5Grn7XryxWry7Aayjy3ZIk3Wqkw129rWjvF48CrW8A3y3
	Ar4FvFZxGw4qyw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3xhLUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+AivQ2sYEyiRIAAA3l

netup_ci_init() publishes state in port->port_priv before I2C and CA
initialization completes. Its error path frees state without clearing the
pointer, and the caller ignores the failure. Later GPIO interrupts or
netup_ci_exit() can access freed or uninitialized state and free it again.

Publish port_priv only after initialization succeeds, clear it during
teardown, and skip work scheduling when no state is installed.

cx23885_finidev() disables device interrupts and frees the IRQ before
cx23885_dvb_unregister() calls netup_ci_exit(), so teardown cannot race
an active GPIO handler.

LLM assistance was used for code review.
Compile-tested on x86_64; runtime testing was not performed due to lack
of the required hardware.

Fixes: c184dcd28233 ("V4L/DVB (10798): Add CIMax(R) SP2 Common Interface code for NetUP Dual DVB-S2 CI card")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/media/pci/cx23885/cimax2.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/media/pci/cx23885/cimax2.c b/drivers/media/pci/cx23885/cimax2.c
index 723509fa1..93d57f159 100644
--- a/drivers/media/pci/cx23885/cimax2.c
+++ b/drivers/media/pci/cx23885/cimax2.c
@@ -381,15 +381,19 @@ int netup_ci_slot_status(struct cx23885_dev *dev, u32 pci_status)
 	if (pci_status & PCI_MSK_GPIO0) {
 		port = &dev->ts1;
 		state = port->port_priv;
-		schedule_work(&state->work);
-		ci_dbg_print("%s: Wakeup CI0\n", __func__);
+		if (state) {
+			schedule_work(&state->work);
+			ci_dbg_print("%s: Wakeup CI0\n", __func__);
+		}
 	}
 
 	if (pci_status & PCI_MSK_GPIO1) {
 		port = &dev->ts2;
 		state = port->port_priv;
-		schedule_work(&state->work);
-		ci_dbg_print("%s: Wakeup CI1\n", __func__);
+		if (state) {
+			schedule_work(&state->work);
+			ci_dbg_print("%s: Wakeup CI1\n", __func__);
+		}
 	}
 
 	return 1;
@@ -458,8 +462,6 @@ int netup_ci_init(struct cx23885_tsport *port)
 		goto err;
 	}
 
-	port->port_priv = state;
-
 	switch (port->nr) {
 	case 1:
 		state->ci_i2c_addr = 0x40;
@@ -503,6 +505,7 @@ int netup_ci_init(struct cx23885_tsport *port)
 		goto err;
 
 	INIT_WORK(&state->work, netup_read_ci_status);
+	port->port_priv = state;
 	schedule_work(&state->work);
 
 	ci_dbg_print("%s: CI initialized!\n", __func__);
@@ -528,6 +531,7 @@ void netup_ci_exit(struct cx23885_tsport *port)
 	if (NULL == state->ca.data)
 		return;
 
+	port->port_priv = NULL;
 	cancel_work_sync(&state->work);
 	dvb_ca_en50221_release(&state->ca);
 	kfree(state);

base-commit: 601effc89f04e2fda7b5713f0d0b598a1f6abd03
-- 
2.43.0

