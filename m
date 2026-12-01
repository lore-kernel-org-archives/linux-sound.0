Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152336;
	b=Vo//3hM88FZY0ekypCEFi2s0ZYu4J4VbQ6frwuQCNjk2KC7h6Fanx96n6VWzQGLptHbQ
	 vzTDdxhySo18NBNorw1gYj0VIIzMc4LYbBy2Nw6+zpTd6hIVWDni44ZM6v/K9GckLSHXu
	 S1jIHhIKORGiO0VtS6HlG9+SvBhwsOhjCyzLslAPvT7gKfcvi6vkQ+PzoF9pQAxGuZUNC
	 RitdD9cH3HRovEV/5BTHADnAf8GEi24jtLxfcaJYleoYLLQfnwzt/ggePv5ULmg8BjbCv
	 nI1b/eRM0UyjT1KZ67xSyKdU33AizVvuTke1BBKo1+KQvVLJIP8WV/Q6xRIcJWoqAZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152336;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=JRQSbYxweg3YZl9RJCdDWy0RftbyORoHt0OOPU4LiNk=;
	b=DVaPNC+MqkoF/yfrY0gjiCdoAPUQ7OpU/PhzygXDwIj46btZStX8koQslHsLi3EZ/dqo
	 6RK5MkttXY3rQOyISZPjaZv8opovVD+pM6q37fp3UivhxjadsvzGogT7QVnBMs6kvpng5
	 i28vLOT+oulQFxUpIR+fk8E6d4yHXFOGOmS/KByk+AdW+IejrV6EWB+eLEp9e3Y0TQQ11
	 3Scf+LcisLhVl5T/ZkrhkxqdQL/b1WJvzlIiLXJZaLKIdsfrEro0+vo0X0cmvbQORUUi/
	 jlm+zIetTRZYoO2amELSuwvrYydrxVcwaBOrEfCH3w0QlVyszklo+5woQiSeme8QnAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X2k/2+2u";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B46606A331;
	Tue,  1 Dec 2026 19:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2k/2+2u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152336;
	b=CychxknAzo22nzdtV5vZlOgA72HtAxZeyFhQg3pARByf6ndkRQGrPgiOvME6WrBvy+CE
	 /sKu/Z9CvgXf0MShTnSf5CIxSxWcBBHFdfbFySutm9T6QNmwkm9tgkN5d7cZlKR0RBHN9
	 PduykTlX6bfL8o+FqPUgxSpkE6YxQCddwCCaivMsILxkiD27H4Yu8PORYwFngkfk7ZrtN
	 iz0WmLl5M4PaBuE1rO3V8NLWwYrCEPoxKdAetj0ttPfrRX3PRaWBXjNS3gUMvF3Bx75HL
	 ge+sz/eyr9/XJJyQqIRS67eSCtBR96IMqBN7GhiuaKqBY3qx+ZKoxMaYa/dhRt/SQRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152336;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=JRQSbYxweg3YZl9RJCdDWy0RftbyORoHt0OOPU4LiNk=;
	b=KENWIP6cVeu02yzs/Nf6YCXARn5AnssCzCEp8AnVrIa0hbgIS37jgEcK3LlPobUsS/oA
	 j/5zjcTnDOBBHd31o/1o9vi8Fa92nHqLEHMiVlAs0piDfyTyPxcuI51DpNcMqFoh3b7zO
	 DyPsqccYDi9BKscgqyjL0md6M4eA/4tc32O4fM6msNgh/OsKRVw8zfG5BsRqiI4K96QRJ
	 kaQQRaJmYFSTNQ0z3tX+rntMTboU6gj1G3ld9FFZ+VDj+HGltMAX0QVm2aDlsZyv25ho+
	 zalXNxXU5jkfWL30zV9OiGttbB1/6yrDdCDRn468nSkIBJGMLjA3haLV9lJcfeGyghw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 900851F00893;
	Tue,  1 Dec 2026 19:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152336;
	bh=JRQSbYxweg3YZl9RJCdDWy0RftbyORoHt0OOPU4LiNk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=X2k/2+2uO9p+KgGkz1V7XI6ReTugsuf8MDzNDM5OJyEzJsxgWvuqCo/u1tofDy/Sb
	 bG+ttgwF8lxtQzs3xpu7duPh7hooG2/mXpZLOTQzkUWQYT/BftK1lTv3tii+ELPRzj
	 9xQlh1Z8jkmRyXKGT4eTVQk5F8fjmPE4QDPyBoSG+T3MkGpQauhttosRRORyStinMn
	 FEVI1OBQ0UcYTlXKqol+etp6xx+wCwlGY8Q5PmMYUea87RZ37RnbNloB0a7NgwLEMp
	 az7T6BGnRQ4hN5/ptc4G/HehloKZAd/mw5d7jqZTFds5LcDy8m6CcZcrGo3Itn6e50
	 ezSmbB11J22zw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF96F4EF59;
	Tue,  1 Dec 2026 19:12:04 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH 0/4] ASoC: Do not leak allocations across card rebind
Date: Tue, 01 Dec 2026 23:11:56 +0400
Message-Id: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMAyF4atI1hNogwp6lWEWbY0aF1UaFUG8u
 9VZfg/ef4JyElZoixMS76Iyxwz7KSCMLg6M0mUDGaotGYtKCzqdA3qJHTZ59lRWXDsD+bMk7uV
 4e9/f37r5icP6ROC6bn5Txb5xAAAA
X-Change-ID: 20261201-s2p-asoc-bind-9026b245e6a0
To: Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152323; l=1566;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=DJIWmEBB1uB3aeFdtk/b/EsNM7oYJ00wKqYwkKjxM7I=;
 b=FLO/YwE4m6CIgsmRs+YO0zvOOLEp7TdxdMbm8nJCnWhaR7VweHwdGKm3xUtvRqjYh0B/yjPYO
 AZLe5OzKCciDFN0O5ZA2mwfHQuOc0hwIM5wOowMtFkQB232I9qoClzq
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

These drivers allocate memory or get a supply with devm in a
callback that runs on every card bind, so each bind adds to what
stays allocated until the device itself is unbound. Move the
allocation to the device probe, or release it in the matching remove.

I found these with spec2patch. I model-checked the probe and remove
paths of each driver with CBMC against formal specifications of the
kernel APIs they call. The specifications are checked against the kernel
source, and some of them are proved in Rocq against a transcription of
the kernel code. I also checked lock usage separately. With the help of
an AI coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

---
Arina Kharlamova (4):
      ASoC: adau7002: Allocate private data in platform probe
      ASoC: codecs: mt6358: Fix Avdd supply leak across card bind/unbind
      ASoC: codecs: twl6040: Allocate private data in the platform probe
      ASoC: ux500: Do not allocate the DMA data on every DAI probe

 sound/soc/codecs/adau7002.c     | 28 +++++++++++-----------------
 sound/soc/codecs/mt6358.c       | 19 +++++++++++++------
 sound/soc/codecs/twl6040.c      | 24 +++++++++++++-----------
 sound/soc/ux500/ux500_msp_dai.c |  9 ++-------
 sound/soc/ux500/ux500_msp_dai.h |  4 ++++
 5 files changed, 43 insertions(+), 41 deletions(-)
---
base-commit: 20ee6031645dbed8ddf8f4833edf415f3760607f
change-id: 20261201-s2p-asoc-bind-9026b245e6a0

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


