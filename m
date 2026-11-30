Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057110;
	b=NvCg3pu0Lenlle/1ZDDJnW5rxHA/UE8+Q0u30BSbPKu9WXbndqz4zhjbwdVuH/4Uecu/
	 ObZubVRaaSIOylwU1kQ5fbewlqk7+KFn+qFO0kriotxkhb4UjaBG5+fBiQ8NGUgL+iJAg
	 c+NdUPRjldDheC/JfGdjWSeddnLYizrpuEQfv8Bx9I+xl/30FpFeJEGYVdvxaLu0k0HKZ
	 Y9Ab8Lc1L9MCobqn7PgohCNdbub5t8xk1hhMKX9QsJfMEB2S1AXhBmbMQQHWI6ovzFM/W
	 p5/28LvcJWFxiwGV2xa1KKdJzlRE8ifN+kVF4u47yohXHEmavlznmbHRlQi0s9Asovw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xh5sUjfux35xHfu9qwc4zb12VSZ8Kt5/Th/6WRfnG6E=;
	b=Y2gjqUzwRv9AyJHc2eFhaYm2zela3GiyNLtZ6hJ8j1UGTwwWbB1+d/FRqkMUcQanCWWI
	 jvn6EdLgO7KZxQXFkmSmf+h4C550feWKT37pjSeAOTby1d/EdWatHpu1U8xIAiWt7NggC
	 Ym9N/rkfhXDFB1rWPkscEkVxKk0IH/AMYizVpKFmtVe/LnpALORZGQGwqidgG0Zi/soKx
	 y65IltzvyMj74AHmcmXv+qSYYt8Lv/CYhmPTLN1A56yVCcFB5+JZYA/blPRclOF2Dn9na
	 cr5tL147Xp1eVKJCs1luzOQQdL3dFHcmnlsYs3mIoWDXSvLQNHcO6MilItRYnPPV3dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmbXmsnt;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AAB606A32C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16AAB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmbXmsnt
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-716b58a4365so5970881eaf.3
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057109; x=1796661909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xh5sUjfux35xHfu9qwc4zb12VSZ8Kt5/Th/6WRfnG6E=;
        b=qmbXmsnt9paWPgdwLwvC2QA/bZuqZlAKIashhkW3lwAha3kKTtRalezgwGroa1qHJl
         Rgs66bH+s7Lko1mVS3RSz7IPh4wpXZGwYoUzCnzg9Y1AG+zuqzYuAY7n4Ri7LrLFtzbM
         JBKo0XIGSGlBMYqzLypDfUJvNB1lLz0RpNJRTjxEz3hUZYC1j27G9su5ShN890jPLYPd
         8LBxfvtZKunSk0EU4CxBxpBs0CZvitzbiSat8EwOZG6JcYH5xDCBa5Gv6eDG3kVdDWz/
         eDrD10v4N4k1TIuuopcMHKwOcAOkMOoSc/exgMDZPbtaOszTDJtOCt78SxLXJm73gzFS
         o00w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057109; x=1796661909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xh5sUjfux35xHfu9qwc4zb12VSZ8Kt5/Th/6WRfnG6E=;
        b=A2t/YaO3IUhurqsVTYuJjYWfxRR5Fil31QhEEG3mx3EIzyvv+ZniPNmz8qzP0WT428
         psG+GXg6jaMD2hIvZ56zJ+bgiwPYjn89oyspHS1igaGWbLmzsIupAWaLe4i8eKdGPoAg
         ZvE7+88vAruIdnFnz3BxsvqFqJo6BDD6KrRfiP1SqmqY+WWHuJnu3CKaRAIg17p/oE97
         5ZHtG+I0IkmxvAVIqQYkCE/MFR/UotrT9H5ygQf0Ci4j15DbI7kyuk/fHhP9fHx0DBB9
         tgg/ncPBUdDX+Tqx/fe9QVG+iEW8p9O4bOu2kctzOgzHyXdmS4UlQHojH/nR7d0bd4qt
         iqhA==
X-Forwarded-Encrypted: i=1; AL+hErEPE/bIwiJmNyQo7W+Z7uKhm7T5JkrRJiNV7Aplv2u3Nj4+CeGQL4Q90HkxG1JPX03QXCBI1pdkz574pw==@vger.kernel.org
X-Gm-Message-State: APuU4Z99mW6jvRka7UO1R9MkCjfh6pySl7yh5KCybhxkEzVQIMGIyGhv
	SoDHl7a19CPxyV2MBLTat/Guni8tj8Uj3rfq+Uk2z5Hk4jPoCmmvh5OS
X-Gm-Gg: AZFdTZcmuTq3EGdrzpoVEN3aNDoUX1SPs4NdIiAnRpYliSzKFfSKtpkBbWaTdKobvLJ
	gmKBhDsxk2F3VQuz3mFKAJ6hOWgy+BEJ3PTe0scoPefRh4by2wL8GO3v9VlUrzMBAfuLTj+xe8J
	FS16KjpO5vpT9DaMI3w+WGjfv1kKasD+NBEju75PxtbfrEMBHmURRcEXyrI2W+cRj7MCbspUupF
	50S20MiNima0x4Ic9lUvNCuMTVNckzGRlBHfj6XhvoCM100TpJIQkVh61vdMshuR6qWCitCt+HO
	G7iSmN8WPL1aEyZottqJhgrKadNXHUldeyQ6iEbPPnNWgKwgvzH79aW3UYfd3dLB/iLUI8wg2QP
	YUxFh3uLdCtfltugo01ncHwf37oqCaog548bcfiZjhevnQEFUxC1c/aQteO3GWt9/OOjNF5FnbY
	0PsT8xKGMpQlF38gZeCOZnWeeXs6qjpyiWWfPUySoPqjC+h6Tg0dWBms0DNK9oMJrMR8c4kYDAV
	tM3gqe6crE2ZhfHbidxgD2ZZjPG+qzqKhdXLw393DcOqZwINqTz0ed/SshK+L4L8xCkl2OOh6Cv
	fNAYwHM1PJQwTgD8Jr7uw+bF6/Dw5UEyEKP31NlWgkm114VBinjRvN2jDwzQDnKBhyo=
X-Received: by 2002:a05:6820:1354:b0:71b:c012:2953 with SMTP id 006d021491bc7-71bc01229f3mr1175510eaf.66.1796057108888;
        Mon, 30 Nov 2026 08:45:08 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:08 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 06/21] ALSA: mixer_audient: explicitly define full control names
Date: Mon, 30 Nov 2026 10:44:13 -0600
Message-ID: <20261130164428.2930348-7-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

