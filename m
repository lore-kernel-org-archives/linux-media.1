Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647597;
	b=dp2Ym9nxK9OQWwuA4WkU3LZcpojihtcM35tS1/ohBgnGfNPOSblu3V51VrThag5KiTu8
	 r/1u9ickIsKxwARk+iHawzzi8mHsax0EVSYDgcp9mHX5bGmZ8TPRWDzOG+TkuxkUZUuch
	 DhpM87bsfTnTlM/SGjy6s4wUrI4w+mTxXP31i6QySwFS8w9/o5+Xh5nGpu9B658IFzZ/b
	 TgRjjNd8TLcy6IN/I8OsFaCxJNdl+Eu63Ih6lkaAtEYSuDyk1c/dwU9ouw4wdkxRnnT0i
	 /cs6EjcMnRECMaXBwSKEofuzBjDw47P5g4ubSkJO+CZ+klJHbHOfkMmlwTtsax0lbPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647597;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=+CBY2fKB7CtQQC9pJf40+SzeYTYi0x244bFU/xzbyAI=;
	b=qz7PgqL4wz2iqVbrMA3+7NsKulkpBrK+gyqKAHhrXgpdPEIdEs9xp5ZogDZWzden9+Zu
	 GnmImG3sulcwLDfeAiwA/+LOOyrOq6sbBFN0zLy9fVQDG+eTetD/+Az/SgCx7p11IRAne
	 igbrk8AF7UBYf31XxUdSIV3ma5EMUx0aFVClXDEh4wPhLwUQo3iXxlsf/7Orj9WVPEJ3b
	 6Km0OZNc8Rjeg16nkzDQ3ELGE8go2/naMEH8vDyr5PanpguFp8A+tsozjEZ2X9nk5BFVP
	 aPIZTEiazLW18LgftYyV+8LNWKLcmuQTHqY7bbY7TSXxaKaZWSznGzcZlIKonMGy8qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PlGWVS2r;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC532606A689
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC532606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PlGWVS2r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647596; x=1828183596;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+CBY2fKB7CtQQC9pJf40+SzeYTYi0x244bFU/xzbyAI=;
  b=PlGWVS2rxhPHJH3H/1cWIORZuaq1seiW8Tn1z0S3CFjOIL+da3qVhheP
   NfQGb/umE1fY1+s1S60/eCq1g7X2e1dkSHR24afgu0Rm9ID71RVQJz92S
   /yGGyjvikx0vVd93bBk/L8I2EpmKJfP6UYPzNTMQoKMGGL4XiL1lxTl8x
   jf7ggiLIzQAmaqDVXQ9G1vvDKfI2E5NOXGTB01p+pecpKmFMCEN+nZ1uG
   okSIZtGx610qp7GnP8K/xSfwcwOuodXXcv+Kf48k7f5vub/oY4IMgSVd+
   GTFQmAkQUqQN05psz47LQAbXXGruPnkR/pdITpubHF7Pqfg+esbcJS7ht
   w==;
X-CSE-ConnectionGUID: YSG9zQUoQo6/K5vW4MAfBg==
X-CSE-MsgGUID: 69Cp4Ea4SRm/XwXhVJnHNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5659000"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5659000"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:34 -0800
X-CSE-ConnectionGUID: OmM4/Ck1TzKOffAktNUPfA==
X-CSE-MsgGUID: O+xHvSycSdGzTtiQMGo/dA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14495384"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:27 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id BA921121B4D;
	Mon, 07 Dec 2026 14:46:17 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Y-00000001HEz-18Xy;
	Mon, 07 Dec 2026 14:46:06 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: linux-media@vger.kernel.org
Cc: hans@jjverkuil.nl,
	laurent.pinchart@ideasonboard.com,
	Prabhakar <prabhakar.csengg@gmail.com>,
	Kate Hsuan <hpa@redhat.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Tommaso Merciai <tomm.merciai@gmail.com>,
	Benjamin Mugnier <benjamin.mugnier@foss.st.com>,
	Sylvain Petinot <sylvain.petinot@foss.st.com>,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	Julien Massot <julien.massot@collabora.com>,
	Naushir Patuck <naush@raspberrypi.com>,
	"Yan, Dongcheng" <dongcheng.yan@intel.com>,
	Stefan Klug <stefan.klug@ideasonboard.com>,
	Mirela Rabulea <mirela.rabulea@nxp.com>,
	=?UTF-8?q?Andr=C3=A9=20Apitzsch?= <git@apitzsch.eu>,
	Heimir Thor Sverrisson <heimir.sverrisson@gmail.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Ricardo Ribalda Delgado <ribalda@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	David Plowman <david.plowman@raspberrypi.com>,
	"Yu, Ong Hock" <ong.hock.yu@intel.com>,
	"Ng, Khai Wen" <khai.wen.ng@intel.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	Rishikesh Donadkar <r-donadkar@ti.com>,
	Mattijs Korpershoek <mkorpershoek@kernel.org>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	"Bajpai, Manik" <manik.bajpai@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>
Subject: [PATCH v14 02/67] media: v4l2-subdev: Prevent accessing internal pads without STREAMS cap
Date: Mon,  7 Dec 2026 14:45:01 +0200
Message-ID: <20261207124606.304453-3-sakari.ailus@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207124606.304453-1-sakari.ailus@linux.intel.com>
References: <20261207124606.304453-1-sakari.ailus@linux.intel.com>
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

The internal pads are expected to be accessed by users that are aware of
streams. Require the V4L2_SUBDEV_CLIENT_CAP_STREAMS client capability to
be set before allowing accessing internal pads from the user space.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 drivers/media/v4l2-core/v4l2-subdev.c | 39 ++++++++++++++++++++++++---
 1 file changed, 36 insertions(+), 3 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
index cf1119169a72..10bca706047d 100644
--- a/drivers/media/v4l2-core/v4l2-subdev.c
+++ b/drivers/media/v4l2-core/v4l2-subdev.c
@@ -233,6 +233,18 @@ static int check_state(struct v4l2_subdev *sd, struct v4l2_subdev_state *state,
 	return 0;
 }
 
+static inline int check_caps(struct v4l2_subdev *sd,
+			     struct v4l2_subdev_state *state,
+			     const struct v4l2_subdev_client_info *ci,
+			     u32 pad)
+{
+	if (ci && sd->entity.pads[pad].flags & MEDIA_PAD_FL_INTERNAL)
+		return ci->caps & V4L2_SUBDEV_CLIENT_CAP_STREAMS ?
+			0 : -EINVAL;
+
+	return 0;
+}
+
 static inline int check_format(struct v4l2_subdev *sd,
 			       struct v4l2_subdev_state *state,
 			       struct v4l2_subdev_format *format)
@@ -244,6 +256,15 @@ static inline int check_format(struct v4l2_subdev *sd,
 	       check_state(sd, state, format->which, format->pad, format->stream);
 }
 
+static inline int check_format_caps(struct v4l2_subdev *sd,
+				    const struct v4l2_subdev_client_info *ci,
+				    struct v4l2_subdev_state *state,
+				    struct v4l2_subdev_format *format)
+{
+	return check_format(sd, state, format) ?:
+		check_caps(sd, state, ci, format->pad);
+}
+
 #define do_subdev_call(sd, check, o, f, args...)	\
 	(!(sd)->ops->o->f ? -ENOIOCTLCMD : (check) ? :	\
 	 (sd)->ops->o->f(sd, ##args))
@@ -266,7 +287,7 @@ static int call_set_fmt(struct v4l2_subdev *sd,
 	if (!sd->ops->pad->set_fmt && !sd->ops->pad->get_fmt)
 		return -ENOIOCTLCMD;
 
-	ret = check_format(sd, state, format);
+	ret = check_format_caps(sd, ci, state, format);
 	if (ret)
 		return ret;
 
@@ -331,12 +352,24 @@ static inline int check_selection(struct v4l2_subdev *sd,
 	       check_state(sd, state, sel->which, sel->pad, sel->stream);
 }
 
+static inline int check_selection_caps(struct v4l2_subdev *sd,
+				       const struct v4l2_subdev_client_info *ci,
+				       struct v4l2_subdev_state *state,
+				       struct v4l2_subdev_selection *sel)
+{
+	if (!sel)
+		return -EINVAL;
+
+	return check_selection(sd, state, sel) ? :
+		check_caps(sd, state, ci, sel->pad);
+}
+
 static int call_get_selection(struct v4l2_subdev *sd,
 			      const struct v4l2_subdev_client_info *ci,
 			      struct v4l2_subdev_state *state,
 			      struct v4l2_subdev_selection *sel)
 {
-	return do_subdev_call(sd, check_selection(sd, state, sel),
+	return do_subdev_call(sd, check_selection_caps(sd, ci, state, sel),
 			      pad, get_selection, ci, state, sel);
 }
 
@@ -345,7 +378,7 @@ static int call_set_selection(struct v4l2_subdev *sd,
 			      struct v4l2_subdev_state *state,
 			      struct v4l2_subdev_selection *sel)
 {
-	return do_subdev_call(sd, check_selection(sd, state, sel),
+	return do_subdev_call(sd, check_selection_caps(sd, ci, state, sel),
 			      pad, set_selection, ci, state, sel);
 }
 
-- 
2.47.3

