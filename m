Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819943;
	b=pSPWgOzpvTDW2VsFdpjlz7Cf4ApUcd8ivO+5RnpiN4Ealw2Imdhb3YMFE+hK26R9xFOv
	 EvvOf9QsI/xXzfo/4c63YazpJbNi3oNrdjeTWbadbDbVsTnZZY52mu16Bd4xescT9RuuQ
	 M265hwjipqdrhxUL9aTYok1U4TmSW4SUDO/94bgiau2LCrK8ThXynpw0ddOcdX9xowQy2
	 SWqvBEp+MYydaWppCwor9YFTVZylC6+X1jnR6XR8+AORuLr8xZq8vM7ijfk2qmvHL/r+d
	 vDAZxHhPHHQpafePN1ivjye3J870otgxMJDLonKPluA5wKFuNKGTJBAVBEOgZRuREfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819943;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=u5BfUx/jMPmB3pTDcy5fK5uc02ZWDDBrFmnW6nm8ii0=;
	b=mJOx4UDsoxkofE1aYe/kc8PGGFmWL2HWGq9+DIbhhzyBNf4r1G7kOvToon3xMz6CL7LM
	 3bqLsu4t8Ov2EuB1ULEpZICPmAmfdlqgTTzo3K7PJQhwADbh6ffwuoaFp9lvAgoyXCJnU
	 br2AiGxmsDULNlqt2KP/fcaWVEPQ9KWAE6cwvvTIPrZL9ZMjr2YNNvaJARWEpOAiyjSus
	 tq4U33Bg09o3drB39Rghg18rQkekhf5BVjKZKGdhMNo8/PYSYHugBJhhaX6nOYVvN7Lsr
	 izNh5aLUZS6nIssaGiCci/FcDb+7WxA/YcVU6ckC5vCO1w+2gd+q32tP18+bTAvIZ3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+EfJH0S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1301606A32F;
	Wed,  9 Dec 2026 12:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+EfJH0S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819943;
	b=vG2thQGv0R4PMIhFaUF43uMi0I4U+m7fmFS6iJ4w99q3JNNRUnvDdvIJ/SPiReLgT7+Q
	 Zbe425QOryk3t4duC4sdGZ3h+KK1+MTzV488PePS1DWVWtVCTMMEuemIOQvXDHWnMSHxA
	 pqqlDje+i+PrkdlzKWsK8KFQXtONrK81C1tOnldPkH6zdza1d8QIkdK1LjRad/68qph3R
	 PDt74rOrsGFc1FJfE792rMuSxjshAV3yH7PENcQhheiUzEbLfdJQRkYQBBkOY1jbgvlMI
	 8fRc4qcUARizi9+Vxz9oSolTFwxNy6yS1efjJ5slCp++aqFKi7wJFdvwPOOkmQlQOeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819943;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=u5BfUx/jMPmB3pTDcy5fK5uc02ZWDDBrFmnW6nm8ii0=;
	b=2PJyZmoNF7X/cLa9WcbO9KSDacZEln5+wfmu1JAdvc5Jr44acMAUV+FngFmqmWe7MXxM
	 TrKBxsiBiInxtoE5PA2end11++fwPGPWrGtuVVzhlHDNAV4JJecBZhHX3+XqtVlbl58Hw
	 e7KrCK/vz0dlW6rSeyw3p1Rc9Gz46eg9OylT+IjZrcItjHpmL9aGgjDxfwraU6WIHGu0Z
	 S01FX2MG6iiyJxpmoWOHjSIzbhFs5V35QaJLa9ZaJ50+nu88Tw/ygFl6OS11hkBAD+F4Q
	 G0nqT5L2e7dzRqh0SqB0TlogJrQQTwjfhSB6u8lDfAzaS2boIFGeosYTgTsdqGS9l9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C09EE1F00936;
	Wed,  9 Dec 2026 12:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819943;
	bh=u5BfUx/jMPmB3pTDcy5fK5uc02ZWDDBrFmnW6nm8ii0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=l+EfJH0SYHj5FhBzx/2F2iMQymAMuSd6mc0exGZf2frPQEXCPScIS7x/2VQAwytLb
	 1SmE8qRkFx8md4qbtUrQXWrxUeW+mdvv4AZ74QAuloXocgyl5JTRwuUErEuQt0rY/b
	 VlIKDpchF+WA/HoqdeOdQYMej7XokM7He4jrkNVDfZLjY9pEGme5WZJlHd+AIylKqe
	 JQ7SnlrL0v8L6RDV+Fwhlcu3V3fTcf7WOUoGGXp9bh5zYTheCw4X1ssiZmX5yx8Nyg
	 xgPxDaczF4atXngl1Z6m5bHFEM7NonaJhdHgCkeq1cGvXnIGo/y9petdwHP13HdRp8
	 UeEKdBqKLNYdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4166751906;
	Wed,  9 Dec 2026 12:39:02 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH v2 0/5] ASoC: Intel: Disable jack detection on exit in
 BYT/CHT boards
Date: Wed, 09 Dec 2026 12:38:59 +0000
Message-Id: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAONLGWsC/yXMQQqDMBBG4avIrDvgJCDVq5QubPxtx0qUJBZBv
 LupLr/FextFBEWkptgo4KdRJ59hbgW5T+vfYO2yyZSmElPWrD5h5KF1X8aqia1UUtsed7FCuZo
 Del3P4+N5OS6vAS79N7TvB6f6CL5zAAAA
X-Change-ID: 20261209-intel-jack-exit-316193fe8131
To: lgirdwood@gmail.com, broonie@kernel.org
Cc: liam.r.girdwood@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 hansg@kernel.org, linux-kernel@vger.kernel.org, cezary.rojewski@intel.com, 
 tiwai@suse.com, pierre-louis.bossart@linux.dev, 
 kai.vehmanen@linux.intel.com, linux-sound@vger.kernel.org, 
 oder_chiou@realtek.com, perex@perex.cz, peter.ujfalusi@linux.intel.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819940; l=2542;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=bM09DcdjZ8qaAu5x+2CaGWPZ28sqdUc2bKQXIqmYQcw=;
 b=4cxML5T8Z5yo19ui0Wkj/m84kH/WNQZaRYDa3Fme1aAMaFl0mWXqjE6CV716NCA6KbdIr+qvO
 XSedo6T2kpxCLq55xPY8HlaakJIqd2++IMVJl6tl93Sx01zw3+Awuuq
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

These machine drivers enable jack detection with
snd_soc_component_set_jack() in their dai_link init callback, but never
clear the jack on teardown. bytcht_es8316, bytcr_rt5640 and
bytcr_rt5651 only clear it on suspend. The ASoC core did this for them
until commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the codec can keep
reporting jack events to a jack that was freed with the card.

Add the missing set_jack(NULL) calls to the exit callbacks, as the avs
board drivers already do. Hans found the first three while reviewing the
same fix for bytcr_wm5102:
https://lore.kernel.org/all/04a48b59-07e3-41e5-8070-71b5e3f12acb@kernel.org/
bytcr_rt5651 has the same problem, so 5/5 fixes it too. 4/5 is needed
for that one, see below.

Based on next-20261207. Compile tested on x86_64 (W=1, no new
warnings). I don't have hardware with these codecs.

Changes in v2:
- New 4/5: rt5651_disable_jack_detect() calls disable_irq() even when
  jack detection is already off. With the new exit callback that
  happens if the card is unbound after a suspend, before the deferred
  resume has run, and leaves the IRQ disabled for good. Return early
  in that case, like rt5640 and es8316 already do (Sashiko).
- 5/5 (was 4/4): commit message updated for the above. Code unchanged.
- 3/5: clear the jack after freeing the jack GPIOs, in the reverse
  order of init (Cezary).
- 1/5, 2/5, 3/5, 5/5: add Cezary's Acked-by.
- 1/5, 2/5, 5/5: add Hans's Reviewed-by.
- 1/5: otherwise unchanged. Sashiko's comments on it are about
  cx2072x_set_jack(NULL), which only disables jack detection in the
  codec and keeps the jack GPIO it added until the codec is unbound.
  That isn't new with this patch and needs a separate cx2072x fix.

v1: https://lore.kernel.org/all/20261208111717.1433-1-shyckless@gmail.com/
---
Suyuan Wang (5):
      ASoC: Intel: bytcht_cx2072x: Disable jack detection on exit
      ASoC: Intel: bytcht_es8316: Disable jack detection on exit
      ASoC: Intel: bytcr_rt5640: Disable jack detection on exit
      ASoC: rt5651: Don't disable the IRQ twice when disabling jack detection
      ASoC: Intel: bytcr_rt5651: Disable jack detection on exit

 sound/soc/codecs/rt5651.c               |  3 +++
 sound/soc/intel/boards/bytcht_cx2072x.c |  8 ++++++++
 sound/soc/intel/boards/bytcht_es8316.c  |  2 ++
 sound/soc/intel/boards/bytcr_rt5640.c   |  4 ++++
 sound/soc/intel/boards/bytcr_rt5651.c   | 10 ++++++++++
 5 files changed, 27 insertions(+)


