Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655090;
	b=kdTdp+hNeVQTt2airMn+CPaLqz6lcFwkqXMQ2gf8u1QEkOid3fSyQ2HTkN5ngzQWHj8m
	 VBW0udd8aeAuqXPlPaRrmNrhroWkbTarw9aXGVfHEPK//8xAAvKlSpdoR26IoAylBWCQY
	 AdLrtZz4fMYrwC5QJK16UdH4WUnaFhbRFs1j6Vj0gWkT2alP66YPSAL5na5Lekv+woEB4
	 AsV5L6BCTBY2AcWXn1QjzW3SfWI4ilye/DVy+ax/OZffynq2qT4ky9wo5D+mFasWgFc4N
	 HGtv4+gOYW44D14ZKH7isQUycxpUrz3LewqSGIzx907h7WFhJk0h0GyHgaAqxVDJT+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7cFPO1cu3ABTp1f6j18a6HXDxrR7FMX4TktTR2bAIlI=;
	b=yb2unDIxlAEz0UjY8RPiNu0nDttl3MLA/N8i1MG76BFpJFijNyAYrB1Uvidavc/8HyOu
	 Et4wBLseQWP/XYxFV3A1B61noC5xUF/QBybXxzWEc4d2/0aWA6MfLknHIesgRvCHbTENw
	 I7wlTXD40rBBASuoSw0i3BR1kIsIns8HeitDLfuUmbKq1Qq4RZO6pcrXNeHgrnf89XUW0
	 Jmy90kaL/DeGpOaGUgtQ+EmbJamEDJJ3P6SYcXsOq7qFF4QH7G2QR8bsTVM/iTz/EN9R9
	 gGTKm8pTknG9qoUKs8hoQJiPD6dUVSh5CIXcxP/WDuNhK1/68VVpsD8OsXFZ/xD5Jpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xn4f+JN7;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BDB606A32D
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 04:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28BDB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xn4f+JN7
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386d1859e1cso1177985eec.0
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 20:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655089; x=1798259889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7cFPO1cu3ABTp1f6j18a6HXDxrR7FMX4TktTR2bAIlI=;
        b=xn4f+JN7JrCVu4TdzJjjWNxOs0zx0igJ/crKCrYNAajjaUJX+0LMRD0+t/8Gh5gSQ5
         +Pby5oFKrDPhiftdyA6uCQPrO9dAKG1HAjV4lJi3O7ffEQmb5Z6nlkwKk2MCtAUn7PKT
         l2LErdDoE8rjVXOpsaMaBwRprQK3+TaxTRHRwFY1L0PPONeuMCB1XkPlSJxT+PzUFC3N
         b4GZZ7qwdmWQ+V5cJFc3RSZW6PiQMhnfRZaI+zBZJfdWAHNHkl6IrxtjOga0ZE2UW8Dk
         A7L5z/zfUpONQXswGdpJqRHgO2sYIIRq9TLmsnYAAD3/6tGUdeLWF0K/B+iAaxXsdKux
         DbOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655089; x=1798259889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7cFPO1cu3ABTp1f6j18a6HXDxrR7FMX4TktTR2bAIlI=;
        b=NbVBmF0MwtQ/1pfn3/goccpGljlxEcoI8mvjjoD9VXz/jQ2uPJtyAqjmBAPDaRmrq0
         0AT6wz14XoSp2k6+XGQfeVauwLmB+tfLzrCPL3UYvBqRFuJCSzehSiSlka3DvusQAAyv
         uhoktWRQDmYZ5Gffi5UEF8D2GUHFmfVObZTGUH0vjLWiawS6vNp/pMtD0pNttjfI6H2H
         JdhUCDXTKutAXe+gVhP+OB9rUTrZLM1Xso6gN/axzLEksjioIpwd9xboqvpFX0w7Up+e
         VBG983NtuK0G6qk5IZ9Ojr631u9U30Mp+M5w/McTBX1coDdElcPf0LsgG2cfj+gMqOtT
         gbCg==
X-Gm-Message-State: AB4q+uFAkyJNu70gWTJt+kH3uLd+TVPr+VJHyvVuytQ0rZ8agmqUzcnQ
	mmwqByCttm47erX1LTChBlYZ6giRvNpPjrtiffVycYIoHnQQDoJKSEoAVBIUzE7C+a4=
X-Gm-Gg: AZFdTZf12nc8MDpLT5YawFnL6kqVXaqh6HZ/1FPE8Uotukgc3b8etdxaaIauK1sf7QL
	hrI3ynOAX/iycGAeboFUS5ejORwqyb0xfHt6a2uEgGfgUNOSOquDxlMduwnbR0dk2YmquZLQx4I
	G3yOUQK6254yXvZvHVsPjVGLGb6vQwV0hc6ueJgy3NafkYrSYoqJPJQ22K8fCbLCdaNujwwzL89
	YHquacrnNBZu2Y4zIk5nn1nQO8QASrvLE5kGaBvpjUFA5KQdm5x/gh/pWlN/HskUfiyLJVKCX2F
	VyKdUVqsFasaKz++81gpQeEW0NVI4ldmAr1AuS3h9RNWzE+G31eOyFEH4r/ZCP2qXVfT508rHE+
	pFgULzpPqnSFOs9DQTOqIOlcw1jT0okyGmM6DCO17n0DrgwhTHMtvQaxSEPIB/XeqgnjEimRqY1
	nQCMOzd6b3x0pkn6sTd2t6L+4QkPXvgvKixpPHpxuuJzQZZcqEditgoiKtcAnPOjgbTDmLY6vlo
	ftylrDRl7rM+3T+D0626VY8C0bf/HZk0lLk1TAIxZI+IP5NSF8D1gTuH8LPU1sdmOJpVb6O6cze
	ljReEvFpRVQMN69cT6lGxGzwYBythJrvaNhurJeZQk07JTVcul0nn0KNqwq9POnT/P41fWB4FvH
	gImMJeuFBag==
X-Received: by 2002:a05:7300:4794:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38a921e394amr2943904eec.5.1797655089119;
        Fri, 18 Dec 2026 20:38:09 -0800 (PST)
Received: from Anon.bbrouter ([116.73.79.178])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm2318266c88.6.2026.12.18.20.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:08 -0800 (PST)
From: Tech-Fear <ajeet.personal.mail@gmail.com>
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.com,
	perex@perex.cz,
	Tech-Fear <ajeet.personal.mail@gmail.com>
Subject: [PATCH v2] ALSA: hda/realtek: Enable mic mute LED on Acer Aspire A715-51G
Date: Sat, 19 Dec 2026 10:07:54 +0530
Message-ID: <20261219043754.56932-1-ajeet.personal.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218214747.9783-1.ajeet.personal.mail@gmail.com>
References: <20261218214747.9783-1.ajeet.personal.mail@gmail.com>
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

The Acer Aspire A715-51G has a microphone mute LED on Realtek ALC256
GPIO2. The F4 key changes the capture mute state, but the LED stays
dark because this subsystem ID has no LED quirk.

Select ALC256_FIXUP_ACER_HEADSET_MICMUTE_LED for subsystem 1025:1608.
It drives the GPIO2 mic mute LED and chains ALC2XX_FIXUP_HEADSET_MIC,
preserving the Acer ALC256 headset-mic fixup when BIOS leaves pin NID
0x19 unconnected. The tested laptop reports NID 0x19 as 0x411111f0.

On this laptop, driving GPIO2 lights the F4 LED; with the fixup loaded,
the LED follows the capture mute state across F4 presses.

Signed-off-by: Tech-Fear <ajeet.personal.mail@gmail.com>
---
Changelog v2:
- Use the headset-mic chained LED fixup; NID 0x19 is unconnected on the tested laptop.

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2cc76b2..9fcb0ca 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7571,6 +7571,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x159c, "Acer Nitro 5 AN515-58", ALC287_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x1597, "Acer Nitro 5 AN517-55", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x159e, "Acer Nitro 5 AN515-46", ALC2XX_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x1025, 0x1608, "Acer Aspire A715-51G", ALC256_FIXUP_ACER_HEADSET_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x160e, "Acer PT316-51S", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x1616, "Acer Aspire A515-57", ALC256_FIXUP_ACER_COLDBOOT),
 	SND_PCI_QUIRK(0x1025, 0x161f, "Acer S40-54", ALC256_FIXUP_ACER_MIC_NO_PRESENCE),
-- 
2.56.1

