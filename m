Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575598;
	b=KEzYdYQd2mXT45vwioaCqHEMq/bWLIj3cjFdcev2I67L0Kgr5zZ4G/tYf/62kWXQ+nLu
	 h/Tf4hTpvhcIiZPVLuGw2agk2kZqcw1q41k4He1T054hi5WQLz4dUqo2/ZNbXExW4ZPk0
	 cUkxS8h7uyr3RYfV/10J+MAyB8PVuSmRKDVU4GwUyeOHDZrPnjy1WqLn26uCcd1hEAJne
	 4cUVeEZQHq17LkcWPWpxJQqC+YpkRnbtxN4ksAx47EyDg2A2DNon4NijK5w7E/lz6ElYG
	 v7ED5DN2UroGLbBVuXQZRpGQZ2nAM+A7MwVBkkp/eGYpVjJDHbqM2M2YkiUIwWdaCvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xh5sUjfux35xHfu9qwc4zb12VSZ8Kt5/Th/6WRfnG6E=;
	b=zpw8W6fZOLPUMYzWzAE6a5dgvnJLWld6DvbF0MVwFzTBfq9cnT/JRHtz5G0Fz8ygZwH8
	 SXfq4qSYiodiV641ZuwXui8cHHpTM2EbfT94O1JtKz//nX/S8v9RYGccW4zsRThntThWl
	 xtS17U396jw8AmL/mZVCqcBCAfvXa3q7AmKuIUtGiR8mPZPPrKy2OyW1wv4NWIwOpXBE+
	 aG36VsE5VwkI8nBYr0nGcPkXWbS7o7q9+gdFOzX78S5Stk/Yg8enmfMU3JZJemqfP3h6j
	 mpKJrJa0NI27HepXtw8v/QcimJF1uUurIymBc+1bvC5xU6OTLLsqpQMdwKHinr9GhVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z5hg/53C";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C0E606A333
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11C0E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5hg/53C
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8479f46ecd8so1147994a34.0
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575597; x=1797180397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xh5sUjfux35xHfu9qwc4zb12VSZ8Kt5/Th/6WRfnG6E=;
        b=z5hg/53CSQvVDZB7VO8RnZ/USSLmR34LRDpBnf6PTx6qsbESTqeTmY+ula3imuGKF2
         +/VYILaAXXprZyf4OZwJbPYeAqNyKLqSaH1pOA74wVTPOWQD7tmku173w4BWERjYaqsy
         c+Qx/lg8SZc9wwhtYfpISmFubHpX6WRQYJ5gcPybVeXPc/tSJQABwEGOBL7HhWhEO+xN
         y1WDBBIdHBhMZtCemgWQcPCpGb3mvpDvN+XRitBY52/DEmZDRG5P3C9uTwfaQ3M/GJry
         XltwuCJP6K0gGEKKR/dG9omT3yh1IpIyrglnTYBPkuruKYokXgeap9t3UbisWVJljAgk
         p7Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575597; x=1797180397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xh5sUjfux35xHfu9qwc4zb12VSZ8Kt5/Th/6WRfnG6E=;
        b=bKClbOutPZkniSiHFC8CjTrvzjV5+F48wtPPZjLF/M4AGD8quZKVNWUkvW3W5b+hC0
         kVfkOC6BMNUG1zSk0BtLIzXrqZME/eqWT+4um51bGV0vsqT2jVIALUYtKpt6o9RqR+We
         jMdc6FynFwksXkvPIYkCiWB2Pvm27zQEkQO7xNVZJzGAO7pV/3gNnULyqD9YOG/qOWjY
         PYjzICClXYZxUTpRHLcnNq9fMjPW659oEB1XtdbdyMkbSbwKc1mEZJbTTQJEPfXahJXv
         jeVP3yx6rl0pQ1PFcT1ypkMD06IIiBgOJpY/N4B2kqZSezd9JT53t0Brl0kjgY3L5/EB
         uFfQ==
X-Forwarded-Encrypted: i=1; AL+hErFqeivxNSCjFAjXTFjEePSF7ZqFO2l7eoKO+zr1xR2eT6SEeA6OVeW3IGzWPRo4DB1MhbKLCb9FPHQ4ig==@vger.kernel.org
X-Gm-Message-State: APuU4Z/D13P+eGnelCVkyBZkkpKE8xLakNovjl+ezbWuq6z0oBDqkV1p
	KcRNNH7+DW2W7mxC5AIn84lKfMfPYviP/d8Pyan8sxHFUJupIwNW/zpp
X-Gm-Gg: AZFdTZevCe6i9nE1lH9cDNo+75JN+8ehLrpq75PTwtmvbq0kPpvqH7LjDa0kW+SD/u7
	61p32vG9ZC5H+VjlRGByxH1RGonHST1gxJr5CFgyoiGhaRuXQPy41iEXt4Aackc6v78aeaxjuhZ
	SWuqLKUiSKKNQvqMle9Z5rF/eUHQT3eZ3yOl26gsqZt+Q2uWb+5a8ZrNf9hFE9saOX4FPHUNg4B
	DWiEiON4kBzuRfdriTbdC/mXLbhgglrwU/ychok0VZ5OtbXnximd4S79QZ6ephoDPZI4sr8Cq/6
	WEkzE8h0YxL43w+8MdnmAUN+g2hrOTQP0eq3Ovo/LBVJLN66NJfITrfIMeWs4U2bbCGEuosMWdW
	W0rsv7tvoUj/fQ6GajqRw8a1VI4JEGQqUZMHlf/VhblwS4xM1/aqJVmZtH1zRqgESx/Z0ngM3jy
	QN2cU+uLtwM0MVkQtraXAKHVhuhnWdmLEN/p4i7hi4lxaJGYz0RjhvXbNeaeEotGue0E8dv2aif
	n4DcbgiHzoeMVk68VLGSvhjn5crP46GcDUEmtVaUsdFh+/5echWdrFultDQZgsYQdwrWZrQC4qX
	WNqbFAWkI/kXZHnm7DIZxJef9+zSh41EM4dAnYj3EsyvSQ==
X-Received: by 2002:a05:6830:2e12:b0:818:56c:a8f6 with SMTP id 46e09a7af769-863f8a18b64mr7981762a34.26.1796575597021;
        Sun, 06 Dec 2026 08:46:37 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:36 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 06/21] ALSA: mixer_audient: explicitly define full control names
Date: Sun,  6 Dec 2026 10:45:50 -0600
Message-ID: <20261206164605.3509988-7-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

