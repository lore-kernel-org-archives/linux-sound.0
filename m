Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798591700;
	b=C12naN2FdrxLRXP8ZR7/iSCmp93uZOkM5NF1/yf7oKcNzRGy9KpwDd5kIpqWwesID79F
	 W5fFmza8p9HjIEjdAwI4BoIecwDN4sGe+L9iDgUrjC2fsjU0EbOE89OHvgjys49krT8Ph
	 TmosdjFF8R26Mymrmrc7/r7f+ERokqsO4+Psz0FfGb/LaeJn8eTRxq2tCq97t22H1JWho
	 HqJ2dcu0mgkvnQCkGBEGrf1Ixqj02IqkZBDvYFGG1LuTqTftOO36w99sMe/vjW+udgvhK
	 uPftidju2hC4pTjJFrvCPPj+tnyOa4IK7U4j9dEj0sLju6FOGbIHy10mWcQAV0C0jkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591700;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=gCZSyUOj95rfhiONewaIZIu8NBMv0TJWk5D2pQQ7yIM=;
	b=vDMiaR1xHGQOqkNg7lF1+TvQlmBK24DHqI/Yt9N7Jnv/h9uHp5MT9VQgZYqm4lbAJMKU
	 mBZqGZEY5Fy52R7GkeL90kSVjY64DZX/nB0IIn2D25UJctVSN8z9uLhMT6eUQBj/2NNjE
	 o7WPMaRm6K82Fv/5kZuXfMYdmYuzIj6QEbkYqGeWs6MrfR/xzoV+Dg8HenI2EqTaEsjWL
	 IsJPu8mnZOlE0bsYfvPXMmvfVm0gB3G9q+KUTTmgplZjxygsbXr+V9LevzWb3kX681vjW
	 Xl3AIXl/5SUgpI0GaKVykH4qBKTXFdPuJ2MO6iYWwKh6f1XAw6+QqREzUkI+YDBSt7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqCr8kzw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91D4606A31F;
	Wed, 30 Dec 2026 00:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqCr8kzw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798591700;
	b=C5gWowa+teO7TC7E7LqPihu4VUUnYD482w+rWO1kGQjERKHamuk1QOc7YgQvLxJMU79w
	 dGZ09mXrmryMmYbWmoWWMlcKmil18axVTONfBggEAk1LegZmrxALJ+SEFptXgdiSJ7FS7
	 t2dkLqAwswM3fXQVQHqNsnyXPa0BA71x3aRrZgWS9ebv7p6pgHkOl80o8BJU6BhAG2V5B
	 aAKq2VPc/83sz/YG8lnFJXA2rPli9IoWnmC2Hoc42fPBgt+hRnJ6HG5xi2ik0mDJLFsYO
	 ElXQNGNJKhn2iTEndtlRxdVpHtPeIdwwDWdiJCTikDn7inDFLp6FSX7tiIL8DgVg8zA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798591700;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gCZSyUOj95rfhiONewaIZIu8NBMv0TJWk5D2pQQ7yIM=;
	b=aOpmO6XY+txkAUwy6adFt0/Hlr72sOzRrk0zV7cR1hqv9rmozMkd1IegU6bVjxRTvacy
	 ARKdOFaQ7TJgW2Bu9qKbYumom4AIjWo0kRFjzTQmSn/DrC6ZIS2byo6ZJAaH/+7hPKLh4
	 XVBuX3nEyvd8oyb+jpvEuxkUglTc9gjrqrz+0Y7BqkssX1nXEe2QvPYfhv5MZRLKeXQXw
	 AbaasqZXm4Nk4Cydr/Can0Oxr4X+BPAotgtudSTYem9hpKZ7WaLblMPZHcI5iHpJHXIH7
	 RCRNAk88Pl1CLBrgTl9eqQO0eUSf0+PzLW2jiXFG7IKaa2B0NVgGf1MRaok3ykZRyjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF28F1F000D9;
	Wed, 30 Dec 2026 00:48:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591700;
	bh=gCZSyUOj95rfhiONewaIZIu8NBMv0TJWk5D2pQQ7yIM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=AqCr8kzwyC6ibDcU+zX2+dIIuFd1+FVcuFes3IAe17NgDHTVt2QfaQSZP36uyrifV
	 9geTyt44O5zjZF8Vvjb0h8/CnOrs/6XuUlAEHywOeHbGDkZ3LEPGG7JWe9iM9oQl3Z
	 4MSnJqApDRpdmZoR/kXl09esE9Txn04x1jLmmHRItbQ7I+2z0s0at5TTDDzj/tq/Sh
	 A8Uih7Ds7G5PaycGle98s+buChxpFf18R57W7AzA2/XgPiq1uhgCt5Lnj2HhVRHGr3
	 SjjTysE8JDbUftlJ2QSwnPKnomVTMZNSUWmb5YSzmo2yKt53PeVQZViH5wlTdm/OVN
	 8tCD55CuclFRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 606B85893C;
	Wed, 30 Dec 2026 00:48:19 +0000 (UTC)
From: Vitaly Babiy via B4 Relay <devnull+vbabiy86.gmail.com@kernel.org>
Subject: [PATCH 0/3] ALSA: usb-audio: fix clicks from bogus feedback on the
 Topping D90 III
Date: Tue, 29 Dec 2026 19:48:19 -0500
Message-Id: <20261229-d90-feedback-v1-0-5733c06a71b6@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNL3RRLA9201NSUpMTkbF1DUxMLU8vElFRToyQloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loAWU8FF3AAAAA=
X-Change-ID: 20261229-d90-feedback-154859ade52b
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, Dimitri Wegner <d@zerovolt.org>, 
 linux-kernel@vger.kernel.org, Vitaly Babiy <vbabiy86@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798591699; l=2532;
 i=vbabiy86@gmail.com; s=d90; h=from:subject:message-id;
 bh=9WsMwWdG/gyS8/t7Z1S9eMayGIwKH/Cf4FVzLUUtJ78=;
 b=oHgHrgXCu/d6jeb4BSaX6g4pfyPiYZsZe1Zn9y8PX8e+bJp7N53mGAJa6SrEAnJLNMJHiIbT/
 /T/DpssRGu2DIxtZ16sJIkZR/wtdwbANvsyN3vipash7ccrOdZtJZof
X-Developer-Key: i=vbabiy86@gmail.com; a=ed25519;
 pk=C5vwS2dqUOSYoYcu+sm5CIMKNJCGxzm+SJ9z8Y/Ecno=
X-Endpoint-Received: by B4 Relay for vbabiy86@gmail.com/d90 with
 auth_id=2050
X-Original-From: Vitaly Babiy <vbabiy86@gmail.com>
Reply-To: vbabiy86@gmail.com

The Topping D90 III Discrete returns bogus explicit-feedback values for
about 12 ms after every HID output report (its PEQ control).  Linux
follows them and plays up to ~9% fast for a moment, so every EQ change
clicks; Windows and macOS ignore them.

v7.4 already has snap_fb_quirk (from the Mayflower ARC AMP), which
catches these values.  Patch 3 enables it for the D90 III.  Patches 1
and 2 make the quirk itself more robust; both came out of testing it
with this DAC:

1. Snap to the last accepted rate, not nominal.  Snapping to nominal
   still left the odd click during long bursts of EQ writes (dragging a
   band), because the DAC's real clock is not exactly nominal.

2. If a stream's very first feedback value is bogus, the format shift
   is guessed from it and then never corrected, because the quirk
   snaps every later value before the existing re-detect path can run.
   Guess again from the next value instead.

Patch 1 also changes behaviour for the Mayflower ARC AMP: implausible
values there now snap to its last accepted rate rather than nominal.
Dimitri, I have no way to test that device; does it look right to you?

Tested on 7.4 (CachyOS, clang build) with the D90 III on fw 0.57 at
48 kHz: a tone with 20 EQ writes went from 3-5 audible clicks (up to
20/20 on some ports) to none, and continuous band drags are clean.
Patch 2 is build-tested and running here, but the case it fixes (a
bogus first value) has not been reproduced on purpose.  I can share the
usbmon captures (Linux, and Windows in a VM).

Tool use: I worked on this with an AI coding assistant (Claude Code,
Claude Opus 5.5).  It analysed the usbmon captures, traced the clicks to
snd_usb_handle_sync_urb(), and wrote the three patches and their
changelogs.  I ran the listening and capture tests (Linux, macOS, and
Windows in a VM), have reviewed the changes, and can answer questions
about them.

Signed-off-by: Vitaly Babiy <vbabiy86@gmail.com>
---
Vitaly Babiy (3):
      ALSA: usb-audio: snap implausible feedback to the last accepted rate
      ALSA: usb-audio: re-detect feedback format after an implausible first value
      ALSA: usb-audio: add snap_fb_quirk for the Topping D90 III Discrete

 sound/usb/endpoint.c | 10 ++++++++--
 sound/usb/quirks.c   |  9 +++++++--
 2 files changed, 15 insertions(+), 4 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261229-d90-feedback-154859ade52b

Best regards,
--  
Vitaly Babiy <vbabiy86@gmail.com>


