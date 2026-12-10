Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920332;
	b=xmmv5NCFuj9xQCqWnALy6f1LlBM8KhTSYfp9tf/Ii+9BUDCOFL3OZQ0hSYeHuUvA0v9r
	 D5BRtX5ntBEaj4fY5zTaG5EAFUe1nUs+l9AGuRGcz0KC4qMahRux/VVMvZQmoUERNFUUo
	 n0ra4KOyhtLtLiSEhbtpE2AkRHLynulwp4hSf+UkVHIrEG8op5HN14yXlcoSNqBPnJEgG
	 1R31KIq5MXvCFWefw5I+KKO2Bum1se5buqj+l7OFvCYpgOAfLAXSYdEUsvXnEYZLEKRHH
	 qVCi8le2waH7waYTqKex5V2rMy/HYtp301Nf0ZfG29pcboFBkmPfs/msHbb5VffD0Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920332;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IyWH+jHWV65aj0JZ4+7weMhISWxNvn7WF78n+d1bkDk=;
	b=eCGgGbU02VuJW/5gECKu+Prg31lt7h1coqnv4OAjohNxB6b+uAGt/JkdqnysSMllrLjU
	 Hda5NpGt5M3xHh8Ub6dNqf7cp0XkUs+HLURNxGr9Ee5Bdofctqqj9wclxtss3ct291RFO
	 r4/qCHKADouegP4k/vkvPWn7qdig/c6otcIFH+rPWMkFqvNU8G3/vQkomeKPSl3uUdroA
	 HnyhUCblueWOArJ2AAi+qKm0MxvutWy2krZ0RoMcC+MZBg5rGk/qQBQhtBmee3Yew/C7k
	 0JuncACfd3znN/2PuDmUHZ2ypAH2Ee+x8FEvZzY/9jo3M32IA9lUFesgqlTu40Al+ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMRcUqLt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578C7606A338;
	Thu, 10 Dec 2026 16:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMRcUqLt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796920332;
	b=pYJklumsqmpj7xB9hH8KGC76oqvOakWfA+Iv16JoIiE2eIno9LBrircBDNfK5C/uX1Jf
	 KHI2z7nc8YZqz1e31mh8ysfZmLRq8JkPeLE7n/bR9Fp0SrHZyOq2rJrQTCpUzDFd6RBEu
	 5Q/a+l8THK45u/ewuGa7yIzk6iZ7tGEzYMkG/68gVpeRhdBU5Xkc1Adx8McHKKRk6WJZd
	 P5HRzTcqWzM6E4DXwY6Id2J8p7cEo8uCJOMsTvULWirK35iE8vdK7rAeHoaI5hg/4ejch
	 lL+zlXmYpYZEMPpVmLhxwxjF/i/g+PzWWAlmDIF793oE5XTMHfKZg4dHB0a2wIFMIWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920332;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IyWH+jHWV65aj0JZ4+7weMhISWxNvn7WF78n+d1bkDk=;
	b=cgQJVMqxzyYVElorpbUHSM4blZK7mFkmuplZ0pe1tXPlKjnm9gBTKQpD0CBVawJxNAZ0
	 x3LxQb3eSpHIxGVsn4/h7k2OJpExCFW/kul9uVVA2fI56TKlj5IdJd55ZLApDyegraXgJ
	 Gu8UAy2z8hhQHVHFz7xfjl8Tw6M54yqnH06wMYAjJyfA1BXUEQVCPtuUqdhlz6glrYkO2
	 TwvRxJLaxYjDgFxEMhkQfV2TR+Utwc/tvlnNOv0n4uDfmFistBNjWbvZuIbgBLBEYVYdJ
	 A5xIIDJ6FoZZsHZJg1NrgzXyIoqU2u3KpxAPFtOrX99/0G8FZx7TL9vIACLMDIbZO4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C28911F0092B;
	Thu, 10 Dec 2026 16:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920331;
	bh=IyWH+jHWV65aj0JZ4+7weMhISWxNvn7WF78n+d1bkDk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=QMRcUqLtuQ5tw19JXOrW+jGjnB7ebnfr8m+es3rWQlH8ldKtaf/7DaklVBHxnxbsu
	 h7A+X/BLI1E7yG+izgAVDS0m7LVbgbBV66l/pViVWaNuJJoJLqJqf7nVRc/VDhexnW
	 45tX2p8QtyiMyVMhgDXWy9vmtarftrG6gjH8Y5z8ljKTqXoPBIZHm/X6WgF8ISvzLu
	 KCYsUmc/hr5+kUyyooqUJ6jONLcz7IjTffAiRnNZTPkILE6klQUMxIWOr4tLULmgOq
	 RWSgFAuwtcx+qjlpH448DMB/BssTmPPyoWJXFu9z0QyfiB2dlnZw5rZU6H7y16NOSv
	 gfQjNeeM1w4aA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 422AA521C0;
	Thu, 10 Dec 2026 16:32:10 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Subject: [PATCH v2 0/7] ASoC: madera, sm8250: SLIMbus streams for the
 CS47L35
Date: Thu, 10 Dec 2026 13:32:07 -0300
Message-Id: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0JmbU1pkBhX3sOwmJYpjKFgOkA0p
 He34NrlS95/fwOhyCRwKzaItLLwNGYwpwJcj2NHitvMYLSpS6NrFbCliEoGDnYRVV/IW61NZdB
 CHr0ieX4fwUfzY1nsk9y8V3ajZ5mn+Dke13L3/sbXUmml0VVXRHTo/b0LyMPZTQGalNIXTALQ0
 L4AAAA=
X-Change-ID: 20261206-madera-slimbus-65efb00242ab
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
 Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920329; l=5360;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=jY+3S+td9DlGK9DYOAfnqpx/68+dYUDvdUp9fAi9GX0=;
 b=ssr5ayyqfaKYha4Kn4Ju1ugHX2j/AqC1aV0++Elu0mX7ynBPoB2qd36P45QxGBNSZ3ZYIb9vH
 88CN+45zloXDOZhgDtnFKZOSRWbThsZg2vTMcspykjSx3W6HeIcnqtk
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
run on a test-only link, recording the codec's tone generator, alone and
during playback. The SLIMbus controller's unbind during a tone was run
under KASAN, and the series under lockdep. The second DAI was not
tested. A system suspend during playback is not handled by sm8250.c;
that is not part of this series. On next-20261208 the series is build
tested.

The codec now runtime suspends while idle. With that, the Madera core
warns "unbalanced disables" of DCVDD after a resume from system sleep.
That warning is not addressed by this series.

What follows the vendor's kernel:
- the port and channel numbers of the two DAIs:
  https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/sound/soc/codecs/madera-slimbus.c#L53-L58
  https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/sound/soc/codecs/madera-slimbus.c#L335-L368
- FLL1 from MCLK2 and from the SLIMbus clock, at 1.536 MHz:
  https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/sound/soc/msm/sdm660-external.c#L1582-L1617
  https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/sound/soc/msm/sdm660-external.c#L2003-L2025
- the framer's reference gear:
  https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/sound/soc/msm/sdm660-external.c#L2102-L2103

The vendor's kernel reaches the codec's SLIMbus device through a
variable its own SLIMbus driver sets at probe; patch 3's property stands
in its place:
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/sound/soc/codecs/madera-slimbus.c#L11-L16
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/sound/soc/codecs/madera-slimbus.c#L494-L496

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Changes in v2:
- Rebased on next-20261208; patch 5 now sits beside the hw_params
  callback added by "ASoC: qcom: sm8250: support 32-bit MI2S slots".
- Patch 2: the device index is fixed at 0 in the schema.
- Patch 3: the property is refused on the CS47L15.
- Patch 4: the codec's SLIMbus device gets a driver, whose removal stops
  and frees the streams; hw_free stops a stream left enabled; the FLL's
  reference follows the stream here, not in sm8250.c.
- Patch 6: -ENOTSUPP from the codec's set_channel_map is ignored.
- Patch 7: FLL1 runs with the codec's bias level, so the codec runtime
  suspends while idle; the framer gear moved to patch 4.
- Patches 2, 5, 6 and 7: the messages say more; each patch has its note.
- The changes to patches 3, 4, 6 and 7 follow Sashiko's review of v1.
- Link to v1: https://patch.msgid.link/20261206-madera-slimbus-v1-0-0ac48aaacaff@gmail.com

---
Fabricio Akio (7):
      ASoC: codecs: cs47l35: Add a Kconfig prompt
      ASoC: dt-bindings: Add the SLIMbus device of the Cirrus Logic CS47L35
      ASoC: dt-bindings: cirrus,madera: Add the codec's SLIMbus device
      ASoC: codecs: madera: Add SLIMbus streams for the CS47L35
      ASoC: qcom: sm8250: Pass the codec's SLIMbus channel map to the CPU DAI
      ASoC: qcom: sm8250: Set the SLIMbus channel map of a CS47L35
      ASoC: qcom: sm8250: Clock a CS47L35 on SLIMbus

 .../devicetree/bindings/mfd/cirrus,madera.yaml     |   3 +
 .../bindings/sound/cirrus,madera-slimbus.yaml      |  45 +++
 .../devicetree/bindings/sound/cirrus,madera.yaml   |   6 +
 MAINTAINERS                                        |   1 +
 sound/soc/codecs/Kconfig                           |   8 +-
 sound/soc/codecs/Makefile                          |   2 +
 sound/soc/codecs/cs47l35.c                         |  15 +-
 sound/soc/codecs/madera-slimbus.c                  | 429 +++++++++++++++++++++
 sound/soc/codecs/madera.c                          |  24 +-
 sound/soc/codecs/madera.h                          | 103 +++++
 sound/soc/qcom/sm8250.c                            | 190 ++++++++-
 11 files changed, 804 insertions(+), 22 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261206-madera-slimbus-65efb00242ab

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>


