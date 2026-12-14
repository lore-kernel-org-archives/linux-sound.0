Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286985;
	b=U2gXowR9NOLm5iO0YELa00mVGtRtuqRmown4XH+BJxa3ZnKNHmkhuPrpovhgJqcwBml0
	 xmb/uPJqNPQex9hZQJb41UDih+xtR04SjtC74U8LQTggWG4Bp30OHsbDyX3Zw9s2mMn3m
	 HTLUD+jxQ0UAqXfPC4VD782wBgZ2ZTjJ0mKuWpm3chZH5X36EiJWNsa6W0M9EWXFo/onn
	 qcSihr7ZulGhZ6ne2vtxtyCY18aCygzG6On2tV9t9474hm5T04s49YAcrpFq0eon10OWS
	 qo2iNWunriGeYcXuotgtDWau9rUxtiVNEAXbemZr9XiTaZbnH15JmdOrVz0OiENPyCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286985;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type;
	bh=1vlRR3cECVBu6JGYf0o9VKE8c0oEZi365KRMgp1yrlQ=;
	b=Iy2qrW4943JAVcTJeqqEMEWwYc+Cyx6WYa1fj/NJSFf+CQf8oXRjGzZaXj3dPDopoNCO
	 yylnLsKnPlSJkOJfuFx8nD+S3444rW5UMXsjWKCmCuahwuuCWoYmCkVhZVW37+Z/SfUqg
	 IiRebfzQrwsjIhLT1Xi9FceOLYmrF4aMJlFoxQEHQXpOtqyA8uEgdU1o09mx9/R/0ChxI
	 URA60qjI5B6sZV8R8jXFBHD2+ozLkkaIrj/0vWUbx4sTSdum9Pvz9Wcz0slLxZ9nb3zYi
	 z9MfftCSdZotJuIBFVosDdC/90CXZWKx3ZQ9Jee93OZN1v7LF75vmbcovn2D2WsxLFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=aw3uttnsonffxbou24i6cwefe4.protonmail2 header.b=LqHw6lds;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903F9606A32C
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 22:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 903F9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=aw3uttnsonffxbou24i6cwefe4.protonmail2 header.b=LqHw6lds
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=aw3uttnsonffxbou24i6cwefe4.protonmail2; t=1797286981;
	x=1797546181; bh=1vlRR3cECVBu6JGYf0o9VKE8c0oEZi365KRMgp1yrlQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=LqHw6ldsEBW8SYeRMe2sAphMZZDZG0nxXIBAmL8ltlZvTN8/l9LhmUMfDtxZhDqu6
	 WjuQ3GVo07mpoV+VQGqMIrsq/UbZIExMsI43NKv82rTJspVsfZMH/GP8l2r417QvOa
	 oCxlMCUz6IjQdXUPV+Lw1ULZw/anXWQbtWFZkpJ6+uojtVa9iAvSS2oV1fix/p6Kxz
	 zOszUtUvVX6K1La8fUbgLXryG9cWoUk7gRoonPxp0Hey2ikS8FHAgZiZeezDEPnEvn
	 y9D3BHuIua8W/01u+WYsnYN2GYN10eseo1GJHLigUD10gFWYNWvfNCp1jf3ENBRQvo
	 q4k9F9V+OfZQg==
Date: Mon, 14 Dec 2026 22:22:56 +0000
To: tiwai@suse.com
From: ilobilo <ilobilo0@proton.me>
Cc: perex@perex.cz, linux-sound@vger.kernel.org, ilobilo <ilobilo0@proton.me>
Subject: [PATCH] ALSA: usb-audio: Add quirk flags for JLab JBuds Lux ANC
Message-ID: <20261214222214.256122-1-ilobilo0@proton.me>
Feedback-ID: 131802977:user:proton
X-Pm-Message-ID: e1524b8d5364415703ec32be62e6dccab9b31db2
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha256; boundary="------b4f5897c786530324b455a70eef11d03bfc187cfbeda8a7165a91ea0efceab3b"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------b4f5897c786530324b455a70eef11d03bfc187cfbeda8a7165a91ea0efceab3b
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
From: ilobilo <ilobilo0@proton.me>
To: tiwai@suse.com
Cc: perex@perex.cz,
	linux-sound@vger.kernel.org,
	ilobilo <ilobilo0@proton.me>
Subject: [PATCH] ALSA: usb-audio: Add quirk flags for JLab JBuds Lux ANC
Date: Tue, 15 Dec 2026 02:22:14 +0400
Message-ID: <20261214222214.256122-1-ilobilo0@proton.me>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0

The JLab JBuds Lux ANC (3654:4a55) fails the sample rate query on
connection, which logs the following errors:

  usb 1-5: 1:1: cannot get freq at ep 0x3
  usb 1-5: 1:2: cannot get freq at ep 0x3

The device also produces a short burst of static when the USB
connection is established.

Set QUIRK_FLAG_GET_SAMPLE_RATE to skip the sample rate query, which
removes the errors, and QUIRK_FLAG_IFACE_DELAY to add a delay after
interface setup, which removes the static.

Tested on real hardware by setting the quirk_flags module parameter
of snd-usb-audio to 3654:4a55:get_sample_rate|iface_delay and
reconnecting the device. The errors no longer appear in dmesg and the
static burst is gone.

Signed-off-by: ilobilo <ilobilo0@proton.me>
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index a0976c6c8..af0b18897 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2883,6 +2883,8 @@ static const st
ruct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
 	DEVICE_FLG(0x35d8, 0x011d, /* MOONDROP DAWN PRO2 */
 		   QUIRK_FLAG_DSD_RAW),
+	DEVICE_FLG(0x3654, 0x4a55, /* JLab JBuds Lux ANC */
+		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_IFACE_DELAY),
 	DEVICE_FLG(0x36f9, 0xc009, /* XIBERIA K03S */
 		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
 	DEVICE_FLG(0x3703, 0x2000, /* NUX NAI-24 */
-- 
2.56.1


--------b4f5897c786530324b455a70eef11d03bfc187cfbeda8a7165a91ea0efceab3b
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wqsEARYIAF0FgmsgbD4JED8CDprnZQblNRQAAAAAABwAEHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmdOTpyKDZonheEVvPvq3+1CFiEEnSDb9zuB4Pqk
+Z/bPwIOmudlBuUAAMp2AQDXgl/3/xbZWDuW2CFqtdO+rkQU4FUDgweldrON
2iM7uAEA5uiwU0dZiY+RrML4EeRC4p7s2NgZcHKzZCjt6KUodgo=
=Dbto
-----END PGP SIGNATURE-----


--------b4f5897c786530324b455a70eef11d03bfc187cfbeda8a7165a91ea0efceab3b--

