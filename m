Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030395;
	b=JxxmjZkouBnypt2tksHVGYtw+9V3o6cnw3yccWXti/9s2k50AJEkeFqqg5Id+ZoYPpGe
	 37Ein5fLIuEQJg9KRVuZOcaMmhHF6U80P3bPT8T2q38FfyTv0AUkzTBS9CgbxxXuEGgum
	 ircxxmfV6BdEPKOKpNfQYtARw5D22cVgxgAggjJhKGx4eepfHMXfUOb5lglZaCwWRJpq2
	 uJoRCjXTZYfuSB/V3Lv76IpSLYk/Wj5RWl3BLJTQzuzaPnTds5TpUbPFOYGfr8iY9qj6g
	 3aKfB4OYLkW0flHOMUS7QdGf36DWQIE1XDZeNLitcu6afR4Lh+x4/AMcgzTz7jNyk3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=3lZNZfmfkDWxu8jLhNTAmCU3iTFqZVTGygvitE5G44s=;
	b=oM0RGg8BJmUfjZcJvPGzfFNMscCNh79ZwoLuIKsuo881o6KnlKZ3Os4D5u81R/Nube3e
	 Gms9iycPpz7vBH2bZsmr+Mn1QeP+mfH8hScFNQBM4a5HNfNduII/+afXM6UYsPvbTv7mS
	 UweanUGZAL39IJynvkFbyz2iUNNErDTb/ETHI6i65g2aKK7SDz0/lxIMdTUOayi1skYlp
	 VXe/YA1LZZBZZl547/lSNz7nvX54RjNLngbeJq1AEst2WIv6tUx7Xk+QvZAqIEZalI/d8
	 FnvU4a+5KNXotRCLy/ZiBeufbhFRGs9ux3OcdQYiYk9KWuz0wbWUtvJSTPHUI8Fgeig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k++xctd9;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B74B606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 12:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B74B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k++xctd9
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57eb946e261so1777107b6e.0
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 04:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798030394; x=1798635194; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3lZNZfmfkDWxu8jLhNTAmCU3iTFqZVTGygvitE5G44s=;
        b=k++xctd9ijK96jcU95afnFTNlWxOGUEEruCKnofys4NM1oY1YP0F3DwpIzykZtvLm5
         h7cjW7ImvyoshVN8J1F+BYTzJ04cXOTky8hzRvAsDMvLqcjA7iuHf+JblSAUdIX3Zg7t
         XWq1VdQWbJhrsiocWpHSSVKVG9/9zaCVNXoGffPdkVQXbZebQxAZzhJ0Km+mmX3tZ3TM
         sfPXgU/TWyENvE4VZXHrs+vX4sudDFsGD37Xlq5SzaZKvlbZ/qWTLwFG7s657UFoiIOy
         ZngYx5dOpUpxE2d8uNjmZsqSwV6YkLlkxeCnr5HKgLKjjUk8B9T7yWMRXUlW/X1kTCqQ
         dqrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030394; x=1798635194;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3lZNZfmfkDWxu8jLhNTAmCU3iTFqZVTGygvitE5G44s=;
        b=MwgFnaG620GVu0m+NowD9ppPSL9i6KLzu5rG3Db4YSulZ9GJALct3bsKW4SPIF1fHS
         R6pE7PIvmc7WGn2Bqr5K5vwe3xEk/1sO83Zy5ZalduGlncZtJGh8qhFcxo6zNSjPgdq4
         8kAVXR+o76GTq0Chg4kGDQ0NdBLNgr7ZO4dBe490j67ra+qezbI67mj98xXzHUYqHU2I
         FPfN0pCbHa8gmZ/9gIx7HZdyNjNRH53tm6gbXp9gmveSYHkiSPLq3hi4PmJzIOppHrlC
         2ZOv5ZGzzP9yZIuOE/Kx5p177pc6EMu0gFyUp0+A8NJp9df2OJH/izzWQSAzMIHroDWa
         nC8A==
X-Gm-Message-State: AB4q+uFsral4lN5cjstHbvOnFuxemLgfvXn2dyEaMwCCwWw8xVAlgZ5i
	WUJLBR++GxJIkx3WiNJZIPA3RluhT+PRXTpkp2HkKcCHqwU2xF5nMIavNsvZQ/78uMws8DKf7bF
	/14jz4qOD7CvnSu/sKL1GtOHt2w65zuOc5wQYssQwWWDXiRVsGdTYOdMD7ybvT+G6SEQj+RRS4X
	m+obnQs56PrrCdAq/EgX558s3E80hge8Ej7+1XZHJrtm0iXlq/HPuk4iv3CCmSFit9hCnUpEKaq
	EQ=
X-Received: from jafr17-n1.prod.google.com ([2002:a05:6638:afd1:10b0:624:dbe8:f092])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c110:b0:580:370b:8e43 with SMTP id 5614622812f47-5899c4c028bmr4679482b6e.17.1798030393624;
 Wed, 23 Dec 2026 04:53:13 -0800 (PST)
Date: Wed, 23 Dec 2026 12:53:12 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223125312.812404-1-zhenwenliang@google.com>
Subject: [PATCH] ALSA: usb-audio: wake the remote control hwdep reader on disconnect
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-sound@vger.kernel.org
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Content-Type: text/plain; charset="UTF-8"

A read() on the Sound Blaster remote control hwdep sleeps until
snd_usb_soundblaster_remote_complete() stores a key code. That
completion returns early on any URB error, and
snd_usb_mixer_disconnect() only kills the URB, so a reader that is
blocked when the device is unplugged stays asleep until it gets a
signal. A task sleeping in poll() is not woken either.

Wake rc_waitq after marking the mixer disconnected, end the wait in
read() on mixer->disconnected with -ENODEV, and return EPOLLERR |
EPOLLHUP from poll() once the mixer is disconnected.

Reproduced on next-20261210 with a USB X-Fi S51 (041e:3042) emulated
by raw_gadget on dummy_hcd: read() on the remote control hwdep was
still blocked 10 seconds after the unplug (3 of 3); with this patch
it returns -ENODEV (3 of 3).

This problem was found with AI-assisted search for siblings of recent
fixes; I have reviewed the analysis and the patch.

Fixes: b259b10c420a ("[ALSA] usb-audio - add Extigy/Audigy 2 NX remote control support")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 sound/usb/mixer.c        | 3 +++
 sound/usb/mixer_quirks.c | 7 ++++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
index 38227a0ffad3..eccd13e5ff51 100644
--- a/sound/usb/mixer.c
+++ b/sound/usb/mixer.c
@@ -4016,6 +4016,9 @@ void snd_usb_mixer_disconnect(struct usb_mixer_interface *mixer)
 	if (mixer->private_free)
 		mixer->private_free(mixer);
 	mixer->disconnected = true;
+	/* wake up a blocked remote-control hwdep reader */
+	if (mixer->rc_urb)
+		wake_up(&mixer->rc_waitq);
 }
 
 /* stop any bus activity of a mixer */
diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 7614b73eb8b4..48b7f74b4120 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -228,7 +228,10 @@ static long snd_usb_sbrc_hwdep_read(struct snd_hwdep *hw, char __user *buf,
 	if (count != 1 && count != 4)
 		return -EINVAL;
 	err = wait_event_interruptible(mixer->rc_waitq,
-				       (rc_code = xchg(&mixer->rc_code, 0)) != 0);
+				       (rc_code = xchg(&mixer->rc_code, 0)) != 0 ||
+				       mixer->disconnected);
+	if (err == 0 && !rc_code)
+		return -ENODEV;
 	if (err == 0) {
 		if (count == 1)
 			err = put_user(rc_code, buf);
@@ -244,6 +247,8 @@ static __poll_t snd_usb_sbrc_hwdep_poll(struct snd_hwdep *hw, struct file *file,
 	struct usb_mixer_interface *mixer = hw->private_data;
 
 	poll_wait(file, &mixer->rc_waitq, wait);
+	if (mixer->disconnected)
+		return EPOLLERR | EPOLLHUP;
 	return mixer->rc_code ? EPOLLIN | EPOLLRDNORM : 0;
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

