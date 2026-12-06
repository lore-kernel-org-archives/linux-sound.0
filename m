Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588968;
	b=JCnGanqX0ILCeeixR3tRB4P6+Q42U48smi0bBwSooclO9UinqDJVWoQTBByCX+eiHdHX
	 kqpKDVWNTqcJmeo+dkh9G2GE3JH3Kzn+LebdLTn55VGQObgYVYXNeF4SBfie9DeQ8jObn
	 Kaaxf3oGPgMhSXKYSpiEQeRsNZ1mcGYqa655vPdjVHhb9HkwUsrxga9s2kQ6FCgy7wldx
	 H9eRG2b2QJcQeYso/mGMqqC7xadUSi2nvmVMyf3xiG5s362Mg3Be8SZLPBqWLJGV5wj00
	 yr0rqMlZin/2BvHhMzrW8CXf3AVhkvr4drJnls+go1vWC3gb4cxGHGeBb/Gix2zp/lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588968;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=iCj3g8m3rV6wB/RKy+oQYwffoheLSyzNhZcP+uP9kaA=;
	b=J1ti8hWHXz33c8Bp/vmU24j5+QVJEevwXmlJxlBO2PiBAKB8w+sh3TGDRhOLSEaJwgSj
	 uuNLb87br+G2V0eXZ7RgIxqPRQJFG1+6ayhq23SGaxQ34neK8HTTiRky4hEYB/Yet1g5r
	 QGH+YzGcRbAwnBB8K7J98Z+Jawjhv1Fc7MRp9gfPbTBT0plyajyb9UZj5ZyRmmyAgQKu/
	 gZo10RlosRY/9ToSYtgLGuF1sLzUwvdSAGTA2VBla9XbuAdJrI1Ncyvjxvdy9z1cY/wzS
	 0gxRVYpmR32Eus70FmrBQixiz2YTajmeuo8zwy86dcVkAWIzTvn8CWzJpSlNJ8nAOmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoKmbViI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FC2606A321;
	Sun,  6 Dec 2026 20:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoKmbViI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588968;
	b=b8w8gOl9IplVp7xBLypJBRHGGp9NK0A3mYpcdeghzOcC/4/NMb6Fa9AoGSa75r1ujGBl
	 NcBh90u6Qqu/ZcyGiRRQ+wd/PIDk6He/JCLPA3/gZAc0sbM2eNf2Qv+DVmccZBYRZGu72
	 NuzXWV0qC/IZaU0RmzVV+VV5ChmoPOcPBaVYujwioctLKy7XeF/FsdAv/F9LDsGYPDG/S
	 5L2iEtq0Jv1g0JRIRCdnLOolbn0ZbPi60IEWAh75ki54areP1fH9jkazrc0mDRkKKwb2n
	 RE1kRp0zRis/71+29YJRLofBQWapjmKbGHPFo2f7bP92nKyCkWDOWje1axR+5Pahitg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588968;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=iCj3g8m3rV6wB/RKy+oQYwffoheLSyzNhZcP+uP9kaA=;
	b=HXUrkUhJ7ET0Bin0HRLkmrSnaodU6KrEcsnnw75BxLd3p4n2YtKdpWwqtCrLunbYtalc
	 diA/CyL2iLuZHs+T3aSIB0TuL7wc35rtJXTHr4779QqL9/l58hP7l6HVmid6bu6/L3T+q
	 s63Gvq1sgK+BzoWirjYlihRT9twISsOhl929K0Owe3HyfNzoeQNqG/P8JjqOnq3HTP7Cs
	 v11/jV0cVwcN4/icvNZogY+rmgMaSvlosBbcQMY+4lCT0Y0z1KXwhc3LQULIdJm2hAIFj
	 ndm39mfyKfJcUz65eoh/XMALNV2A8lFaEgxvRgHOwEIVZAT3lrAdCjWUgMqw/kw6nzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 518B51F0092B;
	Sun,  6 Dec 2026 20:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588968;
	bh=iCj3g8m3rV6wB/RKy+oQYwffoheLSyzNhZcP+uP9kaA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DoKmbViIFQMpJaxNVL4iEnVIYdbPg0aUCSLLte71peWxBki/QbNXagBHdnSJBh/bq
	 DnmPZOOlFm9+74LO/N+CVOgfN/XmIIsvR2opRx8/662L4msR7pwWa3VFx/ikUM9XuR
	 E5S8P0HyBjioHRC0qhR8QnXkTjHldW+uMmFRxZT3G3/msGJ0jFZk9qRQMO24cf+nVR
	 onw712vaMomdfuxXDBn7kMVHK/NOnmFBxu6AKNjLFDYkmqZ6SyVS87qEQygJfzVGjM
	 r0yfVCDwYWcv+KnYXFz3+p6sPlmSc8g+OS518srItbnT/rlMy91z06APRDn2xKpXT3
	 RbATjVaAgkorQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A70B25091F;
	Sun,  6 Dec 2026 20:29:26 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Subject: [PATCH 0/7] ASoC: madera, sm8250: SLIMbus streams for the CS47L35
Date: Sun, 06 Dec 2026 17:29:23 -0300
Message-Id: <20261206-madera-slimbus-v1-0-0ac48aaacaff@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDWpCV24ili0NRjxlw4iEXdXL
 L/FexcIBSaBMrkg0MHCyxyRpQn43s4dKW6iATWaDLVRk20oWCUjT24XZQpqndaYo3UQozVQy+c
 3rOrfsruB/PZe4L4fTCTSQHIAAAA=
X-Change-ID: 20261206-madera-slimbus-65efb00242ab
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796588965; l=4278;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=VC6+CKuB1LI847POpwnE7OtBe8M2DV/K5QsOvi65XAc=;
 b=PIhwPZmBXdmoGWs/yBA7DFyGCjGYAbvPFYgp2IGUv3sKxhnUVS6bir7N9HK4K2bjYCZLtVeuD
 HVdMszUYVs9B1etPv59ZiDl6Q3jyPse0WmKSODwos2gc8SUUnGbTxi8
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com

The CS47L35 has two DAIs on its SLIMbus interface, and its driver only
sets their sample rate. This series lets the codec connect its SLIMbus
ports for a stream, and lets sm8250.c pass the channel map to the DSP,
give the codec its channel numbers and clock it, so a board with a
Qualcomm ADSP and this codec on SLIMbus can play.

Patch 1 gives the codec driver a Kconfig prompt, since no machine driver
selects it. Patch 2 documents the codec's SLIMbus device and patch 3
adds a property pointing at it from the codec's node on its control bus.
Patch 4 adds the stream handling, as a module of its own. Patches 5 to 7
are sm8250.c's side.

Tested on a Motorola Moto X4 (SDM630), whose board file is not in
mainline yet, on sdm660-mainline's kernel, at 48 kHz, the rate the card
fixes the codec's link at. A tone plays on the headphones, with the
codec's receive ports connected and its FLL locked to the SLIMbus clock.
A pause, its release and a stop while paused were run too. Capture was
run on a test-only link, recording the codec's tone generator. The
second DAI was not tested. A system suspend during playback is not
handled by sm8250.c; that is not part of this series.

What follows the vendor's kernel:
- the port and channel numbers of the two DAIs:
  https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/sound/soc/codecs/madera-slimbus.c#L53-L58
  https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/sound/soc/codecs/madera-slimbus.c#L335-L368
- FLL1 from MCLK2 when idle and from the SLIMbus clock while a port is
  up, at 1.536 MHz:
  https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/sound/soc/msm/sdm660-external.c#L1582-L1617
  https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/sound/soc/msm/sdm660-external.c#L2003-L2025
- the framer's reference gear, written from the machine driver there as
  here:
  https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/sound/soc/msm/sdm660-external.c#L2102-L2103

The vendor's kernel reaches the codec's SLIMbus device through a
variable its own SLIMbus driver sets at probe; patch 3's property stands
in its place:
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/sound/soc/codecs/madera-slimbus.c#L11-L16

The framer gear is a codec register written from sm8250.c, as the
vendor's machine driver writes it; I can move it into the codec's
driver. FLL1 is kept running from MCLK2 while idle, as the vendor does,
so the codec does not runtime suspend while the card exists; I can
change that too if you prefer.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Fabricio Akio (7):
      ASoC: codecs: cs47l35: Add a Kconfig prompt
      ASoC: dt-bindings: Add the SLIMbus device of the Cirrus Logic CS47L35
      ASoC: dt-bindings: cirrus,madera: Add the codec's SLIMbus device
      ASoC: codecs: madera: Add SLIMbus streams for the CS47L35
      ASoC: qcom: sm8250: Pass the codec's SLIMbus channel map to the CPU DAI
      ASoC: qcom: sm8250: Set the SLIMbus channel map of a CS47L35
      ASoC: qcom: sm8250: Clock a CS47L35 on SLIMbus

 .../bindings/sound/cirrus,madera-slimbus.yaml      |  41 ++++
 .../devicetree/bindings/sound/cirrus,madera.yaml   |   6 +
 MAINTAINERS                                        |   1 +
 sound/soc/codecs/Kconfig                           |   8 +-
 sound/soc/codecs/Makefile                          |   2 +
 sound/soc/codecs/cs47l35.c                         |   7 +-
 sound/soc/codecs/madera-slimbus.c                  | 247 +++++++++++++++++++++
 sound/soc/codecs/madera.c                          |  24 +-
 sound/soc/codecs/madera.h                          |  47 ++++
 sound/soc/qcom/sm8250.c                            | 225 +++++++++++++++++++
 10 files changed, 591 insertions(+), 17 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-madera-slimbus-65efb00242ab

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>


