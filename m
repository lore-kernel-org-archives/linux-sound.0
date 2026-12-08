Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768710;
	b=Jdg/UFBeNZBR2foPPDaPkLUU6qPIvglG0Tkrli3fkvMTsH00im8EtHfQS0Ys7P8ZlLI8
	 1WEG5qU4ajGU89yev5s/iJynk10rE00/Kz6SmaynMPQ2lF9JXfnREdwyGcXeecDwt3dgA
	 Oj0Bhvfjx98qRBgRqHdpQFGtRHUrgVVtjA/uooDK25VklGwvhTOFDoRyQ3LmiDe0d6XK/
	 2iM06xT8KMQJd9AQTvBPJg7fqeqvcpaK1cPe5JlU2sym8WGep34NS9TRecajKHMxvIaRg
	 nddDof1KKyO1DXyx6MwZ2sSVmtQr9Eld24a/bmbfDcrfINF8ePm9/n+Whrq3eDdSshg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768710;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5Hl7WZYi6BWSho9fSBUXyl6E0LYHcWIXfiuGzSC7IqE=;
	b=5DFm1a32+TUZ+ozLiynvA+kV9x2WhHO94jXrIuu2ZTuPxWUQ9NlbJhydAbLw2B58AY/a
	 YEQVSqwPEIC0QNWNwPmP9bLlHntsSqQWXaqsx3fj0ZKc0HOka5+34Cq+MGda1J2HoWOHP
	 NZcrbwD5VlB744vGqJfEHakHv84lWlTfwUuaGWQOwZAVyZRPU1w4q+NiZMmufMyFLJp28
	 6ky/dbfyNUkhkAL8fuyHJiMhkfF6urhgbWHzqknUhR8DpLZy9f7W+SOlc3nbexzPVQd7Z
	 uhHhdGaoHCTVTM8MrvhrX8SDWO5EgtZgTeKXCSdZaQM+WuCUpev7FVszXLGrYfm2Eyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=sung-woo.kim;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB524606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 22:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB524606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=sung-woo.kim
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55d03bfd477so2451831cf.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 14:25:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768709; x=1797373509;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Hl7WZYi6BWSho9fSBUXyl6E0LYHcWIXfiuGzSC7IqE=;
        b=bxbA2dFwhtU11WO+VTX1JmoAS9M4OEvT1vdBYEyKboim1O7SPfS/AVf3Uqt0KG23GN
         9ZQzO3PjJbIEiXlurL0kDR1Q/1eaqLM/6pw1ifFI06GRhxhfJ4+afy3SV/Avrb5QTnVI
         5dBhgKRhfvuYk1F3OX3/mHgcW2WhlNG3FUGX8XmEJEnW4sgB94XDIERveF8XNaodhQPU
         xz6DphvlHyEgesAkDrbFnUcrh6OYKlC8fDumm0J3xJuf8CByBHF0w1e1Y9W/bngHhpWE
         P4bguJ+kuLlohA5QeXYMbo8VzAYxyWmYK6iI8GXM8DvJxm6+7MvN32v86rI+e3ZCVImH
         4wpA==
X-Forwarded-Encrypted: i=1; AL+hErH/bYGwC8QaQomljHlGvrdvcwyYbeJHl+CubUov/ip+0L5x/M/NCEPK50S/M7gCBRcDuHkduCxYKlnIkA==@vger.kernel.org
X-Gm-Message-State: APuU4Z89iZmPwgpEvYyyqDTDyxSyl0o8zcuUUoaZVd0sN6GNh50+uX04
	ChwkrbxJy2EWoRsuJgPd6how7ANPhnry0gVHTPvpglF13RRJpStsrgGz
X-Gm-Gg: AZFdTZf7gPImSRDWERGL3qk4YFgdEWs3T8xfU8UxgXAE+fx3aG3or36jl8SNFklvvv4
	2ZYHiOkamwFp+wFEGZ8VpI4qGo9q/Lfw1ulErUdmDh2//ykPUcofbdnfSMXqUL/7DZM9aDaYTdj
	Oute5S814Cn8d21gNfiAuvap7M8EyQPrmYD3cH2kIS0kgOtx5eUoeFOAyPRshdX7bECWk8x0g0x
	1VJBYglKpnxy5n9DTWPKWHpShySOxxHP11UPd25twb/mv6+bDUwT776mqbOMdw7sWl4m1dqNRzY
	LZQhfgcS39poHEPvPc3ZXdh8M4WDg123qbk8q2XnNg3DjFam7p1x+f6YIS4RpUWENPmz034N/a7
	l4VxxseB9kqg+mRkvnrCPhxnnwIjIBht42reo041n3ZA9EMvIH4/WynWKst5XXBgi7KoWvez8HH
	tlS3HFzP96C6Nmid2/401PXCE0HahJ9S7jcj6JFe0jJpN3e21kauH0X0T41BUVNsAwHVegYxGui
	6bmejj9n8D/vDGqd3cF7/b6avPt+b1mmNfRoYxVPHMrhhAxtPeBtaNpcZrcoKjDETzP8nshdW9/
	/mKEKhQtdA1XxFE3hw6cKH+6T32UulV9fX1UZASaXCthDcVRjzkre7+91zaMPtGG9MnvnQ==
X-Received: by 2002:a05:622a:50e:b0:533:22c2:6e11 with SMTP id d75a77b69052e-55e7da312f5mr7642661cf.33.1796768708835;
        Tue, 08 Dec 2026 14:25:08 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.googlemail.com with ESMTPSA id 6a1803df08f44-923c31570f4sm4799786d6.23.2026.12.08.14.25.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:25:08 -0800 (PST)
From: Sungwoo Kim <iam@sung-woo.kim>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	=?UTF-8?q?Jos=C3=A9=20Relvas?= <josemonsantorelvas@gmail.com>,
	Chris Chiu <chris.chiu@canonical.com>
Cc: Dave Tian <daveti@purdue.edu>,
	Sungwoo Kim <iam@sung-woo.kim>,
	Takashi Iwai <tiwai@suse.de>,
	linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Fix incorrect fixup definitions in alc269
Date: Tue,  8 Dec 2026 17:24:47 -0500
Message-ID: <20261208222448.2933219-1-iam@sung-woo.kim>
X-Mailer: git-send-email 2.47.3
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

Fix two incorrect fixup definitions in alc269_fixups[].

The pin configuration table is missing a zero-initialized terminating
entry, which can cause the pin fixup handler to read beyond the end
of the array.

Additionally, ALC236_FIXUP_DELL_DUAL_CODECS incorrectly specifies
HDA_FIXUP_PINS instead of HDA_FIXUP_FUNC while providing a function
pointer in v.func. This causes the fixup handler to interpret the
function pointer as a pin configuration table.

Add the missing terminating entry and correct the fixup type.

Fixes: 35fdc6e1c160 ("ALSA: hda/realtek: Add subwoofer quirk for Acer Predator G9-593")
Fixes: a4517c4f3423 ("ALSA: hda/realtek: Apply dual codec fixup for Dell Latitude laptops")
Signed-off-by: Sungwoo Kim <iam@sung-woo.kim>
---
 sound/hda/codecs/realtek/alc269.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index d4646f025368..df8ddb287442 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -6063,7 +6063,8 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
 			{ 0x17, 0x90170151 }, /* use as internal speaker (LFE) */
-			{ 0x1b, 0x90170152 } /* use as internal speaker (back) */
+			{ 0x1b, 0x90170152 }, /* use as internal speaker (back) */
+			{ }
 		}
 	},
 	[ALC299_FIXUP_PREDATOR_SPK] = {
@@ -7082,7 +7083,7 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chain_id = ALC269_FIXUP_DELL4_MIC_NO_PRESENCE,
 	},
 	[ALC236_FIXUP_DELL_DUAL_CODECS] = {
-		.type = HDA_FIXUP_PINS,
+		.type = HDA_FIXUP_FUNC,
 		.v.func = alc1220_fixup_gb_dual_codecs,
 		.chained = true,
 		.chain_id = ALC255_FIXUP_DELL1_MIC_NO_PRESENCE,
-- 
2.47.3

