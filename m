Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429233;
	b=bgfdhF6QA0JUYx2FGcmKEL68W4kTC2WEfnXlVApCIpTa3AQFzT44g8pzACZnL+cs3rEI
	 Q01gXcxDzAOpxHUcc41rpIk4rT2RQJUUu61v/YCe52hBKAn2ILzwF258rAUGiRNBMY8Hx
	 liF8EIwujOs5BQaONBkiq+WPV9rPZtsfiI9jEJ/p5E3awZzbZzS+bZEQMURcjee8jJHJq
	 B+bhnvN40M6C7OL+k6BiWhoVeWXqJFQ/yUELS5fi9v/bAsTYrbKOIDU9OMk8koUAzBiRJ
	 X9sARDuN0RUSfTfA02rfKmsewBIfTouSkRzUnJwsaCqD63pBgQGQCaTBqYKEsj1xV2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429233;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mvpGB4i+fbjqsAwvrKTx3GvuQQCc8ZOGqoK2J3F/ve0=;
	b=yHVotr1h2fMpzudn37+YIT3EGF1gzdBodfDL+BOymBMV116LIsC6M8Ohmi6x+l6pLBQu
	 1SHZ/HSDM/ER8RK2FuEfeauJCIjUPH341uCNAgskNcciL2YC61S5jxHzUwEmAQ1I0X7aa
	 8cUs++2Bd8LHhSgwHQHJwt3RDxyzRyXStrJHby0wfOqsrtVGb8NfPA1t4qEpG0n54pqnC
	 AP/dEn9zQZ3bX2WYnhON6QnrkcDgNWmdSDVzUyZO6TlQx8psAMXjOKRDdAKhuHrtbZVW9
	 QENGO7Xok87nMrN6JTpjR2PEZrWawHX+XO/kgiVjP42k/s1SlIIhGX1Psgbowf8h0Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Rkl+ivMI;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD95606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 13:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Rkl+ivMI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429231; x=1797688431;
	bh=mvpGB4i+fbjqsAwvrKTx3GvuQQCc8ZOGqoK2J3F/ve0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Rkl+ivMIKhdVMgjCpRC2kkpJandAYb9nrXgTTkkCyFUvuBQcUiYfa5STEU4G6te9T
	 5l+0YZJ/YFEOgQgdQJ4cpeY+Q3Z7XZA8e1si+v9Md3Thh3Dqt0puMc1TiNBnDG/E91
	 xvD9yBESq4M9TNFjxhvJs+YwzJvlXlBlYQTdR55kjqpMThXyu9L7L6SXS9QR1ibY+d
	 GvfEpvLn3QfDEb+oSm0Os/2LFfebeAyoneziFDnrWqRGaKyvcm1yNbNrWD7OsQIMSz
	 jNZyt+dzdVcN+x11XfP+OURayKrkm6z7PkoDNod1ujOV1EQ0XIdRgSeutwkLEQylTa
	 S3g+AVjZvRuXg==
Date: Wed, 16 Dec 2026 13:53:46 +0000
To: Jaroslav Kysela <perex@perex.cz>
From: Minwoo Choi <binast.c@proton.me>
Cc: Takashi Iwai <tiwai@suse.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
Subject: [PATCH] ALSA: ice1724: Run chip_exit before managed card teardown
Message-ID: <URYHcr5zxZEe28ufsCJUzi8k5h_YcuVOt5J5lavlIpBouCemML4CwFdWS7MJQyHwxN-WFyi-wuE2mQWjCBj2-rw9LGBClAQv-2wcihblXdw=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: c05d3f25e626ff9b9767754de8463034b018d22d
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

The device-managed conversion removed the PCI remove callback that ran
chip_exit(), but did not replace it. PSC724 uses that callback to cancel
self-rearming headphone-jack work, so the work can outlive the card.

Register chip_exit() as a device-managed action after a successful
chip_init(). The action runs before the managed sound card is freed on
probe failure or device removal. Let devres own the card on probe errors
as well, instead of freeing it with a scope cleanup before the action.

An x86_64 QEMU KUnit test forced a probe error after chip_init(). The
chip_exit callback count changed from zero to one on devres release.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 272d6efa0b43 ("ALSA: ice1724: Allocate resources with device-managed=
 APIs")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/pci/ice1712/ice1724.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/sound/pci/ice1712/ice1724.c b/sound/pci/ice1712/ice1724.c
index d4ed7050c533ae9bac8f987b9d000af2b0b4cfec..79b62d83982c76789fa03f557a3=
b85613f7e603f 100644
--- a/sound/pci/ice1712/ice1724.c
+++ b/sound/pci/ice1712/ice1724.c
@@ -2514,6 +2514,12 @@ static int snd_vt1724_create(struct snd_card *card,
 =09return 0;
 }
=20
+static void snd_vt1724_chip_exit(void *data)
+{
+=09struct snd_ice1712 *ice =3D data;
+
+=09ice->card_info->chip_exit(ice);
+}
=20
 /*
  *
@@ -2525,7 +2531,7 @@ static int snd_vt1724_probe(struct pci_dev *pci,
 =09=09=09    const struct pci_device_id *pci_id)
 {
 =09static int dev;
-=09struct snd_card *card __free(snd_card_free) =3D NULL;
+=09struct snd_card *card;
 =09struct snd_ice1712 *ice;
 =09int pcm_dev =3D 0, err;
 =09const struct snd_ice1712_card_info *c;
@@ -2562,6 +2568,12 @@ static int snd_vt1724_probe(struct pci_dev *pci,
 =09=09=09err =3D c->chip_init(ice);
 =09=09=09if (err < 0)
 =09=09=09=09return err;
+=09=09=09if (c->chip_exit) {
+=09=09=09=09err =3D devm_add_action_or_reset(&pci->dev,
+=09=09=09=09=09=09       snd_vt1724_chip_exit, ice);
+=09=09=09=09if (err)
+=09=09=09=09=09return err;
+=09=09=09}
 =09=09}
 =09}
=20
@@ -2660,7 +2672,6 @@ static int snd_vt1724_probe(struct pci_dev *pci,
 =09if (err < 0)
 =09=09return err;
 =09pci_set_drvdata(pci, card);
-=09card =3D NULL; /* probe succeeded, don't release as error */
 =09dev++;
 =09return 0;
 }

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


