Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639014;
	b=XVV8CNkYw1zkkFeESwa0H2XaHXlOujKYSa7KO10ta0xUGtsa7CToLNieRvlX9SoS7TYH
	 apeAqUbBM5Z9lxT3y13soMw1wU0ZHEYSWui31ZPwsRMwBj03T7v9EgZ6ivWdN5HJhdNfx
	 h1Jw9HWyCvjfV4z70EMj7v2w11ralzx/0PTdY51zxO0S16noSS/I/Gda9/lhOoKd5m4HF
	 29S7CaeRB32nT27HHxPoqUrGNCmLt03ubeE/B3ZRXZgMTrrqocahgu0NXdSaboC3NMtfz
	 Xem2XTwFgboDdSoj4hU6TfFEIs2R3HWy0WuEqMjnlvh9+2N4diNii5kbcIK/pDRzUzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639014;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u7Ncjj0IyuwWqV+3UR5zlQfUt4sUMBon/2fBHGyEsoA=;
	b=P4e7rnTJSSDJg/0daAIEqg8BqyhMdlFQFrh4KacseNnnzweyd6vzuNRjqFbEaliJj9CM
	 rUcusJeC4xdg199+bcxL5EWYM2u11M+71c1faSYay/FdFKHoKF8oP/8ZcbsLTLZ024AIw
	 zdsb7lDCfSN6WmXlflFKh9MTfXE+Cj/LSWooEggNBr5PKEZG6qbJcTHytP1aqGY80ObkS
	 aExP8Tz+r04pz1GyiAQb8TcHvmdp9uoLq04vCCIEwnCU/25JQ2KrUxqmnxK/+Y6CkJ9uY
	 iPurWuVItnrDGAN1Z14qocz2sVy5IuV0QnzV6GQH0KLYzhOirJqysM83v/WD8KBepNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=EP2B5GlW;
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F156C606A335
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 13:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F156C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=EP2B5GlW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798639012; x=1798898212;
	bh=u7Ncjj0IyuwWqV+3UR5zlQfUt4sUMBon/2fBHGyEsoA=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=EP2B5GlWj1N5/6Nt4nEEFvi2bnFX+vxJ/Kar2t56G6wH8jC5SkI7UGHLWEQUZO3B6
	 /Cj3TMMjCl6sxjwZm1uuhO1s+5Lp/UFQHVenInRTttV7LwAOVj8uHJmCP+VAbAt2ey
	 Av4kPaefR0/3yz8qdgvWS63vz2My1tSb1qvI0Ie2yWkMuiPswWK1/hbWkWDmOa9q00
	 ySViqawBPPetOTZ0/WvuWwFW7sB+cVAfGA6nSbpB4llvF70/4r4Cvcm/AovbjlX3HR
	 k1YYXCk/9Gyc1l+GO/vpbxXxglTZ72emsg3cugRQ8DlvLI84EclLYRtyJlYCumTSDA
	 PaMT4JqT34WRg==
Date: Wed, 30 Dec 2026 13:56:48 +0000
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
From: Victor Gustavo <victor.gustavo.c@proton.me>
Cc: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, Victor Gustavo <victor.gustavo.c@proton.me>
Subject: [PATCH] ALSA: hda/realtek: Add mute LED quirk for HP 256R G9
Message-ID: <20261230135620.81040-1-victor.gustavo.c@proton.me>
Feedback-ID: 114731482:user:proton
X-Pm-Message-ID: c0aeb3a7cfaa80fff7211505a454f8520eddacf8
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The HP 256R 15.6 inch G9 Notebook PC (PCI SSID 103c:8cce, Realtek ALC236
codec SSID 103c:8d67) has a speaker mute LED on the F6 key controlled
via VREF on pin 0x1a, and does not have a mic-mute LED.

Add alc269_fixup_hp_mute_led_line1() using
alc269_fixup_hp_mute_led_micx() with pin 0x1a only (avoiding the
unused mic-mute LED on pin 0x18 registered by
ALC269_FIXUP_HP_LINE1_MIC1_LED) and map codec SSID 103c:8d67 to it.

Signed-off-by: Victor Gustavo <victor.gustavo.c@proton.me>
---
 sound/hda/codecs/realtek/alc269.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/a=
lc269.c
index 4914343e..ea031178 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -1375,6 +1375,12 @@ static void alc269_fixup_hp_mute_led_mic3(struct hda=
_codec *codec,
 =09alc269_fixup_hp_mute_led_micx(codec, fix, action, 0x1b);
 }
=20
+static void alc269_fixup_hp_mute_led_line1(struct hda_codec *codec,
+=09=09=09=09const struct hda_fixup *fix, int action)
+{
+=09alc269_fixup_hp_mute_led_micx(codec, fix, action, 0x1a);
+}
+
 static void alc236_fixup_hp_gpio_led(struct hda_codec *codec,
 =09=09=09=09const struct hda_fixup *fix, int action)
 {
@@ -4425,6 +4431,7 @@ enum {
 =09ALC269_FIXUP_HP_MUTE_LED_MIC1,
 =09ALC269_FIXUP_HP_MUTE_LED_MIC2,
 =09ALC269_FIXUP_HP_MUTE_LED_MIC3,
+=09ALC269_FIXUP_HP_MUTE_LED_LINE1,
 =09ALC269_FIXUP_HP_GPIO_LED,
 =09ALC269_FIXUP_HP_GPIO_MIC1_LED,
 =09ALC269_FIXUP_HP_LINE1_MIC1_LED,
@@ -5150,6 +5157,10 @@ static const struct hda_fixup alc269_fixups[] =3D {
 =09=09.chained =3D true,
 =09=09.chain_id =3D ALC295_FIXUP_HP_AUTO_MUTE
 =09},
+=09[ALC269_FIXUP_HP_MUTE_LED_LINE1] =3D {
+=09=09.type =3D HDA_FIXUP_FUNC,
+=09=09.v.func =3D alc269_fixup_hp_mute_led_line1,
+=09},
 =09[ALC269_FIXUP_HP_GPIO_LED] =3D {
 =09=09.type =3D HDA_FIXUP_FUNC,
 =09=09.v.func =3D alc269_fixup_hp_gpio_led,
@@ -8334,6 +8345,7 @@ static const struct hda_quirk alc269_fixup_tbl[] =3D =
{
 =09SND_PCI_QUIRK(0x103c, 0x8d01, "HP ZBook Power 14 G12", ALC285_FIXUP_HP_=
GPIO_LED),
 =09SND_PCI_QUIRK(0x103c, 0x8d07, "HP Victus 15-fb2xxx (MB 8D07)", ALC245_F=
IXUP_HP_MUTE_LED_COEFBIT),
 =09SND_PCI_QUIRK(0x103c, 0x8d18, "HP EliteStudio 8 AIO", ALC274_FIXUP_HP_A=
IO_BIND_DACS),
+=09HDA_CODEC_QUIRK(0x103c, 0x8d67, "HP 256R 15.6 inch G9 Notebook PC", ALC=
269_FIXUP_HP_MUTE_LED_LINE1),
 =09SND_PCI_QUIRK(0x103c, 0x8d84, "HP EliteBook X G1i", ALC285_FIXUP_HP_GPI=
O_LED),
 =09SND_PCI_QUIRK(0x103c, 0x8d85, "HP EliteBook 14 G12", ALC285_FIXUP_HP_GP=
IO_LED),
 =09SND_PCI_QUIRK(0x103c, 0x8d86, "HP Elite X360 14 G12", ALC285_FIXUP_HP_G=
PIO_LED),
--=20
2.47.3


