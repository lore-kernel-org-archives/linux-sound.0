Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713730;
	b=d0KE3/rLvfuP/uWOf/Dxv4nRPGETvoMpb5nj54yTb2D8JKklkAQo8+ebfYe5CF6zgzax
	 T7/2ORu/Bvp3+5lMjkYX1NXzY2n900/V2QyEjC8esho0xglZIUAsdP27zItw/p0DTVae/
	 hTz17/zSI7wCNM8sVGQA3bmaNX7E6hlCSP+W9LoEK9LY3RPMc1AsLWSpAmCEeLvwaJdtE
	 gj84Ep2sGjhW79TObw+KLcjaq6GOqUyvUCBggUrjrSFLTe8UAD/so1s3gRxm26+0c4WA7
	 vmAzINGKQTsTIElmbYBT8mD1ZEErn5+Z2CWvotMfIOPqGW/26AnS5peNyncmlue/mZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713730;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Raoam8gsTro3ml+Cu/mE6As+vJbjm+wRqT2sQm3Pz/w=;
	b=yz+2PccS+G+1vUye53Osxn7nQBgSznPSVEosRgrrd/asaak0JTG1pBnwQSLPhnkg3thV
	 EiwXLjAf7t+jz+/QHQks8EVxYHzlKbHMrmPANOybgsgZc5z9teOMjl8UNLpnr3Nqp9KCX
	 3L9miNw5uW/jVZW7OuGKKY0qAlUYWL7Hky5N6NV44tRoy+JzQIBzlbroQxqx8YTc5bHAg
	 PxBeYLvqFgcFruqqB1yy90kuLB7nBl7yf5bV6WCpxIN9YWJi+GDz1JjDRJios5CWVXJj+
	 7EPNwNfA3Hj9nqFT6noA8CZlXBCnRy28JBLT0HefhB6N5yWf/Mr1K5RdcR2L4AELmag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVMkEw7y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA19F606A31D;
	Tue,  8 Dec 2026 07:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVMkEw7y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796713730;
	b=iXQEuIAvabg+F4Ytf6c9jV7WARwf4VKLsLD94Ff3f71pXj/p1iH3FpuosZfGSa1Yyhor
	 RoVW39ipmb+cpBv1zi41GkhNK9rdJgBLCQgdtiNNcbJYv/IwLTRxlbugDesR3SYHB8jHC
	 nMvqsr70f+VGa92aVBesxPbFbdLYWSKDOWdiLzK9h9iHNOHo8iiAECP8u/b/3hmyBiRZO
	 c1zgkP6nAkfhPszzaFtf7tlYKqG1UyBwyEPx3MMsh9dnvugvJYOVaFDQsBPWNLdtIsRkl
	 iX8991Tha6ILx9ieUt82QH0xIZ+esrC7blxTz74qtoR+t0HBnY1q1MDRqI64ViUOtEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796713730;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Raoam8gsTro3ml+Cu/mE6As+vJbjm+wRqT2sQm3Pz/w=;
	b=cZP61uAwLIO2cqUZz//Db30q5HK79CXGR5b9zNXNyQV4fohcgPps809hS8qx6LdriG/a
	 etR15m2H0+94eHS9qVEkDO+av93Y2vfw+VMXM1GlOBkLjgeVZz9nLP3PTbldMrqz1OrH2
	 yH8uzJrbZb89q7/fO+MOpDlnOzqX/phv8w9ZJ6TezxBIKS5T+Q+7G64gWx0V9aksC2r/p
	 7PJ+4plI38CHpQz7PkAJBNw02778LcKNT8A/sIuxFk/t98MDT1OOuIAm1BS1sL9AAsnLZ
	 VQXrXlRXOLJJDzYQa+xuyuqcgaxcFZ+gDBF7e0N0R1cOSoQlo+e7xC4WivwmBinRoPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 80A981F0092B;
	Tue,  8 Dec 2026 07:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796713730;
	bh=Raoam8gsTro3ml+Cu/mE6As+vJbjm+wRqT2sQm3Pz/w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YVMkEw7yAOh54TZI5xCUD+qRQPUwDWS39I77Oi7MFvx4MyDwq7hnW0clwmjfgRvKR
	 TBtWoZ3Dnr1EXPFKKfP8fkewvFgX05umhTpP+nu4amPSvld/DD1r4DK+SPccDYswGP
	 /7FDr8xabGudNxrLGRk/qZF0Almo079oYfxdkp2ZBhHtrXG50WhKTaOl+oLJsbjF8l
	 k8E9RRBY1rUIBBgkRw+jwSSR5FqsQsgLWyahyRd+VQbEr3Vs542StTyxbqaR4b2CBt
	 SW11TOCk+NuPHzAxHCUxITqGNxTowFZihlohwdOqVgNdcswo3xVEXPzx2z4xou7EnY
	 4N1m50L6T8mWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F3918511C6;
	Tue,  8 Dec 2026 07:08:48 +0000 (UTC)
From: Golicza Alpar via B4 Relay <devnull+galpar07.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 09:08:36 +0200
Subject: [PATCH v2] ALSA: usb-audio: Add mixer quirks for Creative Sound
 Blaster Audigy Fx Pro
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
Message-Id: <20261208-audigy-fx-pro-quirk-v2-1-f07559cee027@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NPQ6DMAxA4atEnnFFAvSHqfeoGCBxwKpKwAEEQ
 ty9Kgfo+obv7RBJmCKUagehhSOHHkplEgW2q/uWkB2UCkxqrlqbDOvZcbuhX3GQgOPM8sbUeZv
 p9G7z5gGJgkHI83qqrypR0HGcgmznZNG/+t9bNGosfGOLW06mcNlzkDCF/vIhqI7j+ALGUaugt
 gAAAA==
X-Change-ID: 20261123-audigy-fx-pro-quirk-0dfc3108c4b9
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Golicza Alpar <galpar07@proton.me>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796713728; l=13345;
 i=galpar07@proton.me; s=20261123; h=from:subject:message-id;
 bh=P45Zhk62MDDHXEv/evS/Hwja4NlSGjgOOYP6qIhNfvc=;
 b=FP9Jfgrt/4lnmWNiZyilgnqsg9ZqEcz6obL3LLK3ERkFzWt52R7maXMphPyp9ZHWMr+8KUK1p
 4mZ0hcOaB9KBsMTpFzj3aqf3DcknbRRH5A5wydi7/kDMhq1x2Wwd5Jv
X-Developer-Key: i=galpar07@proton.me; a=ed25519;
 pk=ZMfYwlv1UUzfuCRVN6zqNd9z9RJzAVIVOGK0b23NP9Y=
X-Endpoint-Received: by B4 Relay for galpar07@proton.me/20261123 with
 auth_id=1615
X-Original-From: Golicza Alpar <galpar07@proton.me>
Reply-To: galpar07@proton.me
Content-Transfer-Encoding: 7bit

From: Golicza Alpar <galpar07@proton.me>

The Creative Sound Blaster Audigy Fx Pro (041e:32b7) requires explicit
retasking for its rear combo output (Speakers/Headphones) and input
(Line-In/Mic) jacks, and supports a 4-step analog rear mic boost
(0/+10/+20/+30 dB). Without an explicit retask after a cold boot or
warm reboot, rear input is not functional.

Add mixer controls for these settings:
- "Rear Output Mode" (Speakers / Headphones)
- "Rear Input Mode" (Line-In / Mic)
- "Rear Mic Boost Volume" (0/+10/+20/+30 dB with TLV scale)

Retask the rear jacks during mixer initialization and restore all three
controls on resume.

Signed-off-by: Golicza Alpar <galpar07@proton.me>
---
Changes in v2:
- Both microphone registers are read before writing to either of them.
Restore the high register if writing to the lower fails.

- Guard vendor USB transfers and private_value accesses with chip->mutex
(after snd_usb_lock) to prevent races between runtime resume and
mixer callbacks.
- Link to v1: https://lore.kernel.org/r/20261123-audigy-fx-pro-quirk-v1-1-5fbc574e25d3@proton.me
---
 sound/usb/mixer_quirks.c | 396 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 396 insertions(+)

diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 4c7d68311f204..df8b649ed5021 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -2213,6 +2213,399 @@ static int snd_soundblaster_e1_switch_create(struct usb_mixer_interface *mixer)
 					  NULL);
 }
 
+/*
+ * Creative Sound Blaster Audigy Fx Pro (041e:32b7)
+ * Rear combo jack retasking and analog rear mic boost (0/+10/+20/+30 dB).
+ */
+#define AUDIGY_FX_PRO_REQ_RETASK 0x6c
+#define AUDIGY_FX_PRO_REQ_REG_WRITE 0x24
+#define AUDIGY_FX_PRO_REQ_REG_READ 0x25
+
+#define AUDIGY_FX_PRO_IDX_INPUT 0x0001
+#define AUDIGY_FX_PRO_IDX_OUTPUT 0x000c
+#define AUDIGY_FX_PRO_REG_OUTPUT_STATE 0xc322
+#define AUDIGY_FX_PRO_REG_INPUT_STATE 0xc324
+
+#define AUDIGY_FX_PRO_REG_MIC_BOOST_HI 0x1700
+#define AUDIGY_FX_PRO_REG_MIC_BOOST_LO 0x0322
+#define AUDIGY_FX_PRO_MIC_BOOST_MAX 3
+#define AUDIGY_FX_PRO_MIC_BOOST_STEP 5
+
+#define AUDIGY_FX_PRO_VAL_SPEAKER 0x01
+#define AUDIGY_FX_PRO_VAL_HEADPHONE 0x02
+#define AUDIGY_FX_PRO_VAL_LINE_IN 0x12
+#define AUDIGY_FX_PRO_VAL_MIC 0x13
+
+#define AUDIGY_FX_PRO_DESC_SHIFT 8
+#define AUDIGY_FX_PRO_VAL_MASK 0xff
+
+struct audigy_fx_pro_ctl_desc {
+	const char *name;
+	const char *const items[2];
+	u16 retask_index;
+	u16 state_index;
+	u8 vals[2];
+	u8 default_idx;
+};
+
+static const struct audigy_fx_pro_ctl_desc audigy_fx_pro_ctls[] = {
+	{
+		.name = "Rear Output Mode",
+		.items = { "Speakers", "Headphones" },
+		.retask_index = AUDIGY_FX_PRO_IDX_OUTPUT,
+		.state_index = AUDIGY_FX_PRO_REG_OUTPUT_STATE,
+		.vals = {
+			AUDIGY_FX_PRO_VAL_SPEAKER,
+			AUDIGY_FX_PRO_VAL_HEADPHONE,
+		},
+		.default_idx = 0,
+	},
+	{
+		.name = "Rear Input Mode",
+		.items = { "Line-In", "Mic" },
+		.retask_index = AUDIGY_FX_PRO_IDX_INPUT,
+		.state_index = AUDIGY_FX_PRO_REG_INPUT_STATE,
+		.vals = {
+			AUDIGY_FX_PRO_VAL_LINE_IN,
+			AUDIGY_FX_PRO_VAL_MIC,
+		},
+		.default_idx = 1,
+	},
+};
+
+static int snd_audigy_fx_pro_reg_read_locked(struct snd_usb_audio *chip,
+					     u16 reg, u8 *val)
+{
+	int err;
+
+	err = snd_usb_ctl_msg(chip->dev, usb_rcvctrlpipe(chip->dev, 0),
+			      AUDIGY_FX_PRO_REQ_REG_READ,
+			      USB_RECIP_DEVICE | USB_TYPE_VENDOR | USB_DIR_IN,
+			      0, reg, val, sizeof(*val));
+	if (err < 0)
+		return err;
+	return err < 1 ? -EIO : 0;
+}
+
+static int snd_audigy_fx_pro_reg_write_locked(struct snd_usb_audio *chip,
+					      u16 reg, u8 val)
+{
+	int err;
+
+	err = snd_usb_ctl_msg(chip->dev, usb_sndctrlpipe(chip->dev, 0),
+			      AUDIGY_FX_PRO_REQ_REG_WRITE,
+			      USB_RECIP_DEVICE | USB_TYPE_VENDOR | USB_DIR_OUT,
+			      0, reg, &val, sizeof(val));
+	return err < 0 ? err : 0;
+}
+
+static int snd_audigy_fx_pro_reg_read(struct snd_usb_audio *chip,
+				      u16 reg, u8 *val)
+{
+	CLASS(snd_usb_lock, pm)(chip);
+	if (pm.err < 0)
+		return pm.err;
+
+	guard(mutex)(&chip->mutex);
+	return snd_audigy_fx_pro_reg_read_locked(chip, reg, val);
+}
+
+static int snd_audigy_fx_pro_mic_boost_set_locked(struct snd_usb_audio *chip,
+						  unsigned int level)
+{
+	u8 nib = level * AUDIGY_FX_PRO_MIC_BOOST_STEP;
+	u8 hi = 0, lo = 0;
+	int err;
+
+	/* Preserve unrelated bits in both boost registers via read-modify-write */
+	err = snd_audigy_fx_pro_reg_read_locked(chip,
+						AUDIGY_FX_PRO_REG_MIC_BOOST_HI,
+						&hi);
+	if (err < 0)
+		return err;
+	err = snd_audigy_fx_pro_reg_read_locked(chip,
+						AUDIGY_FX_PRO_REG_MIC_BOOST_LO,
+						&lo);
+	if (err < 0)
+		return err;
+
+	err = snd_audigy_fx_pro_reg_write_locked(chip,
+						 AUDIGY_FX_PRO_REG_MIC_BOOST_HI,
+						 (hi & 0x0f) | (nib << 4));
+	if (err < 0)
+		return err;
+
+	err = snd_audigy_fx_pro_reg_write_locked(chip,
+						 AUDIGY_FX_PRO_REG_MIC_BOOST_LO,
+						 (lo & 0xf0) | nib);
+	if (err < 0)
+		goto err_restore_hi;
+
+	return 0;
+
+err_restore_hi:
+	snd_audigy_fx_pro_reg_write_locked(chip,
+					   AUDIGY_FX_PRO_REG_MIC_BOOST_HI, hi);
+	return err;
+}
+
+static const DECLARE_TLV_DB_SCALE(audigy_fx_pro_mic_boost_tlv, 0, 1000, 0);
+
+static int snd_audigy_fx_pro_mic_boost_info(struct snd_kcontrol *kcontrol,
+					    struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = 1;
+	uinfo->value.integer.min = 0;
+	uinfo->value.integer.max = AUDIGY_FX_PRO_MIC_BOOST_MAX;
+	return 0;
+}
+
+static int snd_audigy_fx_pro_mic_boost_get(struct snd_kcontrol *kcontrol,
+					   struct snd_ctl_elem_value *ucontrol)
+{
+	struct usb_mixer_elem_list *list = snd_kcontrol_chip(kcontrol);
+
+	guard(mutex)(&list->mixer->chip->mutex);
+	ucontrol->value.integer.value[0] = kcontrol->private_value;
+	return 0;
+}
+
+static int snd_audigy_fx_pro_mic_boost_put(struct snd_kcontrol *kcontrol,
+					   struct snd_ctl_elem_value *ucontrol)
+{
+	struct usb_mixer_elem_list *list = snd_kcontrol_chip(kcontrol);
+	struct snd_usb_audio *chip = list->mixer->chip;
+	long val = ucontrol->value.integer.value[0];
+	int err;
+
+	if (val < 0 || val > AUDIGY_FX_PRO_MIC_BOOST_MAX)
+		return -EINVAL;
+
+	CLASS(snd_usb_lock, pm)(chip);
+	if (pm.err < 0)
+		return pm.err;
+
+	guard(mutex)(&chip->mutex);
+
+	if ((unsigned long)val == kcontrol->private_value)
+		return 0;
+
+	err = snd_audigy_fx_pro_mic_boost_set_locked(chip, val);
+	if (err < 0)
+		return err;
+
+	kcontrol->private_value = val;
+	return 1;
+}
+
+static int snd_audigy_fx_pro_mic_boost_resume(struct usb_mixer_elem_list *list)
+{
+	struct snd_usb_audio *chip = list->mixer->chip;
+	unsigned long val;
+
+	CLASS(snd_usb_lock, pm)(chip);
+	if (pm.err < 0)
+		return pm.err;
+
+	guard(mutex)(&chip->mutex);
+	val = list->kctl->private_value;
+
+	return snd_audigy_fx_pro_mic_boost_set_locked(chip, val);
+}
+
+static int snd_audigy_fx_pro_retask_locked(struct snd_usb_audio *chip,
+					   u16 idx, u8 val)
+{
+	int err;
+
+	err = snd_usb_ctl_msg(chip->dev, usb_sndctrlpipe(chip->dev, 0),
+			      AUDIGY_FX_PRO_REQ_RETASK,
+			      USB_RECIP_DEVICE | USB_TYPE_VENDOR | USB_DIR_OUT,
+			      0, idx, &val, sizeof(val));
+	if (err < 0)
+		return err;
+
+	/* Wait for the driver to finish retasking the jack before another transfer. */
+	msleep(150);
+	return 0;
+}
+
+static int snd_audigy_fx_pro_retask(struct snd_usb_audio *chip,
+				    u16 idx, u8 val)
+{
+	CLASS(snd_usb_lock, pm)(chip);
+	if (pm.err < 0)
+		return pm.err;
+
+	guard(mutex)(&chip->mutex);
+	return snd_audigy_fx_pro_retask_locked(chip, idx, val);
+}
+
+static int snd_audigy_fx_pro_ctl_info(struct snd_kcontrol *kcontrol,
+				      struct snd_ctl_elem_info *uinfo)
+{
+	struct usb_mixer_elem_list *list = snd_kcontrol_chip(kcontrol);
+	const struct audigy_fx_pro_ctl_desc *desc;
+	unsigned int desc_idx;
+
+	guard(mutex)(&list->mixer->chip->mutex);
+	desc_idx = kcontrol->private_value >> AUDIGY_FX_PRO_DESC_SHIFT;
+	desc = &audigy_fx_pro_ctls[desc_idx];
+
+	return snd_ctl_enum_info(uinfo, 1, ARRAY_SIZE(desc->items), desc->items);
+}
+
+static int snd_audigy_fx_pro_ctl_get(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	struct usb_mixer_elem_list *list = snd_kcontrol_chip(kcontrol);
+
+	guard(mutex)(&list->mixer->chip->mutex);
+	ucontrol->value.enumerated.item[0] =
+		kcontrol->private_value & AUDIGY_FX_PRO_VAL_MASK;
+	return 0;
+}
+
+static int snd_audigy_fx_pro_ctl_put(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	struct usb_mixer_elem_list *list = snd_kcontrol_chip(kcontrol);
+	struct snd_usb_audio *chip = list->mixer->chip;
+	unsigned int new_val = ucontrol->value.enumerated.item[0];
+	const struct audigy_fx_pro_ctl_desc *desc;
+	unsigned int desc_idx, cur_val;
+	int err;
+
+	CLASS(snd_usb_lock, pm)(chip);
+	if (pm.err < 0)
+		return pm.err;
+
+	guard(mutex)(&chip->mutex);
+
+	desc_idx = kcontrol->private_value >> AUDIGY_FX_PRO_DESC_SHIFT;
+	cur_val = kcontrol->private_value & AUDIGY_FX_PRO_VAL_MASK;
+	desc = &audigy_fx_pro_ctls[desc_idx];
+
+	if (new_val >= ARRAY_SIZE(desc->items))
+		return -EINVAL;
+	if (new_val == cur_val)
+		return 0;
+
+	err = snd_audigy_fx_pro_retask_locked(chip, desc->retask_index,
+					      desc->vals[new_val]);
+	if (err < 0)
+		return err;
+
+	kcontrol->private_value =
+		(desc_idx << AUDIGY_FX_PRO_DESC_SHIFT) | new_val;
+	return 1;
+}
+
+static int snd_audigy_fx_pro_ctl_resume(struct usb_mixer_elem_list *list)
+{
+	struct snd_usb_audio *chip = list->mixer->chip;
+	const struct audigy_fx_pro_ctl_desc *desc;
+	unsigned int desc_idx, val;
+	unsigned long pval;
+
+	CLASS(snd_usb_lock, pm)(chip);
+	if (pm.err < 0)
+		return pm.err;
+
+	guard(mutex)(&chip->mutex);
+
+	pval = list->kctl->private_value;
+	desc_idx = pval >> AUDIGY_FX_PRO_DESC_SHIFT;
+	val = pval & AUDIGY_FX_PRO_VAL_MASK;
+	desc = &audigy_fx_pro_ctls[desc_idx];
+
+	return snd_audigy_fx_pro_retask_locked(chip, desc->retask_index,
+					       desc->vals[val]);
+}
+
+static int snd_audigy_fx_pro_controls_create(struct usb_mixer_interface *mixer)
+{
+	unsigned int i;
+	int err;
+
+	for (i = 0; i < ARRAY_SIZE(audigy_fx_pro_ctls); i++) {
+		const struct audigy_fx_pro_ctl_desc *desc = &audigy_fx_pro_ctls[i];
+		struct snd_kcontrol_new knew = {
+			.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+			.name = desc->name,
+			.info = snd_audigy_fx_pro_ctl_info,
+			.get = snd_audigy_fx_pro_ctl_get,
+			.put = snd_audigy_fx_pro_ctl_put,
+		};
+		unsigned int init_idx;
+		u8 reg = 0;
+
+		err = snd_audigy_fx_pro_reg_read(mixer->chip,
+						 desc->state_index, &reg);
+		if (err < 0)
+			return err;
+
+		if (reg == desc->vals[0])
+			init_idx = 0;
+		else if (reg == desc->vals[1])
+			init_idx = 1;
+		else
+			init_idx = desc->default_idx;
+
+		/*
+		 * Always send the retask command when initializing the device.
+		 * After a cold boot, the input state register is uninitialized
+		 * (0x00); after a warm reboot, it may retain its value even
+		 * though the codec input mux still needs an explicit 0x6c retask.
+		 */
+		err = snd_audigy_fx_pro_retask(mixer->chip,
+					       desc->retask_index,
+					       desc->vals[init_idx]);
+		if (err < 0)
+			return err;
+
+		knew.private_value = (i << AUDIGY_FX_PRO_DESC_SHIFT) | init_idx;
+		err = add_single_ctl_with_resume(mixer, 0,
+						 snd_audigy_fx_pro_ctl_resume,
+						 &knew, NULL);
+		if (err < 0)
+			return err;
+	}
+
+	{
+		struct snd_kcontrol_new boost_knew = {
+			.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+			.name = "Rear Mic Boost Volume",
+			.access = SNDRV_CTL_ELEM_ACCESS_READWRITE |
+				  SNDRV_CTL_ELEM_ACCESS_TLV_READ,
+			.info = snd_audigy_fx_pro_mic_boost_info,
+			.get = snd_audigy_fx_pro_mic_boost_get,
+			.put = snd_audigy_fx_pro_mic_boost_put,
+			.tlv = { .p = audigy_fx_pro_mic_boost_tlv },
+		};
+		u8 reg = 0;
+
+		err = snd_audigy_fx_pro_reg_read(mixer->chip,
+						 AUDIGY_FX_PRO_REG_MIC_BOOST_HI,
+						 &reg);
+		if (err < 0)
+			return err;
+
+		boost_knew.private_value =
+			min_t(unsigned int,
+			      (reg >> 4) / AUDIGY_FX_PRO_MIC_BOOST_STEP,
+			      AUDIGY_FX_PRO_MIC_BOOST_MAX);
+		err = add_single_ctl_with_resume(mixer, 0,
+						 snd_audigy_fx_pro_mic_boost_resume,
+						 &boost_knew, NULL);
+		if (err < 0)
+			return err;
+	}
+
+	return 0;
+}
+
 /*
  * Dell WD15 dock jack detection
  *
@@ -4787,6 +5180,9 @@ int snd_usb_mixer_apply_create_quirk(struct usb_mixer_interface *mixer)
 	case USB_ID(0x041e, 0x323b): /* Creative Sound Blaster E1 */
 		err = snd_soundblaster_e1_switch_create(mixer);
 		break;
+	case USB_ID(0x041e, 0x32b7): /* Creative Sound Blaster Audigy Fx Pro */
+		err = snd_audigy_fx_pro_controls_create(mixer);
+		break;
 	case USB_ID(0x0bda, 0x4014): /* Dell WD15 dock */
 		err = dell_dock_mixer_create(mixer);
 		if (err < 0)

---
base-commit: 0dfd513a15573ffa21710f77c2926c3cbb81a7ed
change-id: 20261123-audigy-fx-pro-quirk-0dfc3108c4b9

Best regards,
-- 
Golicza Alpar <galpar07@proton.me>


