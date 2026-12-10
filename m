Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924609;
	b=aVqY3uF/+v9bFZzioORlnQ2H//yRFw+etJMy49vwBL8va7aaMTGNCVdvemPIO/vhOb48
	 NKhI0XSiH70AwWrX6Ru2Ofl43LTMkug/GD21lkzj5mHSRzW0Wbkwm1mmenaZC7som8NgD
	 SGzEAjT6bFtW6mIcslosO1LMc0b2heDssC0MRU79BsqSAVNJ+hhBZoOoV2LBKQ4d9NvZO
	 w62+u/om4KEg6xgsBw0cgtj87FJ2i3d9O5WBBnaKEdXJnO/w/6hKQVXQ1StPoYYRbwHSf
	 pR74eEfOQVVRYtv+0Ag12HTjpmBZLpkhDKqHNw67p+NjkBlVOkkpGCO00k8oCu0JZcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4gUNY5SalVPZJb07JpyL4B86c2HyD6XAnMrTTkrTKxU=;
	b=zlqve8B57RzPfzfjgjEaEAUFmDFDmbGHny8wA3veVtCd5BqPW77/TJWb6NU5FefpskYA
	 Xa+W36Xxb+CLlcxviyKDRWT0Ndc2kqJBCGXpC5CAakyZ7DOiSiavNzPZhmS6TzjmXscoU
	 0od1/WgyKt80D4LVn0fBtXh3QqI8WCVsVL/v1ruH7sb0Hu1oK2QGcbikZ0pK4QFkpRGOi
	 LuEKG41qbEZU/6yXcl3sUySHv6vjOmWP/3MUdhga0iB25O859/bqhZ93kvhb5+IOVchq7
	 MlidEluCyQqEGl+IiciIExDBn7Wjbz3L84FSz0u4AIXDqpAa5a7hfj35xXJMYCBhmqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsOE6d8m;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BE7606A325
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 17:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34BE7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsOE6d8m
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9497a167a6aso136563085a.1
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 09:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796924608; x=1797529408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gUNY5SalVPZJb07JpyL4B86c2HyD6XAnMrTTkrTKxU=;
        b=FsOE6d8mH26lrJciyPGYDPwUIb7g+/rY4JUwXI1WWlXKJIWWrWA1K4QlXspK4zIDK3
         5/+Wh/SYW2erSeXWMLCbqFA3Df59iNkASjwBd52V6lwu7unEOaw5yO5sdv06N1JPBlZ6
         x1a5JG0v72um9wOebSCQ3mXzgrJuZ8Sq0RkGMZr4vpMmri2NSXnYT3MnPUEyMAY2FTMS
         U1pCPbYx3cfF0s1HP9Pq0fidEw5ol/0y5t3x+Bx+m6H0VHW9iJ/aeI5PPJeMWbSrE7IG
         9MAX1p0YoAW/5t5iIjLW0hGrqFAxihUZAD7I3g1m8oijjvvHD5PCdgcJ93iUhafmUaXu
         P36Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924608; x=1797529408;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4gUNY5SalVPZJb07JpyL4B86c2HyD6XAnMrTTkrTKxU=;
        b=IJnrLXd5+3yTSQGxlW1GQ/PgjkaqJcoUMwto9luzS+PTQN3GKwfwM5QG1ZhoiOiBxW
         DdFt2dnB5D37yz5UnDNuyLkp8YMxCpWgHmQPwGatdlUoWVUGJJ4RgUbM1pCnCirrPMcX
         kzMuD7NAarZFJ3xTHungIwOziiA/+sDB0qc9u3Nh9jagqY6tMzxFwbeNDYewHGnuJJVp
         LjSu33xTrxLb54LP/ovwXcX2rFD4PSEfauqZbFgqlP1nPkJymIXxamlZgGMjCBs/TRnY
         6/1w2X7CXiU6w9Tnul1SdIldUiu2jnZNV6xf8k4tTj/QZCVo954eGAXV0J5822TZQ6qE
         mCIA==
X-Forwarded-Encrypted: i=1; AL+hErGt1G15FE3YE4+VXJHgI4DYpTPwXXcMHRlmG0R3+2p+OTUx2Go3QZMBNVEI/CEiwlvgP8SWpTc1wlK8Fg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG1A+Pz+I3CFrXuPOHbcyjhAU+U6UHm9AAmjJYtU0SQXsI9cmi3
	MMPM1giW4eSswZLCR1LtYTlIOtvzqnpLU6kl/9IoTwSbwyUItQEZnUKgQt9EYvIS//e4LQ==
X-Gm-Gg: AZFdTZeYuShYiKwUF7pJzYAEV+HYN4BseCYXk0zThRV2BqSSh6PUK2OokPsD3nS7qFe
	bzeCYBYDLkc5zPDInms4KQVH82mPxbnbX6EIlE4IF3BH8jQgaBr5VXBin+apu1xxOgX7OJUaNvs
	VS2S8lblBLTNdr3jwaa2ArA8nh69D7HFqCj7g7J9X7iOIfpFmOzbpIJIxSQcWGGu8uNy865+JJD
	oY5clH1U5s4B3UW+Jkc7LR5TfKxNR70VnchbXmhxUZoCvgvl0Dc7KHYeP+S83Zf/9doYk+sGTHp
	UuEzMarpIXEokeA1wexseuJg21vzKGUkqKacsV1sj1qGk/B7hHA7R8t/QhUF0tr1xVzT9CtbX/E
	FiP1SfuasHLJXrQsUaFPFq2YC0e7GBucUkZJ6LZPke4CIxf2YirdXsC1z0EtGIqNLVyDUkMlwYI
	oM0hLOnDsPQCpt5bsRtS3IaSb/hmQosbCC8ye0K2NB1nBO3PkVgAbXLYqcEky+s29JMXTDiowMV
	JZD6OEfetcMpJcaMrPPHn91uTjzvPXEZxAUecWDnjpgeCyEo4OoD2c0D2lH8/00j6HphXdE00uB
	BQZ5+yGoF37dtDGdJd/iZKYqxYJApj+7s9M2xKQEPaRClrXfOL2FlNg361eZ4jcwYzhlsLZSTj0
	RxQI3TCmsXqSVQ7zWTre5Vtuv4Itp7oWB1MA0eEfLFFiscrUnLnC3XBJJsqYYsWmum+PTlZccOA
	==
X-Received: by 2002:ad4:5f8b:0:b0:91e:a483:3f3a with SMTP id 6a1803df08f44-923d27ae6bbmr54211676d6.32.1796924608185;
        Thu, 10 Dec 2026 09:43:28 -0800 (PST)
Received: from derinbox4.internal.hgci.org ([18.10.132.175])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1198bsm67806d6.38.2026.12.10.09.43.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:43:27 -0800 (PST)
From: Derin Eryilmaz <derineryilmaz0@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Derin Eryilmaz <derineryilmaz0@gmail.com>
Subject: [PATCH v2] ALSA: hda/realtek: Enable mic-mute LED on HP OmniBook X 16-bg0xxx
Date: Thu, 10 Dec 2026 12:43:24 -0500
Message-ID: <20261210174324.153032-1-derineryilmaz0@gmail.com>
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
Content-Transfer-Encoding: 8bit

The HP OmniBook X Laptop 16-bg0xxx has an ALC245 codec and reports PCI
SSID 103c:8e60. That SSID is already listed for the HP OmniBook 7
Laptop 16-bh0xxx. The current entry sets up the speaker mute LED
through COEF 0x0b, but it does not configure the microphone mute LED.
There is no micmute entry in /sys/class/leds and the LED never lights.

This fix makes the microphone LED work properly, confirmed on my device.
The same SSID is shared with the 16-bh0xxx, which I do not have.

Signed-off-by: Derin Eryilmaz <derineryilmaz0@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2d436bf..ce57514 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8347,7 +8347,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8e3b, "HP OmniBook 7", ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8e43, "HP Laptop 15-fd2xxx", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO),
 	HDA_CODEC_QUIRK(0x103c, 0x84ee, "HP Pavilion AiO 24", ALC225_FIXUP_HP_AIO_SPK),
-	SND_PCI_QUIRK(0x103c, 0x8e60, "HP OmniBook 7 Laptop 16-bh0xxx", ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED),
+	SND_PCI_QUIRK(0x103c, 0x8e60, "HP OmniBook 7 Laptop 16-bh0xxx", ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8e61, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e62, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e75, "HP Trekker G7JC", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.56.1

