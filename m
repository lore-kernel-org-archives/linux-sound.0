Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138284;
	b=3UfOOhDw1/sttkCzCyHK8hNdvOvxRJ0cYJVSMicV9CpafYLkfIU6GZl2J3/8rEdfqDjx
	 1fhOSKzquJrrlif8Esl9Pm7nq3CgB+gAN7fI/vkS5ZsCaZYn9fmasgPZlexLmSFrV/xQs
	 zpunsjajTT1GFLUOL7eXWw2UUQLiYYIAX91pUaoTwMjFdBgKq55qJUh/gnIHoDh/8wPx7
	 iiMz+CLKYATD2XOIeB5BShR3k4RFHV3nyK7lIoTSy+DhghRIjv4QjBbzOK90hm4ruK5mn
	 wrx7WvoyhSJ6fIUEwzIkwuDEO+f0rHHM60Bs8JKzjF8j9kc8llxxVWJWIsDwyyCcowA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iipBxcckN8iKQ81EkIGbW52t9Q8zHu1vFf3qV9+PV3M=;
	b=WKui1ReaF7K7xgy8+UlRsnKGaaJeAUvSv2GtpfyLVhunB8zRJMlUQoHhdYSCcBgaHOkM
	 oYlsdNKRwypdzNbFPb6Xc4ga+tdl/okVTuMi9knS2ATAiWDrZ4ga9ajq8/mhP6dqx8PAO
	 R0dLGdAYft0zBOp7Wz8F5x2zRtCjvJbQkyGkCZjpSO6VfQdgd/Vhv0srZDhVVr3s31UV8
	 I8mA9Oi2fLPiIGhLrJJJ3GFv2ToC+fAZ2h0yMkMes7CKZAoI0lfxhpj8GeLiEUeXz5p6v
	 f4rppKNUBXtguKlsWHlhf9jO42vw0gFndlU23+0iGjwlybkb3i20aEBrV2wPvNUHYXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLi6UrMx;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CBA606A69F
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CBA606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLi6UrMx
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71c451c1efeso1688525eaf.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138282; x=1797743082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iipBxcckN8iKQ81EkIGbW52t9Q8zHu1vFf3qV9+PV3M=;
        b=QLi6UrMxubY7NiJNGwBql95BjWwUNpM/AVb/HpV07DrRpR20sNuPx1DzI/1+IJoU2A
         roLT26E+l9JPYdEqEkKtpN/Yocjk30tny0BVUFaALDUPGD9/yMFBnMTBw7xO67PBg0W1
         X2D3XqxJfJReRXXacNNNA8w+QGxO/a4iHoSDGmov/jJEdv1RvPMZDGkWzVTnQZJX9Qw6
         JBfOpgG9V0XgpRfVFCskTxvOKjX6h8jRFr3mV/ksp+RLi6KAJwoLP1lcbENlG6BphPgy
         Z7vvQTgED+tPu79hPrs0KeXhJA+GsBv0cqrBkU/ymQO6L49KrdOmFT3WYyd5Weqq2FA6
         lEqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138282; x=1797743082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iipBxcckN8iKQ81EkIGbW52t9Q8zHu1vFf3qV9+PV3M=;
        b=Z+ExqXDZsDeHk/PJJwl+nTr/imSu6Z0Z7kp+ugi6Vmi073tkSjMa8wTG4MylPSed9X
         Z2Rm64nKYHGS/+RSfx0Y8eA+Y9HtcgLbrNY4Mr/hlOz3MfQ55/0j0bOAAs2fl9OuhjyF
         05x8gwXXQZbaPMFgvxlCddnikVBLgL4SFamMHmZYJPBxWGShKQRE1jrmjftzBtyQplpm
         VOB5yuA6NUetfZiIo6QByb5mVYX+o7KldL55zOW/P5iYp2rBAfpQfoVpgcJe3ezksp4Y
         5fHjAybooBozpbWu0sWKTT1nUfFA6y7G/OM1NlY0sqHDDjjk/rco4Jj/3ASZzisTqXue
         QrfA==
X-Forwarded-Encrypted: i=1; AL+hErGwYHfWXOWFP9gYGv2OsN3WcQ7iyY6IPwwCTyGD+d5t7nXGHeRE08SVmW16pX18j1vtpHr3AUuz/Fjemg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/q5MGcSQUXjq6EBKnPFCRYN0ZjSXPaPumuv9Sifztz/QEzc5y1
	szA5YNmFEpDwPKKdehKmdiawYUvYf+Ov1WeBCBcC8uHUUrmo8qSpmEaQ
X-Gm-Gg: AZFdTZfaoI9Rg8f3MjbiEmFIEMhLma5ROKTaj27j9gt+IrYLi0Sh8L+oGQyOZCCi6j5
	4i0YsaTXhVxaFtbOz8KFpkdMRTewkdBzjOt/ALOk3n8ekhctUpkGqMAaXpUKbXzXUa3F/Skqe0I
	LhIfQztMAtwRAtQiWfRu7/ArEa8hrUkKhQZNfMAhe7wYgoOt0w3TFNf9A3woJ5+/9HT2GzxsB2a
	xviOYp4oasiHIXapRBnGM+83N1UUDG90Xd7TbuOyiBv6u7dygu/4wxorK64O/gGdWgWTW67MjdG
	FjzzczoxKR+CDWcHIhT+vtGFaLloV/VBASZf6jNjh3DZnLfgKZo19ifCh+7t7RKksd2yNyz4/Lo
	v3oxytek877OyYVv/K0YWO9gleH7Fm5U5c3Vx74dtTDTyuCy8aZ8kNdVy8C5ti2s/n/fObeUZuQ
	KHtromEwKPunldLHHkMIW7rL+9V5AejzQbIvLyhyVmdnofVJhQK5UADTzGwCE/STXl47vctTYVI
	8XkCKVdcEBoE3/PCEw8zfjJZbcQZuJocKW8XSPsd0k8iic9ZlLBXy12jXH4cmykNUSzH1MSC8E7
	isizqH0PjOMZbXH7Gv7JBobjBdzsaSkfUFDPQr/abPSb+w==
X-Received: by 2002:a05:6820:4dc7:b0:71b:bfc0:2a1c with SMTP id 006d021491bc7-71c623f72f7mr2697944eaf.72.1797138282492;
        Sat, 12 Dec 2026 21:04:42 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:41 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 22/22] ALSA: mixer_audient: Restore cached controls on resume
Date: Sat, 12 Dec 2026 23:03:34 -0600
Message-ID: <20261213050334.4145299-23-mrwillporter@gmail.com>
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

The driver sets no resume callback for its controls. A reset-resume
can keep the card while the device loses its state, and the cache
then disagrees with the device. A get returns the old value, a put of
that value on a readable control sends nothing, and the write-only
controls keep their power-on values. Replacing the generic iD14 MkI
FU 12 control also dropped the restore that the generic control did
on resume.

Add a resume callback that sends each cached value again, as
restore_mixer_value() does for the generic controls. The device and
the cache then agree, for readable and write-only controls alike.
The usual udev rules do not run alsactl restore when a resume keeps
the card.

Each write can wait for the USB timeout. So after the first failed
write in a resume, the callbacks send nothing more and drop the cached
value of each channel they do not write. A readable channel then reads
the device on the next get, and a write-only channel returns its init
value, as after a failed probe write. An unknown FU 12 Main channel
now returns 0 dB, the value the probe writes. Errors do not fail the
resume.

The callback cannot take mixer->lock: a generic put holds that lock
while it resumes the device, and the resume calls the callback in the
same thread. A get or put can also run during a runtime resume:
snd_usb_autoresume() returns at once when chip->active is already
raised, and the resume raises it. So the Audient controls get a lock
of their own in the mixer's private data, which the get, the put and
the callbacks take.

On the EVO4 only the mixer is cached. On the iD14 MkI the callback
writes up to 13 write-only channels and each mixer crosspoint read or
written since the probe, up to 56.

Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 128 +++++++++++++++++++++++++++++++++-----
 1 file changed, 111 insertions(+), 17 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index de076f3833b17..ae17efdb15186 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -640,6 +640,44 @@ static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
 }
 
 
+/*
+ * Per-mixer state. The lock serializes the transfers and the cache of the
+ * Audient controls, between gets, puts and the resume callback. It is not
+ * mixer->lock: a generic put holds mixer->lock while it resumes the device,
+ * and the resume calls snd_audient_resume().
+ */
+struct snd_audient_data {
+	struct mutex lock;	/* transfers and cache of the Audient controls */
+	bool resume_failed;	/* a write failed in this resume: stop writing */
+};
+
+static struct mutex *snd_audient_lock(struct usb_mixer_interface *mixer)
+{
+	struct snd_audient_data *const data = mixer->private_data;
+
+	return &data->lock;
+}
+
+/* called once per resume, before the resume callbacks of the controls */
+static int snd_audient_private_resume(struct usb_mixer_interface *mixer)
+{
+	struct snd_audient_data *const data = mixer->private_data;
+
+	guard(mutex)(&data->lock);
+	data->resume_failed = false;
+
+	return 0;
+}
+
+static void snd_audient_private_free(struct usb_mixer_interface *mixer)
+{
+	struct snd_audient_data *const data = mixer->private_data;
+
+	mutex_destroy(&data->lock);
+	kfree(data);
+	mixer->private_data = NULL;
+}
+
 static int snd_audient_raw_get_one(struct usb_mixer_elem_info *const elem,
 			const struct snd_audient_ctrl_type *const ctype,
 			const unsigned int cidx, u32 *const value)
@@ -804,6 +842,17 @@ snd_audient_fu12_to_ctl(const struct snd_audient_ctrl_type *ctype, u32 buf)
 			   snd_audient_int_max(ctype));
 }
 
+/* the value the probe writes to channel i, and an unknown one reads */
+static u32 snd_audient_init_val(const struct snd_audient_ctrl_type *ctype,
+				unsigned int i)
+{
+	if (ctype->type == SNDRV_AUDIENT_CTL_ELEM_TYPE_ID14_FU12 &&
+	    i < ID14_FU12_MAIN_CHANNELS)
+		return ctype->max.integer;
+
+	return ctype->init;
+}
+
 static int snd_ctl_audient_get(struct snd_kcontrol *kctl,
 				       struct snd_ctl_elem_value *ctl_val)
 {
@@ -822,7 +871,7 @@ static int snd_ctl_audient_get(struct snd_kcontrol *kctl,
 	if (pm.err < 0)
 		return pm.err;
 	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
+	guard(mutex)(snd_audient_lock(mixer));
 
 	for (i = 0; i < nchan; i++) {
 		u32 buf = 0;
@@ -833,7 +882,7 @@ static int snd_ctl_audient_get(struct snd_kcontrol *kctl,
 			ret = snd_audient_raw_get_one(elem, ctype, base + i,
 						      &buf);
 			if (ret == -ENODATA)	/* unknown write-only value */
-				buf = ctype->init;
+				buf = snd_audient_init_val(ctype, i);
 			else if (ret < 0)
 				return ret;
 		}
@@ -918,7 +967,7 @@ static int snd_ctl_audient_set(struct snd_kcontrol *kctl,
 	if (pm.err < 0)
 		return pm.err;
 	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
+	guard(mutex)(snd_audient_lock(mixer));
 
 	for (i = 0; i < hwchan; i++) {
 		u32 val;
@@ -993,6 +1042,52 @@ static int snd_ctl_audient_info(struct snd_kcontrol *kctl,
 	return 0;
 }
 
+/*
+ * After a reset-resume the device may have lost its state. Send each
+ * cached value again, as the generic driver does for its controls, so
+ * that the device and the cache agree. After the first failed write in a
+ * resume, send nothing more: each write can wait for the USB timeout.
+ * Drop the cached value of each channel not written: a readable channel
+ * then reads the device on the next get, and a write-only channel
+ * returns its init value. Runs on every resume, runtime resume included.
+ * Errors do not fail the resume.
+ */
+static int snd_audient_resume(struct usb_mixer_elem_list *list)
+{
+	struct usb_mixer_elem_info *const elem = mixer_elem_list_to_info(list);
+	struct snd_kcontrol *const kctl = list->kctl;
+	const struct snd_audient_ctrl_type *const ctype
+						= snd_audient_kctl_type(kctl);
+	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
+	struct snd_audient_data *const data = list->mixer->private_data;
+	unsigned int i;
+
+	if (!(ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE))
+		return 0;
+
+	/*
+	 * A get or put can pass its PM reference while the device resumes:
+	 * snd_usb_autoresume() does not wait if the device is already active.
+	 */
+	guard(mutex)(snd_audient_lock(list->mixer));
+
+	for (i = 0; i < hwchan; i++) {
+		const unsigned int cidx = base + i;
+
+		if (cidx >= MAX_CHANNELS || !test_bit(cidx, elem->cached))
+			continue;
+
+		if (data->resume_failed ||
+		    snd_audient_raw_set_one(elem, ctype, cidx,
+					    elem->cache_val[cidx], true) < 0) {
+			data->resume_failed = true;
+			clear_bit(cidx, elem->cached);
+		}
+	}
+
+	return 0;
+}
 
 static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 			    const struct snd_audient_ctrl *ctrl)
@@ -1027,6 +1122,7 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 	elem->head.mixer = mixer;
 	elem->channels = ctrl->channels;
 	elem->head.id = ctype->unit;
+	elem->head.resume = snd_audient_resume;
 	elem->control = ctype->sel;
 	elem->get_cur_broken = (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE)
 			&& (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN);
@@ -1041,22 +1137,10 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 		int i;
 
 		for (i = 0; i < ctrl->hwchannels; i++) {
-			u32 init;
-
-			switch (ctype->type) {
-			case SNDRV_AUDIENT_CTL_ELEM_TYPE_ID14_FU12:
-				if (i < ID14_FU12_MAIN_CHANNELS)
-					init = ctype->max.integer;
-				else
-					init = ctype->init;
-				break;
-			default:
-				init = ctype->init;
-				break;
-			}
 			ret = snd_audient_raw_set_one(elem, ctype,
 						      ctrl->val_offs + i,
-						      init, true);
+						      snd_audient_init_val(ctype, i),
+						      true);
 			if (ret < 0)
 				usb_audio_warn(mixer->chip,
 					       "%s: cannot set channel %d (%d)\n",
@@ -1086,6 +1170,7 @@ int snd_audient_controls_create(struct usb_mixer_interface *mixer)
 {
 	const struct audient_devinfo *info;
 	const struct snd_audient_ctrl *ctrl;
+	struct snd_audient_data *data;
 
 	int i;
 
@@ -1096,6 +1181,15 @@ int snd_audient_controls_create(struct usb_mixer_interface *mixer)
 	if (!info->controls)
 		return -ENODEV;
 
+	data = kzalloc_obj(*data);
+	if (!data)
+		return -ENOMEM;
+
+	mutex_init(&data->lock);
+	mixer->private_data = data;
+	mixer->private_free = snd_audient_private_free;
+	mixer->private_resume = snd_audient_private_resume;
+
 	for (ctrl = info->controls; ctrl->name; ctrl++) {
 		const int ret = snd_audient_add_ctrl(mixer, ctrl);
 
-- 
2.47.3

