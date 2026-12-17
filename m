Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512659;
	b=hEeEWNBv35cutc7wliY6i1yBEq9bGZyvW/H82Av7n/qgLlrpkmY/8kzmU6SanLqs4iYR
	 uWeLIjQMU1Sp4HUa893Aug/eScy1EQSNspykpfaAEAifo0QiOuEjQOcDeHF8EWoFOzRls
	 4fQ9hUA/EdL0imXg4SlezONYu8L0WP3Ek3GJbtgYMWJpEo+pROPEQb2iLSKDUykAzLWsT
	 COqXe7n/YT0Vji6oYxIak3tFQc5aMCYQuFI/mOuoU0VbYWg/VlVCEmSi5rOnflDzhQGc3
	 J/kh2+zsKh7/BFXDVlYSfgTH7DRpxZsSb6sD3ePQtJ2jYzul67mqcfZiMfK7BEI6SPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512659;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6FJ0QG7qUuQwwKPN+709CQRnXr7/MdU1uijMOsXtpOM=;
	b=YGWIGDuF5DquvGqF2NWdbJU1ni7Mb1qNkBOGpqs5p8oKJqRCPUGLdH+W9EqrmruEVplp
	 Qvrgi/olEm3KVi/9feuzDRBCnjhvqb0Y3pDZeBW1tEZaiMj8bPAhOtCc/k5iYxUPgKRiC
	 NPcoDeWdIfnGugx2yNhi2izpyKlNrA7AsIJ3dC9UzHQB5RwTD8/DFJnGjnb0VsxFbrk5f
	 ld7m/fGEg21NDMvGTAe5vWHgkc5RCXNbwr/1L8B8vM0JVH+oIiTQ4VWpddu5d0+vc5fDM
	 0O3C8jYVtMSUQlcxZT1mWP0hkoG6THJehD91M3qIOOdzidcsKHpwYAmu+nxcJfl4e2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zf6tI0+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE51606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zf6tI0+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 948DF1F00936;
	Thu, 17 Dec 2026 13:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512658;
	bh=6FJ0QG7qUuQwwKPN+709CQRnXr7/MdU1uijMOsXtpOM=;
	h=From:To:Cc:Subject:Date;
	b=Zf6tI0+FNjtLgu0FMwxNwKNFYezuqUWfP9Fvcieql7XennOWS6aQGjHvFGOFn7mG8
	 YV/27wLQC2HjIeg43tHLTVTZ0qvXg1/q+XjhJMompSD3nHHQDYu6HymJXfeTrrs9nZ
	 8lbFO+G7mo5SVSdXxYQ6SB2F1ZVGgHJ4Bo+F/SxV7ZAMOJDoe2lZWYJEUObT5dHpn0
	 JEZpEdYteG4Z4FCbHv3Jy8Q0A9nA98SO/OTawI7DW4N8Bqe9Qo4bPRNdT53jabLoa5
	 D5MvHXBdsNnpt8l/93UYIdnK8rzM5OURG3zM77w0po8Xldb5gpsWoqTV8DEMv5VE23
	 KcuWLobALiqyw==
From: Sasha Levin <sashal@kernel.org>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [PATCH] media: cx231xx: close extensions after dropping dev->lock on disconnect
Date: Thu, 17 Dec 2026 08:04:17 -0500
Message-ID: <20261217130417.2741452-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Unplugging a DVB-capable cx231xx device can deadlock against a load of
cx231xx-dvb. cx231xx_register_extension() holds cx231xx_devlist_mutex
and calls dvb_init() for every listed device, which takes dev->lock.
cx231xx_usb_disconnect() holds dev->lock and calls
cx231xx_close_extension(), which takes cx231xx_devlist_mutex. The device
stays on the list until cx231xx_release_resources(), after dev->lock is
dropped. If cx231xx-dvb is loaded, for example when root reloads it,
while a device that is already listed is being unplugged, modprobe and
the USB hub thread block on each other, and that hub handles no more
events. With lockdep enabled, the first unplug of such a device after
the DVB extension has initialized it prints a circular locking
dependency warning.

Call cx231xx_close_extension() after dev->lock is released, and decide
whether to release the device from dev->users as read under the lock.
Analog ioctls running under dev->lock reach dev->dvb through
cx231xx_set_analog_freq() and cx231xx_reset_analog_tuner(), so
dvb_fini() now takes dev->lock, nested inside cx231xx_devlist_mutex as
in dvb_init(), only to detach dev->dvb, and unregisters and frees it
after dropping the lock. cx231xx_audio_fini() must not run under
dev->lock either: snd_card_free_when_closed() takes the PCM open_mutex
to disconnect the PCM, and an ALSA open or close takes dev->lock while
holding that mutex, so an ALSA close racing with the unplug deadlocks
as well.

Found with slockdep.

Fixes: 761f6cf6425e ("[media] cx231xx: fix race condition in DVB initialization")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/media/usb/cx231xx/cx231xx-cards.c |  7 +++++--
 drivers/media/usb/cx231xx/cx231xx-dvb.c   | 12 +++++++++---
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/media/usb/cx231xx/cx231xx-cards.c b/drivers/media/usb/cx231xx/cx231xx-cards.c
index e4119a3bf2e33..b75248a0257a1 100644
--- a/drivers/media/usb/cx231xx/cx231xx-cards.c
+++ b/drivers/media/usb/cx231xx/cx231xx-cards.c
@@ -1931,6 +1931,7 @@ static int cx231xx_usb_probe(struct usb_interface *interface,
 static void cx231xx_usb_disconnect(struct usb_interface *interface)
 {
 	struct cx231xx *dev;
+	int users;
 
 	dev = usb_get_intfdata(interface);
 	usb_set_intfdata(interface, NULL);
@@ -1968,11 +1969,13 @@ static void cx231xx_usb_disconnect(struct usb_interface *interface)
 	} else {
 	}
 
-	cx231xx_close_extension(dev);
+	users = dev->users;
 
 	mutex_unlock(&dev->lock);
 
-	if (!dev->users)
+	cx231xx_close_extension(dev);
+
+	if (!users)
 		cx231xx_release_resources(dev);
 }
 
diff --git a/drivers/media/usb/cx231xx/cx231xx-dvb.c b/drivers/media/usb/cx231xx/cx231xx-dvb.c
index 472a4405a1056..37a8549dcec05 100644
--- a/drivers/media/usb/cx231xx/cx231xx-dvb.c
+++ b/drivers/media/usb/cx231xx/cx231xx-dvb.c
@@ -1140,17 +1140,23 @@ static int dvb_init(struct cx231xx *dev)
 
 static int dvb_fini(struct cx231xx *dev)
 {
+	struct cx231xx_dvb *dvb;
+
 	if (!dev->board.has_dvb) {
 		/* This device does not support the extension */
 		return 0;
 	}
 
-	if (dev->dvb) {
-		unregister_dvb(dev->dvb);
-		kfree(dev->dvb);
+	scoped_guard(mutex, &dev->lock) {
+		dvb = dev->dvb;
 		dev->dvb = NULL;
 	}
 
+	if (dvb) {
+		unregister_dvb(dvb);
+		kfree(dvb);
+	}
+
 	return 0;
 }
 
-- 
2.53.0

