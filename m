Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819795;
	b=a/wcPprrFvt0N+h9wKgg6KCU5Hd1Y8cq9Y4n51HZipH4jrxzl0RiT+Ud7DqhdbtsqJrd
	 8+CeFLGioEi3iFMEKO25Pp+dWd3+PKL3KNm2HQ+yYNu1ZyE+FSqFlZ1CGiQcbdY4Pj6ot
	 suBAZ63eQ+gAp6ZjADr9Cp6v1Ew0Xqas2V2EnX7TpWT5gZnj1JVEAGOXuKWdXYd4xFCeH
	 ayU1oDDhCI1+g7OlMKU66ldIZ7aOaReT2UDF/zU2GfH5UAqBQjmxkgnzEznt+iwIk1N4O
	 D6VMM3JIlCoamvYZbD46BQRH9iD2+OoscWdPJqMEPaFE9OxSdCQghF2PbjdPR/yS/rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819795;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=awpJbbSbXoA2UkU9aijF0tdJFzAQ8amQEdCdzty8Pq8=;
	b=5Saf68wAoHhVhBTYBFSKA0nWJtLb2leGToHQYREM8Vkqq4aRz/BamqYxYrHGkf8590+w
	 1fPYowFmaGR8aY/P2S+g+ZX+6ppbzbUwnswX0M8x7hQME9dSLwHE9IzdquN+Amj8pqcHN
	 BNWCqb2mjpAeuqxpWEjF1XYw62WjZdLGpc1zXcqb+RvSROC/EvUk4OnxoftPZb60OiQPj
	 5Lj9PNOeMmnkqEmd7omyCaqnZzBPJMbYb2FmP5SPna3i3LPR/GkvLvnprszYX4Dinmzlc
	 qVZWFsI3Eq3jF0lq/cJdBl0JjxfAEooDxuTmbdSJuuxpMrqXfYqSbAAxd5Vi/PDTzGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVoJa4eo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F058F606A31D;
	Wed,  9 Dec 2026 12:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVoJa4eo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819794;
	b=Igobu+7dUB08+YxooQhg7+6co02kdHhprB2fGdlnwUmsHfEfP6dbsZhzboy+YAikKhXw
	 GTr5Ee/1D/EuT3VblYo4GWoSCVuue0+R7sGp1jUEp/Wq6q9PWsUZ1WaCaTmiK910hoG1s
	 bNJxyXLz5Q9NNCXL0VMAXnKaVabahj7jwAvFhUre4gwnv0uFYopf/2MJGnavGNAGqPnhx
	 +hH/ENEtGWXL4bjPRlaylrTvTmZO04eKaQb8veDFh4Mt2fV7qxeJxJcAbnqUJkw/cvrNJ
	 MNcvITrWMJPqI1z0tCrTciztbEJVk/csemuLuSm+I5pq446PLZVQOm70uX7rjzNQFTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819794;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=awpJbbSbXoA2UkU9aijF0tdJFzAQ8amQEdCdzty8Pq8=;
	b=EbhHW/xKC0523Ijhd9b/SY0xkC8Gqa1CCBgvypadHX1Y33K0TBggcSnmesua9e5la+Dq
	 1DVGWmhsLWK3l63IMxX2xQXrLVTSuU7T/93R+ZxyU6udr+Zx0IcitJQOBRFhBM8AxGYPX
	 jhfFatsgAv8qh+aK1vBLfB/T6FOh7uNVLIezLNArEIoyiGAdg47L+pSSqWIRqmZTvmr8X
	 LXOPLxi/ZlOWpTq0Q8hdTFqrvRUk1ZdcXomVTcbp/5DoOx55m6cJ727sWTKpbXNB8S318
	 y17UZsUlQpFtmJvNF+g43JTmvONlhiVYxT4jfOvtR/zYhJQ+bnTEsCt+0pS062bcFew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 060EA1F00936;
	Wed,  9 Dec 2026 12:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819794;
	bh=awpJbbSbXoA2UkU9aijF0tdJFzAQ8amQEdCdzty8Pq8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=TVoJa4eoVhCuSc7/yrloJLrKaqHhwX3SOKjga20rlIi01oWlWs80kuJO4gDji5rh7
	 qgnFIUo2xUM58NswPaPAKhC9PpzyXYKFe5vnBe0qqSA5rIGwzXgJM3gBRUayfNgoG8
	 x5bF/oYCX9/X8jlyE3BOaKA/hFViFUIbTophuPbTuctljudjltBKa4AWUWvUj0iYYn
	 lWjIgW9ygGK8ZkYo6v6S0XjP3lT0zP7Ad2/bydz0EOzUPi4meyYg0ZhzsCz5nHNAt4
	 Jtxqf76S4J0DvzxZfsV3UJCk+XTsT9WezifeZImzDb/jKc1ab/sOtuiLXktdJxlwF4
	 neAAZ5SDslkCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 590415190B;
	Wed,  9 Dec 2026 12:36:33 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH v4 0/5] ASoC: arizona: Disable jack detection on teardown
Date: Wed, 09 Dec 2026 12:36:30 +0000
Message-Id: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAE5LGWsC/yXMQQrCMBBG4auUWTsQo1jiVcRFnP7VqZjIREtp6
 d2NuvwW7y1UYIpCx2Yhw6hFc6rYbxqSW0xXsHbV5J0/bL0LHE3nnCIPUe5seOQR3O6k6+F8aIN
 QLZ+GXqff9XT+u7wvA+T1XdG6fgBGWAEhdwAAAA==
X-Change-ID: 20261209-arizona-jack-remove-73cdfe02979c
To: broonie@kernel.org, hansg@kernel.org, lgirdwood@gmail.com
Cc: linux-kernel@vger.kernel.org, perex@perex.cz, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 peter.ujfalusi@linux.intel.com, tiwai@suse.com, 
 kai.vehmanen@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 pierre-louis.bossart@linux.dev, ckeepax@opensource.cirrus.com, 
 cezary.rojewski@intel.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819791; l=3771;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=ZHPxp6ZsBnjL+lt9ytQTHvPUa10JYIQTiIc9LozPU3w=;
 b=AlKxKdaLbxDZx+VaDfPtf7AafOVqfTp3ANexehZrnDeGtCfwmLu6MKecTqflJyoERdkGOjJTC
 1PIoQliR64jCE0SEruD2/1hEnlga6sLCJ4PmtxdWRUwveWwhSu4Wml8
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

The arizona codecs (wm5102, wm5110, wm8997, wm8998) keep their jack
detection interrupts requested until set_jack(NULL) is called, and
bytcr_wm5102, the only machine driver that sets a jack on them, never
calls it. 5/5 adds an exit callback to bytcr_wm5102 that does, as Hans
suggested.

set_jack(NULL) ends up in arizona_jack_disable_jack_detect(), so 1-3 fix
that first: it leaks a running headphone measurement and keeps stale
detection state (1/5), only writes the register cache when the chip is
runtime suspended (2/5), and stops MICD by hand instead of through
arizona_stop_mic(), which leaves part of the mic detection setup behind
(3/5). 4/5 fixes a use-after-free of the micd-pol GPIO when the codec is
unbound while the card is still bound.

Hans also pointed out that bytcht_cx2072x, bytcht_es8316 and
bytcr_rt5640 have the same problem, and bytcr_rt5651 has it too. Fixes
for those are in a separate series.

Based on next-20261207. Compile tested on x86_64 (W=1, no new
warnings). I don't have hardware with these codecs.

Changes in v4:
- 3/5: call arizona_stop_mic() instead of duplicating its rev A
  sequence (Charles). That also restores the MICVDD bypass and disables
  a forced MICBIAS pin. Fixes now points at 00053de52231, which added
  the open-coded version (Sashiko).
- 2/5, 4/5: add Charles's Reviewed-by.
- 1/5, 2/5, 5/5: add Hans's Reviewed-by.
- No other changes.

Changes in v3:
- 5/5 (was 2/2): drop the codec changes and add an exit callback to
  bytcr_wm5102 instead, since the driver that sets the jack should
  clear it (Hans).
- 1/5: free the HPDET IRQ last, after the other IRQs and the works, so
  that no new measurement can start while disabling (Sashiko).
- 1/5: clear the HPDET status bit latched while the IRQ is masked
  (Sashiko).
- 1/5: hpdet_id_gpio is not reset, since a516c1f40ea4 ("ASoC: arizona:
  drop unused HPDET accessory ID support") removed it in for-next. There
  is a note for backports below the --- line.
- New 2/5: hold a runtime PM reference while disabling jack detection
  (Sashiko, on v2 2/2).
- New 3/5: restore the wm5102 rev A register 0x294 when MICD is turned
  off there (Sashiko, on v2 2/2).
- New 4/5: put the micd-pol GPIO through devres instead of in the codec
  remove callback. v2 2/2 handled this by unregistering the component
  first in remove, which is gone now (Sashiko, on v1).

Changes in v2:
- New patch 1/2: finish a running HPDET measurement and reset the
  detection state when disabling jack detection (Sashiko).
- 2/2: register the component explicitly and unregister it first in
  the platform remove callback (Sashiko).

v3: https://lore.kernel.org/all/20261208111622.1453-1-shyckless@gmail.com/
v2: https://lore.kernel.org/all/20261207-arizona-jack-remove-v2-0-1b6e02205b07@gmail.com/
v1: https://lore.kernel.org/all/20261124-arizona-jack-remove-v1-1-11d8ec426a41@gmail.com/
---
Suyuan Wang (5):
      ASoC: arizona-jack: Finish HPDET and reset state when disabling jack detection
      ASoC: arizona-jack: Keep the device resumed while disabling jack detection
      ASoC: arizona-jack: Use arizona_stop_mic() when disabling jack detection
      ASoC: arizona-jack: Put the micd-pol GPIO only after the component is gone
      ASoC: Intel: bytcr_wm5102: Disable jack detection on exit

 sound/soc/codecs/arizona-jack.c       | 70 +++++++++++++++++++++++------------
 sound/soc/codecs/arizona.h            |  1 -
 sound/soc/codecs/wm5102.c             |  3 --
 sound/soc/codecs/wm5110.c             |  3 --
 sound/soc/codecs/wm8997.c             |  3 --
 sound/soc/codecs/wm8998.c             |  3 --
 sound/soc/intel/boards/bytcr_wm5102.c |  8 ++++
 7 files changed, 55 insertions(+), 36 deletions(-)


