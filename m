Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946402;
	b=2TrM65M9GrZ8Uf+8yNYF1ovdV+n6dm4WmTl//TvKaAdqHTUOCL7w2H5k3JvRT0kpbXXd
	 PE2X4c44ypsZCqfmfPJP63UitmHFv0vuVkU98Gpbe+2zqZjVx3tr7rR37kL+G9Jpl9c3O
	 e6XXLfvs01tRgcOcEGSVqhSDHA3CJmlE5qbBe6MdGULPPvJq64WHkIMWzEHOUk9Dnxl0W
	 iVCs8z1vic7C3GjWHNPR5WwC3L/2b0BrRERkHr+l7YOX2oSnKZaJzNAmjH2F1JTrAXrTR
	 3LMN8AKPFJzzbiC/Kh1iMOUS9srliQBDwwi891y9cQiumRrSctXd18s2l40O0nhdYOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946402;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:Content-Type;
	bh=u+RerZv3NDaeyZe+HvGigQMBfvrjTGftOilPwHul8Oc=;
	b=dS6yQs4+bMoe8t/o+BQLJVSFkWl6E8uOyx3HtAPl038GycQFd60+Z6+9l6PjgSbpOzRC
	 8l+vU88cWChMsSgN5HjDgTwTbOA/2nY1ivjClJMzHoteCguLB2dyFOtVs4vuzGvDEz2qA
	 udEdCZjSBWB7z05tb5u8stkdtjW8p52+moohDnUeaaAYn3Fr5D/QAIqywxS1s6VshbtwM
	 BuUrkcHtHuc988mvS0yoA8sV1MHmsTJdt4YQ9MQxB0bMSrPo48yd3Br/gHlNao4Qe5UY8
	 uRO42uOaO/SqdvrBL+JpbT4UGqHxSRkgBfsE4g3Ziv1xyTr8cxoKR3Cm+OCIR3n51oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=PtUlGRx+;
	arc=none smtp.remote-ip=170.10.129.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.129.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388C1606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 23:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 388C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=PtUlGRx+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1796946401;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=u+RerZv3NDaeyZe+HvGigQMBfvrjTGftOilPwHul8Oc=;
	b=PtUlGRx+FOZK/dB4+RI6b+5vFa2geEGYWnZVFn3JY3HpvgeDa7nJJY8y0cd5OM71JFOy+g
	gpRcuujV952A7RhBwFOaDUR37eRLIIu/nP98Ad21YxL96qbsbYrn4GMQfpfTHtOJMfZOao
	pJcWr5csFv3IkCg5NxsbKVfqUQHgZqNKmynRYjxc8sTweSbJ183u3XAPjFil0N75GmlC2n
	yNfp0DioLSQxnlk3RXEcQj37letzr+c4s8LzOsUZFJl60ROd5ISOitqxV/RbRq+FvdZ73j
	ir071Tio+47VS3qQy5e/JWMp5F7lpYVP5icFuKzdPUF5qwd1WHTgcKsPAoYmxg==
X-MC-Rep: binary re single
Received: from g8t13017g.inc.hp.com (hpifallback.mail.core.hp.com
 [15.72.64.135]) by relay.mimecast.com with ESMTP with STARTTLS with
 8BITMIME (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-221-dMq4zHwkP-O5clk4s7s_Bg-1; Thu, 10 Dec 2026 23:46:36 +0000
X-MC-Unique: dMq4zHwkP-O5clk4s7s_Bg-1
X-Mimecast-MFC-AGG-ID: dMq4zHwkP-O5clk4s7s_Bg_1796946395
Received: from g7t16459g.inc.hpicorp.net (g7t16459g.inc.hpicorp.net [15.63.18.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits))
	(No client certificate requested)
	by g8t13017g.inc.hp.com (Postfix) with ESMTPS id 5C82B6004D77;
	Thu, 10 Dec 2026 23:46:34 +0000 (UTC)
Received: from HP-1H95300STY (g7a11059g.inc.hpicorp.net [15.63.26.134])
	by g7t16459g.inc.hpicorp.net (Postfix) with ESMTP id CCEF160000A2;
	Thu, 10 Dec 2026 23:46:24 +0000 (UTC)
From: Gagniuc <alexandru.gagniuc@hp.com>
To: alexandru.gagniuc@hp.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org
Cc: sashal@kernel.org,
	gregkh@linuxfoundation.org,
	zhangheng@kylinos.cn,
	wse@tuxedocomputers.com,
	qin.wan@hp.com,
	damien.dagorn29@gmail.com,
	sean@starlabs.systems,
	kailang@realtek.com,
	dnaim@cachyos.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Add micmute LED quirk for HP EliteBook 6 G2a
Date: Thu, 10 Dec 2026 17:46:23 -0600
Message-ID: <20261210234623.708-1-alexandru.gagniuc@hp.com>
X-Mailer: git-send-email 2.56.1.windows.2
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: hLdDbG4RNkWc-NQkQo2E81P2oOo2wAKRupsQweJqCCg_1796946395
X-Mimecast-Originator: hp.com
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=WINDOWS-1252; x-default=true

From: James Fu <james.fu@hp.com>

The HP EliteBook 6 G2a laptops use several subsystem IDs, all of which
require the ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF.

ID's 0x8f14 and 0x8f19 are also used on the SODIMM variants, while
103c:8f9a and 103c:8f9b are used on the LPDDR5 variants.

Add the missing IDs.

CC: stable@vger.kernel.org
Signed-off-by: James Fu <james.fu@hp.com>
Signed-off-by: Qin Wan <qin.wan@hp.com>
Signed-off-by: Alexandru Gagniuc <alexandru.gagniuc@hp.com>
---
 sound/hda/codecs/realtek/alc269.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/a=
lc269.c
index 5c3b383bb618..ca879ffd7ab0 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8169,6 +8169,8 @@ static const struct hda_quirk alc269_fixup_tbl[] =3D =
{
 =09SND_PCI_QUIRK(0x103c, 0x8f07, "HP OmniBook 7 Laptop 14-hg0xxx", ALC287_=
FIXUP_CS35L41_I2C_2_HP_MUTE_LEDS),
 =09SND_PCI_QUIRK(0x103c, 0x8f0c, "HP ZBook X G2i 16W", ALC236_FIXUP_HP_GPI=
O_LED),
 =09SND_PCI_QUIRK(0x103c, 0x8f0e, "HP ZBook X G2i 16W", ALC236_FIXUP_HP_GPI=
O_LED),
+=09SND_PCI_QUIRK(0x103c, 0x8f14, "HP EliteBook 6 G2a 14", ALC236_FIXUP_HP_=
MUTE_LED_MICMUTE_VREF),
+=09SND_PCI_QUIRK(0x103c, 0x8f19, "HP EliteBook 6 G2a 16", ALC236_FIXUP_HP_=
MUTE_LED_MICMUTE_VREF),
 =09SND_PCI_QUIRK(0x103c, 0x8f2d, "HP Auster 14", ALC287_FIXUP_CS35L41_I2C_=
2),
 =09SND_PCI_QUIRK(0x103c, 0x8f2e, "HP Auster 14", ALC287_FIXUP_CS35L41_I2C_=
2),
 =09SND_PCI_QUIRK(0x103c, 0x8f37, "HP EliteBook 6 G2i", ALC236_FIXUP_HP_GPI=
O_LED),
@@ -8185,6 +8187,8 @@ static const struct hda_quirk alc269_fixup_tbl[] =3D =
{
 =09SND_PCI_QUIRK(0x103c, 0x8f7e, "HP Messi", ALC245_FIXUP_HP_TAS2781_I2C_M=
UTE_LED),
 =09SND_PCI_QUIRK(0x103c, 0x8f94, "HP ZBook 8 G2a 14", ALC245_FIXUP_HP_TAS2=
781_I2C_MUTE_LED_INVERTED),
 =09SND_PCI_QUIRK(0x103c, 0x8f95, "HP ZBook 8 G2a 16", ALC245_FIXUP_HP_TAS2=
781_I2C_MUTE_LED_INVERTED),
+=09SND_PCI_QUIRK(0x103c, 0x8f9a, "HP EliteBook 6 G2a 14", ALC236_FIXUP_HP_=
MUTE_LED_MICMUTE_VREF),
+=09SND_PCI_QUIRK(0x103c, 0x8f9b, "HP EliteBook 6 G2a 16", ALC236_FIXUP_HP_=
MUTE_LED_MICMUTE_VREF),
 =09SND_PCI_QUIRK(0x1043, 0x1024, "ASUS Zephyrus G14 2025", ALC285_FIXUP_AS=
US_GA403U_HEADSET_MIC),
 =09SND_PCI_QUIRK(0x1043, 0x1032, "ASUS VivoBook X513EA", ALC256_FIXUP_ASUS=
_MIC_NO_PRESENCE),
 =09SND_PCI_QUIRK(0x1043, 0x1034, "ASUS GU605C", ALC285_FIXUP_ASUS_GU605_SP=
I_SPEAKER2_TO_DAC1),
--=20
2.56.0

