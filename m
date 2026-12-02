Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235175;
	b=Vvzb9T6oI9/LKCM64PGOOGEnIZwreyw+OkIToP5DXyE+pS6d+lau+627vV3elcuENc/r
	 uwbeivwV4p1fdMPm7YC+hbhz7iO/90Tc3yQTs/VCDV4A1+bo4e4d6EWCI5ZL3sgSodgVi
	 ZwSBAHi+YNkQWjC8Ax69hDp4yLkxI+hQ988wLbs06nyJAL73CKAkXLMt2Ul3l5RggwEzA
	 F+SUcKwvhvnOgFlMuOV1bealMg3KGgP77nYuCKGt8tOfYfx2NG8VQOZTSrWBTSLipubvp
	 Sjgpw9FsAo+xKBK8FdfeOIZwke6XIhLEjlyFpqn3YmN+QuZ/KuzM10r5US2GfaNC5CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sGu6WoGHrvVNVSwz84VTF5CWasrQwx5NyRQkXRHgtPY=;
	b=PqFlKywWK3h8YgVNyUwFBhNNiKfzu77FtCzOF1yBaWfDCopFO9d9zcyt6+DnS8la4JEB
	 YLw7OOe+DwKlUrBOkWza+3lATu+iQx9tT88dJJSlJERgUvv9FbLgqNA/rNzw+X7yew1g3
	 Wwwf8hovx0vwox75mSbK4MSICDsqBs1VLW1TfHmqmH/LoSx0fpoX736xqKK7jg1Ah+RIA
	 oSqu3mc+PE9ay6Kn4EN2Ldw4UvjHIwe3Yvg289qUQMUddVmDlCBkE2fGqnNMn18oAUqTy
	 ucRIwjrDEBCrYwDfrBEKypt19tA7zFCY/3/LdL/SJdEOJzigt7dNHwGXl4HNktlnRTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmA5PdhC;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227CA60A2603
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 18:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 227CA60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmA5PdhC
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3369bdbd4so3415058e87.3
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 10:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235173; x=1796839973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sGu6WoGHrvVNVSwz84VTF5CWasrQwx5NyRQkXRHgtPY=;
        b=hmA5PdhCWZbIUDYKZYD6uRxuJwfcu/0dpM1J1d33QiEfhNJ7KrOojtg34S+nJXJSrH
         7S9wa6vA8tT8VJeJXVomzHb1Vb6KPvQQ+cMk+7u90Rzzn/kMuwsqpnrPFCkDYxTDcAs3
         tHANwxffVL05SchrO2r8VsDcd4yev+Tetm7FmLFukqfCtm5STpNXL9N99oZK9Cf5reHq
         tGmSZMbjPLZzXg/wn3GwZXXxRPWekyzTEJ42EoGz0tt0ZJhDJCr4xNgr+ISooAkX6iJ3
         eEa29xJToeIxMraPyPv3Bm//fVobjgJFSYNKMrtMc6PTVJVuHutsrWzo7E/RblVL/l6n
         GEKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235173; x=1796839973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sGu6WoGHrvVNVSwz84VTF5CWasrQwx5NyRQkXRHgtPY=;
        b=X6LU8QRKpWc9BLN/NfcC9jtcJH3HcBTppRqRUWMRdwLG2S0zFFAe8wx1xp63s4zow4
         mmI1dQLKcQdbKwcrRPC66C8pJD1Jjoq9TMIZ845KUF8Ui5+1pMXZC1Wmck4vKrjLyaGR
         9fWfKz5+b5yIwaGIPQ/JR+eCpb87hvwcMuQUs8nSW1O855HB1FFTENXOAqe1RSByD7OD
         jPRXCPTsLYhog3Ky7fPzPxz3ItGzQnluNEE0fYLr7WMlqjMRXUcpTfnYE7WKTU9BZVYt
         l5H0oKy7tXrqE0YveR0HfJnDJ8+3E0Jbe11dRrhal5NY5It7En26W4LxUxk+CdtBrunO
         stnw==
X-Gm-Message-State: APuU4Z+s1gkwR7S0BhWRssjaz6PnyjZI5cGqDwPrkuhZGApCHp4y4Tnu
	4CXkmi0+hKnHVVyk69e56zSR/rapngx24DlsQN7kYC7/jIjJutNcrUk/
X-Gm-Gg: AZFdTZeZ62U4GKwIxu1tFyX5Ud0AOw33VAOFfhQuyp2YLjV6M67BKsU7YwEkFArCs9M
	XrPbePI6ZszsVVsewIAW+KG55c2umV6dPgyeyXqMOVZgMsqSyHQu/JEXHS/xwOzWUyrhlc+Xk3G
	mJfbNsp/dNChizVB6ByMx1zBjTjk7b2DMTfi9WcwPH9BGIzfY/eYEC9HsCbJmyfY0TUTKKmOdo8
	aXoiXFtmRvVpONf7qFACwae46jvkwlkFVSY2xbsTAWnPchJ6a/nMkkf/DZG8KsMcg8f44CYBin/
	P3wYeEfco3YvT06UJFF1UT+MRw+1dxvj1fxdtc1okeMBo1B9LhJrEA1lWyRRXz6qYZmXzbdAR4w
	mzRUZXD1BUL086y2llxjw+YeXRlHkTPSQ1Nt9wZX6fvL3uTT8psC1M9y3tLeF8mnhEqD9Yli6y1
	1w4Zb2x8uaKWXIc+cmGDYeZeve5aceahgO/8r4ENiVrJXcMY3Lnlcyw8oGJeGzM06NsEKuBFVhK
	RUkhTtHckl/cXQv8bSYumnQ5VJPDDEk4kEl1u7LvV+wsvhnoWkQiLQjqnRBkL4OSE6O4nFZC6Ix
	a7NUlRztgd0m8OWPTuz7X03/0Vy7OEKea4GK7ahdhYRWPyfPw5DOrze7qTmrfz7v6Q==
X-Received: by 2002:a05:6512:3c8e:b0:5c0:c5e:3ca with SMTP id 2adb3069b0e04-5c1bc7f974bmr13066039e87.37.1796235173355;
        Wed, 02 Dec 2026 10:12:53 -0800 (PST)
Received: from v-nix (static.209.21.27.37.clients.your-server.de. [37.27.21.209])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c36b51dcffsm850790e87.55.2026.12.02.10.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:12:52 -0800 (PST)
From: Lee Volkov <voilthuman@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Volkov <voilthuman@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] ALSA: usb-audio: Reuse active sync endpoint format for implicit feedback
Date: Wed,  2 Dec 2026 21:10:13 +0300
Message-ID: <20261202181013.145045-3-voilthuman@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202181013.145045-1-voilthuman@gmail.com>
References: <20261202181013.145045-1-voilthuman@gmail.com>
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

On devices where implicit feedback shares a capture endpoint with
multiple altsettings (such as Solid State Logic SSL 12, where 16/12ch
capture altsets support up to 96 kHz and 10ch Altset 3 supports up to
192 kHz), opening capture on a non-first altsetting (e.g. Altset 3 at
48 or 96 kHz) and then starting playback triggers a failure:

snd_usb_find_implicit_fb_sync_format() scans subs->fmt_list from the
first entry and picks Altset 1 because it also matches the rate and
channel-agnostic check, ignoring that the shared sync endpoint is
already open in Altset 3. snd_usb_endpoint_open() then rejects the
mismatch in endpoint_compatible() and fails playback with -EINVAL
("Incompatible EP setup for 0x81").

Look up the live sync endpoint with snd_usb_get_endpoint() under
chip->mutex first; if it is already opened with a compatible
cur_audiofmt, reuse that active audioformat directly instead of
selecting a conflicting altsetting.

Fixes: 5d15f1eb4560 ("ALSA: usb-audio: Choose audioformat of a counter-part substream")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Volkov <voilthuman@gmail.com>
---
 sound/usb/implicit.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/sound/usb/implicit.c b/sound/usb/implicit.c
index bd4d569a8..56fb87345 100644
--- a/sound/usb/implicit.c
+++ b/sound/usb/implicit.c
@@ -3,6 +3,7 @@
 // Special handling for implicit feedback mode
 //
 
+#include <linux/cleanup.h>
 #include <linux/init.h>
 #include <linux/usb.h>
 #include <linux/usb/audio.h>
@@ -16,6 +17,7 @@
 #include "card.h"
 #include "helper.h"
 #include "pcm.h"
+#include "endpoint.h"
 #include "implicit.h"
 
 enum {
@@ -462,7 +464,8 @@ snd_usb_find_implicit_fb_sync_format(struct snd_usb_audio *chip,
 				     bool *fixed_rate)
 {
 	struct snd_usb_substream *subs;
-	const struct audioformat *fp, *sync_fmt = NULL;
+	struct snd_usb_endpoint *ep;
+	const struct audioformat *fp, *sync_fmt = NULL, *active_fmt = NULL;
 	int score, high_score;
 
 	/* Use the original audioformat as fallback for the shared altset */
@@ -475,6 +478,25 @@ snd_usb_find_implicit_fb_sync_format(struct snd_usb_audio *chip,
 	if (!subs)
 		goto end;
 
+	/*
+	 * If the shared sync endpoint is already open in a compatible format,
+	 * reuse that active audioformat instead of picking another altsetting
+	 * and failing endpoint_compatible() later.
+	 */
+	scoped_guard(mutex, &chip->mutex) {
+		ep = snd_usb_get_endpoint(chip, target->sync_ep);
+		if (ep && ep->opened && ep->cur_audiofmt &&
+		    match_endpoint_audioformats(subs, ep->cur_audiofmt,
+						params_rate(params),
+						params_channels(params),
+						params_format(params)))
+			active_fmt = ep->cur_audiofmt;
+	}
+	if (active_fmt) {
+		sync_fmt = active_fmt;
+		goto end;
+	}
+
 	high_score = 0;
 	list_for_each_entry(fp, &subs->fmt_list, list) {
 		score = match_endpoint_audioformats(subs, fp,
-- 
2.55.0

