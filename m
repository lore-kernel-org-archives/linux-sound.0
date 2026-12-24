Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131538;
	b=gwBpFODVp0/vtYZfyAkwPPH/oieY66Wdis6hogk40+nwzhfqb+D52ChD+vSJLihF9Z6/
	 XUeWhevdX9xFcbDdq6+07hmWeJt04gQJi+xz+QWckI9g62ufd04RvHoASIb+79nprclie
	 YIp/dY/9AAOxyVAYATnDoFg7zaKJHeti3Tgeet8kMrOXkFrfslUh+KjmFFPSDLpj63JNl
	 fxx49tgrMHGjmcbNUrh/Se+rb4j7BamIOR2fONuy6fXl+iV87Ti//bdQkwDhhVTmlsvb0
	 rXKqhK70L0uG4zFViynHeac8Gv/+LY/5ZjgcCspw6r4l8IKqJoHl1AOG84eDtM+pJlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w9KXf/znwHxswI1gMHir+qIQjBgqo7xqeauYHACWtiY=;
	b=uI2U8uTfAqGWSvwB7gNKideblmUn1wwryER/SC7gjpEI1r+JLuANeNQJSP0TsVkrUaDj
	 U+4QqVeVFQGH5SiA+v3Ntw8X+qVaO15NtKw75rZuf8URtwe1mpy+z3JKqg8TQupfUK14A
	 peXM3Hv8SGr7NdrEfqjN3vF0CYz7/Tt7i61C913DuxvHxQPlhvv0euGElh+rKYPJtjSfJ
	 X7KX6S+luYoRJ3Zy4XkRCbJVyJSjy3O7+ztmjyk7rZ91OZ+l8uB7ppCWxytOAe62SPidi
	 UvVa8zJ4fP7a7txjNVFXNOcbw4/CorpdL48aZfnnqPmYRmads6p5A4jauyBDgjad3cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnNXNii4;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81A2606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 16:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnNXNii4
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so23826925e9.2
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 08:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131536; x=1798736336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w9KXf/znwHxswI1gMHir+qIQjBgqo7xqeauYHACWtiY=;
        b=GnNXNii4AmBXZ2k/wfVcJX+PVsjIuZXfq3YkPHelZc8qLH7lhyT1QvxPZsh/CnSnSp
         t5gls0uYcnuNe2c6wAZbmsGIM1Tt72i3VYJ2bQWa3leFzTilOinOzBdO6TbMICJeWey6
         JZU3a3i7LXRvXvVyLJUcTO97l8RcWtSCV6i0o2WgOOHcWgamg9LKZpMy8XegTCzaIWKm
         C7LGeAKwxznvlqu3d3FZ7I/4AIyehsiG7NJK68zk9roT9HiM3gfqIRQBq6jUkp4dBzSY
         YXBYNAETuftlVR6wQi7+luZcqRXBdC0UQ8iLiMt/71dEFxvdkQ6uV1B1vnh1GAQaHENT
         SiwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131536; x=1798736336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9KXf/znwHxswI1gMHir+qIQjBgqo7xqeauYHACWtiY=;
        b=SjWJscBay7r92N5hgC87jbHVpJYbxo6YwTq9hXrKxhBcb6WbhHO02m4y39FMgu0svX
         XChGxyC7aw+Oh3YlRdMie0TPgguA4nBNo40MhPX403eY5P6sSC+iW0AgHAHpFtme3K57
         54yieG4mUFdriXFKh3mKQA27Hf7USmQfLMT2eFgLWUX+FHZCPx+YyJnbFIybjVhK59lr
         gA/kMZM8nQyj+yPk9n4r9TVRU1r5eHWX9VVhfG9XhP1U/TWgYIgWpbuNlY+EhwXOEii4
         0yibc/PgOXG8+RpUWKIehLii8B16blMVBWo44qRorvaAphxe5JNeN09kq2YHzD1s5g3V
         s7Tw==
X-Gm-Message-State: AB4q+uFlpLTGg0RiEPfKo8EK96Tl7N4R55vCzqHtcd9ZX7xMo0vLLra7
	azEHkE59TfPrGe3B1apcH7VeOTX+2wZSLWbbFW/LtdGWcewzkXJHrfVD
X-Gm-Gg: AZFdTZeO/kQtMmuB+YLywj0ST3y+AcW2LpQxq64d9puSvKU1NdpLnBA4np1AvFr7Ap2
	JV2VdDI+1uXThaGXoIg3BEm6gL5ZMl+Df8gBjbQ7V+O5X6vBxpM8YlDaLgK4HIVGC2V0XSdpbpK
	UzjjpT/gaNR8GDsyfGNuDmapuURc33FZ5yt7ijlPbb08/R9P1vYAzN6J56zPTSRwAT4VSG4ChGr
	gGhOkGtGARVA1PLMTQCOPWBQWTjZDse3IJVSC6tpXv8Bakbz3e6EsWz6F4fDgyKzAX8ouz47kIm
	CY/qBB/dRRf0Xorytk0TpQ1tM8j4ZAyilNQ6iHkIaRnRK8VOglEuwPlqcNOOJ6KDb6rXkjFc/Ql
	Km5MWOefmk9X0FWamQwPjIMNzDQER+MsCW152F5Co3Kfx567/ZXU/KruWHof/XzktkwW33TO+mk
	F/Q1P3gvBY/yjQRUZW5RMnT6dOeCLO8LjZNPa+zBdKJSp9tpnJiI2ywH8x290t9iTEE+TWVPVUO
	+ssCpYnD0AgQSsDCupPPAXS6Bzen58SglQGzSzKhttRnILz9+3UzW4g1BlrtfK1nj1lrRNUo0zA
	Tk1eNMebovXeAtLO06QWPy1W1RkckCKZJbG08hptyX39liXI2FlCThAX47oRiSQNlrzCUA==
X-Received: by 2002:a05:600d:82d1:b0:4bd:bcf1:8f7f with SMTP id 5b1f17b1804b1-4bdcf8d60cbmr163653165e9.19.1798131536097;
        Thu, 24 Dec 2026 08:58:56 -0800 (PST)
Received: from cachyos-x8664 ([62.217.142.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm570537175e9.8.2026.12.24.08.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:58:55 -0800 (PST)
From: Javid Guluzada <cavid.quluzada.corp@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	Javid Guluzada <cavid.quluzada.corp@gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Add mute LED quirk for HP Laptop 15-da0xxx
Date: Thu, 24 Dec 2026 20:58:32 +0400
Message-ID: <20261224165832.74126-1-cavid.quluzada.corp@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The mute LED on the HP Laptop 15-da0xxx (PCI SSID 103c:84a7, ALC236)
never lights up. The machine has no quirk entry, so it falls back to the
HP vendor-wide ALC269_FIXUP_HP_MUTE_LED, which looks for a
"HP_Mute_LED_%d_%x" OEM string. The BIOS provides "HP_Mute_LED_P_G"
instead, so no LED is registered.

Toggling the pin VREF with hda-verb shows that the LED is wired to pin
0x1a. ALC269_FIXUP_HP_LINE1_MIC1_LED already drives a mute LED on that
pin, and is used for the HP 250 G7 (103c:84a6). Use it here as well.

Tested on the affected machine with 7.3.9: the LED follows the Master
playback switch.

Assisted-by: LLM
Signed-off-by: Javid Guluzada <cavid.quluzada.corp@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8026,6 +8026,7 @@
 	HDA_CODEC_QUIRK(0x103c, 0x8486, "HP Pavilion x360", ALC295_FIXUP_HP_PAVILION_X360),
 	SND_PCI_QUIRK(0x103c, 0x8497, "HP Envy x360", ALC269_FIXUP_HP_MUTE_LED_MIC3),
 	SND_PCI_QUIRK(0x103c, 0x84a6, "HP 250 G7 Notebook PC", ALC269_FIXUP_HP_LINE1_MIC1_LED),
+	SND_PCI_QUIRK(0x103c, 0x84a7, "HP Laptop 15-da0xxx", ALC269_FIXUP_HP_LINE1_MIC1_LED),
 	SND_PCI_QUIRK(0x103c, 0x84ae, "HP 15-db0403ng", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x84da, "HP OMEN dc0019-ur", ALC295_FIXUP_HP_OMEN),
 	SND_PCI_QUIRK(0x103c, 0x84e7, "HP Pavilion 15", ALC269_FIXUP_HP_MUTE_LED_MIC3),
-- 
2.0
