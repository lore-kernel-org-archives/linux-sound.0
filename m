Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429936;
	b=q2Ru/P0zhpoiJ/3xKHibf4JHCQCnwa73lJD7FkNyYzbt/Z42XY2VQA7gZBic1Q3memzU
	 SbAyZIA1LUAlEsAnoqeO3qB3EaMvL46HlkZXGNDcCrUrj4EUtCGBugqcz6/1o9DUCM29E
	 IE0ILEnRbThWPQYRmJjAy5zktmq5Ooib1tVE5wJm6EqCNHTlz7OjwJWDOeSq+GiIkyN+S
	 Rfh7Sz44Ap575Y7HCcDmlwQGa8AmtCSgVloGa4+Wkw2jesb0bC0LjxYSDJeBoO4DrilAJ
	 CgvjTtG/E2CU0yPYIv3xfEjR0OiViQIvhQreoMZKIYiWI1VIgjp6JiuGBlddhydC69A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1AqULjHXAz1EDwt4j2mmNXnyZa2LjpAGXAf1rm7GeEY=;
	b=gBGoaPkH4ue0yeKP395ivhyrzMBD9wMxZfQ/E3v8v3jg5iLxQ14WiCIqHxoIQiN4hNv1
	 9yHzoFMOmUJQgUrRHURkigypS0+Tp9U5o0aK2FZe4NAFyM3Naqa8ENfWw/ZvFA2RsLAe8
	 ZF1Y9qn2kYiF1tfvTmohDjExml8b0q31lXx5dH/zjrtnJ3e62JuXknlp7CPaJFak1MtFC
	 //bh2pKhmZBft4RdtxuA1AZmxkKsh/tLJyI9ywNKzYYGp26yxNY+Xgh1gZPNQzNz1gphU
	 AvtA7I/JewWOYJsf2ugPkd892ZwHdiWCXm8Oe5qg8MFtvob3Ko63doCPd+o3dWRlp/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+1NNvLU;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E44606A69A
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E44606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+1NNvLU
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-864aea1604bso957829a34.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429935; x=1798034735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AqULjHXAz1EDwt4j2mmNXnyZa2LjpAGXAf1rm7GeEY=;
        b=t+1NNvLUztwaQ7trdcl8wYalEFrsARqk9dAOIC/39RJKNxZcwBi2WazAjkSlxMC1WA
         IS5zCCW5prcafWSyz5Zc2KhfWIE8K285ySNUU7NJYd74/NSGW5s+VKHjdqQZYgx5D/cu
         rxZ8gw33ytcAuD+8x0rrkQb1R5Y50laQTgVkqAwsERvv9pvDY1Gki8P6rfxcxnfkHHoh
         0qz3FXP8/9Ie6g+3FOSRPqAvBbv41Wm73s5rJldkRG+SGiIb+m/tBDvmHctexN0U01Nq
         phYO0PWGFMdCFUwS/ccZfmLLf8MKQ9w2ewkQ0dSQe9pkam2Qmhnkk04Q5C7nbZqJ3Ifa
         7kKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429935; x=1798034735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1AqULjHXAz1EDwt4j2mmNXnyZa2LjpAGXAf1rm7GeEY=;
        b=tlCBWMevCx37w5NuD/684Zsp2RBwBTkxMhSOsqxnSYVLZkD4RWGwO27ud6I1qgmBRJ
         dW91L98+s8GSLReYpvqTp/jX1u4WJA3o+sqO3SRvyx/ZeYGz8RxMO86kuCLge4nOs9dR
         mQFr/tIoSTLyeyfpr1NT9j7PvKuDySU4ku/2osRIW6G5RPxFUNKP3pzkmCt7+sKcd4cO
         tc35o1Ona6wYCuty+UEZHdXoTmOySvdET/GoBlajLK3tTHxInQw7N7urAk2rfSkaM+c/
         VdNBZd/Cn7JRZegv6mB6x8nWFBMwgz2tTALgrfgZmQPd6ILNKwuWm47n9vKDb/8qDKj3
         nO5A==
X-Forwarded-Encrypted: i=1; AL+hErEGvdKWflSSCSpaRMOiy8dBXhYUOAAzi0eNQVGWwfujpwJIrDF8dmdPL2CbJ7tDfKUxzY741SolOaEHew==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+iGcUPy9tUPfY/7YBXZqcbiJQ84Mr73+KdiTmy7mHXc/RCwLC
	vKLQ5kYYT5OReXENucIl2FJDgaCEkmVsDlLAusX45w25uI8ROkS3OT8h
X-Gm-Gg: AZFdTZcLbiM6/UvPRB9qShLhcvUBBk2AoHQgMfTU4UOIwYwlVgUu5ILpxrOZXj3kZBd
	1IV1spgFzio2cQdODjac4MHFM8GbIQ0zQ3tKgQ2kB4P8LI0S7451oQxHB6qA1FY8ehmtlBmP19W
	tx1rHN3vEfMqEyQR/HLTQQnPiX+dwGr7SXAIItgup0dpD8BwF05JOxlG39VgTYiTngziF5V2InN
	GuTGHRBgbu8PseWRwID2qx0TYSnDS8SoYlaqkzDEadmNGsub0edcAv7UTVmLsNknrCntCtUGus5
	VaDoLWUGdS1Uz9urnxLufktY5KDbHuu2xqzjywxtEW6DZ9m4LysY/xyWpfH9i+C6FjX5B3vZ1sH
	Kbg+8+4u2tl6/XxRgpbg32xxbJCzAxP/5p91AdODpczk3bppPHrdEa3y8xLsd0opvdY+DutRWQU
	MQvAJauu7tinDffteVuf+UCeclL4eZFmNGoUiG7cZsyOees4acG9cne3qsvS9/HvpCXXOTKr1ky
	aGhXRl8szmrGLcGOMguPEvzE7YZqBUV29BnzJFy2+EZXqBF36gJjuN2r/j8zG76aT0Q04wc/9pi
	DUdv+KrbMI7/LU/HoxuPw4UwKJTsKgNrPc7rzkfOhTNoTjDrMzUgPmCFOnNz5GRZlWw=
X-Received: by 2002:a05:6830:264c:b0:81e:b1d2:95f with SMTP id 46e09a7af769-86619755ad0mr2250122a34.28.1797429934554;
        Wed, 16 Dec 2026 06:05:34 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:33 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 06/22] ALSA: mixer_audient: explicitly define full control names
Date: Wed, 16 Dec 2026 08:04:53 -0600
Message-ID: <20261216140510.908450-7-mrwillporter@gmail.com>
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

