Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798547560;
	b=sR9VA20YDkII5fBsj5iWEErldq0pMh8p7uwKlDUwVKcaj3l16E8dG2SkeCeVxv/V6MAg
	 oiYTIpbQVAM8JpM+mnMK2F6uUYQQ107YQUIhFNEQVysGP/f4J5sBRilv7t7ljRckIy5HG
	 8KvY1YulIZax6uFOxKZmt7nIS+8hrS3NLdwQE8dzZU2uEUsawRr8BbCG5iVxk37v9wAgx
	 EMDdbGYdkX+4jv126AOY6O7aggCwqjV2IJts7+0ULduX5rBHof07N/t0Z0Ae2Z0eeZYkv
	 2I+9vo3miTxexUaHjqnfyJBlQsjKbr0PbKDjOW4ATpoPeAKMsZcIuhnmgi6kZbEQdQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=RvarR0jWyoPILI+l5fTjldX9AiDZJ3AnKE/QDnakmbQ=;
	b=z4aKgbns73yYfhbvhbLedXQmEfrSO3d6XVOnOrPKBvF5r4G3tLB6EWDguvXRoZxJwnPd
	 15uNvtC7JkvKSqfRqd7KnDgbqaQ9kfWJgJFdXiF4sH3ZKGqKgn9srAHPGZDa8gaRJX5x6
	 Yu37GAa2JsNy+m8wCt+9IWjgiNFw4TZaFsmUDEt7ic3SPNzePnlg5XbBTUwPIJqJfuZtk
	 AC/RnYLcbYjQZt9au5vcAbrfWNpMdpuz3y60ATAfT7P/Gh8lvLbmKyZzE05wNg/ess8RB
	 Z8iDtRpGxp3HjqduFk4Kcj5BlSqg2y9p7M/Sq8LIyaX+raECQ935XDAvXCkO3chSzvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=axEJiz23;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE07606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 12:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE07606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=axEJiz23
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5590920185E;
	Tue, 29 Dec 2026 13:32:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798547550;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=RvarR0jWyoPILI+l5fTjldX9AiDZJ3AnKE/QDnakmbQ=;
	b=axEJiz23D8tRxSblYDm+y04+oeIfAqL4UKN4UBdI6m7m6HDd62YmU6ZIKl26mOFNxLf92a
	tSb5YJgthXOeVxTWD5fSaLm6u0lxF48CqXUbkR83g3vy3okdYBzhCmK//ELEQ9xjhuE0nh
	4TSvJb22jfBzvF3XfBKcKM0TKqQQCYcUOMsXEgfEpo7VxNpvbw/Ngsp0Z0yZHoB04L1C1G
	YJa2+5TMnhulAfedyN+X1mkVJ3oj8hoSzlV1Nuiak/yf2FQ9kYZTsZ1wfXcUbkJQSk76Rg
	Ze6gciRGeHSCakhZjKoCEbKiDszyZ3Iy+dq5zEYTCWsMLKic3NETvxoXf1KVpQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798547550; a=rsa-sha256;
	cv=none;
	b=SybpRK7aJSxPthM8jHxFOdV4WaK2CgED6nisVYbBS/NOUWJwv96bE7tN9ZxVA8o3eOzH6v
	D0LiF1q/0qPk7iVezPsN7uZ7NzjsBqxldpjB23eCeP4NCONq5uAJAr18BVGSV18IvvNq3n
	E7VoMWwtd2dqYDBJBTHBqqN1faEXpoIxzgHIPbqVXjtXLrLg+pMkkONQ27XtJG1yVVl0nf
	7/IWmz+ZYuyIn4sJOjPgh/zfLfuiF01nmI41B678MZJfsuobykNZ63RIg5Dn79LRwLen3T
	Gb0vmQip7TKzzcm4I8sMVOBUHWugly8VoF3QNrAFA4sgwWMdDhZUN/RjAhl8fw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798547550;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=RvarR0jWyoPILI+l5fTjldX9AiDZJ3AnKE/QDnakmbQ=;
	b=KIPQa3QFanoF7BLK/L0qTidRy97eSEo1xPHdAqhgDrrmOG2oMQV52kYhTZPgZfJMafkFAS
	I+6a9CXAoJKsuuPJgdhNplsu9hP4D5DIazlrQXWcn/ntXlRJDt6gc0ruLNxcAKHuR12U26
	bNKMXvfUGAOxpE5nj3t/O8ePOGyzJ4OFy6bo0EWgQBp6HrHpkTMady1Tb83KSxqP+N7ASa
	OeD6JkJr0znKW2S5hTPJvXAAnTLkcdgEIarUwNntdCu8dB35u4YCBNOyZbP01ABkmBqdG6
	HaD1cxwp0u99WGIrmtJzNxAI/u+CiOdocBzeTJ+2pMWs7IHfendW6iBH2NcfRA==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 3EF0F380DB4; Tue, 29 Dec 2026 13:32:30 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Subject: [PATCH 0/3] ALSA: usb-audio: Correct the PC 8 dB range and name
 its controls
Date: Tue, 29 Dec 2026 13:32:25 +0100
Message-Id: <20261229-pc8-db-range-and-names-v1-0-b26e6309ad32@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAFmoM2sC/x2Myw6CMBAAf4Xs2Y22JkD9FeOhj13owS3poiEh/
 LuV42Qys4NSzaTw6Hao9M2aizQwlw7i7GUizKkx2JvtjbUOlzhiClhP5yWh+Dcp9obp7kZixwO
 0eKnEeTvHz1fj4JUwtCrO/52Wj6Qrl4pC2wrH8QOvvWkniQAAAA==
X-Change-ID: 20261229-pc8-db-range-and-names-61fe398ef9f7
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Timo Gurr <timo.gurr@gmail.com>, linux-sound@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Correct the dB range the kernel publishes for the PC 8, and name its
controls after what they do. The EPOS PC 8 USB (1395:00b0) and the
Sennheiser PC 8 (1395:0025) are one product sold under two brands, on one
vendor id. The kernel treats them as two devices: the range it publishes is
not the range the hardware has, and the control names do not describe a
headset.

Moving the Sennheiser onto the other id's map is its own patch, because it
replaces a range the Sennheiser id has published since 2021. Most levels
saved under the old range land on setting 0, the silent one, once. The dB
map causes that, not the rename; on 1395:0025 a user meets both in the same
alsactl restore.

None of these is for stable. The volume is wrong rather than broken, and
every control stays reachable under the name the driver generates for it.

The measurements behind the dB range come from one bench: a reference
microphone, the full range of 39 settings with repeats, and the silent
setting judged by absolute level against the neighbouring setting. The
declared floor is fitted to the EPOS; the Sennheiser unit on this bench has
been physically opened, so it is used only for what an opened housing
cannot change: it answers the range requests for unit 9 with the same
minimum and maximum as the EPOS, and its lowest setting is silent in the
same way.

This work was assisted by an LLM.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Oleksij Rempel (3):
      ALSA: usb-audio: Map the dB range of the EPOS PC 8 USB
      ALSA: usb-audio: Move the Sennheiser PC 8 onto the shared PC 8 map
      ALSA: usb-audio: Name the PC 8 controls

 sound/usb/mixer_maps.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)
---
base-commit: e98de5351ed1f153c653cd434b09554201607764
change-id: 20261229-pc8-db-range-and-names-61fe398ef9f7

Best regards,
-- 
Oleksij Rempel <o.rempel@pengutronix.de>

