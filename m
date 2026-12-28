Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798480672;
	b=XPmNgbZQMqvb51Q2jSx/hOQr4fDmf5nqdIsL+/mOzqyxjjgpxntbxf5FbcoQj2bmPYG9
	 S0J4426INAnbsSPeLfmeqZMdvI1xsmPftyttF3U81Jz8lMKV295eX86Gj/H81Pt7rUonn
	 lz86zcz5ujyo7gjG7ZB92pSQRo27nO0/OtjMZGrodPOCxtM1tcxUkMaM5qm37fipNMntC
	 IGBRIX60JSq0RufXaZZyo/V8nxLvJtNWGPsrbj3s4mofHvik5/6/ZC4+1IJMdwqjpzpHr
	 kF8KGBxn18OAQYELn4bN+GWWzeu6Exv3REXSchKa0tTkBUxm/Al8ZwvnkCABBcXl9+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480672;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HCcLTzK/ybYx4n+kJLU5eheLe66+EpsjI5o9zuCYmq0=;
	b=pRupKsm2BYMZ8oQrYKmKBn5jFsLjl+UEfbe/h+fvdMGnfIloliHKqWcj9MzDSidCEh4Y
	 ZZ1Vj8YYouqmFEWuctwhUE/PTzsvR6PNrBsknWMflVJbmfFiKmL3IeJEKLxutcgbOTa+h
	 Gm44j8dlMAwspW6vG4ox22Pzg3FdJjrKR3/5dUUJqLnaBSIPnn30nEFksbxQVbJMRUQM/
	 Lwy16v7wcUBL6ZGdo5eh9Y9o7vYIfo9TNb/4C0EGCisGChcf0Xn1OAj66rr3W5Z2WJg1L
	 gpcpPOVbAeAM075+uSbkNrbu1trnIitnU5eJeXuVBQovzVTiDQgkbNidB6WZpuRw3SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTwkG6Aw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C096C606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 17:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTwkG6Aw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798480672;
	b=LfBmN7nwxoTlOk4zt0ngjCRSBXZBFanD7w9oJKxJe82qNC+yjncRm+sfBycpPoQyfZ+C
	 dpPQhGwT5c2TRLp8olBT/y6Ku3rsQtrX1VzWH/GI3F3KOlF5LVmPV1MdUerJS6quJi2eL
	 sEu1U+Px7p13rwn/UXE+S5LD3V60UPZbzo0MiMNC6YJrTw7PmkoAmfWPC7KBYtcwrK92U
	 GxKrDsNm7KwEtwirFUI2M2QSQzOhDfSQO+cJF11+SSEmA67vtFwLR8EvBu0ht85GU/dFS
	 GE1V21/IyAl8VGvFhEjxgLvAEn0o16raQiBY3cFkZ0+M9jWLhDWc9CSlKBNW2VmsnfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798480672;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HCcLTzK/ybYx4n+kJLU5eheLe66+EpsjI5o9zuCYmq0=;
	b=kJZXvUxDpRou8ynWfjlfww10WR7hsmBXlDtYCSJ/4fq6s0/DykLLInzhF8CA0+egCl12
	 AqBxbWgfxJ9p6se5zhZsuT2ahefZAmZAWi/uggiFOVIu6MSOFZjm8LJWQLl7VD0z+s0r4
	 vqQIXPiygmEYsdkqpKingDnjUlQbW4OB6/+Py4t2+1tH3fe81xJEasIvI3BGUt0K3ETj3
	 KC0ExrW/x2TGUj+2x7DlBewrUek0MW0lJGMOSgKByM8UcMqIzLRE8GKMMCah0dG1c7FgT
	 yVozCyRGoGDTDq4dyhqd9dXCsHfZicF5nr8PBBzRbVMngoc5ZVS6wRAgGxtVCTHU4RQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8CDBD1F000DA;
	Mon, 28 Dec 2026 17:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798480672;
	bh=HCcLTzK/ybYx4n+kJLU5eheLe66+EpsjI5o9zuCYmq0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gTwkG6AwYuYMnDoIPtP+43FvKlSKtwcBtjRH7NMFRrIN7sYubqN2Yrv18zV3LS+O4
	 5ms/EndrEtuo1xLODATEyOsaHVubak66E7RvXvTo49G4Rfn+VWDxk4i0aVpOeFtp7Q
	 rD7FrZKw2nHpVQv8bmCoSu+TVhGih7S7VAlo3kq2j0zqjuroVhx5AkXzrbtO8oODSa
	 Fmoq9Hjk1YN4Ycmm+KRmK/txMkt0CNcyxhHtbugCpde/LM1dny6Uv3IPTBk3Kk1XR7
	 rvhGUnIMvhVGMiXIBIF8f0QIfVgVbQ0HHaKJyabBsEQnRMIDN0BjBk0Hqw32OZfbHz
	 47dSJWoNN4MDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DFA3758433;
	Mon, 28 Dec 2026 17:57:50 +0000 (UTC)
From: =?utf-8?q?Martin_Lindel=C3=B6w_via_B4_Relay?= <devnull+lindelowmartin.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 18:57:41 +0100
Subject: [PATCH v2] ALSA: usb-audio: Add output mode control for ASUS Xonar
 U7 MKII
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
Message-Id: <20261228-xonar-u7mk2-output-v2-1-6117587174fa@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2jFMDUhd+R+GRSkFRoWSPgiG8
 O8C7l2e5NxzF/DGsfFwSxZwZmLPdthAnBLQnRpag1xvDCIVOQnKcLaDchiv/UugjWGMASkrpCa
 lKS00bMPRmYbnI/oof+xj9TQ67KXd6NgH6z7H60S79/dgIiSUzUXKSqmmyut72yt+n7XtoVzX9
 Qt4QQTXxgAAAA==
X-Change-ID: 20261215-xonar-u7mk2-output-1589c1ac108c
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, 
 =?utf-8?q?Martin_Lindel=C3=B6w?= <lindelowmartin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798480670; l=6761;
 i=lindelowmartin@gmail.com; s=20261212; h=from:subject:message-id;
 bh=RbmclaaHFpgo+hR/q9s+aD7OdyTPMzjdXfDc/SgjV5U=;
 b=Ehv63LCRD9Ms72i8hWUps3+smDABXHtTUv2YnozkmUZpJnQ9FS5y7SYlWPVCnGRkQZjK97Yyf
 FCQ/AJOC1aADuZfBiRUCpsCrbsXnPVF2BDTKMIruofPfrgNJvCloLXO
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
by status interrupts: the device sends one when the button is pressed,
which drops the cached value and notifies user space. alsactl
store/restore keeps the last choice across reboots like the Windows
driver does.

The control was found by reading the Windows driver (ASUSU7MKII.sys
10.0.0016.9128) and checked on the device. Tested on 7.3.8 with the
device: the control reads back correctly, switching it moves the sound
between the speaker and headphone jacks, and a change made with the
button is announced (alsactl monitor) and shows up in the control.

The analysis of the Windows driver, the code and this changelog were
written with an AI coding assistant, and reviewed and tested by me.

Signed-off-by: Martin Lindelöw <lindelowmartin@gmail.com>
---
This is my first kernel patch. I have a Xonar U7 MKII and can test
changes or provide more information if needed.

My background is industrial automation, not kernel development. The
code was written with an AI assistant (Claude); I have reviewed it and
tested it on the hardware.

Tested on Linux 7.3.8 and 7.4 (CachyOS) with a Xonar U7 MKII. The
patched file also builds on top of sound.git for-next.
---
Changes in v2:
- Take mixer->lock in the get and put callbacks, like the generic
  mixer controls do.
- Use the cached value instead of always reading the device. The device
  sends a status interrupt when the button is pressed, which already
  drops the cache; this lets resume restore the value the device last
  reported.
- Link to v1: https://patch.msgid.link/20261215-xonar-u7mk2-output-v1-1-9f399baafb6d@gmail.com
---
 sound/usb/mixer_quirks.c | 109 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 109 insertions(+)

diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 6ab868182ff..0418cf42675 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -848,6 +848,111 @@ static int snd_xonar_u1_controls_create(struct usb_mixer_interface *mixer)
 					  &snd_xonar_u1_output_switch, NULL);
 }
 
+/*
+ * ASUS Xonar U7 MKII
+ *
+ * The output terminal (ID 7) has a vendor-specific control, CS 8, announced
+ * in the otherwise reserved bits D15..14 of its bmControls. Its value is a
+ * USB terminal type and selects where the analog output goes: 0x0301 for the
+ * speaker jacks, 0x0302 for the headphone jack. The button on the device
+ * changes it as well; the device reports that with a status interrupt, which
+ * drops the cached value so that it is read from the device again.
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
+static int snd_xonar_u7mk2_output_get(struct snd_kcontrol *kcontrol,
+				      struct snd_ctl_elem_value *ucontrol)
+{
+	struct usb_mixer_elem_info *cval = snd_kcontrol_chip(kcontrol);
+	unsigned int i;
+	int val, err;
+
+	guard(mutex)(&cval->head.mixer->lock);
+	err = snd_usb_get_cur_mix_value(cval, 0, 0, &val);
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
+	guard(mutex)(&cval->head.mixer->lock);
+	err = snd_usb_get_cur_mix_value(cval, 0, 0, &val);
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
@@ -5261,6 +5366,10 @@ int snd_usb_mixer_apply_create_quirk(struct usb_mixer_interface *mixer)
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
base-commit: e98de5351ed1f153c653cd434b09554201607764
change-id: 20261215-xonar-u7mk2-output-1589c1ac108c

Best regards,
--  
Martin Lindelöw <lindelowmartin@gmail.com>


