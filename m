Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429583;
	b=MKggrdRRZ7jCH+eDvhmJ/jdmgr4EB4vzgc3Sw84TYvaPI7rQQtkIRAveH8bRL6e12Oxw
	 voWrz9udBjJ4kUG+3DNMyndYbXHxA0+59cjckHh7JTvaUuQANGU0XDn5COc4yE9xFJRrg
	 TgVP3KF6BF0KvW0x5aNar/mIT1f0uUnJS2ttjLpf/IohpzbqAbysMYYm+FqsGMYnp1YrL
	 H1x38ZAZXDhDh6XJSUgfixZDqQm97bHmKFMQVdkoLtU+Jg3bb5IxXauz8gq0dTiayRjj8
	 cL/XUDgBF24O+JzjPllVh4wRTADtRla/jhrBO2f9hG6/huGd3wjSom7JBFa5S+hyQwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429583;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=htyF15c5/zCcs6Ak/USIfUUUzdr9IUfZjufViDtgvQ4=;
	b=oS146mlUAdELVCEL3yo0NZVbZ5Xq7ad0lum0azA4KzhAKpDOtOcnkD8kn8oLypr0PJdM
	 jKqA/E1GPV2JEF6Ogo7JXwkpPsbR/nz/0n8gjG2rXYujHw5CQ7W5CIxnm9pxgzbV4Lpva
	 kUloL58p9lYTpwiSOb5rYiZItkE918IaqfpckroqytsyhSaM8PTobIFQI81YfvnWbAkfp
	 fixbJEWqu6RDvvniqGOVPkjDFn75aUH8xUYAPu9w5dpTn453M8GuDJ+xGERzjYuGasOuP
	 DgB89XsjyuGkMU/yVOmgrhe2sroLekhGs+QOC4whZOD3eVZCyRePAPbsLxwuJ0uYwPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=qcRgqIfS;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A5A606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 13:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=qcRgqIfS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429580; x=1797688780;
	bh=htyF15c5/zCcs6Ak/USIfUUUzdr9IUfZjufViDtgvQ4=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=qcRgqIfSF9CYLW6ROhirMSgjTAZ1MPf6K5ENJskSNzj5dJB1QSnRM852vJuihFzaC
	 e4aOGSAsj0R9WgLZKIcQWl6bvcjirCixxsqYTYZ4664AsT5hwGgpbG5IQ/0K3kSFvr
	 V4L3dWz6DjabFeh/rZGVnKXIyUj6IqTMXbaAXQlaiDAjvsdyywD/I5kSNN8HP8vfKP
	 EYyEsYzJp/TKWIsr2g7LqACAjus7tLew1iI4S21YotvuGDUNsMcCseaEi1InZoAZ50
	 oaJA08KHlbI130qoWthkiWu/JaXZ4TXl0vE5yUQpqSa3ZhqtY8bDw3XY4399BZEKnW
	 4Ufd1t9SS3QMQ==
Date: Wed, 16 Dec 2026 13:59:34 +0000
To: Support Opensource <support.opensource@diasemi.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, David Rau <David.Rau.opensource@dm.renesas.com>
Subject: [PATCH] ASoC: da7219: Destroy AAD workqueue if IRQ request fails
Message-ID: <PyThFTJmrD1W5tYx4mtUX4-AU5ZbIPWE2pfPz_Cq3cSo9IvutKz-NEgtMEyWTSZjop7Ea1FXbjnwYFMF-kF1CUmfCblHY3fUgj_FukpgxYg=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 37c2e52698a03ded9289e6a1613f5c19ce5471e9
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

AAD initialization creates its workqueue before requesting the IRQ. If the
IRQ request fails, the caller returns without running da7219_aad_exit(),
leaving the queue allocated.

Destroy the workqueue and clear its pointer on that failure path. A QEMU
KUnit test injects the IRQ request error and checks the destroy call.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 2c1727789374 ("ASoC: da7219: Improve the relability of AAD IRQ proce=
ss")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/codecs/da7219-aad.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/da7219-aad.c b/sound/soc/codecs/da7219-aad.c
index cdb42b5706c55d6674d641b1b549b5414c75ba5e..c0de1187f576aca36853461e1ec=
f452aff710170 100644
--- a/sound/soc/codecs/da7219-aad.c
+++ b/sound/soc/codecs/da7219-aad.c
@@ -1022,6 +1022,8 @@ int da7219_aad_init(struct snd_soc_component *compone=
nt)
 =09=09=09=09   "da7219-aad", da7219_aad);
 =09if (ret) {
 =09=09dev_err(component->dev, "Failed to request IRQ: %d\n", ret);
+=09=09destroy_workqueue(da7219_aad->aad_wq);
+=09=09da7219_aad->aad_wq =3D NULL;
 =09=09return ret;
 =09}
=20

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


