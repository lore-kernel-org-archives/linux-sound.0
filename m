Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813300;
	b=C553Kx35qvnEuBFL5i9G8JWCdynlsl7/ZuZ8BSzqIqy3fwEfULEWn9RABQLKHI5mYvJQ
	 6mEnUlJGKaQBsvyJYeFj4BWEhpRR16qWqqjV28SUw6LH7N7L7YPrtKH/WOuVOpi6bDy5s
	 hLNm38u77HwmDyGx49g2V551hGZxeMUaQFldOuBnch9/pZQjkeH3Xa08bwmWWgz7ngvEQ
	 2iK7nZy21ib9i8YCgbiriKrygIi/TR22cHF5f1vVrdGMp8XsDwYfydfY5PI9ZGrHpldFc
	 ALNRLwVcKGCTQRNILnEHxXUAdG8Kh3XDB+ypoxfPVHKO1m09TvJWahQ57zSQJJtlxLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813300;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=tSGeFHO8EavopdS3kFtUr7mEG0tAuAt7oBzkqRJ8O4g=;
	b=xd2dJuwE+skUA8lfjbC3x6FoMpyl1qx4SmweLsVet4/rON1byd27XdYhKoCE1hcmFI8q
	 vcAMixfcdEB+62Obj6Y1yUq2IxS4ZP+BnOHy7o98bPz4yqnaEm/JaZiZjvI6bYHlS4g8e
	 hlvxlsgXdQ+cL4iBg1xDtsdVeIYTnK/8e1701H3nkjqOow4aLX6nvgmAAPtmkINCr9W7W
	 uLMGG3/cIl7EjB6fDHXXoEmSh3li3BmdqUYPWqH/vD+oObdaK8Km567wyNY6UeF+CHOBb
	 Trujz4PIoWp7ikShwUz8Ksm7SeuXOdfX9ieUPbKj9zuQV4inmOWOEyLKaNUjGiwU33g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQNwwk4i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49412606A6A0;
	Mon, 21 Dec 2026 00:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQNwwk4i
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813299;
	b=AWFFHxg5YFClcv+93E+uoUV9BXoC6gTWDjJDfAsGH738z9hN1lKCoUxkUedq5/o7Gx39
	 F6ht1OI+bRSeb/VYjITDJJd9jFCGFnr1qKC2kxfPl0pdVBl/2ulPzp4u7JRZKeBs0iJWx
	 NSJ+TzttwwAH2LV3oz6Ki02lqeY+KXKoY97fu78iY00FhzUlox9kfYuwYg6HLdvEY2c3R
	 PNV+uEBTCq12i3UfXOeGTSxMHm+nXIcDEuMYnNnbCcBrvK3tZp4n6deCMn7f/7GaFYUph
	 CgVcB+Bwe8GoonDWPq3Kwtr4CKnpXQRwcCabmcO6zb7V4Dtka9OmmOuHgZP6yq8xtag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813299;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=tSGeFHO8EavopdS3kFtUr7mEG0tAuAt7oBzkqRJ8O4g=;
	b=HkJDdEACzURk9zlvLBUg9QsHwnUPgb/lZErsmkIu2NUPG/hLUSIaNWGDT9C0Cyrvvu/P
	 HH+UOD25P8GGu15wWipr/awymBvt+N+t3sq9Zz5Ml6vOPu9MpsSz45M5xUSNlUj1jdujd
	 I7PVPF1KRkFX77ywb8Yc3t0NtCXHnfjrN5/EIpy8o3LWKujSwtEdRGXbXo0K4nJ7sJDHI
	 AQi91nZx66DpNO5HehBjjHKgZs/iHhVEZb3adlyKVgGJLetmTm+R2WZAqLzmtuuDQRU2s
	 JmnCkf0CLPwwGw1xeqVCXvJ+hp+wmA58XAQDOS4Tp+by+VKw3r4AHm+EM6S8CxUTkWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD42A1F000DD;
	Mon, 21 Dec 2026 00:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813299;
	bh=tSGeFHO8EavopdS3kFtUr7mEG0tAuAt7oBzkqRJ8O4g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BQNwwk4iOtLSpgulpEtvwG8N5VVjn5GUFlOqKaZyR/XMTv6OEShox79U4Y3g3mY+8
	 qVSXhhQXjGfrhH52EfnljNptreJgAF8jXc1DyA0pdxu1seovFhdqIzYk+O0YF/YuQH
	 wR+Nm/2doLEVw97helbYs3y701LDoJlODzI1krA7ykoOAECm37MOOYiNRBmOpQLKEk
	 8pzuKu0DilAB3CMLODBVtSq1J9dNQVJj2c66Ggk7LLFShng9J/9e69FSYbi03hRVFC
	 JnIBWHVWGRf1lROFnUYPAvVfcUDe1phEu7rpHZlxD2PpI/VGgEom0o9JOma3lFNJqy
	 TxoymbOILYu/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3DBB655E40;
	Mon, 21 Dec 2026 00:34:57 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] ASoC: Add Maxim MAX98505 speaker amplifier support
Date: Mon, 21 Dec 2026 00:34:55 +0000
Message-Id: <20261221-asoc-max98505-v3-0-a27a0e27bdfd@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Oy27CMBREfyXyukaOH7HDqv+BWFxfX4NRQ6gdI
 iqUf68JLLopyyPNnJk7K5QTFbZt7izTnEoazxXUR8PwCOcD8RQqMylk10opOJQR+QC33hlheKf
 62JEXFHxktXPJFNNt9e32Ty5XfyKcHpJXItP3tQ5NzxjzUIjjOAxp2jYCpUdL1kYHui6a0AVQF
 oR2lSLZELQnqdnDfkxlGvPPen5uV9k/P+eWC+4QjFIqYq/g8zBA+trU2dU0y7dtWdug23rHoYm
 9+tteluUXbMosfUYBAAA=
X-Change-ID: 20261220-asoc-max98505-639f6eb0edbf
To: krzk+dt@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, 
 robh@kernel.org, conor+dt@kernel.org
Cc: tiwai@suse.com, perex@perex.cz, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813296; l=1700;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=/q+XUjyBJP28SznrzxkqgskcuS570Y9KN0luL9VADFI=;
 b=ogr1VPrEABYjbL5p4jQqZoGMlEDl4zEl9hLjwC/UmMfLARuJqJ5fOcJLASQYjr2HK+iK/oYCn
 ujN3zqYee0VDLUonLr40nPjknT2jygbz6yzPyeowPWg81t5aubfPqEL
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Add an I2S playback driver for the MAX98505 with a DAPM-controlled
mono output and speaker gain control. The codec consumes the serial
clocks. Its reference can be BCLK or an external MCLK.

Changes in v3
- Enable supplies before the first I2C access.
- Manage the optional MCLK over the stream lifetime and select the
  source together with its dividers, independently of set_fmt().
- Cache configuration across system sleep and mute on shutdown.
- Link to v2: https://lore.kernel.org/r/20261220-asoc-max98505-v2-0-a411258c5f93@gmail.com

Changes in v2
- Describe the supplies, optional MCLK and interrupt.
- Validate the signed volume before conversion and accept clock release.
- Separate DAPM locking from power-up rollback and name the I2C ID field.
- Link to v1: https://lore.kernel.org/r/20261220-asoc-max98505-v1-0-8ca5333fc93a@gmail.com

Sashiko flagged issues in v2. OpenAI Codex (GPT-6) assisted with
review, code, commit messages and local testing. The changes were
built on v7.4-rc7. They have not been tested on hardware.

---
Jiang Tianyou (2):
      ASoC: dt-bindings: maxim,max98505: Describe the speaker amplifier
      ASoC: codecs: Add Maxim MAX98505 speaker amplifier support

 .../devicetree/bindings/sound/maxim,max98505.yaml  |  67 ++
 sound/soc/codecs/Kconfig                           |  12 +
 sound/soc/codecs/Makefile                          |   2 +
 sound/soc/codecs/max98505.c                        | 699 +++++++++++++++++++++
 4 files changed, 780 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-asoc-max98505-639f6eb0edbf

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


