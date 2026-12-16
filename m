Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446468;
	b=rRFLM0yKgOccx/aF8sJm1DYxOQAmHTQ+EKrkGSA76o9AhRpl8qPkwwC0JeXsQAuJJdBx
	 WkrQA3XobEZXsXzAKi/2Y8vydJC41NByuR4bj5swylCoUlW9gNNnv10EkKnP6IdNXfTVv
	 Vl8Jw0Ih9pKq4GiPvG40zqUU2QC7+9Xr61gh8jaM2ObEYgbshXDqV2HbMrhtJnRZ0L7gN
	 6OpcCZA3+ZBEursjQul2aFC+aBnVkTiVdODlDvvNu1pQ4cSySMk6X+fiCqXHAYlKrEDhm
	 nXW/ujUOtEy3+VG5gl0MtTQvBjD7jTLi18ENBLWjBRrM61RVLnBut5fbf2+Q6zfATHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BPFe6GfweMRY3wZ9Zs4Lkc9nYRixJMZz7d+R6txjKhc=;
	b=NeeZLPg1FMUkPEMg4zvARzqaYvomRQaNbQSg527r4bTATiJNDARruLz4MftDnC2WSBRg
	 TZ5iR72xO76UnV/VGswjUhUkwLAJGAHWYWYvwqPPQo5l+Hi5RCdemZnW9ZtuGDAlTpe7i
	 a4NeWkHdyaj2vc9kAhIOuMW7+okfvAn77+5tnPLf1H9O2+SzilkPYFs3hiZgmeKffJamY
	 4bgfnL3uKDQVT4CuT8S2k/8o4U+o2Okh+bD4KKQGSpCd8zR2Lf0FueNUvR/PjHvc++0h/
	 CetvQ5j4k6jyyCA9b6bqUfAuAa58jR6gsz5w4c2DomY0+KeoMhoEEXgP1yTU2d/N8+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AG0c442/";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E24F606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 18:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E24F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AG0c442/
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a35df85cc8so133139f8f.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 10:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446467; x=1798051267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BPFe6GfweMRY3wZ9Zs4Lkc9nYRixJMZz7d+R6txjKhc=;
        b=AG0c442/OIAOZavEQpO7quNrK8nYFyNdZEaDbP9TkPTDR3lUKWuKKZwIhjDcrKC+kJ
         PZBg3Gumk8aV1ZXYw6pLiUi0dhdOWng/GM9Qbq70weaoD+KYmTvG3xxmy0KrXbcxZAh5
         xxQzHLaDjSy/cJTRijjJpeC9qAIaWX0KmAvhXK0j1BTnrOwvxszLsEU+hU7U1SraS9EQ
         4bYlKoUnrmHLCqhV7oBiGOzjkVuvkUmi1XyPpz2lxFVkMGnNYg3S21+nvHIPGrvKt2dy
         GTrQmbLXnUgBRMIenGIj0EVj67B//JrKF3rBYe9sMcr4n7pSw8MyBPLmnpEswhFueeSF
         BgGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446467; x=1798051267;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BPFe6GfweMRY3wZ9Zs4Lkc9nYRixJMZz7d+R6txjKhc=;
        b=xo3JvOKb/vjQc3Kq47iEnyNjYaZRzQaES7xc5zJJ4dHyoCrlICJbkHr+b1t80lk1y5
         /p0siDSLhWU2Mtxw+lN5nZfCBJp2iDDprmKs/srWAoGSHE2y4JfJ1Ckl9BxCcEprweGP
         km4wrjfstZp5502DJ8E8KbxTXM02aUYGW8WyUUF9z+kWL/qz5RF/4DGHgu6CMPajXqWX
         DY/n13/Of4QnA29ulHQY1FTGtaLCqpO4PpAA70WUABVD6W9VmLiL5VTbvI9PgS9pc8ru
         BZ/8CH8B7fuohzrhZ2WkaoZiYXZOg/v4YK/OuDB5zeHK7AcEOaNvL/DJtmFqljCpDvEj
         haUg==
X-Gm-Message-State: AB4q+uH32AZ1/oIBKQXrJE7sOH8D7rZjGt2gNfAwxubr7M8YKOTDU2AW
	jzBnTSdElYpQ/Sqwy0ZmjpXT5ZqZvpf/kyAEF409Jzjmz1kyHMSDlTBDl53LVQ==
X-Gm-Gg: AZFdTZdTg3d29LeMyo+WN2zubibKfmXj5HnqxWIfv8uNVvwmCMBkAO5AFczJbyPJM64
	P6vtF3sK55pU/6lDxCClEZLCwsm1DFa7o8Esg8YadSuEWIyWnyTnNs532t3qiJlD3YlUj/+368u
	ZYGdHz4t56bP73fBEJYyygFtC+eaD24Wt4h/1rcBePTs3nUI4YTLt/fQJgiq6UKC6zg+5DJbO6X
	DuEbl699gPfrHh9cGIgzHDI8ytSHi8JBEe8nbdHIKKCp1uw2IfQoAjAmgZ/1DsNLmTAajoM7u+V
	ORVhzeJ3YnI5K5xUINTY6y8drccczM7CYlSYlBTQakAGbrBFln35oM1D2YvQRmcNZShzDqQMokV
	TJjnZnnN8THtleaMxkmmVIrh4LHLRtnBiO2h2b5uqKJmQArkZ+0q/xFZHlBNrLWNQpWSKlD+tcS
	3xldqWFPffK/QWcctTb/gwipEUQInpVBlxQc59uxShgAux26y/VF4cyCUOBhnOlADNfrVS/R/Rf
	qJLGuqIejz/rBZ8l9z3n62XEKBBglhIatmT5uD8Fe3xCqfOF/UseX8+TEph1LMY4wp9rXzD4rOp
	i/CtDwIkeSgsaZiHjtYuBdDlgBrmymYQRXQ=
X-Received: by 2002:a05:6000:250e:b0:4a5:d259:4c57 with SMTP id ffacd0b85a97d-4ea59213812mr7323373f8f.2.1797446466739;
        Wed, 16 Dec 2026 10:41:06 -0800 (PST)
Received: from GreenOne.lan ([2a03:a900:1000:22b1::a32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm7544159f8f.51.2026.12.16.10.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:41:06 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1=C5=A1=20Hnyk?= <tomashnyk@gmail.com>
To: linux-sound@vger.kernel.org,
	Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>
Subject: [PATCH] ALSA: hda/hdmi: keep the ELD while the sink reports it is being updated
Date: Wed, 16 Dec 2026 19:41:05 +0100
Message-ID: <20261216184105.88250-1-tomashnyk@gmail.com>
X-Mailer: git-send-email 2.56.1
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

I originally tried to fix the issue in userspace in WirePlumber here:
https://gitlab.freedesktop.org/pipewire/wireplumber/-/merge_requests/1012

However, it was suggested it should be solved at the kernel level and here
indeed the fix is a lot simpler.

 sound/hda/codecs/hdmi/hdmi.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/hda/codecs/hdmi/hdmi.c b/sound/hda/codecs/hdmi/hdmi.c
index 355fd3e73183..e8eb84178b28 100644
--- a/sound/hda/codecs/hdmi/hdmi.c
+++ b/sound/hda/codecs/hdmi/hdmi.c
@@ -1157,20 +1157,22 @@ static void update_eld(struct hda_codec *codec,
 						      msecs_to_jiffies(300));
 				return;
 			}
 		}
 	}
 
 	if (!eld->eld_valid || eld->eld_size <= 0 || eld->info.sad_count <= 0) {
 		eld->eld_valid = false;
 		eld->eld_size = 0;
 	}
+	if (eld->eld_valid)
+		per_pin->repoll_count = 0;
 
 	/* for monitor disconnection, save pcm_idx firstly */
 	pcm_idx = per_pin->pcm_idx;
 
 	/*
 	 * pcm_idx >=0 before update_eld() means it is in monitor
 	 * disconnected event. Jack must be fetched before update_eld().
 	 */
 	pcm_jack = pin_idx_to_pcm_jack(codec, per_pin);
 
@@ -1271,20 +1273,30 @@ static void hdmi_present_sense_via_verbs(struct hdmi_spec_per_pin *per_pin,
 	eld->monitor_present = !!(present & AC_PINSENSE_PRESENCE);
 	if (eld->monitor_present)
 		eld->eld_valid  = !!(present & AC_PINSENSE_ELDV);
 	else
 		eld->eld_valid = false;
 
 	codec_dbg(codec,
 		"HDMI status: Codec=%d NID=0x%x Presence_Detect=%d ELD_Valid=%d\n",
 		codec->addr, pin_nid, eld->monitor_present, eld->eld_valid);
 
+	/*
+	 * Present without a valid ELD means it is being updated, e.g. during
+	 * a modeset: keep the old ELD until it is valid again or we give up.
+	 */
+	if (eld->monitor_present && !eld->eld_valid &&
+	    per_pin->sink_eld.eld_valid && repoll) {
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
-- 
2.56.1

