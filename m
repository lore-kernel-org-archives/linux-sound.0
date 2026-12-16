Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451048;
	b=OA04/y8OMtbXCMUJ+YLlpofdumqJxVVZpqD2dBYuXLs5qaVd89VYpb+3Z6ERaAo1c9Qn
	 pBHTYg3AwlQ5Hr04IRRZsB+TyUjNTfBZjYuAa5wOVNNr1RLehPjdom+c+EKo2a6UdtA2N
	 s9hDgIgz91abvzld2D6H8sEfA0hBzK3NFBCJJRCBNBVHYREOvCSft5+/aLo+9YDgDJDjD
	 NkcXDmvZTiTFwKrU1SId+1R5M3EGXuD4/9lXdT8IGU8n0HgFAU18iGWDbggdx/QBL2x32
	 OOLyynUgLY86oOXuq6qxdvKnGMTxzwzVFofhDetlVHrjnKQkxgKcmyKN9Ckd8p2DsUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KKf5KAVg4ZOPgFyCSDdE2QUUqs52+PMPnqow1mEXxk0=;
	b=5Yag1jhFH9TEpcX0SnUdENZZE2G4V/ZZMe/AAjf5NkhCYES3F1y9KqBbL5koN5qOdUUd
	 Pm8c7nMnqsx/nEueT9E53jwzwn9nu77LU4fztUDXqSDRJbAqsvJDO6G2J4Js4E5C80co7
	 klofu0q0DjQzV5JbbbyEzAaMEVey/3mrmGh/6u7+Uv2+vZi5UcygiS1/A9kyhmUMmLYen
	 0rhcsVJu0VB7CfisN/HRejbdPmI4AMJ7l8Vim8IthviCrkXAbtIzegIkarvH2oXsMfUrV
	 hxGL2b6euJUrrliCTcPqwLCWf81KvKJjRm2jtj3NVBrTH4wr7wRfel8/UqLYDnjsccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvr750rj;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AAB606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 19:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25AAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvr750rj
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490b7266f7bso201183f8f.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451046; x=1798055846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KKf5KAVg4ZOPgFyCSDdE2QUUqs52+PMPnqow1mEXxk0=;
        b=lvr750rjkp2yPyf4sVf7nkbFfFxX4qeSSpE2LVtgQEy0KR8ahSx21ETol2MkC831LA
         r1Y8HxaL4r02x2TBmsYcIkLZRX31OrKUsyjSri+EyNJ5Iet/ZXjTgLmzBK97vc2rUk/w
         8gfN4QrT4dcFTiSFwqQBheT/MZJVwokIDs4rBAYti0+3Qq4MyKalfF4NVnpaWWrMSok8
         XVqRlfoLUqeNyQEYKtl4iM66KYFzh1jNWMC9gFBxJfRW8CnqIXEv741Llj/t62kC1HfN
         fcM6auqV9eQDjB7B6p3ReG7HPr00YrNSkBZhfurvyV1LF+UGReW3oavXWImMpEs1EdXc
         wX0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451046; x=1798055846;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KKf5KAVg4ZOPgFyCSDdE2QUUqs52+PMPnqow1mEXxk0=;
        b=zWtfToa6wG555z+AZLKOZ+Em7R3ikyGcV+7AsMHGm1aH4gRkEZJdzIYfRVIknYKo5i
         LnAt7FNLhwHQRz4hZlZi68EZdPjiaQy5Gn3XwDcYGMOQp0mqW3c2glMatoDJhYhnVxSy
         Q0dEuyNCfgx5CA9xr5cmBMpB4tNID4D3WRT3vkpxzBDq9pqC2c83WXWhvxWeUrn7pQJf
         qjBdxX2kYD3deGZ1pGxTfqNGWvcrYL9+V8vlkUNnqseNuKMRpTQPRwq0g/+xywgjY3au
         iJFUbCmHSMyQcrwPJUAkTWP+EvWBIB2I20NDssVcgzXv+nPTAOzj0O857tOUgGkKwQJJ
         pENg==
X-Gm-Message-State: AB4q+uEq6C0UeDfY2UWoO11dsLuNuNF5Cy4GW54VRV4PshHhf+aomZ8b
	Q3mtuttL4uKcQmsM85lA1rD/xHtLGDIMBUHAe4dGPq2kxptPu5DHRD8UiQHIuw==
X-Gm-Gg: AZFdTZd8dKwPqjnBuLp/KGsKsMLjnsZerf2/xqLxyIxOUsXnIo7qdnBS2LeLt/0rXY0
	hj3eyxPLMqG0E/zpNQbD1N7NArlJVDXNNbPLsZDeVXRruAxlal+hzpLIsuXKNx1WtuVTc43HMjn
	H7jirFdoutlxMeSrRJ/AW2OxYKvtXCxIxIcbkATIcX0WuFER7jW474IAUY6mucfNMffl7lm6R9B
	3Ovo1j5B9soowZn972VR4S5M4nrBOnsjmu2RTNOBbJngZMgwo4pOpMdpvck868sO7uMYGVrPYZj
	KfTeyOL8GkQxONk5QWPoSyX+NzIf0tJbarXSG49tqkabFKrvaZVkT4M5Z+wzG8JzkVop9Wz0KEm
	hAsqZJ0gku++Tvd23Me9r97mpM1ebVFRzaoqr11Wmqt6DrkfI59DVRl6OoYu/8rIPUYX7AnP4CV
	eHh3O47KXlJYqd0uNvTcufivI1WCHPJ7Ggk0nWVQvf+Aoli2M89iX97vpOjL/FbjPZRJFdsCXm0
	7T4XYmqoy41crkrw4lFobtPGkjUn8BU2dTC2fBEznVW+ADwBNivZhStN1RbVcZWJ+8BHvVarmTB
	6p/pByiRKdyY4s2+oqldguXbclAGyThDsXg=
X-Received: by 2002:a5d:5c89:0:b0:4e5:b38:b722 with SMTP id ffacd0b85a97d-4ea5c230b1cmr6961093f8f.4.1797451046340;
        Wed, 16 Dec 2026 11:57:26 -0800 (PST)
Received: from GreenOne.lan ([2a03:a900:1000:22b1::a32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm7635311f8f.33.2026.12.16.11.57.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:57:25 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1=C5=A1=20Hnyk?= <tomashnyk@gmail.com>
To: linux-sound@vger.kernel.org,
	Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>
Subject: [PATCH 2/2] ALSA: hda/hdmi: keep the ELD while the sink reports it is being updated
Date: Wed, 16 Dec 2026 20:57:24 +0100
Message-ID: <20261216195724.135099-1-tomashnyk@gmail.com>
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

