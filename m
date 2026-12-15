Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797350993;
	b=P+UjeAnPjdXkVcbUGg1QwEXZ9uydXjmEgYSvIuwxHvYi/JUMJXiTtA5dLY2t7O5dJBgs
	 +sBI3CmkN/gsVZJd2kNlkQm7nDepf8/ch8XmxoNHNXjPBUWDUXE757wcJKdIaURwH3PAW
	 bjvRuKbokhG1ss+8uKbOrDTIJRkepjnTXjuZ+/6cBsYPbukfNGLTWMlRpLo6HaZlAKlzm
	 KNSSdiKzFi1x47lqPDpkwhTXub5CLUPuYiGz7vCI7Jqe7S+8axj0Zt8hpYmCR1Iy+6CQ+
	 Z9Tk8B7/7qZ8f4OIibYu1tEtmfIYnoQ2v4C2xcUi+RyOwZvKdj3AGrr6HvvoXx+w+Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350993;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ijxYOmSlwJjfB/T3TEzShlF+D+tJohHdLWBYU8Rtd7k=;
	b=jylehtJm8rUQSi2pY1Ly36QoFMTJUIHDByNNr8ymUsY5DiFdHQw907ZBJGaWk3knbosj
	 4OZXWAjh6viGX7S7hrFg+wfke7ThlfW9qhYeXr8fRT6pR3JqdAs6HxfH+MREB9Jx/GXM3
	 jO/SxeXMeP7Z7+icax67qASRAurQ5aLq5ZnhYigDsnV0sg6Pr7wetX6YeKH1mNCDYRSqL
	 s1Npyhamqui9ifQ0WqGS69p0dcH00q4Pia0YV1eCSRroVNOYXxyQfjkFZiZVrSUPX2Zap
	 sWggBvKeJfjmYRC7uKo9afYOrVoTiLRXl10jC1aSSXlguUvSJA3kkqSMBnl4M98xgyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljUqxlEq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A47606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 16:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljUqxlEq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797350993;
	b=Ua2VuPoXMfkHBphrkj0CQOXwCioKSXFhiWWX1OU/SMnZtNe2+2CTuCrjzrqrlvpDxxzL
	 zYmnpSu472XQ9O2u2Mke8Zw1ESchmSzk39RZ2/wIIjUcJlDE720hm97lIow+wkl0WoUF6
	 /fPOMOJzhkERn+5eAOqmOOdonFdgVY72PdmsNTHx+Jewv1eJY1whUBGf+J9Ik1Ra5KH7l
	 bzuzE/DyAGKAi7In3ohfVKxwzlGtwr3UIgWhZwXxYBow36rJumiwQKEHc4SuGYt4A+pgs
	 vTyQeRwJmqKatTU0E0J/dfjcOTyrDEKstHie+y/u4wyR0Im8xqY0frainKKxhejlwXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797350993;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ijxYOmSlwJjfB/T3TEzShlF+D+tJohHdLWBYU8Rtd7k=;
	b=vP0HDQxOXzYCO9qyeth6tAeJE0PzBrrLCjSuRCuiO5rwAp04VYnQG00gKgIRsiD46YiA
	 eDw6BCOzT0dE8Y2dAIJEl0B3ZSTrcowMPAd2zE5Y/CgC/KiASkv439jkPfWbhliT1x4He
	 R62SlkkrptTMPkO64QMI8+NNMOlzDKXPgjDQIgqvINFH32/GvMvIJ3z2NjeIwUO4iaK+0
	 Qi1RSazOY0Yj/pMwH0DMtIn5m+FhVuQG3CKCtMNxw9PsGDV5J7o47AevjEJLqdXb1VpEZ
	 LWzifvlrxG8gBQ/0FGuFZiRS3jEJDwDiNHtHvMCwzVY3h2mEK8o9YetaqyMse53lmvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A169E1F00936;
	Tue, 15 Dec 2026 16:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350993;
	bh=ijxYOmSlwJjfB/T3TEzShlF+D+tJohHdLWBYU8Rtd7k=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ljUqxlEqdwCibv5LVf6rQ/5suRb/waIWRLt9/CzzqWCzRSrL3gRoS03HxryPCHc9G
	 Ls71EmpWn2BLl/5ETzpmXVkQBk/SG6iGqZsNVlElgHlgz0hjI3eijCUjhPF1ag123y
	 2pC5STegGIeF8QashilcgWziBMLA2kzLAbuzstrEZPxlaMNGfpii7h3XnpC4qCVBS3
	 0qjDvktPyXhWFLOA6YQEiWVo/v3xfgifZUCpvoxzsGv9+d5E2sAfHIUd/STdykyul2
	 wIWr0IR71eoCRb4LITMgdSjIYR8e3o5+1fmdFsVZszUgyJ4/2O2qf7QhKZr90hAV10
	 LSlQMaGCgI5Xw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 111505421B;
	Tue, 15 Dec 2026 16:09:52 +0000 (UTC)
From: =?utf-8?q?Martin_Lindel=C3=B6w_via_B4_Relay?= <devnull+lindelowmartin.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 17:08:34 +0100
Subject: [PATCH] ALSA: usb-audio: Add output mode control for ASUS Xonar U7
 MKII
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-xonar-u7mk2-output-v1-1-9f399baafb6d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm1CJ0GBqxAWY61aCDNkfgwJ4
 e6OuPwW7+0QJahE6Ksdgnw0qncFdKmA39a9BPVRDKY2VzLU4OadDZhvy2zQ57TmhNS0HZNlqlu
 GEq5Bnrqd02H8O+b7JJx+JziOL+UmzcR2AAAA
X-Change-ID: 20261215-xonar-u7mk2-output-1589c1ac108c
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, 
 =?utf-8?q?Martin_Lindel=C3=B6w?= <lindelowmartin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797350991; l=6358;
 i=lindelowmartin@gmail.com; s=20261212; h=from:subject:message-id;
 bh=ws/HOnLU6nljYxpKmfeLt0zGNAS1YbWhbw60L6mdLmg=;
 b=1F9JsQK9lMHiJ7pT4KbzVIFpb0f7wAHsdZIc4YtmU9jjOvgndQ8pUtZ+WNUCuuV/W6JP+BHMC
 YZqQOuI5J2MBbFzCyCFzJzlsPjhxnKMMtPVINScOQ3mQR3aeqwPM31+
X-Developer-Key: i=lindelowmartin@gmail.com; a=ed25519;
 pk=MDC9LCTkteih1PEmY80lZyYjH9E7WccgSpNJABr0D5w=
X-Endpoint-Received: by B4 Relay for lindelowmartin@gmail.com/20261212 with
 auth_id=1890
X-Original-From: =?utf-8?q?Martin_Lindel=C3=B6w?= <lindelowmartin@gmail.com>
Reply-To: lindelowmartin@gmail.com
Content-Transfer-Encoding: 8bit

From: Martin Lindelöw <lindelowmartin@gmail.com>

The ASUS Xonar U7 MKII (0b05:183c) has a button that switches its
analog output between the speaker jacks and the headphone jack. The
choice is held in a vendor-specific control of output terminal 7:
control selector 8, announced in the reserved bits D15..14 of the
terminal's bmControls. Its value is a USB terminal type, 0x0301
(speaker) or 0x0302 (headphones); GET RANGE reports exactly these two.
The Windows driver sets it when the speaker or headphone endpoint is
selected. On Linux only the button could change it, and the device
powers up in headphone mode.

Add an "Analog Output Mode" enum control (Speakers/Headphones) for it.
It is a standard mixer element, so it is restored on resume and updated
by status interrupts. The value is always read from the device so that
changes made with the button are seen, and alsactl store/restore keeps
the last choice across reboots like the Windows driver does.

The control was found by reading the Windows driver (ASUSU7MKII.sys
10.0.0016.9128) and checked on the device. Tested on 7.3.8 with the
device: the control reads back correctly, switching it moves the sound
between the speaker and headphone jacks, and a change made with the
button shows up in the control.

The analysis of the Windows driver, the code and this changelog were
written with an AI coding assistant, and reviewed and tested by me.

Signed-off-by: Martin Lindelöw <lindelowmartin@gmail.com>
---
This is my first kernel patch. I have a Xonar U7 MKII and can test
changes or provide more information if needed.

My background is industrial automation, not kernel development. The
code was written with an AI assistant (Claude); I have reviewed it and
tested it on the hardware.

Tested on Linux 7.3.8 (CachyOS) with a Xonar U7 MKII. The patched file
also builds on top of sound.git for-next.
---
 sound/usb/mixer_quirks.c | 114 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 114 insertions(+)

diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 6ab868182..bca67181e 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -848,6 +848,116 @@ static int snd_xonar_u1_controls_create(struct usb_mixer_interface *mixer)
 					  &snd_xonar_u1_output_switch, NULL);
 }
 
+/*
+ * ASUS Xonar U7 MKII
+ *
+ * The output terminal (ID 7) has a vendor-specific control, CS 8, announced
+ * in the otherwise reserved bits D15..14 of its bmControls. Its value is a
+ * USB terminal type and selects where the analog output goes: 0x0301 for the
+ * speaker jacks, 0x0302 for the headphone jack. The button on the device
+ * changes it as well, so it is always read back from the device.
+ */
+#define XONAR_U7MK2_OUTPUT_TERM		7
+#define XONAR_U7MK2_CS_OUTPUT_TYPE	8
+
+static const u16 snd_xonar_u7mk2_output_types[] = {
+	UAC_OUTPUT_TERMINAL_SPEAKER,
+	UAC_OUTPUT_TERMINAL_HEADPHONES,
+};
+
+static int snd_xonar_u7mk2_output_info(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_info *uinfo)
+{
+	static const char * const texts[] = { "Speakers", "Headphones" };
+
+	return snd_ctl_enum_info(uinfo, 1, ARRAY_SIZE(texts), texts);
+}
+
+static int snd_xonar_u7mk2_output_read(struct usb_mixer_elem_info *cval,
+				       int *val)
+{
+	/* the button on the device may change it: don't use the cache */
+	clear_bit(0, cval->cached);
+	return snd_usb_get_cur_mix_value(cval, 0, 0, val);
+}
+
+static int snd_xonar_u7mk2_output_get(struct snd_kcontrol *kcontrol,
+				      struct snd_ctl_elem_value *ucontrol)
+{
+	struct usb_mixer_elem_info *cval = snd_kcontrol_chip(kcontrol);
+	unsigned int i;
+	int val, err;
+
+	err = snd_xonar_u7mk2_output_read(cval, &val);
+	if (err < 0)
+		return err;
+
+	ucontrol->value.enumerated.item[0] = 0;
+	for (i = 0; i < ARRAY_SIZE(snd_xonar_u7mk2_output_types); i++) {
+		if (val == snd_xonar_u7mk2_output_types[i])
+			ucontrol->value.enumerated.item[0] = i;
+	}
+	return 0;
+}
+
+static int snd_xonar_u7mk2_output_put(struct snd_kcontrol *kcontrol,
+				      struct snd_ctl_elem_value *ucontrol)
+{
+	struct usb_mixer_elem_info *cval = snd_kcontrol_chip(kcontrol);
+	unsigned int idx = ucontrol->value.enumerated.item[0];
+	int val, err;
+
+	if (idx >= ARRAY_SIZE(snd_xonar_u7mk2_output_types))
+		return -EINVAL;
+
+	err = snd_xonar_u7mk2_output_read(cval, &val);
+	if (err < 0)
+		return err;
+	if (val == snd_xonar_u7mk2_output_types[idx])
+		return 0;
+
+	err = snd_usb_set_cur_mix_value(cval, 0, 0,
+					snd_xonar_u7mk2_output_types[idx]);
+	return err < 0 ? err : 1;
+}
+
+static const struct snd_kcontrol_new snd_xonar_u7mk2_output_ctl = {
+	.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+	.name = "Analog Output Mode",
+	.info = snd_xonar_u7mk2_output_info,
+	.get = snd_xonar_u7mk2_output_get,
+	.put = snd_xonar_u7mk2_output_put,
+};
+
+/*
+ * A standard element gets the usual restore on resume and status interrupt
+ * handling from the generic mixer code.
+ */
+static int snd_xonar_u7mk2_controls_create(struct usb_mixer_interface *mixer)
+{
+	struct usb_mixer_elem_info *cval;
+	struct snd_kcontrol *kctl;
+
+	cval = kzalloc_obj(*cval);
+	if (!cval)
+		return -ENOMEM;
+
+	snd_usb_mixer_elem_init_std(&cval->head, mixer,
+				    XONAR_U7MK2_OUTPUT_TERM);
+	cval->val_type = USB_MIXER_U16;
+	cval->channels = 1;
+	cval->control = XONAR_U7MK2_CS_OUTPUT_TYPE;
+
+	kctl = snd_ctl_new1(&snd_xonar_u7mk2_output_ctl, cval);
+	if (!kctl) {
+		kfree(cval);
+		return -ENOMEM;
+	}
+	kctl->private_free = snd_usb_mixer_elem_free;
+
+	return snd_usb_mixer_add_control(&cval->head, kctl);
+}
+
 /* Digidesign Mbox 1 helper functions */
 
 static int snd_mbox1_is_spdif_synced(struct snd_usb_audio *chip)
@@ -5261,6 +5371,10 @@ int snd_usb_mixer_apply_create_quirk(struct usb_mixer_interface *mixer)
 		err = snd_xonar_u1_controls_create(mixer);
 		break;
 
+	case USB_ID(0x0b05, 0x183c): /* ASUS Xonar U7 MKII */
+		err = snd_xonar_u7mk2_controls_create(mixer);
+		break;
+
 	case USB_ID(0x0d8c, 0x0103): /* Audio Advantage Micro II */
 		err = snd_microii_controls_create(mixer);
 		break;

---
base-commit: 443056e0eb0c52be46f7a54fc0e436d6cbbde09a
change-id: 20261215-xonar-u7mk2-output-1589c1ac108c

Best regards,
--  
Martin Lindelöw <lindelowmartin@gmail.com>


