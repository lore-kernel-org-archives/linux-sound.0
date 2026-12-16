Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429938;
	b=FFHrPc16QFrEDhCQwo6DwolviETXiSUz82CyjHVfXMqQGublkdvkv/QUS8aFHGrXTrCc
	 vFzFs0uufzMsbU3TfWamSd8bDmqQuW9POGEF2XK+yWk1wxjpfol5XNOBXWvH1ZXhcrm0H
	 dgTjU1pctwop1J/6PDAlnf+PR6qc4+0khXlR7YyIinUIIdEGNnzCfYX6SnFXCx5EeEtMC
	 jwDmvOyAi3AHHB0ZipbusiJFb+/t7JZ6FnI/XvBx/hXNO0gwj5IP0ItjkyyjVr5iFEole
	 HCBJXHIf5bke3M3Fm4n02RlsEt67p3iCP8RATAdteK49EQd8iJpVetn2ZvpZXf+129A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=chJo/3gCs1Ii6CQjfwSs1t8XB0mB4Pr/zpf3SO40NA8=;
	b=qa79kgqXMoIvLmAGJhZgMvPtariEWpUhtfKq/qJF3Kou3RMVb+k6PnuGjVo0bS5s0WDO
	 IH8K36pqmdO0UM9qmGxRL3t330fNDxmK96xLIjUfessggOMlxjd9gNKsAGvgwmy4hKcAX
	 MKYC+QDw8UlECjBmeaY5P3RtDCKJoKtQ9eRDd8qHD3kqWmGl8gZIwUypFKdxlPKOlX4uP
	 7Desg1sl98clTGZ+qY8FfJHXDlqepDiQr2ObEvffBlvZjb0MzbR7wgUT5wPO21lbHmWC+
	 NlDxV3G6ELuHLEzj/Gk2Lhk5xhy5QzJBVL0va/UuhpVam9qMCb/qIwGnMhIMRRskNhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndeUdxg0;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BBE60A261C
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BBE60A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndeUdxg0
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-866259bd6eeso223505a34.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429937; x=1798034737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chJo/3gCs1Ii6CQjfwSs1t8XB0mB4Pr/zpf3SO40NA8=;
        b=ndeUdxg0yBpSGfEkFjnMYVZHLa7p31WC9poueo0O0TPBR/w+WFWJSUW1PL7j0gFNg+
         DjAeTnfci1aOFW5Fku0B4Z+x0QxuElBI+K2QY1IlsKuN+yv6RePoWCEnEwdtjI1MHlsz
         AMUaGLW48B9uju9Z1yIC4gMi6sdJPLXRTZ/S10vwmgcxaHpVXJG0ODNCHjHxQ5SN6lxb
         XdOVHSmuuDmhOnjHF5Gn29oRDKtRy2oq99aBWWYOo6aN1wUDJgYq48pNdu2RTSBUeOak
         gskcsKhs+pxOVWwKKiINrrRrK7m6qwObuxE2m/iOScxVyxCbC5jZLl6a68lgk00LhAr1
         eH9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429937; x=1798034737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=chJo/3gCs1Ii6CQjfwSs1t8XB0mB4Pr/zpf3SO40NA8=;
        b=vvZ/rRubHXf+W2+m7XX/5y+5iwmiiuWLfA8fYzGmRqHc3FGKpZksKucBsC2YNYYa3W
         YLw+hoJ91rnotUQxndgxZL4+K+f6SExe6WK7A1PVUVb+UQ5+CWA86Cgpn8WhGQcoYqMh
         clNMvzV9p/kqTl0O1HdTdaxlrTp7Ho2hem6h3uTEvBeyd92Gxh/k9gP5Httg0TuDnMlt
         YdSKLEovi6U3swrclHmbsNGDprSCVGeLr2qHaMSOlvyNVs9ZaQGDb94uuP0EGzX8Ks07
         7bh5op1NyVuk8ZgYhWHVQ0qLhsdSMhy5ymK4a0A2Zb5rLwTj2JapDJJnl87AncGS8UaA
         +sWA==
X-Forwarded-Encrypted: i=1; AL+hErFatlZeRUEiZnEbf2vCob57j0sXdN5xG9l3+KEWvtKKEsKnananqmoaS7OamITVKoGS6Xg4Wyo6I/mz6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEy/Hc3D+o2xaLNU2J/lZlAcJPwl3Xbv+jxzFziS1+qMSYUIQ0Z
	NqPpbe/0Ajv4VEKwOb3au/5n6GsBie1wmU9awqEQA6MYD4ZsG9x8rerrgI1IVkb9MAI=
X-Gm-Gg: AZFdTZeel4W9jZft/QPuufTW17WYkbk9tOV2xjOG0Mtnzl3kVculNORlCQR2TmswZAH
	75j4mZiKCN2uroBCjMp75XZphuxgKnUeEjq3kdNypc7Zsg4Jj5s/bMIBJDQFDfpt31DaZ8ZjSEe
	p+iQSXB+A1B8G6qGWO39qRXEDSMJkNZjB14rnPjfQEO0dZt5zeCkVF1QqIp9ejPSqetyFwLKID+
	BDopSTUkMGXa45xJLWleuoY4gmXCCatkdmzGCMRq56SAKl6GaeafHG6g2huIMai/mNdn+IK7WNZ
	/hJnQI5GktZE6KWKjZKCD6Au+sBcO7i0B1cSdWQOlvK1uSG9+iiyW5GKPhncaRiIcG7Xw/nL0Bw
	f/8mkPKgmc6z+KD4evwg+LRkUmlL+PK/wRSJeb+2mXYhul5Zl4b6h3KQ40gVKpwGjjkUSZ3tT+5
	VtNHawq+PJJGB7mwcomZU6zLaiwTgzMmNICmaJwVFCXgBcKgCECOIh5oMvRH8ew3JVQtDM3yyF0
	NX97Uyh0jrVqG7nLeXKlTM3MtemBTE3q9VQLjlSLEelfWjTFLBugN0O58jr8v/2wCiWhm+XNQG0
	xVRnLKTeZAXFlFs3PK21UonAjQsAzrLUetsNEN+ahyBASvL7xd8IamKp6/0LaqvW72Q=
X-Received: by 2002:a05:6830:2684:b0:864:4b22:cfff with SMTP id 46e09a7af769-86619749dcfmr2730029a34.30.1797429936902;
        Wed, 16 Dec 2026 06:05:36 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:36 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 08/22] ALSA: mixer_audient: Add length check to USB transfer
Date: Wed, 16 Dec 2026 08:04:55 -0600
Message-ID: <20261216140510.908450-9-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Christian Ruppert <arc@gmx.li>

Check USB control transfers not only for errors but also for expected
length and return -EIO in case of error.

Before this check, a short read returned a partly uninitialized buffer
as a control value, and nothing detected a short write.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 63714d00592c7..1f3744a7c10a7 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -244,9 +244,14 @@ static inline int snd_audient_get_cur(struct usb_mixer_interface *mixer,
 	const u16 value = U8_U8(sel, cidx);
 	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
-	return snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
-			       UAC2_CS_CUR, AUDIENT_REQTYPE_GET,
-			       value, index, buf, len);
+	const int ret = snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
+					UAC2_CS_CUR, AUDIENT_REQTYPE_GET,
+					value, index, buf, len);
+
+	if ((ret >= 0) && (ret != len))
+		return -EIO;
+
+	return ret;
 }
 
 static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
@@ -258,9 +263,14 @@ static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
 	const u16 value = U8_U8(sel, cidx);
 	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
-	return snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
-			       UAC2_CS_CUR, AUDIENT_REQTYPE_SET,
-			       value, index, buf, len);
+	const int ret = snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
+					UAC2_CS_CUR, AUDIENT_REQTYPE_SET,
+					value, index, buf, len);
+
+	if ((ret >= 0) && (ret != len))
+		return -EIO;
+
+	return ret;
 }
 
 
-- 
2.47.3

