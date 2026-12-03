Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796277788;
	b=BHGB2c/lyOCc5hIfLS2fUCq6/OPNuYXeGKxfnj6v9xs3RUfK9pmXMm+KbikyNp5kaumH
	 x83eerJcCVZywXhkDPqdWxjBEW3oeJ2Pe4b1e0d4eQmWFscETlKM/tJ1M6UvVIepg/PId
	 3M+RNFEeIc0eOZSn2u06AUC+l7lCKTaM9qJYHQbnL8WrKHzqSZ2wFZPgIZla5kLrCnvk7
	 iCnrCif6Au3hCmnHVuE13lRQmBBEhSHE9pe0Xx2XErZSHWVOMbwO4q77gwSavxmVebT9k
	 hKUXo0X66Haba0CgNWbe+167KFzUr8p1rYhrADvOG4WNxFr+JM/G+etkiKNMa4muZDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:MIME-Version:X-Received:Received:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=GVxXt84uMHbD4wVhM6tvkZ7v0Noaw5CbTchS1WK2wZw=;
	b=pbaCw4GRIEmBiL+QDs4Q1nKo/b7yynFIKwj1dFDR9WyQYNBJUXNcfrSb6rlg/qgRsTlk
	 cUkLoDbHfoozb2Rc/6Y6CFpcxAalSw/VMOHLIGlGwGuBStQOn4PU5NggGaPqsQKO5GtR7
	 QeTNFgvyiXiA8IeIKacMBNjTP8E4kKAZYVREjsg0YkDnNx/nXC/MWN7jh0fikFaZBOekK
	 NdFbTS4ADi+UNnMMfibi88trC1e2djuRmclqeQwrzY4Tz7BAEDJU9jSiH70TK/rZnu3j0
	 YRXnj77JvdRA9ihG+1CuIDEc3IS7eWD/z3239hJe9S0zpl7hj7iC0FqcfZbl0zizAHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WA/9Gg5E";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C15E606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 06:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C15E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WA/9Gg5E
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4932b13c4ccso7868653fac.3
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 22:03:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796277787; cv=none;
        d=google.com; s=arc-20260327;
        b=fPddr7I+rAvDVJh5VSAQ2jPlYj6nqdxs48OeUohVpJ+/XbL9uuLqqJ+i/IkSKRK2r6
         xYlOboEETnMY1M45HOZdj7dG6brje/YdyGEVIVJh7rfNVMd6Z6JL13BY22DUc4FZxL+c
         8n0V4xnm9TiVPHb5eZI/+derjUnH9KP3+/fbMXoBsYwOSd9TCEYi88d0leHuhmlbHVzF
         Ok5s1+L14yZvY3GJUzSIBUfuBAsP69V8ZDcw69fkSH6hN45SU6Gka/fhrN0+IooPZC56
         Swd97l5vV6iNTl1cx4HsKyJWal+gpsx8q4BifYu8Lcxif6kZ1EOxmJFJ9oLAhKdDEdPp
         Nvuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=GVxXt84uMHbD4wVhM6tvkZ7v0Noaw5CbTchS1WK2wZw=;
        fh=9iOrBETMWGL/mS6CRCmk1f9/PF7HqBBr0G719ecP9yA=;
        b=FJ6vPyjFWAJ4fc8iY8N6/lLs0I3z7V8Ywir0S9LwHg9iJpY5DBwOV2cSgV7cQ/h+8k
         5zj0oTeQ19eAPAwLkZS8C4NEVgCcTTr/eXljrdxcOCWd8ldqCRjySygg4sERqlZzsfoH
         HyAWRdhELT8eO+2j7GHMa45q2GhtWCGUq3/QtZMRxoBn2luBC4X4c8NQrooe2BZ5Uckw
         xdD1XBJIO99FImgt6wFSR35ekYwZwjTHy5ER4kRS6qgEeMA+/thegsLF2MlR/pMqe14Z
         YiwjVgJMm9EhW4WOIxO31bgNfjk4GXjOoeC1okpgam6v5cG6eyF5b1V/dmUxJ/vcU6Mu
         QBWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796277787; x=1796882587; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GVxXt84uMHbD4wVhM6tvkZ7v0Noaw5CbTchS1WK2wZw=;
        b=WA/9Gg5EktgU/1x6sWqU6GCtnKiRFEnwaTBDvEql8fF6v/TIaXjRRXAIPeWFeYwY+0
         LBLYrDHUhyMEXh23fNio0sOC6asLwiX5wEyyKwMXPvBHvVL3FqgLw6HPh1JDpVVENets
         JSHwkCUmrWkc0LOWNkQM0lRl55kS0pOT/UhFxGe3C2l4dA4ZxmVbFjjvoiRoi9d0yisq
         oEWBft5LJoD5QndFF2ZwZyaUECY/kjB2o3GIXhs/N+3+KMjUFcb089Kso25NiuWpdpbD
         DnJcK4bJwMUGuGO/hVKQU2pmExRvH29/eMzkU0KUEsBntPIFlD1ymYYE+SIsFscSEmrA
         SryQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796277787; x=1796882587;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GVxXt84uMHbD4wVhM6tvkZ7v0Noaw5CbTchS1WK2wZw=;
        b=ClgOxS2TbPzXnEyEbox7j/EQdtuQ/nbr7+tRP5PV/V4qrpxp0tfV/iHWzQlDSkX3KW
         YoAOc/jDlKE/ylrXIPLRN3mIl3SreYGM4sYBRx9a/LqYYnbiBfSg8vt5UfpsvHOtltU5
         7qQM/bD491rGoptQrN6/0hpLIdIl+bxiaYaItJ1dqh6M9ZCs8AIVTaEONou71ySKb5gN
         ijJ1N59/4VRlKWm86po+ebyFtgkz9+hMuYW5oI5dz0W3v3pP4gbBITy7zzj1q83TZmpt
         7qX+N1ugl3eEqrB4fmDjtLCSNJn5y62ZvfFzG0+/cUi+5HarMo+KVAKSPiFDXHBJ7r7I
         5brw==
X-Gm-Message-State: APuU4Z+8suNvDfyZYRdtDFxeiaz8nRXpJZ1jT272mMPkRLkXanTg9ptS
	/hr9lajlrY9faIWuSNEFkSK6lGcXDEKlgNeQkrRiOlT+Pe8MY2bGS/l1Su1zpeNe+a25VKA0DRD
	20IyJwV1XUYTMJgb1T/0JE/zATyRtodGVLg==
X-Gm-Gg: AZFdTZdCDV71rcNPjj4yNlPYi7PZIYdpMuUrh1bDmVSz+txkPAuSbqTwwpW7JPfpqAa
	VNcoJBxzG7dy5fPFXJgPtGjv5oXD4cVSjI1jSJsgYuW5bjxz1IG7DHtTtB386IFRr1Ip6DrI24t
	MbvyWW+ViepYRloFuAUhcykkM5y72itKNWVeC6/fmLJwOOPSqOSd9+Mz9b+IqA2RglEltMS46z6
	mzYmI6QD7+DPXZDeAmhihmEu32Tj4d+XeX55J3sh9DogGjn9pYK6v7/fSh186dVBrRXVlhHeeUV
	jns+OENs7VfrVCLCRVnIHYTHZFvOkYpYPsmai3fgh6C8lQ9YJlD0BIfMtwPKwAgvIUbr1WG/e2T
	3YunqbiVFXwpgDJl5c7XtFDqrlRWpFioJX9AYl5/PHEjX0gOZm9/f9Bw3Zf2kh25CDOUVQuR0E9
	AcNKV/PQJIaZR5glv9YBZt1ommz3bkeMYhnyT8MEAyRg==
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6870:d14d:b0:4c5:9caa:8286 with SMTP id
 586e51a60fabf-4c59cc96ad4mr31676967fac.48.1796277787017; Wed, 02 Dec 2026
 22:03:07 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 22:03:06 -0800
From: Ezra Khuzadi <ezrakhuzadi@gmail.com>
Date: Wed, 2 Dec 2026 22:03:06 -0800
X-Gm-Features: Aa3M54rD_YTHorZxadyh5ninQKsMuRsSpw4-NXZZbn0b8yG74aWR7g3hCodG8Kg
Message-ID: <CAAi7oK5ufiZdnojEoSXNL4JyMgz0LsbCbqxXFirrywzEqSoHoA@mail.gmail.com>
Subject: [PATCH v2] ALSA: hda/realtek: Add quirk for HP Spectre x360 15-eb0xxx
To: linux-sound@vger.kernel.org
Cc: stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add subsystem ID 0x86e5 for HP Spectre x360 15-eb0xxx so that
ALC285_FIXUP_HP_SPECTRE_X360_EB1 (GPIO amp-enable, mic-mute LED and
pinconfigs) is applied.

Tested on HP Spectre x360 15-eb0043dx (Realtek ALC285, SSID 103c:86e5).

Changes in v2:
- Resubmit to linux-sound@vger.kernel.org (v1 was incorrectly sent
  to linux-kernel@vger.kernel.org)
- Rebase onto current mainline (7.4.0-rc5, HEAD d06ce6f1eb5ee):
  the quirk table has moved from sound/pci/hda/patch_realtek.c to
  sound/hda/codecs/realtek/alc269.c
- Fix tabs/whitespace (single leading tab, as in the surrounding
  entries) and verify the patch applies cleanly before sending

Signed-off-by: Ezra Khuzadi <ekhuzadi@uci.edu>
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c
b/sound/hda/codecs/realtek/alc269.c
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7808,6 +7808,7 @@ static const struct snd_pci_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x86c7, "HP Envy AiO 32", ALC274_FIXUP_HP_ENVY_GPIO),
 	SND_PCI_QUIRK(0x103c, 0x86c8, "HP Laptop 14s-dr1xxx",
ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x86e2, "HP Pavilion 15-cs3xxx",
ALC269_FIXUP_HP_MUTE_LED_MIC3),
+	SND_PCI_QUIRK(0x103c, 0x86e5, "HP Spectre x360 15-eb0xxx",
ALC285_FIXUP_HP_SPECTRE_X360_EB1),
 	SND_PCI_QUIRK(0x103c, 0x86e7, "HP Spectre x360 15-eb0xxx",
ALC285_FIXUP_HP_SPECTRE_X360_EB1),
 	SND_PCI_QUIRK(0x103c, 0x863e, "HP Spectre x360 15-df1xxx",
ALC285_FIXUP_HP_SPECTRE_X360_DF1),
 	SND_PCI_QUIRK(0x103c, 0x86e8, "HP Spectre x360 15-eb0xxx",
ALC285_FIXUP_HP_SPECTRE_X360_EB1),
-- 
2.47.0
