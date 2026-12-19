Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797664779;
	b=X0+gj4mavGqg8781MxvsAn35m4KD75FbjQFDokk12GfukUIVhrJroIdwlml03gpTruqM
	 NvffwViS/djDzlMgk266i96wTumHy187IWV+cgIMsXNWrnIPCDyi+m/HyxHTCYFkOuX/g
	 PWMQDH2GNCn0T0DWIyfh7gDd1LWnkZ5Ah6pEU0bu/DmNFUPaguYROOdidlg2U2lwylS3O
	 vMOJ1SqPdLXwxlPzY3KF0Kg83beDp37uTQLSjhvE09sUO0wP0LZl02xJVy3PAQ7AAVvFH
	 Z98tkftGTBKLrgwGBpuy50RpLlyvpr5R3KO04VhpiaNjJ5JlaWkOww2Y/gQv3R68cgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664779;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=2maRuPFrd/Xpflo72vozFK0+z77QyW5HNhW+BvABbnA=;
	b=3JnSrh13Fo0GI/jZeAx0BskSd6s6JVOMWXdCWqkSdEn0baoR6okOxWlNqBqg0nUONPxp
	 HYD1ZSFJ0sV+jOWG3ktS4WSlSNtWERRxUDjVDN+DJRuJvD80U0emrAEZMPZ21X5upa7w+
	 P53gGG6+XgN27hZeoDgF6o3Uptm1g7z/8R+RXG+pmRpkM5xlgNQFoI1uzXbDZCS05BZZ9
	 4AJdTDMpxMwwmxaaj0nbDSRWjZ85xb5w0Cs1dPNwJ7QCuOFc0JRpyhCSNmxYNbHXUuW9X
	 IJY5pL7IKXTuUWmKte7piEMCu1c44uLyCZU9E8MZfYIhuQFuHglvKm+dJLS8vSAyJtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b="T/KdLSlU";
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0932E606A32F;
	Sat, 19 Dec 2026 07:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=T/KdLSlU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797664778;
	b=3JOlG0Bx/Abqlt7FKOMDo+bZxzKpUzDoO8T2KN1QZOeOLn4A6caD80M7WoUwuPnZSjCN
	 2F/EtoE14sbheiLA73k6HPxHfgvaVLSsU2VbrKfXo0IXUZ13HY+zG05x1iQ2lD3V+LyXd
	 jxJ5ToNYoMelBetdr04gyxKf6P8r1q0cFFlCB46VokRc65k+gxPNQ0mph2KJisDPl+IIm
	 qPc/U5USUcutI3bl7Jln3XYLy/EXM/pBW2C/WkcJXnJYDpFw4yknoh4tC0+22akos6rjx
	 6wGFLWop3Vzrx6mes8LNglX7564kKMhTM+6Vvx9hvp+dhne++OfqR81fIHjW+90sGLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797664778;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=2maRuPFrd/Xpflo72vozFK0+z77QyW5HNhW+BvABbnA=;
	b=n5whhA3B7Q4ynQDsMBeniWSTxUefeDAkkbRXY6PCkbHyZVeO8hPhnV4MveIpWmAWzvkp
	 qDUB5aC/8dGyv38xoQSgxlnEr8dQMQlPblExU0c5d4xkeVaVIRmq4fnlJdfp4B4/YBPTT
	 EVESAGWDfca8Aey080jW/pIVpwR1HtO79zcXoPqFHikjIk/HRopy7tk3gPbjBhZEAlsOw
	 pRolkqgC8QGFdbHY8eSMbkcULa16vLUWFDN29mPW3xEd7kAUaMPTUZ2lKSg1PIaMaQ4CM
	 DIBvBRA5DILrgr0/y+dU3yBHGNSy+clixtFKjcmku+oUubFBIg3FvPx2bww6qlC1lpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C528E1F000D9;
	Sat, 19 Dec 2026 07:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1797664778; bh=2maRuPFrd/Xpflo72vozFK0+z77QyW5HNhW+BvABbnA=;
	h=From:Subject:Date:To:Cc;
	b=T/KdLSlUuccCQ5zX0I3rCSNUSIlnSEXIX2i62+ZJa8j0HiIZkMAIwXcu1TDw2abJN
	 FvMXMnlGjA1TrRZMktXHGe3WMI1SsE4OZbK5nh76VQVs1J1e8/U1KZAPpLevbXkjFD
	 npJfTMKTQ8OEOsIqU92+EUh/CSENxRxnGJFydx20=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24C885573B;
	Sat, 19 Dec 2026 07:19:37 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Subject: [PATCH 0/2] ALSA: usb-audio: Fix mixer range validation and
 diagnostics
Date: Sat, 19 Dec 2026 15:16:33 +0800
Message-Id: <20261219-sound-v1-0-958a8bdf2fdd@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXRWUi5iljQThmLkg4iadxds
 fyS/70EQpFJoC0SRDpZeA0ZuizAzkOYSLHLBqyw1qgbJesRnKqs9w0ZdAYN5HaL5Pn6frr+txz
 jQnZ/x3DfDz1m6ddpAAAA
X-Change-ID: 20261219-sound-0cff9e82d828
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-sound@vger.kernel.org, 
 linux-doc@vger.kernel.org, Takashi Iwai <tiwai@suse.de>, 
 zhanjun@uniontech.com, kernel@uniontech.com, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797664775; l=1585;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=DmLo4Nd1O0ElfFGX/XKEG8PLR841Gk+xdY8/jFVOZ8I=;
 b=lVrGlnwXlVP4tpOPp8eHNwqwqG7hZF74are2wE9ChvavV8clVMa1sL+xSZgFTULWMYem0EqVR
 9IAOt0gViSoC0yNKrEMgsR6U0p5dEhX44k9+tZlBr88quQvgOJt/UN9
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

These are the incremental fixes for the two issues Sashiko reported
on the v4 mixer_range series [1] in sound/for-next.

The first patch checks the requested minimum against the range left
by the device-specific quirks. A valid override replaces the entire
static table entry. This preserves the ESS Asus DAC correction while
allowing users to test values below the ECHO-A mute threshold.

The second patch defers reporting bogus dB values and the effects of
Feature Unit quirks until the final range is known. Feature Unit
quirks still run before range selection. We cannot discard a control
at that point because the static table may repair its range.

USB probing and mixer value initialization remain unchanged, including
recovery from a sticky GET_CUR.

Codex assisted with the implementation, regression tests and patch
descriptions.

[1] https://lore.kernel.org/all/sashiko-outbox-267756@kernel.org/

Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
Cryolitia PukNgae (2):
      ALSA: usb-audio: Validate mixer overrides before static range quirks
      ALSA: usb-audio: Defer Feature Unit range diagnostics

 Documentation/sound/alsa-configuration.rst |  15 +++--
 sound/usb/mixer.c                          | 102 +++++++++++++++++------------
 sound/usb/mixer_quirks.c                   |  31 ++-------
 3 files changed, 76 insertions(+), 72 deletions(-)
---
base-commit: e98de5351ed1f153c653cd434b09554201607764
change-id: 20261219-sound-0cff9e82d828

Best regards,
--  
Cryolitia PukNgae <cryolitia.pukngae@linux.dev>


