Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422486;
	b=eqV+9Rh19OGPazUHiK0X61e/HKauKVbpFhqEw8DhWPG3UwNsvzxaCZsh8VVQKHrbEZ3C
	 CTvMBbiAyeQu2txKTk05ns88/JyAeSsJGOblPp6XjGEd442+wEslqztvRzsoZNgpglgrN
	 kypTT3G3PDwKooh8VyVvZkGLzP98tRUJtyZJ8A8dXRZDuoaVfMcNQd3UlJ858U4OAy49a
	 Nubmi+VzssR0UhOBFXuCO1HkyJusDC5ttyGJnYel930mOibUOx4PnRi+FQIdkSZrUtG7W
	 ZNh/XB4QjlKIksHzGParL1eH+47t1/KUsFoxFFkZN4nrKKsqR2o0Tp1CM9d74KO8olg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422486;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	 X-Mailer;
	bh=LkAgcmjSwqbr4fdavBPdrvHN4wnb5q1OY8Uq9ciZkok=;
	b=1sxz22Gb9JCHCqi8lUkmb2wHGYRGdDNUstisMuxLr5u0tZItuS8XmaLpFTM/fCKwKow2
	 FB9TaitdlV1REFesUEyezsM1wROgwNjqBc/bkM9t4H7nZFZ4C5Ig/fNsCeLldJAoOcGg3
	 Ycu2TIn7ejfkkrq7EeSJJQYTSzPOj+kyJzJA4ZSbguxcK3Xo8ICLeOU/1EvaS75pqVHvh
	 dH86hwO3wwmlNm/FWmn5EJ3cR4hNx5saNlDfpsi7vjsQfXvum5Q/J8HZdgNVqPL7NhRbY
	 l1aRLZ0lOIEla0bKNpNnbkCaHuTp/PVxNI+XlirZZd2WX9jZ+QzpqqCyNvGARZYiJOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=VGFYSYda;
	arc=none smtp.remote-ip=66.163.187.147
Received: from sonic316-21.consmr.mail.ne1.yahoo.com (sonic316-21.consmr.mail.ne1.yahoo.com [66.163.187.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BA4606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 01:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=VGFYSYda
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798422485; bh=LkAgcmjSwqbr4fdavBPdrvHN4wnb5q1OY8Uq9ciZkok=;
 h=From:To:Cc:Subject:Date:Content-Type:References:From:Subject:Reply-To:Content-Type;
 b=VGFYSYda0stqaKKUi9VrfZBU/aLyHPNWJRFAYfTJmF07EPtYSM43PThmHvJqL0Ow1pYEqyEBiQy
 r6gZxIJtCdj1bHzK/cNpdrW+3w5FcI78m1ndjYDLIWIRNcftDTt1n0oSiK4O5Hw77mWI9YnBuN+Vw
 5n7UNqQghxJWF9OEJQdA9MAXIM6x2dc32UJjAHuLGXwY5dFHY4ZU6bwBwarvyrBjARAm0HvfD2CqM
 kSrJsNbvwXnwDVNu3Ak5NLQOrwxQf9y9FXYW8b1Hcf2znlPRJ+WBukl2BTvJVeauVyLTqfYcwRqoN
 YE5oNn90/d8fEo8mFLeOS0yS02hCe43Xnu6Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798422485; bh=JBWbuONEuFQDDYeorIaXTwiRqgk1ZmaSZmGPM6XvgXn=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=bjkQ+z9Qg0dK6T87DHTIxQ+H1t+
 qn5zL16QiC9+qGJM8zRPqgWJyiV51mj7CM7hNkfDLDXWlljwW2KeE/8KMlMn115IANhageq6Z1O/X
 iNOjfx1aCWvKN3AspfqFgKkuNiPKDRj0F2/waSgoCxMD26upO3/7m6JpWM/wZD3rorBvTWnbaKMdB
 4oQMohLlRZyJPPWBWaUFzFv+bpo6UTt2EzA+zUGfrQhWr7645nqPZDPxNBZRUAMvJ1mX/15Lr7jE8
 Nyg04zGoMZxSGqM2FWKWRRztq9k5rY1CsJWMLM4J/S6mN/3reHPIg55AZGlZvb9zPNByyL5HhXeEh
 MyvF8Jg==
X-YMail-OSG: wz6JcBwVM1myXTGwU3neIXzv_MXwgs2vpO0kvayk1vwYgb6bx3K6kZOawwdWgQ5
 ohRuI_0tesjzBrutVfTR9OrTYQYiV5aA4B307C0keTwiL2X5gyz69pJVNNLiQftF7AvtnlFX.6Cj
 H8Yi.o58Myvp0i4KrUPulvMKPU12NLLeHkg7Nu.WRCAFZDayFn04TWZzIKGS2mIpqhhnyQHcc61q
 k8b_xl6LmrQ3lvOghVahmTu6HujCjeRFn7ZgJRDM7x_GD_nSQZPPd.zKrZUpxZ7dyZ62ifMTMn6i
 Go46Xmyjuu.FwNnDw0_FRu1NK1.O0chXxr0DUvnKnnANOHM8BPVW516Sh.8WxhenooE5yDcDEXin
 JTbFu4fruQnVSIG_ToeEN05pzNSV_xT.Amd93KL_rEWCv7hf81WRVR.45cmfDI6g7ljBAnhNA8.9
 0Kh8n8gcVNaCjs6lXlvI6nX72quJ7NUTwQ1fa7X2MVMCbAy3NpiBWFADYnusMPhbkRkTnJzCAPJc
 idLIXwTkq5RLJoG2eaU3eu.Uj_SLZamLY5c3js4QFvI3wHFXym4_mMCQfNu2496w_2i6Rb_LP7BU
 ieXEvuIdlDYWXKDxdp_OPlBUL_1HnSEsMA7MSPqftYOn_tEQ0lsGDL_mzQOccQ2U_GXrX0Hxa1WE
 FTUoh37a81heOI4DXZxiRzOBMPTGdud.jWIryEEfXAwY_JG3DmF1xfHPJjMeD6YK6GH4aXAqXZvg
 RhvnSDQqcNq4pk.Sp74mXGFdYxA0i.66d8U.YjAOAZCXur.z8CtXcrblIhQYw53fqfnzd99IYCSn
 vQQd_kLGjXJIZGGv9pR6v4N9x.LE6HEc.NWvISovAs9qsqrOkgwR.j6vsgIVoSLG19q8EwgESJQ_
 mLoQarNUZ92zGWNTI8PuoWJNAZTgJlOIsTAZXk8I339NTtRhGAoraNU.9LCf3ey1ivKP8KTwOvQF
 qWwTAcuc0EOIU0qHFEgWqydeGB.Qq0OuT2gy3yAfQoSLuAKQ1BnjrmtNfNF6R804qs9Bq5helxoG
 _ukaMQgzTJwCfotSjiuexoAY6AqdkBx7bmhd6txulHMznY.uOaJX3mAmLU8kVxf8Xwar7g3.73q8
 Q7OZLgZRWzXfapDq8M7B2bjAaKy5Eep9fci326kQN0P_Q1.1iM7XCgussj_iQ8gL0X44MIc9N1Fm
 04pDVNMA3EjZ.2FORsUXlH4QE08VpqeJxvOcct8WS1vG06YLtsrHBf0eIHC8yUGZhCcek0qqXrth
 rN5Fev8oe3ONWllsKNBwtWY6rx7bXLTVxYuOPzEOkp0BjgrAwFTf1U.CV2ihhNGUhllpQqVoOSjT
 PPZe3sBcKj9DFj8M9IkZ21qxT9RTN.tLJ5Cv7kIuQJe3oSHd1_pgF7WlSJpuNMaw0JGDDCqhkDPa
 AYPUTe9FvR5lfMDHWsBOzEPlwm4hOzDOH4Xilf1Q9z6JBBGA.0gjKH9Tp40Vv0LcQgGQ4qIoBkAO
 AUU0ZWhxUtZgR98tV.VKO8prtOazr5GO77tp_qJt9LAl0as3s_9W6oPsZXnCA9.qF7by9Mq4X7vn
 9zJ6HadoI7xn38GLD0xSEe_kKTg.IIXLCsZYraJNeTuQAnTKAhBb4ap_idKE3Y4QNZJUSdRJurow
 ns9sXcX7ycc1NAKUxrH.WtEB_xXmy2.llUFDF8TJ4ha3OPW8pn7P08MKa74Jp_h1Sbs0kjf2m1RA
 0j5EbJu9H4JM3G30lAJs4PBiZ7aV_ShEofda_fuYFC7Yt5gYELHxABv0q8m4MduFi4F5SlI1ImfB
 XYDNRwCeEz9.gSRgD1wsKKMTSyB6CXU63P98f1Kjjj7CsKmxnBR9se8ySRDpuMsNluEjBiCkl5Z2
 OGB7pwsV8TMlqVLXGQDVqv_Zz5bYRs0W6lwfhCNi9XoQoNQYn39AZdm_tVDCX9QQeVtAn6gRoCfU
 j_sQa5R3tyoNNE3DGeK2FYv4OePVV2HgFM5SlXwhxnT0INbZ_FK_70gmLwJAN9dcinyS5UnSQxd_
 4zakjS1PNTl84b61GPtv2timbu5PZEmAftU1OzeCH8gZTRuJwMlLWfN02kJlm0g1Uo7HH5Y219ue
 C_EAk5VactPwo1gjfjdU1OVcQQNAJAV.MNQXOXmpeMnlbN.gOV7MZS0THz.Yb3g_RI12keB03DSd
 4qOs.qy9.yfF9bLKx3RwFQKzzDTfoLpi3o0Al8khPTL59aJOoUOYNpgejgS4VsIf4KmBxfO1Fz50
 HAnmG7Ji7EhOipJjJS9K.n79qTN.f.wRewTctyZ8W7x9rBiSRAdP.9oziUvcjfHuLLg--
X-Sonic-MF: <celltech161@yahoo.com>
X-Sonic-ID: 9a7e740c-d5cb-4a32-a9db-2b92db92f33c
Received: from sonic.gate.mail.ne1.yahoo.com by sonic316.consmr.mail.ne1.yahoo.com with HTTP; Mon, 28 Dec 2026 01:48:05 +0000
Received: by hermes--production-ne1-768f77cf86-t5jc4 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 34dec38a8b37ad18b27296786596b90f;
          Mon, 28 Dec 2026 01:48:04 +0000 (UTC)
From: Justin Reed <celltech161@yahoo.com>
To: perex@perex.cz, tiwai@suse.com
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: aloop: Fix drift correction being applied to the wrong stream
Date: Sun, 27 Dec 2026 19:47:51 -0600
Message-ID: <179842247199.3532237.5858829142438194318@yahoo.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179842247199.3532237.5858829142438194318.ref@yahoo.com>
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

When the jiffies timer updates a running cable, playback and capture
round their byte positions separately and can disagree by a frame. The
larger count is copied and both buffers advance by it. The stream with
the smaller count has then moved too far, and it is the one that has to
give the excess back on its next update.

loopback_jiffies_timer_pos_update() records the excess in last_drift of
the other stream, the one that moved by its own count. The next update
then makes that stream fall short, so the error is not taken back and
can build up. The cable runs faster than the nominal rate, by an amount
that depends on the period sizes and on the start offset between the two
streams.

At 44100 Hz with a playback period of 882 frames and a capture period of
384 frames, running the driver's timer functions in user space over
different start offsets gives a cable that is up to 15.6 frames/s fast.
On a machine that feeds a real-time source through such a cable,
hw_ptr ran about 4 frames/s fast on average, up to about 9, and the
audio paused for 30 to 40 ms every few minutes. Rates that are a
multiple of 1000 Hz are not affected with HZ=1000.

Record the excess in the stream that has moved too far. In the same user
space test the error is then zero for all tested rates, period sizes and
start offsets.

The problem was found, and the fix, the user space test and this text were
written, with the help of an AI assistant (Claude Opus 5.6).

Fixes: b012513c66cf ("ALSA: snd-aloop - improve the sample copy accurracy")
Signed-off-by: Justin Reed <celltech161@yahoo.com>
---

Tested on 7.0.0-48-generic (Ubuntu 26.04), x86_64, HZ=1000, with the same
change applied to Ubuntu's version of the driver:

- User space test: the timer functions extracted from the driver, run
  before and after the change over five rates, four period size pairs and
  143 start offsets.
- QEMU: three cables at 44100 Hz ran 1.8 to 2.6 frames/s fast over 30 s
  before the change, and -1.4 to +0.1 frames/s after it, which is about
  the accuracy of that measurement. 15 cycles of loading, playing and
  unloading gave no kernel warnings.
- In use at an FM broadcast station, where the cable carries the live
  program from the playout software to the audio processor (44100 Hz,
  periods 882/384). Compared to CLOCK_MONOTONIC, hw_ptr ran 4.35 frames/s
  fast over 21 hours before the change. Over the first 23 minutes with
  the change the difference is within 0.02 frames/s. It is still running.

Not tested: for-next itself has not been built. The patch was made against
the current for-next version of the file, where these lines are the same.

 sound/drivers/aloop.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/drivers/aloop.c b/sound/drivers/aloop.c
index 824d320..2514e76 100644
--- a/sound/drivers/aloop.c
+++ b/sound/drivers/aloop.c
@@ -753,10 +753,10 @@ static unsigned int loopback_jiffies_timer_pos_update
 	count1 = bytepos_delta(dpcm_play, delta_play);
 	count2 = bytepos_delta(dpcm_capt, delta_capt);
 	if (count1 < count2) {
-		dpcm_capt->last_drift = count2 - count1;
+		dpcm_play->last_drift = count2 - count1;
 		count1 = count2;
 	} else if (count1 > count2) {
-		dpcm_play->last_drift = count1 - count2;
+		dpcm_capt->last_drift = count1 - count2;
 	}
 	copy_play_buf(dpcm_play, dpcm_capt, count1);
 	bytepos_finish(dpcm_play, count1);
-- 
2.53.0

