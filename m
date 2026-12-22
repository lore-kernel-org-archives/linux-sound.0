Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956255;
	b=zu9s/ZNTAk12tJN3qpMcB89V06AfrzLEMPfCN8whJGIGXNda1usukAm4GPk4afs06oK3
	 9kDh7IhyvOMrKSFEVzkw3/pC4eep5E2shXULzuAD6CtqgHcBB8/Fv7zLB6dOTkCW/X91m
	 OxEA6DqbK9imgKhOPA5IzMOSwgmVb54VJH7Wc+CxZ7jjzbc3eaT2ox9GtprJvbsNX3tnT
	 t7ns8p4tJMT1mi0K/gW5nmqa8RONJN0PBf9NQpHv+iAbtQQntIPqOuattbmNQsAcSoUv5
	 8DQ97qWMUmJdGvCjQIZ7VLeHQ9YGsZC+tRY/qeulwKIToOHCyHeaF8rfYmW3HI9ziQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SA2rQ83gOoY0oKlNbL40paxHswwsl4ZOywQmtlQZwAc=;
	b=BPX/i41CCiXqep2K5+2BsN37ZIBE4yKPvah+AsvKbn5zBSlLIzHo2+R2npyGH0ppQV7M
	 DSEspy2iyabzQsxTsgNANruTaQhHontqz0IEJ/kgG/aFLNH2ysp2hxNY8UhsF2c2ftI7k
	 oGmPmTPle3bMv6Zn/VPr3o/WwN2BIQdYGwd5uycAcTjhE/1pCn/7XBEzT+iqSItqLKlml
	 OkVvVg4021TcNtmVl2xBdNPpaaxxAYknKarj0+jSDMr4o4dEwtJax+r3woA5J0VX9pEse
	 Toh4qxVmuFRt+vGkPbnzCb72qO8s5ly2LJyxVk7fGAhk/TyFBT9EWoWgGCn4YbhL94w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQFDjXkS;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AC4606A31A
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 16:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3AC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQFDjXkS
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1280595c88.1
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 08:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956254; x=1798561054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SA2rQ83gOoY0oKlNbL40paxHswwsl4ZOywQmtlQZwAc=;
        b=XQFDjXkSXYtQMdGGN5o6PtND0vaSJBrPMBarAcNLtL6ZsAytsNTIH3bXH8LMVbzi6f
         MdWrXdARFkEPcKu0v8bfbMzFmneFG9WbWMGQnLfCveEP6tljTSkLaM7DXTtBypw4hE8G
         IWGnqj4mCOegJGVkZBS1nR2r5w1feKtyetNLKpyAFe7uhN1eXlQ7L/ngmN7kFVccyuoZ
         o27RYB1uXdWOI9pPrzq7Sxx/BGkIQ8MG/gfN9Mah4cCDhUnrGNcxod6efMpFZeS5X7XQ
         pWn/HN5jwSukUt9adqOSMWEq8Ygfur4Zp4jDjyLBVNvwq1l8r91iHeFFhZQIuY0WPPjX
         0VlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956254; x=1798561054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SA2rQ83gOoY0oKlNbL40paxHswwsl4ZOywQmtlQZwAc=;
        b=sTOj/Od4XYIIsqki+QwH9cWyow/eJFDt781hi7Cj1t8qYcJPykR9b5k0Boz0NIxhnG
         8YnwHfpnpxG5S6uN0aYU1NFsRJg78akMUcOsagHO/rDpOirwNbhV0MNdmtjmlB2vq3Qp
         bXkethIesR77JR8HmEw+9eEYnglt8SfUBViuJab9bLnEyrQXQNmuqpzm4C+y+ObijITN
         fEoN4XO6tcRu2FOw5ICPlfyTxvS8yQYW4PzQ1A0Kz91MgqoNKHeGdytozv+kFQ2lMISE
         e3+Wxvr2mKe1BFCyJV3a/mFV5CdxfdrCUgdPeCxiXJuGTFMcMPt7y+uNa4MZ8JmKomYb
         KTZg==
X-Gm-Message-State: AB4q+uGwvR3xSMlcCoeYgDdkEbfEfG7xkeLyZt6LVguMJduZd2B7JGHs
	Ua14xJy+u01Sv3ul/vtGjUE1Td1iNjBZeevrW63F9VDICoFytOQWhHcY
X-Gm-Gg: AZFdTZcu2X1n/dFbkgKBvA/p99UUWzkW3Pj56DeencpfvsQnhNzqfqwVdHrNkDRa50U
	a5+n5EA9aSLNlpOF8r9dS05/sckN/y7I1eXOn/K89R6+3BEBw/50B/ULBOo63laNMXSZN4O6tmx
	EtK3gVIhRf9s1MweMdGTbEEtoWXLTOOTOEffo9Hb9k6yLH5Yv9l9f3D/FHFoPbzEqn+wBIeG7VQ
	DcIreQObHT/Wyp7+t0arAyJj1JpTR4NCOsHzjID1jRqRo/zjmXrPd3Yj9vi3SPsEqvuPKIJB1/I
	pGAhs1z7oKdm77EukY26mDxjgC1P6Ed8Ncb6iAVOcj8JEyj6XwslZyOT8atlOeKU4em4tVqwfet
	FPOFwIUR1jZZlBCmMxjb5th/aGAvYbdi7uK75pMYPIqEosQnIXaZz+6WL34Zzzuny6IVRo0YvSG
	cXx3d4m8t6OHbgKtpbXvNTkq09T7KYA+/g3k1jITOisrsDy9qwrUkKJ0eYN00tV22j2OyyQ1YT2
	MGoej6m7u7TudSeYikgchhiYufeU2//F7U4rPeBBK78bTi/AiGLwau5+Ndy62vO/wUqVwrD0ajY
	oH5+sZ9/5Ab9UcmoEOi3SUysl1QaR9m3tVUEPlE+Ec6s01GVIKV+ZxI4I7TwBjNG4UxtuVea9w1
	Itw==
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38b27839b8cmr3412163eec.24.1797956253435;
        Tue, 22 Dec 2026 08:17:33 -0800 (PST)
Received: from omen ([2402:a00:152:504f:dc53:4bc6:c949:55f9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm43342454eec.24.2026.12.22.08.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:17:33 -0800 (PST)
From: Megh Rana <meghrana2007@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	Megh Rana <meghrana2007@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Fix speaker mute LED on HP OMEN 16-am0xxx
Date: Tue, 22 Dec 2026 21:47:14 +0530
Message-ID: <20261222161714.4158-1-meghrana2007@gmail.com>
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

The F5 speaker mute LED on the HP OMEN Gaming Laptop 16-am0xxx (DMI
board 8D2F, BIOS F.13, Realtek ALC245, PCI and codec SSID 103c:8d2f,
using sof-audio-pci-intel-mtl) does not light up because no entry in
alc269_fixup_tbl[] matches 103c:8d2f. Fixup lookup falls through to
SND_PCI_QUIRK_VENDOR(0x103c, "HP", ALC269_FIXUP_HP_MUTE_LED), and the
firmware exposes no HP_Mute_LED DMI OEM string, so no mute LED class
device is registered.

Probing vendor node 0x20 COEF 0x0b via hda-verb shows:
- 0x7774 (boot default, bits 3:2 = 01): LED off
- 0x7770 (bits 3:2 = 00): LED off
- 0x7778 (bits 3:2 = 10): LED on

This matches ALC245_FIXUP_HP_MUTE_LED_COEFBIT (idx 0x0b, mask 3 << 2,
on 2 << 2, off 1 << 2, polarity 0), the same quirk used by 103c:8d07
and 103c:8dcd. Add the SSID entry in sorted order.

Tested on an HP OMEN Gaming Laptop 16-am0xxx (board 8D2F, BIOS F.13,
EC 75.54) running 7.4-rc2 (plus the GCC 16 rtd->num_components = 0 fix
from tiwai/sound.git for-linus in sound/soc/soc-core.c): ALC245 picks
the fixup for PCI SSID 103c:8d2f, registers hda::mute with trigger
[audio-mute], attaches Master Playback Switch (numid=10) to
ctl-led/speaker/card1, and the F5 speaker mute LED toggles properly
with mute/unmute.

AI tooling assisted with debugging and drafting the changelog; I
reviewed the change and verified it on the hardware.

Cc: stable@vger.kernel.org
Signed-off-by: Megh Rana <meghrana2007@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index a756e0076..414878a37 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8032,6 +8032,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8d01, "HP ZBook Power 14 G12", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8d07, "HP Victus 15-fb2xxx (MB 8D07)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8d18, "HP EliteStudio 8 AIO", ALC274_FIXUP_HP_AIO_BIND_DACS),
+	SND_PCI_QUIRK(0x103c, 0x8d2f, "HP OMEN Gaming Laptop 16-am0xxx",
+		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8d84, "HP EliteBook X G1i", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8d85, "HP EliteBook 14 G12", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8d86, "HP Elite X360 14 G12", ALC285_FIXUP_HP_GPIO_LED),
-- 
2.56.1
