Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651671;
	b=c+dAnA+SMTBFJtDi1gO/TRVdo1ZtN7SS4jvBXyyiU6xjWM/WF0JycBpAKLLWYQ7QtvSQ
	 avHFSEhxdbUGCiY+pU9rYCHocpzEGAm5do8OnlpQw8v6Zissg+6YGy/3lZd+4bqd5uJhT
	 ZiNk+EgdVWWhbS7XR0Kiq47cTqF+frkmHgJyEcLGN1SGJIx1yhBfAoGfQ+eLJICocVX89
	 xlV7klXQXak122FNRk/vSrlEl0BXE8OD/4MMbQWMnRdQXCNT6SSGDljBIXSQlROiRuqUO
	 BYqCt8jUJVipNxYauwc/Gg8sLFqBUcokC8k8NbR9g1f3Z4secUaBICeCFDUOWeDvYHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651671;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=d6mo9BbTr8HV3j35uSzdt6d1BC4+D/UBl6nL0u1g4XY=;
	b=C+x4Vmp264jsgH8hw4W3nU7RAwNPkRgK9zAU691BHENfwHNaP6TNM11xAVfITqZ2n1kd
	 oIEsTw8/vsAsXlEu+SJ1p/ZSP/+Yu+GlJK95OqWWqqXP8CdiLHtCQSkBNm7jU0bo2K2Qo
	 AQhdOlRTYBX4vmCR6W/2nlROETomSIIbS2kxDSCeCSgJOOFXJPnIJCC8/D4ea/8XQ0HOs
	 Peok0oyt6DuxBo8pmqH9VGNWdjsEu1tyXRbAWkH2apg74N+kFcPButGxdyM7rHar9UqdB
	 ghJaj2lhUl1YW7RJLa77tQu8zWC8skQ+C+KXkqOAhAWUYdvf9VdERAi8EvN71FsVRtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hiy5Y/mA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500FB606A330;
	Mon,  7 Dec 2026 13:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hiy5Y/mA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796651671;
	b=THEO8Zh4MCTfYmYYwg1lBEUzWP9M0Ks0BqBP4PBg6qq+AO6SSPkOB1O+9lQMZdD9T42y
	 OePElD7VHm0ztIEa5IBB+E6sR6gVoTS4cjittC6W0Oh0cf427L7w0UPaRo+waDTVd4Xsm
	 NhYqNQsIy2t9KOYvbnSbpOzCg6vaHUW/mXLVh4+MQYx9yJZEeHXCEcgI89/Ax42A4YzFH
	 iBCUCYvIVhbpCGyTbs79aFEgxI+76lhXz45imX0RTtvaeThDuUnUoTy0zkUCbvnLh+td6
	 VjpMi+X/SRy308jvXHSvGKIW03Sw3Bwop6TXW9Pnfc5Liyav3w+jufELLmcWhV4A3Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796651671;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=d6mo9BbTr8HV3j35uSzdt6d1BC4+D/UBl6nL0u1g4XY=;
	b=3l+spcZDyl+1nH8IjBUUx3fjsrOBPT1H/cbCSaaQkvzx67Ymg3P5R6YF1IruRtWxC/Iq
	 Zx7exN8x6uJYWBGoHSYH+7nKq8TC86X7SGOb91Pa9sFXbcqVJAXKpDSkIs9j3A8MwFF1T
	 h3r+DiDNwp8xkXavBSz+eWsOZCGzHTeBvrouCwFcEwdYNX5h1wTeuMARQ+cGsgySujKmN
	 KFvniStbF/pqDhhw65R5kulfXuDr33eTvJj89ZgRl0XWuaS2pJIPAXUyeIHx1U5K+fWNr
	 A9oqRMqKk5vYdtLgXuuWtI23nBpnO0HcgSw1OtLb1ILhWHf+9QxUdaPjjIqePgVh08Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A34291F00A11;
	Mon,  7 Dec 2026 13:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651671;
	bh=d6mo9BbTr8HV3j35uSzdt6d1BC4+D/UBl6nL0u1g4XY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Hiy5Y/mAfqtwF+t0+rjrjK02MYAISCejvAIIF2qHPjGD0NFU6e/bWBHHKrXMcEYnB
	 Jv5Ka6FXvs37zIKyyo3IOmpqWVFHlud+d32Zg7gDQHD4rN7mxUu0q7S4G1Kg82R9Mf
	 NFkm46mlMEuhdSTgntqA+VcHGRnpKLOeOKbUTjxrCoOGUAOBgaqjyuAmW3WwoAN2Rk
	 Iy+YBXMn7l2ZpOqk+vtXis8JPznWoROSYYIsAR5ZNTRyb/IbwZl8+Rrvs4lk3L0h7D
	 pUDpUIVyxxGe3xpOfU/qNj+snJmlWKpG2Olcr3TH7PHEIDypWnuC8VlpG29rY+7+Kl
	 Q5xXNGwzPPAVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0227A50D4C;
	Mon,  7 Dec 2026 13:54:29 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] ASoC: arizona: Disable jack detection on teardown
Date: Mon, 07 Dec 2026 13:54:27 +0000
Message-Id: <20261207-arizona-jack-remove-v2-0-1b6e02205b07@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAJO6FmsC/yXMQQ6CMBBG4auQWTsJnYAEr2Jc1Pqjg7E1UyREw
 t2tuvwW762UYYpMh2olw6xZUyyQXUXh5uMVrJdiklr2TuqOvek7Rc+jD3c2PNIMdkPbuw5N20O
 olE/DoMvvejz9nV/nEWH6rmjbPnI/w5t3AAAA
X-Change-ID: 20261207-arizona-jack-remove-1f5917e459e2
To: lgirdwood@gmail.com, broonie@kernel.org
Cc: ckeepax@opensource.cirrus.com, perex@perex.cz, 
 patches@opensource.cirrus.com, linux-kernel@vger.kernel.org, 
 linux-sound@vger.kernel.org, hansg@kernel.org, tiwai@suse.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796651668; l=1997;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=LBn6Tpa17JHqoWYEflNmFBx9g6f4rh5imHaVGvsEmvg=;
 b=k8WBG+M8+SUP9Q69UKQBsIRlG8C3Rsp78FFqqSo03teyymOoCjtMOiXXM+EolRZ9Maa27h05X
 a+7OXQHPGB1CozUBVYK0X8I7RMxjPVpzNzOJriHxx5XQ6tktClmVsgb
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

The arizona codecs (wm5102, wm5110, wm8997, wm8998) never disable jack
detection when the card or the codec is unbound, so the jack interrupts
and works keep using freed memory. v1 disabled it in the
component_remove callbacks. Sashiko found three more problems, all real:

- On codec unbind, the codec's platform remove callback runs before
  the devm-registered component is removed, and puts the GPIO that the
  jack handlers use. 2/2 now registers the component explicitly and
  unregisters it first in the platform remove callback.
- arizona_jack_disable_jack_detect() leaked the PM reference and left
  the HP clamp set if a headphone measurement was running.
- It also kept the old detection state, so after the card was bound
  again an inserted jack was not reported.

1/2 fixes the last two in arizona_jack_disable_jack_detect(), so that
2/2 can use it on teardown.

Compile tested on x86_64 (W=1, no new warnings). I don't have hardware
with these codecs.

Changes in v2:
- New patch 1/2: finish a running HPDET measurement and reset the
  detection state when disabling jack detection (Sashiko).
- 2/2: register the component explicitly and unregister it first in
  the platform remove callback, so that jack detection is stopped
  through component_remove before the GPIO is put (Sashiko).
- Rebased on next-20261204, which has the arizona cleanup series.

v1: https://lore.kernel.org/all/20261124-arizona-jack-remove-v1-1-11d8ec426a41@gmail.com/
---
Suyuan Wang (2):
      ASoC: arizona-jack: Finish HPDET and reset state when disabling jack detection
      ASoC: arizona: Disable jack detection when the component is removed

 sound/soc/codecs/arizona-jack.c | 21 +++++++++++++++++++++
 sound/soc/codecs/wm5102.c       | 12 ++++++++----
 sound/soc/codecs/wm5110.c       | 12 ++++++++----
 sound/soc/codecs/wm8997.c       | 12 ++++++++----
 sound/soc/codecs/wm8998.c       | 12 ++++++++----
 5 files changed, 53 insertions(+), 16 deletions(-)


