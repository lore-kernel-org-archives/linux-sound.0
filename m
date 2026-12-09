Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833563;
	b=Ja5Kdy40hEdmwZNFiLA3NFy6EqRfD5lbbavZbv9iM9yEq1K8BnAWWBch6DDRo+g1PyI9
	 Dk5RBLivlhhFqArhLloNg15GXsoKw9NdMZitipiVF1YP6FfjsfAIx3aHM6PvsRBx7XHtm
	 jAMmfDmdFnZc3xqhFRWrITCOvTC6ypfFIqo2wtv7udk1FIs/aCYXhR0JECzR9MtYDCEmH
	 fDxs+FjYMQQhJ8dFI6GlaRi4XSNAF90+LfvxltEZx2Q1j77S2vvr/yFMnTBkQ7JEvOBv7
	 zvvjP6Cz2VcdN9mxZH8Fy4gLaxtDS5RGgijfuF112CcTp2QeMylBMHygpmcnBaDnDIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DEHYJhNshjqUQn6F9UHWoysbPC9SIR20RXi1IFDP4rk=;
	b=SCokuAnSimNuf6WJ/LKzS8mZ40vQhOPXsmsekerYFhN4Xlbm+190UfC+J8U0FU6HIuT+
	 SpvC8sx+oSJri+YzU2zjdfc7ca1DnCSre4XoJsLew3nrtn/4Hjy3iWBTRFNSONlaKil7Z
	 IT2waua7NHmrAU/tIPLt3+KyoqlHUGryZYIHzeyr7Kws6XmcJyQvZcz9jzC6Bm6hpKt6R
	 +nsaU0o1alRQeCV3Zf1v5v7Y1ryd3AbVG2Z6YSvFCtfAZ75708kdOgbLtAlg79tAadgwj
	 /OM4+ykjqI1WZlnucJhP+B7p+Dy8RCPKLLkNxluLzpFVtwVRheumuGDeepRJBOicLCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljXzqMCp;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C8F606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 16:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C8F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljXzqMCp
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-943e8d35f74so122762985a.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 08:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833562; x=1797438362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEHYJhNshjqUQn6F9UHWoysbPC9SIR20RXi1IFDP4rk=;
        b=ljXzqMCpvE92MDZ9skaVm3xv6OsflUwMWcp0437GCFK7HqNCcVJqsD6hNHE97zViGJ
         H/8/kM2Uk3zJnEfDdwUWy6eigyeJhEIDgzWkvvO+kKll7lB/DDyXNEn3IGjBzOSKBCTo
         KRmNrEm9F+uERr4Mize0KFBh8wEgHDKum9JODCCKjMEFUsBJxto3DF5e19fJy9dxs7FZ
         u2BqfDGxce/8sKpozdrUQJQLPk+ssJwnrnElQAagP5saPr/tLt0cFl60SibYEyrzf1Uz
         nGjMxIMgsw5Wc2LrM98MPPg9inlebsmUcQ+eUzUvrriUTbSnav+2QsQHNLmNt4MlOHdY
         Avzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833562; x=1797438362;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEHYJhNshjqUQn6F9UHWoysbPC9SIR20RXi1IFDP4rk=;
        b=cEYrumvBESp/GScmMqkYfXnOjqYX/RP9JKMox13FOJgoQUmIcG9DyyAZbduFFgz9c1
         e/Qn2FRBtE3u4rxsMDe+qN5WYvtyJxknrHKlHEhJvNovPnMPayfM+FreYiGEgBraCg1J
         yKz/68ojOVXj68U1W/kU7KKpka1IDRNLZ5iwW5mfGKU2quogmClnIf84wSViPrtR/Uri
         CuSNFaNxTDu+RA9bCTVu9aMVOAuqK0Xcc8nkS/wtSy0+/pUSDawcqyvH7TJh1kZCGbcz
         Bxxl9EimKZwFxDNxypYKuBE5VAg6giMDjQ/OMgPv2ozbQ7PM8f7N/Prg1HAGERqc9vH1
         BuaA==
X-Forwarded-Encrypted: i=1; AL+hErGLimj36i78gmR7gVCuQRG7gSiGDgladOY/HuYGHfD0S1GjhH+OffsU+9ZpkPebAP0ifDJJ3WOltJwH0Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+svm0TkaYkvXmNvbu6deMkCE3G1QcIIhE85JMf/LQEpNmFQsy0
	TQzA6/nIXPu6IECrIlrb7Z760XBkGR4VlZXI9sxFIWbrsZGvTSikaB9I
X-Gm-Gg: AZFdTZch3+DZKQnJW98BuE2URF8TVfUnCmAFKTexLRnIXL7ec58J9jWgq0y2KIIcJHk
	tbTt/bXjOJzljdS4wjNLtzN9J9d20KVsrX+rN+gEI//+ONs+p3kNlSqE6qmkCRWNh02BLnkmzAu
	gEQe1YckjdDnuKN8U9M4QAPoqwjH/xEo5fnjjL5oem8Ib3tsrihz9fCR5ne6ZyM53gqeVRGPIvN
	qf653kSHsnQG9r5/aiftZCzPcuVd7MHuFZMvr1XqrzRPM0dDqZf9PiR1+U/QNt1lmp71U0fId2I
	B96vZ5QI2MT5/FdEpxBPH+T48n5MkIUZ2n2amppmKN8MU0KR42ANKA5/1oTh7zUCkLQZro1hoI5
	wu59ndLwTasYLDnqj0zjIhKyQBak/FgkuT6J0NhaljPufKyEGUT1bta6rEsR+VaN2aQjlOS6HAf
	LDllfrmp5bIDXKq6emZJsp02rMeg9hS1mx8hIvIYZDiq3r4H4sjQ+dxGj3gC80Db1xeC3N7r7Hk
	daEwLjYE5bnbwgRH6rKcg2VGwPBYQW9La47imFipCXV+eZD9Xs+ZpFsxYHlBZn7eC0AGh8WeGsE
	mgWE969MtiAZsJuIa5Sq2uPcLH4IyM+gax0n878hvnjG3v8/wXxjDVHbKPJD8rZ+i2xxH1ytXtw
	H9TguOq2oBLlKQFL4T1z8S3hPhn9LlwnZAga4lIxI2r+QeA==
X-Received: by 2002:a05:620a:6606:b0:93f:334e:df21 with SMTP id af79cd13be357-94ac2f66da3mr528052185a.62.1796833562052;
        Wed, 09 Dec 2026 08:26:02 -0800 (PST)
Received: from derinbox4 ([18.29.4.83])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac447e60dsm213415685a.41.2026.12.09.08.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:26:01 -0800 (PST)
From: Derin Eryilmaz <derineryilmaz0@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Derin Eryilmaz <derineryilmaz0@gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Enable mic-mute LED on HP OmniBook X
Date: Wed,  9 Dec 2026 11:25:58 -0500
Message-ID: <20261209162558.858772-1-derineryilmaz0@gmail.com>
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
index d4646f0..3477420 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8132,7 +8132,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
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

