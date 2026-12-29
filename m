Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505107;
	b=xAqX9seCWc8l3dC/Pd6YY01dNQk8W2pGsOsleFRiTawdKh5iyTioRZy/0kjfrURQNPbs
	 AKvQkFXJUXFDqvPT7Kox3uIAcLf2UKadekK2dKBGiI+Z9B+YNfNdcwcMyadFlGD2IrqCV
	 IZcIacQfbmekv0ZxEprgw6eu7XytxWjOkOl5CHQS+n9RqXmqwI68omWE7oK/KmAP0msHN
	 eqc/o7yZ/yJbaqnAH3ni7Cr3DBP7mX4T4vOF5AIPwEuMtLIDMZpt610IFpcB9YeESXDmu
	 kl9UNrb2IOwxVEQZz+78hG58LaU1YI3Q3u4C48WFNW/F11x1qvASmcrlnL1kfOHfY/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vXFrdUy6oASGbHeQ+fG3jvpi07XZGvPrdFO26FY5Hw0=;
	b=IdYorsCCMf20McBbCGRqZbpfrXfKxyNq6A1dFysDNGniVGrNeDNbIHO+tCAqtRcH78eH
	 ZctQyrQtwz/keQxd1zlYcutESBsz/pEK4xC0tZONozMSwVLKWdJTIE1gMnHafPUWdfPyR
	 RaSV4DVMvfgiIPk28pQQ105c+sF9rLeeMENG3ZJGRPaHNwfbTlMwviKf5x1ydRV+WwuDK
	 GcLCUf8leao11lCichMJKLvDbZgxjHiU99SAUZjRAVR3YM6l4i1NfgfgQSjTpIU4fLsLs
	 Fh2jO3dMXpUyYKwSPumTG3W/TXTz68KgAAax/pSfHjdqgXqePzfxqjooGbx5WSjklng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ay2mrkav;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF93606A330
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 00:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF93606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ay2mrkav
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efc6fa7d7eso291332f8f.0
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 16:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798505105; x=1799109905; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vXFrdUy6oASGbHeQ+fG3jvpi07XZGvPrdFO26FY5Hw0=;
        b=ay2mrkavebZ7ZUsrAaSRKkoKbWo3MRDFihEMVY/LXKKzCNY2PmS3d0YW7R29VJXfGv
         8p6s55QO+bYUmIn3qCnVs6nDDDP0t+b5GkyiEbSw/J5utPD1S4e+JQi0Fx/6qcKMf31m
         x+0mYs8NikBQMOLpKaOUV+1mW5Y64vJC/Xvuqlhqe8iT42BHmxyj2i9LYTjMYS1AU4Ho
         KExXZbnRGW6JFZ2s/FrpQbaCbqWACB54+p6xpbkIWxC6bCQKP2T4/9Z1fBPFI7/iPzcO
         HmvLPsuTu0XEz9NTcwykU6uaLmBMzJNnlU1DArSrmwXOmQCcxuvEYS/86Ou6ITWeAyn4
         tuNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798505105; x=1799109905;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vXFrdUy6oASGbHeQ+fG3jvpi07XZGvPrdFO26FY5Hw0=;
        b=YOdH5zRsL2dWlrUeCpeV5CqrLEQlQ4OhQfXlqIyQcv0V7U4yp8Z9QOQvrgDsm1SPvm
         Js22cYTHU9ODw5p3HNGqDnJp6UhvjnsQ7XSsVTrg59niO31jmUXkVkUShCY6uBhI1qDo
         OSUQml4h2NPsUvYlJgUGcEmU+x3Gh9a3zltHXXvCACrGCe5cDGp8bk6LdJWSx37kKpbw
         D4FXHQZwE4EsfKZ8vl/Vlw42Y/RwAMBOIUjsQK/kXuHrvudn/pxWoWqgb1kF1+zXU5Js
         3bGGeZFfUnaNCYgqqtfWkOlkVhTftQ8iWEneIoGtRBEw1QYakH5QwicYxRmCC4JQxzc7
         l5sA==
X-Forwarded-Encrypted: i=1; AL+hErFNHtk8Za484V2OFtNQY0NXCjJkkkviKySLHL2HMpKD9FLNJfMlOxCE97022OL9wt+HRDN+ItRkbb1z2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGcNtKSsmiHkMzxtOpdFIBweq+ASd7TvAnZcR6PFXpp8iNdyk7i
	XQPwEnZ/0RGkp2knjMttLFrIjBdkjoRzEWFl5qz5mERTlDSXbWqjDz+PsqUGdwah
X-Gm-Gg: AZFdTZdIwB28ghcC/KS9tOi6xW1/umcR0BQGwa7yuY4TIow7dcqwDpzFRWIzb8xQdcH
	lln2fYu1xtaEYLRLUWP5oZovyWnuKwMStJ688LJQjfuKEuZYmD/O8ZCjgYgSP7xCLNWoiagVUTy
	WYwZD0wS/s7to2Ns65Hi8HYAIc1oVcUUoaiTOzp1po7fb0AwHzeEgBPMQ1nbB+ADT9WtosveGdx
	DTRj2vH+Ksn8EVhWxWKFx2LpFjLxzvWcjlpqfXgHq9iI4kcgxT1b7LDpSkUjvFI4uIHfQ5FqV0t
	ImO1UJVZjdURVrYNvJkmc/VYfV/esa9OVq18+vP5G+QzmeV8hI6XQlRzGl1sa9RwWzPrDlS8IKk
	nsjFeTi0xK1obJIDICBNPUe3MANXLy+S+xBoRQC5gaZCPS0tnrF/3f+mymZ1NY9rh+uh1VSUeHR
	ArZ7NPqqImiP+59+VfWwy2zUMoo8QLnnefu5cv3x50vtCJUz4xYscW1LO06nJhzLLMLMJvz6wu6
	OJmRqkEjtZ8tjkjW/ewBLdPSOLqNovJgUnJ9ljcRH/VvEx5YgcAcXto0qTuf8c5ZpjOqGvaHpnj
	ynTBvqG/2m8aqJbKUPc5xrsRgKWZ23JVdv8=
X-Received: by 2002:a05:6000:25ca:b0:4f1:5400:81d3 with SMTP id ffacd0b85a97d-4f15400840emr20384200f8f.1.1798505105043;
        Mon, 28 Dec 2026 16:45:05 -0800 (PST)
Received: from GreenOne.lan ([2a03:a900:1000:22b1::a32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm41652229f8f.41.2026.12.28.16.45.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:45:03 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1=C5=A1=20Hnyk?= <tomashnyk@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda/hdmi: keep the ELD while the sink reports it is being updated
Date: Tue, 29 Dec 2026 01:45:01 +0100
Message-ID: <20261229004501.1826208-1-tomashnyk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216184105.88250-1-tomashnyk@gmail.com>
References: <20261216184105.88250-1-tomashnyk@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During a modeset, the NVIDIA driver marks every output it includes as
"present, ELD not valid" until the modeset is done. This also happens to
outputs whose mode does not change. Plugging or unplugging one monitor
thus invalidates the ELDs of the others for about 300 ms.
hdmi_present_sense_via_verbs() treats this as an unplug. The jacks of
the untouched monitors go off and their PCMs are released. User space
then moves or stops their playback.

When the pin still has a valid ELD, wait for the update and repoll, like
is already done for an ELD that can't be parsed in update_eld. Reset the
repoll count once the ELD is valid, so that every update gets all the
repolls.

This does not hide real changes. An unplug clears the presence bit and
is still reported at once. An ELD that stays invalid is reported when
the repolls run out.

Tested on a GTX 1650 Mobile (TU117) with the NVIDIA 620.85.02 open
kernel modules and two monitors connected via USB-C carrying
DisplayPort: (un)plugging either one no longer changes the jack or ELD
of the other (music playing on such monitor then keeps playing and is
not paused by Wireplumber when the modeset is done).

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Tomáš Hnyk <tomashnyk@gmail.com>
---
v2:
- reset repoll_count whenever an ELD is committed, not only a valid one
- redo the pin and infoframe setup after an ELD update
- take pcm_lock before touching repoll_count
(from the sashiko review of v1)

 sound/hda/codecs/hdmi/hdmi.c       | 21 ++++++++++++++++++---
 sound/hda/codecs/hdmi/hdmi_local.h |  1 +
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/sound/hda/codecs/hdmi/hdmi.c b/sound/hda/codecs/hdmi/hdmi.c
index 355fd3e73183..6e0f965df0d2 100644
--- a/sound/hda/codecs/hdmi/hdmi.c
+++ b/sound/hda/codecs/hdmi/hdmi.c
@@ -1157,20 +1157,21 @@ static void update_eld(struct hda_codec *codec,
 						      msecs_to_jiffies(300));
 				return;
 			}
 		}
 	}
 
 	if (!eld->eld_valid || eld->eld_size <= 0 || eld->info.sad_count <= 0) {
 		eld->eld_valid = false;
 		eld->eld_size = 0;
 	}
+	per_pin->repoll_count = 0;
 
 	/* for monitor disconnection, save pcm_idx firstly */
 	pcm_idx = per_pin->pcm_idx;
 
 	/*
 	 * pcm_idx >=0 before update_eld() means it is in monitor
 	 * disconnected event. Jack must be fetched before update_eld().
 	 */
 	pcm_jack = pin_idx_to_pcm_jack(codec, per_pin);
 
@@ -1212,24 +1213,26 @@ static void update_eld(struct hda_codec *codec,
 			       eld->eld_size);
 		pin_eld->info = eld->info;
 	}
 
 	/*
 	 * Re-setup pin and infoframe. This is needed e.g. when
 	 * - sink is first plugged-in
 	 * - transcoder can change during stream playback on Haswell
 	 *   and this can make HW reset converter selection on a pin.
 	 */
-	if (eld->eld_valid && !old_eld_valid && per_pin->setup) {
+	if (eld->eld_valid && (!old_eld_valid || per_pin->eld_updating) &&
+	    per_pin->setup) {
 		pin_cvt_fixup(codec, per_pin, 0);
 		snd_hda_hdmi_setup_audio_infoframe(codec, per_pin, per_pin->non_pcm);
 	}
+	per_pin->eld_updating = false;
 
 	if (eld_changed && pcm_idx >= 0)
 		snd_ctl_notify(codec->card,
 			       SNDRV_CTL_EVENT_MASK_VALUE |
 			       SNDRV_CTL_EVENT_MASK_INFO,
 			       &get_hdmi_pcm(spec, pcm_idx)->eld_ctl->id);
 
 	if (eld_changed && pcm_jack)
 		snd_jack_report(pcm_jack,
 				(eld->monitor_present && eld->eld_valid) ?
@@ -1271,20 +1274,31 @@ static void hdmi_present_sense_via_verbs(struct hdmi_spec_per_pin *per_pin,
 	eld->monitor_present = !!(present & AC_PINSENSE_PRESENCE);
 	if (eld->monitor_present)
 		eld->eld_valid  = !!(present & AC_PINSENSE_ELDV);
 	else
 		eld->eld_valid = false;
 
 	codec_dbg(codec,
 		"HDMI status: Codec=%d NID=0x%x Presence_Detect=%d ELD_Valid=%d\n",
 		codec->addr, pin_nid, eld->monitor_present, eld->eld_valid);
 
+	/*
+	 * Present without a valid ELD means it is being updated like during
+	 * a modeset. So we keep the old ELD until it is valid again or we give up.
+	 */
+	if (eld->monitor_present && !eld->eld_valid &&
+	    per_pin->sink_eld.eld_valid && repoll) {
+		per_pin->eld_updating = true;
+		schedule_delayed_work(&per_pin->work, msecs_to_jiffies(300));
+		return;
+	}
+
 	if (eld->eld_valid) {
 		if (spec->ops.pin_get_eld(codec, pin_nid, dev_id,
 					  eld->eld_buffer, &eld->eld_size) < 0)
 			eld->eld_valid = false;
 	}
 
 	update_eld(codec, per_pin, eld, repoll);
 }
 
 static void silent_stream_enable(struct hda_codec *codec,
@@ -1416,24 +1430,23 @@ static void hdmi_repoll_eld(struct work_struct *work)
 	container_of(to_delayed_work(work), struct hdmi_spec_per_pin, work);
 	struct hda_codec *codec = per_pin->codec;
 	struct hdmi_spec *spec = codec->spec;
 	struct hda_jack_tbl *jack;
 
 	jack = snd_hda_jack_tbl_get_mst(codec, per_pin->pin_nid,
 					per_pin->dev_id);
 	if (jack)
 		jack->jack_dirty = 1;
 
+	guard(mutex)(&spec->pcm_lock);
 	if (per_pin->repoll_count++ > 6)
 		per_pin->repoll_count = 0;
-
-	guard(mutex)(&spec->pcm_lock);
 	hdmi_present_sense(per_pin, per_pin->repoll_count);
 }
 
 static int hdmi_add_pin(struct hda_codec *codec, hda_nid_t pin_nid)
 {
 	struct hdmi_spec *spec = codec->spec;
 	unsigned int caps, config;
 	int pin_idx;
 	struct hdmi_spec_per_pin *per_pin;
 	int err;
@@ -2070,20 +2083,22 @@ void snd_hda_hdmi_generic_remove(struct hda_codec *codec)
 EXPORT_SYMBOL_NS_GPL(snd_hda_hdmi_generic_remove, "SND_HDA_CODEC_HDMI");
 
 int snd_hda_hdmi_generic_suspend(struct hda_codec *codec)
 {
 	struct hdmi_spec *spec = codec->spec;
 	int pin_idx;
 
 	for (pin_idx = 0; pin_idx < spec->num_pins; pin_idx++) {
 		struct hdmi_spec_per_pin *per_pin = get_pin(spec, pin_idx);
 		cancel_delayed_work_sync(&per_pin->work);
+		per_pin->repoll_count = 0;
+		per_pin->eld_updating = false;
 	}
 	return 0;
 }
 EXPORT_SYMBOL_NS_GPL(snd_hda_hdmi_generic_suspend, "SND_HDA_CODEC_HDMI");
 
 int snd_hda_hdmi_generic_resume(struct hda_codec *codec)
 {
 	struct hdmi_spec *spec = codec->spec;
 	int pin_idx;
 
diff --git a/sound/hda/codecs/hdmi/hdmi_local.h b/sound/hda/codecs/hdmi/hdmi_local.h
index dce9a335cff2..15d82238342f 100644
--- a/sound/hda/codecs/hdmi/hdmi_local.h
+++ b/sound/hda/codecs/hdmi/hdmi_local.h
@@ -39,20 +39,21 @@ struct hdmi_spec_per_pin {
 	hda_nid_t cvt_nid;
 
 	struct hda_codec *codec;
 	struct hdmi_eld sink_eld;
 	struct mutex lock;
 	struct delayed_work work;
 	struct hdmi_pcm *pcm; /* pointer to spec->pcm_rec[n] dynamically*/
 	int pcm_idx; /* which pcm is attached. -1 means no pcm is attached */
 	int prev_pcm_idx; /* previously assigned pcm index */
 	int repoll_count;
+	bool eld_updating; /* waiting for an ELD being updated */
 	bool setup; /* the stream has been set up by prepare callback */
 	bool silent_stream;
 	int channels; /* current number of channels */
 	bool non_pcm;
 	bool chmap_set;		/* channel-map override by ALSA API? */
 	unsigned char chmap[8]; /* ALSA API channel-map */
 #ifdef CONFIG_SND_PROC_FS
 	struct snd_info_entry *proc_entry;
 #endif
 };
-- 
2.56.1

