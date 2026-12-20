Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788782;
	b=Tzcl5Hog65+OIL4ZYlhwYfHwcQZTy4LH1zfNWImCMMYKEW8KHa+U2LP1VdV5CjI8IcDN
	 2seVW7w/zrS0Nh8tRSfYIyFTl/fZQa1ayshf2jjGbvfDBjwikqYwzkQXAWb4i36pvy5wj
	 1m5Z+e6Q2KpFDdYwLEeOH/1+MDxMLODtZV7iTVSPrx+O/g6eAzekgq3aNpM5uF8f8F2oz
	 j7IhxwwdPIn8r94jAkqUgd02I9T43Os4rSvAiVnISWcrMtLSxEfc4m4n3BGS79KDWAJ8n
	 ROZjUHUr22dMXN979i4b12TozVBtQJhkadfCfm0acX3Oc22Xd5sY08uHiB7mOtP5INg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=08JwybvQWsj3b3VEkWFc6L0O+coltLqRPhmibMNqzJA=;
	b=shGuOjEpbztZ8D9n431h8CM+G8JrdVn7/d+sNS+ZKVM869bjgE1d7ux3zZRYOzB/NzaG
	 j/UHt93NdeO4RsDXTJGqpVZgDcfpOdNwTiVW8tXtvG/Eo8IIDOzvcqlBamp6MUxWv1Wjo
	 j8DggccQnq8su+rG8OsOjOsQwwUcF4qnyJNCrFO7DQRH4Rc1GeRcbN5IfcGLABjfu9tRV
	 JM7WZjqwMuuJ/SPIoR1yjZlMhs/1LnsOQoeLQy2GPLahCOw58DoUrpmDMztLh+GYcd/xC
	 eFXSmvFVNtpKZu+9B8fbtREa37i9xNo3CMqycAGusRozvaf/HjlH4d0QkfxLph20hkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqn6qI+V;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231D6606A31A
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 17:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 231D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqn6qI+V
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1474362f8f.1
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 09:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797788780; x=1798393580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=08JwybvQWsj3b3VEkWFc6L0O+coltLqRPhmibMNqzJA=;
        b=sqn6qI+V6WVsDaJOkPqmwXk0Pg1i0N/y+qIRaN8JYo7ffXnAGJH3DO/JDLU8nR+xJw
         q3u/97k1iAMEunzKezcmHx9GYlCBOUbKcdPouMXHWJ2WEsN9U2wJyV4pQ4aptsEagtOs
         dHQKmjjO2SrBrOJdWBV1dgDgXZfydYbdybWQ8xVaItUBxRnwvm7MbYF4qH3/lJr1mxHw
         3ZJBthiq2bKwRp06lfNzbARroHHDuHqHmC6/v+IPfGu7+C2Pf3EKcCD0Ku2xSR9dA87b
         o0s+QBYgsi5pdfy074ukzt5ppdIXErdpmYEa5WHzk72Fx1o58g7Y9lA7h79aBHkOcBfI
         AeZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797788780; x=1798393580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08JwybvQWsj3b3VEkWFc6L0O+coltLqRPhmibMNqzJA=;
        b=waHDL+lXN4jwG3L174bESuX38ZMt8Iwjk+sVo+wvXXQfDfBYc8M6xVNUl1Nh8oEMGi
         U1kZWFoEjEt19egJFKBGGRpbz/Y/f++amT9bc8fNVje+DZKmW+O6LGQjfKb36OIJn9RP
         XooC+HrQHrVDFsK+zo2yUn0k+WvpAq9RybXziJ2fkA15etAnMso/zjZz7RsOEkLatzrU
         OFfNHXVKrRMI9l4lfU9ZN7itCoYthvh4TdnuyJj0wUPjSlIfAxL3Hdr59ECiVtIF/z7l
         RlajEKEUIwCV1FTPe0/I6E+ssHdJ/FHkQe8aP4Qqo1w2Z2BAlXYGJqg1401nG0ABGjV8
         vqPQ==
X-Forwarded-Encrypted: i=1; AL+hErGzyTWxRQi0CvsPcidn/5V9o8cugNXU2UFNvYwpD77/izG5C+PLYcD6U/bdATWYWC81O49rEW+wqmLjoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4VP1uT0zshArPwmD1mQaT82KQWpkTnGTX0cB2ja8CL060awK7
	g0HMSwRsXzrb3giGZWJCtlu+i/jhyVgrW+5X95if2J3dZmtqjQQ1g4E5
X-Gm-Gg: AZFdTZdjsE/oe4SfkEsydKloiTdgby73zE5KCF7x9A/vJsXN6MhQg8h6WRCwIaLQT7u
	uHwQrm9bGzFmM+7EZoNsNKfdL390UBbd48Ths/POG9nip3N4/sOBDY/m6kybmGqeMj5kwii3exT
	AL8Vjifv7tJkRHsPVNjsvP7GdOdMhBHllMmbT0ri310aATa9nC/JsLgH7K55M9dfWsitnhKtewz
	6bKOpXMuZUZHfNrh4cmvIyzeldkVVUfty/uxdFBY6LPqD3HB+4c9JpFG6D+4LJklNNPUsXyVAdX
	iWFtM+kn+E7Ivfpgs7iFukcjIMI1UnUfgL2r0u97mC40oDF4afCsK3IQP32McBgIgAqzbhAEURf
	I/pnxOEdzXB1T87kxNc+svV8JPVkOw0x183lxsHZNKPiaPNO8MY/QgfsZ4bXaq3jPopl6uoZXz4
	b+kClxA+0GJWONq5CqvSjauQhi/gdXhd+T+jssabxqauTHGtomb9BiEDY/x6F5n9T14T2pEsl8B
	j+nYK3GGY5s3lMMMqC+DLaeeWolCHIm1avL7dxPa5jsJJjxtS6Y+WyvMhye8kcDeOHHbs8ftAJD
	O6HY8QXHU0MX/MzjFr5+DbpJmKHfXr2dRzj4NtEMl/pRLVdRTQkWIlMHICkmX1rhgLpcUXEJhht
	62PiWadwuGAQ7le46A0Bl62sD95SIm74l+SIxsaampi8Lf/6P+gOPre8CXBI6dw==
X-Received: by 2002:a05:6000:653:b0:4b8:6c3e:95f5 with SMTP id ffacd0b85a97d-4ee53c1bca5mr9534438f8f.30.1797788780375;
        Sun, 20 Dec 2026 09:46:20 -0800 (PST)
Received: from al.lan ([2a00:23c8:73de:301:df50:26c8:317a:30e3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccee78sm11516391f8f.48.2026.12.20.09.46.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:46:20 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: tiwai@suse.com
Cc: perex@perex.cz,
	linux-sound@vger.kernel.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH] ALSA: hda/realtek: Enable mute LED on Acer Predator PT314-51s
Date: Sun, 20 Dec 2026 17:45:59 +0000
Message-ID: <20261220174600.43357-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Aaron Lloyd <aaron@iterationlab.io>

The mute LED on the Acer Predator Triton 300 SE PT314-51s (SSID
1025:1525, ALC295) stays lit whether or not the output is muted, as
no quirk entry registers it.

Probing with hda-verb shows the LED on GPIO2, lit when the pin is
high. Add a fixup that sets it up as the mute LED and use it for this
model.

Tested on the PT314-51s: hda::mute is registered and the LED follows
the mute key.

Cc: stable@vger.kernel.org
Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 sound/hda/codecs/realtek/alc269.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2cc76b251dea..c0508c2b8eff 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -3607,6 +3607,12 @@ static void alc287_fixup_acer_micmute_led(struct hda_codec *codec,
 	}
 }
 
+static void alc295_fixup_acer_mute_led(struct hda_codec *codec,
+				       const struct hda_fixup *fix, int action)
+{
+	alc_fixup_hp_gpio_led(codec, action, 0x04, 0);
+}
+
 /* for alc295_fixup_hp_top_speakers */
 #include "../helpers/hp_x360.c"
 
@@ -4577,6 +4583,7 @@ enum {
 	ALC256_FIXUP_ASUS_SPEAKER_COEFS,
 	ALC245_FIXUP_MINISFORUM_V3_MIC_NO_PRESENCE,
 	ALC287_FIXUP_TAS2781_I2C_DAC,
+	ALC295_FIXUP_ACER_MUTE_LED,
 };
 
 /* A special fixup for Lenovo C940 and Yoga Duet 7;
@@ -7518,6 +7525,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC245_FIXUP_BASS_HP_DAC
 	},
+	[ALC295_FIXUP_ACER_MUTE_LED] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc295_fixup_acer_mute_led,
+	},
 };
 
 static const struct hda_quirk alc269_fixup_tbl[] = {
@@ -7566,6 +7577,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x1430, "Acer TravelMate B311R-31", ALC256_FIXUP_ACER_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1025, 0x1466, "Acer Aspire A515-56", ALC255_FIXUP_ACER_HEADPHONE_AND_MIC),
 	SND_PCI_QUIRK(0x1025, 0x151e, "Acer Nitro AN515-45", ALC2XX_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x1025, 0x1525, "Acer Predator PT314-51s", ALC295_FIXUP_ACER_MUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x1534, "Acer Predator PH315-54", ALC255_FIXUP_ACER_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1025, 0x1539, "Acer Nitro 5 AN515-57", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x159c, "Acer Nitro 5 AN515-58", ALC287_FIXUP_ACER_MICMUTE_LED),

base-commit: 48f4c2276a92de7f89ecd1dd1c6609bd20658ed3
-- 
2.53.0

