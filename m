Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138249;
	b=pZmjGoeGzE2yVG380vuDqMjemieIdB+xMius93FQaazg5tC7NJQsjtkanRTXQjfiu1RI
	 L2a4734PNJQpt3FFpLu0onKddL/hd8SUzpbpUs9VzXZp7EVxOyl0gEWIskqgqfNXULbce
	 F3HBqSyuHWtin57TuWV5f4jqslad4mQ4JJAfK43iho30F1Wv46zSZbJe9DLy70RLhDBJC
	 AbxjFHT9vNMEgSlsGV2lPiqRyc59w94fcf5ioXrIB/1hzrWtiwlsdVi5l16nNpUAf2OB5
	 hs8Lv5HNOWKryQtheQv4Fggw4tnVGNLp0YnCJqz1jD2GZ/zqeVB/mk2gFk4Np+MbQgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1AqULjHXAz1EDwt4j2mmNXnyZa2LjpAGXAf1rm7GeEY=;
	b=JLIvFVIAYBaz+JljN4xNE04NMCUz0mUxesuLRgM1ju2NtpX0u07+9+Q3swokcLQ43O7L
	 np+kBv7XH9XxoDyJS0vPp/FhuxmHYUhcClzRSgQw/8E0/0Q504NkpYdjlVeUOV90JEplu
	 CJG9Fksr4Ufcw194mnOz9R47s0mqx1le7frN7s9VilQtzU0WG8Z5z4dNT+KBrN+bGIcRe
	 PH/K8yl1Ah4dpJq/oT0hYQHfAMHwpBp+TsplOl9syt5FUkZ6UIm+NHoq2BHU7VNvknyFF
	 wu8P3XBSBGPZp+X/KP7z/e2+ryzYhHtO8TlOC5yHck1TQxAmzgjEg4d5NEqfLtiTNkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s3/qBBWF";
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0238D606A329
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0238D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3/qBBWF
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71c180e6d00so980753eaf.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138248; x=1797743048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AqULjHXAz1EDwt4j2mmNXnyZa2LjpAGXAf1rm7GeEY=;
        b=s3/qBBWFLthLbe8C6OjIWZd3Qy0WvdqeMS7SHhjGaULwsMEWyR5WZFxSkWFIg/9nMS
         VKKt3OxcHPwAf+H4ZmlQ4tsqLcM+rt4KHTslGwmPPbWbKNBjrrccalApn9V//9klATBH
         ddRlCW8FZzPJ7sRnrH6Lc6bkOMbZ9u+vcivK7ZzJuO5FzSCdcknrZquzYLxz9gpVu1Zs
         EhOCnFtGuTfx5oaIAv+XrypT/vU+2wcMmhvCxpe6JgOq1Ke91tKHC8y9q+GPeSmJaVfg
         CIPP6Bx2mSArHpT/kENHxgTGQWbDzuskyMtAO4+/+k/C4lZJEZk8Q65//kTDFwTX+4Fi
         zEPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138248; x=1797743048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1AqULjHXAz1EDwt4j2mmNXnyZa2LjpAGXAf1rm7GeEY=;
        b=A+xSYbrcEHdUmkCY7pacSDsFh2YRfZO2NbLHXL/EWeLu1k7MgOH7Xj9DuaDUnanUAi
         WQ+i5rOtQ0RhY+hXTUOBEsVxG+Lfiq+6b1FxYgw0g3wZmXJaGnk+rahIJWAKOK0+U4i3
         JTN11EDlSLfpomOGoH+ENTAR2s+XXZTPUuOKUaMqC/dku1KkQQaTeo84CuTtZXk+Pe+L
         GewFc5AyowjuqYG5sj9E14NwFyaKP2t5wMmnCJHL6rqzeRbQs8GBZvuTnwC9W4Q3tghQ
         QWLKyKiKFuWXZo2qclAOVV+rBpkUxJsvbHeuP9zSBaBIpX9l+AMPdK4o+vh5pn+lpE6W
         Wf2Q==
X-Forwarded-Encrypted: i=1; AL+hErG4Z1HKqE1i/6GCB5cfJOu6sqzci0LWbih1eDQNEt6XHn2JiZXz3e3YvctVqXu5uKzPM3wFhxXKvHX+xA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ALykOnxtvK93pzcZjDGLFNSpAr6xjSeaygeIapegUaPjqzFSj
	oRkOc7h18OOoFw4fGcykD2PEvEMPTbMp/RKZql/odY7YmqHg8KuD29Tc
X-Gm-Gg: AZFdTZfRoQqJPV/wjxuZjVbWYDRT2D9uEgcAAu8poQVkFLzpkoWSeqAUMB6OxnEhpg7
	b43KDR3T+/QgeiRna6RABTmfcBagoHnBOtgOS2Jx9bMbyUGqMsTJDJcUdG446BsD/y+XpvtpCxT
	S0XlQS9zbU5rqJjUSBqpBS0ZgzNtu5TkWXgTKHRytGvZz++9hP5/RcmwgmT/369HdVNagc9593s
	jiOhtzAwkVhzTXjfmiIxnhzr1A72zVvwk37xr5wO5j77ir/L9ft/yy5DwnAuNQ6Xtgk0580jP7J
	Dd4rfe7ymjBoUPe9tpxiB+c/GPf/tMn7iikNxnn7iaAi9HlFy+MKN3aXFBt+VI3YGIxR9xj9YOw
	hj2FtB/rrLopf32U7hRZkVvuaQT+3mMSgsIA97T6wQU6UJMpwFLudfOTu6/nsOQ2IVq4u4THjKf
	QMT7bf5JoIMobXH0d0NBXJJlOj5MfqzEvW1Qbw+Q7RL/UPL0OIyD/7JzWAiQmB6WhNhWaN7I1R8
	ADfVcbAXs9mv9LxxDKYtwNHih9GM1LQP1ij0buKQN7QfjKPtl/AoxjHz62UBK1ktx72trWf9LX8
	KMir6v1yVkHC4mzLMBUFxLOw/0DkfmeucEZ2YzJFSk5srQiuK8ZIwOV4cNVQSr87t1k=
X-Received: by 2002:a05:6820:1502:b0:71c:5053:27cf with SMTP id 006d021491bc7-71c5fc5c773mr3216207eaf.46.1797138248040;
        Sat, 12 Dec 2026 21:04:08 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:07 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 06/22] ALSA: mixer_audient: explicitly define full control names
Date: Sat, 12 Dec 2026 23:03:18 -0600
Message-ID: <20261213050334.4145299-7-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213050334.4145299-1-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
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

Previously, control names were dynamically created depending if the
control was an input or an output, a volume or a switch. Get rid of this
logic by simply defining the full name in the control structure.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 50 +++++++++++----------------------------
 1 file changed, 14 insertions(+), 36 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index e2700b08cf803..2afef52a12d9a 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -90,107 +90,92 @@ static const struct snd_audient_ctrl_type {
 	},
 };
 
-#define SND_AUDIENT_FLAGS_DIRECTION (1L<<0)
-#define SND_AUDIENT_FLAGS_CAPTURE (1L<<0)
-#define SND_AUDIENT_FLAGS_PLAYBACK (0L<<0)
 
 struct snd_audient_ctrl {
-	char *basename;
+	char *name;
 	enum snd_audient_type type;
 	unsigned int channels;
 	unsigned int hwchannels;
 	unsigned int val_offs;
-	unsigned long flags;
 };
 
 static const struct snd_audient_ctrl snd_audient_evo4_controls[] = {
 	{
-		.basename = "Master",
+		.name = "Master Playback Switch",
 		.type = SND_AUDIENT_TYPE_MUTE_OUT,
 		.channels = 1,
 		.hwchannels = 1,
 		.val_offs = 0,
-		.flags = SND_AUDIENT_FLAGS_PLAYBACK,
 	},
 	{
-		.basename = "Mic",
+		.name = "Mic Playback Switch",
 		.type = SND_AUDIENT_TYPE_MUTE,
 		.channels = 4,
 		.hwchannels = 2,
 		.val_offs = 0,
-		.flags = SND_AUDIENT_FLAGS_PLAYBACK,
 	},
 	{
-		.basename = "Monitor",
+		.name = "Monitor Playback Volume",
 		.type = SND_AUDIENT_TYPE_MONITOR,
 		.channels = 1,
 		.hwchannels = 1,
 		.val_offs = 0,
-		.flags = SND_AUDIENT_FLAGS_PLAYBACK,
 	},
 	{
-		.basename = "Mic 1",
+		.name = "Mic 1 Capture Volume",
 		.type = SND_AUDIENT_TYPE_MIXER,
 		.channels = 2,
 		.hwchannels = 2,
 		.val_offs = 0,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Mic 2",
+		.name = "Mic 2 Capture Volume",
 		.type = SND_AUDIENT_TYPE_MIXER,
 		.channels = 2,
 		.hwchannels = 2,
 		.val_offs = 2,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Master Left",
+		.name = "Master Left Capture Volume",
 		.type = SND_AUDIENT_TYPE_MIXER,
 		.channels = 2,
 		.hwchannels = 2,
 		.val_offs = 4,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Master Right",
+		.name = "Master Right Capture Volume",
 		.type = SND_AUDIENT_TYPE_MIXER,
 		.channels = 2,
 		.hwchannels = 2,
 		.val_offs = 6,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Loopback Left",
+		.name = "Loopback Left Capture Volume",
 		.type = SND_AUDIENT_TYPE_MIXER,
 		.channels = 2,
 		.hwchannels = 2,
 		.val_offs = 8,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Loopback Right",
+		.name = "Loopback Right Capture Volume",
 		.type = SND_AUDIENT_TYPE_MIXER,
 		.channels = 2,
 		.hwchannels = 2,
 		.val_offs = 10,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Mic 1 Phantom",
+		.name = "Mic 1 Phantom Capture Switch",
 		.type = SND_AUDIENT_TYPE_PHANTOM,
 		.channels = 1,
 		.hwchannels = 1,
 		.val_offs = 0,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{
-		.basename = "Mic 2 Phantom",
+		.name = "Mic 2 Phantom Capture Switch",
 		.type = SND_AUDIENT_TYPE_PHANTOM,
 		.channels = 1,
 		.hwchannels = 1,
 		.val_offs = 1,
-		.flags = SND_AUDIENT_FLAGS_CAPTURE,
 	},
 	{ 0 }, /* sentinel */
 };
@@ -458,13 +443,12 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 {
 	const struct snd_audient_ctrl_type *ctype
 					= &snd_audient_ctypes[ctrl->type];
-	char name[SNDRV_CTL_ELEM_ID_NAME_MAXLEN];
 	struct snd_kcontrol_new knew = { 0 };
 	struct snd_kcontrol *kctl;
 	struct usb_mixer_elem_info *elem;
 
 	knew.iface = SNDRV_CTL_ELEM_IFACE_MIXER;
-	knew.name = name;
+	knew.name = ctrl->name;
 	knew.info = snd_ctl_audient_info;
 	knew.private_value = snd_audient_kctl_priv(ctrl->type, ctrl->val_offs,
 						   ctrl->hwchannels);
@@ -486,12 +470,6 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 		return -EINVAL;
 	}
 
-	snprintf(name, sizeof(name), "%s %s %s", ctrl->basename,
-		 ((ctrl->flags & SND_AUDIENT_FLAGS_DIRECTION)
-			== SND_AUDIENT_FLAGS_CAPTURE) ? "Capture" : "Playback",
-		 (ctype->type == SNDRV_CTL_ELEM_TYPE_BOOLEAN)
-			? "Switch" : "Volume");
-
 	elem = kzalloc_obj(*elem);
 	if (!elem)
 		return -ENOMEM;
@@ -524,7 +502,7 @@ int snd_audient_controls_create(struct usb_mixer_interface *mixer)
 	if (!info->controls)
 		return -ENODEV;
 
-	for (ctrl = info->controls; ctrl->basename; ctrl++) {
+	for (ctrl = info->controls; ctrl->name; ctrl++) {
 		const int ret = snd_audient_add_ctrl(mixer, ctrl);
 
 		if (ret < 0)
-- 
2.47.3

